import 'dart:async';
import 'dart:io' as io;

import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/models/download/download_task_ext_data.model.dart';
import 'package:i_iwara/app/repositories/download_task_repository.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/db/migrations/migration_v17_download_task_conflict_triggers.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/common.dart';
import 'package:sqlite3/sqlite3.dart';

import '../repositories/download_task_repository_test.dart'
    show createDownloadTasksTable;

/// 下载循环与队列的三条不变式，都是「读代码看不出、真机又难撞上」的时序问题，
/// 所以用一个本机回环上的小服务器把真实的请求—写盘—收尾走一遍：
/// - 一轮下载不管怎么结束，都要让排队的任务接上（图库曾经整条路径漏了这一步）；
/// - 传到一半断开只是一次重试，任务不该中途被发布成「失败」；
/// - 暂停要真的停下来，继续时接着磁盘上已有的字节往下写。
void main() {
  late CommonDatabase db;
  late DownloadTaskRepository repository;
  late DownloadService service;
  late io.HttpServer server;
  late io.Directory root;
  late Future<void> Function(io.HttpRequest request) handler;
  io.HttpOverrides? previousOverrides;

  String url(String path) => 'http://127.0.0.1:${server.port}$path';

  Future<void> waitUntil(
    FutureOr<bool> Function() condition, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (!await condition()) {
      if (DateTime.now().isAfter(deadline)) {
        fail('等了 ${timeout.inSeconds} 秒条件仍未满足');
      }
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }

  Future<DownloadStatus?> statusOf(String id) async =>
      (await repository.getTaskById(id))?.status;

  setUpAll(() async {
    await LogUtils.init(isProduction: true, enablePersistence: false);
    // flutter_test 默认把所有 HttpClient 换成一律回 400 的假实现；这里要打真的
    // 回环请求。
    previousOverrides = io.HttpOverrides.current;
    io.HttpOverrides.global = null;
  });

  tearDownAll(() {
    io.HttpOverrides.global = previousOverrides;
  });

  setUp(() async {
    db = sqlite3.openInMemory();
    createDownloadTasksTable(db);
    MigrationV17DownloadTaskConflictTriggers.createTriggers(db);
    repository = DownloadTaskRepository(db);
    service = DownloadService(repository: repository);
    root = await io.Directory.systemTemp.createTemp('dl_queue_test_');
    server = await io.HttpServer.bind(io.InternetAddress.loopbackIPv4, 0);
    server.listen((request) => unawaited(handler(request)));
  });

  tearDown(() async {
    service.onClose();
    await server.close(force: true);
    // 让被取消的那几轮把收尾（写库）跑完，再关库。
    await Future<void>.delayed(const Duration(milliseconds: 100));
    db.close();
    await root.delete(recursive: true);
  });

  test('图库下完要让排队的接上：四个图库、并发三个，最后全部完成', () async {
    handler = (request) async {
      request.response.headers.contentType = io.ContentType('image', 'jpeg');
      request.response.add(const [1, 2, 3, 4]);
      await request.response.close();
    };

    final ids = <String>[];
    for (var i = 0; i < 4; i++) {
      final task = DownloadTask(
        url: url('/g$i/a.jpg'),
        savePath: p.join(root.path, 'g$i'),
        fileName: 'g$i',
        totalBytes: 1,
        extData: DownloadTaskExtData(
          type: DownloadTaskExtDataType.gallery,
          data: GalleryDownloadExtData(
            id: 'g$i',
            title: 'g$i',
            previewUrls: const [],
            totalImages: 1,
            imageList: {'a': url('/g$i/a.jpg')},
            localPaths: const {},
          ).toJson(),
        ),
        mediaType: 'gallery',
        mediaId: 'g$i',
      );
      ids.add(task.id);
      await service.addTask(task, silent: true);
    }

    await waitUntil(() async {
      for (final id in ids) {
        if (await statusOf(id) != DownloadStatus.completed) return false;
      }
      return true;
    });
    expect(service.getQueueIds(), isEmpty);
    expect(service.store.activeCount, 0);
  });

  test('传到一半断开：自己续传到完成，中途不发布「失败」', () async {
    const body = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
    var fullRequests = 0;
    handler = (request) async {
      final range = request.headers.value('range');
      if (range == 'bytes=0-0') {
        // 探测总大小的那一次
        request.response.statusCode = 206;
        request.response.headers.set('content-range', 'bytes 0-0/10');
        request.response.add(body.sublist(0, 1));
        await request.response.close();
        return;
      }
      if (range == null) {
        // 第一次正式请求：报 10 个字节，给 5 个就断
        fullRequests++;
        request.response.contentLength = 10;
        final socket = await request.response.detachSocket();
        socket.add(body.sublist(0, 5));
        await socket.flush();
        socket.destroy();
        return;
      }
      final from = int.parse(RegExp(r'bytes=(\d+)-').firstMatch(range)![1]!);
      request.response.statusCode = 206;
      request.response.headers.set('content-range', 'bytes $from-9/10');
      request.response.add(body.sublist(from));
      await request.response.close();
    };

    final sawFailed = <String>[];
    final watch = service.store.failedIds.listen(sawFailed.addAll);
    addTearDown(watch.cancel);

    final task = DownloadTask(
      url: url('/file.bin'),
      savePath: p.join(root.path, 'file.bin'),
      fileName: 'file.bin',
      supportsRange: true,
    );
    await service.addTask(task, silent: true);

    await waitUntil(
      () async => await statusOf(task.id) == DownloadStatus.completed,
    );
    expect(fullRequests, 1);
    expect(io.File(task.savePath).readAsBytesSync(), body);
    expect(sawFailed, isEmpty, reason: '重试期间不该被发布成失败');
  });

  test('暂停真的停下来，继续时接着已有的字节写完', () async {
    const body = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
    final firstChunkSent = Completer<void>();
    handler = (request) async {
      final range = request.headers.value('range');
      if (range == 'bytes=0-0') {
        request.response.statusCode = 206;
        request.response.headers.set('content-range', 'bytes 0-0/10');
        request.response.add(body.sublist(0, 1));
        await request.response.close();
        return;
      }
      if (range == null) {
        // 给 5 个字节，然后一直不给剩下的，等客户端暂停
        request.response.contentLength = 10;
        request.response.bufferOutput = false;
        request.response.add(body.sublist(0, 5));
        await request.response.flush();
        if (!firstChunkSent.isCompleted) firstChunkSent.complete();
        return;
      }
      final from = int.parse(RegExp(r'bytes=(\d+)-').firstMatch(range)![1]!);
      request.response.statusCode = 206;
      request.response.headers.set('content-range', 'bytes $from-9/10');
      request.response.add(body.sublist(from));
      await request.response.close();
    };

    final task = DownloadTask(
      url: url('/file.bin'),
      savePath: p.join(root.path, 'file.bin'),
      fileName: 'file.bin',
      supportsRange: true,
    );
    await service.addTask(task, silent: true);
    await firstChunkSent.future;
    await waitUntil(
      () => io.File(task.savePath).existsSync() &&
          io.File(task.savePath).lengthSync() == 5,
    );

    await service.pauseTask(task.id);
    expect(await statusOf(task.id), DownloadStatus.paused);
    expect(service.store.pausedIds, [task.id]);

    await service.resumeTask(task.id);
    await waitUntil(
      () async => await statusOf(task.id) == DownloadStatus.completed,
    );
    expect(io.File(task.savePath).readAsBytesSync(), body);
  });
}
