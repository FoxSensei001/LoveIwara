import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bonsoir/bonsoir.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';

import 'package:i_iwara/app/models/frame_interp/frame_interp_task.model.dart';
import 'package:i_iwara/app/services/cast/lan_network.dart';
import 'package:i_iwara/app/services/frame_interp/remote/frame_interp_remote_store.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/proxy/app_proxy_tunnel.dart';

/// 局域网里搜到的一台开着补帧服务的电脑。
class FrameInterpDiscoveredHost {
  const FrameInterpDiscoveredHost({
    required this.hostId,
    required this.name,
    required this.address,
    required this.port,
  });

  final String hostId;
  final String name;
  final String address;
  final int port;
}

/// 远端作业走到哪一步了。
enum FrameInterpRemotePhase { uploading, queued, processing, downloading }

/// 远端作业的一次进度汇报。
class FrameInterpRemoteUpdate {
  const FrameInterpRemoteUpdate({
    required this.phase,
    this.progress,
    this.framesWritten = 0,
    this.framesPerSecond = 0,
    this.queueAhead = 0,
    this.encoder = '',
  });

  final FrameInterpRemotePhase phase;

  /// 这一步自己的 0~1；不知道时为 null。
  final double? progress;
  final int framesWritten;
  final double framesPerSecond;
  final int queueAhead;
  final String encoder;
}

/// 远端作业的结局。
sealed class FrameInterpRemoteOutcome {
  const FrameInterpRemoteOutcome();
}

class FrameInterpRemoteDone extends FrameInterpRemoteOutcome {
  const FrameInterpRemoteDone(this.encoder);
  final String encoder;
}

class FrameInterpRemoteFailed extends FrameInterpRemoteOutcome {
  const FrameInterpRemoteFailed(this.code, [this.detail]);
  final int code;
  final String? detail;
}

class FrameInterpRemoteCancelled extends FrameInterpRemoteOutcome {
  const FrameInterpRemoteCancelled();
}

/// 远端请求失败的分类。
class FrameInterpRemoteException implements Exception {
  const FrameInterpRemoteException(this.code, this.message);

  /// [FrameInterpError] 里的码。
  final int code;
  final String message;

  @override
  String toString() => 'FrameInterpRemoteException($code): $message';
}

/// 配对的结果。
enum FrameInterpPairResult { ok, badCode, tooManyAttempts, unreachable, error }

/// 手机一侧：找电脑、配对、把一条补帧任务交给电脑跑完再取回来。
class FrameInterpRemoteClient {
  FrameInterpRemoteClient(this._store);

  static const String _tag = 'FrameInterpRemoteClient';

  final FrameInterpRemoteStore _store;

  /// 正在搜索时搜到的电脑。
  final RxList<FrameInterpDiscoveredHost> discovered =
      <FrameInterpDiscoveredHost>[].obs;
  final RxBool discovering = false.obs;

  BonsoirDiscovery? _discovery;
  StreamSubscription<BonsoirDiscoveryEvent>? _subscription;

  FrameInterpRemoteHost? get host => _store.host;

  // ---- 发现 -----------------------------------------------------------------

  Future<void> startDiscovery() async {
    await stopDiscovery();
    discovered.clear();
    discovering.value = true;
    final discovery = BonsoirDiscovery(
      type: FrameInterpRemoteProtocol.serviceType,
      printLogs: false,
    );
    _discovery = discovery;
    try {
      await discovery.initialize();
      if (!identical(_discovery, discovery)) return;
      _subscription = discovery.eventStream?.listen((event) {
        switch (event) {
          case BonsoirDiscoveryServiceFoundEvent():
            unawaited(_resolve(discovery, event.service));
          case BonsoirDiscoveryServiceResolvedEvent():
            _emit(event.service);
          case BonsoirDiscoveryServiceUpdatedEvent():
            _emit(event.service);
          case BonsoirDiscoveryServiceLostEvent():
            final id = event.service.attributes['id'];
            discovered.removeWhere(
              (h) => h.hostId == id || h.name == event.service.name,
            );
          default:
            break;
        }
      }, onError: (Object e) => LogUtils.w('搜索补帧电脑出错: $e', _tag));
      await discovery.start();
      if (!identical(_discovery, discovery)) {
        try {
          await discovery.stop();
        } catch (_) {}
      }
    } catch (e) {
      LogUtils.w('搜索补帧电脑失败: $e', _tag);
      if (identical(_discovery, discovery)) discovering.value = false;
    }
  }

  Future<void> stopDiscovery() async {
    final discovery = _discovery;
    _discovery = null;
    discovering.value = false;
    await _subscription?.cancel();
    _subscription = null;
    if (discovery != null) {
      try {
        await discovery.stop();
      } catch (e) {
        LogUtils.d('停止搜索补帧电脑失败: $e', _tag);
      }
    }
  }

  Future<void> _resolve(
    BonsoirDiscovery discovery,
    BonsoirService service,
  ) async {
    try {
      await service.resolve(discovery.serviceResolver);
    } catch (e) {
      LogUtils.d('解析补帧电脑失败 ${service.name}: $e', _tag);
    }
  }

  void _emit(BonsoirService service) {
    String? address;
    for (final a in service.hostAddresses) {
      if (isPrivateIPv4(a)) {
        address = a;
        break;
      }
    }
    final id = service.attributes['id'];
    if (address == null || id == null || id.isEmpty || service.port == 0) {
      return;
    }
    final found = FrameInterpDiscoveredHost(
      hostId: id,
      name: service.name,
      address: address,
      port: service.port,
    );
    final index = discovered.indexWhere((h) => h.hostId == id);
    if (index >= 0) {
      discovered[index] = found;
    } else {
      discovered.add(found);
    }
    // 配过对的那台换了 IP：顺手记下新地址。
    final paired = _store.host;
    if (paired != null &&
        paired.hostId == id &&
        (paired.address != address || paired.port != service.port)) {
      _store.host = paired.copyWith(address: address, port: service.port);
      unawaited(_store.save());
    }
  }

  /// 配过对的电脑连不上时，用 mDNS 找一会儿它的新地址。找到返回 true。
  Future<bool> _rediscoverPaired() async {
    final paired = _store.host;
    if (paired == null) return false;
    final wasDiscovering = _discovery != null;
    if (!wasDiscovering) await startDiscovery();
    try {
      final deadline = DateTime.now().add(const Duration(seconds: 4));
      while (DateTime.now().isBefore(deadline)) {
        final current = _store.host;
        if (current != null &&
            (current.address != paired.address ||
                current.port != paired.port)) {
          return true;
        }
        await Future<void>.delayed(const Duration(milliseconds: 250));
      }
      return false;
    } finally {
      if (!wasDiscovering) await stopDiscovery();
    }
  }

  // ---- 配对 -----------------------------------------------------------------

  static Uri _uri(
    String address,
    int port,
    String path, [
    Map<String, String>? query,
  ]) => Uri(
    scheme: 'http',
    host: address,
    port: port,
    path: '${FrameInterpRemoteProtocol.prefix}/$path',
    queryParameters: query,
  );

  static HttpClient _http({Duration connect = const Duration(seconds: 5)}) {
    return createDirectHttpClient()
      ..connectionTimeout = connect
      ..idleTimeout = const Duration(seconds: 10)
      ..userAgent = 'i_iwara-frame-interp/${FrameInterpRemoteProtocol.version}';
  }

  /// 手动输入地址时先问一下那边是不是补帧服务。返回电脑名，不是则 null。
  Future<FrameInterpDiscoveredHost?> probe(String address, int port) async {
    final http = _http(connect: const Duration(seconds: 3));
    try {
      final request = await http.getUrl(_uri(address, port, 'info'));
      final response = await request.close().timeout(
        const Duration(seconds: 5),
      );
      final body = await _readJson(response);
      final hostId = body?['hostId'], name = body?['name'];
      if (response.statusCode != 200 || hostId is! String || name is! String) {
        return null;
      }
      return FrameInterpDiscoveredHost(
        hostId: hostId,
        name: name,
        address: address,
        port: port,
      );
    } catch (e) {
      LogUtils.d('探测补帧电脑 $address:$port 失败: $e', _tag);
      return null;
    } finally {
      http.close(force: true);
    }
  }

  /// 配过对的那台电脑现在连不连得上（`info` 回来的 hostId 对得上才算）。
  Future<bool> ping() async {
    final paired = _store.host;
    if (paired == null) return false;
    final found = await probe(paired.address, paired.port);
    if (found == null || found.hostId != paired.hostId) return false;
    // 电脑改了名：跟着改，界面上显示的是现在的名字。
    final current = _store.host;
    if (current != null && current.name != found.name) {
      _store.host = current.copyWith(name: found.name);
      await _store.save();
    }
    return true;
  }

  Future<FrameInterpPairResult> pair(
    FrameInterpDiscoveredHost target,
    String code,
  ) async {
    final http = _http();
    try {
      final request = await http.postUrl(
        _uri(target.address, target.port, 'pair'),
      );
      request.headers.contentType = ContentType.json;
      request.write(
        jsonEncode({'code': code.trim(), 'name': await _deviceName()}),
      );
      final response = await request.close().timeout(
        const Duration(seconds: 8),
      );
      final body = await _readJson(response);
      switch (response.statusCode) {
        case 200:
          final token = body?['token'], hostId = body?['hostId'];
          final name = body?['name'];
          if (token is! String || hostId is! String) {
            return FrameInterpPairResult.error;
          }
          _store.host = FrameInterpRemoteHost(
            hostId: hostId,
            name: name is String ? name : target.name,
            address: target.address,
            port: target.port,
            token: token,
          );
          _store.preferRemote = true;
          await _store.save();
          return FrameInterpPairResult.ok;
        case 403:
          return FrameInterpPairResult.badCode;
        case 429:
          return FrameInterpPairResult.tooManyAttempts;
        default:
          return FrameInterpPairResult.error;
      }
    } on SocketException {
      return FrameInterpPairResult.unreachable;
    } on TimeoutException {
      return FrameInterpPairResult.unreachable;
    } catch (e) {
      LogUtils.w('配对补帧电脑失败: $e', _tag);
      return FrameInterpPairResult.error;
    } finally {
      http.close(force: true);
    }
  }

  Future<void> unpair() async {
    _store.host = null;
    _store.preferRemote = false;
    await _store.save();
  }

  static Future<String> _deviceName() async {
    try {
      final info = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        final a = await info.androidInfo;
        return '${a.manufacturer} ${a.model}'.trim();
      }
      if (Platform.isIOS) return (await info.iosInfo).name;
    } catch (_) {}
    return Platform.operatingSystem;
  }

  static Future<Map<String, Object?>?> _readJson(
    HttpClientResponse response,
  ) async {
    try {
      final text = await response.transform(utf8.decoder).join();
      final json = jsonDecode(text);
      return json is Map<String, Object?> ? json : null;
    } catch (_) {
      return null;
    }
  }

  // ---- 作业 -----------------------------------------------------------------

  /// 把 [task] 交给配过对的电脑跑：上传片源 → 等电脑跑完 → 把成品下载到
  /// [tempPath]。不会抛异常，结局都在返回值里。
  ///
  /// [cancelled] 每一拍都问一次；变成 true 就尽快收手，并通知电脑丢掉作业。
  /// [waitForeground] 在网络出错时调用：iOS 切到后台时系统会掐断连接，等回到
  /// 前台再接着来（电脑那边的作业不受影响）。返回 false 表示不用等（不在后台），
  /// 这时网络错误按真错误处理。
  Future<FrameInterpRemoteOutcome> run({
    required FrameInterpTask task,
    required String tempPath,
    required bool Function() cancelled,
    required void Function(FrameInterpRemoteUpdate update) onUpdate,
    required Future<bool> Function() waitForeground,
    required void Function(HttpClient? http) onHttp,
  }) async {
    String? jobId;
    try {
      // 1. 上传。断了就整个重传（电脑那边收不全会自己丢掉）。
      while (jobId == null) {
        if (cancelled()) return const FrameInterpRemoteCancelled();
        try {
          jobId = await _upload(task, cancelled, onUpdate, onHttp);
        } on FrameInterpRemoteException catch (e) {
          if (cancelled()) return const FrameInterpRemoteCancelled();
          if (e.code == FrameInterpError.remoteUnreachable &&
              (await waitForeground() || await _rediscoverPaired())) {
            continue;
          }
          return FrameInterpRemoteFailed(e.code, e.message);
        }
      }

      // 2. 等电脑跑完。
      var encoder = '';
      DateTime? lastOk = DateTime.now();
      while (true) {
        if (cancelled()) {
          await _deleteJob(jobId);
          return const FrameInterpRemoteCancelled();
        }
        Map<String, Object?>? status;
        try {
          status = await _status(jobId);
          lastOk = DateTime.now();
        } on FrameInterpRemoteException catch (e) {
          if (e.code != FrameInterpError.remoteUnreachable) {
            return FrameInterpRemoteFailed(e.code, e.message);
          }
          if (await waitForeground()) {
            lastOk = DateTime.now();
            continue;
          }
          // 电脑一时没回（换网、睡了一下）：给一分钟，期间顺便找找新地址。
          if (DateTime.now().difference(lastOk!) > const Duration(minutes: 1)) {
            return FrameInterpRemoteFailed(e.code, e.message);
          }
          await _rediscoverPaired();
          await Future<void>.delayed(const Duration(seconds: 2));
          continue;
        }
        final state = status['status'];
        encoder = (status['encoder'] as String?) ?? encoder;
        if (state == FrameInterpStatus.completed.name) break;
        if (state == FrameInterpStatus.failed.name) {
          await _deleteJob(jobId);
          final code = status['errorCode'];
          return FrameInterpRemoteFailed(
            code is int && code != FrameInterpError.none
                ? code
                : FrameInterpError.unknown,
            status['error'] as String?,
          );
        }
        if (state == FrameInterpStatus.cancelled.name || state == 'missing') {
          // 电脑那边有人在任务页里把它取消 / 删掉了。
          await _deleteJob(jobId);
          return const FrameInterpRemoteFailed(
            FrameInterpError.remoteCancelled,
          );
        }
        final running = state == FrameInterpStatus.running.name;
        onUpdate(
          FrameInterpRemoteUpdate(
            phase: running
                ? FrameInterpRemotePhase.processing
                : FrameInterpRemotePhase.queued,
            progress: running ? (status['progress'] as num?)?.toDouble() : null,
            framesWritten: (status['framesWritten'] as num?)?.toInt() ?? 0,
            framesPerSecond:
                (status['framesPerSecond'] as num?)?.toDouble() ?? 0,
            queueAhead: (status['queueAhead'] as num?)?.toInt() ?? 0,
            encoder: encoder,
          ),
        );
        await Future<void>.delayed(const Duration(seconds: 1));
      }

      // 3. 取回成品。断了从头再下。
      while (true) {
        if (cancelled()) {
          await _deleteJob(jobId);
          return const FrameInterpRemoteCancelled();
        }
        try {
          await _download(jobId, tempPath, cancelled, onUpdate, onHttp);
          break;
        } on FrameInterpRemoteException catch (e) {
          if (cancelled()) {
            await _deleteJob(jobId);
            return const FrameInterpRemoteCancelled();
          }
          if (e.code == FrameInterpError.remoteUnreachable &&
              (await waitForeground() || await _rediscoverPaired())) {
            continue;
          }
          return FrameInterpRemoteFailed(e.code, e.message);
        }
      }
      await _deleteJob(jobId);
      return FrameInterpRemoteDone(encoder);
    } catch (e, stack) {
      LogUtils.e('局域网补帧出错: $e', tag: _tag, error: e, stackTrace: stack);
      if (jobId != null) await _deleteJob(jobId);
      return FrameInterpRemoteFailed(FrameInterpError.unknown, '$e');
    } finally {
      onHttp(null);
    }
  }

  FrameInterpRemoteHost _requireHost() {
    final host = _store.host;
    if (host == null) {
      throw const FrameInterpRemoteException(
        FrameInterpError.remoteUnauthorized,
        'not paired',
      );
    }
    return host;
  }

  static FrameInterpRemoteException _classify(Object e) {
    if (e is FrameInterpRemoteException) return e;
    if (e is SocketException ||
        e is TimeoutException ||
        e is HttpException ||
        e is IOException) {
      return FrameInterpRemoteException(
        FrameInterpError.remoteUnreachable,
        '$e',
      );
    }
    return FrameInterpRemoteException(FrameInterpError.unknown, '$e');
  }

  static FrameInterpRemoteException _httpError(
    int status,
    Map<String, Object?>? body,
  ) {
    if (status == 401) {
      return const FrameInterpRemoteException(
        FrameInterpError.remoteUnauthorized,
        'unauthorized',
      );
    }
    if (status == 422) {
      return FrameInterpRemoteException(
        FrameInterpError.remoteRejected,
        '${body?['reject']}',
      );
    }
    return FrameInterpRemoteException(
      FrameInterpError.remoteRejected,
      'HTTP $status ${body?['error']}',
    );
  }

  Future<String> _upload(
    FrameInterpTask task,
    bool Function() cancelled,
    void Function(FrameInterpRemoteUpdate update) onUpdate,
    void Function(HttpClient? http) onHttp,
  ) async {
    final host = _requireHost();
    final file = File(task.sourcePath);
    final http = _http();
    onHttp(http);
    try {
      final size = await file.length();
      final ext = task.sourcePath.contains('.')
          ? task.sourcePath.substring(task.sourcePath.lastIndexOf('.'))
          : '.mp4';
      final request = await http.postUrl(
        _uri(host.address, host.port, 'jobs', {
          'title': task.title,
          'ext': ext.toLowerCase(),
        }),
      );
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer ${host.token}',
      );
      request.headers.contentType = ContentType.binary;
      request.contentLength = size;
      request.bufferOutput = false;
      var sent = 0;
      var lastReport = DateTime.fromMillisecondsSinceEpoch(0);
      onUpdate(
        const FrameInterpRemoteUpdate(
          phase: FrameInterpRemotePhase.uploading,
          progress: 0,
        ),
      );
      await request.addStream(
        file.openRead().map((chunk) {
          if (cancelled()) throw const _Aborted();
          sent += chunk.length;
          final now = DateTime.now();
          if (now.difference(lastReport) > const Duration(milliseconds: 300)) {
            lastReport = now;
            onUpdate(
              FrameInterpRemoteUpdate(
                phase: FrameInterpRemotePhase.uploading,
                progress: size > 0 ? sent / size : null,
              ),
            );
          }
          return chunk;
        }),
      );
      // 上传完到电脑探测、入队还有一小段，最多等两分钟（大文件写盘慢）。
      final response = await request.close().timeout(
        const Duration(minutes: 2),
      );
      final body = await _readJson(response);
      if (response.statusCode != 200) {
        throw _httpError(response.statusCode, body);
      }
      final jobId = body?['jobId'];
      if (jobId is! String) {
        throw const FrameInterpRemoteException(
          FrameInterpError.remoteRejected,
          'no job id',
        );
      }
      return jobId;
    } on _Aborted {
      throw const FrameInterpRemoteException(
        FrameInterpError.remoteUnreachable,
        'cancelled',
      );
    } catch (e) {
      throw _classify(e);
    } finally {
      onHttp(null);
      http.close(force: true);
    }
  }

  Future<Map<String, Object?>> _status(String jobId) async {
    final host = _requireHost();
    final http = _http();
    try {
      final request = await http.getUrl(
        _uri(host.address, host.port, 'jobs/$jobId'),
      );
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer ${host.token}',
      );
      final response = await request.close().timeout(
        const Duration(seconds: 8),
      );
      final body = await _readJson(response);
      if (response.statusCode == 404) return const {'status': 'missing'};
      if (response.statusCode != 200 || body == null) {
        throw _httpError(response.statusCode, body);
      }
      return body;
    } catch (e) {
      throw _classify(e);
    } finally {
      http.close(force: true);
    }
  }

  Future<void> _download(
    String jobId,
    String tempPath,
    bool Function() cancelled,
    void Function(FrameInterpRemoteUpdate update) onUpdate,
    void Function(HttpClient? http) onHttp,
  ) async {
    final host = _requireHost();
    final http = _http();
    onHttp(http);
    IOSink? sink;
    try {
      final request = await http.getUrl(
        _uri(host.address, host.port, 'jobs/$jobId/output'),
      );
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer ${host.token}',
      );
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      if (response.statusCode != 200) {
        throw _httpError(response.statusCode, await _readJson(response));
      }
      final total = response.contentLength;
      final file = File(tempPath);
      await file.parent.create(recursive: true);
      sink = file.openWrite();
      var received = 0;
      var lastReport = DateTime.fromMillisecondsSinceEpoch(0);
      onUpdate(
        const FrameInterpRemoteUpdate(
          phase: FrameInterpRemotePhase.downloading,
          progress: 0,
        ),
      );
      await for (final chunk in response) {
        if (cancelled()) throw const _Aborted();
        sink.add(chunk);
        received += chunk.length;
        final now = DateTime.now();
        if (now.difference(lastReport) > const Duration(milliseconds: 300)) {
          lastReport = now;
          onUpdate(
            FrameInterpRemoteUpdate(
              phase: FrameInterpRemotePhase.downloading,
              progress: total > 0 ? received / total : null,
            ),
          );
        }
      }
      await sink.flush();
      await sink.close();
      sink = null;
      if (total >= 0 && received != total) {
        throw FrameInterpRemoteException(
          FrameInterpError.remoteUnreachable,
          'short download $received/$total',
        );
      }
    } on _Aborted {
      throw const FrameInterpRemoteException(
        FrameInterpError.remoteUnreachable,
        'cancelled',
      );
    } catch (e) {
      throw _classify(e);
    } finally {
      if (sink != null) await sink.close().catchError((_) {});
      onHttp(null);
      http.close(force: true);
    }
  }

  /// 通知电脑丢掉作业（尽力而为：电脑连不上就由它自己定时清）。
  Future<void> _deleteJob(String jobId) async {
    final host = _store.host;
    if (host == null) return;
    final http = _http(connect: const Duration(seconds: 3));
    try {
      final request = await http.deleteUrl(
        _uri(host.address, host.port, 'jobs/$jobId'),
      );
      request.headers.set(
        HttpHeaders.authorizationHeader,
        'Bearer ${host.token}',
      );
      final response = await request.close().timeout(
        const Duration(seconds: 5),
      );
      await response.drain<void>();
    } catch (e) {
      LogUtils.d('通知电脑丢掉补帧作业失败: $e', _tag);
    } finally {
      http.close(force: true);
    }
  }
}

class _Aborted implements Exception {
  const _Aborted();
}
