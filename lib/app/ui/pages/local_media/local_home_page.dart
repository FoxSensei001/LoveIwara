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

part 'local_home_page_sources.dart';
part 'local_home_page_sections.dart';
part 'local_home_page_data.dart';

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
  /// 给拆到 part 文件里的扩展用：`setState` 是受保护成员，扩展里不能直接调。
  void _update(VoidCallback fn) => setState(fn);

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
}
