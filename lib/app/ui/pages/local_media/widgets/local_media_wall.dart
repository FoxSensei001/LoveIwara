import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:path/path.dart' as p;
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/models/playback_queue.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/playback_queue_service.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_item_missing_dialog.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_grid_metrics.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_image_viewer.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_item_card.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_media_item_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_morph.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/settled_opacity.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/rx_ever.dart';

/// 本机文件聚合列表（精选视频 / 所有视频 / 所有图片 / 下载完成视频）。
///
/// ⛔ 这几张墙的取数口径必须与「接着看」里同名的那几个池**逐字一致**（见
/// `LocalLibraryPlaybackQueue.fetchPage`）：池的顺序就是"接下来播什么"，墙里
/// 有而池里没有的东西会让用户点第 3 条、下一条跳过好几个。改这里之前先去看
/// 那一段。
class LocalMediaWall extends StatefulWidget {
  const LocalMediaWall({
    super.key,
    required this.kind,
    this.favoritedOnly = false,
    this.onAddSource,
    this.nameQuery = '',
    this.sourceId,
    required this.order,
    required this.queueTitle,
    required this.headerExtent,
  });

  final LocalMediaItemKind kind;
  final bool favoritedOnly;

  /// 空态下的「添加来源」。给了就在空态文案下面放一枚能直接点的按钮——
  /// 以前那里只有一句「到『文件目录』里添加一个文件夹试试」，用户得自己找过去。
  /// [BuildContext] 是菜单锚点。
  final void Function(BuildContext anchorContext)? onAddSource;

  /// 首页全库搜索的关键词，空串＝不过滤。只按文件名匹配（口径同目录页的搜索）。
  final String nameQuery;

  /// 只看这一个源。null = **不限源，内建的「已下载」也算在内**。
  /// 「下载完成视频」那一栏传的是 [kDownloadsSourceId]。
  ///
  /// # ⛔ 别再给「所有视频 / 所有图片」加回「排除已下载」
  ///
  /// 加过（`excludeBuiltInSource`），2026-09-11 用户报「割裂」后整只删掉了。当时
  /// 的理由是"「下载完成视频」自己是一栏，两边都列就是同一批文件出现两次"——那条
  /// 理由站不住：
  ///
  /// 1. 栏目就叫**所有**。一个在这台机器上、扫进了库的视频不在「所有视频」里，
  ///    用户第一反应是"没扫到"，然后去重新扫描——而扫描永远修不好它。
  /// 2. 「全集 + 子集」本来就该重复。「精选视频」一直就和「所有视频」重着，
  ///    没有人觉得那是 bug；「下载完成视频」是同一种关系。
  ///
  /// 排除口径没了以后，仓库那三个查询（`queryItems` / `itemPathsPage` /
  /// `countItems`）也不再有这个参数——不限源就是真的不限源，没有第二种解释。
  final String? sourceId;

  final LocalMediaOrder order;

  /// 这一栏建出来的播放池叫什么（「接着看」胶囊上显示的就是它）。
  ///
  /// ⛔ 必填：三张视频墙建出来的是**三个不同的池**（精选 / 所有 / 下载完成），
  /// 名字缺了的话抽屉上三条都写「本机文件」，用户分不清自己在哪一池里。
  final String queueTitle;

  final double headerExtent;

  @override
  State<LocalMediaWall> createState() => _LocalMediaWallState();
}

/// 首页「再点一次底栏的本机文件」：当前这一栏回到顶上并重读。
///
/// 墙的 State 是私有的，首页拿 GlobalKey 取到 State 后按这个接口调
/// （见 `LocalHomePage.refreshCurrent`）。
abstract class LocalTabRefreshable {
  void scrollToTopAndReload();
}

class _LocalMediaWallState extends State<LocalMediaWall>
    with AutomaticKeepAliveClientMixin
    implements LocalTabRefreshable {
  /// 切 Tab 时保活：用户从「所有视频」滚到第 300 条、切去「常用目录」看一眼再
  /// 回来，不该被弹回顶部重拉。
  ///
  /// ⛔ 保活的前提是后台那几面墙**不会被无关信号反复重拉**：目录行变化走
  /// `folderRevision`（墙不听）、墙自己剔除失效条目不发 `changeRevision`（见
  /// [_pruneMissing]）、重载不清空列表（见 [_reloadFromDb]）。这几条任何一条
  /// 退回去，保活就变成「看不见的几面墙在后台一遍遍整页重查」。
  @override
  bool get wantKeepAlive => true;

  final LocalMediaRepository _repo = LocalMediaRepository();
  final ScrollController _scrollController = ScrollController();

  static const int _pageSize = 120;

  final List<LocalMediaItem> _items = <LocalMediaItem>[];
  int _offset = 0;
  bool _loading = false;
  bool _exhausted = false;
  Worker? _repoWorker;
  Worker? _favoriteWorker;

  /// [LocalMediaRepository.changeRevision] 的去抖：扫描逐批发信号，静默 400ms
  /// 才重读一次。
  ///
  /// ⛔ 不用 GetX 的 `debounce`：它和 `ever` 一样走 Rx 的 stream，「订阅 → 取消 →
  /// 再订阅」之后永久失聪（见 `lib/utils/rx_ever.dart`）。这里挂 [rxEver]，去抖自己做。
  Timer? _repoDebounce;
  static const Duration _repoDebounceDelay = Duration(milliseconds: 400);

  @override
  void initState() {
    super.initState();
    _hasRemoteSource = _repo.getSources().any((source) => source.isRemote);
    _loadMore();
    _scrollController.addListener(_onScroll);
    _repoWorker = rxEver<int>(LocalMediaRepository.changeRevision, (_) {
      _repoDebounce?.cancel();
      _repoDebounce = Timer(_repoDebounceDelay, () {
        if (mounted) _reloadFromDb();
      });
    });
    // 「精选」走自己那条信号（分工见 [LocalMediaRepository.favoriteChange]）。
    //
    // ⛔ 不 debounce，和上面那条相反：它只由用户点菜单发出，一次点击一条，没有
    // 「扫描逐批发几百次」那回事。压 400ms 的静默窗口只会让切过去的那一栏先空着
    // 再突然长出一条。
    //
    // ⛔ 用 [rxEver] 而不是 GetX 的 `ever`：后者走 Rx 的 stream，最后一个订阅者
    // 取消之后那条流**永久失聪**（详见 `lib/utils/rx_ever.dart`）。这几面墙的
    // State 是会被销毁重建的，而 `favoriteChange` 除了它们没有别的订阅者——用
    // `ever` 的话这个修复只在第一次进页面时有效，之后悄无声息地退回原样。
    _favoriteWorker = rxEver<LocalMediaFavoriteChange?>(
      LocalMediaRepository.favoriteChange,
      _onFavoriteChanged,
    );
  }

  /// 别处（另一面墙、文件夹浏览页）改了某一条的精选。
  ///
  /// ⛔ 两种页面要做的事完全不同，别一律整墙重载：
  /// - 「精选视频」栏：集合变了——加精选要出现、取消要消失，只能重读。
  /// - 其它几面墙：只是那一行的角标，重读会把用户的滚动位置整个丢掉。
  void _onFavoriteChanged(LocalMediaFavoriteChange? change) {
    if (change == null || !mounted) return;
    // 图片墙与精选无关（只有视频能被精选，见 [LocalMediaItem.supportsFavorite]）。
    if (widget.kind != LocalMediaItemKind.video) return;

    if (widget.favoritedOnly) {
      _reloadFromDb();
      return;
    }

    final index = _items.indexWhere((e) => e.id == change.itemId);
    // 这一栏里没有这一条（别的源、还没翻到），什么都不用做。
    if (index < 0) return;
    final latest = _repo.getItem(change.itemId);
    if (latest == null) return;
    setState(() => _items[index] = latest);
  }

  @override
  void didUpdateWidget(covariant LocalMediaWall oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.order != widget.order ||
        oldWidget.kind != widget.kind ||
        oldWidget.sourceId != widget.sourceId ||
        oldWidget.favoritedOnly != widget.favoritedOnly ||
        oldWidget.nameQuery != widget.nameQuery) {
      // 查询口径换了（排序 / 筛选），旧的已加载条数没有意义，从第一页重来。
      _reloadFromDb(keepLoaded: false);
      // ⛔ 列表刚缩回第一页，必须回顶：不回的话 `maxScrollExtent` 塌下来，位置被
      // 夹到新第一页的**末尾**——换个排序，看到的是新顺序里第一百来条（同
      // `LocalFolderBrowsePage._resetScroll` 的理由）。
      //
      // 推到帧后：这里还在父级 build 里，jumpTo 会就地派发滚动通知，上面的
      // header 蒙层听到后 setState 就是「build 期间改祖先」。
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _jumpToTop();
      });
    }
  }

  void _jumpToTop() {
    if (_scrollController.hasClients) _scrollController.jumpTo(0);
  }

  @override
  void scrollToTopAndReload() {
    if (!mounted) return;
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    _reloadFromDb();
  }

  @override
  void dispose() {
    _repoDebounce?.cancel();
    _repoWorker?.dispose();
    _favoriteWorker?.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// 每次 [_reloadFromDb] 自增。在途的 [_pruneMissing] 靠它判断自己那一页
  /// 说的还是不是现在这张墙。
  int _generation = 0;

  /// 按当前口径从库里重读。
  ///
  /// # ⛔ [keepLoaded] 为真时不许先清空
  ///
  /// 原来是 `_items.clear()` 再只拉第 0 页：用户滚到第 300 条时来一次
  /// `changeRevision`（扫描落批、下载同步），列表当场缩回 120 条，滚动长度塌掉、
  /// 位置被夹回去——看起来就是「自己弹回顶部」。
  ///
  /// 现在一次拉回**已加载的条数**（至少一页），在同一个 setState 里整只换掉，
  /// 滚动长度与位置都不动。sqlite3 是同步调用，这一下的代价是一次稍大的查询，
  /// 不是等待。
  void _reloadFromDb({bool keepLoaded = true}) {
    if (!mounted) return;
    _hasRemoteSource = _repo.getSources().any((source) => source.isRemote);
    _generation++;
    final limit = keepLoaded ? math.max(_pageSize, _items.length) : _pageSize;
    final List<LocalMediaItem> page;
    try {
      page = _repo.queryItems(
        kind: widget.kind,
        sourceId: widget.sourceId,
        order: widget.order,
        favoritedOnly: widget.favoritedOnly,
        nameQuery: _nameQuery,
        offset: 0,
        limit: limit,
      );
    } catch (e, s) {
      LogUtils.e('本机文件墙重载失败', tag: 'LocalMediaWall', error: e, stackTrace: s);
      return;
    }
    setState(() {
      _items
        ..clear()
        ..addAll(page);
      _offset = page.length;
      _exhausted = page.length < limit;
      _loading = false;
    });
    if (page.isNotEmpty) unawaited(_pruneMissing(page));
  }

  void _loadMore() {
    if (_loading || _exhausted) return;
    _loading = true;

    try {
      final page = _repo.queryItems(
        kind: widget.kind,
        sourceId: widget.sourceId,
        order: widget.order,
        favoritedOnly: widget.favoritedOnly,
        nameQuery: _nameQuery,
        offset: _offset,
        limit: _pageSize,
      );

      _items.addAll(page);
      _offset += page.length;
      if (page.length < _pageSize) {
        _exhausted = true;
      }

      if (mounted) {
        setState(() {});
      }

      // 后台异步校验失效，不阻塞首屏渲染
      if (page.isNotEmpty) {
        unawaited(_pruneMissing(page));
      }
    } finally {
      _loading = false;
    }
  }

  /// 在后台异步检验已拉出条目的物理存在性，并即时剔除与标记失效条目。
  ///
  /// ⛔ 必须使用 File.existsSync()，绝对不使用 statSync()。
  ///
  /// # ⛔ 「文件不在」和「整个卷不在」是两回事，落库前必须分开
  ///
  /// `existsSync()` 在外置存储没挂上、权限被回收（安卓升级后 MANAGE_EXTERNAL_STORAGE
  /// 被撤、Quest 上尤其频繁）时对**每一条**都返回 false——EACCES 不抛异常，直接
  /// 返回 false。不分辨的话，用户打开「所有视频」往下滚三屏就把 360 条全标成
  /// missing，库看起来空了，而唯一的恢复路径是对每个源跑一次全量扫描，用户根本
  /// 不知道要这么做。
  ///
  /// [LocalMediaRepository.markMissingExcept] 的类注释早把这条纪律写死了
  /// （「外置存储没挂上、目录临时不可读时，missing 是假警报」），那边靠「扫描确实
  /// 跑完才收敛」兜住；这条 UI 路径是「翻到哪页就地落库」，绕开了它，得自己兜。
  ///
  /// 判据：文件不在、**但它所在的目录还在**，才算真没了。目录也读不到就只当这一页
  /// 没看见，不写库——下次进来自然会重试。
  Future<void> _pruneMissing(List<LocalMediaItem> page) async {
    // ⛔ 后台那一趟期间 [_reloadFromDb] 可能已经把 `_items`/`_offset` 整个重建了
    // ——那时旧结果再去 `removeWhere` 并扣 `_offset`，扣的是**新结果集**的口径：
    // 被剔的条目确实 missing，不会删错东西，但 offset 的补偿对不上，下一页会跳过
    // 几条。所以带着代号去、带着代号回。
    final generation = _generation;
    final candidates = <(String, String)>[
      for (final item in page)
        // MediaStore 句柄没有真实路径，不能按路径判，跳过。
        // NAS 条目（`dav:/…`）不在本机：「文件没了」由列目录收敛判，不在这里 stat。
        if (!item.path.startsWith('content://') && !DavPath.isDav(item.path))
          (item.id, item.path),
    ];
    if (candidates.isEmpty) return;

    // ⛔ stat 挪到后台 isolate：一页 120 条（重载时可能是上千条）逐个
    // `existsSync` 摆在主 isolate 上，外置存储慢的时候就是一次看得见的卡顿。
    final List<String> confirmedGone;
    try {
      confirmedGone = await compute(_findGoneLocalItems, candidates);
    } catch (e) {
      LogUtils.w('本机文件墙失效校验失败: $e', 'LocalMediaWall');
      return;
    }

    if (confirmedGone.isEmpty || !mounted) return;
    // 落库照做（那几条确实没了，写库对哪一代都成立），只是不再动这一代的列表。
    //
    // ⛔ `notify: false`：这面墙自己已经就地剔掉了，再发 `changeRevision` 就是
    // 让自己（和另外几面保活着的墙）整墙重拉一遍——剔一条、重拉、再剔下一页、
    // 再重拉，没完没了。
    _repo.markItemsMissing(confirmedGone, notify: false);
    if (generation != _generation) return;

    final goneSet = confirmedGone.toSet();
    setState(() {
      final before = _items.length;
      _items.removeWhere((item) => goneSet.contains(item.id));
      // ⛔ `_offset` 必须跟着退。那几行的 missing 已经置 1，`queryItems` 的
      // `missing = 0` 过滤让**结果集整体缩短了**同样的条数；offset 还停在原处的话，
      // 下一页会从新结果集的更后面取，中间那几条永远不出现。
      _offset = math.max(0, _offset - (before - _items.length));
    });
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

  /// [original]：有补帧成品时也播原片（菜单里的「播放原视频」）。
  Future<void> _openItem(LocalMediaItem item, {bool original = false}) async {
    if (item.kind == LocalMediaItemKind.video) {
      if (!item.isPlayableNow) {
        // 同 `LocalFolderBrowsePage._openVideo`：诊断 + 出路，找回了就打开找回的。
        final found = await showLocalItemMissingDialog(item);
        if (!mounted || found == null) return;
        item = found;
      }
      // 按**这一栏自己的查询**建池，让播放器右侧的「接着看」一开就落在这一栏上、
      // 底栏那枚「下一个」给的也是墙上紧挨着的下一格。
      //
      // ⛔ 参数必须与 [_loadMore] 里那次 `queryItems` 同源（排序尤其）：池的顺序
      // 就是"接下来播什么"，两边不一致时用户点第 3 条，下一条是个毫不相干的东西。
      PlaybackQueueRef? queueRef;
      try {
        final queue = PlaybackQueueService.to.openLocalLibrary(
          sourceId: widget.sourceId,
          order: widget.order,
          favoritedOnly: widget.favoritedOnly,
          title: widget.queueTitle,
        );
        queueRef = PlaybackQueueRef(
          queueId: queue.queueId,
          currentItemId: item.id,
        );
      } catch (e) {
        // 建池失败（读库出错、服务还没起来）不该拦住播放：照旧只带播放目标过去，
        // 无非是这一次没有「下一个」。同 `local_folder_browse_page._openVideo`。
        LogUtils.e('本机文件墙建播放池失败', tag: 'LocalMediaWall', error: e);
      }

      await NaviService.openLocalVideo(
        localPath: item.resolvePlaybackTarget(),
        localLibraryItemId: item.id,
        playbackQueueRef: queueRef,
        original: original,
      );
    } else {
      // ⛔ 不能只拿 [_items]：那只是已经翻出来的几页（每页 [_pageSize]），
      // 相册会在第 120 张戛然而止。与目录页同一口径：按这一栏的排序现读路径，
      // 上限防一个几十万张的库一次性把路径全读进内存。
      var rows = [for (final e in _items) (id: e.id, path: e.path)];
      try {
        final all = _repo.itemPathsPage(
          kind: widget.kind,
          sourceId: widget.sourceId,
          order: widget.order,
          favoritedOnly: widget.favoritedOnly,
          // 大图页滑过去的就是网格上搜出来的这几张。
          nameQuery: _nameQuery,
          limit: _imageViewerLimit,
        );
        if (all.isNotEmpty) rows = all;
      } catch (e) {
        LogUtils.w('读取大图页路径失败: $e', 'LocalMediaWall');
      }
      final loaded = {for (final e in _items) e.id: e};
      // 还没翻出来的 NAS 图一次批量查回（分片 `id IN (…)`）。⛔ 别逐条 getItem：
      // 「所有图片」里几千张 NAS 图就是几千次同步查询，点一下要卡一会儿。
      final missingIds = <String>[
        for (final row in rows)
          if (DavPath.isDav(row.path) && !loaded.containsKey(row.id)) row.id,
      ];
      final fetched = missingIds.isEmpty
          ? const <String, LocalMediaItem>{}
          : _repo.getItemsByIds(missingIds);
      if (!mounted) return;
      openLocalImageViewer(
        context,
        [for (final row in rows) row.path],
        item.path,
        // 墙上可能混着好几个源（「所有图片」），NAS 图按条目各自的源连。
        davItems: {
          for (final row in rows)
            if (DavPath.isDav(row.path))
              row.path: ?(loaded[row.id] ?? fetched[row.id]),
        },
      );
    }
  }

  Future<void> _showItemMenu(
    BuildContext anchorContext,
    LocalMediaItem item,
  ) async {
    await showLocalMediaItemMenu(
      anchorContext: anchorContext,
      item: item,
      onPlay: ({required bool original}) => _openItem(item, original: original),
      onChanged: () {
        if (!mounted) return;
        // ⛔ 这里**不再**分「精选 / 非精选」：精选那一路已经由
        // [LocalMediaRepository.favoriteChange] 统一收（见 [_onFavoriteChanged]），
        // 而且必须由它收——在这里只处理「恰好是我这一栏点的」，别的栏目点的星
        // 就漏了，这正是「加了精选切过去不显示」的成因。
        // 剩下的（换封面）都是行内变化：就地把那一行换成库里的新版本。
        final index = _items.indexWhere((e) => e.id == item.id);
        if (index < 0) return;
        final latest = _repo.getItem(item.id);
        if (latest == null) return;
        setState(() => _items[index] = latest);
      },
      onDeleted: (deletedItem) {
        if (!mounted) return;
        setState(() {
          final before = _items.length;
          _items.removeWhere((e) => e.id == deletedItem.id);
          // 同 [_pruneMissing]：结果集缩短了，游标跟着退，否则下一页漏条。
          _offset = math.max(0, _offset - (before - _items.length));
        });
      },
    );
  }

  /// 跨源的栏（没限定 [LocalMediaWall.sourceId]）里有没有 NAS 源。
  ///
  /// NAS 只收录打开过的那几层（整树后台扫描不在本期），聚合栏里天然缺一块——
  /// 不说一声的话，用户会以为 NAS 上深处的视频丢了。
  bool _hasRemoteSource = false;

  /// 大图页一次最多带多少张（同目录页的 `_imageViewerLimit`）。
  static const int _imageViewerLimit = 5000;

  String? get _nameQuery => widget.nameQuery.isEmpty ? null : widget.nameQuery;

  String get _emptyText {
    final b = slang.t.localMedia.browse;
    if (widget.nameQuery.isNotEmpty) {
      return b.searchNoResult(query: widget.nameQuery);
    }
    if (widget.sourceId == kDownloadsSourceId) {
      return b.emptyDownloadedVideos;
    }
    if (widget.favoritedOnly) {
      return b.emptyFavorites;
    }
    if (widget.kind == LocalMediaItemKind.video) {
      return b.emptyAllVideos;
    }
    return b.emptyAllImages;
  }

  IconData get _emptyIcon {
    if (widget.sourceId == kDownloadsSourceId) {
      return Icons.download_done_outlined;
    }
    if (widget.favoritedOnly) {
      return Icons.star_outline;
    }
    if (widget.kind == LocalMediaItemKind.video) {
      return Icons.video_library_outlined;
    }
    return Icons.photo_library_outlined;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final metrics = LocalGridMetrics.media(constraints.maxWidth - 32);

        return RefreshIndicator(
          displacement: widget.headerExtent,
          onRefresh: () async => _reloadFromDb(),
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(height: widget.headerExtent + 12),
              ),
              // ⛔ 出现与消失都要有动画：sliver 常驻，有无交给 [LocalRevealBox]
              // （高度让位 + 淡入淡出），别再写回 `if (...) SliverToBoxAdapter`。
              SliverToBoxAdapter(
                child: LocalRevealBox(
                  visible: _hasRemoteSource && widget.sourceId == null,
                  // 一行图标 + 字，没有玻璃件：整块透明度即可。
                  builder: (context, m) => SettledOpacity(
                    opacity: m,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 16,
                            color: Theme.of(context).colorScheme.outline,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              slang.t.localMedia.nasAggregateHint,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // ⛔ 判据只能是 `_items.isEmpty`，别再往里加 `!_loading`：
              // [_loadMore] 全程同步（sqlite3 是同步调用），`finally` 在同一个
              // 微任务里就把 `_loading` 复位了，外面**永远**观察不到它为 true。
              // 写成 `_items.isEmpty && !_loading` 会让人以为这里挡住了加载中的
              // 闪烁，其实那个条件恒等于前一半，纯属误导。
              if (_items.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  // 空态挂上来时淡入（筛到没东西、删掉最后一条），不是啪一下换屏。
                  // 图标与字走透明度；「添加来源」是玻璃件，走 materialize（⛔ 别
                  // 把它也包进透明度层，见 [LocalRevealBox] 的文档）。
                  child: GlassReveal(
                    visible: true,
                    slideFrom: const Offset(0, 0.04),
                    builder: (context, m) => Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SettledOpacity(
                              opacity: m.clamp(0.0, 1.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _emptyIcon,
                                    size: 64,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.outline,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    _emptyText,
                                    textAlign: TextAlign.center,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            if (widget.onAddSource case final onAdd?
                                when widget.nameQuery.isEmpty) ...[
                              const SizedBox(height: 16),
                              Builder(
                                builder: (anchorContext) => GlassButtonGroup(
                                  materialize: m,
                                  children: [
                                    GlassTextActionButton(
                                      label: slang.t.localMedia.addSource,
                                      emphasized: true,
                                      onPressed: () => onAdd(anchorContext),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  // 定高网格，不是瀑布流：见 [LocalMediaItemCard] 的类文档。
                  sliver: SliverGrid(
                    gridDelegate: widget.kind == LocalMediaItemKind.image
                        ? metrics.squareDelegate()
                        : metrics.delegate(
                            LocalMediaItemCard.extentFor(
                              context,
                              metrics.cellWidth,
                              widget.kind,
                            ),
                          ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = _items[index];
                      return LocalMediaItemCard(
                        item: item,
                        onOpen: () => _openItem(item),
                        onMenu: (anchorContext) =>
                            _showItemMenu(anchorContext, item),
                      );
                    }, childCount: _items.length),
                  ),
                ),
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
}

/// 本机文件页里列表顶上一块「有 ↔ 无」的内容（提示行、横幅、建议条）：高度
/// 平滑让位 + 轻微位移，内容的显隐由 [builder] 拿到的 `materialize` 去做。
/// 首页、目录页、媒体墙共用这一只。
///
/// 与目录页搜索范围栏同一套写法（`AnimatedSize` + [GlassReveal]）：退场时先跑
/// 完 [GlassReveal]（之后整只不建），外层再把高度收掉；入场反过来。
///
/// [builder] 拿到的 `materialize`（0→1）怎么用：
/// - 里面有玻璃件：透传给玻璃件的 `materialize`，文字 / 图标 / 底色的淡入走颜色
///   通道（`withValues(alpha: …)`）——⛔ 别在玻璃件外面套透明度层，α∈(0,1)
///   时折射是断的（见 `test/glass_style_guard_test.dart` 那条零容忍）；
/// - 里面没有玻璃件：整块套 [SettledOpacity] 即可。
///
/// ⛔ 用法是「sliver 常驻、有无交给 [visible]」：别再写回
/// `if (...) SliverToBoxAdapter(...)`，那样出现与消失都是硬切。
///
/// ⛔ 首帧就 [visible] 的那一块也会淡入一次（[GlassReveal] 的补间从 0 起跑）。
/// 进页时它随路由一起进场，看不出来；不想要这一下的地方别用它。
class LocalRevealBox extends StatelessWidget {
  const LocalRevealBox({
    super.key,
    required this.visible,
    required this.builder,
  });

  final bool visible;

  /// 只在在场（含退场动画途中）时调用；第二个参数是 0→1 的 `materialize`。
  final Widget Function(BuildContext context, double materialize) builder;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: GlassTokens.motionDuration,
      curve: GlassTokens.motionCurve,
      alignment: Alignment.topCenter,
      child: GlassReveal(
        visible: visible,
        slideFrom: const Offset(0, -0.25),
        builder: (context, m) => builder(context, m.clamp(0.0, 1.0)),
      ),
    );
  }
}

/// [_LocalMediaWallState._pruneMissing] 的后台那一半：返回确认已经消失的条目 id。
///
/// ⛔ 必须使用 `File.existsSync()`，绝对不使用 `statSync()`（后者失败不抛异常、
/// 返回 `type = notFound`、`size = -1` 的哨兵值）。
///
/// ⛔ 顶层函数、只碰参数：跑在另一个 isolate 上。
///
/// 判据（理由见 [_LocalMediaWallState._pruneMissing] 的文档）：文件不在、**但它
/// 所在的目录还在**，才算真没了。目录也读不到就只当没看见——外置存储没挂上、
/// 权限被回收时 `existsSync` 对每一条都返回 false，不分辨就会把整库标成 missing。
List<String> _findGoneLocalItems(List<(String, String)> candidates) {
  final gone = <String>[];
  // 目录可达性按目录缓存，一页里同目录的条目很多，别对同一个目录反复 stat。
  final directoryReachable = <String, bool>{};
  for (final (id, path) in candidates) {
    if (File(path).existsSync()) continue;
    final directory = p.dirname(path);
    final reachable = directoryReachable.putIfAbsent(
      directory,
      () => Directory(directory).existsSync(),
    );
    if (reachable) gone.add(id);
  }
  return gone;
}
