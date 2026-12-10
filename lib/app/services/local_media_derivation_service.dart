import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:media_kit/generated/libmpv/bindings.dart' as mpv_bindings;
import 'package:media_kit/media_kit.dart';
// ignore: implementation_imports
import 'package:media_kit/src/player/native/core/native_library.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:i_iwara/app/services/webdav/webdav_service.dart';
import 'package:i_iwara/app/services/webdav/webdav_media_fetch.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/models/local_media/local_vr_hints.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/services/deep_link_service.dart';
import 'package:i_iwara/app/utils/local_vr_filename_detector.dart';
import 'package:i_iwara/app/utils/mp4_stereo_box_reader.dart';
import 'package:i_iwara/app/utils/vr_format_detector.dart';
import 'package:i_iwara/utils/live_players.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// Derives metadata and on-demand thumbnails for local video files.
///
/// The queue is deliberately serialized. A media-kit [Player] owns native
/// decoder resources, and decoding/playing local files at once can
/// starve or disrupt the player the user is currently watching.
class LocalMediaDerivationService extends GetxService {
  LocalMediaDerivationService({LocalMediaRepository? repository})
    : _repository = repository ?? LocalMediaRepository();

  static LocalMediaDerivationService get to => Get.find();

  /// 启动后多久做一次缩略图孤儿清理：避开冷启动和第一屏的派生高峰。
  static const Duration _orphanSweepDelay = Duration(minutes: 2);
  Timer? _orphanSweepTimer;

  @override
  void onInit() {
    super.onInit();
    _orphanSweepTimer = Timer(_orphanSweepDelay, () {
      _orphanSweepTimer = null;
      unawaited(sweepOrphanThumbnails());
    });
  }

  @override
  void onClose() {
    _orphanSweepTimer?.cancel();
    _orphanSweepTimer = null;
    super.onClose();
  }

  /// 没注册时为 null。给播放器页面挂暂停/恢复用，那边不该关心注册顺序。
  ///
  /// ⛔ `Get.find` 必须显式写类型参数。裸写 `Get.find()` 时类型从返回值推断成
  /// **可空的** `LocalMediaDerivationService?`，GetX 按这个键去查，永远查不到，
  /// 直接抛异常。这一抛打断了 `MyVideoStateController.onInit`，
  /// animationController / player 全部没初始化，所有视频详情页都坏了。
  static LocalMediaDerivationService? get maybe =>
      Get.isRegistered<LocalMediaDerivationService>()
      ? Get.find<LocalMediaDerivationService>()
      : null;

  static const String _tag = 'LocalMediaDerivation';
  static const Duration _metadataTimeout = Duration(seconds: 8);
  static const Duration _nativeCallTimeout = Duration(seconds: 15);

  /// 自动封面在 mpv 滤镜链里就缩到的长边上限，见 [_configureHeadlessPlayer]。
  /// 与 [_scaleThumbnail] 的 640 对齐：多解出来的像素最后也是被缩掉。
  static const int _thumbnailFilterMaxDimension = 640;

  /// 封面选择器的预览帧大一档：它要在弹窗里给人看清楚，保存时仍会缩到 640。
  static const int _coverPickerFilterMaxDimension = 1280;

  /// 播放器页面离开后再等这么久才恢复后台派生：主播放器的 `dispose` 是异步收尾的，
  /// 紧接着开一个无头 libmpv 正撞上「dispose 后几秒原生闪退」那笔旧账的窗口。
  static const Duration _resumeGrace = Duration(seconds: 3);

  /// 上一个 Player 的 dispose 超时（原生层卡住、那个实例其实还活着）时，下一次开
  /// Player 前多等这么久，别在它还没放掉的时候再叠一个。
  static const Duration _stuckPlayerCooldown = Duration(seconds: 10);

  static const MethodChannel _mediaStoreChannel = MethodChannel(
    'com.example.i_iwara/media_store',
  );

  final LocalMediaRepository _repository;

  /// 视频派生分两条队列，[_drain] 永远先清前台。
  ///
  /// - 前台：卡片滚进视野 / 详情页要的，**新的插在最前**（用户最后看到的那一屏先出），
  ///   超过 [_maxForegroundPending] 从最旧的那端丢。
  /// - 后台：扫描 / 下载同步顺手补的元数据与目录封面代表，先进先出，满了**新的直接不收**。
  ///
  /// ⛔ 以前只有一条不封顶的 FIFO（2026-09-13 排查「本机文件」内存暴涨与卡顿）：扫描
  /// 每一批都把目录里全部没派生过的视频塞进来，进一次两千个视频的 Download 就是两千次
  /// 「开 libmpv + 打开视频解码 + 关掉」连着跑，而用户正看着的那几张卡排在两千名之后。
  /// 丢掉是安全的：[LocalMediaItem.needsDerivedMetadata] 仍然为 true，下次扫到或
  /// 滚进视野会再排。
  final Queue<String> _foregroundIds = Queue<String>();
  final Queue<String> _backgroundIds = Queue<String>();
  final Map<String, _DerivationRequest> _pending =
      <String, _DerivationRequest>{};
  bool _draining = false;

  static const int _maxForegroundPending = 64;
  static const int _maxBackgroundPending = 256;

  /// 两次开 Player 之间至少隔这么久。
  ///
  /// `dispose()` 返回时 libmpv 的解码器、demuxer 缓冲与线程未必已经收完；紧接着再开
  /// 一个，原生层就是「上一个还没放、下一个已经在要」的锯齿式峰值。这个 App 有原生层
  /// 被系统杀掉的旧账（见 native-exit-info 那条诊断），给它留一口气。
  static const Duration _playerCooldown = Duration(milliseconds: 150);
  DateTime _lastPlayerReleasedAt = DateTime.fromMillisecondsSinceEpoch(0);

  /// 上一个 Player 没能按时 dispose 时，下一个 Player 最早能开的时刻。
  DateTime _stuckPlayerUntil = DateTime.fromMillisecondsSinceEpoch(0);

  /// 暂停引用计数，见 [pauseBackground]。
  int _pauseDepth = 0;

  /// 非 null ＝ 暂停中；恢复时 complete 掉，[_drain] 就地往下走。
  Completer<void>? _resumeSignal;
  Timer? _resumeTimer;

  /// 无头派生只读文件头和一帧，用不着默认的 32MB（×2，前后各一份）demuxer 缓冲。
  static const int _derivationBufferBytes = 4 * 1024 * 1024;

  /// 图片派生也分两条队列，语义与视频那两条一致，[_drainImages] 永远先清前台：
  ///
  /// - 前台：格子 / 卡片要的，**新的插在最前**，超过 [_maxForegroundImagePending]
  ///   从最旧那端丢；格子被回收时还没开跑的会被撤掉（[cancelImage]）。
  /// - 后台：扫描顺手补的宽高，先进先出，超过 [_maxPendingImages] 从最旧那端丢。
  ///
  /// ⛔ 以前只有一条 FIFO：在 NAS 图片目录里一路甩下去，沿途每个格子都排了一次整图
  /// 下载，停下来那一屏排在几百张之后。
  final Queue<String> _foregroundImageIds = Queue<String>();
  final Queue<String> _backgroundImageIds = Queue<String>();
  final Map<String, _ImageDerivationRequest> _pendingImages =
      <String, _ImageDerivationRequest>{};
  bool _drainingImages = false;

  static const int _maxForegroundImagePending = 128;

  /// 派生作业失败的负缓存。
  /// Key 为 `itemId:size:mtime:job`，job 取 'meta'、'thumb'、'fps'、'imgmeta' 或
  /// 'native'（安卓系统解码器办不成，见 [_deriveWithPlatformRetriever]）。
  /// 一个文件解不出元数据、或抓不出封面帧时记在这里；只要大小与修改时间没变，
  /// 就不再为它开 Player 白等原生解码超时（一次要等 [_metadataTimeout]）。
  ///
  /// ⛔ **有上限**：一个源可能有几万条，无上限的话这张表会随进程一直长。Dart 的
  /// `Set` 是插入序的，超了就从最旧的开始丢——丢掉的最坏结果只是那一条日后多重试
  /// 一次，而不是错误的结果。
  ///
  /// ⛔ 加新 job 种类时这个数要跟着涨：上限是按 **key 条数**算的，而一个条目最多
  /// 能占 job 种类那么多条 key。种类从 2（meta/thumb）涨到 4（+fps/imgmeta）时
  /// 这里忘了动，等于装得下的条目数当场减半、淘汰压力翻倍。
  static const int _maxFailedJobKeys = 5120;
  final Set<String> _failedJobKeys = <String>{};

  static String _jobKey(
    String itemId,
    int? size,
    int? modifiedAt,
    String job,
  ) => '$itemId:${size ?? -1}:${modifiedAt ?? -1}:$job';

  /// 读文件的权限回来了（「设备视频」重新授权）时加一：露在外面的卡片听它，
  /// 把之前因为没权限没做成的封面重新要一次。
  ///
  /// ⛔ 用 ValueNotifier 不用 Rx + ever：卡片一批批挂上又卸下，GetX 的 ever 在
  /// 最后一个订阅取消后再订阅会永久收不到（见 [[getx-ever-deaf-after-resubscribe]]）。
  final ValueNotifier<int> retryEpoch = ValueNotifier<int>(0);

  /// 读文件的权限刚恢复：没权限那段时间记下的失败都不作数（那时候是读不到，
  /// 不是文件坏了），清掉后让露在外面的卡片重新要封面。
  ///
  /// ⛔ 2026-12-09 用户报：「所有视频」不自动出封面，非得去「添加来源 › 扫描
  /// 设备视频」授权一次才出来。真因是媒体权限没了（系统自动撤销 / 重装），
  /// 抓帧全部 Permission denied 并记进负缓存；权限回来以后，已经露在外面的卡片
  /// 不会再问第二次。
  void retryAfterAccessRestored() {
    _failedJobKeys.clear();
    _accessEpoch++;
    retryEpoch.value++;
  }

  /// 每恢复一次权限加一。正在跑的那一条开跑时还没权限，它的失败不作数，
  /// 见 [_drain] 里的重跑。
  int _accessEpoch = 0;

  /// 「设备视频」因为没权限被标成离线：这时候它的条目一个也读不了，派生只会白开
  /// 播放器、再把失败记进负缓存。
  bool _accessBlocked(LocalMediaItem item) {
    if (item.sourceId != kAndroidMediaStoreSourceId) return false;
    try {
      return _repository.getSource(item.sourceId)?.offline ?? false;
    } catch (_) {
      return false;
    }
  }

  void _markThumbFailedSafely(LocalMediaItem item) {
    try {
      _repository.markThumbFailed(
        itemId: item.id,
        expectedSizeBytes: item.sizeBytes,
        expectedModifiedAt: item.modifiedAt,
      );
    } catch (e) {
      LogUtils.w('落「抓帧失败」标记失败：${item.name}: $e', _tag);
    }
  }

  void _markJobFailed(String itemId, int? size, int? modifiedAt, String job) {
    _failedJobKeys.add(_jobKey(itemId, size, modifiedAt, job));
    while (_failedJobKeys.length > _maxFailedJobKeys) {
      _failedJobKeys.remove(_failedJobKeys.first);
    }
  }

  /// 把这一条图片排进独立的图片派生队列（读取文件头宽高，毫秒级，不占用视频播放器资源）。
  ///
  /// [background] 的语义同 [enqueue]：扫描顺手补的走后台 FIFO，格子要的走前台。
  Future<void> enqueueImage(LocalMediaItem item, {bool background = false}) {
    if (item.missing) return Future<void>.value();
    if (DavPath.isDav(item.path) && _remoteBlocked(item.sourceId)) {
      return Future<void>.value();
    }

    final metaFailed = _failedJobKeys.contains(
      _jobKey(item.id, item.sizeBytes, item.modifiedAt, 'imgmeta'),
    );
    if (metaFailed) {
      return Future<void>.value();
    }

    final existing = _pendingImages[item.id];
    if (existing != null) {
      if (background) {
        existing.requestedInBackground = true;
      } else {
        existing.foregroundWaiters++;
        // 扫描先排了它，现在格子也要：从后台提到前台最前面。只挪还在后台队列里的，
        // 正在跑的那条不动（理由同 [enqueue]）。
        if (existing.inBackgroundQueue && _backgroundImageIds.remove(item.id)) {
          existing.inBackgroundQueue = false;
          _foregroundImageIds.addFirst(item.id);
          _trimForegroundImageQueue();
        }
      }
      return existing.completer.future;
    }

    final request = _ImageDerivationRequest(item);
    _pendingImages[item.id] = request;
    if (background) {
      request
        ..requestedInBackground = true
        ..inBackgroundQueue = true;
      _backgroundImageIds.add(item.id);
      _trimImageQueue();
    } else {
      request.foregroundWaiters = 1;
      _foregroundImageIds.addFirst(item.id);
      _trimForegroundImageQueue();
    }
    unawaited(_drainImages());
    return request.completer.future;
  }

  /// 格子不再需要这一条了（被回收 / 滑出视野）：还在前台队列里没开跑的就撤掉。
  ///
  /// 有别的格子也在等它时只减计数；扫描也要过它时退回后台队列末尾，不丢。
  /// 已经开跑的那条照常跑完。
  void cancelImage(String itemId) {
    final request = _pendingImages[itemId];
    if (request == null) return;
    if (request.foregroundWaiters > 0) request.foregroundWaiters--;
    if (request.foregroundWaiters > 0) return;
    if (request.inBackgroundQueue) return;
    if (!_foregroundImageIds.remove(itemId)) return;
    if (request.requestedInBackground) {
      request.inBackgroundQueue = true;
      _backgroundImageIds.add(itemId);
      _trimImageQueue();
      return;
    }
    _pendingImages.remove(itemId);
    if (!request.completer.isCompleted) request.completer.complete();
  }

  void _trimForegroundImageQueue() {
    while (_foregroundImageIds.length > _maxForegroundImagePending) {
      final droppedId = _foregroundImageIds.removeLast();
      final dropped = _pendingImages.remove(droppedId);
      // ⛔ completer 必须收尾，否则 `await ensureDerived(...)` 的格子永远挂着。
      if (dropped != null && !dropped.completer.isCompleted) {
        dropped.completer.complete();
      }
    }
  }

  /// 图片派生队列的长度上限。
  ///
  /// ⛔ 这条队列是 fire-and-forget 入的（扫描器逐批塞，见
  /// `local_media_scan_service` 的 `_enqueueDerivation`），本来就没有背压。
  /// 首扫一个五万张图的源会把五万个请求连同各自那份 [LocalMediaItem] 一起挂在
  /// 内存里，串行消费完之前一个都不释放——而这个 App 有原生层被系统杀掉的旧账。
  /// 视频那条队列同样无上限，只是视频的数量级小得多；把图片纳进来之后风险涨了
  /// 一个量级，先给这条封顶。
  ///
  /// 丢掉是安全的：被丢的条目 [LocalMediaItem.needsDerivedMetadata] 仍然为 true，
  /// 下次滚进视野照样会重新入队，只是晚一点补上分辨率。
  static const int _maxPendingImages = 3000;

  void _trimImageQueue() {
    while (_backgroundImageIds.length > _maxPendingImages) {
      // ⛔ 丢最旧的那端。
      final droppedId = _backgroundImageIds.removeFirst();
      final dropped = _pendingImages.remove(droppedId);
      // ⛔ completer 必须收尾，否则 `await enqueueImage(...)` 的调用方永远挂着。
      if (dropped != null && !dropped.completer.isCompleted) {
        dropped.completer.complete();
      }
    }
  }

  /// 把这一条排进派生队列。缩略图是 opt-in 的：一次扫描不该为了填列表就把每个
  /// 文件都解一遍。
  ///
  /// 返回的 future 在这一轮跑完时完成，**不带结果**。"到底有没有变化"不是这里
  /// 能回答的问题，见 [ensureDerived]。
  ///
  /// [background] 为真＝批量顺手补（扫描、下载同步），排在所有卡片请求之后，且队列满了
  /// 就不收，见 [_foregroundIds] 上的注释。
  Future<void> enqueue(
    LocalMediaItem item, {
    bool generateThumbnail = false,
    bool background = false,
  }) {
    if (item.missing || _accessBlocked(item)) return Future<void>.value();
    // ⛔ NAS 条目每派生一条都要走网络（拉同名图 / 开无头 Player 抽帧），只接
    // **前台**请求（卡片真的滚进了视野）。扫描发起的后台批量一律不入队：一个
    // 几千条的目录全排进来，NAS 慢的时候会把本地卡片的封面饿死。熔断中的源也不接。
    if (DavPath.isDav(item.path) &&
        (background || _remoteBlocked(item.sourceId))) {
      return Future<void>.value();
    }

    // 唯一分流点：图片走轻量文件头读取通道，不占用也不阻塞单条视频 Player 队列。
    if (item.kind == LocalMediaItemKind.image) {
      return enqueueImage(item, background: background);
    }

    final metaFailed = _failedJobKeys.contains(
      _jobKey(item.id, item.sizeBytes, item.modifiedAt, 'meta'),
    );
    final thumbFailed =
        item.thumbFailedAt != null ||
        _failedJobKeys.contains(
          _jobKey(item.id, item.sizeBytes, item.modifiedAt, 'thumb'),
        );
    // 这里只是一道**省事的预筛**：调用方手上的 [item] 可能是过期的行，判不准
    // "还剩哪些活"。真正的判据在 [_derive] 里（那儿重读了库），且这一道永远比
    // 那一道更保守——不会漏掉 [_derive] 还愿意干的活。
    if (generateThumbnail ? (metaFailed && thumbFailed) : metaFailed) {
      return Future<void>.value();
    }

    final existing = _pending[item.id];
    if (existing != null) {
      existing.generateThumbnail =
          existing.generateThumbnail || generateThumbnail;
      // 扫描先排了它，现在卡片滚进视野也要它：从后台提到前台最前面。
      // ⛔ 只有**还在后台队列里**的才挪。已经被 [_drain] 取走、正在跑的那条只改标：
      // 再往前台塞一份 id，它补抓帧重排时又会塞一份，同一条在队列里出现两次，
      // 白占前台的名额，还可能把真正排着的卡片从队尾挤掉。
      if (existing.background && !background) {
        existing.background = false;
        if (_backgroundIds.remove(item.id)) {
          _foregroundIds.addFirst(item.id);
          _trimForegroundQueue();
        }
      }
      return existing.completer.future;
    }

    if (background && _backgroundIds.length >= _maxBackgroundPending) {
      return Future<void>.value();
    }

    final request = _DerivationRequest(
      item,
      generateThumbnail: generateThumbnail,
      background: background,
    );
    _pending[item.id] = request;
    if (background) {
      _backgroundIds.add(item.id);
    } else {
      _foregroundIds.addFirst(item.id);
      _trimForegroundQueue();
    }
    unawaited(_drain());
    return request.completer.future;
  }

  void _trimForegroundQueue() {
    while (_foregroundIds.length > _maxForegroundPending) {
      final droppedId = _foregroundIds.removeLast();
      final dropped = _pending.remove(droppedId);
      // ⛔ completer 必须收尾，否则 `await ensureDerived(...)` 的卡片永远挂着。
      if (dropped != null && !dropped.completer.isCompleted) {
        dropped.completer.complete();
      }
    }
  }

  /// 暂停派生队列（引用计数，可嵌套）。暂停期间**不开任何无头 libmpv**，前台请求
  /// 也一样排着：播放器在前台时，用户看不到卡片墙，而两个 libmpv 同时解码正是原生层
  /// 被系统杀掉的高危形状。已经在跑的那一条会跑完。
  void pauseBackground() {
    _pauseDepth++;
    LogUtils.i('派生队列暂停（depth=$_pauseDepth）', _tag);
    _resumeTimer?.cancel();
    _resumeTimer = null;
    _resumeSignal ??= Completer<void>();
  }

  /// 与 [pauseBackground] 成对调用。计数归零后再等 [_resumeGrace] 才真的放行。
  void resumeBackground() {
    if (_pauseDepth == 0) return;
    _pauseDepth--;
    if (_pauseDepth > 0) return;
    _resumeTimer?.cancel();
    _resumeTimer = Timer(_resumeGrace, () {
      _resumeTimer = null;
      if (_pauseDepth > 0) return;
      LogUtils.i('派生队列恢复', _tag);
      final signal = _resumeSignal;
      _resumeSignal = null;
      if (signal != null && !signal.isCompleted) signal.complete();
    });
  }

  /// 清掉后台队列（扫描 / 下载同步顺手排的），被丢的请求一律收尾。前台队列与正在
  /// 跑的那一条不动。丢掉是安全的，理由同 [_foregroundIds] 上的注释。
  void clearBackground() {
    final dropped = _backgroundIds.toList(growable: false);
    _backgroundIds.clear();
    LogUtils.i('清空后台派生队列：丢弃 ${dropped.length} 条', _tag);
    for (final id in dropped) {
      final request = _pending.remove(id);
      if (request != null && !request.completer.isCompleted) {
        request.completer.complete();
      }
    }
  }

  Future<void> enqueueAll(
    Iterable<LocalMediaItem> items, {
    bool background = false,
  }) async {
    await Future.wait<void>([
      for (final item in items) enqueue(item, background: background),
    ]);
  }

  /// 把这一条缺的派生数据补齐：时长 / 宽高，以及（[generateThumbnail] 为真且
  /// 既没有 sidecar 也没有缓存缩略图时）抓一帧当封面。
  ///
  /// 返回值：库里那一行**比调用方手上这份更全**时返回它，否则返回 null。调用方据此
  /// 决定要不要**就地**重绘——⛔ 决定的不是"要不要刷新列表"：派生是行内变化，见
  /// [LocalMediaRepository.updateDerivedFields] 上的注释。
  ///
  /// ⛔ **判据是两份行的差，不能是"这一轮有没有写库"。** 后台扫描完全可能早在卡片
  /// 滚进视野之前就把派生结果写好了；那时这一轮确实什么都不用做，但调用方手上仍然
  /// 是入库那一刻的旧快照。按"有没有写库"判，那张卡会**永远**停在占位图和空角标上。
  Future<LocalMediaItem?> ensureDerived(
    LocalMediaItem item, {
    bool generateThumbnail = false,
  }) async {
    await enqueue(item, generateThumbnail: generateThumbnail);
    final latest = _repository.getItem(item.id);
    if (latest == null) return null;
    return _isRicherThan(latest, item) ? latest : null;
  }

  static bool _isRicherThan(LocalMediaItem latest, LocalMediaItem known) =>
      _gained(latest.durationMs, known.durationMs) ||
      _gained(latest.width, known.width) ||
      _gained(latest.height, known.height) ||
      _gained(latest.fps, known.fps) ||
      _gained(latest.thumbPath, known.thumbPath) ||
      _gained(latest.sidecarImagePath, known.sidecarImagePath) ||
      // 自定义封面文件丢了、派生把 thumb_is_custom 清回 0：路径没「多出来」，
      // 但该画的那张换成了同名图 / 新抓的帧，调用方手上那份还指着丢掉的文件。
      latest.thumbIsCustom != known.thumbIsCustom;

  /// 「多出来了」= 现在有值，且和调用方手上那份不是同一个值。
  static bool _gained(Object? latest, Object? known) =>
      latest != null && latest != known;

  Future<void> _drain() async {
    if (_draining) return;
    _draining = true;
    try {
      while (_foregroundIds.isNotEmpty || _backgroundIds.isNotEmpty) {
        // 暂停就停在取下一条之前：恢复后按那时的队列顺序取，期间提到前台的照样优先。
        while (_resumeSignal != null) {
          await _resumeSignal!.future;
        }
        if (_foregroundIds.isEmpty && _backgroundIds.isEmpty) break;
        final id = _foregroundIds.isNotEmpty
            ? _foregroundIds.removeFirst()
            : _backgroundIds.removeFirst();
        final request = _pending[id];
        if (request == null) continue;
        var threw = false;
        final accessEpoch = _accessEpoch;
        try {
          await _derive(request);
        } catch (error, stackTrace) {
          threw = true;
          // 整轮抛异常（基本只会来自 player.open 超时）＝这个文件根本打不开，
          // 两种作业都没戏，一起记。
          for (final job in const <String>['meta', 'thumb']) {
            _markJobFailed(
              request.item.id,
              request.item.sizeBytes,
              request.item.modifiedAt,
              job,
            );
          }
          LogUtils.e(
            '本地媒体派生失败：${request.item.path}',
            tag: _tag,
            error: error,
            stackTrace: stackTrace,
          );
        } finally {
          // ⛔ 这一轮跑到一半时才有人把 generateThumbnail 升上来（卡片滚进视野，
          // 正撞上扫描为同一条发起的元数据轮）——抓帧的决定点早就过去了，而两位
          // 调用方共享同一个 completer，那位会以为封面已经做过、再也不会来问第二
          // 次。补排一轮，且只补一轮。
          // ⛔ 这一轮开跑时还没权限、跑的途中权限回来了：它刚记下的失败是
          // 「读不到」不是「文件坏了」，而卡片补的那次请求已经并进了这一轮的
          // completer。作废它的失败记录、原样再跑一轮（只一轮）。
          final rerunForAccess =
              accessEpoch != _accessEpoch && !request.rerunAfterAccess;
          if (rerunForAccess) {
            request.rerunAfterAccess = true;
            request.thumbnailHandled = false;
            _failedJobKeys.removeWhere(
              (key) => key.startsWith('${request.item.id}:'),
            );
          }
          final needsThumbnailPass =
              !threw &&
              request.generateThumbnail &&
              !request.thumbnailHandled &&
              !request.requeuedForThumbnail;
          if (rerunForAccess) {
            _foregroundIds.addFirst(id);
          } else if (needsThumbnailPass) {
            request.requeuedForThumbnail = true;
            // 放回它所在那条队列的最前面：抓帧意图本来就是卡片刚提的。
            if (request.background) {
              _backgroundIds.addFirst(id);
            } else {
              _foregroundIds.addFirst(id);
            }
          } else {
            _pending.remove(id);
            if (!request.completer.isCompleted) request.completer.complete();
          }
        }
      }
    } finally {
      _draining = false;
      if (_foregroundIds.isNotEmpty || _backgroundIds.isNotEmpty) {
        unawaited(_drain());
      }
    }
  }

  Future<void> _drainImages() async {
    if (_drainingImages) return;
    _drainingImages = true;
    try {
      while (_foregroundImageIds.isNotEmpty || _backgroundImageIds.isNotEmpty) {
        // 与视频队列共用暂停信号：播放器在前台时图片这条（整读文件头 / 拉 NAS
        // 原图）也让路，恢复后按那时的队列顺序取。
        while (_resumeSignal != null) {
          await _resumeSignal!.future;
        }
        if (_foregroundImageIds.isEmpty && _backgroundImageIds.isEmpty) break;
        final String id;
        if (_foregroundImageIds.isNotEmpty) {
          id = _foregroundImageIds.removeFirst();
        } else {
          id = _backgroundImageIds.removeFirst();
        }
        final request = _pendingImages[id];
        if (request == null) continue;
        request.inBackgroundQueue = false;
        try {
          await _deriveImage(request);
        } catch (error, stackTrace) {
          _markJobFailed(
            request.item.id,
            request.item.sizeBytes,
            request.item.modifiedAt,
            'imgmeta',
          );
          LogUtils.e(
            '本地图片元数据派生失败：${request.item.path}',
            tag: _tag,
            error: error,
            stackTrace: stackTrace,
          );
        } finally {
          _pendingImages.remove(id);
          if (!request.completer.isCompleted) request.completer.complete();
        }
      }
    } finally {
      _drainingImages = false;
      if (_foregroundImageIds.isNotEmpty || _backgroundImageIds.isNotEmpty) {
        unawaited(_drainImages());
      }
    }
  }

  Future<void> _deriveImage(_ImageDerivationRequest request) async {
    final current = _repository.getItem(request.item.id);
    if (current == null || current.missing) return;

    final needWidth = current.width == null;
    final needHeight = current.height == null;
    // NAS 图片的缩略图只存在本机缓存里：系统清缓存后宽高还在、文件没了，
    // 只看宽高的话这张格子永远是占位图。⛔ 判文件在不在，不判库里有没有路径。
    final needRemoteThumb =
        DavPath.isDav(current.path) && !await _exists(current.thumbPath);
    final metaBlocked =
        (!needWidth && !needHeight && !needRemoteThumb) ||
        _failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'imgmeta'),
        );
    if (metaBlocked) return;

    // ⛔ `ImmutableBuffer.fromFilePath` 不解码，但会把**整个文件**读进内存。
    // 一张几十 MB 的巨图就是几十 MB 的瞬时峰值，而这个 App 本来就有原生层被
    // 系统杀掉的旧账。宽高只是拿来排序的锦上添花，不值得为它冒 OOM 的风险：
    // 超过闸门的直接放弃，那一条的分辨率留空（排序时按"未知"排到最后）。
    //
    // 64MB 的取法：白名单里的格式（jpg/png/webp/avif）就算 8K 分辨率也很少
    // 超过 50MB，能越过这条线的基本是不该出现在图库里的东西。
    //
    // ⛔ 这道闸必须排在摸文件**之前**。`size_bytes` 库里就有，而下面那几步里
    // [_materializePath] 会为 content:// 条目拷贝整个文件、`_statFile` 还要
    // 两次系统调用——为一次注定被这道闸拦下的派生付这笔钱是纯浪费，而
    // [needsDerivedMetadata] 对这类条目恒为 true，每次滚进视野都要重付一遍。
    // 「太大」是文件指纹决定的确定性结论，进负缓存（与"拿不到路径"那种暂时性
    // 故障不同）。
    const int maxImageBytesForProbe = 64 * 1024 * 1024;
    if ((current.sizeBytes ?? 0) > maxImageBytesForProbe) {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'imgmeta',
      );
      LogUtils.d('图片过大跳过分辨率派生 ${current.name}：${current.sizeBytes} 字节', _tag);
      return;
    }

    if (DavPath.isDav(current.path)) {
      await _deriveRemoteImage(current);
      return;
    }

    final playbackTarget = current.resolvePlaybackTarget();
    final playablePath = await _materializePath(playbackTarget);
    if (playablePath == null) return;
    final contentUri = _isContentUri(playbackTarget);
    final initialStat = await _statFile(playablePath);
    if (initialStat == null ||
        current.sizeBytes == null ||
        current.modifiedAt == null ||
        current.sizeBytes != initialStat.size ||
        (!contentUri &&
            !_fingerprintMatches(
              sizeBytes: current.sizeBytes,
              modifiedAt: current.modifiedAt,
              stat: initialStat,
            ))) {
      return;
    }

    int? width;
    int? height;
    ui.ImmutableBuffer? buffer;
    ui.ImageDescriptor? descriptor;
    try {
      buffer = await ui.ImmutableBuffer.fromFilePath(playablePath);
      descriptor = await ui.ImageDescriptor.encoded(buffer);
      width = descriptor.width;
      height = descriptor.height;
    } catch (e) {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'imgmeta',
      );
      LogUtils.w('读取图片分辨率失败：${current.path}: $e', _tag);
      return;
    } finally {
      descriptor?.dispose();
      buffer?.dispose();
    }

    final finalStat = await _statFile(playablePath);
    if (finalStat == null ||
        finalStat.size != initialStat.size ||
        (!contentUri &&
            finalStat.modified.millisecondsSinceEpoch !=
                initialStat.modified.millisecondsSinceEpoch)) {
      return;
    }

    if (width > 0 && height > 0) {
      _repository.updateDerivedFields(
        itemId: current.id,
        expectedSizeBytes: current.sizeBytes,
        expectedModifiedAt: current.modifiedAt,
        width: width,
        height: height,
      );
      LogUtils.d('图片派生完成 ${current.name}：${width}x$height', _tag);
    } else {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'imgmeta',
      );
    }
  }

  // ── NAS（WebDAV）条目 ────────────────────────────────────────────────────
  //
  // 字节一律走本机网关（`WebDavService.gatewayUrlForItem`）：鉴权、证书、绕代理
  // 都在网关里。封面只落**本机缓存**里的文件（`thumb_path`），远端路径绝不交给
  // `Image.file`。文件指纹（大小 / 修改时间）取库里的——它来自 PROPFIND，本来就是
  // 这一份的指纹，不存在「库里那份说的不是磁盘上这个」的问题。

  /// 同名图 / 图片原图拉进缓存的上限。封面不值得为一张巨图拉几十 MB。
  static const int _remoteCoverMaxBytes = 20 * 1024 * 1024;
  static const int _remoteImageMaxBytes = 32 * 1024 * 1024;

  /// 同一个源连续失败这么多次就熔断一阵：NAS 掉线时别让每张滚进视野的卡片都去
  /// 撞一次网络超时、占着串行的派生队列。
  static const int _remoteFailureThreshold = 3;
  static const Duration _remoteBlockDuration = Duration(minutes: 5);
  final Map<String, int> _remoteFailures = <String, int>{};
  final Map<String, DateTime> _remoteBlockedUntil = <String, DateTime>{};

  bool _remoteBlocked(String sourceId) {
    final until = _remoteBlockedUntil[sourceId];
    if (until == null) return false;
    if (DateTime.now().isBefore(until)) return true;
    _remoteBlockedUntil.remove(sourceId);
    return false;
  }

  void _remoteSucceeded(String sourceId) => _remoteFailures.remove(sourceId);

  void _remoteFailed(String sourceId) {
    final count = (_remoteFailures[sourceId] ?? 0) + 1;
    if (count < _remoteFailureThreshold) {
      _remoteFailures[sourceId] = count;
      return;
    }
    _remoteFailures.remove(sourceId);
    _remoteBlockedUntil[sourceId] = DateTime.now().add(_remoteBlockDuration);
    LogUtils.w('NAS 派生连续失败，暂停该源 ${_remoteBlockDuration.inMinutes} 分钟', _tag);
  }

  /// 网关上的一张 NAS 图片 → 本机的缩略图（缩到长边 640 再落盘，命名同自动缩略图）。
  ///
  /// 原图只作中转：拉下来、读宽高、缩放、删掉。不把几十 MB 的原图当缩略图存——
  /// 几百张图的目录会让缓存目录线性涨。
  Future<
    ({GatewayFetchResult result, String? thumbPath, int? width, int? height})
  >
  _remoteImageToThumbnail(
    LocalMediaItem item, {
    required String davPath,
    required int maxBytes,
  }) async {
    final String url;
    try {
      url = await WebDavService.instance.gatewayUrlFor(
        _repository.getSource(item.sourceId) ??
            (throw const WebDavUnavailable(LocalMediaRemoteState.unreachable)),
        davPath,
      );
    } catch (e) {
      LogUtils.w('NAS 文件取不到网关地址：$e', _tag);
      return (
        result: GatewayFetchResult.failed,
        thumbPath: null,
        width: null,
        height: null,
      );
    }
    final directory = await _thumbnailPath();
    final download = File(
      p.join(
        directory,
        'dl-${sha1.convert(utf8.encode('$davPath\u0000${item.id}')).toString()}',
      ),
    );
    final fetched = await fetchGatewayFileTo(url, download, maxBytes: maxBytes);
    if (fetched != GatewayFetchResult.ok) {
      return (result: fetched, thumbPath: null, width: null, height: null);
    }
    try {
      // ⛔ 原图直接从文件进引擎（`fromFilePath`），不先 `readAsBytes` 进 Dart 堆：
      // 以前一张 32MB 的原图在内存里同时有三份（Dart 堆 + 读宽高的 buffer + 缩放
      // 时 `instantiateImageCodec` 再拷一份）。
      final thumb = await _thumbnailFromFile(download);
      if (thumb == null) {
        LogUtils.w('读取 NAS 图片失败：${item.name}', _tag);
        return (
          result: GatewayFetchResult.ok,
          thumbPath: null,
          width: null,
          height: null,
        );
      }
      final thumbPath = await _writeThumbnail(
        item,
        sizeBytes: item.sizeBytes ?? 0,
        modifiedAt: item.modifiedAt ?? 0,
        bytes: thumb.bytes,
        extension: thumb.extension,
      );
      return (
        result: GatewayFetchResult.ok,
        thumbPath: thumbPath,
        width: thumb.width,
        height: thumb.height,
      );
    } finally {
      await download.delete().catchError((_) => download);
    }
  }

  /// NAS 图片：拉下来读宽高、缩成缩略图。
  ///
  /// ⛔ 失败分两种处理：「太大 / 解不出」是这个文件自己的确定性结论，记负缓存；
  /// 「没拉到」多半是网络暂时不好（NAS 硬盘休眠唤醒就要十几秒），只计熔断，
  /// 下次滚进视野还会再试。
  Future<void> _deriveRemoteImage(LocalMediaItem current) async {
    // ⛔ 熔断不能只在入队时查：熔断打开之前已经排进来的请求，出队时照样会去撞
    // 掉线的 NAS，一条一条吃满网络超时。不记负缓存，熔断解除后再滚进视野会重来。
    if (_remoteBlocked(current.sourceId)) return;
    final outcome = await _remoteImageToThumbnail(
      current,
      davPath: current.path,
      maxBytes: _remoteImageMaxBytes,
    );
    LogUtils.d(
      'NAS 图片派生 ${current.name}：${outcome.result.name} '
      '${outcome.width}x${outcome.height} thumb=${outcome.thumbPath != null}',
      _tag,
    );
    switch (outcome.result) {
      case GatewayFetchResult.failed:
        _remoteFailed(current.sourceId);
        return;
      case GatewayFetchResult.tooLarge:
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'imgmeta',
        );
        return;
      case GatewayFetchResult.ok:
        _remoteSucceeded(current.sourceId);
    }
    if (outcome.thumbPath == null) {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'imgmeta',
      );
      return;
    }
    final updated = _repository.updateDerivedFields(
      itemId: current.id,
      expectedSizeBytes: current.sizeBytes,
      expectedModifiedAt: current.modifiedAt,
      width: outcome.width,
      height: outcome.height,
      thumbPath: outcome.thumbPath,
    );
    // NAS 目录的封面只能来自拉进本机的缩略图（扫描器不给远端路径当封面）。
    if (updated) _backfillFolderCover(current);
  }

  /// NAS 视频：有同名图就拉同名图当封面；时长 / 宽高 / 缺封面时的抽帧，开一个
  /// 无头 Player 连网关。
  Future<void> _deriveRemoteVideo(
    _DerivationRequest request,
    LocalMediaItem current,
  ) async {
    // 同 [_deriveRemoteImage]：熔断打开后，已经排进来的请求出队时也不再撞网络。
    if (_remoteBlocked(current.sourceId)) {
      // 这一轮对「抓不抓帧」的决定就是「不抓」，别让 [_drain] 再补排一轮。
      if (request.generateThumbnail) request.thumbnailHandled = true;
      return;
    }
    var thumbAvailable = await _exists(current.thumbPath);
    final remoteSidecar = current.sidecarImagePath;
    // 同名图在远端：只要它在，就不为封面抽帧（与本地同一规则）。先把它拉进来。
    var sidecarAvailable = false;
    if (remoteSidecar != null && DavPath.isDav(remoteSidecar)) {
      sidecarAvailable = true;
      if (!thumbAvailable) {
        final outcome = await _remoteImageToThumbnail(
          current,
          davPath: remoteSidecar,
          maxBytes: _remoteCoverMaxBytes,
        );
        final thumbPath = outcome.thumbPath;
        if (thumbPath != null) {
          final updated = _repository.updateDerivedFields(
            itemId: current.id,
            expectedSizeBytes: current.sizeBytes,
            expectedModifiedAt: current.modifiedAt,
            thumbPath: thumbPath,
          );
          thumbAvailable = true;
          if (updated) _backfillFolderCover(current);
        } else {
          // 同名图拉不下来（太大 / 掉线 / 解不出）：退回抽帧，别让这张卡永远空着。
          if (outcome.result == GatewayFetchResult.failed) {
            _remoteFailed(current.sourceId);
          }
          sidecarAvailable = false;
        }
      }
    }

    final metaProbed = current.metaProbedAt != null;
    final needDuration = current.durationMs == null && !metaProbed;
    final needWidth = current.width == null && !metaProbed;
    final needHeight = current.height == null && !metaProbed;
    final needThumbnail =
        request.generateThumbnail &&
        !sidecarAvailable &&
        !thumbAvailable &&
        current.thumbFailedAt == null;
    if (request.generateThumbnail) request.thumbnailHandled = true;
    final metaBlocked =
        (!needDuration && !needWidth && !needHeight) ||
        _failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'meta'),
        );
    final thumbBlocked =
        !needThumbnail ||
        _failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'thumb'),
        );
    // NAS 上从不为帧率开 Player，但「探测过帧率」必须落标：不落的话
    // [LocalMediaItem.needsDerivedMetadata] 对 NAS 视频恒为 true，卡片「封面有了、
    // 元数据也齐了就不问」那道短路永远不成立，每次露出来都要白排一趟串行队列。
    final markFpsProbed = current.fps == null && current.fpsProbedAt == null;
    if (metaBlocked && thumbBlocked) {
      // 帧率与 VR 线索：前者要开 Player 读，NAS 上不值得单为它开；后者只看文件名。
      if (current.vrFormatJson == null || markFpsProbed) {
        try {
          String? vrFormatJson;
          if (current.vrFormatJson == null) {
            vrFormatJson = (await _deriveVrHints(current.name, null)).toJson();
          }
          _repository.updateDerivedFields(
            itemId: current.id,
            expectedSizeBytes: current.sizeBytes,
            expectedModifiedAt: current.modifiedAt,
            vrFormatJson: vrFormatJson,
            fpsProbed: markFpsProbed,
          );
        } catch (_) {}
      }
      return;
    }
    if (current.sizeBytes == null || current.modifiedAt == null) return;

    final String url;
    try {
      url = await WebDavService.instance.gatewayUrlForItem(current.id);
    } catch (e) {
      LogUtils.w('NAS 视频取不到网关地址：$e', _tag);
      _remoteFailed(current.sourceId);
      return;
    }

    final now = DateTime.now();
    final sinceLastPlayer = now.difference(_lastPlayerReleasedAt);
    var cooldown = sinceLastPlayer < _playerCooldown
        ? _playerCooldown - sinceLastPlayer
        : Duration.zero;
    final stuckWait = _stuckPlayerUntil.difference(now);
    if (stuckWait > cooldown) cooldown = stuckWait;
    if (cooldown > Duration.zero) await Future<void>.delayed(cooldown);
    final player = LivePlayers.create(
      label: 'NAS 派生',
      mpvWarnings: false,
      configuration: const PlayerConfiguration(
        bufferSize: _derivationBufferBytes,
      ),
    );
    try {
      await _configureHeadlessPlayer(
        player,
        maxFrameDimension: _thumbnailFilterMaxDimension,
        preciseSeek: false,
      );
      final platform = player.platform;
      if (platform is NativePlayer) {
        // ⛔ 网关在回环地址上，mpv 默认 60s 的网络超时太长：NAS 卡住时这个 Player
        // 会一直占着「同一时刻只有一个无头 Player」的名额（`.timeout` 打断不了
        // FFI 调用，见 [_nativeCallTimeout] 那一段）。
        await platform.setProperty('network-timeout', '10');
      }
      await player.open(Media(url), play: false).timeout(_nativeCallTimeout);

      final metadata = await Future.wait<Object?>([
        needDuration ? _readDuration(player) : Future<Duration?>.value(),
        (needWidth || needHeight || needThumbnail)
            ? _readWidth(player)
            : Future<int?>.value(),
        (needWidth || needHeight || needThumbnail)
            ? _readHeight(player)
            : Future<int?>.value(),
      ]);
      final duration = metadata[0] as Duration?;
      final width = metadata[1] as int?;
      final height = metadata[2] as int?;
      final effectiveDuration =
          duration ??
          (current.durationMs != null
              ? Duration(milliseconds: current.durationMs!)
              : null);

      Uint8List? thumbnailBytes;
      if (needThumbnail && !thumbBlocked) {
        thumbnailBytes = await _captureThumbnail(
          player,
          candidates: coverCandidatesFor(current.id, effectiveDuration),
        );
      }

      String? vrFormatJson;
      if (current.vrFormatJson == null) {
        try {
          vrFormatJson = (await _deriveVrHints(current.name, null)).toJson();
        } catch (_) {}
      }

      String? thumbPath;
      if (thumbnailBytes != null && thumbnailBytes.isNotEmpty) {
        final scaled = await _scaleThumbnail(thumbnailBytes);
        thumbPath = await _writeThumbnail(
          current,
          sizeBytes: current.sizeBytes!,
          modifiedAt: current.modifiedAt!,
          bytes: scaled.bytes,
          extension: scaled.extension,
        );
      }

      final updated = _repository.updateDerivedFields(
        itemId: current.id,
        expectedSizeBytes: current.sizeBytes,
        expectedModifiedAt: current.modifiedAt,
        fpsProbed: markFpsProbed,
        durationMs: duration?.inMilliseconds,
        width: width,
        height: height,
        thumbPath: thumbPath,
        vrFormatJson: vrFormatJson,
      );
      if (thumbPath != null && updated) _backfillFolderCover(current);
      LogUtils.d(
        'NAS 派生完成 ${current.name}：duration=${duration?.inMilliseconds} '
        '${width}x$height thumb=${thumbPath != null}',
        _tag,
      );

      // ⛔ 一样都没读到 = 多半根本没连上（NAS 休眠唤醒、网关回 401/502、超时），
      // 不是「这个文件解不出」。这种只计熔断：写了 meta_probed 就**跨重启**再也
      // 不补，这张卡永远没有时长和分辨率。
      final nothingRead =
          (needDuration || needWidth || needHeight || needThumbnail) &&
          duration == null &&
          width == null &&
          height == null;
      if (nothingRead) {
        _remoteFailed(current.sourceId);
        return;
      }
      final metaKnown =
          (current.durationMs != null || duration != null) &&
          (current.width != null || width != null) &&
          (current.height != null || height != null);
      if ((needDuration || needWidth || needHeight) && !metaKnown) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'meta',
        );
        _markMetaProbedSafely(current.id);
      }
      if (needThumbnail && (thumbnailBytes == null || thumbnailBytes.isEmpty)) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'thumb',
        );
      }
      _remoteSucceeded(current.sourceId);
    } catch (e) {
      LogUtils.w('NAS 视频派生失败：${current.name}: $e', _tag);
      _remoteFailed(current.sourceId);
    } finally {
      try {
        await player.dispose().timeout(_nativeCallTimeout);
        _lastPlayerReleasedAt = DateTime.now();
      } catch (e) {
        _stuckPlayerUntil = DateTime.now().add(_stuckPlayerCooldown);
        LogUtils.w('无头 Player dispose 超时，延后下一次开 Player: $e', _tag);
      }
    }
  }

  Future<void> _derive(_DerivationRequest request) async {
    final current = _repository.getItem(request.item.id);
    if (current == null || current.missing) return;
    if (DavPath.isDav(current.path)) {
      await _deriveRemoteVideo(request, current);
      return;
    }

    final sidecarAvailable = await _exists(current.sidecarImagePath);
    final thumbAvailable = await _exists(current.thumbPath);
    // ⛔ 用户挑的封面存在缓存目录里，系统清缓存就没了。标还留着 1 的话，
    // [LocalMediaItem.coverImagePath] 永远指着那个不存在的文件（连同名图都压过），
    // 而下面的规则因为同名图在就不抓帧——这张卡永远是坏图。把标清回 0，按常规
    // 规则退回同名图，没有同名图就照常重抓一帧。
    if (current.thumbIsCustom && !thumbAvailable) {
      try {
        _repository.updateDerivedFields(
          itemId: current.id,
          expectedSizeBytes: current.sizeBytes,
          expectedModifiedAt: current.modifiedAt,
          thumbIsCustom: false,
        );
      } catch (e) {
        LogUtils.w('清除失效的自定义封面标记失败：${current.name}: $e', _tag);
      }
    }
    // 时长/宽高探测过（`meta_probed_at`）就不再为它们开 Player，理由同下面的帧率。
    final metaProbed = current.metaProbedAt != null;
    final needDuration = current.durationMs == null && !metaProbed;
    final needWidth = current.width == null && !metaProbed;
    final needHeight = current.height == null && !metaProbed;
    // ⛔ 「探测过了」是**库里**的一列，不是内存负缓存。内存那份随进程清零，挡不住
    // 「每次冷启动都为容器不写帧率的文件重付一遍 0.72 秒轮询」——一个 138 条的库
    // 若有一半读不出，就是每次开 App 白占约 50 秒串行队列，期间用户滚到的卡片全在
    // 后面排队等缩略图。两道都留着：库里那列管跨重启，内存那份管本轮重复入队。
    final needFps =
        current.fps == null &&
        current.fpsProbedAt == null &&
        !_failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'fps'),
        );
    final needThumbnail =
        request.generateThumbnail &&
        !sidecarAvailable &&
        !thumbAvailable &&
        current.thumbFailedAt == null;
    // 这一轮已经对"抓不抓帧"做过决定了。之后再有人把 [_DerivationRequest
    // .generateThumbnail] 升上来，这一轮回不了头——由 [_drain] 补排一轮。
    if (request.generateThumbnail) request.thumbnailHandled = true;

    // ⛔ 负缓存的判据必须落在这里，不能只落在 [enqueue]：那边看到的是调用方手上
    // 那份可能过期的行，判不出"这一轮到底还有没有活要干"。于是
    // 「元数据齐全、但抓帧怎么都失败」的文件（封面帧解不出来的容器）会因为
    // meta 没失败过而永不跳过——每次滚进视野都白开一次 Player、白跑一次抓帧。
    // 规则：**这一轮要干的每件事都已经被堵死，才不干**。
    final metaBlocked =
        (!needDuration && !needWidth && !needHeight && !needFps) ||
        _failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'meta'),
        );
    final thumbBlocked =
        !needThumbnail ||
        _failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'thumb'),
        );
    if (metaBlocked && thumbBlocked) return;

    // ⛔ 摸文件必须排在上面那道闸后面。`content://` 条目的 [_materializePath] 会把
    // **整个视频文件**拷进缓存目录（mpv 放不了 content:// URI），为一次注定被跳过
    // 的派生付这笔钱是纯粹的浪费——几 GB 的片子还会把 15 秒超时耗光、在缓存里留下
    // 半截文件。
    // ⛔ 拿不到可播路径（provider 报错、磁盘满）**刻意不进负缓存**：那是暂时性
    // 故障，而负缓存的 key 是文件指纹——指纹不变就永远解不开，等于因为一次磁盘满
    // 把这个文件的封面永久判死。重试的代价被串行队列和 [_nativeCallTimeout] 兜着。
    final playbackTarget = current.resolvePlaybackTarget();
    // ⛔ content:// 不再整片拷进缓存再开 Player：时长/宽高 MediaStore 自己就有（扫描
    // 时已写库），封面走系统缩略图接口。以前为了一张封面把几 GB 的片子整个拷一遍，
    // Dart 侧的超时还取消不了原生那边的拷贝。
    if (_isContentUri(playbackTarget)) {
      await _deriveContentUri(
        request,
        current,
        uri: playbackTarget,
        needMeta: !metaBlocked,
        needFps: needFps,
        needThumbnail: !thumbBlocked,
      );
      return;
    }
    final playablePath = await _materializePath(playbackTarget);
    if (playablePath == null) return;
    final contentUri = _isContentUri(playbackTarget);
    final initialStat = await _statFile(playablePath);
    // 指纹对不上 = 库里那份说的不是磁盘上这个文件，派生结果安不上去。
    // ⛔ 这条不算"派生失败"，不进负缓存：文件是被换掉了，新的那份还没试过。
    if (initialStat == null ||
        current.sizeBytes == null ||
        current.modifiedAt == null ||
        current.sizeBytes != initialStat.size ||
        (!contentUri &&
            !_fingerprintMatches(
              sizeBytes: current.sizeBytes,
              modifiedAt: current.modifiedAt,
              stat: initialStat,
            ))) {
      return;
    }

    // ⭐ 安卓先走系统解码器，办不成才开 libmpv，见 [_deriveWithPlatformRetriever]。
    if (GetPlatform.isAndroid &&
        await _deriveWithPlatformRetriever(
          request,
          current,
          playablePath: playablePath,
          initialStat: initialStat,
          needDuration: needDuration,
          needWidth: needWidth,
          needHeight: needHeight,
          needFps: needFps,
          coverAlreadyThere: sidecarAvailable || thumbAvailable,
        )) {
      return;
    }

    final now = DateTime.now();
    final sinceLastPlayer = now.difference(_lastPlayerReleasedAt);
    var cooldown = sinceLastPlayer < _playerCooldown
        ? _playerCooldown - sinceLastPlayer
        : Duration.zero;
    final stuckWait = _stuckPlayerUntil.difference(now);
    if (stuckWait > cooldown) cooldown = stuckWait;
    if (cooldown > Duration.zero) await Future<void>.delayed(cooldown);
    final player = LivePlayers.create(
      label: '本机派生',
      mpvWarnings: false,
      configuration: const PlayerConfiguration(
        bufferSize: _derivationBufferBytes,
      ),
    );
    try {
      // ⛔⭐ 没有这一句，这个服务**一件事都做不成**（真机实证 2026-09-10：库里
      // 每一条的 `width/height/thumb_path` 全是 NULL，缩略图缓存目录压根没被建出来）。
      //
      // media_kit 建 `Player()` 时默认下 `vid=no`，它自己的注释逐字写着
      // 「prevent redundant video decoding」，并注明 `VideoController` 挂上来时
      // 才会改成 `vid=auto`（`media_kit/lib/src/player/native/player/real.dart`）。
      // 而这里是**无头**派生，永远不会有 VideoController 来挂——于是视频轨从头到尾
      // 没被解码过：`stream.width/height` 一个值都不发，`screenshot-raw` 也没有帧
      // 可抓。唯一还能出结果的是时长，因为那来自解复用器、不需要解码——这正好
      // 解释了真机上「有时长、没分辨率、没封面」那个形状。
      //
      // ⛔ 不能改成挂一个 `VideoController` 了事：那会给每一次派生都建一块纹理，
      // 而这条队列是为了在后台批量过文件用的。只把解码打开，输出仍留在 `vo=null`。
      await _configureHeadlessPlayer(
        player,
        maxFrameDimension: _thumbnailFilterMaxDimension,
        // 自动封面只要「大概那个位置的一帧」，落在关键帧上就够了。
        preciseSeek: false,
      );
      await player
          .open(Media(playablePath), play: false)
          .timeout(_nativeCallTimeout);

      final durationFuture = needDuration
          ? _readDuration(player)
          : Future<Duration?>.value();
      final needsVideoParams = needWidth || needHeight || needThumbnail;
      final widthFuture = needsVideoParams
          ? _readWidth(player)
          : Future<int?>.value();
      final heightFuture = needsVideoParams
          ? _readHeight(player)
          : Future<int?>.value();
      final fpsFuture = needFps ? _readFps(player) : Future<double?>.value();

      final metadata = await Future.wait<Object?>([
        durationFuture,
        widthFuture,
        heightFuture,
        fpsFuture,
      ]);
      final duration = metadata[0] as Duration?;
      final width = metadata[1] as int?;
      final height = metadata[2] as int?;
      final fps = metadata[3] as double?;

      // ⛔ 一样都没读到 = 文件多半根本没打开（权限被撤销、盘暂时读不到），不是
      // 「这个文件解不出」。同 NAS 那条路的 nothingRead：这种只记内存负缓存，
      // **不往库里落「探测过」**——落了就跨重启再也不补（2026-12-09 权限被撤销
      // 那次，整批文件的 fps_probed_at 被写上、帧率角标从此不出）。
      // 判据连 player.state 一起看：库里已有时长时这一轮不读时长，但只要文件
      // 打开了，时长 / 宽高事件照样会把 state 填上——容器不写帧率的正常文件不会
      // 被误判成「没打开」，否则它每次冷启动都要重探一遍帧率。
      final fileOpened =
          duration != null ||
          width != null ||
          height != null ||
          fps != null ||
          player.state.duration > Duration.zero ||
          (player.state.width ?? 0) > 0;
      if (!fileOpened) {
        LogUtils.w('无头 Player 一项都没读到，按暂时性失败处理：${current.name}', _tag);
      }

      // ⛔ 抓帧位置要用「这个文件的时长」，不是「这一轮读到的时长」。
      // 两者只在 needDuration 为真时相等：库里已有时长时 [durationFuture] 是
      // `Future.value()`，[duration] 恒为 null，[coverPositionFor] 的 totalMs
      // 算成 0 直接返回 null → 不 seek → 抓第 0 帧，也就是那一屏黑卡片。
      //
      // 真机上这条必然发生：扫描器先用 `enqueue`（generateThumbnail: false）
      // 把全库元数据补齐，缩略图要等下一次卡片滚进视野才生成——那时 duration
      // 早就在库里了。于是**第二次启动之后的所有自动封面都是黑的**，而
      // [coverPositionFor] 那一大段注释正是为了防这件事写的。
      final effectiveDuration =
          duration ??
          (current.durationMs != null
              ? Duration(milliseconds: current.durationMs!)
              : null);

      Uint8List? thumbnailBytes;
      // A second request may upgrade a metadata-only request's generateThumbnail flag
      // while the player is open, so read request.generateThumbnail immediately before capturing.
      if (request.generateThumbnail &&
          !sidecarAvailable &&
          !thumbAvailable &&
          current.thumbFailedAt == null) {
        request.thumbnailHandled = true;
        thumbnailBytes = await _captureThumbnail(
          player,
          candidates: coverCandidatesFor(current.id, effectiveDuration),
        );
      }

      String? vrFormatJson;
      if (current.vrFormatJson == null) {
        try {
          final hints = await _deriveVrHints(current.name, playablePath);
          vrFormatJson = hints.toJson();
        } catch (error) {
          LogUtils.w('本地媒体推断 VR 线索失败：${current.name}: $error', _tag);
        }
      }

      final finalStat = await _statFile(playablePath);
      if (finalStat == null ||
          finalStat.size != initialStat.size ||
          (!contentUri &&
              finalStat.modified.millisecondsSinceEpoch !=
                  initialStat.modified.millisecondsSinceEpoch)) {
        return;
      }

      String? thumbPath;
      if (thumbnailBytes != null && thumbnailBytes.isNotEmpty) {
        // mpv 滤镜已经缩到长边 640、截图就是 JPEG：原样落盘，不再解码转 PNG
        // （滤镜被拒、截出原尺寸时才会缩放）。
        final scaled = await _scaleThumbnail(thumbnailBytes);
        thumbPath = await _writeThumbnail(
          current,
          sizeBytes: finalStat.size,
          modifiedAt: finalStat.modified.millisecondsSinceEpoch,
          bytes: scaled.bytes,
          extension: scaled.extension,
        );
      }

      final updated = _repository.updateDerivedFields(
        itemId: current.id,
        expectedSizeBytes: current.sizeBytes,
        expectedModifiedAt: current.modifiedAt,
        durationMs: duration?.inMilliseconds,
        width: width,
        height: height,
        fps: fps,
        // 这一轮真的去探过帧率就落标，**读没读出来都落**：读不出说明这个容器
        // 根本不写帧率，下次冷启动再试一遍也是同样的结果。
        // ⛔ 唯一的例外是文件根本没打开（[fileOpened]），见上。
        fpsProbed: needFps && fileOpened,
        thumbPath: thumbPath,
        vrFormatJson: vrFormatJson,
      );

      // ⭐ 缩略图落库后回填目录封面：
      // 纯视频目录通常没有独立图片，借用本目录首个生成缩略图的视频作为封面；
      // 然后本级连同全部祖先按「借子目录封面」重算一遍。
      if (thumbPath != null && thumbPath.isNotEmpty && updated) {
        _backfillFolderCover(current);
      }

      // 这一行是留给真机核查的抓手：上一版「一件事都没做成」之所以能一直没被
      // 发现，就是因为整条派生链路成功时一声不吭，只有异常才有日志。
      LogUtils.d(
        '派生完成 ${current.name}：'
        'duration=${duration?.inMilliseconds} ${width}x$height '
        'fps=$fps '
        'thumb=${thumbPath != null} '
        'vr=${vrFormatJson != null}',
        _tag,
      );

      if (needDuration || needWidth || needHeight) {
        final durationKnown = current.durationMs != null || duration != null;
        final widthKnown = current.width != null || width != null;
        final heightKnown = current.height != null || height != null;
        if (!(durationKnown && widthKnown && heightKnown)) {
          _markJobFailed(
            current.id,
            current.sizeBytes,
            current.modifiedAt,
            'meta',
          );
          // 内存负缓存冷启动就清零；库里落一笔，扫描与下载同步据此不再为它排队。
          // 文件根本没打开时不落，见 [fileOpened]。
          if (fileOpened) _markMetaProbedSafely(current.id);
        }
      }

      if (needFps && (fps == null && current.fps == null)) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'fps',
        );
      }

      if (needThumbnail && (thumbnailBytes == null || thumbnailBytes.isEmpty)) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'thumb',
        );
        // 内存负缓存冷启动就清零；文件确实打开了却一帧都没拿到，才是「这个文件
        // 抓不出」，落库跨重启不再试。没打开的不落，见 [fileOpened]。
        if (fileOpened) _markThumbFailedSafely(current);
      }
    } finally {
      try {
        await player.dispose().timeout(_nativeCallTimeout);
        _lastPlayerReleasedAt = DateTime.now();
      } catch (e) {
        // ⛔ dispose 超时＝原生层卡住，那个实例其实还活着：不能当成「刚释放」，
        // 否则下一条 150ms 后就叠开一个新的。改成多等一整段再开。
        _stuckPlayerUntil = DateTime.now().add(_stuckPlayerCooldown);
        LogUtils.w('无头 Player dispose 超时，延后下一次开 Player: $e', _tag);
      }
    }
  }

  /// 安卓上用系统的 `MediaMetadataRetriever`（原生侧 `LocalVideoProbe`）补元数据、取封面帧。
  /// 返回 true ＝这一轮该干的都干完了，不必再开 libmpv。
  ///
  /// # 为什么不再一律开 mpv
  ///
  /// 无头 libmpv 一条要「建播放器 → open → seek 等落地 → 截屏 → Dart 里软件编码 JPEG →
  /// dispose → 冷却」，一两秒起步；两百条的目录排好几分钟，期间还和用户正在用的播放器
  /// 抢软解线程（2026-10-27 用户报「自动设置封面非常慢、性能问题」）。系统解码器走硬件，
  /// 取一帧一般一两百毫秒。
  ///
  /// # 什么时候退回 mpv
  ///
  /// 系统打不开这个文件（冷门容器 / 编码），或者要封面却一帧都取不出来——都返回 false，
  /// 由 [_derive] 照老路开 mpv。⛔ 「取帧失败」进负缓存（`native` 作业），同一个文件版本
  /// 下次直接走 mpv，别每次滚进视野都先白撞一次系统解码器。
  ///
  /// 封面帧位置、黑场换帧的规则与 mpv 那条路一致（[coverCandidatesFor] / [_isNearlyBlackFrame]），
  /// 同一个文件不论走哪条路都是同一帧附近。
  Future<bool> _deriveWithPlatformRetriever(
    _DerivationRequest request,
    LocalMediaItem current, {
    required String playablePath,
    required FileStat initialStat,
    required bool needDuration,
    required bool needWidth,
    required bool needHeight,
    required bool needFps,
    required bool coverAlreadyThere,
  }) async {
    final nativeKey = _jobKey(
      current.id,
      current.sizeBytes,
      current.modifiedAt,
      'native',
    );
    if (_failedJobKeys.contains(nativeKey)) return false;

    var durationMs = current.durationMs;
    int? width;
    int? height;
    double? fps;
    final needMeta = needDuration || needWidth || needHeight;
    // ⛔ 抓帧决定在这一刻做，读的是 request 上**此刻**的意图（同 mpv 那条路的理由：
    // 卡片可能在这一轮排队期间才把 generateThumbnail 升上来）。
    final wantThumbnail =
        request.generateThumbnail &&
        !coverAlreadyThere &&
        current.thumbFailedAt == null &&
        !_failedJobKeys.contains(
          _jobKey(current.id, current.sizeBytes, current.modifiedAt, 'thumb'),
        );
    if (request.generateThumbnail) request.thumbnailHandled = true;
    if (!needMeta && !needFps && !wantThumbnail) return true;

    if (needMeta || needFps || (wantThumbnail && durationMs == null)) {
      final probe = await _retrieveVideo(playablePath, metadata: true);
      if (probe == null) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'native',
        );
        return false;
      }
      durationMs ??= _positiveInt(probe['durationMs']);
      width = needWidth ? _positiveInt(probe['width']) : null;
      height = needHeight ? _positiveInt(probe['height']) : null;
      final rawFps = probe['fps'];
      fps = needFps && rawFps is num && rawFps > 0 ? rawFps.toDouble() : null;
      // 系统连宽高都说不出来（没有视频轨 / 解析不了）：交给 mpv 再试一次。
      if (needMeta &&
          width == null &&
          height == null &&
          current.width == null) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'native',
        );
        return false;
      }
    }

    // 系统读不出、mpv 却可能读得出的项：API < 28 根本不给帧数，mkv/webm 也常缺；
    // 冷门容器会缺时长。⛔ 这时不能写「探测过」（`fps_probed_at` / `meta_probed_at`），
    // 写了 mpv 就永远不再补读。记 `native` 负缓存把元数据交给 mpv：不要封面就当场
    // 退回；要封面就先把封面落了，缺的那几项下一轮走 mpv（封面已在，不会重抓）。
    final metaGap =
        (needFps && fps == null) || (needDuration && durationMs == null);
    if (metaGap) {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'native',
      );
      if (!wantThumbnail) return false;
    }

    Uint8List? thumbnailBytes;
    if (wantThumbnail) {
      final known = durationMs != null && durationMs > 0
          ? Duration(milliseconds: durationMs)
          : null;
      final candidates = coverCandidatesFor(current.id, known);
      final positions = candidates.isNotEmpty
          ? candidates
          // 短片（≤3 秒）或时长未知：取中间那一帧，没有时长就取开头。
          : <Duration>[Duration(milliseconds: (durationMs ?? 0) ~/ 2)];
      Uint8List? firstFrame;
      for (final at in positions) {
        final frame = await _retrieveVideo(playablePath, position: at);
        final bytes = frame?['frame'];
        if (bytes is! Uint8List || bytes.isEmpty) continue;
        if (!await _isNearlyBlackFrame(bytes)) {
          thumbnailBytes = bytes;
          break;
        }
        firstFrame ??= bytes;
      }
      thumbnailBytes ??= firstFrame;
      if (thumbnailBytes == null) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'native',
        );
        return false;
      }
    }

    String? vrFormatJson;
    if (current.vrFormatJson == null) {
      try {
        vrFormatJson = (await _deriveVrHints(
          current.name,
          playablePath,
        )).toJson();
      } catch (error) {
        LogUtils.w('本地媒体推断 VR 线索失败：${current.name}: $error', _tag);
      }
    }

    // 这一轮期间文件被换掉了：结果安不上去（同 mpv 那条路）。
    final finalStat = await _statFile(playablePath);
    if (finalStat == null ||
        finalStat.size != initialStat.size ||
        finalStat.modified != initialStat.modified) {
      return true;
    }

    String? thumbPath;
    if (thumbnailBytes != null) {
      // 原生侧已经缩到长边 640 并编成 JPEG，直接落盘；再过一遍 [_scaleThumbnail]
      // 只会多解一次码、换成大好几倍的 PNG。
      thumbPath = await _writeThumbnail(
        current,
        sizeBytes: finalStat.size,
        modifiedAt: finalStat.modified.millisecondsSinceEpoch,
        bytes: thumbnailBytes,
        extension: 'jpg',
      );
    }

    final updated = _repository.updateDerivedFields(
      itemId: current.id,
      expectedSizeBytes: current.sizeBytes,
      expectedModifiedAt: current.modifiedAt,
      durationMs: needDuration ? durationMs : null,
      width: width,
      height: height,
      fps: fps,
      fpsProbed: needFps && fps != null,
      thumbPath: thumbPath,
      vrFormatJson: vrFormatJson,
    );
    if (thumbPath != null && updated) _backfillFolderCover(current);

    if (needMeta && !metaGap) {
      final complete =
          (current.durationMs != null || durationMs != null) &&
          (current.width != null || width != null) &&
          (current.height != null || height != null);
      if (!complete) {
        _markJobFailed(
          current.id,
          current.sizeBytes,
          current.modifiedAt,
          'meta',
        );
        _markMetaProbedSafely(current.id);
      }
    }
    LogUtils.d(
      '派生完成(系统解码器) ${current.name}：duration=$durationMs '
      '${width}x$height fps=$fps thumb=${thumbPath != null} '
      'vr=${vrFormatJson != null}',
      _tag,
    );
    return true;
  }

  static int? _positiveInt(Object? value) =>
      value is num && value > 0 ? value.toInt() : null;

  /// 原生 `retrieveVideoFrame`。[position] 为 null 时只读元数据。失败返回 null。
  static Future<Map<Object?, Object?>?> _retrieveVideo(
    String source, {
    Duration? position,
    bool metadata = false,
  }) async {
    try {
      final result = await _mediaStoreChannel
          .invokeMethod<Map<Object?, Object?>>(
            'retrieveVideoFrame',
            <String, Object?>{
              'source': source,
              'positionMs': position?.inMilliseconds,
              'maxSize': _thumbnailFilterMaxDimension,
              'metadata': metadata,
            },
          )
          .timeout(_nativeCallTimeout);
      return result;
    } catch (e) {
      LogUtils.d('系统解码器读取失败：$source: $e', _tag);
      return null;
    }
  }

  /// 把一个无头 Player 调成「只为抓一帧 / 读几个属性」的形状。派生与封面选择器共用。
  ///
  /// 为什么要 `vid=auto` + `ao=null`，见 [_derive] 里 open 之前那段长注释。
  ///
  /// # ⭐ 在 mpv 滤镜链里就缩小，而不是抓原图再缩
  ///
  /// media_kit 1.2.6 的 `screenshot(format: 'image/jpeg')`
  /// （`lib/src/player/native/player/real.dart` 的 `_screenshot`）是在 compute
  /// isolate 里拿 `screenshot-raw` 的**原分辨率** BGRA，再逐像素拷进 `image` 包的
  /// `Image`、纯 Dart `encodeJpg`：8K 一帧 BGRA ≈ 118MB，加上那份 `Image` ≈ 88MB，
  /// 回主 isolate 还要整张解码一次——这个 App 有原生层被系统杀掉的旧账。
  ///
  /// `format: null` 那条路也救不了：它 `bytes.sublist(0)` 整份拷一遍原图，且**不回传
  /// w / h / stride**，主 isolate 连怎么解释这块内存都不知道。
  ///
  /// 所以在解码之后、进 VO 之前挂一个 libavfilter 的 scale：`screenshot-raw` 取的是
  /// 过滤后的帧，长边只剩 [maxFrameDimension]，截图、JPEG 编码、回传全是 1MB 级。
  /// `stream.width/height` 来自 `video-params`（解码器输出，滤镜之前），不受影响。
  ///
  /// ⛔ 滤镜挂不上（libmpv 构建里没有 lavfi scale）时 mpv 会拒绝这个属性，读回来
  /// 是空的；那就退回原来的全尺寸抓帧，封面照样出，只是峰值回到老样子。
  ///
  /// # ⛔ 自动封面必须关掉精确 seek（[preciseSeek] = false）
  ///
  /// media_kit 默认 `hr-seek=yes` + `hr-seek-framedrop=no`：落点不在关键帧上时，mpv 要
  /// 从前一个关键帧起把中间每一帧都**软解**一遍。外部下载器产出的片子关键帧间隔动辄
  /// 5~10 秒，4K 片子一次 seek 就是几百帧软解，三个候选各等满 8 秒超时——这正是
  /// 「点进目录后整个应用卡很久，封面过了很久才出来」（2026-09-18 用户报障）。
  /// 关键帧 seek 只解一帧，封面落在目标附近的关键帧上，对封面毫无影响。
  ///
  /// 挑封面弹窗保留精确 seek：用户拖到哪一格就该看到哪一格。
  static Future<void> _configureHeadlessPlayer(
    Player player, {
    required int maxFrameDimension,
    bool preciseSeek = true,
  }) async {
    final platform = player.platform;
    if (platform is! NativePlayer) return;
    await platform.setProperty('vid', 'auto');
    if (!preciseSeek) await platform.setProperty('hr-seek', 'no');
    // ⛔ 打开视频轨的同时必须关掉音频轨。抓帧路径在 `screenshot` 拿不到帧时
    // 会退回 `play()` 硬播一小段，而这里是**无头**的：用户可能正在听别的
    // 东西，那一小段会真的外放出来，并抢走系统音频焦点（安卓上表现为别家
    // App 被压低甚至暂停）。
    // 用 `ao=null` 而不是 `setVolume(0)`：后者只把音量调零，音频输出设备照样
    // 打开、焦点照样被抢；前者根本不建音频输出。
    await platform.setProperty('ao', 'null');
    // 只抓一两帧，用不着按核数开满解码线程（每个线程各有一份帧缓冲）。
    await platform.setProperty('vd-lavc-threads', '2');
    await platform.setProperty(
      'vf',
      'lavfi-scale=w=$maxFrameDimension:h=$maxFrameDimension'
          ':force_original_aspect_ratio=decrease',
    );
    try {
      final applied = await platform.getProperty('vf');
      if (applied.isEmpty) {
        LogUtils.w('mpv 拒绝了缩放滤镜，退回全尺寸抓帧', _tag);
      }
    } catch (_) {}
  }

  /// content:// 条目的派生：不开 Player、不拷文件。
  ///
  /// - 时长 / 宽高：MediaStore 扫描时已经写库；这里还缺的只能是 provider 自己也没有，
  ///   不拷整片就探不出来——落 meta_probed，别让它每次冷启动重排。
  /// - 帧率：同理探不了，落 fps_probed。
  /// - 封面：`ContentResolver.loadThumbnail`（原生侧，见 MainActivity 的
  ///   `loadMediaStoreThumbnail`）。
  /// - VR 线索：只看文件名（读 MP4 box 要文件路径）。
  Future<void> _deriveContentUri(
    _DerivationRequest request,
    LocalMediaItem current, {
    required String uri,
    required bool needMeta,
    required bool needFps,
    required bool needThumbnail,
  }) async {
    if (current.sizeBytes == null || current.modifiedAt == null) return;

    Uint8List? thumbnailBytes;
    if (needThumbnail) {
      try {
        thumbnailBytes = await _mediaStoreChannel
            .invokeMethod<Uint8List>('loadThumbnail', <String, Object?>{
              'uri': uri,
              'size': _thumbnailFilterMaxDimension,
            })
            .timeout(_nativeCallTimeout);
      } catch (e) {
        LogUtils.w('系统缩略图读取失败：${current.name}: $e', _tag);
      }
    }

    String? vrFormatJson;
    if (current.vrFormatJson == null) {
      try {
        vrFormatJson = (await _deriveVrHints(current.name, null)).toJson();
      } catch (error) {
        LogUtils.w('本地媒体推断 VR 线索失败：${current.name}: $error', _tag);
      }
    }

    String? thumbPath;
    if (thumbnailBytes != null && thumbnailBytes.isNotEmpty) {
      final scaled = await _scaleThumbnail(thumbnailBytes);
      thumbPath = await _writeThumbnail(
        current,
        sizeBytes: current.sizeBytes!,
        modifiedAt: current.modifiedAt!,
        bytes: scaled.bytes,
        extension: scaled.extension,
      );
    }

    final updated = _repository.updateDerivedFields(
      itemId: current.id,
      expectedSizeBytes: current.sizeBytes,
      expectedModifiedAt: current.modifiedAt,
      fpsProbed: needFps,
      thumbPath: thumbPath,
      vrFormatJson: vrFormatJson,
    );
    if (thumbPath != null && updated) _backfillFolderCover(current);

    if (needMeta &&
        (current.durationMs == null ||
            current.width == null ||
            current.height == null)) {
      _markJobFailed(current.id, current.sizeBytes, current.modifiedAt, 'meta');
      _markMetaProbedSafely(current.id);
    }
    if (needThumbnail && thumbPath == null) {
      _markJobFailed(
        current.id,
        current.sizeBytes,
        current.modifiedAt,
        'thumb',
      );
    }
    LogUtils.d(
      '派生完成(content) ${current.name}：thumb=${thumbPath != null} '
      'vr=${vrFormatJson != null}',
      _tag,
    );
  }

  void _markMetaProbedSafely(String itemId) {
    try {
      _repository.markMetaProbed(itemId);
    } catch (e) {
      LogUtils.w('落 meta_probed 失败：$e', _tag);
    }
  }

  /// 缩略图落库后回填目录封面：纯视频目录通常没有独立图片，借用本目录首个生成
  /// 缩略图的视频作为封面；然后本级连同全部祖先按「借子目录封面」重算一遍。
  void _backfillFolderCover(LocalMediaItem current) {
    try {
      final folderPath = current.folderPath;
      if (folderPath != null && folderPath.isNotEmpty) {
        final folder = _repository.findFolderByPath(
          sourceId: current.sourceId,
          folderPath: folderPath,
        );
        if (folder == null) {
          // 这个源没有目录树（「已下载」按任务同步，文件散在各个下载目录；
          // 「设备视频」是系统媒体索引），按绝对路径找不到目录行是常态而不是
          // 错误。⛔ 以前这里就此打住，于是这两个源的卡片永远是一张空夹子：
          // 缩略图明明生成出来了，却没有任何一行记得住它。源根那一行接手。
          _repository.backfillSourceRootCoverFromItems(current.sourceId);
        } else {
          _repository.backfillFolderCoverFromItems(
            sourceId: folder.sourceId,
            relPath: folder.relPath,
          );
          // ⛔ 向上冒泡不能挂在「本级回填成功」下面，也不能在「某一级已有封面」时
          // 停：扫描器从直属图片填的封面从不冒泡，这一级有封面不保证上面几级有。
          // 规则收口在 [LocalMediaRepository.propagateFolderCovers]，别在这里再
          // 手写一遍循环。
          _repository.propagateFolderCovers(
            sourceId: folder.sourceId,
            relPaths: <String>[folder.relPath],
          );
        }
      } else {
        // 连绝对目录都没有（系统媒体索引那一类）：同样交给源根那一行。
        _repository.backfillSourceRootCoverFromItems(current.sourceId);
      }
    } catch (e) {
      LogUtils.w('缩略图落库后回填目录封面失败：${current.name}: $e', _tag);
    }
  }

  static Future<Duration?> _readDuration(Player player) {
    final current = player.state.duration;
    if (current > Duration.zero) return Future<Duration?>.value(current);
    return _firstPositiveDuration(player.stream.duration);
  }

  static Future<int?> _readWidth(Player player) {
    final current = player.state.width;
    if (current != null && current > 0) return Future<int?>.value(current);
    return _firstPositiveInt(player.stream.width);
  }

  static Future<int?> _readHeight(Player player) {
    final current = player.state.height;
    if (current != null && current > 0) return Future<int?>.value(current);
    return _firstPositiveInt(player.stream.height);
  }

  /// 读取视频帧率：等解码器报出视频参数之后，只读**一次** `container-fps`。
  ///
  /// ⛔ `NativePlayer.getProperty` 是同步的 `mpv_get_property_string` FFI 调用
  /// （media_kit 1.2.6 `real.dart`），外面套 `.timeout` 打不断它——以前「六轮轮询 ×
  /// 单次超时 + 总预算」那套双保险一道都不咬合，只是白白多调了十几次。
  ///
  /// 查早了是空字符串（`open(play: false)` 返回时容器头未必解析完，真机上 138 条
  /// 一条都没读出来过）。`stream.width` 来自 `video-params`，它推值时解码器已经建好、
  /// 容器头早就解析完，这时读一次就够；等不到（没有视频轨 / 解不出）也照读一次，
  /// 读不出由调用方落 `fps_probed_at`，跨重启不再重试。
  static Future<double?> _readFps(Player player) async {
    final platform = player.platform;
    if (platform is! NativePlayer) return null;

    final width = player.state.width;
    if (width == null || width <= 0) {
      await _firstPositiveInt(player.stream.width);
    }

    String? raw;
    try {
      raw = await _readPropertyOffUiIsolate(platform, 'container-fps');
    } catch (_) {}
    final value = double.tryParse((raw ?? '').trim());
    if (value == null || !value.isFinite || value <= 0) {
      // 留个抓手：分清是"容器没写"还是"我们查错了属性名"。
      LogUtils.d('读不到帧率，原始返回：${raw ?? '(抛异常)'}', _tag);
      return null;
    }
    return value;
  }

  static Future<Duration?> _firstPositiveDuration(
    Stream<Duration> stream,
  ) async {
    try {
      return await stream
          .firstWhere((value) => value > Duration.zero)
          .timeout(_metadataTimeout);
    } catch (_) {
      return null;
    }
  }

  static Future<int?> _firstPositiveInt(Stream<int?> stream) async {
    try {
      return await stream
          .firstWhere((value) => value != null && value > 0)
          .timeout(_metadataTimeout);
    } catch (_) {
      return null;
    }
  }

  /// 自动抓封面时落在哪一帧。
  ///
  /// # ⛔ 不要抓第 0 帧
  ///
  /// 视频开头十有八九是黑场、渐入或者制作组片头，抓出来一屏全是黑卡片——真机上
  /// 就是这样（用户 2026-09-10 反馈）。
  ///
  /// # ⛔ 也不要用真随机
  ///
  /// 同一个文件每次重新派生都会换一张封面：用户刚认出来的那张下次就不见了，出了
  /// 问题也没法复现。这里拿 **id 当种子**，落在时长的 15%~45% 之间——同一个文件
  /// 永远是同一帧，不同文件又各不相同（一个目录里几十集同一部番不会全撞同一个
  /// 画面，这正是"随机"想要的那个效果）。
  ///
  /// 时长拿不到、或者短得只有几秒时返回 null：那种片子 seek 的收益还不如 seek
  /// 本身的开销和失败风险。
  static Duration? coverPositionFor(String id, Duration? duration) {
    final totalMs = duration?.inMilliseconds ?? 0;
    if (totalMs <= 3000) return null;
    var seed = 7;
    for (final unit in id.codeUnits) {
      seed = (seed * 31 + unit) & 0x7fffffff;
    }
    final fraction = 0.15 + (seed % 301) / 1000.0;
    return Duration(milliseconds: (totalMs * fraction).round());
  }

  /// 自动封面的候选帧位置：[coverPositionFor] 那一帧打头，后面两帧是它抓出黑场时的退路。
  ///
  /// 退路落在时长的 55% / 75%，与首选的 15%~45% 错开：黑场（转场、夜景、片中黑屏）通常只有
  /// 几秒，隔开一大截再试基本就出画面了。时长未知时返回空，由调用方退回抓当前帧。
  static List<Duration> coverCandidatesFor(String id, Duration? duration) {
    final primary = coverPositionFor(id, duration);
    if (primary == null) return const <Duration>[];
    final totalMs = duration!.inMilliseconds;
    return <Duration>[
      primary,
      Duration(milliseconds: (totalMs * 0.55).round()),
      Duration(milliseconds: (totalMs * 0.75).round()),
    ];
  }

  /// seek 到 [at]，并**等解码器真把那一帧交出来**再返回。返回 false = 等到超时还在 seek。
  ///
  /// # ⛔ 不能 seek 完睡一个固定时长就截（「封面全黑」的真因，2026-09-14 真机取证）
  ///
  /// 挑封面弹窗开着 `hr-seek=yes`（精确 seek；自动封面已关，见 [_configureHeadlessPlayer]）：
  /// 落点不在关键帧上时，mpv 要从前一个关键帧开始
  /// 把中间每一帧都解一遍。报障那条片子是 1440p60、关键帧间隔 ~4 秒——一次 seek 最多要解
  /// 240 帧，而头显上这里只给了 2 个解码线程，要好几秒。以前固定等 220~250ms 就截，截到的
  /// 是**开播时解出的第 0 帧**（片头黑场），拖滑轨也一样：每一次 seek 都没来得及落地。
  /// 库里那张封面逐像素是 (0,0,0)，而同一条片子 2 秒之后的画面亮度正常。
  ///
  /// # 判据：mpv 的 `seeking` 属性
  ///
  /// seek 命令返回那一刻它就是 `yes`，等目标帧解出、播放重新就绪才回 `no`（mpv IPC 实测）。
  /// ⛔ 别拿 `time-pos` 判：seek 期间它直接报目标时间，看着像「已经到了」，实际一帧都还没解。
  ///
  /// # ⛔ 轮询必须在后台 isolate 里做
  ///
  /// `NativePlayer.getProperty` 是同步的 `mpv_get_property_string` FFI 调用，要拿 mpv 的
  /// core 锁——而 seek 期间 core 线程正忙着解帧，这一下会一直等到它让出来。以前在 UI
  /// isolate 上每 40ms 读一次，等于把 UI 线程和 mpv 的软解绑在一起：整个应用跟着卡，
  /// 一直卡到封面出来（2026-09-18 用户报障，见 [_configureHeadlessPlayer]）。
  /// 现在每一片最多 [_seekPollSlice] 丢进后台 isolate 去等，片与片之间回主 isolate 看一眼
  /// [cancelled] 与总超时。
  static Future<bool> _seekAndSettle(
    Player player,
    Duration at, {
    required Duration timeout,
    bool Function()? cancelled,
  }) async {
    await player.seek(at).timeout(_nativeCallTimeout);
    final platform = player.platform;
    if (platform is! NativePlayer || platform.ctx == nullptr) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      return true;
    }
    final ctx = platform.ctx.address;
    final String lib;
    try {
      lib = NativeLibrary.path;
    } catch (_) {
      return false;
    }
    final deadline = DateTime.now().add(timeout);
    while (true) {
      // 弹窗关了：别让 close() 干等这一整段超时，它要等在飞的抓帧落地才敢 dispose。
      if (cancelled?.call() ?? false) return false;
      final remainingMs = deadline.difference(DateTime.now()).inMilliseconds;
      if (remainingMs <= 0) return false;
      final sliceMs = math.min(_seekPollSlice.inMilliseconds, remainingMs);
      final bool settled;
      try {
        settled = await Isolate.run(
          () => _pollSeekingSlice(ctx: ctx, lib: lib, sliceMs: sliceMs),
        );
      } catch (_) {
        // 读不到属性（播放器正被释放）：别空转到超时。
        return false;
      }
      if (settled) {
        // 帧已进 VO，再让一拍给截图那条路拿到它。
        await Future<void>.delayed(const Duration(milliseconds: 30));
        return true;
      }
    }
  }

  /// 一片后台轮询的上限：[_seekAndSettle] 回主 isolate 查取消的最长间隔。
  static const Duration _seekPollSlice = Duration(milliseconds: 400);

  /// 在后台 isolate 里同步读一次 mpv 属性，理由见 [_seekAndSettle]。
  static Future<String> _readPropertyOffUiIsolate(
    NativePlayer platform,
    String name,
  ) async {
    if (platform.ctx == nullptr) return '';
    final ctx = platform.ctx.address;
    final lib = NativeLibrary.path;
    return Isolate.run(() => _readMpvProperty(ctx: ctx, lib: lib, name: name));
  }

  /// 这一帧是不是几乎全黑（片头黑场、转场、没解出来的空帧）。
  ///
  /// 缩到 32 像素宽再数亮像素，解码开销可以忽略。判定刻意从严——**亮像素不足 2%** 才算黑：
  /// 夜景、暗调的片子大片是暗的，但总有一些亮部；把它们误判成黑只会让封面换一帧，不会丢封面
  /// （所有候选都「黑」时照样用第一帧，见 [_captureThumbnail]）。
  static Future<bool> _isNearlyBlackFrame(Uint8List bytes) async {
    try {
      final codec = await ui.instantiateImageCodec(bytes, targetWidth: 32);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      try {
        final data = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
        if (data == null) return false;
        final pixels = data.lengthInBytes ~/ 4;
        if (pixels == 0) return false;
        var bright = 0;
        for (var i = 0; i < pixels; i++) {
          final o = i * 4;
          final luma =
              (data.getUint8(o) * 299 +
                  data.getUint8(o + 1) * 587 +
                  data.getUint8(o + 2) * 114) ~/
              1000;
          if (luma > 40) bright++;
        }
        return bright * 50 < pixels;
      } finally {
        image.dispose();
        codec.dispose();
      }
    } catch (_) {
      return false;
    }
  }

  static Future<Uint8List?> _captureThumbnail(
    Player player, {
    List<Duration> candidates = const <Duration>[],
  }) async {
    try {
      Uint8List? firstFrame;
      for (final at in candidates) {
        try {
          final settled = await _seekAndSettle(
            player,
            at,
            timeout: const Duration(seconds: 8),
          );
          // 没落地就截，截到的是上一帧（多半还是第 0 帧），换下一个候选。
          if (!settled) continue;
        } catch (_) {
          continue;
        }
        final bytes = await player
            .screenshot(format: 'image/jpeg')
            .timeout(_nativeCallTimeout);
        if (bytes == null || bytes.isEmpty) continue;
        if (!await _isNearlyBlackFrame(bytes)) return bytes;
        firstFrame ??= bytes;
      }
      // 候选帧全是黑的：片子本身就暗，用第一张，总比一直没有封面强。
      if (firstFrame != null) return firstFrame;

      var bytes = await player
          .screenshot(format: 'image/jpeg')
          .timeout(_nativeCallTimeout);
      if (bytes != null && bytes.isNotEmpty) return bytes;

      // Some containers do not expose a decoded frame until playback starts.
      await player.play().timeout(_nativeCallTimeout);
      await Future<void>.delayed(const Duration(milliseconds: 150));
      bytes = await player
          .screenshot(format: 'image/jpeg')
          .timeout(_nativeCallTimeout);
      await player.pause().timeout(_nativeCallTimeout);
      return bytes;
    } catch (_) {
      try {
        await player.pause().timeout(_nativeCallTimeout);
      } catch (_) {}
      return null;
    }
  }

  static Future<FileStat?> _statFile(String path) async {
    try {
      final stat = await File(path).stat();
      return stat.type == FileSystemEntityType.file ? stat : null;
    } catch (_) {
      return null;
    }
  }

  static bool _isContentUri(String path) => path.startsWith('content://');

  /// 库里记的指纹（大小 + 修改时间）是不是说的磁盘上 [stat] 这个文件。
  ///
  /// # ⛔ 修改时间不能逐毫秒比
  ///
  /// 「设备视频」的行来自 MediaStore，`modified_at` 是 `DATE_MODIFIED`——**整秒**
  /// （`modifiedAtSeconds * 1000`），而 `File.stat()` 给的是毫秒。逐毫秒比的话这类行
  /// 一条都对不上：自动封面在指纹闸门前静默 return、挑好的封面保存时报「封面保存失败」
  /// （2026-10-27 用户报：设备视频 194 条全没有封面、手动设也设不上）。
  ///
  /// 规则：毫秒相等，或者库里那个值本身就是整秒、且与磁盘落在同一秒。目录扫描写的
  /// 是毫秒值，碰巧整秒时也只是放宽到同一秒，不会把换过的文件认成同一个（大小还要相等）。
  static bool _fingerprintMatches({
    required int? sizeBytes,
    required int? modifiedAt,
    required FileStat stat,
  }) {
    if (sizeBytes == null || modifiedAt == null) return false;
    if (sizeBytes != stat.size) return false;
    final diskMs = stat.modified.millisecondsSinceEpoch;
    if (modifiedAt == diskMs) return true;
    return modifiedAt % 1000 == 0 && modifiedAt ~/ 1000 == diskMs ~/ 1000;
  }

  static Future<String?> _materializePath(String path) async {
    if (!_isContentUri(path)) return path;
    try {
      return await DeepLinkService.copyContentUriToCache(
        path,
      ).timeout(_nativeCallTimeout);
    } catch (_) {
      return null;
    }
  }

  static Future<bool> _exists(String? path) async {
    if (path == null || path.isEmpty) return false;
    try {
      return await File(path).exists();
    } catch (_) {
      return false;
    }
  }

  /// 让用户自己挑封面的那一次会话：**整场只开一个播放器**，滑轨拖到哪儿就
  /// seek 到哪儿抓一帧。
  ///
  /// ⛔ 不要做成「每拖一下调一次一次性的抓帧函数」：那等于每一帧都重新
  /// `Player() + open()`，一次一两秒，滑轨会卡成幻灯片。开一次、复用到用户点完
  /// 确定为止，[close] 由调用方负责（放在弹窗的 dispose 里）。
  static Future<LocalCoverPickerSession?> openCoverPicker(
    String playablePath,
  ) async {
    final player = LivePlayers.create(label: '本机封面选择', mpvWarnings: false);
    try {
      // 同 [_derive] 里那段长注释：无头播放器默认 `vid=no`，不打开就一帧都抓不到。
      await _configureHeadlessPlayer(
        player,
        maxFrameDimension: _coverPickerFilterMaxDimension,
      );
      await player
          .open(Media(playablePath), play: false)
          .timeout(_nativeCallTimeout);
      final duration = await _readDuration(player);
      if (duration == null || duration <= Duration.zero) {
        await player.dispose();
        return null;
      }
      return LocalCoverPickerSession._(player, duration);
    } catch (error) {
      LogUtils.w('打开封面选择会话失败：$error', _tag);
      try {
        await player.dispose();
      } catch (_) {}
      return null;
    }
  }

  /// 把用户挑中的这一帧存成 [item] 的封面，并写回 `thumb_path`。
  ///
  /// 返回新封面的绝对路径；失败返回 null。
  ///
  /// ⛔ 文件名带一个**每次都不同**的后缀，不能沿用自动封面那个「路径+大小+mtime」
  /// 的 key：那个 key 对同一个文件永远算出同一个路径，用户重挑一次会写回同一个
  /// 文件名——Flutter 的 image cache 认路径不认内容，界面上会**继续显示旧封面**，
  /// 看着像"没保存成功"。
  Future<String?> saveCustomCover({
    required LocalMediaItem item,
    required Uint8List bytes,
  }) async {
    if (bytes.isEmpty) return null;
    try {
      // ⛔ 写库时的「期望指纹」必须用**库里那一行**的，不能拿刚 stat 出来的值：
      // `updateDerivedFields` 是拿它去和库里比的，MediaStore 的行存的是整秒，毫秒
      // 的 stat 值永远对不上（见 [_fingerprintMatches]）。磁盘那边只用来确认文件
      // 还是库里说的那个。content:// 条目没有路径可 stat，库里的指纹就是全部依据。
      final current = _repository.getItem(item.id);
      if (current == null) return null;
      final sizeBytes = current.sizeBytes;
      final modifiedAt = current.modifiedAt;
      if (sizeBytes == null || modifiedAt == null) return null;
      if (!_isContentUri(current.path) && !DavPath.isDav(current.path)) {
        final stat = await _statFile(current.path);
        if (stat == null ||
            !_fingerprintMatches(
              sizeBytes: sizeBytes,
              modifiedAt: modifiedAt,
              stat: stat,
            )) {
          LogUtils.w('保存自定义封面：文件已变化或读不到 ${current.path}', _tag);
          return null;
        }
      }

      final scaled = await _scaleThumbnail(bytes);
      final key = sha1
          .convert(
            utf8.encode(
              '${item.path}\u0000$sizeBytes\u0000$modifiedAt'
              '\u0000custom-${DateTime.now().microsecondsSinceEpoch}',
            ),
          )
          .toString();
      // 手挑的封面单独放一个子目录：孤儿清理只看缩略图目录的顶层，这里面的
      // 文件它根本不会列到（见 [sweepOrphanThumbnails]）。
      final file = await _writeThumbnailFile(
        '$key.${scaled.extension}',
        scaled.bytes,
        subdirectory: _customCoverSubdirectory,
      );
      final directory = await _thumbnailPath();

      // 上一张封面的路径要在写库**之前**记下来：写完 thumb_path 就再也问不出它了。
      final previousThumbPath = current.thumbPath;

      final ok = _repository.updateDerivedFields(
        itemId: item.id,
        expectedSizeBytes: sizeBytes,
        expectedModifiedAt: modifiedAt,
        thumbPath: file.path,
        // 用户亲手挑的：之后的自动抽帧不许覆盖它。
        thumbIsCustom: true,
      );
      if (!ok) {
        // 指纹对不上（文件在这中间被换过了）：别留下一个没人引用的文件。
        try {
          await file.delete();
        } catch (_) {}
        return null;
      }

      // ⛔ 换下来的旧封面没人再引用了，删掉。上面那个「每次都不同的文件名」是为了
      // 绕开 Flutter image cache 认路径不认内容的毛病（见方法注释），代价就是用户
      // 每重挑一次封面就多一个孤儿文件——不清的话缓存目录会一直攒。
      // 只删确实换掉了的那个，且路径必须还落在缩略图目录里（sidecar 图片是用户
      // 自己的文件，绝不能碰）。
      if (previousThumbPath != null &&
          previousThumbPath.isNotEmpty &&
          previousThumbPath != file.path &&
          p.isWithin(directory, previousThumbPath)) {
        try {
          await File(previousThumbPath).delete();
        } catch (_) {}
      }
      return file.path;
    } catch (error) {
      LogUtils.w('保存自定义封面失败：$error', _tag);
      return null;
    }
  }

  /// 手挑封面在缩略图目录下的子目录名。
  static const String _customCoverSubdirectory = 'custom';

  /// 自动生成的缩略图文件名：40 位 sha1 + 图片扩展名（见 [_writeThumbnail]）。
  static final RegExp _generatedThumbnailName = RegExp(
    r'^[0-9a-f]{40}\.(jpg|jpeg|png|webp)$',
  );

  /// [_writeThumbnailFile] 写到一半留下的临时文件。
  static final RegExp _staleThumbnailTemp = RegExp(
    r'^[0-9a-f]{40}\.(jpg|jpeg|png|webp)\.\d+\.tmp$',
  );

  /// 多久没动过的文件才算孤儿。刚写完、库里那一笔还没落的文件必须放过；一天
  /// 远大于任何一次派生的耗时。
  static const Duration _orphanMinAge = Duration(days: 1);

  /// 清掉缩略图目录里没人引用的文件，返回删掉了多少个。
  ///
  /// 移除来源、文件被换掉、封面重抓都会留下没人指着的缩略图，这个目录只进不出。
  ///
  /// # ⛔ 只删同时满足这四条的
  ///
  /// 1. 直接躺在缩略图目录**顶层**——手挑封面的子目录不递归进去；
  /// 2. 文件名是自动生成的那种（40 位 sha1 + 图片扩展名），或者是写到一半留下的
  ///    临时文件——别的东西（`.nomedia`、将来放进来的任何文件）一概不认；
  /// 3. 库里没有任何一行指着这个文件名（早先版本的手挑封面也在顶层、名字也是
  ///    sha1，它们靠这一条保住）；
  /// 4. 至少一天没动过。
  ///
  /// 查库失败就整轮放弃——宁可不清，不能在不知道谁被引用的情况下删。
  Future<int> sweepOrphanThumbnails() async {
    final Set<String> referenced;
    final String directory;
    try {
      directory = await _thumbnailPath();
      referenced = _repository.referencedThumbnailNames();
    } catch (e) {
      LogUtils.w('缩略图孤儿清理：取引用名单失败，本轮跳过: $e', _tag);
      return 0;
    }

    final cutoff = DateTime.now().subtract(_orphanMinAge);
    var deleted = 0;
    var visited = 0;
    try {
      await for (final entity in Directory(
        directory,
      ).list(followLinks: false)) {
        if (entity is! File) continue;
        final name = p.basename(entity.path);
        final generated = _generatedThumbnailName.hasMatch(name);
        if (!generated && !_staleThumbnailTemp.hasMatch(name)) continue;
        if (generated && referenced.contains(name)) continue;
        try {
          final stat = await entity.stat();
          // ⛔ stat 失败不抛，返回 notFound 和 1970 年的时间——不判类型的话，
          // 读不到的文件会被当成「很久没动过」。
          if (stat.type != FileSystemEntityType.file) continue;
          if (stat.modified.isAfter(cutoff)) continue;
          await entity.delete();
          deleted++;
        } catch (_) {
          // 删不掉就留着，下次启动再说。
        }
        // 目录里可能有上万个文件：每处理一批让出一次，别连着占住事件循环。
        if (++visited % 200 == 0) {
          await Future<void>.delayed(Duration.zero);
        }
      }
    } catch (e) {
      LogUtils.w('缩略图孤儿清理中断: $e', _tag);
    }
    if (deleted > 0) LogUtils.i('缩略图孤儿清理：删掉 $deleted 个没人引用的文件', _tag);
    return deleted;
  }

  /// 缩略图目录的解析结果，整个进程只问一次平台通道（以前每写一张图都要走一趟
  /// `getApplicationCacheDirectory` + 建目录 + 查 `.nomedia`）。解析失败时清回
  /// null，下次重来；目录被系统清掉的情况由 [_writeThumbnailFile] 兜。
  static Future<String>? _thumbnailDirectory;

  static Future<String> _thumbnailPath() async {
    final cached = _thumbnailDirectory;
    if (cached != null) return cached;
    final resolving = _resolveThumbnailPath();
    _thumbnailDirectory = resolving;
    try {
      return await resolving;
    } catch (_) {
      if (identical(_thumbnailDirectory, resolving)) _thumbnailDirectory = null;
      rethrow;
    }
  }

  static Future<String> _resolveThumbnailPath() async {
    final cacheDirectory = await getApplicationCacheDirectory();
    final directory = Directory(
      p.join(cacheDirectory.path, 'local_media_thumbnails'),
    );
    await directory.create(recursive: true);
    final noMedia = File(p.join(directory.path, '.nomedia'));
    if (!await noMedia.exists()) await noMedia.writeAsString('');
    return directory.path;
  }

  static Future<String> _writeThumbnail(
    LocalMediaItem item, {
    required int sizeBytes,
    required int modifiedAt,
    required Uint8List bytes,
    required String extension,
  }) async {
    final key = sha1
        .convert(utf8.encode('${item.path}\u0000$sizeBytes\u0000$modifiedAt'))
        .toString();
    final file = await _writeThumbnailFile('$key.$extension', bytes);
    return file.path;
  }

  /// 往缩略图目录里写一个文件：先写同目录的临时文件再改名，半截文件绝不会以
  /// 「成功的缩略图」出现在 [fileName] 上（重抓时库里本来就指着这个路径，
  /// 写到一半被杀的话，卡片会认为「封面在」而永远不再重抓）。
  ///
  /// 目录被系统清缓存整个删掉时，第一次写会失败：清掉缓存的目录解析结果，
  /// 重建目录再写一次。
  static Future<File> _writeThumbnailFile(
    String fileName,
    Uint8List bytes, {
    String? subdirectory,
  }) async {
    Future<File> write() async {
      var directory = await _thumbnailPath();
      if (subdirectory != null) {
        directory = p.join(directory, subdirectory);
        await Directory(directory).create(recursive: true);
      }
      final target = File(p.join(directory, fileName));
      final temp = File(
        '${target.path}.${DateTime.now().microsecondsSinceEpoch}.tmp',
      );
      try {
        await temp.writeAsBytes(bytes, flush: true);
        return await temp.rename(target.path);
      } catch (_) {
        try {
          if (await temp.exists()) await temp.delete();
        } catch (_) {}
        rethrow;
      }
    }

    try {
      return await write();
    } on FileSystemException {
      _thumbnailDirectory = null;
      return write();
    }
  }

  /// 把一帧 / 一张图变成落盘用的缩略图：长边不超过 640。
  ///
  /// - 本来就不超过 640、且是 JPEG / PNG / WebP 的，**原样返回**，不解码不转码。
  ///   mpv 滤镜缩好的截图、系统缩略图接口给的都是 640 以内的 JPEG——以前这里
  ///   照样解一遍再编成 PNG，同样 640 宽文件大好几倍。
  /// - 超过 640 的才缩放。⛔ 缩放后只能编成 PNG：`dart:ui` 只有 PNG 编码器，
  ///   项目里也没有 JPEG 编码依赖。
  /// - 遇到任何异常退回原 bytes（扩展名按内容认，认不出按 jpg）。
  static Future<({Uint8List bytes, String extension})> _scaleThumbnail(
    Uint8List originalBytes,
  ) async {
    ui.ImmutableBuffer? buffer;
    try {
      buffer = await ui.ImmutableBuffer.fromUint8List(originalBytes);
      final thumb = await _thumbnailFromBuffer(
        buffer,
        original: () async => originalBytes,
      );
      if (thumb != null) {
        return (bytes: thumb.bytes, extension: thumb.extension);
      }
    } catch (e) {
      LogUtils.w('缩略图缩放失败，退回写原始 bytes: $e', _tag);
    } finally {
      buffer?.dispose();
    }
    return (
      bytes: originalBytes,
      extension: _sniffImageExtension(originalBytes) ?? 'jpg',
    );
  }

  /// [_scaleThumbnail] 的文件版：原图直接从文件进引擎，不经过 Dart 堆。
  /// 解不出返回 null（不退回原图：原图可能有几十 MB）。
  static Future<({Uint8List bytes, String extension, int width, int height})?>
  _thumbnailFromFile(File file) async {
    ui.ImmutableBuffer? buffer;
    try {
      buffer = await ui.ImmutableBuffer.fromFilePath(file.path);
      return await _thumbnailFromBuffer(buffer, original: file.readAsBytes);
    } catch (e) {
      LogUtils.w('读取图片失败：${file.path}: $e', _tag);
      return null;
    } finally {
      buffer?.dispose();
    }
  }

  /// 读 [buffer] 的宽高，按 [_scaleThumbnail] 的规则产出缩略图字节，连同原图宽高
  /// 一起返回。宽高读不出返回 null。[original] 只在「原样返回」时才调用。
  static Future<({Uint8List bytes, String extension, int width, int height})?>
  _thumbnailFromBuffer(
    ui.ImmutableBuffer buffer, {
    required Future<Uint8List> Function() original,
  }) async {
    ui.ImageDescriptor? descriptor;
    try {
      // ⛔ 描述符只读文件头，不整帧解码（4K 截图整帧解码是 30MB+ 的瞬时峰值）。
      descriptor = await ui.ImageDescriptor.encoded(buffer);
      final width = descriptor.width;
      final height = descriptor.height;
      if (width <= 0 || height <= 0) return null;
      const maxDimension = _thumbnailFilterMaxDimension;
      if (math.max(width, height) <= maxDimension) {
        final bytes = await original();
        final extension = _sniffImageExtension(bytes);
        if (extension != null) {
          return (
            bytes: bytes,
            extension: extension,
            width: width,
            height: height,
          );
        }
      }
      // 只给一边，另一边按原比例算。
      final codec = await descriptor.instantiateCodec(
        targetWidth: width >= height ? math.min(width, maxDimension) : null,
        targetHeight: width < height ? math.min(height, maxDimension) : null,
      );
      try {
        final frame = await codec.getNextFrame();
        final image = frame.image;
        try {
          final byteData = await image.toByteData(
            format: ui.ImageByteFormat.png,
          );
          if (byteData == null) return null;
          return (
            bytes: byteData.buffer.asUint8List(
              byteData.offsetInBytes,
              byteData.lengthInBytes,
            ),
            extension: 'png',
            width: width,
            height: height,
          );
        } finally {
          image.dispose();
        }
      } finally {
        codec.dispose();
      }
    } finally {
      descriptor?.dispose();
    }
  }

  /// 按文件头认 JPEG / PNG / WebP，认不出返回 null。
  static String? _sniffImageExtension(Uint8List bytes) {
    if (bytes.length >= 3 &&
        bytes[0] == 0xFF &&
        bytes[1] == 0xD8 &&
        bytes[2] == 0xFF) {
      return 'jpg';
    }
    if (bytes.length >= 4 &&
        bytes[0] == 0x89 &&
        bytes[1] == 0x50 &&
        bytes[2] == 0x4E &&
        bytes[3] == 0x47) {
      return 'png';
    }
    if (bytes.length >= 12 &&
        bytes[0] == 0x52 &&
        bytes[1] == 0x49 &&
        bytes[2] == 0x46 &&
        bytes[3] == 0x46 &&
        bytes[8] == 0x57 &&
        bytes[9] == 0x45 &&
        bytes[10] == 0x42 &&
        bytes[11] == 0x50) {
      return 'webp';
    }
    return null;
  }

  /// 推断本地视频的 VR 格式线索。
  /// 严格按 文件名 -> 文本模糊匹配 -> MP4 box 顺序合成。
  ///
  /// [playablePath] 为 null（content:// 条目，不拷文件）时跳过读 MP4 box 那一步。
  static Future<LocalVrHints> _deriveVrHints(
    String fileName,
    String? playablePath,
  ) async {
    // 1. 文件名检测
    final fnSignals = LocalVrFileNameDetector.detect(fileName);
    var strength = fnSignals.strength;
    var projection = fnSignals.projectionHint;
    var stereo = fnSignals.stereoHint;
    final origins = <String>[];
    if (strength != LocalVrSignalStrength.none) {
      origins.add('filename');
    }

    // 2. 若第 1 步 strength 为 none，再用 VrFormatDetector.suspectFromMetadata(title: current.name)
    if (strength == LocalVrSignalStrength.none) {
      final suspicion = VrFormatDetector.suspectFromMetadata(title: fileName);
      if (suspicion.suspected) {
        strength = LocalVrSignalStrength.weak;
        projection = suspicion.projectionHint;
        stereo = suspicion.stereoHint;
        origins.add('text');
      }
    }

    // 3. Mp4StereoBoxReader.read(playablePath)——只在第 1、2 步都没拿到 projection 时才读
    if (projection == null && playablePath != null) {
      final boxResult = await Mp4StereoBoxReader.read(playablePath);
      if (boxResult.hasSignal) {
        // 4. 合成规则：box 提供的字段压过文件名/文本的同名字段；
        // box 没提供的字段由文件名/文本补上。
        // strength 取三者里最高的一档，但 box 和 text 永远只能贡献到 weak，抬不到 strong。
        if (boxResult.projection != null) {
          projection = boxResult.projection;
        }
        if (boxResult.stereoLayout != null) {
          stereo = boxResult.stereoLayout;
        }
        if (strength == LocalVrSignalStrength.none) {
          strength = LocalVrSignalStrength.weak;
        }
        origins.add('box');
      }
    }

    return LocalVrHints(
      strength: strength,
      projection: projection,
      stereo: stereo,
      origins: origins,
    );
  }
}

class _DerivationRequest {
  _DerivationRequest(
    this.item, {
    required this.generateThumbnail,
    required this.background,
  });

  final LocalMediaItem item;
  final Completer<void> completer = Completer<void>();
  bool generateThumbnail;

  /// 在后台队列里。卡片再来要时会被提到前台，见 [LocalMediaDerivationService.enqueue]。
  bool background;

  /// 这一轮是否已经对「抓不抓帧」做过决定。为 false 而 [generateThumbnail] 为 true，
  /// 说明抓帧的意图是在决定点之后才到的，见 [LocalMediaDerivationService._drain]。
  bool thumbnailHandled = false;

  /// 已经为「迟到的抓帧意图」补排过一轮了，不再补第二次。
  bool requeuedForThumbnail = false;

  /// 跑这一轮期间读文件的权限恢复了，已经因此重跑过一次。
  bool rerunAfterAccess = false;
}

class _ImageDerivationRequest {
  _ImageDerivationRequest(this.item);

  final LocalMediaItem item;
  final Completer<void> completer = Completer<void>();

  /// 现在排在后台队列里（否则在前台队列里，或正在跑）。
  bool inBackgroundQueue = false;

  /// 扫描也要过它：格子撤销时退回后台队列，而不是整条丢掉。
  bool requestedInBackground = false;

  /// 还在等它的格子数，见 [LocalMediaDerivationService.cancelImage]。
  int foregroundWaiters = 0;
}

/// 「自己挑封面」弹窗持有的一次抓帧会话，见
/// [LocalMediaDerivationService.openCoverPicker]。
class LocalCoverPickerSession {
  LocalCoverPickerSession._(this._player, this.duration);

  final Player _player;

  /// 这条片子的总时长，滑轨的量程。
  final Duration duration;

  bool _closed = false;

  /// 抓 [at] 那一帧。同一时刻只允许有一次在飞：拖动滑轨会连着叫很多次，
  /// 排队跑完既慢又没意义——正在忙时直接返回 null，让调用方丢掉这一次。
  bool _busy = false;

  /// 正在飞的那一次抓帧。[close] 要等它落地才能 dispose，见那边的注释。
  Future<void>? _inFlight;

  Future<Uint8List?> frameAt(Duration at) async {
    if (_closed || _busy) return null;
    _busy = true;
    final completer = Completer<void>();
    _inFlight = completer.future;
    try {
      // ⛔ 等 seek 真落地再截，否则拿到的是 seek 之前那一张——长关键帧间隔的高码率片子上
      // 就是开播时的第 0 帧，拖到哪儿都是一屏黑，见 [LocalMediaDerivationService._seekAndSettle]。
      // 等不到就不截：返回 null 让弹窗保留上一张，比把旧帧当成新位置的画面强。
      final settled = await LocalMediaDerivationService._seekAndSettle(
        _player,
        at,
        timeout: const Duration(seconds: 10),
        cancelled: () => _closed,
      );
      if (!settled || _closed) return null;
      return await _player
          .screenshot(format: 'image/jpeg')
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      return null;
    } finally {
      _busy = false;
      _inFlight = null;
      if (!completer.isCompleted) completer.complete();
    }
  }

  /// 关掉会话。
  ///
  /// # ⛔ 必须等在飞的那次抓帧落地才能 dispose
  ///
  /// [_closed] 只挡**后续**调用，挡不住已经进去的那一次：用户拖着滑轨（一次
  /// `screenshot` 正在 await）随手点掉弹窗 → dispose 与 mpv 里在飞的 screenshot
  /// 并发。这正是本仓库那笔旧账的形状——
  /// `runtime_entry.cc: error: Callback invoked after it has been deleted.`，
  /// 死在 mpv 线程上，SIGABRT，Dart 侧一行日志都没有。
  ///
  /// 超时是硬的：等不到就照 dispose 不误。挂住的 Player 比崩溃更难查，而
  /// `frameAt` 自己每一步都带 10 秒超时，正常不可能走满这里。
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    final pending = _inFlight;
    if (pending != null) {
      try {
        await pending.timeout(const Duration(seconds: 12));
      } catch (_) {}
    }
    try {
      await _player.dispose();
    } catch (_) {}
  }
}

// ── 后台 isolate 里的 mpv 读属性 ─────────────────────────────────────────────
//
// 做法与 media_kit 自己的 `screenshot`（`real.dart` 的 `_screenshot`）一致：把
// `mpv_handle` 的地址和 libmpv 路径带过去，在那边重新打开库、按地址还原句柄。
// ⛔ 调用方必须保证这一片跑完之前 Player 不会 dispose——派生与挑封面弹窗都是
// 先 await 完 [LocalMediaDerivationService._seekAndSettle] 才走到 dispose。

/// 每 40ms 读一次 `seeking`，直到它不再是 `yes`（返回 true）或用满 [sliceMs]
/// （返回 false）。
bool _pollSeekingSlice({
  required int ctx,
  required String lib,
  required int sliceMs,
}) {
  final mpv = mpv_bindings.MPV(DynamicLibrary.open(lib));
  final handle = Pointer<mpv_bindings.mpv_handle>.fromAddress(ctx);
  final stopwatch = Stopwatch()..start();
  while (true) {
    sleep(const Duration(milliseconds: 40));
    // 与 `NativePlayer.getProperty` 同口径：读不到＝空串＝不在 seek。
    if (_getMpvPropertyString(mpv, handle, 'seeking') != 'yes') return true;
    if (stopwatch.elapsedMilliseconds >= sliceMs) return false;
  }
}

String _readMpvProperty({
  required int ctx,
  required String lib,
  required String name,
}) => _getMpvPropertyString(
  mpv_bindings.MPV(DynamicLibrary.open(lib)),
  Pointer<mpv_bindings.mpv_handle>.fromAddress(ctx),
  name,
);

String _getMpvPropertyString(
  mpv_bindings.MPV mpv,
  Pointer<mpv_bindings.mpv_handle> handle,
  String name,
) {
  final nativeName = name.toNativeUtf8();
  try {
    final value = mpv.mpv_get_property_string(handle, nativeName.cast());
    if (value == nullptr) return '';
    final result = value.cast<Utf8>().toDartString();
    mpv.mpv_free(value.cast());
    return result;
  } finally {
    calloc.free(nativeName);
  }
}
