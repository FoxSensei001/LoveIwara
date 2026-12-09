import 'dart:async';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

import 'package:i_iwara/app/models/local_media/local_media_folder.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/app/services/downloads_library_sync_service.dart';
import 'package:i_iwara/app/services/ios_folder_picker_service.dart';
import 'package:i_iwara/app/services/local_media_scan_service.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/services/permission_service.dart';
import 'package:i_iwara/app/services/playback_queue_service.dart';
import 'package:i_iwara/app/services/webdav/webdav_service.dart';
import 'package:i_iwara/app/services/xr_immersive_service.dart';
import 'package:i_iwara/app/ui/pages/frame_interp/frame_interp_launcher.dart'
    show isFrameInterpSupported;
import 'package:i_iwara/app/ui/pages/home_page.dart';
import 'package:i_iwara/app/ui/pages/local_media/local_folder_route.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/downloaded_gallery_wall.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_directory_picker_dialog.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_card.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_menu.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_grid_metrics.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_wall.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_sort_controls.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_source_card.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_webdav_connect_dialog.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_adaptive_segmented_control.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_alert_dialog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_header_overlay.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_search_input_field.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_segmented_control.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_morph.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_title_pill.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/identity_avatar_button.dart';
import 'package:i_iwara/app/ui/widgets/settled_opacity.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/device_form_factor_utils.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/rx_ever.dart';

/// 本机文件栏目的根页面，等价于文件管理器的「设备根」。
///
/// 上半部分展示用户置顶的常用目录（快捷入口），主体部分展示所有已添加的媒体来源。
/// 添加目录、添加媒体库、移除来源、重新扫描与清理记录等管理动作均直接收敛在根这一层，
/// 因此不再设立单独的「管理来源」页面。
/// 点击来源行将直接进入对应源的根目录浏览，兼顾管理与导航职责。
class LocalHomePage extends StatefulWidget implements HomeWidgetInterface {
  const LocalHomePage({super.key, this.contentResetVersion = 0});

  static final GlobalKey<State<LocalHomePage>> globalKey =
      GlobalKey<State<LocalHomePage>>();

  final int contentResetVersion;

  @override
  void refreshCurrent() {
    final state = globalKey.currentState;
    if (state is _LocalHomePageState) {
      state.refreshCurrent();
    }
  }

  @override
  State<LocalHomePage> createState() => _LocalHomePageState();
}

class _LocalHomePageState extends State<LocalHomePage>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const String _tag = 'LocalHomePage';
  static const double _headerRowGap = 6;

  late TabController _tabController;

  /// 栏目。⛔ 顺序就是 [_tabIndex] 那几个常量，改这里必须一起改那边。
  ///
  /// 「常用目录」2026-09-11 从「文件目录」里**搬出来**单独成栏（用户要求）：
  /// 它原来是文件目录页顶上的一个区块，和下面的来源网格挤在一起，置顶多了就把
  /// 真正的来源压到屏幕外面。搬出来之后文件目录那一栏只剩「文件夹」一个区块。
  static const int _tabFolders = 0;
  static const int _tabPinned = 1;
  static const int _tabFavoriteVideos = 2;
  static const int _tabAllVideos = 3;
  static const int _tabAllImages = 4;
  static const int _tabDownloadedVideos = 5;
  static const int _tabDownloadedGalleries = 6;
  static const int _tabCount = 7;

  // ── 全库搜索 ────────────────────────────────────────────────────────────
  //
  // 「找某一集」是回来的用户最常做的事，以前聚合栏里没有任何搜索入口，目录页的
  // 搜索又只搜当前这一层——深处的文件除了一层层点进去就找不到。
  // 搜索框占掉顶栏第二行（栏目切换那一行），关掉就回来；关键词交给条目墙过滤。
  bool _searchOpen = false;
  String _query = '';
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  Timer? _searchDebounce;

  /// 这几栏是条目墙，吃得下关键词。
  static bool _isWallTab(int index) =>
      index == _tabFavoriteVideos ||
      index == _tabAllVideos ||
      index == _tabAllImages ||
      index == _tabDownloadedVideos;

  void _openSearch() {
    setState(() => _searchOpen = true);
    // 站在目录 / 常用 / 图库栏上：那几栏没有「文件名」可搜，先带去「所有视频」。
    if (!_isWallTab(_tabController.index)) {
      _tabController.animateTo(_tabAllVideos);
    }
    _searchFocus.requestFocus();
  }

  void _closeSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    _searchFocus.unfocus();
    setState(() {
      _searchOpen = false;
      _query = '';
    });
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      setState(() => _query = value.trim());
    });
  }

  /// 各栏排序在配置里的键（值形如 `modified:desc`）。
  ///
  /// ⛔ 这几个字符串是**持久化格式的一部分**，改名等于把所有老用户已经记下的
  /// 排序偏好静默丢掉（读不到就退回默认，不报错、不迁移）。
  static const String _sortKeyFavVideos = 'favoriteVideos';
  static const String _sortKeyAllVideos = 'allVideos';
  static const String _sortKeyAllImages = 'allImages';
  static const String _sortKeyDownloadedVideos = 'downloadedVideos';

  static const LocalMediaOrder _defaultFavVideoOrder = LocalMediaOrder(
    LocalMediaSortField.favorited,
    ascending: false,
  );
  static const LocalMediaOrder _defaultMediaOrder = LocalMediaOrder(
    LocalMediaSortField.modified,
    ascending: false,
  );

  late LocalMediaOrder _favVideoOrder;
  late LocalMediaOrder _downloadedVideoOrder;
  late LocalMediaOrder _allVideoOrder;
  late LocalMediaOrder _allImageOrder;

  static const List<LocalMediaSortField> _imageSortFields = [
    LocalMediaSortField.name,
    LocalMediaSortField.modified,
    LocalMediaSortField.size,
    LocalMediaSortField.resolution,
    LocalMediaSortField.fileType,
  ];

  static const List<LocalMediaSortField> _videoSortFields = [
    LocalMediaSortField.name,
    // 「接着看」的入口：刚看过的排最前。字段、索引早就在（migration v29），
    // 只是没摆进这张表——进度存着却没有地方能按它找回来。
    LocalMediaSortField.played,
    LocalMediaSortField.modified,
    LocalMediaSortField.duration,
    LocalMediaSortField.size,
    LocalMediaSortField.resolution,
    LocalMediaSortField.fileType,
    LocalMediaSortField.fps,
  ];

  static const List<LocalMediaSortField> _favVideoSortFields = [
    ..._videoSortFields,
    LocalMediaSortField.favorited,
  ];

  final LocalMediaRepository _repository = LocalMediaRepository();
  final ScrollController _scrollController = ScrollController();

  /// ⛔ 「常用目录」那一栏要有**自己**的滚动控制器：一个 ScrollController 同时挂
  /// 到两条还活着的滚动视图上，`animateTo` 会当场抛断言（TabBarView 会把相邻页
  /// 一起保活）。
  final ScrollController _pinnedScrollController = ScrollController();

  /// 五面条目墙 / 图库墙的 State 把手，[refreshCurrent] 按当前栏派发「回顶 + 重读」。
  /// 键是栏目下标（[_tabFavoriteVideos] … [_tabDownloadedGalleries]）。
  final Map<int, GlobalKey> _tabKeys = {
    _tabFavoriteVideos: GlobalKey(debugLabel: 'localTabFavoriteVideos'),
    _tabAllVideos: GlobalKey(debugLabel: 'localTabAllVideos'),
    _tabAllImages: GlobalKey(debugLabel: 'localTabAllImages'),
    _tabDownloadedVideos: GlobalKey(debugLabel: 'localTabDownloadedVideos'),
    _tabDownloadedGalleries: GlobalKey(
      debugLabel: 'localTabDownloadedGalleries',
    ),
  };

  /// 最近一次非空的建议目录，供建议条**退场动画**那 200ms 画旧内容用。
  List<String> _lastSuggestions = const <String>[];

  List<LocalMediaSource> _sources = const <LocalMediaSource>[];
  List<LocalPinnedFolder> _pinnedFolders = const <LocalPinnedFolder>[];

  /// 常用目录的目录行，键是 `sourceId\u0000relPath`，随 [_reloadPinnedFolders] 一起算。
  ///
  /// ⛔ 不要在 build 里现查 `getFolder()`：sqlite3 在主 isolate 上是同步的，
  /// 而常用目录那一格格卡片在滚动中每帧都要重建——现查就是每帧 N 次同步查询
  /// 卡在光栅前面。置顶目录本来就没几个，一次性查完存着即可。
  Map<String, LocalMediaFolder> _pinnedFolderRows =
      const <String, LocalMediaFolder>{};

  /// 哪些「源 + 相对路径」被设为常用了，键同 [_pinKey]。
  ///
  /// ⛔ 预先算好而不是在卡片 build 里 `_pinnedFolders.any(...)` 现找：来源网格在
  /// 滚动中每帧重建每一格，线性找就是每帧 N×M 次比较。这一份随
  /// [_reloadPinnedFolders] 一起更新。
  Set<String> _pinnedKeys = const <String>{};

  /// 「常用目录」里那些**同时被隐藏**的（键同 [_pinKey]）。只有开着
  /// 「显示隐藏的文件夹」时才可能非空——关着的时候它们根本不在列表里。
  Set<String> _hiddenPinKeys = const <String>{};

  /// 每个来源的封面与条目数，随 [_reloadSources] 一起算一次。
  ///
  /// ⛔ 不要在 build 里现查：sqlite3 在主 isolate 上是同步的，卡片在滚动中反复
  /// build，现查就是每帧 N 次同步查询卡在光栅前面。来源本来就没几个，一次性
  /// 查完存着即可。
  Map<String, ({String? cover, int videos, int images, int folders})>
  _sourceStats = const {};
  int _downloadedGalleryCount = 0;
  bool _addingSource = false;
  bool _permissionDenied = false;
  String? _scanningSourceId;
  Worker? _scanWorker;
  Worker? _queueWorker;
  Worker? _repoWorker;
  Worker? _folderWorker;

  /// 两条库信号的去抖（理由见 initState 里那条 ⛔）。⛔ 不用 GetX 的 `debounce`：
  /// 它和 `ever` 一样走 Rx 的 stream，「订阅 → 取消 → 再订阅」之后永久失聪（见
  /// `lib/utils/rx_ever.dart`）；它的计时器在 worker dispose 后也不取消。
  Timer? _repoDebounce;
  Timer? _folderDebounce;
  static const Duration _signalDebounce = Duration(milliseconds: 400);

  /// 上一次处理过的那份扫描进度。[rxEver] 在微任务里才取值：同一段同步代码里
  /// 连发两次，两次回调拿到的是同一份——认出来跳过，免得同一条失败吐司弹两遍。
  LocalMediaScanProgress? _lastScanProgress;
  List<String>? _cachedCandidates;

  /// 后台探测在飞——防止每一帧都丢一个任务出去。
  bool _candidatesPending = false;

  /// 正在等「从系统页回来」的那一次。见 [_requestStoragePermissionResilient]。
  Completer<void>? _resumeSignal;

  @override
  void initState() {
    super.initState();
    _favVideoOrder = _restoreOrder(
      _sortKeyFavVideos,
      _favVideoSortFields,
      _defaultFavVideoOrder,
    );
    _allVideoOrder = _restoreOrder(
      _sortKeyAllVideos,
      _videoSortFields,
      _defaultMediaOrder,
    );
    _allImageOrder = _restoreOrder(
      _sortKeyAllImages,
      _imageSortFields,
      _defaultMediaOrder,
    );
    _downloadedVideoOrder = _restoreOrder(
      _sortKeyDownloadedVideos,
      _videoSortFields,
      _defaultMediaOrder,
    );
    _lastPersistedTab = _restoreTabIndex();
    _tabController = TabController(
      length: _tabCount,
      vsync: this,
      initialIndex: _lastPersistedTab,
    );
    _tabController.addListener(() {
      if (!mounted) return;
      setState(() {});
      _persistTabIndex();
    });
    WidgetsBinding.instance.addObserver(this);
    _reloadSources();
    _reloadPinnedFolders();
    if (Get.isRegistered<LocalMediaScanService>()) {
      // ⛔ 一律 [rxEver]，不用 `ever`：这一页挂在 StatefulShellBranch 里，换账号 /
      // 重置内容时会整只重建，第二次订阅起 `ever` 就静默失聪（见 rx_ever.dart）。
      _scanWorker = rxEver<LocalMediaScanProgress?>(
        LocalMediaScanService.to.progress,
        _onScanProgress,
      );
      _queueWorker = rxEver<Set<String>>(
        LocalMediaScanService.to.queuedSourceIds,
        (_) {
          if (mounted) setState(() {});
        },
      );
    }
    // ⛔ 这里必须 debounce，不能用 ever。
    //
    // `changeRevision` 是**逐批**发的：扫描器每落一批条目就走一次
    // `upsertItems` → `notifyChanged()`，扫一个大目录能发出几百次。用 ever
    // 接就是几百次「重查来源 + 重查常用目录 + 整页 setState」，正好压在扫描
    // 本来就吃紧的主 isolate 上。这一页要的只是「事情消停之后对一次账」，
    // 400ms 的静默窗口足够，也不会让跨页置顶/取消置顶的同步显得迟钝。
    _repoWorker = rxEver<int>(LocalMediaRepository.changeRevision, (_) {
      _repoDebounce?.cancel();
      _repoDebounce = Timer(_signalDebounce, () {
        if (!mounted) return;
        _reloadSources();
        _reloadPinnedFolders();
      });
    });
    // 目录行的变化（封面回填、pin）走**另一条**信号，见 [LocalMediaRepository
    // .folderRevision]。这一页的来源卡与置顶目录卡都要跟着换封面；条目本身没变，
    // 所以卡片墙不听这条。
    _folderWorker = rxEver<int>(LocalMediaRepository.folderRevision, (_) {
      _folderDebounce?.cancel();
      _folderDebounce = Timer(_signalDebounce, () {
        if (!mounted) return;
        // 来源卡的封面也跟着这条信号走：封面回填 / 用户挑封面改的都是目录行，
        // 只重查置顶那一半的话，来源卡要等到下一次条目变化才肯换图——「点进去
        // 生成了缩略图、退出来卡片还是空的」就是这么来的。
        _reloadSources();
        _reloadPinnedFolders();
      });
    });
    unawaited(_syncDownloads());
    unawaited(_prepareDeviceVideos());
    _refreshFolderSources();
  }

  /// 进页面 / 回到前台时补扫文件夹源：别的软件在应用外往这些目录里存的新视频
  /// 只有这一个入口进库（文件夹源没有变更通知，见
  /// [LocalMediaScanService.refreshFolderSources]）。
  void _refreshFolderSources() {
    if (!Get.isRegistered<LocalMediaScanService>()) return;
    LocalMediaScanService.to.refreshFolderSources();
  }

  /// 系统媒体库现在读不读得到（只查不弹）。头显上「扫描设备视频」入口靠它决定露不露。
  bool _mediaStoreReadable = false;

  /// 这个进程里已经替用户弹过一次「重新授权」了。拒了就不再追着弹，来源卡上
  /// 那句「需要授权」还在。
  static bool _mediaStoreRegrantAsked = false;

  /// 上一次查到的「读不读得到」；null 是这一页还没查过。
  bool? _lastMediaStoreReadable;

  /// 进页面 / 回前台时：补一轮「设备视频」刷新；头显上第一次进来时替用户接入它。
  ///
  /// # 为什么头显上要自动接入
  ///
  /// 「所有视频」只汇总**已经添加的来源**。头显用户加了 `Download` 之后，`Movies/`
  /// 下的 Telegram 视频、系统录屏都不在任何来源里，而同机的 4XVR 全都列得出来
  /// （2026-10-27 用户报，Quest 3 实测：库里 22 条，MediaStore 另有 6 条不在库里）。
  /// 头显上没有相机胶卷那类私人视频，系统媒体库里就是用户放进来的片子；读它用的
  /// 是已经授予的「所有文件访问」，不弹任何系统页。只接一次，见
  /// [ConfigKey.LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY]。
  ///
  /// 手机/平板不自动接：那里的系统媒体库里是相机拍的、聊天软件存的私人视频，
  /// 要不要放进这个应用得由用户自己点。
  Future<void> _prepareDeviceVideos() async {
    if (!GetPlatform.isAndroid ||
        !Get.isRegistered<PermissionService>() ||
        !Get.isRegistered<LocalMediaScanService>()) {
      return;
    }
    var readable = await PermissionService.to.canReadMediaStore();
    if (!mounted) return;
    // 这一次之前读不读得到：弹窗前已经查到读不到，就当 false。
    var wasReadable = _lastMediaStoreReadable;
    // 「设备视频」加过、可现在读不到了（系统长期不用自动撤销、重装、换机恢复）：
    // 直接弹系统授权，别让用户去「添加来源 › 扫描设备视频」绕一圈才能找回封面
    // （2026-12-09 用户报）。头显上不弹：那张系统页在 Horizon OS 上是一片品红。
    if (!readable &&
        !_mediaStoreRegrantAsked &&
        !DeviceFormFactorUtils.isXrDevice &&
        _repository.getSource(kAndroidMediaStoreSourceId) != null) {
      _mediaStoreRegrantAsked = true;
      wasReadable = false;
      readable = await PermissionService.to.requestMediaStoreAccess();
      if (!mounted) return;
    }
    // 刚从读不到变成读得到（上面弹窗给了、或从系统设置里开了回来）：没权限
    // 那段时间没做成的封面作废重来。源被标过离线的那种情况，扫描恢复在线时
    // 还会再触发一次；这里管的是「还没来得及扫、源没被标离线」的那种。
    if (readable &&
        !(wasReadable ?? true) &&
        Get.isRegistered<LocalMediaDerivationService>()) {
      LocalMediaDerivationService.to.retryAfterAccessRestored();
    }
    _lastMediaStoreReadable = readable;
    if (readable != _mediaStoreReadable) {
      setState(() => _mediaStoreReadable = readable);
    }
    final config = _config;
    if (DeviceFormFactorUtils.isXrDevice &&
        readable &&
        !_addingSource &&
        config != null &&
        config[ConfigKey.LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY] != true) {
      config[ConfigKey.LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY] = true;
      if (_repository.getSource(kAndroidMediaStoreSourceId) == null) {
        LogUtils.i('头显上首次自动接入「设备视频」', _tag);
        unawaited(_addMediaStoreSource());
        return;
      }
    }
    LocalMediaScanService.to.refreshMediaStoreSources();
  }

  @override
  void didUpdateWidget(covariant LocalHomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.contentResetVersion != oldWidget.contentResetVersion) {
      refreshCurrent();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state != AppLifecycleState.resumed) return;
    // Quest 上空间播放结束、面板恢复出帧借的也是 resumed，不是真的回到前台
    // （见 [XrImmersiveService.panelSuspended]，my_app 同一道闸）。不拦的话每看完
    // 一条、在空间里每换一次片，都会把所有文件夹源整树再扫一遍。
    if (XrImmersiveService.panelSuspended) return;

    _resumeSignal?.complete();
    _resumeSignal = null;

    // ⛔ 兜底：`_addingSource` 是「添加文件夹」那颗钮的禁用条件，它**绝不能**
    // 因为某个永不完成的 await 卡在 true 上。
    //
    // 真机上就这么坏过（2026-09-10，Quest）：点了添加 → 系统页弹出来 → 回来之后
    // 那颗钮一直是灰的，怎么点都没反应，只能杀进程。根因是下面那条注释里说的
    // 「系统页不回结果」，但**不管根因是什么**，回到前台就意味着那次交互已经结束，
    // 旗子必须落下来。重复添加没有危险：`findOverlappingSource` 拦得住。
    if (_addingSource && mounted) {
      setState(() => _addingSource = false);
    }
    // 系统设置里刚给了（或撤了）媒体权限、或者离开期间多了新视频。
    unawaited(_prepareDeviceVideos());
    _refreshFolderSources();
    // 从「去设置开启」回来：权限给了就把横幅收掉，不必等用户再点一次添加。
    if (_permissionDenied && Get.isRegistered<PermissionService>()) {
      unawaited(
        Get.find<PermissionService>().hasStoragePermission().then((granted) {
          if (granted && mounted) setState(() => _permissionDenied = false);
        }),
      );
    }
  }

  /// 请求「所有文件访问权限」，并且**不把自己压在一个可能永不完成的 future 上**。
  ///
  /// ⛔ 那张系统页没有 onActivityResult 可回（Quest 的沉浸 Activity 上尤其明显：
  /// 它开在另一个虚拟显示上，结果回不到发起方）。`permission_handler` 的
  /// `request()` 因此可能一直挂着——挂住了，调用它的 `try/finally` 就永远跑不到
  /// `finally`，旗子落不下来。
  ///
  /// 所以判据换成「谁先到算谁」：要么 request 自己回来，要么用户回到前台、我们
  /// 直接重新查一次状态。
  Future<bool> _requestStoragePermissionResilient(
    PermissionService permission,
  ) async {
    final resumed = Completer<void>();
    _resumeSignal = resumed;
    try {
      final result = await Future.any<bool?>(<Future<bool?>>[
        permission.requestStoragePermission(),
        resumed.future.then<bool?>((_) => null),
      ]);
      if (result != null) return result;
      return await permission.hasStoragePermission();
    } finally {
      if (identical(_resumeSignal, resumed)) _resumeSignal = null;
    }
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    _tabController.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _resumeSignal = null;
    _repoDebounce?.cancel();
    _folderDebounce?.cancel();
    _scanWorker?.dispose();
    _queueWorker?.dispose();
    _repoWorker?.dispose();
    _folderWorker?.dispose();
    _scrollController.dispose();
    _pinnedScrollController.dispose();
    super.dispose();
  }

  /// 再点一次底栏的「本机文件」：**当前这一栏**回到顶上并重读。
  ///
  /// ⛔ 以前不管站在哪一栏都只滚「文件目录」那条列表——站在「所有视频」上点，
  /// 屏幕上那面墙纹丝不动。条目墙与图库墙各自持有滚动与数据，经 [_tabKeys]
  /// 派发给它们（[LocalTabRefreshable]）。
  void refreshCurrent() {
    void scrollTop(ScrollController controller) {
      if (!controller.hasClients) return;
      controller.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    switch (_tabController.index) {
      case _tabFolders:
        scrollTop(_scrollController);
        _reloadSources();
        _reloadPinnedFolders();
      case _tabPinned:
        scrollTop(_pinnedScrollController);
        _reloadSources();
        _reloadPinnedFolders();
      case final index:
        final Object? state = _tabKeys[index]?.currentState;
        if (state is LocalTabRefreshable) state.scrollToTopAndReload();
    }
  }

  void _reloadSources() {
    if (!mounted) return;
    final sources = _repository.getSources();
    final stats =
        <String, ({String? cover, int videos, int images, int folders})>{};
    for (final source in sources) {
      final videos = _repository.countItems(
        sourceId: source.id,
        kind: LocalMediaItemKind.video,
      );
      final images = _repository.countItems(
        sourceId: source.id,
        kind: LocalMediaItemKind.image,
      );
      String? cover = _repository
          .getFolder(sourceId: source.id, relPath: '')
          ?.coverPath;
      // ⛔ 库里记着封面不等于文件还在：iOS 随时会清 `Library/Caches`（缩略图就
      // 放在那儿），更新应用后容器路径也会变。记着的那张读不出来时，来源卡没有
      // 在线封面可退，只剩一张空夹子（2026-11-21 用户报「已下载」点进去再出来
      // 还是没图）。所以本机路径要现问一次在不在，不在就往下找。
      if (!_coverFileUsable(cover)) {
        // ⛔ 兜底必须问「最新的**有图的**那一条」，不是「最新那一条」。
        // 缩略图是滚进视野才生成的，最新那条十有八九还没有——按它判，一个装着
        // 几十个视频的来源会一直是一张空夹子（2026-09-11 用户报的）。
        cover = null;
        for (final candidate in _repository.sourceCoverCandidates(
          sourceId: source.id,
          limit: 8,
        )) {
          if (_coverFileUsable(candidate)) {
            cover = candidate;
            break;
          }
        }
      }
      // 根下的子目录数：以前来源卡对非内建源恒传 0，一个只有子文件夹、根下
      // 没有直属媒体的来源（NAS 尤其常见）就被写成「这个文件夹是空的」。
      // ⛔ 只数不取：`childFolders(...).length` 会把整层目录行全读出来再丢掉，
      // 一个两千个子目录的 `Download` 每次重载（扫描期间每 400ms 一次）都要付。
      final folders = source.isBuiltIn
          ? 0
          : _repository.countChildFolders(
              sourceId: source.id,
              parentRelPath: '',
            );
      stats[source.id] = (
        cover: cover,
        videos: videos,
        images: images,
        folders: folders,
      );
    }
    setState(() {
      _sources = sources;
      _sourceStats = stats;
    });
    unawaited(_reloadDownloadedGalleryCount());
  }

  /// 这条封面路径现在能不能画。NAS 的缓存图与本机图一样是本地文件；`content://`
  /// 之类不是文件路径的交给图片组件自己判。
  static bool _coverFileUsable(String? path) {
    if (path == null || path.isEmpty) return false;
    if (!path.startsWith('/') && !RegExp(r'^[A-Za-z]:[\\/]').hasMatch(path)) {
      return true;
    }
    try {
      return File(path).existsSync();
    } catch (_) {
      return false;
    }
  }

  Future<void> _reloadDownloadedGalleryCount() async {
    if (!Get.isRegistered<DownloadService>()) return;
    try {
      final counts = await DownloadService.to.repository
          .getCompletedDownloadCounts(mediaType: 'gallery');
      if (!mounted) return;
      setState(() => _downloadedGalleryCount = counts.total);
    } catch (e) {
      LogUtils.w('读取已下载图库计数失败: $e', _tag);
    }
  }

  void _reloadPinnedFolders() {
    if (!mounted) return;
    // 「常用目录」也是目录树的一部分：藏了的目录不该从这儿绕回来。
    //
    // ⛔ 隐藏时**不顺手取消置顶**：那是两件事，用户藏一阵子再放出来时，自己设过
    // 的常用还得在。所以这里只是**不显示**，置顶行原样留着。
    final showHidden = LocalFolderActions.showHiddenFolders;
    final hiddenBySource = <String, Set<String>>{};
    final pinned = _repository.getPinnedFolders().where((folder) {
      if (folder.relPath.isEmpty) return true;
      // ⛔ 这一次查库**不能**放在 `showHidden` 短路后面：开关开着时也要知道谁是
      // 隐藏的，卡片和菜单都要照它换脸（见下面 `_hiddenPinKeys` 那段）。
      final hidden = hiddenBySource.putIfAbsent(
        folder.sourceId,
        () => _repository.hiddenRelPaths(folder.sourceId),
      );
      return showHidden || !hidden.contains(folder.relPath);
    }).toList();
    final rows = <String, LocalMediaFolder>{};
    for (final folder in pinned) {
      final row =
          _repository.getFolder(
            sourceId: folder.sourceId,
            relPath: folder.relPath,
          ) ??
          _syntheticSourceRoot(folder);
      if (row != null) {
        rows[_pinKey(folder.sourceId, folder.relPath)] = row;
      }
    }
    setState(() {
      _pinnedFolders = pinned;
      _pinnedFolderRows = rows;
      _pinnedKeys = <String>{
        for (final folder in pinned) _pinKey(folder.sourceId, folder.relPath),
      };
      // ⛔ 隐藏集合要**存下来往卡片上传**，不能只用来过滤。
      //
      // 只过滤的话，「显示隐藏的文件夹」开着时，一个既被置顶又被隐藏的目录会画成
      // 一张普普通通的卡片（不半透明、没有闭眼图标），而它的 ⋮ 里出的是「隐藏此
      // 文件夹」——点下去走 `ON CONFLICT DO UPDATE`，弹一句「已隐藏」、画面纹丝
      // 不动、一句错都不报。用户从这张卡上**永远取消不掉隐藏**。
      _hiddenPinKeys = <String>{
        for (final folder in pinned)
          if (folder.relPath.isNotEmpty &&
              (hiddenBySource[folder.sourceId] ?? const <String>{}).contains(
                folder.relPath,
              ))
            _pinKey(folder.sourceId, folder.relPath),
      };
    });
  }

  /// 置顶的是一个**没有目录行**的来源根，替它现编一行。
  ///
  /// # ⛔ 「查不到目录行」不等于「这个目录没了」
  ///
  /// 「已下载」和「设备视频」这两类源本来就一行 `local_media_folders` 都不写
  /// （前者从 `download_tasks` 同步、后者是系统媒体索引，都没有真实目录树，见
  /// `DownloadsLibrarySyncService` 与 `LocalMediaScanService._scanMediaStoreSource`）。
  /// 拿"查不到"当"不存在"，卡片就会被 `missing` 画成半透明的灰——而它明明点得进去，
  /// 里面也有东西（2026-09-11 用户报的正是这个）。
  ///
  /// 这个洞是今天才够得着的：以前只有真实子目录能设为常用，那些一定有目录行；
  /// 来源根能设为常用是今天才加的（见 [_openSourceMenu]）。
  ///
  /// 真的没了只有一种：**源本身被删了**。那时才返回 null，由调用点那条
  /// `missing: true` 的兜底接手。
  LocalMediaFolder? _syntheticSourceRoot(LocalPinnedFolder pinned) {
    // 只有根这一层配得上这条退路。更深的一层查不到目录行是真的出了问题
    // （同 `PlaybackQueueDrawer._loadLocalLevel` 里那条"只在源根退化"）。
    if (pinned.relPath.isNotEmpty) return null;
    final source = _repository.getSource(pinned.sourceId);
    if (source == null) return null;
    final name = pinned.displayName.isNotEmpty
        ? pinned.displayName
        : source.displayName;
    final stats = _sourceStats[source.id];
    return LocalMediaFolder(
      id: LocalMediaFolder.buildId(source.id, ''),
      sourceId: source.id,
      relPath: '',
      name: name,
      sortName: name.toLowerCase(),
      folderPath: source.path,
      // 计数与封面直接借来源那一份（[_reloadSources] 已经算过，别再查一遍库）。
      videoCount: stats?.videos ?? 0,
      imageCount: stats?.images ?? 0,
      coverPath: stats?.cover,
      // ⛔ `probed` 必须是真：写 null 的话计数行会变成空串，卡片上只剩一个名字。
      probedAt: DateTime.now().millisecondsSinceEpoch,
    );
  }

  static String _pinKey(String sourceId, String relPath) =>
      '$sourceId\u0000$relPath';

  // ── 「下次进来还是我上次那一栏」 ────────────────────────────────────────────
  //
  // 栏目下标与四个卡片墙的排序都落进 app_config。⛔ 全程**读不到就用默认值**，
  // 一句错都不许报：这是个锦上添花的记忆，不该因为配置服务没起来（测试环境、
  // 首帧竞态）而把整页拦下来。

  /// 上一次写进配置的栏目下标。每次 tab 动都写一遍库是浪费——`TabController`
  /// 的监听在一次横滑里会响很多次，而这里的写入是同步 sqlite。
  int _lastPersistedTab = _tabFolders;

  ConfigService? get _config =>
      Get.isRegistered<ConfigService>() ? Get.find<ConfigService>() : null;

  int _restoreTabIndex() {
    final stored = _config?[ConfigKey.LOCAL_MEDIA_LAST_TAB_KEY];
    // ⛔ 必须夹一次：栏目数量以后改小、或库里那条被写脏时，越界的 initialIndex
    // 会让 TabController 在首帧当场断言崩掉。
    if (stored is int && stored >= 0 && stored < _tabCount) return stored;
    return _tabFolders;
  }

  void _persistTabIndex() {
    final index = _tabController.index;
    if (index == _lastPersistedTab) return;
    _lastPersistedTab = index;
    _config?[ConfigKey.LOCAL_MEDIA_LAST_TAB_KEY] = index;
  }

  /// 读回某一栏的排序。
  ///
  /// [allowed] 是这一栏**排序控件真的列得出来**的字段。存档里的字段不在其中就退回
  /// 默认——「精选时间」只有精选栏有，哪天我们收窄了某一栏的字段表，一个在列表里
  /// 根本选不中的排序会让排序胶囊显示成空白。
  LocalMediaOrder _restoreOrder(
    String tabKey,
    List<LocalMediaSortField> allowed,
    LocalMediaOrder fallback,
  ) {
    final raw = _config?[ConfigKey.LOCAL_MEDIA_TAB_SORTS_KEY];
    if (raw is! Map) return fallback;
    final stored = raw[tabKey];
    if (stored is! String) return fallback;
    final parts = stored.split(':');
    if (parts.length != 2) return fallback;
    for (final field in allowed) {
      if (field.name == parts[0]) {
        return LocalMediaOrder(field, ascending: parts[1] == 'asc');
      }
    }
    return fallback;
  }

  void _persistOrder(String tabKey, LocalMediaOrder order) {
    final config = _config;
    if (config == null) return;
    final raw = config[ConfigKey.LOCAL_MEDIA_TAB_SORTS_KEY];
    final map = <String, String>{
      if (raw is Map)
        for (final entry in raw.entries) '${entry.key}': '${entry.value}',
    };
    map[tabKey] = '${order.field.name}:${order.ascending ? 'asc' : 'desc'}';
    config[ConfigKey.LOCAL_MEDIA_TAB_SORTS_KEY] = map;
  }

  void _onScanProgress(LocalMediaScanProgress? progress) {
    if (!mounted || progress == null) return;
    if (identical(progress, _lastScanProgress)) return;
    _lastScanProgress = progress;
    // ⛔ 进度是**逐批**广播的（每落一批就发一次，扫一个大目录几百次），而这里
    // 真正关心的只有「正在扫哪个源」这一个量。每批都 setState 就是每批整页重建
    // 一遍来源网格，压在扫描本来就吃紧的主 isolate 上——只在它变了时才重建。
    final next = progress.finished ? null : progress.sourceId;
    if (next != _scanningSourceId) {
      setState(() => _scanningSourceId = next);
    }
    if (!progress.finished) return;
    _reloadSources();
    _reloadPinnedFolders();
    // 应用自己发起的补扫（进页 / 回前台那一轮，见 [_refreshFolderSources]）：
    // 用户没点任何东西，失败与截断不弹吐司——NAS 不在家时每回一次前台就挨一条
    // 「扫描失败」。状态照常更新：来源卡上的离线 / 需要授权字样不靠吐司。
    if (progress.automatic) return;
    if (progress.error == LocalMediaScanService.mediaPermissionMissingError) {
      // 来源卡副标题已经写着「需要授权」，见该常量的注释。
    } else if (progress.error != null) {
      showAppToast(
        slang.t.localMedia.scanFailed(reason: progress.error!),
        type: AppToastType.error,
      );
    } else if (progress.truncated) {
      showAppToast(
        slang.t.localMedia.scanTruncated(count: kMaxScanFiles),
        type: AppToastType.info,
      );
    }
  }

  Future<void> _syncDownloads() async {
    if (!Get.isRegistered<DownloadsLibrarySyncService>()) return;
    await DownloadsLibrarySyncService.to.sync();
    if (mounted) {
      _reloadSources();
      _reloadPinnedFolders();
    }
  }

  /// 添加目录。候选目录传入时直接添加，不再把用户扔进系统选择器。
  Future<void> _addSource([String? candidatePath]) async {
    if (_addingSource) return;
    setState(() => _addingSource = true);
    try {
      if (GetPlatform.isIOS) {
        final pickedResult = await IosFolderPickerService.to.pickFolder();
        if (pickedResult == null) return;
        final picked = pickedResult.path;
        if (_handleOverlappingPick(picked)) return;

        final source = LocalMediaSource(
          id: const Uuid().v4(),
          kind: LocalMediaSourceKind.bookmark,
          displayName: pickedResult.displayName.isNotEmpty
              ? pickedResult.displayName
              : (p.basename(picked).isEmpty ? picked : p.basename(picked)),
          path: picked,
          uri: pickedResult.bookmark,
          mediaKinds: LocalMediaKinds.both,
          sortOrder: _sources.where((source) => !source.isBuiltIn).length,
          createdAt: DateTime.now().millisecondsSinceEpoch,
        );
        _repository.upsertSource(source);
        _reloadSources();
        _reloadPinnedFolders();
        unawaited(_scan(source));
        return;
      }

      final permission = Get.find<PermissionService>();
      if (!await permission.hasStoragePermission()) {
        final granted = await _requestStoragePermissionResilient(permission);
        if (!granted) {
          if (mounted) setState(() => _permissionDenied = true);
          return;
        }
      }
      if (mounted) setState(() => _permissionDenied = false);

      final picked = candidatePath ?? (mounted ? await _pickDirectory() : null);
      if (picked == null || picked.isEmpty) return;
      if (_handleOverlappingPick(picked)) return;

      final source = LocalMediaSource(
        id: const Uuid().v4(),
        kind: LocalMediaSourceKind.directory,
        displayName: p.basename(picked).isEmpty ? picked : p.basename(picked),
        path: picked,
        mediaKinds: LocalMediaKinds.both,
        sortOrder: _sources.where((source) => !source.isBuiltIn).length,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      _repository.upsertSource(source);
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e('添加本地源失败', tag: _tag, error: e, stackTrace: s);
      showAppToast(
        slang.t.localMedia.addSourceFailed,
        type: AppToastType.error,
      );
    } finally {
      if (mounted) setState(() => _addingSource = false);
    }
  }

  /// 挑一个文件夹：桌面交给系统原生选择器，Android / Quest 用应用内那个。
  ///
  /// # 为什么 Android 不走 SAF
  /// Quest 头显上系统 documentsui 选择器在手柄射线点击下无响应，用户无法选中任何
  /// 文件夹；且应用已持有 MANAGE_EXTERNAL_STORAGE（所有文件访问权限），本来就能
  /// 直接走文件系统，故用应用内的文件夹选择器，不依赖有缺陷的系统 UI。
  ///
  /// # ⛔ 为什么桌面必须走原生
  /// 应用内那张弹窗的卷列表是按 Android 写的，macOS 上点开只有一条「设备存储」
  /// （`/storage/emulated/0`），点进去就是一句「这个文件夹读不动」。桌面用户要的
  /// 是系统选择器里的收藏夹、最近位置、盘符，那些我们复刻不出来也不该复刻。
  ///
  /// iOS 不到这里：它在 [_addSource] 开头就走安全书签那条路（沙盒外的目录必须靠
  /// bookmark 才能持久访问）。
  Future<String?> _pickDirectory() async {
    if (GetPlatform.isDesktop) {
      try {
        final picked = await getDirectoryPath();
        if (picked != null && picked.isNotEmpty) return picked;
        // 用户取消：不要再补一张应用内弹窗，那是第二次问同一件事。
        return null;
      } catch (e, s) {
        // 原生选择器起不来（缺 portal 的 Linux 发行版之类）时退回应用内那张。
        LogUtils.w('系统目录选择器不可用，回退到应用内选择器: $e\n$s', _tag);
      }
    }
    if (!mounted) return null;
    return showLocalDirectoryPickerDialog(context: context);
  }

  /// 挑中的目录和已添加的文件夹有重叠时就地处理掉，返回 true 表示「不用再建新源了」。
  ///
  /// - 挑的是某个源**里面**的子文件夹：加进常用目录（快捷入口），数据仍归那个源。
  ///   以前这里一律报「已被覆盖」拦下，而用户要的恰恰就是这个入口（2026-09-13）。
  /// - 挑的就是某个源本身：提示已经加过。
  /// - 挑的是某个源的**上层**：仍然拦。并成一个源要把老源的条目、观看进度整体
  ///   迁过去，那是另一件事；这里至少把提示说对（旧文案「已被覆盖」恰好说反了）。
  bool _handleOverlappingPick(String picked) {
    final t = slang.t.localMedia;
    final located = _repository.locateInSources(picked);
    if (located != null) {
      final source = located.source;
      final relPath = located.relPath;
      if (relPath.isEmpty) {
        showAppToast(t.sourceAlreadyAdded(name: source.displayName));
        return true;
      }
      final name = relPath.split('/').last;
      if (_repository.isPinned(sourceId: source.id, relPath: relPath)) {
        showAppToast(t.alreadyPinnedFolder(name: name));
        return true;
      }
      _repository.ensureFolderChain(source: source, relPath: relPath);
      _repository.pinFolder(
        LocalPinnedFolder(
          id: LocalPinnedFolder.buildId(source.id, relPath),
          sourceId: source.id,
          relPath: relPath,
          displayName: name,
          createdAt: DateTime.now().millisecondsSinceEpoch,
          sortOrder: _repository.getPinnedFolders().length,
        ),
      );
      _reloadPinnedFolders();
      showAppToast(
        t.addedAsPinnedFolder(name: name, source: source.displayName),
      );
      // 只探这一层，好让卡片尽快有计数和封面；点进去还会再扫一次。
      if (Get.isRegistered<LocalMediaScanService>()) {
        unawaited(
          LocalMediaScanService.to.scanFolder(source: source, relPath: relPath),
        );
      }
      return true;
    }

    final overlapping = _repository.findOverlappingSource(picked);
    if (overlapping != null) {
      showAppToast(
        t.sourceContainsExisting(name: overlapping.displayName),
        type: AppToastType.error,
      );
      return true;
    }
    return false;
  }

  /// 用户自己加的、能扫的来源（内建「已下载」走下载同步，另算）。
  List<LocalMediaSource> get _rescannableSources =>
      _sources.where((source) => !source.isBuiltIn && !source.isInert).toList();

  /// 「全部重新扫描」：逐源排队（扫描服务同一时刻只跑一个，其余排队，卡片上
  /// 写「排队等待扫描」）。以前只能在每张来源卡的 ⋮ 里逐个点——iOS 上还常驻着
  /// 一句「要手动重新扫描」，却没给一个一次扫完的按钮。
  void _rescanAll() {
    final sources = _rescannableSources;
    if (sources.isEmpty) return;
    unawaited(_syncDownloads());
    for (final source in sources) {
      unawaited(_scan(source));
    }
    showAppToast(slang.t.localMedia.rescanAllStarted(count: sources.length));
  }

  Future<void> _scan(LocalMediaSource source) async {
    if (!mounted || !Get.isRegistered<LocalMediaScanService>()) return;
    // 别的源正在扫：这一个会排队（卡片写「排队等待扫描」），轮到它时进度广播
    // 会把转圈挪过来——这里先点亮的话，排队的卡会假装自己在扫。
    if (!LocalMediaScanService.to.isScanning) {
      setState(() => _scanningSourceId = source.id);
    }
    try {
      await LocalMediaScanService.to.scanSource(source);
    } catch (e, s) {
      LogUtils.e('扫描本地源失败', tag: _tag, error: e, stackTrace: s);
    } finally {
      // ⛔ 不能只靠进度广播的 `finished` 复位（见 [_onScanProgress]）：
      // `scanSource` 抛异常、或它在还没发出第一条进度前就早退，广播根本不会来，
      // 源卡片会永远转圈，而 `canRescan` 又恒 false——那张卡就此点不动了。
      if (mounted && _scanningSourceId == source.id) {
        setState(() => _scanningSourceId = null);
      }
    }
  }

  Future<void> _addMediaStoreSource() async {
    if (_addingSource) return;
    final t = slang.t.localMedia;
    // 入口在 XR 上已经藏掉了（[_canScanDeviceVideos]），这里是兜底：万一哪天有别的
    // 调用点，也绝不能把用户送进那张会让整块面板变品红的系统权限页。
    if (!_canScanDeviceVideos) {
      showAppToast(t.mediaStoreUnavailable, type: AppToastType.info);
      return;
    }

    setState(() => _addingSource = true);
    try {
      // 头显上走「所有文件访问」，手机上走媒体权限，见 `requestMediaStoreAccess`。
      if (!await Get.find<PermissionService>().requestMediaStoreAccess()) {
        showAppToast(t.mediaStorePermissionDenied, type: AppToastType.error);
        return;
      }

      final existing = _repository.getSource(kAndroidMediaStoreSourceId);
      final source =
          existing ??
          LocalMediaSource(
            id: kAndroidMediaStoreSourceId,
            kind: LocalMediaSourceKind.mediastore,
            displayName: t.mediaStoreSourceName,
            uri: 'content://media/external/video/media',
            sortOrder: _sources.where((source) => !source.isBuiltIn).length,
            createdAt: DateTime.now().millisecondsSinceEpoch,
          );
      _repository.upsertSource(source);
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e('添加 MediaStore 源失败', tag: _tag, error: e, stackTrace: s);
      showAppToast(t.addSourceFailed, type: AppToastType.error);
    } finally {
      if (mounted) setState(() => _addingSource = false);
    }
  }

  Future<void> _rescan(LocalMediaSource source) async {
    if (source.kind == LocalMediaSourceKind.downloads) {
      await _syncDownloads();
      return;
    }
    await _scan(source);
  }

  /// 移除一个来源。确认与删除都在 [confirmAndRemoveLocalSource] 里——目录详情页
  /// 顶栏那条走的是同一份，这边只负责删完之后重查列表。
  Future<void> _remove(LocalMediaSource source) async {
    final removed = await confirmAndRemoveLocalSource(
      context: context,
      source: source,
    );
    if (!removed || !mounted) return;
    _reloadSources();
    _reloadPinnedFolders();
  }

  Future<void> _clearProgress() async {
    final t = slang.t.localMedia;
    final count = _repository.progressCount();
    if (count == 0) {
      showAppToast(t.clearProgressEmpty, type: AppToastType.info);
      return;
    }
    final confirmed = await showGlassAlertDialog<bool>(
      title: t.clearProgressTitle,
      content: Text(t.clearProgressBody),
      actions: <GlassDialogAction>[
        GlassDialogAction(
          label: slang.t.common.cancel,
          emphasized: false,
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pop(false),
        ),
        GlassDialogAction(
          label: t.clearAction,
          destructive: true,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );
    if (confirmed != true || !mounted) return;
    final removed = _repository.clearAllProgress();
    if (Get.isRegistered<PlaybackQueueService>()) {
      PlaybackQueueService.to.invalidateLocalLibraryProgress();
    }
    showAppToast(t.clearProgressDone(count: removed));
  }

  /// 来源卡的「更多操作」。
  ///
  /// ⛔ 走 [LocalFolderActions]（和子目录卡、详情页同一份），**不要**在这里另写一
  /// 张菜单：上一版就是这么写的，结果它只有「重新扫描 / 移除」两条——想把一个来源
  /// 设为常用，用户必须先点进详情页去按那颗 ☆（2026-09-11 用户报的）。
  ///
  /// 来源根的相对路径是空串，这也正是 [LocalFolderActions] 用来分辨"整源重扫 vs
  /// 只重列这一层"的判据。
  Future<void> _openSourceMenu(
    BuildContext anchorContext,
    LocalMediaSource source,
  ) async {
    final root = _repository.getFolder(sourceId: source.id, relPath: '');
    await showLocalFolderMenu(
      anchorContext: anchorContext,
      actions: LocalFolderActions(
        sourceId: source.id,
        relPath: '',
        folderPath: root?.folderPath ?? source.path,
        pinned: _pinnedKeys.contains(_pinKey(source.id, '')),
        coverPinned: root?.coverPinned ?? false,
        displayName: source.displayName,
        // 别的源在扫时照样能点：整源扫描会排队（见 `LocalMediaScanService.scanSource`）。
        canRescan: true,
        // 「已下载」不走扫描器，它是从 download_tasks 同步过来的。
        onRescan: () => _rescan(source),
        onRemove: source.isBuiltIn ? null : () => unawaited(_remove(source)),
        onChanged: () {
          if (!mounted) return;
          _reloadSources();
          _reloadPinnedFolders();
        },
      ),
    );
  }

  /// 这台设备上「扫描设备视频」这条路走不走得通。
  ///
  /// # ⛔ XR 头显上必须整条藏掉，不是"点了给个提示"
  ///
  /// 那条路要向系统申请 `READ_MEDIA_VIDEO`，而 Quest 上弹出来的是**照片选择器那套
  /// 权限页**，它在 Horizon OS 上根本没有实现——真机上的样子是：整块应用面板变成
  /// 一片品红（Spatial SDK 的"没有纹理"底色），上面糊着一句
  /// 「需要权限，目前无法在您的 Android 13 上访问此内容。您可以尝试在手机上访问。」
  /// 用户点确定之后面板才回来（2026-09-10 真机，见 [[quest-immersive-launch-procedure]]）。
  ///
  /// ⭐ 但**读**系统媒体库并不非得要那张页：「所有文件访问」同样读得了整个
  /// MediaStore，而它在头显上能正常授予。所以 XR 上的判据是「现在已经读得到」
  /// （[_mediaStoreReadable]），授权走 `PermissionService.requestMediaStoreAccess`。
  ///
  /// ~~头显上 MediaStore 里除了系统录屏没有别的~~——2026-10-27 Quest 3 实测推翻：
  /// 里面有 19 条，Download、Movies/Telegram、应用自己下载的片子都在。
  bool get _canScanDeviceVideos =>
      GetPlatform.isAndroid &&
      (!DeviceFormFactorUtils.isXrDevice || _mediaStoreReadable);

  /// 三种来源的添加入口。「添加」卡片的菜单与右上角 ⋮ 共用这一份，
  /// 免得哪天加了新来源只挂到其中一处（「连接 NAS」就曾只在卡片菜单里）。
  List<GlassMenuOption<String>> _addOptions() {
    final t = slang.t.localMedia;
    return <GlassMenuOption<String>>[
      GlassMenuOption<String>(
        value: 'addFolder',
        label: t.addFolder,
        icon: Icons.create_new_folder_outlined,
        enabled: !_addingSource,
      ),
      if (_canScanDeviceVideos)
        GlassMenuOption<String>(
          value: 'addDeviceVideos',
          label: t.addDeviceVideos,
          icon: Icons.video_library_outlined,
          enabled: !_addingSource,
        ),
      GlassMenuOption<String>(
        value: 'addNas',
        label: t.webdav.addNas,
        icon: Icons.dns_outlined,
        enabled: !_addingSource,
      ),
    ];
  }

  Future<void> _showAddMenu(BuildContext anchorContext) async {
    final action = await showGlassMenu<String>(
      anchorContext: anchorContext,
      entries: _addOptions(),
    );
    if (!mounted || action == null) return;
    _runAddAction(action);
  }

  void _runAddAction(String action) {
    if (action == 'addFolder') unawaited(_addSource());
    if (action == 'addDeviceVideos') unawaited(_addMediaStoreSource());
    if (action == 'addNas') unawaited(_addNasSource());
  }

  /// 添加一个 NAS（WebDAV）源：连接弹窗里测通、选好根目录，这里只负责落库。
  ///
  /// ⛔ 先存凭据、存成功了才建源：反过来的话，凭据没存下来时建出的源一出生就是
  /// 「需要重新登录」，用户刚输完的密码白输了。
  Future<void> _addNasSource() async {
    if (_addingSource) return;
    setState(() => _addingSource = true);
    final t = slang.t.localMedia;
    try {
      final result = await showWebDavConnectDialog(
        context: context,
        savedServers: _savedNasServers(),
      );
      if (result == null || !mounted) return;
      final overlapping = _repository.findOverlappingRemoteSource(
        origin: result.origin,
        davPath: result.rootDavPath,
      );
      if (overlapping != null) {
        _handleOverlappingNasPick(overlapping, result.rootDavPath);
        return;
      }
      final id = const Uuid().v4();
      final saved = await WebDavService.instance.writeCredentials(
        id,
        result.credentials,
      );
      if (!saved) {
        showAppToast(t.addSourceFailed, type: AppToastType.error);
        return;
      }
      final source = LocalMediaSource(
        id: id,
        kind: LocalMediaSourceKind.webdav,
        displayName: result.displayName,
        path: result.rootDavPath,
        uri: result.origin,
        mediaKinds: LocalMediaKinds.both,
        sortOrder: _sources.where((source) => !source.isBuiltIn).length,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        remoteState: LocalMediaRemoteState.ok,
        tlsFingerprint: result.tlsFingerprint,
      );
      _repository.upsertSource(source);
      if (!mounted) return;
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e('添加 NAS 源失败', tag: _tag, error: e, stackTrace: s);
      showAppToast(t.addSourceFailed, type: AppToastType.error);
    } finally {
      if (mounted) setState(() => _addingSource = false);
    }
  }

  /// 已经连过的 NAS（按 地址 + 用户名 去重），连接弹窗第一步列出来，点一下免输密码。
  List<WebDavSavedServer> _savedNasServers() {
    final seen = <String>{};
    return <WebDavSavedServer>[
      for (final source in _sources)
        if (source.isRemote && source.uri != null)
          if (seen.add(source.uri!))
            WebDavSavedServer(
              sourceId: source.id,
              origin: source.uri!,
              displayName: source.displayName,
              tlsFingerprint: source.tlsFingerprint,
            ),
    ];
  }

  /// 选中的 NAS 目录与已有的源重叠：与本机文件夹同一套规矩（见
  /// [_handleOverlappingPick]）。
  ///
  /// - 就是那个源的根 → 「已经添加过」；
  /// - 落在它里面 → 加进常用目录（数据仍只归那一个源，不生第二份进度）；
  /// - 反过来把它包在里面 → 暂不支持，照实说。
  ///
  /// ⛔ 以前一律只弹「已经添加过了」然后什么都不做——用户想要的「首页直接点进
  /// 这个子目录」没有任何办法达成。
  void _handleOverlappingNasPick(LocalMediaSource source, String davPath) {
    final t = slang.t.localMedia;
    final root = source.path!;
    if (root == davPath) {
      showAppToast(t.sourceAlreadyAdded(name: source.displayName));
      return;
    }
    if (!DavPath.isWithin(root, davPath)) {
      showAppToast(
        t.sourceContainsExisting(name: source.displayName),
        type: AppToastType.error,
      );
      return;
    }
    final relPath = DavPath.relative(root, davPath);
    final name = relPath.split('/').last;
    if (_repository.isPinned(sourceId: source.id, relPath: relPath)) {
      showAppToast(t.alreadyPinnedFolder(name: name));
      return;
    }
    _repository.ensureFolderChain(source: source, relPath: relPath);
    _repository.pinFolder(
      LocalPinnedFolder(
        id: LocalPinnedFolder.buildId(source.id, relPath),
        sourceId: source.id,
        relPath: relPath,
        displayName: name,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        sortOrder: _repository.getPinnedFolders().length,
      ),
    );
    _reloadPinnedFolders();
    showAppToast(t.addedAsPinnedFolder(name: name, source: source.displayName));
    if (Get.isRegistered<LocalMediaScanService>()) {
      unawaited(
        LocalMediaScanService.to.scanFolder(source: source, relPath: relPath),
      );
    }
  }

  /// 空态上那几枚「一键加这个目录」的建议。
  ///
  /// ⛔ **摸盘必须在后台 isolate 上**。这段判断是深度 2 的 `listSync` 递归，
  /// 目录里**没有**视频时没有早退可言——三层全走完才知道答案。而它出现的场合
  /// 恰恰是首次启动那一屏（一个源都没加），在 `build` 里同步跑就是掉帧甚至 ANR。
  ///
  /// 所以这里只读缓存：没算过就丢一个后台任务出去，算完 `setState` 再来一帧。
  /// 那一帧之前不显示建议——首屏少两枚按钮，好过整屏卡住。
  bool get _hasOwnSources => _sources.any((source) => !source.isBuiltIn);

  bool get _suggestionsDismissed =>
      Get.isRegistered<ConfigService>() &&
      Get.find<ConfigService>()[ConfigKey
              .LOCAL_MEDIA_SUGGESTIONS_DISMISSED_KEY] ==
          true;

  void _dismissSuggestions() {
    if (Get.isRegistered<ConfigService>()) {
      Get.find<ConfigService>()[ConfigKey
              .LOCAL_MEDIA_SUGGESTIONS_DISMISSED_KEY] =
          true;
    }
    setState(() {});
  }

  List<String> _candidatePaths() {
    if (!GetPlatform.isAndroid || _suggestionsDismissed) {
      return const <String>[];
    }
    // 算过了：只留下还没被任何来源覆盖的，加一个消失一个。
    final cached = _cachedCandidates;
    if (cached != null) {
      return cached
          .where((path) => _repository.findOverlappingSource(path) == null)
          .toList();
    }
    // ⛔ 判据是「用户自己的来源一个都没有」，不是 `_sources.isEmpty`：只要下载过
    // 东西，内建的「已下载」源就在，按旧判据大多数用户永远看不到建议。
    if (_hasOwnSources) return const <String>[];
    if (!_candidatesPending) {
      _candidatesPending = true;
      unawaited(_computeCandidatePaths());
    }
    return const <String>[];
  }

  Future<void> _computeCandidatePaths() async {
    try {
      // ⛔ 用 [compute] 而不是 `Isolate.run(() => …)`：后者要在**实例方法里**
      // 写闭包，一旦哪天有人往里加一句用到 `this` 的代码，整个 State
      // （连着 BuildContext）就会被塞进 isolate 消息，运行时当场抛。
      // `compute` 收的是「顶层/static 函数 + 一个可发送的参数」，不给这种机会。
      final found = await compute(
        _probeCandidateRoots,
        kLocalVideoExtensions.toSet(),
      );
      if (!mounted) return;
      // 期间用户可能已经自己加了源——那就不再给建议了。
      if (_hasOwnSources) return;
      setState(() => _cachedCandidates = found);
    } catch (e) {
      LogUtils.w('探测候选目录失败: $e', _tag);
      if (mounted) setState(() => _cachedCandidates = const <String>[]);
    } finally {
      _candidatesPending = false;
    }
  }

  static const List<String> _candidateRoots = <String>[
    '/storage/emulated/0/Download',
    '/storage/emulated/0/Movies',
  ];

  static const int _candidateDirectoryDepth = 2;

  /// 摸盘上限：巨型目录（几万条的 Download）不该把后台 isolate 也拖住几秒。
  static const int _candidateMaxEntries = 4000;

  /// ⛔ 在后台 isolate 上跑，不能碰任何 `this`、GetX 单例或 Flutter binding。
  /// （[_candidateRoots] 是 static const，新 isolate 里照样读得到。）
  static List<String> _probeCandidateRoots(Set<String> videoExtensions) {
    final result = <String>[];
    for (final path in _candidateRoots) {
      final budget = [_candidateMaxEntries];
      if (_directoryContainsVideo(
        Directory(path),
        _candidateDirectoryDepth,
        videoExtensions,
        budget,
      )) {
        result.add(path);
      }
    }
    return result;
  }

  static bool _directoryContainsVideo(
    Directory directory,
    int remainingDepth,
    Set<String> videoExtensions,
    List<int> budget,
  ) {
    try {
      if (!directory.existsSync()) return false;
      for (final entity in directory.listSync(followLinks: false)) {
        if (--budget[0] <= 0) return false;
        if (entity is File &&
            videoExtensions.contains(
              p.extension(entity.path).replaceFirst('.', '').toLowerCase(),
            )) {
          return true;
        }
        if (remainingDepth > 0 &&
            entity is Directory &&
            _directoryContainsVideo(
              entity,
              remainingDepth - 1,
              videoExtensions,
              budget,
            )) {
          return true;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.paddingOf(context).top;
    final double headerHeight =
        GlassTokens.headerRowHeight + _headerRowGap + GlassTokens.pillHeight;
    final double headerExtent = statusBarHeight + headerHeight;

    final bool isMobile = MediaQuery.sizeOf(context).width <= 600;

    // ⛔ 顺序必须与 [_tabFolders] 那几个常量、以及下面 TabBarView 的 children
    // 一一对上。手机布局（宽 <= 600）时强制退化为下拉钮（select 布局）；
    // 宽屏时若 7 个段无法完整平铺，同样自适应退化为下拉钮。
    final tabItems = [
      GlassSegmentItem(
        label: slang.t.localMedia.tabFolders,
        icon: const Icon(Icons.folder_outlined),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.browse.pinnedSection,
        icon: const Icon(Icons.push_pin_outlined),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.tabFavoriteVideos,
        icon: const Icon(Icons.star_outline),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.tabAllVideos,
        icon: const Icon(Icons.video_library_outlined),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.tabAllImages,
        icon: const Icon(Icons.photo_library_outlined),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.tabDownloadedVideos,
        icon: const Icon(Icons.download_done_outlined),
      ),
      GlassSegmentItem(
        label: slang.t.localMedia.tabDownloadedGalleries,
        icon: const Icon(Icons.collections_bookmark_outlined),
      ),
    ];

    // 搜索态下系统返回键先收起搜索，再按一次才走通常的返回逻辑（同目录页）。
    return PopScope(
      canPop: !_searchOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !mounted || !_searchOpen) return;
        _closeSearch();
      },
      child: Scaffold(
        body: GlassHeaderOverlay(
          liquid: true,
          headerExtent: headerExtent,
          headerTop: statusBarHeight,
          headerHeight: headerHeight,
          solidExtent: statusBarHeight,
          header: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: GlassTokens.headerRowHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      const IdentityAvatarButton(),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GlassTitlePill(title: slang.t.localMedia.title),
                      ),
                      const SizedBox(width: 8),
                      _buildHeaderActions(context),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: _headerRowGap),
              SizedBox(
                height: GlassTokens.pillHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  // ⛔ 栏目切换 ↔ 搜索框不许硬切。两只胶囊叠在同一格里交叉显隐，
                  // 显隐走 [GlassReveal] 喂给玻璃件的 `materialize`（材质淡入、
                  // 不建 Opacity 层，液态折射不断）；不在场的那只不接手势。排序
                  // 两态都有，放在格子外面常驻；搜索态独有的 ✕ 用
                  // [GlassCapsuleReveal] 让位进出。
                  child: Row(
                    children: [
                      Expanded(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            GlassReveal(
                              visible: !_searchOpen,
                              slideFrom: Offset.zero,
                              builder: (context, m) =>
                                  GlassAdaptiveSegmentedControl(
                                    materialize: m,
                                    selectedIndex: _tabController.index,
                                    progress: _tabController.animation,
                                    dropdownOnly: isMobile,
                                    minVisibleItems: tabItems.length.toDouble(),
                                    onChanged: (index) {
                                      _tabController.animateTo(index);
                                      setState(() {});
                                    },
                                    items: tabItems,
                                  ),
                            ),
                            GlassReveal(
                              visible: _searchOpen,
                              slideFrom: Offset.zero,
                              builder: (context, m) =>
                                  _buildSearchPill(context, materialize: m),
                            ),
                          ],
                        ),
                      ),
                      _buildSortControls(context),
                      GlassCapsuleReveal(
                        visible: _searchOpen,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8),
                          child: GlassButtonGroup(
                            children: [
                              GlassIconButton(
                                icon: const Icon(Icons.close),
                                tooltip: slang.t.localMedia.browse.clearSearch,
                                onPressed: _closeSearch,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          body: TabBarView(
            controller: _tabController,
            physics: const ClampingScrollPhysics(),
            children: [
              _buildResponsiveBody(context, headerExtent),
              _buildPinnedTab(context, headerExtent),
              LocalMediaWall(
                key: _tabKeys[_tabFavoriteVideos],
                kind: LocalMediaItemKind.video,
                favoritedOnly: true,
                order: _favVideoOrder,
                queueTitle: slang.t.localMedia.tabFavoriteVideos,
                headerExtent: headerExtent,
                nameQuery: _query,
              ),
              LocalMediaWall(
                key: _tabKeys[_tabAllVideos],
                kind: LocalMediaItemKind.video,
                onAddSource: _showAddMenu,
                // 「所有」就是字面意思：不限源，已下载的也在里面。它和右边那栏
                // 「下载完成视频」重着一批，这和「精选视频」与它重着是同一种关系
                // ——全集里有子集，不是 bug。⛔ 别再加回排除口径，理由见
                // `LocalMediaWall.sourceId` 的文档。
                order: _allVideoOrder,
                queueTitle: slang.t.localMedia.tabAllVideos,
                headerExtent: headerExtent,
                nameQuery: _query,
              ),
              LocalMediaWall(
                key: _tabKeys[_tabAllImages],
                kind: LocalMediaItemKind.image,
                onAddSource: _showAddMenu,
                order: _allImageOrder,
                queueTitle: slang.t.localMedia.tabAllImages,
                headerExtent: headerExtent,
                nameQuery: _query,
              ),
              LocalMediaWall(
                key: _tabKeys[_tabDownloadedVideos],
                kind: LocalMediaItemKind.video,
                // 内建的「已下载」源就是下载模块同步过来的那些视频（见
                // `DownloadsLibrarySyncService`）——白拿缩略图、时长和观看进度条。
                sourceId: kDownloadsSourceId,
                order: _downloadedVideoOrder,
                queueTitle: slang.t.localMedia.tabDownloadedVideos,
                headerExtent: headerExtent,
                nameQuery: _query,
              ),
              // ⛔ 图库那一栏走的是**下载任务表**，不是本地库：图库压根没同步进去。
              // 完整理由见 [DownloadedGalleryWall] 的类注释。
              DownloadedGalleryWall(
                key: _tabKeys[_tabDownloadedGalleries],
                headerExtent: headerExtent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 顶栏第二行搜索态的那只搜索胶囊（排序与 ✕ 在 build 里，两态共用一行）。
  ///
  /// [materialize]：与栏目切换胶囊交叉显隐时的材质进度（见 build 里那条 ⛔）。
  Widget _buildSearchPill(BuildContext context, {double materialize = 1.0}) {
    final colorScheme = Theme.of(context).colorScheme;
    return GlassSearchPillTapArea(
      focusNode: _searchFocus,
      child: GlassSurface(
        height: GlassTokens.pillHeight,
        borderRadius: BorderRadius.circular(GlassTokens.pillHeight / 2),
        padding: const EdgeInsets.only(left: 12, right: 6),
        liquidTouch: false,
        materialize: materialize,
        child: Row(
          children: [
            Icon(
              Icons.search,
              size: 18,
              // 跟着材质一起淡入淡出（颜色通道，不建图层）。
              color: colorScheme.onSurfaceVariant.withValues(
                alpha: materialize.clamp(0.0, 1.0),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GlassSearchInputField(
                controller: _searchController,
                focusNode: _searchFocus,
                hintText: slang.t.localMedia.browse.searchHint,
                onChanged: () => _onSearchChanged(_searchController.text),
                onSubmitted: (_) => _searchFocus.unfocus(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortControls(BuildContext context) {
    final index = _tabController.index;
    final (order, fields, onChanged) = switch (index) {
      _tabFavoriteVideos => (
        _favVideoOrder,
        _favVideoSortFields,
        (LocalMediaOrder o) {
          setState(() => _favVideoOrder = o);
          _persistOrder(_sortKeyFavVideos, o);
        },
      ),
      _tabAllVideos => (
        _allVideoOrder,
        _videoSortFields,
        (LocalMediaOrder o) {
          setState(() => _allVideoOrder = o);
          _persistOrder(_sortKeyAllVideos, o);
        },
      ),
      _tabAllImages => (
        _allImageOrder,
        _imageSortFields,
        (LocalMediaOrder o) {
          setState(() => _allImageOrder = o);
          _persistOrder(_sortKeyAllImages, o);
        },
      ),
      _tabDownloadedVideos => (
        _downloadedVideoOrder,
        _videoSortFields,
        (LocalMediaOrder o) {
          setState(() => _downloadedVideoOrder = o);
          _persistOrder(_sortKeyDownloadedVideos, o);
        },
      ),
      // 文件目录 / 常用目录 / 下载完成图库这三栏摆的是**容器**不是条目，没有
      // 「按时长排」这回事，整组排序控件让位（`AnimatedSwitcher` 会收进去）。
      //
      // ⛔ 这三个常量在这里**明写**而不是并进下面那条兜底：它们是这张表唯一
      // 会被编译器检查的地方，加一栏忘了接排序时，改常量的人至少要路过这一行。
      _tabFolders ||
      _tabPinned ||
      _tabDownloadedGalleries => (null, null, null),
      _ => (null, null, null),
    };

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SizeTransition(
          sizeFactor: animation,
          axis: Axis.horizontal,
          alignment: Alignment.centerRight,
          child: child,
        ),
      ),
      child: (order != null && fields != null && onChanged != null)
          ? Row(
              key: const ValueKey('sort_controls'),
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: 8),
                LocalSortControls(
                  order: order,
                  fields: fields,
                  onChanged: onChanged,
                ),
              ],
            )
          : const SizedBox.shrink(key: ValueKey('no_sort_controls')),
    );
  }

  Widget _buildHeaderActions(BuildContext context) {
    final t = slang.t.localMedia;
    final removableSources = _sources.where((s) => !s.isBuiltIn).toList();
    return GlassButtonGroup(
      children: [
        GlassIconButton(
          icon: const Icon(Icons.search),
          tooltip: t.searchLibrary,
          onPressed: _searchOpen ? _closeSearch : _openSearch,
        ),
        Builder(
          builder: (anchorContext) => GlassIconButton(
            icon: const Icon(Icons.more_vert),
            opensOverlay: true,
            tooltip: slang.t.common.more,
            onPressed: () async {
              final action = await showGlassMenu<String>(
                anchorContext: anchorContext,
                entries: <GlassMenuEntry>[
                  ..._addOptions(),
                  const GlassMenuSeparator(),
                  if (_rescannableSources.isNotEmpty)
                    GlassMenuOption<String>(
                      value: 'rescanAll',
                      label: t.rescanAll,
                      icon: Icons.refresh,
                    ),
                  if (removableSources.isNotEmpty)
                    GlassMenuOption<String>(
                      value: 'removeFolder',
                      label: t.removeFolder,
                      icon: Icons.remove_circle_outline,
                      destructive: true,
                    ),
                  GlassMenuOption<String>(
                    value: 'clearProgress',
                    label: t.clearProgress,
                    icon: Icons.history_toggle_off,
                  ),
                  if (isFrameInterpSupported)
                    GlassMenuOption<String>(
                      value: 'frameInterpTasks',
                      label: slang.t.frameInterp.title,
                      icon: Icons.slow_motion_video_outlined,
                    ),
                ],
              );
              if (!mounted || !anchorContext.mounted || action == null) return;
              if (action == 'frameInterpTasks') {
                NaviService.navigateToFrameInterpTaskListPage();
              } else if (action == 'removeFolder') {
                unawaited(
                  _handleRemoveFolderAction(anchorContext, removableSources),
                );
              } else if (action == 'clearProgress') {
                unawaited(_clearProgress());
              } else if (action == 'rescanAll') {
                _rescanAll();
              } else {
                _runAddAction(action);
              }
            },
          ),
        ),
      ],
    );
  }

  Future<void> _handleRemoveFolderAction(
    BuildContext anchorContext,
    List<LocalMediaSource> sources,
  ) async {
    if (sources.isEmpty) return;
    if (sources.length == 1) {
      await _remove(sources.first);
      return;
    }
    if (!anchorContext.mounted) return;
    final chosen = await showGlassMenu<LocalMediaSource>(
      anchorContext: anchorContext,
      entries: [
        GlassMenuSectionHeader(slang.t.localMedia.removeFolderSelectTitle),
        for (final source in sources)
          GlassMenuOption<LocalMediaSource>(
            value: source,
            label: source.displayName,
            description: LocalSourceCardWidget.subtitleOf(source),
            icon: LocalSourceCardWidget.iconOf(source),
          ),
      ],
    );
    if (!mounted || chosen == null) return;
    await _remove(chosen);
  }

  Widget _buildResponsiveBody(BuildContext context, double headerExtent) {
    final candidates = _candidatePaths();
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth - 32;
        return RefreshIndicator(
          displacement: headerExtent,
          onRefresh: () async {
            await _syncDownloads();
            _reloadSources();
            _reloadPinnedFolders();
          },
          child: _sources.isEmpty
              ? _buildEmpty(context, candidates, headerExtent)
              : _buildContentList(
                  context,
                  headerExtent,
                  availableWidth,
                  candidates,
                ),
        );
      },
    );
  }

  Widget _buildContentList(
    BuildContext context,
    double headerExtent,
    double availableWidth,
    List<String> candidates,
  ) {
    if (candidates.isNotEmpty) _lastSuggestions = candidates;
    return CustomScrollView(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: <Widget>[
        SliverToBoxAdapter(child: SizedBox(height: headerExtent + 12)),
        // ⛔ 权限横幅与建议条都是 sliver 常驻、有无交给 [LocalRevealBox]：从系统
        // 设置开了权限回来、点掉建议条，那一下不许硬切。
        //
        // ⚠️ 这两块是 Material 的横幅 / 卡片里嵌着玻璃按钮，没法逐件走颜色通道，
        // 只能整块走透明度：过渡那 200ms 里玻璃折射会断，停稳后（α=1）
        // [SettledOpacity] 不推层、一切照常（同 [GlassCapsuleReveal] 的做法）。
        SliverToBoxAdapter(
          child: LocalRevealBox(
            visible: _permissionDenied,
            builder: (context, m) => SettledOpacity(
              opacity: m,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: _permissionBanner(context),
              ),
            ),
          ),
        ),
        if (GetPlatform.isIOS)
          SliverToBoxAdapter(child: _iosManualScanNoticeWidget(context)),
        SliverToBoxAdapter(
          child: LocalRevealBox(
            visible: candidates.isNotEmpty,
            // 退场途中画最后一次非空的那份（此刻的列表已经空了）。
            builder: (context, m) => SettledOpacity(
              opacity: m,
              child: _suggestionStrip(
                context,
                candidates.isNotEmpty ? candidates : _lastSuggestions,
              ),
            ),
          ),
        ),
        // ⛔ 这里原先顶着「常用目录」那一块。2026-09-11 按用户要求搬去了自己的
        // 栏目（见 [_buildPinnedTab]）：置顶几个之后它会把真正的来源网格整个挤到
        // 屏幕外面，而来源才是这一栏的主体。别再加回来。
        _sectionHeader(slang.t.localMedia.browse.sourcesSection),
        _buildSourcesSection(context, availableWidth),
        SliverToBoxAdapter(
          child: SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
        ),
      ],
    );
  }

  Widget _sectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: Text(title, style: Theme.of(context).textTheme.titleSmall),
      ),
    );
  }

  /// 「常用目录」那一栏：用户置顶过的那几个目录，一格一张夹子卡。
  ///
  /// ⛔ 这一栏与「文件目录」栏读的是**同一份**状态（[_pinnedFolders] /
  /// [_pinnedFolderRows]，由 [_reloadPinnedFolders] 一次查完）。别在这里另起一套
  /// 查询：置顶目录的封面是扫描器回填的，跨栏两份数据会立刻开始说不一样的话。
  Widget _buildPinnedTab(BuildContext context, double headerExtent) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth - 32;
        return RefreshIndicator(
          displacement: headerExtent,
          onRefresh: () async => _reloadPinnedFolders(),
          child: CustomScrollView(
            controller: _pinnedScrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: <Widget>[
              SliverToBoxAdapter(child: SizedBox(height: headerExtent + 12)),
              if (_pinnedFolders.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  // 空态挂上来时淡入（取消了最后一个常用），不是啪一下换屏。
                  child: GlassReveal(
                    visible: true,
                    slideFrom: const Offset(0, 0.04),
                    builder: (context, m) => SettledOpacity(
                      opacity: m.clamp(0.0, 1.0),
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.push_pin_outlined,
                                size: 64,
                                color: Theme.of(context).colorScheme.outline,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                slang.t.localMedia.browse.emptyPinned,
                                textAlign: TextAlign.center,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              else
                _buildPinnedSection(context, availableWidth),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.paddingOf(context).bottom + 24,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPinnedSection(BuildContext context, double availableWidth) {
    // ⚠️ 这里的 260 必须与来源网格的一致：两个区块紧挨着上下排，格宽一差，
    // 卡片边界就错开成两套竖线，一眼就看得出没对齐。
    final metrics = LocalGridMetrics.resolve(
      availableWidth: availableWidth,
      maxCellWidth: 260,
    );
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: metrics.delegate(
          LocalFolderCardWidget.extentFor(context, metrics.cellWidth),
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final pinned = _pinnedFolders[index];
          final folder =
              _pinnedFolderRows[_pinKey(pinned.sourceId, pinned.relPath)] ??
              LocalMediaFolder(
                id: LocalMediaFolder.buildId(pinned.sourceId, pinned.relPath),
                sourceId: pinned.sourceId,
                relPath: pinned.relPath,
                name: pinned.displayName,
                sortName: pinned.displayName.toLowerCase(),
                missing: true,
              );
          return Builder(
            builder: (cardContext) => LocalFolderCardWidget(
              folder: folder,
              pinned: true,
              hidden: _hiddenPinKeys.contains(
                _pinKey(pinned.sourceId, pinned.relPath),
              ),
              onOpen: () {
                appRouter.push(
                  LocalFolderRoute.location(
                    sourceId: pinned.sourceId,
                    relPath: pinned.relPath,
                  ),
                );
              },
              onMenu: (ctx) => showLocalFolderMenu(
                anchorContext: ctx,
                actions: LocalFolderActions(
                  sourceId: pinned.sourceId,
                  relPath: pinned.relPath,
                  folderPath: folder.folderPath,
                  pinned: true,
                  coverPinned: folder.coverPinned,
                  hidden: _hiddenPinKeys.contains(
                    _pinKey(pinned.sourceId, pinned.relPath),
                  ),
                  displayName: pinned.displayName,
                  // ⛔ 与「文件目录」里同一个目录的卡片必须是**同一张菜单**：从
                  // 常用目录进和从文件目录进看到的能力不一样，正是用户说的"内外
                  // 没对齐"那个毛病的另一半。
                  canRescan: true,
                  onRemove: pinned.relPath.isEmpty
                      ? () async {
                          final source = _repository.getSource(pinned.sourceId);
                          if (source != null && !source.isBuiltIn) {
                            await _remove(source);
                          }
                        }
                      : null,
                  onChanged: () {
                    if (!mounted) return;
                    _reloadPinnedFolders();
                    _reloadSources();
                  },
                ),
              ),
            ),
          );
        }, childCount: _pinnedFolders.length),
      ),
    );
  }

  Widget _buildSourcesSection(BuildContext context, double availableWidth) {
    final metrics = LocalGridMetrics.resolve(
      availableWidth: availableWidth,
      maxCellWidth: 260,
    );
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: metrics.delegate(
          LocalSourceCardWidget.extentFor(context, metrics.cellWidth),
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          if (index == _sources.length) {
            return Builder(
              builder: (cardContext) => LocalAddSourceCard(
                enabled: !_addingSource,
                onTap: () => _showAddMenu(cardContext),
              ),
            );
          }
          final source = _sources[index];
          final stats = _sourceStats[source.id];
          return LocalSourceCardWidget(
            source: source,
            // 来源根也能设为常用（见 [_openSourceMenu]），设了就得在卡片上看得见。
            pinned: _pinnedKeys.contains(_pinKey(source.id, '')),
            coverPath: stats?.cover,
            childFolderCount: source.isBuiltIn
                ? _downloadedGalleryCount
                : (stats?.folders ?? 0),
            // NAS 只收录打开过的层：没列到东西不等于空。
            probed: !source.isRemote,
            videoCount: stats?.videos ?? 0,
            imageCount: stats?.images ?? 0,
            scanning: _scanningSourceId == source.id,
            queued:
                Get.isRegistered<LocalMediaScanService>() &&
                LocalMediaScanService.to.queuedSourceIds.contains(source.id),
            onOpen: () =>
                appRouter.push(LocalFolderRoute.location(sourceId: source.id)),
            onMenu: (anchorContext) => _openSourceMenu(anchorContext, source),
          );
        }, childCount: _sources.length + 1),
      ),
    );
  }

  /// 「添加文件夹 / 扫描设备视频」这一组动作。
  ///
  /// ⛔ 走 [GlassButtonGroup] + [GlassTextActionButton]，不要用裸的
  /// `OutlinedButton` / `FilledButton`——`glass_style_guard_test.dart` 有条
  /// 只降不升的棘轮盯着，新文件里出现裸 Material 按钮就是红的。
  ///
  /// 只剩空态在用：有来源时，添加动作是来源网格末尾那一格 [LocalAddSourceCard]，
  /// 不再是悬在列表底下的一排按钮。
  Widget _buildAddActions(BuildContext context) {
    final t = slang.t.localMedia;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.center,
        child: GlassButtonGroup(
          children: [
            GlassTextActionButton(
              label: t.addFolder,
              emphasized: true,
              onPressed: _addingSource ? null : _addSource,
            ),
            if (_canScanDeviceVideos)
              GlassTextActionButton(
                label: t.addDeviceVideos,
                onPressed: _addingSource ? null : _addMediaStoreSource,
              ),
            GlassTextActionButton(
              label: t.webdav.addNas,
              onPressed: _addingSource ? null : _addNasSource,
            ),
          ],
        ),
      ),
    );
  }

  /// 「这些目录里有视频，要不要加」：来源网格上方一条可关掉的提示。
  ///
  /// 以前建议只长在空态里，而只要下载过东西空态就不会出现（「已下载」是内建源）
  /// ——对这个应用的大多数用户，建议从来没露过面。首次上手最短的那条路就这么丢了。
  Widget _suggestionStrip(BuildContext context, List<String> candidates) {
    final theme = Theme.of(context);
    final t = slang.t.localMedia;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      t.suggestedFolders,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  GlassIconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: slang.t.common.close,
                    onPressed: _dismissSuggestions,
                  ),
                ],
              ),
              for (final path in candidates)
                ListTile(
                  dense: true,
                  contentPadding: const EdgeInsets.only(left: 28),
                  title: Text(p.basename(path)),
                  subtitle: Text(
                    path,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: GlassIconButton(
                    tooltip: t.addFolder,
                    onPressed: _addingSource ? null : () => _addSource(path),
                    icon: const Icon(Icons.add_rounded),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iosManualScanNoticeWidget(BuildContext context) {
    final t = slang.t.localMedia;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Card(
        margin: EdgeInsets.zero,
        color: Theme.of(
          context,
        ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline,
                size: 18,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  t.iosManualRescanNotice,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              if (_rescannableSources.isNotEmpty) ...[
                const SizedBox(width: 8),
                GlassButtonGroup(
                  children: [
                    GlassTextActionButton(
                      label: t.rescanAll,
                      emphasized: true,
                      onPressed: _rescanAll,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _permissionBanner(BuildContext context) {
    final t = slang.t.localMedia;
    return MaterialBanner(
      content: Text(t.permissionDenied),
      leading: const Icon(Icons.lock_outline),
      actions: <Widget>[
        GlassButtonGroup(
          children: [
            GlassTextActionButton(
              label: t.openSettings,
              emphasized: true,
              onPressed: _openPermissionSettings,
            ),
          ],
        ),
      ],
    );
  }

  /// 权限被拒之后的出路：直接去系统设置页。以前横幅上写「点这里开启」，文字却点
  /// 不动，唯一的按钮叫「添加文件夹」——被永久拒绝时它什么也弹不出来。
  Future<void> _openPermissionSettings() async {
    if (!Get.isRegistered<PermissionService>()) return;
    await Get.find<PermissionService>().openSettings();
  }

  Widget _buildEmpty(
    BuildContext context,
    List<String> candidates,
    double headerExtent,
  ) {
    final t = slang.t.localMedia;
    return ListView(
      controller: _scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        28,
        headerExtent + 24,
        28,
        MediaQuery.of(context).padding.bottom + 32,
      ),
      children: <Widget>[
        Icon(
          Icons.folder_open_outlined,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 18),
        Text(
          t.emptyTitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        Text(
          t.emptyPrivacyNote,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        if (GetPlatform.isIOS) ...[
          const SizedBox(height: 8),
          Text(
            t.iosManualRescanNotice,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
          ),
        ],
        if (_permissionDenied) ...[
          const SizedBox(height: 18),
          _permissionBanner(context),
        ],
        if (candidates.isNotEmpty) ...[
          const SizedBox(height: 28),
          Text(
            t.suggestedFolders,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          for (final path in candidates)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.video_library_outlined),
              title: Text(p.basename(path)),
              subtitle: Text(
                path,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: IconButton(
                tooltip: t.addFolder,
                onPressed: _addingSource ? null : () => _addSource(path),
                icon: const Icon(Icons.add_circle_outline),
              ),
            ),
        ],
        const SizedBox(height: 18),
        _buildAddActions(context),
      ],
    );
  }
}
