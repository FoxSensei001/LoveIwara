import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/models/local_media/local_media_folder.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/models/playback_queue.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/app/services/local_media_scan_service.dart';
import 'package:i_iwara/app/services/permission_service.dart';
import 'package:i_iwara/app/services/playback_queue_service.dart';
import 'package:i_iwara/app/services/webdav/webdav_service.dart';
import 'package:i_iwara/app/ui/pages/local_media/local_folder_route.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/downloaded_gallery_card.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_card.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_empty_hint.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_menu.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_item_missing_dialog.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_grid_metrics.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_image_viewer.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_item_card.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_item_menu.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_wall.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_remote_state_banner.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_sort_controls.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_adaptive_segmented_control.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_header_overlay.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_search_input_field.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_segmented_control.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_morph.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_title_pill.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/settled_opacity.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/rx_ever.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

part 'local_folder_browse_page_data.dart';
part 'local_folder_browse_page_actions.dart';
part 'local_folder_browse_page_chrome.dart';

/// 本地媒体库的目录浏览页。
///
/// # 地址口径
///
/// 这一页的地址口径是 `(sourceId, relPath)`，见 [LocalFolderRoute]。
/// 目录在媒体库树结构中由源 ID 与相对路径唯一确定，相对路径通过 query 参数传递，
/// 规避路径中的 `/` 干扰路由段匹配。
///
/// # 退化分支 (`_folder == null`)
///
/// 当根据 `(sourceId, relPath)` 查不到对应目录时（例如「已下载」和「设备视频」这两种
/// 来源没有物理目录树：前者下载路径不固定、没有稳定根路径，后者是系统的媒体库索引而非
/// 真实文件系统），页面退化成「整个来源的扁平列表」展示。此时子目录列表为空，条目查询
/// 不传 `folderPath`，标题直接取该来源的名称。
///
/// # 为什么不接项目的传统分页契约
///
/// 项目通用的分页流通常基于 `ExtendedLoadingMoreBase` 并绑定全量页码，但在文件管理器
/// 语义中传统翻页交互并不贴切；且单个物理目录内的文件数量天然有界，因此这里采用轻量的
/// 双段顺序游标增量加载（先翻完视频再翻图片）。
/// 这一页此刻在看哪一类东西。
///
/// # 为什么需要它
///
/// 一个真实的 `Download` 目录里同时躺着几百个子文件夹、几百个视频和上千张图片。
/// 原先这一页把四个区块**首尾相接**地排成一条长列表，于是「我想看这层的视频」
/// 要先滚过两百个文件夹卡片——而那两百个卡片是用户此刻完全不关心的东西。
///
/// 现在 [all] 是**预览**：每个区块最多铺 [_LocalFolderBrowsePageState._previewRows]
/// 行，剩下的折成一条「查看全部 N 个」，点下去就是切到这里的某一档，那一档才是
/// 完整的、可无限翻页的列表。
enum _BrowseFilter { all, folders, videos, images, galleries }

class LocalFolderBrowsePage extends StatefulWidget {
  const LocalFolderBrowsePage({
    super.key,
    required this.sourceId,
    this.relPath = '',
  });

  final String sourceId;
  final String relPath;

  @override
  State<LocalFolderBrowsePage> createState() => _LocalFolderBrowsePageState();
}

class _LocalFolderBrowsePageState extends State<LocalFolderBrowsePage>
    with SingleTickerProviderStateMixin {
  /// 给拆到 part 文件里的扩展用：`setState` 是受保护成员，扩展里不能直接调。
  void _update(VoidCallback fn) => setState(fn);

  final LocalMediaRepository _repo = LocalMediaRepository();
  final ScrollController _scrollController = ScrollController();

  LocalMediaSource? _source;
  LocalMediaFolder? _folder;
  List<LocalMediaFolder> _breadcrumb = const <LocalMediaFolder>[];
  List<LocalMediaFolder> _children = const <LocalMediaFolder>[];
  bool _isPinned = false;

  List<DownloadedGalleryRow> _galleries = const <DownloadedGalleryRow>[];
  List<DownloadedGalleryRow> _visibleGalleries = const <DownloadedGalleryRow>[];
  int _galleryGeneration = 0;

  // ── 类型筛选 + 目录内搜索 ────────────────────────────────────────────────
  _BrowseFilter _filter = _BrowseFilter.all;

  /// 已经**生效**的关键词（去抖之后的），空串＝没在搜。
  ///
  /// ⛔ 不要直接读 [_searchController].text：每敲一个字都重查一次库，而这一层
  /// 可能有上千条——sqlite3 在主 isolate 上是同步的，逐字重查就是逐字掉帧。
  String _query = '';
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  Timer? _searchDebounce;

  /// 搜索框是否展开。展开时它顶掉筛选胶囊那一行——两样东西都塞进去，窄屏上
  /// 输入框只剩三个字宽。
  bool _searchOpen = false;

  /// 这一层各类东西的总数。**不带搜索词**，只用来决定筛选胶囊上出现哪几段：
  /// 跟着搜索词变的话，用户每敲一个字胶囊就少一段、整行宽度跟着抖。
  int _videoTotal = 0;
  int _imageTotal = 0;

  /// 当前口径（含搜索词）下的条数，用于段标签与「查看全部 N 个」。
  int _videoCount = 0;
  int _imageCount = 0;

  bool get _showsDownloadedGalleries =>
      widget.sourceId == kDownloadsSourceId && widget.relPath.isEmpty;

  /// 已置顶目录的 `sourceId\u0000relPath` 集合，[_loadInitialData] 与每次
  /// 置顶/取消置顶后重算一次。
  ///
  /// ⛔ 不要在 itemBuilder 里调 `isPinned()`：那是一次真的 sqlite 查询，而
  /// sqlite3 在主 isolate 上是同步的——五十个子目录卡在滚动中反复 build，
  /// 就是每帧几十次同步查询，直接卡在光栅线程前面。
  Set<String> _pinnedKeys = const <String>{};

  static String _pinKey(String sourceId, String relPath) =>
      '$sourceId\u0000$relPath';

  void _reloadPinnedKeys() {
    _pinnedKeys = <String>{
      for (final pinned in _repo.getPinnedFolders())
        _pinKey(pinned.sourceId, pinned.relPath),
    };
    _isPinned = _pinnedKeys.contains(_pinKey(widget.sourceId, widget.relPath));
  }

  /// 这个源里被隐藏的相对路径。开着「显示隐藏的文件夹」时靠它把卡片画成半透明。
  ///
  /// ⛔ 同 [_pinnedKeys]：一次查完存着，别在 itemBuilder 里现问库——sqlite3 在主
  /// isolate 上是同步的，几十张卡在滚动中反复 build 就是每帧几十次同步查询。
  Set<String> _hiddenRelPaths = const <String>{};

  /// 脚下这一层自己是不是被隐藏的（顶栏 ⋮ 要据此显示「取消隐藏」）。
  bool _isHidden = false;

  /// 「显示隐藏的文件夹」开着没有。菜单里那一条切它，见 [LocalFolderActions]。
  bool get _showHidden => LocalFolderActions.showHiddenFolders;

  // ── 分页 ────────────────────────────────────────────────────────────────
  //
  // ⛔ 这里曾经是「先把视频翻完再翻图片」的**双段顺序游标**。它和类型筛选天生
  // 不兼容：一个有 500 个视频的目录，图片那一段永远轮不到加载，于是「全部」视图
  // 里的图片区块恒为空——而它下面明明写着「1243 张」。
  //
  // 现在游标只属于**当前正在看的那一类**：
  //   - [_BrowseFilter.videos] / [_BrowseFilter.images] ＝ 真分页，滚到底加载下一页；
  //   - [_BrowseFilter.all] ＝ 两类各读一小撮当预览（[_previewLoadCap]），不翻页；
  //   - 文件夹 / 图库两类本来就一次性全在内存里，没有游标可言。
  int _cursorOffset = 0;
  bool _exhausted = false;
  bool _loading = false;
  final List<LocalMediaItem> _videos = <LocalMediaItem>[];
  final List<LocalMediaItem> _images = <LocalMediaItem>[];
  static const int _pageSize = 120;

  /// 「全部」视图下每类最多读这么多条。
  ///
  /// 画的时候还会按实际列数裁到 [_previewRows] 行；多读一点是给宽屏留的余量
  /// （桌面横屏能排到七八列，读 12 条就凑不满两行了）。
  static const int _previewLoadCap = 24;

  /// 「全部」视图下每个区块铺几行。两行足够看出"这层大概有些什么"，又不至于
  /// 把下一个区块顶出屏幕——一屏之内看得见第二个区块的标题，用户才知道还有别的。
  static const int _previewRows = 2;

  LocalMediaOrder _order = _defaultOrder;

  /// 搜索范围是不是「含子文件夹」。只在搜索时生效：不搜的时候这一页永远只
  /// 列这一层（目录树的本分），搜的时候用户要找的往往就在下面几层。
  /// 开关在结果上方的范围栏里，见 [_buildSearchScopeBar]。
  bool _searchSubfolders = false;

  bool get _searchingSubtree =>
      _searchSubfolders && _query.isNotEmpty && _folder != null;

  // ⛔ 这一页只有一种密度，别再加「网格 / 列表」切换。
  //
  // 加过，当天就删了：两档的差别只是"卡片大一点还是小一点"，没有哪一档能做到
  // 另一档做不到的事——而它换来的是每个区块两条渲染分支、一个每进一层子目录
  // 就复位的页面状态，以及顶栏一枚常年占位的钮。用户的原话是「鸡肋」。
  // 真要控制密度，那是**全局**的事（设置里的列数/断点，`MediaLayoutUtils`
  // 已经在读），不是每一页各挂一枚钮。

  /// 正在扫这一层。只驱动加载态，内容始终直接读库。
  bool _scanning = false;

  /// 这一页自己发出去的那一轮扫描还没回来。
  ///
  /// ⛔ 与 [_scanning] 不是一回事：那个是给界面看的（转圈 + 挡住没探过的子目录），
  /// 这个是重入闸门。`scanFolder` 撞上别的扫描时最长要排队等 20 秒，期间
  /// initState / didUpdateWidget / 下拉刷新都能再叫一次；两次重叠时先结束的
  /// 那一次会把 `_scanning` 清 false 并 `_reloadFromDb()`，而另一轮还在跑——
  /// 用户看到的是「转完了，可目录是空的」。
  ///
  /// ⛔ 记的是**正在扫哪一层**（`sourceId\u0000relPath`），不是一个布尔：同一个
  /// State 会被 [didUpdateWidget] 换到另一层去，那时旧那一轮还在飞——布尔闸门会把
  /// 新那一层的扫描当成重入拦掉，旧那一轮收尾时还会替新那一层清掉转圈、重载。
  /// null ＝ 没有在飞的。
  String? _scanInFlightKey;

  /// 扫描落批时刷新页面的订阅。
  ///
  /// ⛔ 必须去抖：扫描器每落一批（300 条）就 `notifyChanged()` 一次，一个大目录
  /// 能发出几十上百次，逐次整页 setState 正好压在扫描本来就吃紧的主 isolate 上。
  /// 同 `local_home_page.dart` 里那条的理由。
  ///
  /// ⛔ 但不用 GetX 的 `debounce` / `ever`：它们走 Rx 的 stream，「订阅 → 取消 →
  /// 再订阅」之后永久失聪（见 `lib/utils/rx_ever.dart`）。挂 [rxEver]，去抖用
  /// 下面两只 Timer 自己做，dispose 时一并取消。
  Worker? _repoWorker;
  Worker? _folderWorker;
  Timer? _repoDebounce;
  Timer? _folderDebounce;
  static const Duration _signalDebounce = Duration(milliseconds: 400);

  /// 最近一次该挂 NAS 状态横幅时的源，供横幅**退场动画**那 200ms 画旧内容用
  /// （见 build 里那条横幅）。
  LocalMediaSource? _lastBannerSource;

  @override
  void initState() {
    super.initState();
    _order = _restoreOrder();
    _loadInitialData();
    _loadItems();
    // 进页那一刻就已够格（计数是同步读库拿到的）：随页面路由一起进场，不再
    // 单独放一遍出场动画。只有「加载了一会儿才够格」的那一下才要动画。
    if (_toolRowLatched) _toolRowReveal.value = 1;
    _scrollController.addListener(_onScroll);
    _repoWorker = rxEver<int>(LocalMediaRepository.changeRevision, (_) {
      _repoDebounce?.cancel();
      _repoDebounce = Timer(_signalDebounce, () {
        if (mounted) _reloadFromDb();
      });
    });
    // ⛔ 目录行的变化（封面回填、pin）走**另一条**信号，而且只重读目录那一半。
    // 走 [_reloadFromDb] 的话，用户滚到半截时后台给某个视频生成了缩略图、顺手
    // 回填了目录封面，这一页的条目列表就被清空重拉、当场弹回顶部——为一张目录
    // 卡片的封面付这个代价荒谬。[_loadInitialData] 不碰条目列表。
    //
    // ⛔ 面包屑也不在这里重算（它只随 relPath 变，见 [_loadBreadcrumb]），
    // 已下载图库更不在这里重拉（那是 500 个任务的一次读库 + 解析，见
    // [_loadDownloadedGalleries]）。
    _folderWorker = rxEver<int>(LocalMediaRepository.folderRevision, (_) {
      _folderDebounce?.cancel();
      _folderDebounce = Timer(_signalDebounce, () {
        if (!mounted) return;
        setState(() {
          _loadFolderData();
          // 唯一的例外：这一层第一次进来时库里还没有目录行，面包屑是空的——
          // 扫描把行写进来之后得补一次，否则位置菜单一直打不开。
          if (_breadcrumb.isEmpty) _loadBreadcrumb();
        });
      });
    });
    unawaited(_loadDownloadedGalleries());
    unawaited(_scanThisFolder());
  }

  @override
  void didUpdateWidget(covariant LocalFolderBrowsePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.sourceId != widget.sourceId ||
        oldWidget.relPath != widget.relPath) {
      // 旧那一层的扫描可能还在排队：撤掉（还没开跑的才撤得动），别让用户已经
      // 离开的那一层占着队列、挡在新这一层前面。
      _dropQueuedScan(oldWidget.sourceId, oldWidget.relPath);
      // 旧那一层的扫描可能还在飞：放掉它的闸门与转圈，它收尾时认出 key 对不上，
      // 不会再动这一层的状态（见 [_scanInFlightKey]）。
      _scanInFlightKey = null;
      _scanning = false;
      // 换了一层目录：筛选与搜索都是"对这一层"说的话，跟着一起清。
      // ⛔ 不清的话，从一个全是视频的目录点进一个全是图片的子目录，用户会撞上
      // 一屏「没有内容」——而筛选胶囊上那一段"视频"此刻连出现的理由都没有。
      _filter = _BrowseFilter.all;
      // 上一层读条目时的口径，对这一层不作数；不清的话下面 [_loadInitialData]
      // 会拿它和新一层的构成比，平白先按半截数据重读一次条目。
      _loadedFilter = null;
      _toolRowLatched = false;
      _toolRowReveal.reverse();
      // ⛔ 计数必须跟着清零。[_loadInitialData] 会在 [_loadItems] **之前**跑
      // `_recomputeVisibleChildren` → `_updateToolRowLatch`，那一刻这几个数还是
      // **上一层**的；不清的话，从一个有上千条的目录点进一个空目录，那一行筛选/
      // 搜索会凭着上一层的数字当场上闩，而它的高度算在 headerExtent 里。
      _videoTotal = 0;
      _imageTotal = 0;
      _videoCount = 0;
      _imageCount = 0;
      _galleries = const <DownloadedGalleryRow>[];
      _visibleGalleries = const <DownloadedGalleryRow>[];
      _clearSearch(rebuild: false);
      _loadInitialData();
      _loadItems();
      unawaited(_loadDownloadedGalleries());
      unawaited(_scanThisFolder());
      _syncRegistration();
    }
  }

  /// 这一页在 [_LiveBrowsePages] 里登记的 (键, 路由)。
  (String, ModalRoute<Object?>)? _registration;

  /// 登记「这一层开在哪个路由上」。路由只有在 [didChangeDependencies] 里才拿得到；
  /// 同一页换层（[didUpdateWidget]）时键变了，要重登。
  void _syncRegistration() {
    final route = ModalRoute.of(context);
    final key = _LiveBrowsePages.keyOf(widget.sourceId, widget.relPath);
    final current = _registration;
    if (current != null && current.$1 == key && current.$2 == route) return;
    if (current != null) _LiveBrowsePages.remove(current.$1, current.$2);
    _registration = null;
    if (route == null) return;
    _LiveBrowsePages.add(key, route);
    _registration = (key, route);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncRegistration();
  }

  /// 这一页离开 (sourceId, relPath) 那一层时，把那一层**还在排队、没开跑**的
  /// 目录扫描撤掉。
  ///
  /// ⛔ 不撤的话，用户一路点进再退出十几层，每层进页时叫的那一次扫描都排在
  /// FIFO 队列里，真正停下来看的那一层要等前面那十几层全扫完。
  ///
  /// 两种情形不撤：这一页根本没叫过（[_scanInFlightKey] 是空的）；同一层还开在
  /// 栈里别的页上——重复请求合流在同一项上，撤了那一页等的也一起没了。
  void _dropQueuedScan(String sourceId, String relPath) {
    if (_scanInFlightKey == null) return;
    if (!Get.isRegistered<LocalMediaScanService>()) return;
    if (_LiveBrowsePages.isOpenElsewhere(
      sourceId,
      relPath,
      except: _registration?.$2,
    )) {
      return;
    }
    LocalMediaScanService.to.dropQueuedFolderScan(
      sourceId: sourceId,
      relPath: relPath,
    );
  }

  @override
  void dispose() {
    final registration = _registration;
    if (registration != null) {
      _LiveBrowsePages.remove(registration.$1, registration.$2);
    }
    _dropQueuedScan(widget.sourceId, widget.relPath);
    _repoDebounce?.cancel();
    _folderDebounce?.cancel();
    _repoWorker?.dispose();
    _folderWorker?.dispose();
    _searchDebounce?.cancel();
    _searchController.dispose();
    _searchFocus.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _toolRowReveal.dispose();
    super.dispose();
  }

  /// 进到这一层就把它**重新列一遍**。
  ///
  /// 这是本地库唯一的"自动刷新"通道，也是它存在的主要理由：目录源不会自己重扫，
  /// 用户在应用里下完一套图库、或者从 PC 拷了一批文件进来，全靠"再点进来看一眼"
  /// 这一下把新东西收进库。扫的只有这一层 + 每个子目录浅探一层，代价有界。
  Future<void> _scanThisFolder() async {
    final source = _source;
    if (source == null) return;
    // 「已下载」没有目录树可走（从下载任务同步），对它叫目录扫描是空转。
    // 「设备视频」同样没有目录树，但它有自己的刷新：重查一遍系统媒体索引。
    // ⛔ 以前它也在这里直接 return——这个源除了变更观察器（只在进程活着时收得到）
    // 之外**没有任何刷新通道**，库里那份一旦被冲空（见 `_scanMediaStoreSource`
    // 的权限闸门），点进来就永远是空的。
    final isMediaStore = source.kind == LocalMediaSourceKind.mediastore;
    if (!isMediaStore &&
        source.kind != LocalMediaSourceKind.directory &&
        source.kind != LocalMediaSourceKind.bookmark &&
        source.kind != LocalMediaSourceKind.webdav) {
      return;
    }
    if (!Get.isRegistered<LocalMediaScanService>()) return;
    final relPath = widget.relPath;
    final key = _pinKey(source.id, relPath);
    if (_scanInFlightKey == key) {
      LogUtils.i('本页已有一轮目录扫描在跑，忽略本次', 'LocalFolderBrowsePage');
      return;
    }
    _scanInFlightKey = key;
    if (mounted) {
      setState(() {
        _scanning = true;
        _recomputeVisibleChildren();
      });
    }
    try {
      if (isMediaStore) {
        await LocalMediaScanService.to.scanSource(source);
      } else {
        await LocalMediaScanService.to.scanFolder(
          source: source,
          relPath: relPath,
        );
      }
    } catch (e) {
      LogUtils.w('目录级扫描失败: $e', 'LocalFolderBrowsePage');
    } finally {
      // 页面在扫描期间被换到了别的层：这一轮的结果不属于现在这一层，什么都不动。
      final stillOurs = _scanInFlightKey == key;
      if (stillOurs) _scanInFlightKey = null;
      if (mounted && stillOurs) {
        setState(() {
          _scanning = false;
          _recomputeVisibleChildren();
        });
        _reloadFromDb();
      }
    }
  }

  /// 这一屏该画的子目录。
  ///
  /// # ⛔ 扫描进行中要把「还没探过」的挡掉
  ///
  /// `childFolders` 会放行 `probed_at IS NULL` 的行（不知道里面有什么，先显示着），
  /// 这在静态时是对的。但扫描**进行中**它就是灾难：`Download` 底下两千多个空目录
  /// 的行是先落库、最后才统一标探过的，中间那十几秒用户看到的正是一整屏灰块，
  /// 每张还写着「这个文件夹是空的」——我们其实还不知道，卡片却在下结论。
  ///
  /// 扫这一层的时候只画已经有结论的，剩下的等扫完一次性出来。第一次进来因此是
  /// 转圈 + 「正在读取这个文件夹…」，正是该有的样子。
  /// ⛔ 存成字段而不是 getter：build 里要读它六七次，扫 `Download` 那种目录时
  /// `_children` 有两千多条——每帧过六七遍是白烧的。它只在 [_children] 或
  /// [_scanning] 变化时重算。
  List<LocalMediaFolder> _visibleChildren = const <LocalMediaFolder>[];

  /// 挡掉"还没探过"之后、**搜索之前**的那一批。筛选胶囊上"文件夹 N"里的 N 读它
  /// ——见 [_videoTotal] 那条同样的理由。
  List<LocalMediaFolder> _probedChildren = const <LocalMediaFolder>[];

  /// [_loadItems] 上一次是按哪一档读的。与 [_effectiveFilter] 对不上＝这一层的构成
  /// 变了（多出/少了一类），条目得按新口径重读，见 [_recomputeVisibleChildren]。
  _BrowseFilter? _loadedFilter;

  static void _replace(List<LocalMediaItem> target, List<LocalMediaItem> next) {
    target
      ..clear()
      ..addAll(next);
  }

  /// 换一档筛选：列表整只换人，所以回到顶上。
  ///
  /// ⛔ 不回顶的话，从"文件夹（218 个，滚到第 180 个）"切到"视频（只有 6 个）"，
  /// 新列表撑不出那么长的滚动区，位置被夹到底部——用户看到的是一片空白，以为
  /// 这一档什么都没有。
  void _switchFilter(_BrowseFilter next) {
    if (_filter == next) return;
    setState(() {
      _filter = next;
      _loadItems();
    });
    _resetScroll();
  }

  /// 列表整只换过人之后回到顶上。
  ///
  /// ⛔ **凡是会让列表变短的路径都得叫它**，不只是换筛选：换排序、搜索词生效、
  /// 清空搜索，三条都会把已经翻出来的几百条缩回第一页（[_loadItems] 不带
  /// `keepLoaded` 时只读 [_pageSize] 条）。不回顶的话 `maxScrollExtent` 塌下来，
  /// `ScrollPosition` 会把位置夹到新列表的**末尾**——用户换了个排序，视图直接落在
  /// 一堆毫不相干的内容的最后一行上。
  void _resetScroll() {
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  // ── 目录内搜索 ──────────────────────────────────────────────────────────

  void _onSearchChanged() {
    _searchDebounce?.cancel();
    // 260ms：比连续打字的间隔长，比"停手了"的感知阈值短。⛔ 别去掉去抖，理由
    // 见 [_query] 的文档。
    _searchDebounce = Timer(const Duration(milliseconds: 260), () {
      if (!mounted) return;
      final next = _searchController.text.trim();
      if (next == _query) return;
      setState(() {
        _query = next;
        _loadItems();
        _recomputeVisibleChildren();
      });
      _resetScroll();
    });
  }

  void _clearSearch({bool rebuild = true}) {
    _searchDebounce?.cancel();
    _searchController.clear();
    final changed = _query.isNotEmpty || _searchOpen;
    _query = '';
    _searchOpen = false;
    if (!rebuild || !changed) return;
    setState(() {
      _loadItems();
      _recomputeVisibleChildren();
    });
    _resetScroll();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 600 &&
        !_loading &&
        !_exhausted) {
      _loadMore();
    }
  }

  Future<void> _refresh() async {
    _reloadFromDb();
    unawaited(_loadDownloadedGalleries());
    await _scanThisFolder();
  }

  /// 这一层的显示名：有目录就用目录名，退化分支（见类注释）用来源名。
  ///
  /// 顶栏标题和播放池的标题共用它——两处各写一遍的话，改了一处另一处就会开始
  /// 说不一样的话。
  String get _queueTitle =>
      (_folder == null || _folder!.isRoot || _folder!.name.isEmpty)
      ? (_source?.displayName ?? slang.t.localMedia.title)
      : _folder!.name;

  // ── 排序记忆 ────────────────────────────────────────────────────────────
  //
  // 排序是**跨目录共享**的一档：用户切到「按大小」就是宣布自己此刻在找大文件，
  // 每进一层子目录都要重设一遍很荒谬。读不到就用默认档，一句错都不报。

  static const LocalMediaOrder _defaultOrder = LocalMediaOrder(
    LocalMediaSortField.name,
    ascending: true,
  );

  /// 这一页能按哪些字段排：与首页「所有视频」同一套字段（去掉目录页没意义的
  /// 文件类型 / 帧率），⋮ 里列的就是这张表。以前这里只有「名称 / 最近修改 / 大小」
  /// 三档、还不能换方向——在目录里想按时长排、找最近看过的都做不到。
  static const List<LocalMediaSortField> _browseSortFields = [
    LocalMediaSortField.name,
    LocalMediaSortField.played,
    LocalMediaSortField.modified,
    LocalMediaSortField.duration,
    LocalMediaSortField.size,
    LocalMediaSortField.resolution,
  ];

  /// 字段的默认方向：名称正序，其余（时间、大小、时长…）大的/新的在前。
  static bool _defaultAscending(LocalMediaSortField field) =>
      field == LocalMediaSortField.name;

  /// 大图页的顺序必须与网格一致：同一个口径（来源 + 这一层 + [_order]），不是
  /// 写死按名称排。
  ///
  /// ⛔ 不能只拿 [_images]：那只是已经翻出来的几页，点第 3 张开出来的相册会在
  /// 第 120 张戛然而止。[_imageViewerLimit] 是防一个几十万张的目录一次性把路径
  /// 全读进内存的上限。
  static const int _imageViewerLimit = 5000;

  /// 这个来源本该有目录树，但库里一行都没有——只可能是它上次扫描时
  /// 目录表还不存在（v31 之前加进来的源）。
  ///
  /// 迁移没法替它补：目录树要靠走一遍文件系统才拿得到，迁移只动数据库。
  /// 所以老用户升级上来点进任何一个老来源，看到的都会是一条没有层级的
  /// 平铺列表——不说一声的话，他会以为「文件夹浏览」根本没做出来。
  ///
  /// 「已下载」和「设备视频」不在此列：它们本来就没有真实的目录树
  /// （前者没有稳定根路径，后者是系统媒体索引），对它们平铺才是对的。
  bool get _needsRescanForTree {
    if (_folder != null) return false;
    final kind = _source?.kind;
    return kind == LocalMediaSourceKind.directory ||
        kind == LocalMediaSourceKind.bookmark;
  }

  /// 「设备视频」上一轮读不到系统媒体库（权限被撤销 / 换机恢复）。库里的条目还在，
  /// 但这时候它们多半是旧的——给一个就地授权的入口，别让用户去猜要回首页重新「添加」。
  bool get _needsMediaStoreAccess =>
      _source?.kind == LocalMediaSourceKind.mediastore &&
      (_source?.offline ?? false);

  bool _requestingAccess = false;

  String get _emptyStateText => _scanning
      ? slang.t.localMedia.browse.scanning
      : _query.isNotEmpty
      ? slang.t.localMedia.browse.searchNoResult(query: _query)
      : _needsMediaStoreAccess
      ? slang.t.localMedia.mediaStorePermissionNeeded
      // 没有目录树的源（设备视频 / 已下载）查不到目录行是常态，不是「还没扫描过」。
      : _folder == null && !_sourceHasNoTree
      ? (LocalRemoteStateBanner.shouldShow(_source)
            ? WebDavService.describeState(_source!.remoteState!)
            : slang.t.localMedia.browse.notScannedYet)
      : slang.t.localMedia.browse.emptyFolder;

  bool get _sourceHasNoTree =>
      _source?.kind == LocalMediaSourceKind.mediastore ||
      _source?.kind == LocalMediaSourceKind.downloads;

  /// 当前这一档视图里一样东西都没有。
  ///
  /// ⛔ 不能只问「四个列表是不是都空」：筛在"文件夹"档时视频列表**本来就**是空的
  /// （[_loadItems] 根本没去读），照那个问法，一个有 96 个视频的目录切到文件夹档
  /// 会因为"文件夹是空的"之外的三个也空而显示整屏空态。
  bool get _currentViewIsEmpty => switch (_effectiveFilter) {
    _BrowseFilter.all =>
      _visibleChildren.isEmpty &&
          _videos.isEmpty &&
          _images.isEmpty &&
          _visibleGalleries.isEmpty,
    _BrowseFilter.folders => _visibleChildren.isEmpty,
    _BrowseFilter.videos => _videos.isEmpty,
    _BrowseFilter.images => _images.isEmpty,
    _BrowseFilter.galleries => _visibleGalleries.isEmpty,
  };

  /// 这一层一共有多少样东西（不含搜索词）。只用来决定"要不要给搜索留个入口"。
  int get _totalEntryCount =>
      _probedChildren.length + _videoTotal + _imageTotal + _galleries.length;

  /// 顶栏第二行（筛选 + 搜索）在不在场。**只上不下**，换一层目录才复位。
  ///
  /// ⛔ 不能让 build 直接按当下的计数算：进这一层的头一两秒还在扫，计数全是 0
  /// ——那一行会先不在、扫完再冒出来，把整片内容往下顶一截。它的高度是
  /// `headerExtent` 的一部分，跳的是**整页**，不是一行。
  /// 一旦够格就钉住：这一层后来即使被删空，多出一行搜索框也好过当场跳一下。
  bool _toolRowLatched = false;

  /// 顶栏第二行的出场进度：0＝不在，1＝到位。
  ///
  /// ⛔ 这一行**不许硬切**进来。它往往是扫完、读完一层之后才够格上闩的——那一刻
  /// 用户正盯着屏幕，原先的写法是整行凭空插进 header、整页内容同一帧被顶下去
  /// 一截（2026-09-19 用户报「已下载」文件夹进去后 tabs 很硬地切入）。现在
  /// header 高度、列表让位高度、这一行的玻璃材质都跟着这一个进度走：行从上方
  /// 滑下来、材质淡入，内容同步被推开。
  late final AnimationController _toolRowReveal = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 320),
  );
  late final Animation<double> _toolRowCurve = CurvedAnimation(
    parent: _toolRowReveal,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  void _updateToolRowLatch() {
    if (_toolRowLatched) return;
    if (_segments.length >= 3 || _totalEntryCount > 24 || _query.isNotEmpty) {
      _toolRowLatched = true;
      // 系统关了动画就直接到位。⛔ 这里可能在 initState 里被调到，不能读
      // `MediaQuery.disableAnimationsOf(context)`，直接问平台。
      if (WidgetsBinding
          .instance
          .platformDispatcher
          .accessibilityFeatures
          .disableAnimations) {
        _toolRowReveal.value = 1;
      } else {
        _toolRowReveal.forward();
      }
    }
  }

  /// 筛选胶囊上摆哪几段。
  ///
  /// **有没有这一段**看的是不带搜索词的总数（[_videoTotal] 那一族），**段上写的数**
  /// 才跟着搜索词走——否则用户每敲一个字，整行胶囊就少一段、宽度跟着抖一下。
  List<({_BrowseFilter filter, String label, IconData icon})> get _segments {
    final t = slang.t.localMedia.browse;
    return <({_BrowseFilter filter, String label, IconData icon})>[
      (
        filter: _BrowseFilter.all,
        label: t.filterAll,
        icon: Icons.apps_outlined,
      ),
      if (_probedChildren.isNotEmpty)
        (
          filter: _BrowseFilter.folders,
          label: '${t.sourcesSection} ${_visibleChildren.length}',
          icon: Icons.folder_outlined,
        ),
      if (_galleries.isNotEmpty)
        (
          filter: _BrowseFilter.galleries,
          label: '${t.galleriesSection} ${_visibleGalleries.length}',
          icon: Icons.collections_bookmark_outlined,
        ),
      if (_videoTotal > 0)
        (
          filter: _BrowseFilter.videos,
          label: '${t.videosSection} $_videoCount',
          icon: Icons.video_library_outlined,
        ),
      if (_imageTotal > 0)
        (
          filter: _BrowseFilter.images,
          label: '${t.imagesSection} $_imageCount',
          icon: Icons.photo_library_outlined,
        ),
    ];
  }

  /// 顶栏两行之间的缝。与 `local_home_page.dart` 的 `_headerRowGap` 同值——两页
  /// 的 header 上下相连（从根页点进来），缝不一样宽会在切换的那一下看出跳动。
  static const double _toolRowGap = 6;

  /// 没有区块标题时，内容与 header 之间的缝。
  static const double _contentTopGap = 12;

  /// 搜索范围栏：有关键词时从结果顶上滑进来——左边「找到 N 项」，右边
  /// 「仅此文件夹 / 含子文件夹」二段胶囊。
  ///
  /// ⛔ 这个开关**不许塞回输入框里**。它原先是一枚 `FilterChip` 嵌在搜索胶囊
  /// 右端（2026-09-19 用户：「直接嵌入到搜索框里了，很丑，没有品味」）：
  /// Material 的描边小片挤在玻璃胶囊里，把本就只有半行宽的输入区又吃掉一截，
  /// 而且不搜的时候它也在，说的是一件此刻无关的事。范围只对「这次搜到了什么」
  /// 有意义，所以跟结果数放在一起、只在搜的时候出现（Finder 的搜索范围栏同理）。
  ///
  /// 没有子文件夹可搜（或在源根页）时整条不出现——只剩一个选项的开关不是开关。
  bool get _showsSearchScopeBar =>
      _query.isNotEmpty && _folder != null && _probedChildren.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    if (LocalRemoteStateBanner.shouldShow(_source)) _lastBannerSource = _source;
    final segments = _segments;
    // 第二行（筛选 + 搜索）什么时候在场：混着两类以上东西时要筛，东西多到一屏
    // 翻不完时要搜。两个条件都不成立的小目录（三五个视频）就不该多这一行。
    final bool showSegments = segments.length >= 3;
    // 第二行整行占的高度（缝 + 胶囊）。乘上出场进度就是它此刻让出的高度——
    // header、蒙层、列表顶部的让位三处读的都是同一个数，才不会互相错开。
    // ⛔ 在不在场读的是钉住的那个，不是当下现算的——理由见 [_toolRowLatched]。
    const double toolRowExtent = _toolRowGap + GlassTokens.pillHeight;
    double headerHeightAt(double reveal) =>
        GlassTokens.headerRowHeight + toolRowExtent * reveal;
    // 下拉刷新的指示器按「到位之后」的高度摆，不跟着动画逐帧挪。
    final double settledHeaderExtent =
        statusBarHeight + headerHeightAt(_toolRowLatched ? 1 : 0);

    final String currentTitle = _queueTitle;

    final Widget titleRow = SizedBox(
      height: GlassTokens.headerRowHeight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            GlassIconButton(
              standalone: true,
              icon: const Icon(Icons.arrow_back),
              tooltip: slang.t.common.back,
              onPressed: () => AppService.tryPop(),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Builder(
                builder: (pillContext) => GlassTitlePill(
                  title: currentTitle,
                  // 扫这一层的时候，标题左边转一枚小弧。见 [GlassInlineBusy]：
                  // 这取代了原先顶在列表上方的那条横进度条。
                  busy: _scanning,
                  // 有上层可去时才挂箭头：根页的位置菜单只有自己一行。
                  trailingIcon: _breadcrumb.length > 1
                      ? Icons.arrow_drop_down_rounded
                      : null,
                  onTap: () => _showLocationMenu(pillContext),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GlassButtonGroup(
              children: [
                if (_folder != null)
                  GlassIconButton(
                    icon: Icon(
                      _isPinned ? Icons.push_pin : Icons.push_pin_outlined,
                    ),
                    tooltip: _isPinned
                        ? slang.t.localMedia.browse.unpin
                        : slang.t.localMedia.browse.pin,
                    onPressed: _togglePin,
                  ),
                Builder(
                  builder: (menuContext) => GlassIconButton(
                    icon: const Icon(Icons.more_vert),
                    tooltip: slang.t.common.more,
                    opensOverlay: true,
                    onPressed: () => _showMoreMenu(menuContext),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    final Widget body = RefreshIndicator(
      displacement: settledHeaderExtent,
      onRefresh: _refresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // 目录**跟着媒体墙的列走**：同样的列数、同样的沟宽。各算各的会让
          // 目录卡比视频卡窄一截，两个区块的右边界错开——一眼就看得出是两套
          // 网格拼在一起的。四块（图库 / 目录 / 视频 / 图片）都是定高网格。
          final folderMetrics = LocalGridMetrics.media(
            constraints.maxWidth - 32,
          );
          final crossAxisCount = folderMetrics.crossAxisCount;

          // ── 这一屏画哪几块、每块画几个 ──────────────────────────────
          //
          // 「全部」＝预览：四块都在，每块最多 [_previewRows] 行，末尾一条
          // 「查看全部」。选了某一类＝只有那一块，完整、可无限翻页。
          final effective = _effectiveFilter;
          final bool preview = effective == _BrowseFilter.all;
          final int previewCap = _previewRows * crossAxisCount;
          int shownOf(int length, bool visible) =>
              visible ? (preview ? math.min(length, previewCap) : length) : 0;

          final int galleryShown = shownOf(
            _visibleGalleries.length,
            preview || effective == _BrowseFilter.galleries,
          );
          final int folderShown = shownOf(
            _visibleChildren.length,
            preview || effective == _BrowseFilter.folders,
          );
          final int videoShown = shownOf(
            _videos.length,
            preview || effective == _BrowseFilter.videos,
          );
          final int imageShown = shownOf(
            _images.length,
            preview || effective == _BrowseFilter.images,
          );

          // 区块标题只在预览视图里、且这一屏不止一块时出现：只有一块时标题
          // 是废话（上面的筛选胶囊已经写着它是什么），选了某一类时更是。
          final int sectionCount =
              (galleryShown > 0 ? 1 : 0) +
              (folderShown > 0 ? 1 : 0) +
              (videoShown > 0 ? 1 : 0) +
              (imageShown > 0 ? 1 : 0);
          final bool showHeaders = preview && sectionCount > 1;
          final t = slang.t.localMedia.browse;

          return CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // 有区块标题时，缝由标题自己的上边距给；没有时（只有一类东西、
              // 或选了某一档）第一排卡片会直接贴着 header 的下沿——留一道与
              // `local_home_page.dart` 同宽的缝。
              // 只有这一格跟着第二行的出场逐帧重建，整张网格不陪跑。
              SliverToBoxAdapter(
                child: AnimatedBuilder(
                  animation: _toolRowCurve,
                  builder: (context, _) => SizedBox(
                    height:
                        statusBarHeight +
                        headerHeightAt(_toolRowCurve.value) +
                        (showHeaders ? 0 : _contentTopGap),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: _buildSearchScopeBar(context, showHeaders: showHeaders),
              ),
              // ⛔ 这里原先顶着一条 `LinearProgressIndicator(minHeight: 2)`。
              // 已经删掉——「还在扫」现在画在 header 的标题胶囊上（见上面的
              // `busy: _scanning`）。那条横线不属于任何东西、出现消失还是硬
              // 切，把它底下整列内容顶上顶下。别再加回来。
              // ⛔ 三条提示都是 sliver 常驻、有无交给 [LocalRevealBox]：重连成功、
              // 扫出目录树、拿到权限的那一下正是用户盯着看的时刻，不许硬切。
              SliverToBoxAdapter(
                child: LocalRevealBox(
                  visible: LocalRemoteStateBanner.shouldShow(_source),
                  // 退场途中画的是**最后一次该挂时**的那个源：此刻的源状态已经
                  // 是 ok，拿它画会在淡出的 200ms 里闪成「连不上」那句。
                  //
                  // ⚠️ 这里只能整块走透明度：横幅组件（另一个文件）还没有
                  // materialize 入口，里头的玻璃按钮在这 200ms 的过渡里折射会断，
                  // 停稳后（α=1）[SettledOpacity] 不推层、一切照常。
                  builder: (context, m) => SettledOpacity(
                    opacity: m,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      child: LocalRemoteStateBanner(
                        source: _lastBannerSource!,
                        busy: _scanning,
                        onRetry: () => unawaited(_scanThisFolder()),
                      ),
                    ),
                  ),
                ),
              ),
              _buildRescanHint(context),
              _buildMediaStoreAccessHint(context),
              if (galleryShown > 0) ...[
                if (showHeaders) _buildSectionHeader(t.galleriesSection),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: folderMetrics.delegate(
                      DownloadedGalleryCard.extentFor(
                        context,
                        folderMetrics.cellWidth,
                      ),
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final gallery = _visibleGalleries[index];
                      return DownloadedGalleryCard(
                        row: gallery,
                        onDeleted: () {
                          if (mounted) {
                            setState(() {
                              _galleries = _galleries
                                  .where((e) => e.taskId != gallery.taskId)
                                  .toList();
                              _recomputeVisibleChildren();
                            });
                          }
                        },
                      );
                    }, childCount: galleryShown),
                  ),
                ),
                if (_visibleGalleries.length > galleryShown)
                  _buildViewAllSliver(
                    t.viewAllGalleries(count: _visibleGalleries.length),
                    _BrowseFilter.galleries,
                  ),
              ],
              if (folderShown > 0) ...[
                if (showHeaders) _buildSectionHeader(t.sourcesSection),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: folderMetrics.delegate(
                      LocalFolderCardWidget.extentFor(
                        context,
                        folderMetrics.cellWidth,
                      ),
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final child = _visibleChildren[index];
                      return Builder(
                        builder: (cardContext) => LocalFolderCardWidget(
                          folder: child,
                          pinned: _pinnedKeys.contains(
                            _pinKey(child.sourceId, child.relPath),
                          ),
                          hidden: _hiddenRelPaths.contains(child.relPath),
                          onOpen: () {
                            appRouter.push(
                              LocalFolderRoute.locationForFolder(child),
                            );
                          },
                          onMenu: (anchorContext) => showLocalFolderMenu(
                            anchorContext: anchorContext,
                            actions: LocalFolderActions(
                              sourceId: child.sourceId,
                              relPath: child.relPath,
                              folderPath: child.folderPath,
                              pinned: _pinnedKeys.contains(
                                _pinKey(child.sourceId, child.relPath),
                              ),
                              coverPinned: child.coverPinned,
                              hidden: _hiddenRelPaths.contains(child.relPath),
                              displayName: child.name.isEmpty
                                  ? (_source?.displayName ?? '')
                                  : child.name,
                              canRescan: true,
                              onChanged: _reloadFromDb,
                            ),
                          ),
                        ),
                      );
                    }, childCount: folderShown),
                  ),
                ),
                if (_visibleChildren.length > folderShown)
                  _buildViewAllSliver(
                    t.viewAllFolders(count: _visibleChildren.length),
                    _BrowseFilter.folders,
                  ),
              ],
              if (videoShown > 0) ...[
                if (showHeaders) _buildSectionHeader(t.videosSection),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: folderMetrics.delegate(
                      LocalMediaItemCard.extentFor(
                        context,
                        folderMetrics.cellWidth,
                        LocalMediaItemKind.video,
                      ),
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = _videos[index];
                      return LocalMediaItemCard(
                        item: item,
                        // 用户就站在这个文件夹里，出处写文件夹是废话；
                        // 连子文件夹一起搜时结果来自下面各层，要写出处。
                        showFolder: _searchingSubtree,
                        onOpen: () => _openVideo(item),
                        onMenu: (anchorContext) =>
                            _showItemMenu(anchorContext, item),
                      );
                    }, childCount: videoShown),
                  ),
                ),
                // ⛔ 必须夹一道 `preview`：视频档下列表本来就是分页的
                // （首屏 120 条 / 总数 96 以上），不夹的话完整视图底下会一直
                // 挂着一条「查看全部 500 个」——而用户正在看的就是那 500 个。
                if (preview && _videoCount > videoShown)
                  _buildViewAllSliver(
                    t.viewAllVideos(count: _videoCount),
                    _BrowseFilter.videos,
                  ),
              ],
              if (imageShown > 0) ...[
                if (showHeaders) _buildSectionHeader(t.imagesSection),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: folderMetrics.squareDelegate(),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = _images[index];
                      // 纯方图，与「所有图片」墙同一格（见 [LocalMediaItemCard]）。
                      return LocalMediaItemCard(
                        item: item,
                        onOpen: () async => _openImage(item),
                        onMenu: (anchorContext) =>
                            _showItemMenu(anchorContext, item),
                      );
                    }, childCount: imageShown),
                  ),
                ),
                if (preview && _imageCount > imageShown)
                  _buildViewAllSliver(
                    t.viewAllImages(count: _imageCount),
                    _BrowseFilter.images,
                  ),
              ],
              // ⛔ 这里没有加载指示器，也不该有：[_loadMore] 从头到尾是同步的
              // （sqlite3 在主 isolate 上是同步 API），`_loading` 只在那一个
              // 函数调用栈内为真，build 时永远读到 false——画出来的转圈是一帧
              // 都不会出现的死代码。翻页那一下的代价是主线程阻塞，不是等待。
              if (_currentViewIsEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  // 空态挂上来时淡入（筛到/搜到没东西、删掉最后一项），不是啪一下
                  // 换屏。里面「转圈 ↔ 空夹子」的切换照旧走下面那两只 AnimatedSwitcher。
                  // ⛔ 透明度只套图标与字；底下的 [LocalFolderEmptyHint] 里有玻璃
                  // 按钮，而且它自带出入场，不进透明度层。
                  child: GlassReveal(
                    visible: true,
                    slideFrom: const Offset(0, 0.04),
                    builder: (context, m) => Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SettledOpacity(
                            opacity: m.clamp(0.0, 1.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // 还在读这一层时不要报「这个文件夹是空的」——那句话
                                // 是个结论，而此刻我们还没有资格下结论。
                                // 空态这枚是大号的同一枚弧——整屏转圈与标题旁那枚
                                // 小的必须是同一种画法，否则一页上会出现两种"正在忙"。
                                //
                                // ⛔ 转圈 ↔ 空夹子、「正在读取」↔「是空的」都走
                                // AnimatedSwitcher，不许硬切：扫完那一下正是用户
                                // 盯着看的时刻。
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: _scanning
                                      ? const GlassSpinningArc(
                                          key: ValueKey<String>(
                                            'empty_scanning',
                                          ),
                                          size: 36,
                                        )
                                      : Icon(
                                          Icons.folder_open_outlined,
                                          key: const ValueKey<String>(
                                            'empty_idle',
                                          ),
                                          size: 64,
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.outline,
                                        ),
                                ),
                                const SizedBox(height: 16),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: Builder(
                                    key: ValueKey<String>(_emptyStateText),
                                    builder: (context) => Text(
                                      _emptyStateText,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 「为什么是空的」：跳过的 `.` 文件夹 / 读不动 /
                          // 别的应用的私有目录。不满足条件时传 null，让它
                          // 带动画收起，而不是从树上硬切掉。
                          LocalFolderEmptyHint(
                            source: _source,
                            folderPath:
                                !_scanning &&
                                    _query.isEmpty &&
                                    _effectiveFilter == _BrowseFilter.all
                                ? _folder?.folderPath
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: MediaQuery.of(context).padding.bottom + 24,
                ),
              ),
            ],
          );
        },
      ),
    );

    // 搜索态下系统返回键先收起搜索，再按一次才离开这一页（同首页）。
    final bool inSearch = _searchOpen || _query.isNotEmpty;
    return PopScope(
      canPop: !inSearch,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || !mounted) return;
        if (_searchOpen || _query.isNotEmpty) {
          _searchFocus.unfocus();
          _clearSearch();
        }
      },
      child: Scaffold(
        // [body] 从外面传进来：动画逐帧重建的只有 header 与蒙层，列表那一大棵
        // 子树是同一个 widget 实例，element 直接跳过。
        body: AnimatedBuilder(
          animation: _toolRowCurve,
          child: body,
          builder: (context, body) {
            final double reveal = _toolRowCurve.value;
            final double headerHeight = headerHeightAt(reveal);
            return GlassHeaderOverlay(
              liquid: true,
              headerExtent: statusBarHeight + headerHeight,
              headerTop: statusBarHeight,
              headerHeight: headerHeight,
              solidExtent: statusBarHeight,
              header: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  titleRow,
                  // 出场：这一行占的高度从 0 长到整行，行本身停在终点位置、从
                  // 上方 10px 滑落到位，玻璃材质跟着进度淡入（⛔ 不能套 Opacity，
                  // 会打断液态折射，见 [GlassReveal]）。退场反过来走一遍。
                  if (reveal > 0)
                    SizedBox(
                      height: toolRowExtent * reveal,
                      child: OverflowBox(
                        alignment: Alignment.topCenter,
                        minHeight: toolRowExtent,
                        maxHeight: toolRowExtent,
                        child: IgnorePointer(
                          ignoring: !_toolRowLatched,
                          child: Transform.translate(
                            offset: Offset(0, -10 * (1 - reveal)),
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                _toolRowGap,
                                16,
                                0,
                              ),
                              child: SizedBox(
                                height: GlassTokens.pillHeight,
                                child: _buildToolRow(
                                  context,
                                  segments,
                                  showSegments,
                                  materialize: reveal,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              body: body!,
            );
          },
        ),
      ),
    );
  }

  Future<void> _showLocationMenu(BuildContext anchorContext) async {
    if (_breadcrumb.isEmpty) return;

    final entries = <GlassMenuEntry>[
      GlassMenuSectionHeader(slang.t.localMedia.browse.location),
      for (final crumb in _breadcrumb)
        GlassMenuOption<String>(
          value: crumb.relPath,
          label: crumb.isRoot
              ? (_source?.displayName ?? slang.t.localMedia.title)
              : (crumb.name.isNotEmpty
                    ? crumb.name
                    : (_source?.displayName ?? slang.t.localMedia.title)),
          icon: crumb.isRoot ? Icons.storage_outlined : Icons.folder_outlined,
          selected: crumb.relPath == widget.relPath,
        ),
    ];

    final selectedRelPath = await showGlassMenu<String>(
      anchorContext: anchorContext,
      entries: entries,
    );

    if (!mounted || selectedRelPath == null) return;
    if (selectedRelPath != widget.relPath) {
      // 那一层已经在栈里（一路点进来的）：退回去，而不是在栈顶再压一份——
      // 否则从第 5 层跳回第 2 层后，按返回会回到第 5 层，返回键倒着走。
      // 只有从「常用目录」直达深层、栈里没有那一层时才 push。
      final target = _LiveBrowsePages.routeOf(widget.sourceId, selectedRelPath);
      final navigator = Navigator.of(context);
      if (target != null && target.isActive && target.navigator == navigator) {
        navigator.popUntil((route) => route == target);
        return;
      }
      appRouter.push(
        LocalFolderRoute.location(
          sourceId: widget.sourceId,
          relPath: selectedRelPath,
        ),
      );
    }
  }

  /// 顶栏的 ⋮：**排序**（这一页独有）+ 这一层目录的全套操作。
  ///
  /// ⛔ 下半截不许在这里手写。它原来只有「重新扫描」一条，于是"设为封面/恢复自动
  /// 封面"这些外面卡片上有的事，进来之后反而做不了了（2026-09-11 用户报的"内外没
  /// 对齐"）。条目和执行都从 [LocalFolderActions] 拿，加能力只改那一处。
  Future<void> _showMoreMenu(BuildContext anchorContext) async {
    final actions = _folderActions;
    final selected = await showGlassMenu<Object>(
      anchorContext: anchorContext,
      entries: <GlassMenuEntry>[
        GlassMenuSectionHeader(slang.t.localMedia.browse.sortBy),
        // 选中的那一项再点一次＝翻方向（箭头画在它的图标上）。
        for (final field in _LocalFolderBrowsePageState._browseSortFields)
          GlassMenuOption<LocalMediaSortField>(
            value: field,
            label: LocalSortControls.labelForField(field),
            icon: _order.field == field
                ? (_order.ascending
                      ? Icons.arrow_upward_rounded
                      : Icons.arrow_downward_rounded)
                : Icons.sort,
            selected: _order.field == field,
          ),
        const GlassMenuSeparator(),
        ...actions.entries(),
      ],
    );

    if (!mounted || selected == null) return;

    if (selected is LocalMediaSortField) {
      final next = _order.field == selected
          ? LocalMediaOrder(selected, ascending: !_order.ascending)
          : LocalMediaOrder(
              selected,
              ascending: _LocalFolderBrowsePageState._defaultAscending(
                selected,
              ),
            );
      _update(() {
        _order = next;
        _loadItems();
      });
      // 换了排序，第一页的内容跟刚才毫无关系——不回顶就会落在新列表的末尾。
      _resetScroll();
      _persistOrder(next);
      return;
    }
    if (!anchorContext.mounted) return;
    await actions.handle(anchorContext, selected);
  }
}

/// 此刻开着的目录页：(源, 层) → 它们所在的路由（同一层可能开了不止一份）。
///
/// 位置菜单据此判断目标那一层是不是已经在栈里——在就退回去，不在才压新页。
class _LiveBrowsePages {
  static final Map<String, List<ModalRoute<Object?>>> _routes = {};

  static String keyOf(String sourceId, String relPath) =>
      '$sourceId\u0000$relPath';

  static void add(String key, ModalRoute<Object?> route) =>
      (_routes[key] ??= <ModalRoute<Object?>>[]).add(route);

  static void remove(String key, ModalRoute<Object?> route) {
    final list = _routes[key];
    if (list == null) return;
    list.remove(route);
    if (list.isEmpty) _routes.remove(key);
  }

  /// 最近开的那一份。
  static ModalRoute<Object?>? routeOf(String sourceId, String relPath) {
    final list = _routes[keyOf(sourceId, relPath)];
    return list == null || list.isEmpty ? null : list.last;
  }

  /// 这一层除了 [except] 之外，还开在别的页上没有。
  static bool isOpenElsewhere(
    String sourceId,
    String relPath, {
    ModalRoute<Object?>? except,
  }) {
    final list = _routes[keyOf(sourceId, relPath)];
    return list != null && list.any((route) => route != except);
  }

  /// 这个源开着的所有页（任意层）。
  static Set<ModalRoute<Object?>> routesOfSource(String sourceId) => {
    for (final entry in _routes.entries)
      if (entry.key.startsWith('$sourceId\u0000')) ...entry.value,
  };
}
