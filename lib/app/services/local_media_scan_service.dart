import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;

import 'package:i_iwara/app/models/local_media/local_media_folder.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/services/webdav/webdav_folder_scanner.dart';
import 'package:i_iwara/app/services/android_media_store_service.dart';
import 'package:i_iwara/app/services/ios_folder_picker_service.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/services/local_media_directory_policy.dart';
import 'package:i_iwara/app/services/permission_service.dart';
import 'package:i_iwara/app/utils/natural_sort_key.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// 认得的视频扩展名。`Download/` 是**混装**的（apk / exe / zip 与视频躺在一起），
/// 所以扩展名过滤不是优化，是必需。
const Set<String> kLocalVideoExtensions = <String>{
  'mp4',
  'mkv',
  'webm',
  'avi',
  'mov',
  'm4v',
  'wmv',
  'flv',
  'ts',
  '3gp',
  'mpg',
  'mpeg',
  'm2ts',
  'rmvb',
  'ogv',
};

/// 同目录同名封面认得的扩展名（⭐ sidecar，见 [_ScanWorker]）。
const Set<String> kSidecarImageExtensions = <String>{
  'jpg',
  'jpeg',
  'png',
  'webp',
  'avif',
};

/// 递归深度上限。够深到覆盖 `<下载器>/<id>/<文件>` 这类三层布局，
/// 又不至于在一棵病态目录树上走到天荒地老。
const int kMaxScanDepth = 8;

/// 目录级懒扫描的深度：1 ＝ 这一层的文件 + 每个子目录再列一次。
///
/// 为什么必须是 1 而不是 0：0 只列当前目录，子目录里有没有东西一概不知，
/// 于是「藏空目录」那条规则会把它们**全部**藏掉（三个计数都是 0）。多列一层
/// 就能分清「探过、真的空」和「里面有东西」——你那个 Download 底下两千多个
/// 哈希缓存空目录正是靠这一层被判掉的。
const int kLazyProbeDepth = 1;

/// 单次扫描的文件数上限。撞上了就停，并如实告诉用户"这个目录太大只收了前 N 个"，
/// 而不是一声不吭地扫到内存爆掉。
const int kMaxScanFiles = 50000;

/// 单次扫描的目录数上限，与 [kMaxScanFiles] 同构：撞上了就停并标 truncated。
///
/// ⛔ 只封文件数封不住「几万个空目录」那种树（下载器的哈希缓存目录）：每个目录
/// 都要回传一行、主 isolate 都要写一行，文件数一直是 0，闸门永远不咬合。
const int kMaxScanFolders = 20000;

/// 每轮扫描通过「选出封面代表」路径入队的最大数量。
///
/// 大库一次可能扫出成百上千个纯视频目录；若全部送入派生队列，
/// 会把串行的派生队列堵塞极长时间。因此设置单轮上限 200，超过即止。
const int kMaxFolderCoverDerivationEnqueuedPerScan = 200;

/// 一批回推多少条。批太小则事务开销占比高，太大则一次事务卡住的时间可感。
const int kScanBatchSize = 300;

/// 扫描进度。UI 拿它显示"已发现 N 个"，**不阻塞列表**——列表始终直接读库。
class LocalMediaScanProgress {
  const LocalMediaScanProgress({
    required this.sourceId,
    required this.discovered,
    required this.finished,
    this.truncated = false,
    this.error,
    this.automatic = false,
  });

  final String sourceId;
  final int discovered;
  final bool finished;

  /// 撞上 [kMaxScanFiles] 提前停了。
  final bool truncated;
  final String? error;

  /// 这一轮是应用自己发起的补扫（[LocalMediaScanService.refreshFolderSources]），
  /// 不是用户点的。界面据此决定要不要为失败 / 截断弹提示。
  final bool automatic;
}

/// worker 多久没有任何消息就判定卡死（见 [LocalMediaScanService] 里的看门狗）。
///
/// 取得保守：worker 只在满一批（[kScanBatchSize] 个文件或目录）时才发消息，
/// 一个装着几十万个非媒体文件的目录、慢速外置存储上一次 list 都可能很久不吭声。
const Duration kScanWorkerStallTimeout = Duration(seconds: 120);

/// 本地媒体扫描。
///
/// # ⛔ 为什么 isolate 里只走文件系统、不碰数据库
///
/// `DatabaseService` 持有的那个 `CommonDatabase` 是主 isolate 的单例，**句柄本身
/// 跨不过 isolate 边界**——这一条就足以定死分工，与 journal 模式无关。
///
/// （2026-09-11 起 `openSqliteDb()` 会开 WAL，所以「第二条连接一写就锁住整库」
/// 这个旧理由已经不成立了；想让扫描 isolate 自己开一条连接写库在技术上变得可行。
/// 但那要另建连接、另管事务与 checkpoint，收益不明，暂不动。）
///
/// 所以分工是死的：**isolate 只做遍历与 stat，把结果分批发回来；写库全部在主
/// isolate**，按批开显式事务，批与批之间让一帧出去。
///
/// # ⛔ 真正的卡顿在写库那一侧
///
/// 直觉会以为瓶颈是遍历，其实 sqlite3 的 API 是同步的：逐条 INSERT 等于每条各自
/// 提交一次事务，千级条目直接把帧吃光。[kScanBatchSize] 那一批一个事务才是关键。
class LocalMediaScanService extends GetxService {
  LocalMediaScanService({LocalMediaRepository? repository})
    : _repository = repository ?? LocalMediaRepository();

  static LocalMediaScanService get to => Get.find();

  final LocalMediaRepository _repository;

  /// NAS 源的目录列表与落库（网络在闸门外，见类文档）。
  late final WebDavFolderScanner _remoteScanner = WebDavFolderScanner(
    _repository,
  );

  static const String _tag = 'LocalMediaScan';

  /// 「设备视频」读不到系统媒体库时 [_finish] 带出去的 error。
  ///
  /// ⛔ 这不是扫描失败，界面不能拿它弹「扫描失败」：进页面、回前台都会补一轮刷新，
  /// 权限一天不回来就一天弹个不停。来源卡与浏览页已经各自给了授权入口。
  static const String mediaPermissionMissingError = 'media-permission-missing';

  final Rxn<LocalMediaScanProgress> progress = Rxn<LocalMediaScanProgress>();

  Isolate? _isolate;
  ReceivePort? _port;
  StreamSubscription<void>? _mediaStoreChanges;
  Completer<void>? _running;
  String? _runningSourceId;
  int _scanGeneration = 0;
  bool _mediaStoreRescanQueued = false;
  bool _mediaStoreChangePending = false;
  bool _closed = false;

  /// 当前这一轮是不是自动补扫发起的，进度广播据此带上 [LocalMediaScanProgress.automatic]。
  /// 只在占闸时写；[_finish] 被 `_isCurrent` 守着，读到的一定是自己那一轮的值。
  bool _runningAutomatic = false;

  /// 正在收尾的那一轮。[_finish] 会让帧，期间 isolate 的 onExit 等消息还可能
  /// 到达，靠它挡住同一轮的第二次收尾。
  Completer<void>? _finishing;

  /// worker 心跳看门狗，见 [kScanWorkerStallTimeout]。
  Timer? _watchdog;

  /// 排队等闸门的目录级扫描，按 `(sourceId, relPath)` 去重；目录级的先扫、
  /// 整源的排后（见 [_nextQueuedKey]）。
  ///
  /// ⛔ 不能让多个等待者挂在同一个 `_running.future` 上：唤醒后只有第一个进得去，
  /// 其余看到 isScanning 直接 return，页面那边以为扫完了、显示一个空目录。
  final LinkedHashMap<String, _QueuedFolderScan> _pendingFolderScans =
      LinkedHashMap<String, _QueuedFolderScan>();
  bool _folderPumping = false;

  bool get isScanning => _running != null && !_running!.isCompleted;

  LocalMediaDerivationService? get _derivationService =>
      Get.isRegistered<LocalMediaDerivationService>()
      ? Get.find<LocalMediaDerivationService>()
      : null;

  AndroidMediaStoreService? get _mediaStoreService =>
      Get.isRegistered<AndroidMediaStoreService>()
      ? Get.find<AndroidMediaStoreService>()
      : null;

  /// MediaStore 变更的去抖窗口。
  ///
  /// ⛔ 这道去抖不是优化，是必需：`ContentObserver.onChange` 在多数 ROM 上是
  /// **逐行**回调——用户经 MTP 往机器里拷 200 个文件，就是 200 次通知。而每一次
  /// 通知触发的是**整张 MediaStore 重扫**（400 条一页过 method channel + 逐批
  /// upsert）。`_mediaStoreChangePending` 那个布尔只能把"扫描期间"到达的通知并成
  /// 一次，并不能拦住"扫完了又来一批"，于是拷贝过程中会一轮接一轮地空转。
  static const Duration _mediaStoreDebounce = Duration(seconds: 3);
  Timer? _mediaStoreDebounceTimer;

  @override
  void onInit() {
    super.onInit();
    final mediaStore = _mediaStoreService;
    if (mediaStore != null) {
      _mediaStoreChanges = mediaStore.changes.listen((_) {
        _mediaStoreChangePending = true;
        _scheduleMediaStoreRescan();
      });
    }
  }

  /// 补一轮「设备视频」刷新（走同一道去抖）。
  ///
  /// 变更观察器只在进程活着时收得到通知；应用没在跑的那段时间里系统媒体库的增删，
  /// 要靠进「本机」页时补这一下才进得了库。逐页按指纹跳过没变的行，代价有界。
  void refreshMediaStoreSources() {
    if (!_repository.getSources().any(
      (source) => source.kind == LocalMediaSourceKind.mediastore,
    )) {
      return;
    }
    _mediaStoreChangePending = true;
    _scheduleMediaStoreRescan();
  }

  /// 上一次自动补扫文件夹源的时刻，配合 [_folderAutoRescanInterval] 限流。
  DateTime? _lastFolderAutoRescanAt;

  /// 自动补扫的最小间隔。桌面上窗口每拿回一次焦点都算一次「回到前台」，来回
  /// 切窗口不该每次都把整棵目录树走一遍。
  static const Duration _folderAutoRescanInterval = Duration(seconds: 60);

  /// 补扫一轮本机文件夹源（用户添加的目录 / iOS 书签）。
  ///
  /// 文件夹源没有变更通知——不用 `FileSystemEntity.watch`，理由见工作线文档
  /// §8.5——别的软件往里存了新视频，只能靠「进本机页 / 回到前台」时补扫一遍才
  /// 进得了库，「所有视频」等墙再经 [LocalMediaRepository.changeRevision] 自己
  /// 重读。整源扫描本身是增量的（指纹没变的行不重算），走同一道排队闸门，
  /// 重复请求合流到同一次（见 [_enqueue]）。
  ///
  /// 「已下载」「设备视频」「NAS」不在这里：前两个各有即时通道
  /// （`DownloadsLibrarySyncService` / [refreshMediaStoreSources]），NAS 走网络、
  /// 不该在每次切回前台时偷偷列一遍远端目录。
  void refreshFolderSources() {
    // 扫描正在跑或还有排着的：这一轮补扫顶多重复走一遍。
    if (isScanning || _pendingFolderScans.isNotEmpty) return;
    final now = DateTime.now();
    final last = _lastFolderAutoRescanAt;
    if (last != null && now.difference(last) < _folderAutoRescanInterval) {
      return;
    }
    _lastFolderAutoRescanAt = now;
    for (final source in _repository.getSources()) {
      if (!source.usesLocalFileSystem) continue;
      if (source.kind == LocalMediaSourceKind.downloads ||
          source.kind == LocalMediaSourceKind.mediastore) {
        continue;
      }
      unawaited(
        scanSource(source, automatic: true).catchError((Object e) {
          LogUtils.e('自动补扫文件夹源失败', tag: _tag, error: e);
        }),
      );
    }
  }

  /// 所有"该重扫 MediaStore 了"的路口都走这里，别在调用点直接 `_drain…`：
  /// 去抖只有收口成一处才拦得住（见 [_mediaStoreDebounce]）。
  void _scheduleMediaStoreRescan() {
    if (!_mediaStoreChangePending) return;
    _mediaStoreDebounceTimer?.cancel();
    _mediaStoreDebounceTimer = Timer(_mediaStoreDebounce, () {
      _mediaStoreDebounceTimer = null;
      if (!isScanning) unawaited(_drainMediaStoreRescans());
    });
  }

  /// 扫一个源。同一时刻只跑一个——并发扫两个目录只会让两边都变慢，
  /// 而且写库那一侧本来就是串行的。
  ///
  /// [automatic]：应用自己发起的补扫（见 [refreshFolderSources]），进度广播会带上
  /// [LocalMediaScanProgress.automatic]。
  Future<void> scanSource(
    LocalMediaSource source, {
    bool automatic = false,
  }) async {
    // NAS 源的「重新扫描」＝把根这一层重列一遍（整树后台全量扫描不在本期）。
    if (source.isRemote) {
      await _remoteScanner.scanFolder(source, '');
      return;
    }
    // ⛔ 下面的 `_scanTree` 拿 `source.path` 当**本机目录**去 listSync。远端源的
    // path 是 `dav:/…`、惰性源的 path 可能是任何东西——都绝不能走到那里。
    if (!source.usesLocalFileSystem) {
      LogUtils.i('非本机文件系统的源（${source.kind.name}）不走目录扫描', _tag);
      return;
    }
    if (source.kind == LocalMediaSourceKind.downloads) {
      // ⛔ 「已下载」不是靠走目录树建起来的：它从 `download_tasks` 同步过来
      // （下载目录是可改的设置，改之前下的片子还留在老地方，盯着当前目录扫会
      // 让它们整批消失）。见 `DownloadsLibrarySyncService` 的类文档。
      LogUtils.w('「已下载」源不走目录扫描，请改叫 DownloadsLibrarySyncService', _tag);
      return;
    }
    // ⛔ 撞上别的扫描时排队，不能静默丢弃。
    //
    // 以前这里直接 return：首次扫一个大 Download 时顺手再加一个文件夹，新来源
    // 一轮都没扫，卡片却写着「这个文件夹是空的」，之后也不会自己补扫。
    // 与目录级扫描共用 [_pendingFolderScans]，闸门放一次取一个。
    if (isScanning) {
      LogUtils.i('已有扫描在跑，整源扫描排队等待', _tag);
      return _enqueue(
        source,
        _fullScanMarker,
        full: true,
        automatic: automatic,
      );
    }
    await _runFullScan(source, automatic: automatic);
  }

  /// 整源扫描的排队键里 relPath 那一段用它——不会与任何真实相对路径撞上。
  static const String _fullScanMarker = '\u0001full';

  Future<void> _runFullScan(
    LocalMediaSource source, {
    bool automatic = false,
  }) async {
    if (source.kind == LocalMediaSourceKind.mediastore) {
      await _scanMediaStoreSource(source);
      return;
    }
    await _scanTree(
      source: source,
      scopeRelPath: '',
      maxDepth: kMaxScanDepth,
      scoped: false,
      automatic: automatic,
    );
  }

  /// 正在排队等整源扫描的来源（首页来源卡据此写「排队等待扫描」，而不是空态）。
  final RxSet<String> queuedSourceIds = <String>{}.obs;

  Future<void> _enqueue(
    LocalMediaSource source,
    String relPath, {
    bool full = false,
    bool automatic = false,
  }) {
    final key = '${source.id}\u0000$relPath';
    final existing = _pendingFolderScans[key];
    if (existing != null) {
      existing.source = source;
      // 用户亲手点的合进自动补扫：这一轮就算用户的，失败要让他看见。
      existing.automatic = existing.automatic && automatic;
      return existing.completer.future;
    }
    final job = _QueuedFolderScan(
      source,
      relPath,
      full: full,
      automatic: automatic,
    );
    _pendingFolderScans[key] = job;
    if (full) queuedSourceIds.add(source.id);
    unawaited(_pumpFolderQueue());
    return job.completer.future;
  }

  /// 扫一个目录的**这一层**：它自己的直接子文件 + 每个直接子目录再浅探一层
  /// （只为判断那个子目录是不是空的、顺手取一张封面），不再往下。
  Future<void> scanFolder({
    required LocalMediaSource source,
    required String relPath,
  }) async {
    // NAS 源走网络列目录，不进本机扫描的闸门与 isolate（见 [WebDavFolderScanner]）。
    if (source.isRemote) return _remoteScanner.scanFolder(source, relPath);
    // 同 [scanSource]：惰性源绝不能进本机目录扫描。
    if (!source.usesLocalFileSystem) return;
    if (source.kind == LocalMediaSourceKind.mediastore) {
      return;
    }
    if (source.kind == LocalMediaSourceKind.downloads) {
      return;
    }
    // ⛔ 没开「扫描 . 开头的文件夹」时，范围根落在 `.` 路径下就不扫。worker 只判
    // 子目录、够不到范围根自己；常用目录、播放队列抽屉、条目丢失弹窗都会按条目
    // 所在目录发来这种请求，放过去就会把刚收敛掉的 `.` 目录又洗回来。
    if (!_includeDot(source) &&
        LocalDirectoryPolicy.relPathHasDotSegment(relPath)) {
      return;
    }
    // ⛔ 目录级扫描撞上别的扫描时**不能**静默丢弃，要排队等。
    //
    // 这一条是「进到这一层就把它重新列一遍」的唯一驱动力（见
    // `LocalFolderBrowsePage._scanThisFolder`）。丢掉它的后果是页面那边的
    // `finally` 照样把 `_scanning` 清成 false、以为扫完了，用户看到的是一个
    // **空目录**，而且再也不会自己扫——除非退出去重进。
    //
    // 真实路径：用户进目录 A（懒扫描起步），没等完就返回、马上点进没扫过的
    // 目录 B → B 撞上 A 那一轮，直接 return → B 永远空着。
    //
    // 所以一律进 [_pendingFolderScans]：同一目录重复请求合流到同一个 completer，
    // 闸门每放一次就取下一个出来跑，见 [_pumpFolderQueue]。
    if (isScanning) LogUtils.i('已有扫描在跑，目录扫描排队等待', _tag);
    return _enqueue(source, relPath);
  }

  /// 闸门空出来就依次跑排队的目录扫描。每一处放闸（[_teardown] / releaseSlot）
  /// 都会经 [_scheduleFolderPump] 叫到这里。
  Future<void> _pumpFolderQueue() async {
    if (_folderPumping) return;
    _folderPumping = true;
    try {
      while (_pendingFolderScans.isNotEmpty && !isScanning && !_closed) {
        final key = _nextQueuedKey();
        final job = _pendingFolderScans.remove(key)!;
        if (job.full) queuedSourceIds.remove(job.source.id);
        try {
          // 排队期间源可能被用户删掉了。
          if (_repository.getSource(job.source.id) == null) continue;
          if (job.full) {
            await _runFullScan(job.source, automatic: job.automatic);
            continue;
          }
          await _scanTree(
            source: job.source,
            scopeRelPath: job.relPath,
            maxDepth: kLazyProbeDepth,
            scoped: true,
          );
        } catch (e) {
          LogUtils.e('排队的目录扫描失败', tag: _tag, error: e);
        } finally {
          if (!job.completer.isCompleted) job.completer.complete();
        }
      }
    } finally {
      _folderPumping = false;
    }
  }

  /// 下一个该跑的排队任务：**目录级的先跑**，整源扫描排在所有目录级请求之后；
  /// 同类之间先来先扫。
  ///
  /// ⛔ 目录级请求背后是一个正在等的人（浏览页、播放队列抽屉、条目丢失弹窗），
  /// 一轮只列一层、代价有界；整源扫描多是回前台时的自动补扫，晚几秒没人察觉。
  /// 纯 FIFO 的话，回前台那几个源的整树扫描会把用户刚点进的那一层压在最后。
  String _nextQueuedKey() {
    for (final entry in _pendingFolderScans.entries) {
      if (!entry.value.full) return entry.key;
    }
    return _pendingFolderScans.keys.first;
  }

  /// 撤掉一项**还没开跑**的目录级扫描（页面离开时调）。正在跑的不动；整源扫描
  /// 不经这里撤。撤掉的那一项的 completer 照常完成，等它的调用方不会被挂住。
  ///
  /// 同一目录的重复请求是合流到同一项上的：别的调用方也在等这一项时，它会跟着
  /// 一起结束（拿到的是库里现有的内容）。
  void dropQueuedFolderScan({
    required String sourceId,
    required String relPath,
  }) {
    final key = '$sourceId\u0000$relPath';
    final job = _pendingFolderScans[key];
    if (job == null || job.full) return;
    _pendingFolderScans.remove(key);
    if (!job.completer.isCompleted) job.completer.complete();
  }

  /// 放闸之后再取队列：放闸点都在同步代码中间（completer 还没 complete），
  /// 挪到微任务里等那一段跑完。
  void _scheduleFolderPump() {
    if (_pendingFolderScans.isEmpty || _closed) return;
    scheduleMicrotask(() => unawaited(_pumpFolderQueue()));
  }

  /// 把排队中的目录扫描丢掉（源被删 / 服务关闭），completer 一律收尾。
  void _dropQueuedFolderScans([String? sourceId]) {
    final dropped = <_QueuedFolderScan>[];
    _pendingFolderScans.removeWhere((_, job) {
      final match = sourceId == null || job.source.id == sourceId;
      if (match) dropped.add(job);
      return match;
    });
    for (final job in dropped) {
      if (job.full) queuedSourceIds.remove(job.source.id);
      if (!job.completer.isCompleted) job.completer.complete();
    }
  }

  /// 这个源里被隐藏的目录的**绝对路径**，交给 worker 当"别进去"的名单。
  ///
  /// 拼法必须与 worker 里那份 `p.normalize(dir.path)` 一字不差（同 `root` 那一行
  /// 的处理）：worker 拿规范化后的绝对路径去比，这边少 normalize 一次，Windows 上
  /// 就会因为 `a/b` 与 `a\b` 对不上而一条都匹配不到——而且**不报任何错**，表现成
  /// 「隐藏了却还是照扫」。
  List<String> _hiddenAbsolutePaths(LocalMediaSource source) {
    final root = source.path;
    if (root == null || root.isEmpty) return const <String>[];
    final hidden = _effectiveHiddenRelPaths(source);
    return <String>[
      for (final rel in hidden)
        if (rel.isNotEmpty) p.normalize(p.join(root, rel)),
    ];
  }

  /// 源的 `includeDotEntries` **库里的最新值**。
  ///
  /// ⛔ 不能读调用方传进来的 [LocalMediaSource]：浏览页、排队的任务手里拿的都可能
  /// 是开关切换之前的旧对象，拿旧的 true 去扫，会把刚收敛掉的 `.` 目录又洗回来。
  bool _includeDot(LocalMediaSource source) =>
      _repository.getSource(source.id)?.includeDotEntries ??
      source.includeDotEntries;

  /// 真正要「豁免收敛 / 别进去」的隐藏目录。
  ///
  /// ⛔ 没开「扫描 . 开头的文件夹」时，藏在 `.` 路径下的隐藏目录要剔掉：worker 先按
  /// 策略跳过 `.` 目录、根本轮不到隐藏判据，它们若还留在豁免名单里，开关关掉之后
  /// 那批条目就永远收敛不掉（开着开关时藏了 `.foo`、再关开关就是这个现场）。
  Set<String> _effectiveHiddenRelPaths(LocalMediaSource source) {
    final hidden = _repository.hiddenRelPaths(source.id);
    if (_includeDot(source)) return hidden;
    return <String>{
      for (final rel in hidden)
        if (!LocalDirectoryPolicy.relPathHasDotSegment(rel)) rel,
    };
  }

  Future<void> _scanTree({
    required LocalMediaSource source,

    /// 从源根算起的相对路径；'' 表示整源。
    required String scopeRelPath,
    required int maxDepth,

    /// true = 目录级懒扫描，收敛只在扫过的那一层里做。
    required bool scoped,
    bool automatic = false,
  }) async {
    var currentSource = source;
    var isBookmarkAccessActive = false;
    String? activeBookmark;

    // ⛔ 闸门必须在**任何 await 之前**占住，不能等到下面拿到 root 才占。
    //
    // bookmark 源要先 `await resolveBookmark` 再 `await startAccess`，两次调用
    // 落进这段窗口就会双双进来：后者覆盖 `_running`/`_scanGeneration`，前者的
    // [_finish] 被 [_isCurrent] 挡掉 → completer 永不完成 → 下面的
    // `await running.future` 永久挂起 → `finally` 里的 `stopAccess` 不执行
    // （安全作用域泄漏）、`_port` 不关，调用方的 `finally` 也一起被挂死。
    final running = Completer<void>();
    final generation = ++_scanGeneration;
    _running = running;
    _runningSourceId = source.id;
    _runningAutomatic = automatic;

    // 早退时把闸门还回去。complete 掉的 completer 不再是 `_isCurrent`，
    // 所以重复调用是安全的。
    void releaseSlot() {
      if (!_isCurrent(generation, running)) return;
      _running = null;
      _runningSourceId = null;
      running.complete();
      _scheduleFolderPump();
    }

    // ⛔ 占闸之后的**每一句**都必须落在这个 try 里。upsertSource / fingerprints /
    // pathsOfSource 都是同步写读库，任何一句抛出去，闸门就永远不还——isScanning
    // 恒为 true，模块到重启前一次都扫不了，而且没有任何提示。
    try {
      // ⛔ 以库里的最新行为底，别用调用方传进来的对象：它可能是开关切换 / 改名
      // 之前的旧对象（排队时被 `_enqueue` 换成旧的、浏览页一直拿着的），而下面
      // 好几处都是整行 upsert——旧对象会把新字段悄悄写回去。
      //
      // 读不到＝源已被删：什么都别写（整行 upsert 会把它写活回来），直接放闸。
      final base = _repository.getSource(source.id);
      if (base == null) {
        releaseSlot();
        return;
      }
      currentSource = base;
      if (base.kind == LocalMediaSourceKind.bookmark) {
        final bookmark = base.uri;
        if (bookmark == null || bookmark.isEmpty) {
          LogUtils.w(
            'iOS bookmark 源 ${base.id} 缺少 bookmark 数据，标记为 offline',
            _tag,
          );
          _repository.upsertSource(
            base.copyWith(offline: true, scanState: LocalMediaScanState.idle),
          );
          releaseSlot();
          return;
        }

        final resolved = await IosFolderPickerService.to.resolveBookmark(
          bookmark,
        );
        // ⛔ 每个 await 之后先确认这一轮还作数。等原生回话的工夫里这一轮可能已被
        // 取消（移除来源 / 切开关），过时的协程再往下走就会拿旧行整行 upsert
        // （把删掉的源写活、把刚切的开关改回去），还会顶掉新一轮的 `_port`。
        if (!_isCurrent(generation, running)) return;
        // 等待期间源行可能被改过（改名等），以库里此刻的那一行为底。
        final afterResolve = _repository.getSource(source.id);
        if (afterResolve == null) {
          releaseSlot();
          return;
        }
        if (resolved == null) {
          LogUtils.w('iOS bookmark 源 ${base.id} 无法解析书签，标记为 offline', _tag);
          _repository.upsertSource(
            afterResolve.copyWith(
              offline: true,
              scanState: LocalMediaScanState.idle,
            ),
          );
          releaseSlot();
          return;
        }

        final newPath = resolved.path;
        final newBookmark =
            (resolved.stale &&
                resolved.bookmark != null &&
                resolved.bookmark!.isNotEmpty)
            ? resolved.bookmark!
            : bookmark;

        currentSource = afterResolve;
        if (newPath != afterResolve.path ||
            newBookmark != afterResolve.uri ||
            afterResolve.offline) {
          currentSource = afterResolve.copyWith(
            path: newPath,
            uri: newBookmark,
            offline: false,
          );
          _repository.upsertSource(currentSource);
        }

        final accessUri = currentSource.uri!;
        final accessed = await IosFolderPickerService.to.startAccess(accessUri);
        if (!_isCurrent(generation, running)) {
          // 已经拿到的访问权要还掉：下面那个负责 stopAccess 的 finally 走不到了。
          if (accessed) {
            try {
              await IosFolderPickerService.to.stopAccess(accessUri);
            } catch (e) {
              LogUtils.w('停止 iOS bookmark 访问权失败: $e', _tag);
            }
          }
          return;
        }
        if (!accessed) {
          LogUtils.w(
            'iOS bookmark 源 ${currentSource.id} 启动访问失败，标记为 offline',
            _tag,
          );
          final latest = _repository.getSource(source.id);
          if (latest != null) {
            _repository.upsertSource(
              latest.copyWith(
                offline: true,
                scanState: LocalMediaScanState.idle,
              ),
            );
          }
          releaseSlot();
          return;
        }
        isBookmarkAccessActive = true;
        activeBookmark = accessUri;
        // startAccess 等待期间被改过的字段也带上，别让下面那次整行 upsert 写回旧值。
        final afterAccess = _repository.getSource(source.id);
        if (afterAccess == null) {
          releaseSlot();
          try {
            await IosFolderPickerService.to.stopAccess(accessUri);
          } catch (e) {
            LogUtils.w('停止 iOS bookmark 访问权失败: $e', _tag);
          }
          return;
        }
        currentSource = afterAccess;
      }

      try {
        final sourceRoot = currentSource.path;
        if (sourceRoot == null || sourceRoot.isEmpty) {
          LogUtils.w('源 ${currentSource.id} 没有路径，跳过扫描', _tag);
          releaseSlot();
          return;
        }
        final root = scopeRelPath.isEmpty
            ? sourceRoot
            : p.normalize(p.join(sourceRoot, scopeRelPath));

        // 闸门在函数开头就占住了（见那里的注释），这里只把源 id 对齐到
        // bookmark 解析后的那一份。
        _runningSourceId = currentSource.id;
        progress.value = LocalMediaScanProgress(
          sourceId: currentSource.id,
          discovered: 0,
          finished: false,
          automatic: _runningAutomatic,
        );
        if (!scoped) {
          _repository.upsertSource(
            currentSource.copyWith(scanState: LocalMediaScanState.scanning),
          );
        }

        final port = ReceivePort();
        _port = port;

        // 增量比对用的指纹：只有大小或修改时间变了的才需要重算内容派生字段。
        // ⛔ 目录级扫描只读这棵子树的：懒扫描每进一层都走这里，整源全读＝每次点进
        // 目录都在主 isolate 上建一张几万项的 Map。
        final scopePath = scoped ? root : null;
        final known = _repository.fingerprints(
          currentSource.id,
          underPath: scopePath,
        );
        // 已经归「已下载」管的文件，这一轮一条都不收——同一条内容只能有一个主人，
        // 见 [LocalMediaRepository.pathsOfSource]。**也不进 `seen`**：以前误收进
        // 这个源的那些行会因此在收敛时被标成 missing，等于让出所有权。
        final ownedByDownloads = _repository.pathsOfSource(
          kDownloadsSourceId,
          underPath: scopePath,
        );
        final seen = <String>{};
        // 目录那侧的 seen：装的是 **rel_path**（源根是空字符串），不是 path_hash。
        // 两个集合口径不同但用途一样——收敛时"这轮没再见到的"就标 missing。
        final seenFolders = <String>{};

        /// 这一轮**真的 list 过**的目录（有效 rel_path）。只有它们够格被标成探过，
        /// 也只有它们的孩子够格参与收敛——没列过就没资格对它下结论。
        final listedRelPaths = <String>{};

        /// 同上，绝对路径版，条目收敛按它筛。
        final listedFolderPaths = <String>{};
        var discovered = 0;
        var truncated = false;
        String? failure;
        var enqueuedFolderCovers = 0;

        /// 有一批写库失败了。那一批的新文件没进库，这一轮不能当成完整的结论去
        /// 收敛 missing，收尾按 interrupted 处理。
        var batchFailed = false;

        /// 看门狗上一次检查之后 worker 来过消息没有，见 [_startWatchdog]。
        var workerHeard = true;

        // ⛔ 背压是**拉取式**的：worker 每发一批就停下来等主 isolate 回一句 `next`，
        // 主 isolate 把这一批写完库、让出一帧之后才回。
        //
        // 以前是处理时 `subscription.pause()`：那只让主 isolate 这边不往下读，worker
        // 照样全速遍历、照样往 SendPort 里塞——几万个目录的树上，消息全堆在主 isolate
        // 的端口缓冲里，内存跟着涨，暂停等于没暂停。
        SendPort? workerControl;
        void requestNext() {
          if (_isCurrent(generation, running)) workerControl?.send('next');
        }

        port.listen((dynamic message) async {
          if (!_isCurrent(generation, running)) return;
          workerHeard = true;
          // ⛔ isolate 意外死亡的两种形状必须接住，否则 `_running` 永远不完成、
          // 页面就一直卡在"扫描中"：
          //   - `onError` 送回来的是 [error, stackTrace] 这样一个 List；
          //   - `onExit` 送回来的是 null。
          if (message is List) {
            final error = message.isEmpty
                ? '扫描 isolate 意外退出'
                : '${message.first}';
            unawaited(
              _finish(
                currentSource,
                seen,
                discovered,
                truncated,
                error,
                running,
                offline: false,
                generation: generation,
                scoped: scoped,
                scopeRelPath: scopeRelPath,
                listedRelPaths: listedRelPaths,
                listedFolderPaths: listedFolderPaths,
              ),
            );
            return;
          }
          if (message == null) {
            // 正常走完时 'done' 已经先到并完成了 running，这里就是个 no-op。
            // 如果没有 done 就退出，不能把半次扫描当成成功，否则会错误收敛
            // missing。
            unawaited(
              _finish(
                currentSource,
                seen,
                discovered,
                truncated,
                '扫描 isolate 意外退出',
                running,
                offline: false,
                generation: generation,
                scoped: scoped,
                scopeRelPath: scopeRelPath,
                listedRelPaths: listedRelPaths,
                listedFolderPaths: listedFolderPaths,
              ),
            );
            return;
          }
          if (message is! Map) return;
          // ⛔ 整段 switch 必须兜住：这里全是同步写库，任何一处抛出去（写库、入队、
          // 进度赋值），worker 就永远等不到 `next`，闸门也永远不还。
          try {
            switch (message['type'] as String?) {
              case 'hello':
                workerControl = message['port'] as SendPort?;
              case 'batch':
                final records = (message['files'] as List).cast<Map>();
                final items = <LocalMediaItem>[];
                final derivationCandidates = <LocalMediaItem>[];
                final now = DateTime.now().millisecondsSinceEpoch;
                for (final record in records) {
                  final path = record['path'] as String;
                  if (ownedByDownloads.contains(path)) continue;
                  // 符号链接按真实路径去重。这一轮走到的范围内 worker 自己去过重了；
                  // 目录级扫描只走一棵子树，要问库里**子树之外**是不是已经有一个
                  // 链接指着同一个文件（子树里面的不能算，见 [linkPathsTo]）。
                  // 被挡下的不进 seen：它若以前在库里，这一轮收敛时会被标成 missing。
                  final linkTarget = record['linkTarget'] as String?;
                  if (scoped &&
                      linkTarget != null &&
                      _repository
                          .linkPathsTo(
                            sourceId: currentSource.id,
                            linkTarget: linkTarget,
                          )
                          .any((other) => !p.isWithin(root, other))) {
                    continue;
                  }
                  final hash = _hashPath(path);
                  seen.add(hash);
                  final size = record['size'] as int?;
                  final modified = record['modified'] as int?;
                  final fingerprint = known[hash];
                  final name = p.basename(path);
                  final kind = (record['kind'] as String?) == 'image'
                      ? LocalMediaItemKind.image
                      : LocalMediaItemKind.video;
                  final item = LocalMediaItem(
                    id: LocalMediaItem.buildId(currentSource.id, hash),
                    sourceId: currentSource.id,
                    pathHash: hash,
                    path: path,
                    kind: kind,
                    name: name,
                    sortName: naturalSortKey(name),
                    ext: (record['ext'] as String?)?.toLowerCase(),
                    sizeBytes: size,
                    modifiedAt: modified,
                    sidecarImagePath: record['sidecar'] as String?,
                    linkTarget: linkTarget,
                    folderPath: p.dirname(path),
                    addedAt: now,
                  );
                  final unchanged =
                      fingerprint != null &&
                      !fingerprint.missing &&
                      fingerprint.sizeBytes == size &&
                      fingerprint.modifiedAt == modified &&
                      fingerprint.sidecarImagePath == item.sidecarImagePath;
                  // 没变过的老条目连 upsert 都不用发，但仍要补跑尚未完成的
                  // 内容派生（例如升级前已经扫过的旧条目）。
                  if (!unchanged) items.add(item);
                  // 视频与图片均需派生元数据：视频通过 media-kit 提取时长/宽高/帧率，
                  // 图片走独立的只读文件头通道获取宽高（毫秒级、互不阻塞）。
                  // ⛔ 视频「探测过但没读出来」（库里的 meta_probed）同样算齐：否则
                  // 解不出时长/宽高的文件每次冷启动都会重新排队、白开一次 Player。
                  final hasMetadata = switch (kind) {
                    LocalMediaItemKind.video =>
                      fingerprint != null &&
                          (fingerprint.hasMetadata || fingerprint.metaProbed),
                    LocalMediaItemKind.image =>
                      fingerprint?.hasImageMetadata ?? false,
                  };
                  if (!unchanged || !hasMetadata) {
                    derivationCandidates.add(item);
                  }
                }
                discovered += records.length;
                if (items.isNotEmpty) {
                  try {
                    _repository.upsertItems(items);
                    _enqueueDerivation(derivationCandidates);
                  } catch (e) {
                    LogUtils.e('写入扫描批次失败', tag: _tag, error: e);
                    batchFailed = true;
                  }
                } else {
                  _enqueueDerivation(derivationCandidates);
                }
                progress.value = LocalMediaScanProgress(
                  sourceId: currentSource.id,
                  discovered: discovered,
                  finished: false,
                  automatic: _runningAutomatic,
                );
                // 让一帧出去，再放行下一批。
                await Future<void>.delayed(Duration.zero);
                // ⛔ 只有 batch / folders 这两支才回 `next`：'done'/'error' 走 [_finish]，
                // worker 那边已经不再等了。**任何新增的"worker 发完会等"的消息类型都
                // 必须自己回**——漏一处就是 worker 永久挂起，表现成「扫描卡在半路不动、
                // 进度条不再跳」，而且没有任何报错。
                requestNext();
              case 'folders':
                final records = (message['folders'] as List).cast<Map>();
                final folders = <LocalMediaFolder>[];
                // ⛔ 占位行要和列过的行分开写：前者走 `DO NOTHING`，不然它那两个
                // null（封面、修改时间）会把之前学到的值盖掉。见
                // [LocalMediaRepository.upsertFolderStubs] 的注释。
                final stubs = <LocalMediaFolder>[];
                // worker 列目录时就知道这一层有没有视频；没有视频的目录不可能挑出
                // 封面代表，下面那两道查询对它们一律不发。
                final foldersWithVideo = <String>{};
                for (final record in records) {
                  final rawRel = (record['rel'] as String?) ?? '';
                  final relPath = scopeRelPath.isEmpty
                      ? rawRel
                      : (rawRel.isEmpty
                            ? scopeRelPath
                            : '$scopeRelPath/$rawRel');
                  final isStub = (record['stub'] as bool?) ?? false;
                  if ((record['hasVideo'] as bool?) ?? false) {
                    foldersWithVideo.add(relPath);
                  }
                  seenFolders.add(relPath);
                  if (!isStub) {
                    listedRelPaths.add(relPath);
                    final abs = record['path'] as String?;
                    if (abs != null && abs.isNotEmpty) {
                      listedFolderPaths.add(abs);
                    }
                  }
                  // 源根那一行的名字用源的显示名（用户自己起的），而不是磁盘上那截
                  // 目录名——他在来源列表里看到的是哪个名字，进去之后就该还是哪个。
                  final name = relPath.isEmpty
                      ? currentSource.displayName
                      : relPath.split('/').last;
                  (isStub ? stubs : folders).add(
                    LocalMediaFolder(
                      id: LocalMediaFolder.buildId(currentSource.id, relPath),
                      sourceId: currentSource.id,
                      relPath: relPath,
                      // 源根是树顶，没有上一级：null 而不是空字符串。空字符串是
                      // 「我的父亲是源根」的意思，两者不能混。
                      parentRelPath: relPath.isEmpty
                          ? null
                          : _parentRelPath(relPath),
                      name: name,
                      sortName: naturalSortKey(name),
                      folderPath: record['path'] as String?,
                      coverPath: record['cover'] as String?,
                      modifiedAt: record['modified'] as int?,
                    ),
                  );
                }
                if (folders.isNotEmpty || stubs.isNotEmpty) {
                  try {
                    if (folders.isNotEmpty) _repository.upsertFolders(folders);
                    if (stubs.isNotEmpty) _repository.upsertFolderStubs(stubs);
                  } catch (e) {
                    LogUtils.e('写入扫描目录批次失败', tag: _tag, error: e);
                    batchFailed = true;
                  }

                  // ⭐ 纯视频目录封面代表入队派生：
                  // 针对本轮真正扫描到的目录（排除 stub），若未 pin 且尚无封面，
                  // 挑出该目录下首个缺少缩略图的视频入队派生，生成缩略图后自动回填目录封面。
                  try {
                    final derivation = _derivationService;
                    if (derivation != null &&
                        foldersWithVideo.isNotEmpty &&
                        enqueuedFolderCovers <
                            kMaxFolderCoverDerivationEnqueuedPerScan) {
                      // ⛔ 一条 IN 查询问清「这批里谁还缺封面」，不要逐个 [getFolder]
                      // 点查：封顶常量只封入队数，封不住点查次数，几千目录的树就是
                      // 几千次同步 select 全压在主 isolate 上。
                      final needing = _repository.foldersNeedingCover(
                        sourceId: currentSource.id,
                        relPaths: [
                          for (final f in folders)
                            if (foldersWithVideo.contains(f.relPath)) f.relPath,
                        ],
                      );
                      for (final folder in folders) {
                        if (!foldersWithVideo.contains(folder.relPath)) {
                          continue;
                        }
                        if (enqueuedFolderCovers >=
                            kMaxFolderCoverDerivationEnqueuedPerScan) {
                          break;
                        }
                        // 不在 needing 里 = 已 pin / 已有封面，跳过。
                        // 在里面但值是空串 = 库里那一列空着，拿刚扫出来的路径兜底。
                        final known = needing[folder.relPath];
                        if (known == null) continue;
                        final absPath = known.isEmpty
                            ? folder.folderPath
                            : known;
                        if (absPath == null || absPath.isEmpty) continue;

                        final candidate = _repository
                            .firstVideoNeedingThumbInFolder(
                              sourceId: currentSource.id,
                              folderPath: absPath,
                            );
                        if (candidate != null) {
                          enqueuedFolderCovers++;
                          unawaited(
                            derivation.enqueue(
                              candidate,
                              generateThumbnail: true,
                              background: true,
                            ),
                          );
                        }
                      }
                    }
                  } catch (e) {
                    LogUtils.w('挑选并入队目录封面代表失败: $e', _tag);
                  }
                }
                await Future<void>.delayed(Duration.zero);
                requestNext();
              case 'done':
                truncated = message['truncated'] as bool? ?? false;
                final failedFolders = (message['failedFolders'] as List?)
                    ?.cast<String>();
                final rawFailedFolderRels =
                    (message['failedFolderRels'] as List?)?.cast<String>();
                String toSourceRel(String rel) {
                  if (scopeRelPath.isEmpty) return rel;
                  return rel.isEmpty ? scopeRelPath : '$scopeRelPath/$rel';
                }

                final failedFolderRels = rawFailedFolderRels
                    ?.map(toSourceRel)
                    .toList();
                // 深度封顶、只留了占位行的目录：这一轮没走进去，收敛时整棵豁免。
                final notWalkedFolders = (message['notWalkedFolders'] as List?)
                    ?.cast<String>();
                final notWalkedFolderRels =
                    (message['notWalkedFolderRels'] as List?)
                        ?.cast<String>()
                        .map(toSourceRel)
                        .toList();
                unawaited(
                  _finish(
                    currentSource,
                    seen,
                    discovered,
                    truncated,
                    message['error'] as String?,
                    running,
                    offline: message['offline'] as bool? ?? false,
                    generation: generation,
                    failedFolders: failedFolders,
                    seenFolders: seenFolders,
                    failedFolderRels: failedFolderRels,
                    notWalkedFolders: notWalkedFolders,
                    notWalkedFolderRels: notWalkedFolderRels,
                    batchFailed: batchFailed,
                    scoped: scoped,
                    scopeRelPath: scopeRelPath,
                    listedRelPaths: listedRelPaths,
                    listedFolderPaths: listedFolderPaths,
                  ),
                );
              case 'error':
                failure = message['message'] as String? ?? '扫描失败';
                unawaited(
                  _finish(
                    currentSource,
                    seen,
                    discovered,
                    truncated,
                    failure,
                    running,
                    offline: message['offline'] as bool? ?? false,
                    generation: generation,
                    scoped: scoped,
                    scopeRelPath: scopeRelPath,
                    listedRelPaths: listedRelPaths,
                    listedFolderPaths: listedFolderPaths,
                  ),
                );
            }
          } catch (e, st) {
            LogUtils.e('处理扫描消息失败，本轮按出错收尾', tag: _tag, error: e, stackTrace: st);
            unawaited(
              _abortRun(
                currentSource,
                running,
                generation: generation,
                error: '$e',
                scoped: scoped,
                scopeRelPath: scopeRelPath,
              ),
            );
          }
        });

        try {
          final collectImages =
              currentSource.mediaKinds == LocalMediaKinds.image ||
              currentSource.mediaKinds == LocalMediaKinds.both;
          final collectVideos =
              currentSource.mediaKinds == LocalMediaKinds.video ||
              currentSource.mediaKinds == LocalMediaKinds.both;
          final isolate = await Isolate.spawn(
            _scanWorkerEntry,
            <String, Object?>{
              'send': port.sendPort,
              'root': root,
              // 目录级扫描时 root 是那一层，判「链接指回来源内部」要用整个来源的根。
              'sourceRoot': sourceRoot,
              'recursive': currentSource.recursive,
              'maxDepth': maxDepth,
              'maxFiles': kMaxScanFiles,
              'maxFolders': kMaxScanFolders,
              'batchSize': kScanBatchSize,
              'videoExts': kLocalVideoExtensions.toList(),
              'imageExts': kSidecarImageExtensions.toList(),
              // 用户隐藏过的目录：**整棵子树连列都不列**。
              //
              // ⛔ 不能只在界面上过滤——「隐藏」这条功能一半的价值就在"别去遍历
              // 它"（用户的原话是"不需要展示和遍历"）：一个装着几万个缓存文件的
              // 目录，藏了还照扫，该省的时间一秒都没省下。
              //
              // ⛔ 扫描根**自己**不在此列（见 worker 里那条判据）：用户开着
              // 「显示隐藏的文件夹」主动点进一个隐藏目录时，那一层照样要列出来，
              // 否则他看到的是一屏"空的"。
              'skipPaths': _hiddenAbsolutePaths(currentSource),
              'includeDot': _includeDot(currentSource),
              'collectImages': collectImages,
              'collectVideos': collectVideos,
            },
            errorsAreFatal: true,
            onError: port.sendPort,
            onExit: port.sendPort,
          );
          if (_isCurrent(generation, running)) {
            _isolate = isolate;
          } else {
            isolate.kill(priority: Isolate.immediate);
          }
        } catch (e) {
          LogUtils.e('启动扫描 isolate 失败', tag: _tag, error: e);
          unawaited(
            _finish(
              currentSource,
              seen,
              discovered,
              truncated,
              '$e',
              running,
              offline: !_directoryExists(root),
              generation: generation,
              scoped: scoped,
              scopeRelPath: scopeRelPath,
              listedRelPaths: listedRelPaths,
              listedFolderPaths: listedFolderPaths,
            ),
          );
        }

        _startWatchdog(
          generation: generation,
          running: running,
          consumeHeard: () {
            final heard = workerHeard;
            workerHeard = false;
            return heard;
          },
          onStall: (silentFor) => _abortRun(
            currentSource,
            running,
            generation: generation,
            error: '扫描超时：${silentFor.inSeconds} 秒没有任何进展',
            scoped: scoped,
            scopeRelPath: scopeRelPath,
          ),
        );

        await running.future;
      } finally {
        if (isBookmarkAccessActive && activeBookmark != null) {
          try {
            await IosFolderPickerService.to.stopAccess(activeBookmark);
          } catch (e) {
            LogUtils.w('停止 iOS bookmark 访问权失败: $e', _tag);
          }
        }
      }
    } catch (e, s) {
      LogUtils.e('扫描过程抛出异常，收尾并还闸', tag: _tag, error: e, stackTrace: s);
      await _abortRun(
        currentSource,
        running,
        generation: generation,
        error: '$e',
        scoped: scoped,
        scopeRelPath: scopeRelPath,
      );
    }
  }

  /// worker 心跳看门狗：连续 [kScanWorkerStallTimeout] 没收到 worker 的任何消息，
  /// 就判定卡死、走 [onStall] 放闸。
  ///
  /// ⛔ 不在这里设防的话，一次卡住的 `listSync`（网络挂载盘断开、不响应的 FUSE）
  /// 会让闸门永远不还：之后所有目录级扫描无限排队，浏览页一直转圈，只能杀进程。
  ///
  /// ⛔ 按**检查次数**数，不按墙钟时间差：应用被系统挂起期间 Timer 不触发、worker
  /// 也停着，回到前台时墙钟差会一下子超过阈值——按时间差算会把一轮好好的扫描
  /// 冤枉成卡死。
  void _startWatchdog({
    required int generation,
    required Completer<void> running,
    required bool Function() consumeHeard,
    required Future<void> Function(Duration silentFor) onStall,
  }) {
    _watchdog?.cancel();
    _watchdog = null;
    // 启动 isolate 失败时这一轮可能已经收完尾了。
    if (!_isCurrent(generation, running)) return;
    const tick = Duration(seconds: 15);
    final maxSilentTicks = (kScanWorkerStallTimeout.inSeconds / tick.inSeconds)
        .ceil();
    var silentTicks = 0;
    _watchdog = Timer.periodic(tick, (timer) {
      if (!_isCurrent(generation, running)) {
        timer.cancel();
        return;
      }
      // 正在收尾：worker 已经收掉了，不再算它的心跳。
      if (identical(_finishing, running)) return;
      if (consumeHeard()) {
        silentTicks = 0;
        return;
      }
      silentTicks++;
      if (silentTicks < maxSilentTicks) return;
      timer.cancel();
      final silentFor = tick * silentTicks;
      LogUtils.w('扫描 worker ${silentFor.inSeconds} 秒没有任何消息，判定卡死并放闸', _tag);
      unawaited(onStall(silentFor));
    });
  }

  /// 异常路径的收尾：走 [_finish]（回写源状态、进度带错误），它自己出意外也要把
  /// isolate 收掉、闸门还回去。
  Future<void> _abortRun(
    LocalMediaSource source,
    Completer<void> running, {
    required int generation,
    required String error,
    bool scoped = false,
    String scopeRelPath = '',
  }) async {
    try {
      await _finish(
        source,
        const <String>{},
        progress.value?.discovered ?? 0,
        false,
        error,
        running,
        offline: false,
        generation: generation,
        scoped: scoped,
        scopeRelPath: scopeRelPath,
      );
    } catch (e) {
      LogUtils.e('异常收尾时 _finish 再次失败', tag: _tag, error: e);
    }
    // 另一路收尾正在进行时由它负责放闸；这里只兜「谁都没放」的情况。
    if (_isCurrent(generation, running) && !identical(_finishing, running)) {
      _teardown();
      running.complete();
    }
  }

  /// 跑**一轮**MediaStore 重扫。
  ///
  /// ⛔ 这里绝不能套 `while (_mediaStoreChangePending)` 重来：拷贝文件的过程中
  /// 变更是持续到达的，那个循环会在上一轮扫完的瞬间原地开下一轮，把
  /// [_mediaStoreDebounce] 整个架空。扫描期间又变脏了就交回给去抖排队。
  Future<void> _drainMediaStoreRescans() async {
    if (_mediaStoreRescanQueued || isScanning) return;
    _mediaStoreRescanQueued = true;
    try {
      _mediaStoreChangePending = false;
      for (final source in _repository.getSources()) {
        if (source.kind != LocalMediaSourceKind.mediastore) continue;
        await scanSource(source);
      }
    } finally {
      _mediaStoreRescanQueued = false;
      _scheduleMediaStoreRescan();
    }
  }

  Future<void> _scanMediaStoreSource(LocalMediaSource source) async {
    final mediaStore = _mediaStoreService;
    if (mediaStore == null) {
      LogUtils.w('MediaStore 服务未注册，跳过源 ${source.id}', _tag);
      return;
    }
    if (isScanning) {
      LogUtils.i('已有扫描在跑，忽略 MediaStore 刷新', _tag);
      return;
    }

    final running = Completer<void>();
    final generation = ++_scanGeneration;
    _running = running;
    _runningSourceId = source.id;
    _runningAutomatic = false;
    progress.value = LocalMediaScanProgress(
      sourceId: source.id,
      discovered: 0,
      finished: false,
    );
    final seen = <String>{};
    int? afterModifiedAtSeconds;
    int? afterMediaStoreId;
    var discovered = 0;
    String? failure;
    var restoredAccess = false;

    // ⛔ 占闸之后的同步写读库都要落在 try 里，抛出去就是闸门永远不还，见 [_scanTree]。
    try {
      // ⛔ 先确认读得到，再查。没有权限时 MediaStore **不报错**，只是安静地只返回
      // 本应用自己写的那几条——照常往下走，收敛会把库里整个「设备视频」标成
      // missing：卡片还在，点进去一片空（2026-10-27 用户报：一进应用就看到「设备
      // 视频」，点进去什么都没有；再点一次「添加设备视频」重新授权才刷出来）。
      // 权限被系统「长期未使用自动撤销」、或者换机恢复备份（库跟着回来、运行时
      // 权限没回来）都会撞上。处置：库里的条目一条不动，源标离线，页面据此给授权入口。
      final readable = await _canReadMediaStore();
      // ⛔ 每个 await 之后先确认这一轮还作数：等待期间被取消（移除来源）的话，
      // 下面的写库会把已删的源写活、把条目写成没有主人的孤儿行。
      if (!_isCurrent(generation, running)) return;
      if (!readable) {
        LogUtils.w('读不到系统媒体库（没有权限），「设备视频」保留库内条目并标为离线', _tag);
        await _finish(
          source,
          const <String>{},
          0,
          false,
          mediaPermissionMissingError,
          running,
          offline: true,
          generation: generation,
          allowMissing: false,
        );
        // [_finish] 已经把 running 收尾了。
        return;
      }
      // 读不到＝源已被删：什么都别写（整行 upsert 会把它写活回来）。
      final latestSource = _repository.getSource(source.id);
      if (latestSource == null) {
        await _finish(
          source,
          const <String>{},
          0,
          false,
          null,
          running,
          offline: false,
          generation: generation,
          allowMissing: false,
        );
        return;
      }
      final wasOffline = latestSource.offline;
      _repository.upsertSource(
        latestSource.copyWith(scanState: LocalMediaScanState.scanning),
      );
      // 从「没权限、离线」回到读得到：没权限那段时间没做成的封面（抓帧全是
      // Permission denied）作废重来，露在外面的卡片会再要一次。放在这里而不是
      // 授权回调里：要等源先摘掉离线标记，派生那边才肯接这些条目。
      if (wasOffline) restoredAccess = true;
      final known = _repository.fingerprints(source.id);
      // 句柄 → 库里已经认下的真实路径（见 [_reusableMediaStorePath]）。
      final pathByUri = <String, String>{};
      for (final path in _repository.pathsOfSource(source.id)) {
        if (path.startsWith('content://')) continue;
        final uri = known[_hashPath(path)]?.mediaStoreUri;
        if (uri != null && uri.isNotEmpty) pathByUri[uri] = path;
      }
      while (_isCurrent(generation, running)) {
        final records = await mediaStore.queryVideos(
          afterModifiedAtSeconds: afterModifiedAtSeconds,
          afterMediaStoreId: afterMediaStoreId,
          limit: AndroidMediaStoreService.pageSize,
        );
        // 等这一页的工夫里被取消了：这一页一条都别写。
        if (!_isCurrent(generation, running)) return;
        if (records.isEmpty) break;

        final now = DateTime.now().millisecondsSinceEpoch;
        final items = <LocalMediaItem>[];
        final derivationCandidates = <LocalMediaItem>[];
        final resolvedPaths = <String?>[
          for (final record in records)
            _reusableMediaStorePath(record, pathByUri) ??
                _resolveMediaStorePath(record),
        ];
        // ⛔ 只问这一页的路径归不归别人管，不要一开头把「别的源全部路径」整张
        // 拉进内存：显式来源一大，那张 Set 就是几万条字符串常驻整轮扫描。
        final ownedElsewhere = _repository.pathsOwnedElsewhereAmong(source.id, [
          for (var i = 0; i < records.length; i++)
            resolvedPaths[i] ?? records[i].contentUri,
        ]);
        for (var i = 0; i < records.length; i++) {
          final record = records[i];
          final resolved = resolvedPaths[i];
          final identityPath = resolved ?? record.contentUri;
          if (identityPath.isEmpty) continue;

          // ⛔ MediaStore 是兜底来源，给每一个显式来源让位：
          // MediaStore 是"把机器上所有视频都列出来"的兜底来源；用户手动加的目录源和「已下载」都是
          // 显式表达。同一个文件只能有一个主人，规则定为：MediaStore 给所有非 MediaStore 的源让位。
          // 让掉的路径也不要 seen.add(hash)——理由同目录扫描给「已下载」让位那处：不进 seen，
          // 以前误收进这个源的行才会在收敛时被标成 missing，等于把所有权交出去。
          if (ownedElsewhere.contains(identityPath)) continue;

          final hash = _hashPath(identityPath);
          seen.add(hash);
          final name = record.displayName.trim().isEmpty
              ? 'video'
              : record.displayName;
          const kind = LocalMediaItemKind.video;
          final fingerprint = known[hash];
          final hasMetadata = switch (kind) {
            LocalMediaItemKind.video =>
              fingerprint != null &&
                  (fingerprint.hasMetadata || fingerprint.metaProbed),
            LocalMediaItemKind.image => fingerprint?.hasImageMetadata ?? false,
          };
          final item = LocalMediaItem(
            id: LocalMediaItem.buildId(source.id, hash),
            sourceId: source.id,
            pathHash: hash,
            path: identityPath,
            mediaStoreUri: record.contentUri,
            kind: kind,
            name: name,
            sortName: naturalSortKey(name),
            ext: _extensionOf(name, record.mimeType),
            sizeBytes: record.sizeBytes,
            modifiedAt: record.modifiedAt,
            durationMs: record.durationMs,
            width: record.width,
            height: record.height,
            folderPath: resolved != null
                ? p.dirname(resolved)
                : _mediaStoreFolder(record),
            addedAt: record.addedAt ?? now,
          );
          final unchanged =
              fingerprint != null &&
              !fingerprint.missing &&
              fingerprint.sizeBytes == item.sizeBytes &&
              fingerprint.modifiedAt == item.modifiedAt &&
              fingerprint.durationMs == item.durationMs &&
              fingerprint.width == item.width &&
              fingerprint.height == item.height &&
              // ⛔ 句柄也要比：用户在系统设置里清一次「媒体存储」的数据，
              // MediaStore 会把所有 _ID 重新分配一遍——文件没动，size/mtime
              // 一模一样，但每一条的 content:// 都换了。不比这一列的话，库里
              // 会留着一个已经失效的句柄，而只授予 READ_MEDIA_VIDEO（没给
              // 「所有文件访问」）时那条就再也播不了了。
              fingerprint.mediaStoreUri == item.mediaStoreUri;
          if (!unchanged) items.add(item);
          if (!unchanged || !hasMetadata) {
            derivationCandidates.add(item);
          }
        }

        if (items.isNotEmpty) _repository.upsertItems(items);
        _enqueueDerivation(derivationCandidates);
        discovered += records.length;
        progress.value = LocalMediaScanProgress(
          sourceId: source.id,
          discovered: discovered,
          finished: false,
          automatic: _runningAutomatic,
        );
        if (records.length < AndroidMediaStoreService.pageSize) break;
        final last = records.last;
        final lastModifiedAtSeconds = last.modifiedAtSeconds;
        final lastMediaStoreId = last.mediaStoreId;
        if (lastModifiedAtSeconds == null || lastMediaStoreId == null) {
          throw StateError('MediaStore page is missing its cursor key');
        }
        afterModifiedAtSeconds = lastModifiedAtSeconds;
        afterMediaStoreId = lastMediaStoreId;
        await Future<void>.delayed(Duration.zero);
      }

      if (_isCurrent(generation, running)) {
        final changedDuringScan = _mediaStoreChangePending;
        await _finish(
          source,
          seen,
          discovered,
          false,
          null,
          running,
          offline: false,
          generation: generation,
          allowMissing: !changedDuringScan,
        );
        if (restoredAccess) _derivationService?.retryAfterAccessRestored();
      }
    } catch (e, s) {
      failure = '$e';
      AndroidMediaStoreService.logQueryFailure(e, s);
      await _finish(
        source,
        seen,
        discovered,
        false,
        failure,
        running,
        offline: false,
        generation: generation,
      );
    }

    return running.future;
  }

  static Future<bool> _canReadMediaStore() async {
    if (!Get.isRegistered<PermissionService>()) return true;
    return PermissionService.to.canReadMediaStore();
  }

  static String? _extensionOf(String name, String? mimeType) {
    final fromName = p.extension(name).replaceFirst('.', '').toLowerCase();
    if (fromName.isNotEmpty) return fromName;
    final fromMime = mimeType?.split('/').last.toLowerCase();
    return fromMime == null || fromMime.isEmpty ? null : fromMime;
  }

  static String? _mediaStoreFolder(AndroidMediaStoreVideo record) {
    final relative = record.relativePath?.replaceAll('\\', '/').trim();
    if (relative != null && relative.isNotEmpty) {
      return relative.replaceFirst(RegExp(r'/+$'), '');
    }
    final bucket = record.bucketName?.trim();
    return bucket == null || bucket.isEmpty ? null : bucket;
  }

  /// 把 MediaStore 的 (volumeName, relativePath, displayName) 拼回真实文件路径。
  ///
  /// ⛔ 拼完**必须 existsSync 验一下**再采信：卷名到挂载点的映射是约定不是契约。
  /// 主卷是 `external_primary` → `/storage/emulated/0`；SD 卡的 volumeName 形如
  /// `1a2b-3c4d`（小写），而挂载点在多数 ROM 上是 `/storage/1A2B-3C4D`（大写）
  /// ——两种都试。一个都对不上就返回 null，那一条继续用 content:// 当身份。
  ///
  /// ⭐ 每个卷「哪个挂载点是对的」探明一次就记进 [_mountByVolume]，之后同卷的每条
  /// 只 existsSync 那一个候选；对不上（文件不在那儿、或挂载点变了）才回退把其余
  /// 候选重探一遍并更新缓存。以前每条都要把两三个候选挨个 stat，一页 400 条全压在
  /// 主 isolate 上。
  static final Map<String, String> _mountByVolume = <String, String>{};

  /// 这个卷可能挂在哪些挂载点上（按试探顺序）。
  static List<String> _mediaStoreMountCandidates(String? volume) {
    final candidates = <String>[];
    if (volume == null || volume.isEmpty || volume == 'external_primary') {
      candidates.add('/storage/emulated/0');
    } else {
      candidates.add('/storage/$volume');
      final upper = volume.toUpperCase();
      if (upper != volume) {
        candidates.add('/storage/$upper');
      }
      candidates.add('/storage/emulated/0');
    }
    return candidates;
  }

  /// 库里已经替这个句柄认下过真实路径、且这条记录的位置没变时，直接复用，不再 stat。
  ///
  /// ⭐ 每次进「设备视频」、每次回前台都要把整张系统媒体库过一遍，以前每条都
  /// `existsSync` 一次、全压在主 isolate 上。句柄（content://）没变、拼出来的路径
  /// 恰好就是库里那条，说明还是同一个文件在同一个位置；位置变了（被移动 / 改名）
  /// 拼出来的就对不上，照旧走 [_resolveMediaStorePath] 去验。
  static String? _reusableMediaStorePath(
    AndroidMediaStoreVideo record,
    Map<String, String> pathByUri,
  ) {
    final known = pathByUri[record.contentUri];
    if (known == null) return null;
    final relativePath = record.relativePath?.trim();
    if (relativePath == null || relativePath.isEmpty) return null;
    final displayName = record.displayName.trim();
    if (displayName.isEmpty) return null;
    for (final mount in _mediaStoreMountCandidates(record.volumeName?.trim())) {
      if (p.normalize(p.join(mount, relativePath, displayName)) == known) {
        return known;
      }
    }
    return null;
  }

  static String? _resolveMediaStorePath(AndroidMediaStoreVideo record) {
    try {
      final relativePath = record.relativePath?.trim();
      if (relativePath == null || relativePath.isEmpty) return null;
      final displayName = record.displayName.trim();
      if (displayName.isEmpty) return null;

      final volume = record.volumeName?.trim();
      final candidates = _mediaStoreMountCandidates(volume);

      final volumeKey = volume ?? '';
      final cachedMount = _mountByVolume[volumeKey];
      if (cachedMount != null) {
        final candidate = p.normalize(
          p.join(cachedMount, relativePath, displayName),
        );
        if (File(candidate).existsSync()) return candidate;
      }
      for (final mount in candidates) {
        if (mount == cachedMount) continue;
        final candidate = p.normalize(p.join(mount, relativePath, displayName));
        if (File(candidate).existsSync()) {
          _mountByVolume[volumeKey] = mount;
          return candidate;
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// 一轮扫描的收尾：收敛 missing → 标探过 → 回填计数 → 封面冒泡 → 回写源行 →
  /// 广播完成 → 放闸。
  ///
  /// ⭐ 全量扫描的这几段之间各让一帧：收敛几万个 seen 键、回填全源计数、上万个
  /// 目录的探测时间与封面冒泡，一口气同步做完就是一次看得见的卡顿。让帧期间闸门
  /// 照旧占着（`running` 还没完成），别的扫描进不来；每次让帧回来都要重新确认这一
  /// 轮还作数——被取消了就什么都别再写，放闸的事 [cancel] 已经做了。
  ///
  /// ⛔ 同一轮只许收尾一次（[_finishing]）：让帧期间 isolate 的退出通知、看门狗、
  /// 消息处理的异常兜底都可能再叫一次。
  Future<void> _finish(
    LocalMediaSource source,
    Set<String> seen,
    int discovered,
    bool truncated,
    String? error,
    Completer<void> running, {
    required bool offline,
    required int generation,
    bool allowMissing = true,
    List<String>? failedFolders,

    /// 这一轮走到过的目录（rel_path）。
    ///
    /// ⛔ **为 null 表示"这个源没有目录树"，不是"这轮一个目录都没走到"**。
    /// 「已下载」（从下载任务同步、没有稳定根路径）和 MediaStore（整机广播式索引、
    /// 压根没有单一根目录）都走这条：它们不传，于是下面的目录收敛与统计回填
    /// 整段跳过，不会平白给它们建出一棵假树来。
    Set<String>? seenFolders,
    List<String>? failedFolderRels,

    /// 深度封顶、只留了占位行没走进去的目录（绝对路径 / rel_path 两份）。
    List<String>? notWalkedFolders,
    List<String>? notWalkedFolderRels,

    /// 有批次写库失败，见 `_scanTree` 里的 `batchFailed`。
    bool batchFailed = false,
    bool scoped = false,
    Set<String>? listedRelPaths,
    Set<String>? listedFolderPaths,
    String scopeRelPath = '',
  }) async {
    if (!_isCurrent(generation, running)) return;
    if (identical(_finishing, running)) return;
    _finishing = running;
    // worker 已经交完差（或者已经死了）：先收掉，别让它在让帧期间再送消息进来。
    _stopWorker();

    Future<bool> stillCurrentAfterYield() async {
      if (!scoped) await Future<void>.delayed(Duration.zero);
      return _isCurrent(generation, running);
    }

    var effectiveError = error;
    try {
      if (failedFolders != null && failedFolders.isNotEmpty) {
        LogUtils.w(
          '扫描完成，但有 ${failedFolders.length} 个子目录无法读取（已跳过并不误标 missing）: '
          '${failedFolders.take(3).join(', ')}${failedFolders.length > 3 ? ' …' : ''}',
          _tag,
        );
      }

      final effectiveListedFolderPaths = Set<String>.from(
        listedFolderPaths ?? const <String>{},
      );
      final effectiveListedRelPaths = Set<String>.from(
        listedRelPaths ?? const <String>{},
      );
      if (failedFolders != null && failedFolders.isNotEmpty) {
        effectiveListedFolderPaths.removeAll(failedFolders);
      }
      if (failedFolderRels != null && failedFolderRels.isNotEmpty) {
        effectiveListedRelPaths.removeAll(failedFolderRels);
      }

      // 这一轮的结论够不够完整、能不能拿去收敛 missing。
      var converge =
          allowMissing && error == null && !truncated && !batchFailed;
      if (batchFailed) {
        LogUtils.w('本轮有批次写库失败，不收敛 missing，按中断收尾', _tag);
      }

      // ⛔ 只有**扫完了**才收敛 missing。中途出错/被截断时不能收敛：没走到的那一半
      // 会被冤枉成"文件没了"，用户看到的是列表凭空少了一半。
      // ⭐ 有读不动的子目录时，**只把那几棵子树排除在收敛之外**，其余照常收敛。
      //
      // ⛔ 不能反过来写成"只收敛走到过的目录"：整个文件夹被用户删掉时，它既不在
      // 失败清单里、也不会出现在走到过的清单里（父目录列不出它了），于是那一整个
      // 目录的条目永远收敛不掉，变成一堆点不开的幽灵卡片。
      if (converge) {
        if (scoped) {
          // ⛔ 目录级扫描**绝不能**用整源的 markMissingExcept。
          //
          // 那个方法先把整源置 missing 再把见到的洗回来，前提是「这一轮走遍了全树」。
          // 一轮只看了一层还这么干，等于宣布「这个源里除了刚才那一层，其余全没了」——
          // 整个库当场清空。
          try {
            _repository.markItemsMissingExceptInFolders(
              sourceId: source.id,
              listedFolderPaths: effectiveListedFolderPaths,
              seenHashes: seen,
            );
          } catch (e) {
            LogUtils.e('目录级收敛条目 missing 失败', tag: _tag, error: e);
            effectiveError = '$e';
          }

          try {
            _repository.markChildFoldersMissingExceptUnder(
              sourceId: source.id,
              listedRelPaths: effectiveListedRelPaths,
              seenRelPaths: seenFolders ?? const <String>{},
            );
          } catch (e) {
            LogUtils.e('目录级收敛目录 missing 失败', tag: _tag, error: e);
            effectiveError = '$e';
          }
        } else {
          // ⛔ 隐藏目录必须和"读不动的目录"一起豁免收敛。
          //
          // 这一轮 worker 压根没走进去（`skipPaths`），所以它底下的条目一个都不在
          // `seen` 里——不豁免的话，一次全量重扫就会把整棵子树的条目打成 missing。
          // 后果远不止"墙上少了一批"：`backfillFolderCounts` 只数 missing = 0 的东西，
          // 于是隐藏目录的三个计数全部归零，`childFolders` 的"藏空叶子"残余过滤当场
          // 把它滤掉——**开着「显示隐藏的文件夹」也再看不见它**，隐藏成了单程票。
          //
          // `excludeFolderTrees` 的口径本来就是「这一轮确实没走进去的子树，没看到
          // 不等于不存在」（见那边的文档），隐藏目录精确符合。
          //
          // ⛔ 深度封顶的目录同理：全量扫描只给它留占位行、不进去，用户在浏览页一层层
          // 点进去收进库的东西不在 seen 里。不豁免的话每次全量重扫都把它们打成
          // missing，那个占位目录的计数归零、又因为探过而被「藏空叶子」藏掉，用户
          // 再也点不进去，懒扫描也就没机会把它救回来。
          final hiddenTrees = _hiddenAbsolutePaths(source);
          final itemTrees = <String>[
            ...?failedFolders,
            ...hiddenTrees,
            ...?notWalkedFolders,
          ];
          // ⛔ 这一个比的是 `rel_path`，上面那个比的是绝对 `folder_path`
          // ——两个方法的文档都写着"照抄到另一列上就是静默失效"。隐藏目录
          // 在这里用 rel_path 口径的 `_effectiveHiddenRelPaths`，别拿 `hiddenTrees`。
          final relTrees = <String>{
            ...?failedFolderRels,
            ..._effectiveHiddenRelPaths(source),
            ...?notWalkedFolderRels,
          };
          if (converge) {
            try {
              _repository.markMissingExcept(
                source.id,
                seen,
                excludeFolderTrees: itemTrees,
              );
            } catch (e) {
              LogUtils.e('收敛 missing 失败', tag: _tag, error: e);
              effectiveError = '$e';
            }
            if (!await stillCurrentAfterYield()) return;

            // 目录用**同一口径**收敛：整源先置 missing、这轮走到过的洗回来、读不动的
            // 子树整棵豁免。上面那段关于"不能只收敛走到过的"的血泪同样适用于目录——
            // 用户在文件管理器里整个删掉一个文件夹时，它既不在失败清单里也不在 seen 里。
            if (seenFolders != null) {
              try {
                _repository.markFoldersMissingExcept(
                  source.id,
                  seenFolders,
                  excludeRelPathTrees: relTrees,
                );
              } catch (e) {
                LogUtils.e('收敛目录 missing 失败', tag: _tag, error: e);
                effectiveError = '$e';
              }
              if (!await stillCurrentAfterYield()) return;
            }
          }
        }
      }

      // 只有真的列过的目录才算探过。占位记录进不来，所以它们的 probed_at 保持 NULL，
      // 「不知道里面有什么，先显示着」——正是我们要的。
      // ⛔ 必须排在两次收敛之后、backfillFolderCounts 之前：backfill 里判「这个目录有没有东西」
      // 要读 probed_at，读到旧值就会把刚探明的空目录又当成"不知道"留着。
      // ⛔ 有批次没写进去时不标：那几个目录里的东西可能还不在库里，标成探过、计数又是
      // 0 的话，它会被「藏空叶子」当场藏掉。
      if (effectiveError == null &&
          !batchFailed &&
          effectiveListedRelPaths.isNotEmpty) {
        try {
          _repository.markFoldersProbed(
            sourceId: source.id,
            relPaths: effectiveListedRelPaths,
          );
        } catch (e) {
          LogUtils.e('标记目录已探测失败', tag: _tag, error: e);
          effectiveError = '$e';
        }
        if (!await stillCurrentAfterYield()) return;
      }

      // ⭐ 统计数（直接子视频数 / 图片数 / 子目录数）一次性回填，**绝不在扫描途中
      // 增量维护**：边扫边给每个父目录 +1，会把 300 条一批的写事务放大成上千次
      // 额外 UPDATE，而写库全在主 isolate、sqlite3 又是同步 API——那就是直接卡 UI。
      // 一条走覆盖索引的 GROUP BY 几十毫秒就够了。
      //
      // 必须排在两次 missing 收敛**之后**：它只数 missing = 0 的行，先收敛才数得准。
      if (seenFolders != null && effectiveError == null) {
        try {
          if (scoped) {
            // 目录级：只重算列过的目录和祖先链，见方法注释。
            _repository.backfillFolderCountsInScope(
              sourceId: source.id,
              scopeRelPath: scopeRelPath,
              listedRelPaths: effectiveListedRelPaths,
            );
          } else {
            _repository.backfillFolderCounts(source.id);
          }
        } catch (e) {
          LogUtils.e('回填目录统计数失败', tag: _tag, error: e);
        }
        if (!await stillCurrentAfterYield()) return;
      }

      // ⭐ 封面沿树往上借。扫描器从直属图片 / sidecar 填的封面自己不冒泡，
      // 不补这一步，「A 里只有 B、B 有封面」的 A 永远空着，进出多少次都一样。
      // 读不动的目录也照做：借封面只看库里已有的行，不依赖这一轮是否扫完整。
      if (seenFolders != null && effectiveListedRelPaths.isNotEmpty) {
        try {
          _repository.propagateFolderCovers(
            sourceId: source.id,
            relPaths: effectiveListedRelPaths,
          );
        } catch (e) {
          LogUtils.e('向上传播目录封面失败', tag: _tag, error: e);
        }
        if (!await stillCurrentAfterYield()) return;
      }

      // ⛔ 必须从库里重新读一次再改，不能拿扫描开始时的 [source] 快照：
      // upsertSource 是整行覆盖，扫描期间用户改的名字（以及任何别的字段）会被
      // 这份旧快照悄悄写回去。读不到说明扫描途中源已被删，别把它写活回来。
      final latest = _repository.getSource(source.id);
      try {
        if (latest == null) {
          // 源已删除：只剩下面的进度收尾。
        } else if (scoped) {
          // 内容没变时 upsertSource 不写也不发信号，见那边的注释。
          _repository.upsertSource(
            latest.copyWith(
              itemCount: _repository.countItems(sourceId: source.id),
              offline: offline,
            ),
          );
        } else {
          _repository.upsertSource(
            latest.copyWith(
              scanState: converge && effectiveError == null
                  ? LocalMediaScanState.idle
                  : LocalMediaScanState.interrupted,
              lastScanAt: DateTime.now().millisecondsSinceEpoch,
              itemCount: _repository.countItems(sourceId: source.id),
              offline: offline,
            ),
          );
        }
      } catch (e) {
        LogUtils.e('回写源状态失败', tag: _tag, error: e);
      }

      progress.value = LocalMediaScanProgress(
        sourceId: source.id,
        discovered: discovered,
        finished: true,
        truncated: truncated,
        error: effectiveError,
        automatic: _runningAutomatic,
      );
    } catch (e, s) {
      LogUtils.e('扫描收尾失败', tag: _tag, error: e, stackTrace: s);
      if (_isCurrent(generation, running)) {
        progress.value = LocalMediaScanProgress(
          sourceId: source.id,
          discovered: discovered,
          finished: true,
          truncated: truncated,
          error: effectiveError ?? '$e',
          automatic: _runningAutomatic,
        );
      }
    } finally {
      if (identical(_finishing, running)) _finishing = null;
      if (_isCurrent(generation, running)) {
        _teardown();
        running.complete();
        // 扫描期间到达的变更：同样走去抖，别扫完立刻再扫一遍。
        _scheduleMediaStoreRescan();
      }
    }
  }

  /// 切换源的「扫描 . 开头的文件夹」。改这个字段的**唯一**入口。
  ///
  /// 顺序不能换：
  /// 1. 先停掉这个源正在跑 / 排着的扫描。它们是按旧开关起的，跑完会把旧的
  ///    结论写回来（关了开关却又扫进一批 `.` 目录）。
  /// 2. 写库。
  /// 3. 关掉时当场在库里收敛（见 [LocalMediaRepository.markDotSubtreesMissing]，
  ///    不能指望重扫——被截断的那一轮不收敛）。
  /// 4. 整源重扫：打开时把 `.` 目录扫进来，关掉时顺带把计数重算一遍。
  Future<void> setIncludeDotEntries(String sourceId, bool value) async {
    final latest = _repository.getSource(sourceId);
    // 值没变就什么都别碰：先 cancel 的话，连点两下会把正在跑的整源扫描打断成
    // interrupted，又没有重扫补上。
    if (latest == null || latest.includeDotEntries == value) return;
    cancel(sourceId);
    final updated = latest.copyWith(includeDotEntries: value);
    _repository.upsertSource(updated);
    final root = updated.path;
    if (!value && root != null && root.isNotEmpty) {
      _repository.markDotSubtreesMissing(sourceId: sourceId, rootPath: root);
    }
    await scanSource(updated);
  }

  /// 用户离开页面 / 换源：把 isolate 收掉，别让它在后台接着刨盘。
  void cancel([String? sourceId]) {
    // 带 sourceId 的调用来自「移除来源」与 [setIncludeDotEntries]：这个源排着的
    // 目录扫描是按旧状态起的，一起丢。
    if (sourceId != null) _dropQueuedFolderScans(sourceId);
    if (!isScanning) return;
    if (sourceId != null && sourceId != _runningSourceId) return;
    LogUtils.i('用户取消扫描', _tag);
    final runningSourceId = _runningSourceId;
    final running = _running;
    _scanGeneration++;
    _teardown();
    if (runningSourceId != null) {
      try {
        final source = _repository.getSource(runningSourceId);
        if (source != null) {
          _repository.upsertSource(
            source.copyWith(scanState: LocalMediaScanState.interrupted),
          );
        }
      } catch (e) {
        LogUtils.w('回写取消后的扫描状态失败: $e', _tag);
      }
    }
    if (running != null && !running.isCompleted) running.complete();
    // ⛔ 取消不走 [_finish]，所以那边的重排在这条路上不会发生。挂起的 MediaStore
    // 变更如果不在这里重新排队，就会一直等到"下一次系统通知"——而那可能永远不来。
    _scheduleMediaStoreRescan();
  }

  /// 收掉 worker（isolate、端口、看门狗），**不放闸**。收尾让帧期间用它。
  void _stopWorker() {
    _watchdog?.cancel();
    _watchdog = null;
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
    _port?.close();
    _port = null;
  }

  void _teardown() {
    _stopWorker();
    _running = null;
    _runningSourceId = null;
    _scheduleFolderPump();
  }

  bool _isCurrent(int generation, Completer<void> running) =>
      generation == _scanGeneration &&
      identical(_running, running) &&
      !running.isCompleted;

  static bool _directoryExists(String path) {
    try {
      return Directory(path).existsSync();
    } catch (_) {
      return false;
    }
  }

  @override
  void onClose() {
    _mediaStoreDebounceTimer?.cancel();
    _mediaStoreDebounceTimer = null;
    _mediaStoreChanges?.cancel();
    _mediaStoreChanges = null;
    _closed = true;
    _dropQueuedFolderScans();
    _scanGeneration++;
    _teardown();
    super.onClose();
  }

  /// `'a/b/c'` → `'a/b'`；`'a'` → `''`（父亲是源根）。
  ///
  /// 只切 rel_path，不碰绝对路径——rel_path 一律是 `/` 分隔的，所以这里
  /// **不能**用 `p.dirname`：那玩意在 Windows 上认 `\`，会把整串原样还回来。
  static String _parentRelPath(String relPath) {
    final index = relPath.lastIndexOf('/');
    return index < 0 ? '' : relPath.substring(0, index);
  }

  static String _hashPath(String path) =>
      sha1.convert(utf8.encode(path)).toString();

  /// ⛔ 扫描发起的派生一律是**后台**优先级：卡片滚进视野的请求永远插在它们前面，
  /// 且后台那条队列有上限（见 [LocalMediaDerivationService.enqueue]）。
  ///
  /// 以前这里是前台同级、不封顶：进一次两千个视频的 Download，两千个「开 libmpv、
  /// 打开视频解码、读几个属性、关掉」连着排进同一条队列，跟用户这一屏毫无关系，
  /// 却把他正看着的那几张卡压在最后面，还让原生层持续高负荷。
  void _enqueueDerivation(Iterable<LocalMediaItem> items) {
    final service = _derivationService;
    if (service == null) return;
    unawaited(service.enqueueAll(items, background: true));
  }
}

class _QueuedFolderScan {
  _QueuedFolderScan(
    this.source,
    this.relPath, {
    this.full = false,
    this.automatic = false,
  });

  LocalMediaSource source;
  final String relPath;

  /// 整源扫描（用户点「重新扫描」/ 刚添加），不是进目录时的那一层。
  final bool full;

  /// 自动补扫发起的（见 [LocalMediaScanProgress.automatic]）。
  bool automatic;
  final Completer<void> completer = Completer<void>();
}

// ── isolate 侧 ────────────────────────────────────────────────────────────

/// 扫描 worker。**只碰文件系统**，不碰数据库、不碰 GetX。
///
/// 遍历是手写的显式栈而不是 `Directory.list(recursive: true)`，为的是三件
/// 后者给不了的东西：**深度上限**、**按目录整棵跳过**（`.` 开头目录 / 目录名黑名单，
/// ⛔ 不含 `.nomedia`，见下面 `files` 收集处）、
/// 以及 ⭐ **sidecar 匹配**——同名封面必须在"手上正好有这个目录的清单"时匹配，
/// 逐个文件去 `existsSync` 是一次白白多出来的 IO。
///
/// ⛔ 软链接：`listSync(followLinks: false)` 会把符号链接报成 [Link] 而不是
/// [Directory]，我们只往 [Directory] 里递归，于是循环目录天然走不进去，
/// 不需要另外记 realpath。**指向目录的链接不跟进**。
///
/// 指向**文件**的链接收录（把别处的片子链进来归类是常见用法），按真实路径去重：
/// 真身就在这个来源里的不收（它自己会被扫到，再收一份就是同一个文件出现两次），
/// 几个链接指向同一个文件的只收先遇到的那一个。见 worker 里的 `linkedFile`。
///
/// ⛔ 背压是拉取式的：每 flush 一批就停下等主 isolate 回 `next`（见主 isolate 那边
/// `requestNext` 的注释）。主 isolate 收掉这一轮时直接 kill 本 isolate，所以这边
/// 不需要处理「取消」消息——等 `next` 的那一下会连同 isolate 一起消失。
Future<void> _scanWorkerEntry(Map<String, Object?> args) async {
  final send = args['send'] as SendPort;
  final control = ReceivePort();
  final acks = StreamIterator<dynamic>(control);
  send.send(<String, Object?>{'type': 'hello', 'port': control.sendPort});

  /// 发出一批后等主 isolate 放行。返回 false = 端口已关，别再往下走。
  Future<bool> awaitNext() async {
    while (await acks.moveNext()) {
      if (acks.current == 'next') return true;
    }
    return false;
  }

  final root = args['root'] as String;
  final sourceRoot = args['sourceRoot'] as String? ?? root;
  final recursive = args['recursive'] as bool? ?? true;
  final maxDepth = args['maxDepth'] as int? ?? kMaxScanDepth;
  final maxFiles = args['maxFiles'] as int? ?? kMaxScanFiles;
  final maxFolders = args['maxFolders'] as int? ?? kMaxScanFolders;
  final batchSize = args['batchSize'] as int? ?? kScanBatchSize;
  final videoExts = (args['videoExts'] as List).cast<String>().toSet();
  final imageExts = (args['imageExts'] as List).cast<String>().toSet();
  final includeDot = args['includeDot'] as bool? ?? false;
  // 用户隐藏的目录（绝对路径，已 normalize）。⛔ 这里**不折大小写**：
  // macOS/Windows 的文件系统是大小写不敏感的，但两边的路径都来自同一处
  // （库里的 rel_path 与磁盘上列出来的名字），本来就一字不差；折了反而会在
  // Linux 上把两个真正不同的目录当成同一个。
  final skipPaths =
      (args['skipPaths'] as List?)?.cast<String>().toSet() ?? const <String>{};
  final collectImages = args['collectImages'] as bool? ?? false;
  final collectVideos = args['collectVideos'] as bool? ?? true;

  final batch = <Map<String, Object?>>[];

  // ⭐ 走到过的目录**要**全量回传：目录自 v31 起是一张真表（`local_media_folders`），
  // 树形浏览每一次下钻都靠它做点查。这里回传的就是那张表的原料。
  //
  // ⛔ 但绝不能攒到 'done' 再一把送走——那正是这段代码上一版的写法（当时的注释是
  // 「只回传读不动的目录」），在几万个目录的树上是一大笔白白占住的内存加一次巨大的
  // SendPort 拷贝。规矩跟文件那侧完全一样：**满一批就 flush**，主 isolate 按批写库、
  // 批与批之间让一帧出去。谁要是又想把它改回"攒到最后"，先看这段。
  final folderBatch = <Map<String, Object?>>[];

  // 读不动的目录：收敛 missing 时这几棵子树连同底下的一切整棵豁免，
  // 见 [LocalMediaScanService._finish]。
  final failedFolders = <String>[];

  // 深度封顶（或不递归）时只留了占位行、没走进去的目录。全量收敛时这几棵子树
  // 整棵豁免，见 [LocalMediaScanService._finish]。
  final notWalkedFolders = <String>[];
  var total = 0;
  var folderTotal = 0;
  var truncated = false;
  var stopped = false;
  String? failure;
  var offline = false;

  Future<void> flush() async {
    if (batch.isEmpty || stopped) return;
    send.send(<String, Object?>{
      'type': 'batch',
      'files': List<Map<String, Object?>>.from(batch),
    });
    batch.clear();
    if (!await awaitNext()) stopped = true;
  }

  Future<void> flushFolders() async {
    if (folderBatch.isEmpty || stopped) return;
    // 文件先落库再发目录：主 isolate 收到目录批次时要按目录挑「缺封面的视频」，
    // 那几条视频还压在文件批次里没发的话，一条都挑不出来。
    await flush();
    if (stopped) return;
    send.send(<String, Object?>{
      'type': 'folders',
      'folders': List<Map<String, Object?>>.from(folderBatch),
    });
    folderBatch.clear();
    if (!await awaitNext()) stopped = true;
  }

  /// 目录记录进批次。撞上 [maxFolders] 返回 false，调用方就地停下。
  Future<bool> addFolder(Map<String, Object?> record) async {
    if (folderTotal >= maxFolders) {
      truncated = true;
      return false;
    }
    folderBatch.add(record);
    folderTotal++;
    if (folderBatch.length >= batchSize) await flushFolders();
    return !stopped;
  }

  /// 绝对路径 → **相对源根**的路径。源根本身是空字符串。
  ///
  /// ⛔ 一律用 `/` 分隔，哪怕在 Windows 上：`rel_path` 是目录树的**权威身份**
  /// （见 `migration_v31_local_media_folders.dart` 的表注释），它必须跨平台、
  /// 跨"源根路径变了"稳定——iOS 沙盒容器 UUID 每次升级都可能漂移，绝对路径会
  /// 整批失效，而相对路径一行都不用动。
  /// 来源根的真实路径（懒算，只在遇到第一个链接时解析一次）。
  String? realSourceRoot;

  /// 这一轮已经收过的链接真身。
  final seenLinkTargets = <String>{};

  /// 收下的链接 → 它的真身（键是链接自己的路径）。
  final linkTargets = <String, String>{};

  /// 一个符号链接该不该当文件收：指向普通文件、真身不在本来源内、且这一轮还没
  /// 收过同一个真身，才返回可用的 [File]（路径仍是链接自己的路径）。
  ///
  /// 断掉的链接、指向目录的链接、解析不了的一律返回 null。
  ///
  /// 收下的链接把真身记进 [linkTargets]，随批次发给主 isolate 落库。
  File? linkedFile(Link link) {
    final ext = _extensionOf(link.path);
    if (!videoExts.contains(ext) && !imageExts.contains(ext)) return null;
    try {
      // typeSync 默认跟随链接：断链是 notFound，指向目录是 directory。
      if (FileSystemEntity.typeSync(link.path) != FileSystemEntityType.file) {
        return null;
      }
      final real = File(link.path).resolveSymbolicLinksSync();
      var base = realSourceRoot;
      if (base == null) {
        try {
          base = Directory(sourceRoot).resolveSymbolicLinksSync();
        } catch (_) {
          base = p.normalize(sourceRoot);
        }
        realSourceRoot = base;
      }
      if (p.isWithin(base, real)) return null;
      if (!seenLinkTargets.add(real)) return null;
      linkTargets[link.path] = real;
      return File(link.path);
    } catch (_) {
      return null;
    }
  }

  String relPathOf(String absolute) {
    final rel = p.relative(p.normalize(absolute), from: p.normalize(root));
    if (rel == '.' || rel.isEmpty) return '';
    return p.split(rel).join('/');
  }

  try {
    final stack = <({Directory dir, int depth})>[
      (dir: Directory(root), depth: 0),
    ];
    while (stack.isNotEmpty && !stopped) {
      if (total >= maxFiles) {
        truncated = true;
        break;
      }
      final current = stack.removeLast();
      final List<FileSystemEntity> entries;
      try {
        entries = current.dir.listSync(followLinks: false);
      } catch (e) {
        // ⛔ 单个目录读不动**不能**中断整次扫描：权限、坏扇区、Windows 超长路径
        // 都会让某一个目录抛，而用户要的是「其余的都扫到」。跳过它并记进
        // failedFolders，主 isolate 收敛 missing 时会把这几棵子树排除在外——既不
        // 让一个读不动的子目录一票否决整个源的收敛，也不把没走到的条目冤枉成
        // 「文件没了」。
        if (current.depth == 0) {
          failure ??= '无法读取根目录 ${current.dir.path}: $e';
          offline = true;
          break;
        }
        // ⛔ 必须 normalize：条目落库时 folder_path 走的是 p.dirname(file.path)，
        // 而根路径带尾斜杠时 Directory('/a/b/').path 就是 '/a/b/'，两边对不上，
        // 排除范围会静默失效。
        final normalized = p.normalize(current.dir.path);
        failedFolders.add(normalized);

        // ⛔ 读不动的目录**也必须留一行占位**，不能只记进 failedFolders 就走。
        //
        // 父目录列得出它（它是父目录 entries 里的一个 Directory），所以它既不在
        // `seenFolders` 里也不会有自己的行——如果这里 `continue` 掉，这个目录在
        // `local_media_folders` 里**一行都没有**，浏览页的 `childFolders` 自然查
        // 不到它。表现就是用户在树里根本看不见这个文件夹，连点进去重试的机会都
        // 没有；而它上层那些能列出来的文件照旧入库，于是症状精确地长成
        // 「只有这一层的视频/图片被识别，子文件夹全部不见了」。
        //
        // Android 上这是**默认形态**而不是边角：只有 READ_MEDIA_* 而没有「所有文件
        // 访问」时，scoped storage 的 FUSE 会拦住对子目录的 list，Download 根能列、
        // 它下面每个子目录都抛 EACCES。整棵树就此消失。
        //
        // 占位行走 `stub: true`（upsert 是 DO NOTHING）：probed_at 保持 NULL，
        // 于是它照常出现在列表里，用户点进去会触发一次目录级扫描再试一次——这正是
        // 我们要的「读不动就先让人看见」，而不是静默抹掉。
        if (!await addFolder(<String, Object?>{
          'path': normalized,
          'rel': relPathOf(normalized),
          'modified': null, // 没列成，别猜
          'cover': null,
          'stub': true,
        })) {
          break;
        }
        continue;
      }

      final files = <File>[];
      final subdirs = <Directory>[];
      for (final entry in entries) {
        if (entry is Directory) {
          subdirs.add(entry);
        } else if (entry is File) {
          // ⛔ 这里**故意不认 `.nomedia`**（行为变更，之前是遇到就整棵子树跳过）。
          //
          // `.nomedia` 是**系统媒体扫描器（MediaStore / 系统相册）**的约定，不是
          // 文件浏览器的约定——VLC、MX Player、Solid Explorer 这些都不认它。而
          // 我们这个源是**用户自己指过来的目录**，他的意图就是「把这里的东西给我看」。
          //
          // 真机上的事故正是这条规则造成的：第三方下载器会在每集目录里塞一个
          // `.nomedia` 把内容挡在系统相册之外，于是 `Download/hanime_download/407963/`
          // 里的视频**永远进不了库**。更糟的是那个目录走的是"压栈"分支、**一行都不留**，
          // 于是父目录的目录级扫描收敛时把它判成 missing=1：
          // 用户看到的是一张点进去写着「这个文件夹是空的」的卡片，**且没有任何解释**。
          //
          // 隐私口径没有因此失守：`.` 开头的目录和 [LocalDirectoryPolicy] 的垃圾目录照旧整棵
          // 跳过——那才是"隐藏"的通用约定，也是用户真正会用来藏东西的方式。应用自己的
          // 缩略图缓存仍然靠 `.nomedia` 挡系统相册（见 LocalMediaDerivationService），
          // 它在 cache 目录里，不在任何源下面，不受这里影响。
          //
          // `.nomedia` 本身不是媒体扩展名，落进 `files` 后会被扩展名过滤自然丢掉。
          files.add(entry);
        } else if (entry is Link) {
          final linked = linkedFile(entry);
          if (linked != null) files.add(linked);
        }
      }

      // ⭐ sidecar：先把本目录的图片按「去扩展名的文件名」索引起来，
      // 视频再来对号入座。整个目录只建一次表，比每个视频 existsSync 便宜得多。
      final imagesByStem = <String, String>{};
      for (final file in files) {
        final ext = _extensionOf(file.path);
        if (imageExts.contains(ext)) {
          imagesByStem[p.basenameWithoutExtension(file.path).toLowerCase()] =
              file.path;
        }
      }

      final claimedSidecars = <String>{};
      final videoStems = <String>{};
      for (final file in files) {
        final ext = _extensionOf(file.path);
        if (!videoExts.contains(ext)) continue;
        final stem = p.basenameWithoutExtension(file.path).toLowerCase();
        videoStems.add(stem);
        final sidecar = imagesByStem[stem];
        if (sidecar != null) {
          claimedSidecars.add(sidecar);
        }
        if (!collectVideos) continue;

        int? size;
        int? modified;
        // ⛔ `statSync()` **不抛异常**：stat 不动时它返回一个
        // `type = notFound` 的 `FileStat`，`size = -1`、`modified` 是纪元零点。
        // 所以这里必须**看 type**，光包个 try/catch 是自欺——那个 catch 从来
        // 没有执行过，而 `(-1, 0)` 会被当成真元数据写进库。
        //
        // 后果不止是一行脏数据：`size_bytes/modified_at` 是"这还是不是同一个
        // 文件"的唯一判据（见 [LocalMediaRepository.upsertItems] 与
        // `_dropProgressOfReplacedItems`），一个假指纹会让下一次扫描认定文件被
        // 换过，连带**删掉用户的观看进度**——而那张表不进配置备份，删了就没了。
        //
        // 量不出来就一个都不写：null 是"不知道"，`-1` 是一句谎话。
        FileStat stat;
        try {
          stat = file.statSync();
        } catch (_) {
          // 单个文件读取失败（例如被其他进程短暂加锁），跳过即可，不影响整源收敛
          continue;
        }
        if (stat.type != FileSystemEntityType.file) {
          // 文件可能在 listSync 后被删除，或者路径已经不再是普通文件。
          // 这类记录既不能入库，也不能算 seen。
          continue;
        }
        size = stat.size;
        modified = stat.modified.millisecondsSinceEpoch;
        batch.add(<String, Object?>{
          'path': file.path,
          'kind': 'video',
          'ext': ext,
          'size': size,
          'modified': modified,
          'sidecar': sidecar,
          'linkTarget': linkTargets[file.path],
        });
        total++;
        if (batch.length >= batchSize) await flush();
        if (total >= maxFiles) {
          truncated = true;
          break;
        }
        if (stopped) break;
      }
      if (truncated || stopped) break;

      if (collectImages) {
        for (final file in files) {
          final ext = _extensionOf(file.path);
          if (!imageExts.contains(ext)) continue;
          final stem = p.basenameWithoutExtension(file.path).toLowerCase();
          // ⛔ sidecar 必须继续被排除在条目之外：同目录下被视频用作封面的图片不是图库里的一张图。
          if (claimedSidecars.contains(file.path) ||
              videoStems.contains(stem)) {
            continue;
          }

          int? size;
          int? modified;
          FileStat stat;
          try {
            stat = file.statSync();
          } catch (_) {
            // 单个文件读取失败（例如被其他进程短暂加锁），跳过即可，不影响整源收敛
            continue;
          }
          if (stat.type != FileSystemEntityType.file) {
            continue;
          }
          size = stat.size;
          modified = stat.modified.millisecondsSinceEpoch;
          batch.add(<String, Object?>{
            'path': file.path,
            'kind': 'image',
            'ext': ext,
            'size': size,
            'modified': modified,
            'sidecar': null,
            'linkTarget': linkTargets[file.path],
          });
          total++;
          if (batch.length >= batchSize) await flush();
          if (total >= maxFiles) {
            truncated = true;
            break;
          }
          if (stopped) break;
        }
        if (truncated || stopped) break;
      }

      // ⭐ 目录本身入表。
      //
      // 位置很关键：必须放在**文件都过完之后**，因为封面要挑一张「不是 sidecar」
      // 的图——sidecar 是某个视频的封面，不是这个目录的代表作，拿它当目录封面
      // 会让一个满是视频的文件夹显示成某一集的截图。
      String? cover;
      String? sidecarCover;
      for (final file in files) {
        if (!imageExts.contains(_extensionOf(file.path))) continue;
        final isSidecar = claimedSidecars.contains(file.path);
        final key = naturalSortKey(p.basename(file.path));
        if (isSidecar) {
          if (sidecarCover == null ||
              key.compareTo(naturalSortKey(p.basename(sidecarCover))) < 0) {
            sidecarCover = file.path;
          }
        } else if (cover == null ||
            key.compareTo(naturalSortKey(p.basename(cover))) < 0) {
          cover = file.path;
        }
      }
      cover ??= sidecarCover;

      // ⛔ `statSync()` 不抛异常（见上面文件那侧的长注释）：量不到时它返回一个
      // `type = notFound` 的 FileStat，`modified` 是纪元零点。所以判据是 **type**，
      // 不是 try/catch——把纪元零点当成"这个目录 1970 年改过"写进库，
      // 「最近修改」那一档排序就全乱了。
      int? folderModified;
      final dirStat = current.dir.statSync();
      if (dirStat.type == FileSystemEntityType.directory) {
        folderModified = dirStat.modified.millisecondsSinceEpoch;
      }

      if (!await addFolder(<String, Object?>{
        // 绝对路径必须 normalize：条目那侧的 folder_path 走的是
        // `p.dirname(file.path)`，两边对不上就 join 不起来（backfill 就是按它对齐的）。
        'path': p.normalize(current.dir.path),
        'rel': relPathOf(current.dir.path),
        'modified': folderModified,
        'cover': cover,
        // 主 isolate 只为有视频的目录挑封面代表，省掉对纯图片/空目录的点查。
        'hasVideo': collectVideos && videoStems.isNotEmpty,
      })) {
        break;
      }

      final visibleSubdirs = <Directory>[];
      final hiddenSubdirs = <Directory>[];
      for (final dir in subdirs) {
        final name = p.basename(dir.path);
        if (LocalDirectoryPolicy.skipLocalChild(
          parentName: p.basename(current.dir.path),
          name: name,
          includeDot: includeDot,
        )) {
          continue;
        }
        // 用户隐藏的目录：知道它在，但**不进去**。
        //
        // ⛔ 判据只在这里（子目录那一侧），够不到扫描根自己——那是有意的：用户
        // 开着「显示隐藏的文件夹」主动点进一个隐藏目录时，`root` 就是它，那一层
        // 必须照常列出来，否则点进去是一屏「这个文件夹是空的」。
        if (skipPaths.contains(p.normalize(dir.path))) {
          hiddenSubdirs.add(dir);
          continue;
        }
        visibleSubdirs.add(dir);
      }

      // ⛔ 隐藏目录必须**发一条占位行**，不能当它不存在。
      //
      // 这一层的收敛是"先把没见到的孩子标 missing、见到的洗回来"
      // （`markChildFoldersMissingExceptUnder`）。一声不吭地跳过，等于宣布这个
      // 目录没了 → 它的行被标 missing → 而 `childFolders` 默认滤掉 missing →
      // 用户打开「显示隐藏的文件夹」之后**什么都看不到**，隐藏就此变成了单程票。
      //
      // 占位行走的是 `stub: true` 那条路（`upsertFolderStubs`，ON CONFLICT DO
      // NOTHING），所以它已经学到的封面和计数一个都不会被这次的两个 null 抹掉。
      for (final dir in hiddenSubdirs) {
        if (!await addFolder(<String, Object?>{
          'path': p.normalize(dir.path),
          'rel': relPathOf(dir.path),
          'modified': null,
          'cover': null,
          'stub': true,
        })) {
          break;
        }
      }

      if (recursive && current.depth < maxDepth) {
        for (final dir in visibleSubdirs) {
          stack.add((dir: dir, depth: current.depth + 1));
        }
      } else {
        for (final dir in visibleSubdirs) {
          notWalkedFolders.add(p.normalize(dir.path));
          if (!await addFolder(<String, Object?>{
            'path': p.normalize(dir.path),
            'rel': relPathOf(dir.path),
            'modified': null, // 没 stat，别猜
            'cover': null, // 没列过，不知道封面
            'stub': true, // ← 新字段：只是「知道有这么个目录」，没看过里面
          })) {
            break;
          }
        }
        if (truncated || stopped) break;
      }
    }

    await flushFolders();
    await flush();
    if (stopped) {
      control.close();
      return;
    }
    send.send(<String, Object?>{
      'type': 'done',
      'truncated': truncated,
      'error': failure,
      'offline': offline,
      'failedFolders': failedFolders,
      // 目录那侧按 rel_path 收敛，所以豁免清单也得是 rel_path。在这里换算而不是
      // 让主 isolate 再算一遍：`root` 在这边，换算规则只该有一份。
      'failedFolderRels': <String>[
        for (final folder in failedFolders) relPathOf(folder),
      ],
      'notWalkedFolders': notWalkedFolders,
      'notWalkedFolderRels': <String>[
        for (final folder in notWalkedFolders) relPathOf(folder),
      ],
    });
  } catch (e) {
    try {
      await flushFolders();
      await flush();
    } catch (_) {}
    send.send(<String, Object?>{
      'type': 'error',
      'message': '$e',
      'offline': !_directoryExistsInWorker(root),
    });
  }
  control.close();
}

bool _directoryExistsInWorker(String path) {
  try {
    return Directory(path).existsSync();
  } catch (_) {
    return false;
  }
}

String _extensionOf(String path) {
  final ext = p.extension(path);
  if (ext.isEmpty) return '';
  return ext.substring(1).toLowerCase();
}
