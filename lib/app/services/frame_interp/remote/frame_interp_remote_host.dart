import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:bonsoir/bonsoir.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:i_iwara/app/models/frame_interp/frame_interp_task.model.dart';
import 'package:i_iwara/app/services/cast/lan_network.dart';
import 'package:i_iwara/app/services/frame_interp/frame_interp_service.dart';
import 'package:i_iwara/app/services/frame_interp/remote/frame_interp_remote_store.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// 电脑一侧：把本机的补帧能力开放给同一局域网里配过对的手机。
///
/// 手机传上来的片源落在应用支持目录下的 `frame_interp_remote/<作业id>/`，
/// 然后**原样排进本机的补帧队列**（[FrameInterpService.enqueue]）：一次只跑
/// 一条的不变式由那边保证，本机自己的任务和手机的任务排同一条队；任务页里也
/// 看得见、取消得了。手机取回成品后发 DELETE，这里连任务带文件一起清掉。
///
/// # 安全
///
/// - 默认不开，用户在补帧任务页手动打开。
/// - 只接私有网段和回环地址来的连接。
/// - 除了 `/info` 和 `/pair`，每个请求都要带配对时发的令牌；电脑上只存哈希，
///   可以逐台撤销。
/// - 配对码 6 位数字，每次开服务、每配上一台都换新的；连错 5 次也换。
class FrameInterpRemoteHostServer {
  FrameInterpRemoteHostServer(this._store);

  static const String _tag = 'FrameInterpRemoteHost';

  final FrameInterpRemoteStore _store;

  /// 服务在不在跑。
  final RxBool running = false.obs;

  /// 实际监听的端口；没开时为 0。
  final RxInt port = 0.obs;

  /// 这台电脑的局域网地址，给手机手动输入用。
  final RxList<String> addresses = <String>[].obs;

  /// 当前的配对码。
  final RxString pairingCode = ''.obs;

  /// 已配对的手机（跟 [_store] 同步）。
  final RxList<FrameInterpPairedClient> pairedClients =
      <FrameInterpPairedClient>[].obs;

  /// 开服务失败时的原因（给界面看）；正常时为空。
  final RxString startError = ''.obs;

  HttpServer? _server;
  BonsoirBroadcast? _broadcast;
  Timer? _sweepTimer;
  int _failedPairs = 0;

  final Map<String, _HostedJob> _jobs = {};

  /// 远端作业对应的本机任务 id → 发起它的手机名。任务页用它标「来自 xx」。
  String? originOf(String taskId) {
    for (final job in _jobs.values) {
      if (job.taskId == taskId) return job.clientName;
    }
    return null;
  }

  /// 这台手机交过来、还没取走的作业对应的本机任务 id。服务页用它在手机下面
  /// 挂进度。
  List<String> taskIdsOf(String clientId) => [
    for (final job in _jobs.values)
      if (job.clientId == clientId && job.taskId != null) job.taskId!,
  ];

  static bool get isDesktop =>
      Platform.isWindows || Platform.isMacOS || Platform.isLinux;

  static String get hostName {
    final name = Platform.localHostname.trim();
    if (name.isEmpty) return 'Desktop';
    // macOS 给的是 `xxx.local`，展示时不要那个后缀。
    return name.endsWith('.local') ? name.substring(0, name.length - 6) : name;
  }

  Future<Directory> _root() async {
    final support = await getApplicationSupportDirectory();
    return Directory(p.join(support.path, 'frame_interp_remote'));
  }

  /// 应用启动时调一次：清掉上次留下的远端作业（手机那头的会话早就断了，
  /// 作业 id 也只在内存里），再按配置决定开不开服务。
  Future<void> init() async {
    pairedClients.assignAll(_store.pairedClients);
    await _cleanupLeftovers();
    if (_store.hostEnabled) await start();
  }

  Future<void> _cleanupLeftovers() async {
    final service = FrameInterpService.maybe;
    try {
      final root = await _root();
      if (service != null) {
        await service.ready;
        final prefix = p.normalize(root.path) + p.separator;
        final stale = service.tasks
            .where((task) => p.normalize(task.sourcePath).startsWith(prefix))
            .map((task) => task.id)
            .toList();
        for (final id in stale) {
          await service.delete(id, deleteOutput: true);
        }
      }
      if (await root.exists()) await root.delete(recursive: true);
    } catch (e) {
      LogUtils.w('清理上次的远端补帧作业失败: $e', _tag);
    }
  }

  Future<void> setEnabled(bool enabled) async {
    _store.hostEnabled = enabled;
    await _store.save();
    if (enabled) {
      await start();
    } else {
      await stop();
    }
  }

  Future<void> start() async {
    if (_server != null) return;
    startError.value = '';
    HttpServer server;
    try {
      server = await HttpServer.bind(
        InternetAddress.anyIPv4,
        FrameInterpRemoteProtocol.defaultPort,
      );
    } on SocketException catch (e) {
      LogUtils.i('默认端口被占（$e），改用系统分配的端口', _tag);
      try {
        server = await HttpServer.bind(InternetAddress.anyIPv4, 0);
      } catch (e) {
        startError.value = '$e';
        LogUtils.e('局域网补帧服务启动失败: $e', tag: _tag, error: e);
        return;
      }
    }
    server.idleTimeout = const Duration(seconds: 30);
    _server = server;
    port.value = server.port;
    running.value = true;
    _regenerateCode();
    server.listen(
      (request) => unawaited(_handle(request)),
      onError: (Object e) => LogUtils.w('局域网补帧服务出错: $e', _tag),
    );
    _sweepTimer = Timer.periodic(const Duration(minutes: 5), (_) => _sweep());
    unawaited(_refreshAddresses());
    unawaited(_startBroadcast(server.port));
    LogUtils.i('局域网补帧服务已开启，端口 ${server.port}', _tag);
  }

  Future<void> stop() async {
    final server = _server;
    _server = null;
    _sweepTimer?.cancel();
    _sweepTimer = null;
    running.value = false;
    port.value = 0;
    pairingCode.value = '';
    final broadcast = _broadcast;
    _broadcast = null;
    if (broadcast != null) {
      try {
        await broadcast.stop();
      } catch (e) {
        LogUtils.d('停止 mDNS 广播失败: $e', _tag);
      }
    }
    await server?.close(force: true);
    // 已经交上来的作业照样留在队列里跑完；手机那头连不上了，下次启动时清掉。
  }

  Future<void> _refreshAddresses() async {
    final nics = await listLanInterfaces();
    addresses.assignAll(nics.map((nic) => nic.address.address));
  }

  Future<void> _startBroadcast(int port) async {
    try {
      final broadcast = BonsoirBroadcast(
        printLogs: false,
        service: BonsoirService(
          name: hostName,
          type: FrameInterpRemoteProtocol.serviceType,
          port: port,
          attributes: {
            'id': _store.hostId,
            'v': '${FrameInterpRemoteProtocol.version}',
          },
        ),
      );
      _broadcast = broadcast;
      await broadcast.initialize();
      await broadcast.start();
    } catch (e) {
      // 广播不上（比如 Linux 没装 avahi）也不影响用：手机可以手动输地址。
      LogUtils.w('mDNS 广播失败，手机只能手动输入地址: $e', _tag);
    }
  }

  void _regenerateCode() {
    final random = Random.secure();
    pairingCode.value = List.generate(6, (_) => random.nextInt(10)).join();
    _failedPairs = 0;
  }

  Future<void> revoke(String clientId) async {
    _store.pairedClients.removeWhere((c) => c.id == clientId);
    pairedClients.assignAll(_store.pairedClients);
    await _store.save();
  }

  // ---- 请求处理 -------------------------------------------------------------

  Future<void> _handle(HttpRequest request) async {
    final response = request.response;
    try {
      final remote = request.connectionInfo?.remoteAddress;
      if (remote == null ||
          !(remote.isLoopback || isPrivateIPv4(remote.address))) {
        await _drain(request);
        return await _json(response, HttpStatus.forbidden, {
          'error': 'forbidden',
        });
      }
      final segments = request.uri.pathSegments;
      // /fi/v1/<...>
      if (segments.length < 3 || segments[0] != 'fi' || segments[1] != 'v1') {
        await _drain(request);
        return await _json(response, HttpStatus.notFound, {
          'error': 'not_found',
        });
      }
      final rest = segments.sublist(2);
      final method = request.method;

      if (rest.length == 1 && rest[0] == 'info' && method == 'GET') {
        return await _json(response, HttpStatus.ok, {
          'hostId': _store.hostId,
          'name': hostName,
          'version': FrameInterpRemoteProtocol.version,
          'ready': FrameInterpService.maybe?.isSupported ?? false,
        });
      }
      if (rest.length == 1 && rest[0] == 'pair' && method == 'POST') {
        return await _pair(request);
      }

      final client = _authenticate(request);
      if (client == null) {
        await _drain(request);
        return await _json(response, HttpStatus.unauthorized, {
          'error': 'unauthorized',
        });
      }

      if (rest.length == 1 && rest[0] == 'jobs' && method == 'POST') {
        return await _createJob(request, client);
      }
      if (rest.length >= 2 && rest[0] == 'jobs') {
        final job = _jobs[rest[1]];
        if (job == null || job.clientId != client.id) {
          await _drain(request);
          return await _json(response, HttpStatus.notFound, {
            'error': 'no_job',
          });
        }
        job.lastSeen = DateTime.now();
        if (rest.length == 2 && method == 'GET') {
          return await _json(response, HttpStatus.ok, _statusOf(job));
        }
        if (rest.length == 2 && method == 'DELETE') {
          await _removeJob(job);
          return await _json(response, HttpStatus.ok, {'ok': true});
        }
        if (rest.length == 3 && rest[2] == 'output' && method == 'GET') {
          return await _sendOutput(request, job);
        }
      }
      await _drain(request);
      return await _json(response, HttpStatus.notFound, {'error': 'not_found'});
    } catch (e, stack) {
      LogUtils.e('处理局域网补帧请求失败: $e', tag: _tag, error: e, stackTrace: stack);
      try {
        await _json(response, HttpStatus.internalServerError, {
          'error': 'internal',
        });
      } catch (_) {}
    }
  }

  static Future<void> _drain(HttpRequest request) async {
    try {
      await request.drain<void>();
    } catch (_) {}
  }

  static Future<void> _json(
    HttpResponse response,
    int status,
    Map<String, Object?> body,
  ) async {
    response.statusCode = status;
    response.headers.contentType = ContentType.json;
    response.write(jsonEncode(body));
    await response.close();
  }

  FrameInterpPairedClient? _authenticate(HttpRequest request) {
    final header = request.headers.value(HttpHeaders.authorizationHeader);
    if (header == null || !header.startsWith('Bearer ')) return null;
    final hash = FrameInterpRemoteStore.hashToken(header.substring(7).trim());
    return _store.pairedClients.firstWhereOrNull((c) => c.tokenHash == hash);
  }

  Future<void> _pair(HttpRequest request) async {
    final response = request.response;
    final body = await _readSmallJson(request);
    final code = body?['code'];
    final rawName = body?['name'];
    if (_failedPairs >= 5) {
      return _json(response, HttpStatus.tooManyRequests, {
        'error': 'too_many_attempts',
      });
    }
    if (code is! String || code != pairingCode.value || code.isEmpty) {
      if (++_failedPairs >= 5) {
        // 连错 5 次换一个码，再给 10 秒冷却，挡住在局域网里挨个试。
        Future<void>.delayed(const Duration(seconds: 10), _regenerateCode);
      }
      return _json(response, HttpStatus.forbidden, {'error': 'bad_code'});
    }
    final name = rawName is String && rawName.trim().isNotEmpty
        ? _truncate(rawName.trim(), 60)
        : 'Phone';
    final token = FrameInterpRemoteStore.randomToken();
    final client = FrameInterpPairedClient(
      id: FrameInterpRemoteStore.randomToken(9),
      name: name,
      tokenHash: FrameInterpRemoteStore.hashToken(token),
      pairedAt: DateTime.now().millisecondsSinceEpoch,
    );
    _store.pairedClients.add(client);
    pairedClients.assignAll(_store.pairedClients);
    await _store.save();
    _regenerateCode();
    LogUtils.i('局域网补帧：已配对 $name', _tag);
    return _json(response, HttpStatus.ok, {
      'token': token,
      'hostId': _store.hostId,
      'name': hostName,
    });
  }

  static Future<Map<String, Object?>?> _readSmallJson(
    HttpRequest request,
  ) async {
    final bytes = <int>[];
    await for (final chunk in request) {
      bytes.addAll(chunk);
      if (bytes.length > 16 * 1024) return null;
    }
    try {
      final json = jsonDecode(utf8.decode(bytes));
      return json is Map<String, Object?> ? json : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _createJob(
    HttpRequest request,
    FrameInterpPairedClient client,
  ) async {
    final response = request.response;
    final service = FrameInterpService.maybe;
    if (service == null || !service.isSupported) {
      await _drain(request);
      return _json(response, HttpStatus.serviceUnavailable, {
        'error': 'unsupported',
      });
    }
    final length = request.contentLength;
    if (length <= 0 || length > FrameInterpRemoteProtocol.maxUploadBytes) {
      await _drain(request);
      return _json(response, HttpStatus.requestEntityTooLarge, {
        'error': 'bad_length',
      });
    }
    final rawExt = (request.uri.queryParameters['ext'] ?? '').toLowerCase();
    final ext = RegExp(r'^\.[a-z0-9]{1,5}$').hasMatch(rawExt) ? rawExt : '.mp4';
    final title = request.uri.queryParameters['title']?.trim();

    final id = FrameInterpRemoteStore.randomToken(12);
    final dir = Directory(p.join((await _root()).path, id));
    await dir.create(recursive: true);
    // 片源名就叫标题：成品名跟着它（`标题.fi2x.mp4`），电脑上翻任务页、
    // 打开文件夹时认得出是哪一部。标题里不能进路径的字符换掉。
    final safeName = _safeFileName(title) ?? 'source';
    final sourcePath = p.join(dir.path, '$safeName$ext');
    final job = _HostedJob(
      id: id,
      dir: dir,
      clientId: client.id,
      clientName: client.name,
    );

    var received = 0;
    final sink = File(sourcePath).openWrite();
    try {
      await for (final chunk in request) {
        received += chunk.length;
        if (received > length) throw const FormatException('body too long');
        sink.add(chunk);
      }
      await sink.flush();
    } catch (e) {
      await sink.close().catchError((_) {});
      await _deleteDir(dir);
      LogUtils.w('接收片源中断（$received / $length）: $e', _tag);
      return; // 连接多半已经断了，写不了响应。
    }
    await sink.close();
    if (received != length) {
      await _deleteDir(dir);
      return _json(response, HttpStatus.badRequest, {'error': 'short_body'});
    }

    final result = await service.enqueue(sourcePath: sourcePath, title: title);
    final task = result.task;
    if (!result.ok || task == null) {
      await _deleteDir(dir);
      return _json(response, HttpStatus.unprocessableEntity, {
        'error': 'rejected',
        'reject': result.reject?.name,
      });
    }
    job.taskId = task.id;
    _jobs[id] = job;
    LogUtils.i('局域网补帧：收到 ${client.name} 的片源 $title（$received 字节）', _tag);
    return _json(response, HttpStatus.ok, {'jobId': id, ..._statusOf(job)});
  }

  static String _truncate(String text, int max) => text.runes.length <= max
      ? text
      : String.fromCharCodes(text.runes.take(max));

  static String? _safeFileName(String? title) {
    if (title == null) return null;
    var name = title.replaceAll(RegExp(r'[\\/:*?"<>|\x00-\x1f]'), '_').trim();
    // 文件名别太长：Windows 整条路径默认 260 字符封顶。
    name = _truncate(name, 60).trim();
    while (name.endsWith('.')) {
      name = name.substring(0, name.length - 1);
    }
    return name.isEmpty ? null : name;
  }

  Map<String, Object?> _statusOf(_HostedJob job) {
    final service = FrameInterpService.maybe;
    final taskId = job.taskId;
    final task = taskId == null ? null : service?.taskById(taskId);
    if (service == null || task == null) {
      return {'status': 'missing'};
    }
    final live = service.activeProgress.value;
    final running = task.status == FrameInterpStatus.running;
    var queueAhead = 0;
    if (task.status == FrameInterpStatus.pending) {
      // 队列从最早的排起（tasks 新的在前），比它早的待跑任务和正在跑的那条
      // 都排在它前面。
      for (final other in service.tasks.reversed) {
        if (other.id == task.id) break;
        if (other.status.isActive) queueAhead++;
      }
    }
    final outputMissing =
        task.status == FrameInterpStatus.completed &&
        service.isOutputMissing(task);
    return {
      'status': outputMissing
          ? FrameInterpStatus.failed.name
          : task.status.name,
      'progress': running && live?.taskId == task.id
          ? live!.progress
          : task.progress,
      'framesWritten': running && live?.taskId == task.id
          ? live!.framesWritten
          : 0,
      'framesPerSecond': running && live?.taskId == task.id
          ? live!.framesPerSecond
          : 0.0,
      'queueAhead': queueAhead,
      'errorCode': outputMissing
          ? FrameInterpError.finalizeFailed
          : task.errorCode,
      'error': task.error,
      'encoder': task.encoder,
      'outputSize': task.outputSize,
      'sourceFps': task.sourceFps,
    };
  }

  Future<void> _sendOutput(HttpRequest request, _HostedJob job) async {
    final response = request.response;
    await _drain(request);
    final taskId = job.taskId;
    final task = taskId == null
        ? null
        : FrameInterpService.maybe?.taskById(taskId);
    if (task == null || task.status != FrameInterpStatus.completed) {
      return _json(response, HttpStatus.conflict, {'error': 'not_ready'});
    }
    final file = File(task.outputPath);
    if (!await file.exists()) {
      return _json(response, HttpStatus.gone, {'error': 'output_missing'});
    }
    final length = await file.length();
    response.statusCode = HttpStatus.ok;
    response.headers.contentType = ContentType.binary;
    response.contentLength = length;
    response.bufferOutput = false;
    try {
      await response.addStream(file.openRead());
      await response.close();
    } catch (e) {
      LogUtils.w('发送补帧成品中断: $e', _tag);
    }
  }

  Future<void> _removeJob(_HostedJob job) async {
    _jobs.remove(job.id);
    final taskId = job.taskId;
    final service = FrameInterpService.maybe;
    if (taskId != null && service != null) {
      await service.delete(taskId, deleteOutput: true);
    }
    await _deleteDir(job.dir);
  }

  static Future<void> _deleteDir(Directory dir) async {
    try {
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (e) {
      // 引擎还没放开片源（Windows 上删不掉打开着的文件）：留给定时清扫。
      LogUtils.d('删除远端作业目录失败，稍后再试: $e', _tag);
    }
  }

  /// 定时清扫：手机很久没来问的作业（手机关了、走出了 Wi-Fi）收掉；上次没删掉
  /// 的目录再删一次。
  Future<void> _sweep() async {
    final now = DateTime.now();
    final service = FrameInterpService.maybe;
    for (final job in _jobs.values.toList()) {
      final taskId = job.taskId;
      final task = taskId == null ? null : service?.taskById(taskId);
      final idle = now.difference(job.lastSeen);
      // 跑着的不收：手机息屏、切走几十分钟很正常，回来还要取成品。
      final limit = task != null && task.status.isActive
          ? const Duration(hours: 24)
          : const Duration(hours: 6);
      if (idle > limit) {
        LogUtils.i('局域网补帧：${job.clientName} 的作业久未取回，已清理', _tag);
        await _removeJob(job);
      }
    }
    try {
      final root = await _root();
      if (!await root.exists()) return;
      await for (final entry in root.list()) {
        if (entry is Directory && !_jobs.containsKey(p.basename(entry.path))) {
          await _deleteDir(entry);
        }
      }
    } catch (e) {
      LogUtils.d('清扫远端作业目录失败: $e', _tag);
    }
  }
}

class _HostedJob {
  _HostedJob({
    required this.id,
    required this.dir,
    required this.clientId,
    required this.clientName,
  });

  final String id;
  final Directory dir;
  final String clientId;
  final String clientName;
  String? taskId;
  DateTime lastSeen = DateTime.now();
}
