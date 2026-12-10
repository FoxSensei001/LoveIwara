part of 'local_folder_browse_page.dart';

/// 目录页的数据装载：子目录、面包屑、条目分页、已下载图库，以及筛选口径。
///
/// 从 `local_folder_browse_page.dart` 原样搬出，只为把那个文件拆小。
extension _LocalFolderBrowseData on _LocalFolderBrowsePageState {
  void _recomputeVisibleChildren() {
    // NAS 例外：它先落这一层、再逐个探子目录（见 `WebDavFolderScanner`），
    // 占位卡片在探完前不写「空的」（计数行对没探过的只留白），挡掉的话首屏就
    // 又回到「等所有子目录探完才出东西」。本机那两千个空目录的问题它没有：
    // NAS 一层最多探 48 个，其余本来就是占位。
    _probedChildren = _scanning && !(_source?.isRemote ?? false)
        ? _children.where((folder) => folder.probedAt != null).toList()
        : _children;
    // 文件夹与图库都**整份在内存里**（`childFolders` 一次查完、图库上限 500），
    // 所以这两类的搜索就地过滤，不必也不该再去打一次库。
    final needle = _query.toLowerCase();
    // ⛔ 只按 `name` 折小写比，**不要**碰 `sortName`：那是自然序 key，数字段被
    // 重写过（`EP5` → `ep015`），拿它比等于给带数字的关键词判死刑。理由的全文在
    // `LocalMediaRepository._itemFilter` 里——两边必须是同一个口径，否则同一个词
    // 文件夹搜得到、文件搜不到。
    _visibleChildren = needle.isEmpty
        ? _probedChildren
        : _probedChildren
              .where((folder) => folder.name.toLowerCase().contains(needle))
              .toList();
    _visibleGalleries = needle.isEmpty
        ? _galleries
        : _galleries
              .where((row) => row.title.toLowerCase().contains(needle))
              .toList();
    _updateToolRowLatch();
    // 子目录 / 图库这一半变了，可能让这一层从「只有一类」变成「混着几类」或反过来
    // ——条目那一半得跟着换口径（整页 ↔ 预览）。⛔ 只在真的变了时重读：这里在
    // 扫描期间随 folderRevision 频繁进来，逐次重查条目就是逐次同步读库。
    if (_loadedFilter != null && _effectiveFilter != _loadedFilter) {
      _loadItems(keepLoaded: true);
    }
  }

  /// 重新从库里读一遍这一层（目录 + 条目），滚动位置不动。
  ///
  /// ⛔ 条目**不许先清空再拉第一页**：那样用户滚到半截时来一次 `changeRevision`，
  /// 列表当场缩回一页，滚动长度塌掉、位置被夹回去。见 [_reloadItemsKeepingLoaded]。
  void _reloadFromDb() {
    if (!mounted) return;
    _update(() {
      _loadInitialData();
      _loadItems(keepLoaded: true);
    });
  }

  /// 目录那一半（来源、这一层、子目录、置顶）+ 面包屑。不碰条目，不碰已下载图库。
  void _loadInitialData() {
    _loadFolderData();
    _loadBreadcrumb();
  }

  /// 目录行那一半。`folderRevision` 只走这里。
  void _loadFolderData() {
    _source = _repo.getSource(widget.sourceId);
    _folder = _repo.getFolder(
      sourceId: widget.sourceId,
      relPath: widget.relPath,
    );
    _children = _folder != null
        ? _repo.childFolders(
            sourceId: widget.sourceId,
            parentRelPath: widget.relPath,
            // 开关关着时，被隐藏的子目录**在仓储层就被滤掉了**（见
            // `childFolders` 的文档）：这一页不必也不该自己再过滤一遍。
            includeHidden: _showHidden,
          )
        : const <LocalMediaFolder>[];
    _hiddenRelPaths = _repo.hiddenRelPaths(widget.sourceId);
    _isHidden = _hiddenRelPaths.contains(widget.relPath);
    _recomputeVisibleChildren();
    _reloadPinnedKeys();
  }

  /// 面包屑只随 `(sourceId, relPath)` 变，目录行的封面 / 计数变化与它无关。
  void _loadBreadcrumb() {
    _breadcrumb = _repo.breadcrumb(
      sourceId: widget.sourceId,
      relPath: widget.relPath,
    );
  }

  /// 这一层此刻该有哪些条目：按 [_filter] 决定读哪一类、读多少。
  ///
  /// [keepLoaded] ＝ 「别把用户已经翻出来的几页缩回去」。扫描落批 / 封面回填那条
  /// `changeRevision` 信号走这里，它随时可能在用户滚到第 500 条时到来——重拉第一页
  /// 的话列表当场缩短，滚动长度塌掉、位置被夹回顶上。
  void _loadItems({bool keepLoaded = false}) {
    if (_loading) return;
    _loading = true;
    try {
      // 两类计数各查一次。⛔ 不能拿 `_videos.length` 当总数：它只是已经翻出来的
      // 那几页，而「查看全部 1243 张」里的 1243 必须是真的总数。
      _videoTotal = _countOf(LocalMediaItemKind.video, withQuery: false);
      _imageTotal = _countOf(LocalMediaItemKind.image, withQuery: false);
      if (_query.isEmpty) {
        _videoCount = _videoTotal;
        _imageCount = _imageTotal;
      } else {
        _videoCount = _countOf(LocalMediaItemKind.video, withQuery: true);
        _imageCount = _countOf(LocalMediaItemKind.image, withQuery: true);
      }

      // ⛔ 先确认「当前这一档还存在吗」，再决定读什么。
      //
      // 筛在"视频"档时把最后一个视频删掉（或者重扫之后这一类整个没了），这一档就
      // 成了一张不存在的门牌：筛选胶囊上那一段消失、高亮兜底跳回「全部」，而
      // `_filter` 还指着 videos，于是 [_currentViewIsEmpty] 为真、整屏写着
      // 「这个文件夹是空的」——可这一层还有两百个子文件夹。
      if (!_filterStillExists) _filter = _BrowseFilter.all;

      final effective = _effectiveFilter;
      _loadedFilter = effective;
      switch (effective) {
        case _BrowseFilter.all:
          // 预览：两类各读一小撮，不翻页。
          _LocalFolderBrowsePageState._replace(
            _videos,
            _queryPage(
              LocalMediaItemKind.video,
              0,
              _LocalFolderBrowsePageState._previewLoadCap,
            ),
          );
          _LocalFolderBrowsePageState._replace(
            _images,
            _queryPage(
              LocalMediaItemKind.image,
              0,
              _LocalFolderBrowsePageState._previewLoadCap,
            ),
          );
          _cursorOffset = 0;
          _exhausted = true;
        case _BrowseFilter.videos:
          final limit = keepLoaded
              ? math.max(_LocalFolderBrowsePageState._pageSize, _videos.length)
              : _LocalFolderBrowsePageState._pageSize;
          _LocalFolderBrowsePageState._replace(
            _videos,
            _queryPage(LocalMediaItemKind.video, 0, limit),
          );
          _images.clear();
          _cursorOffset = _videos.length;
          _exhausted = _videos.length >= _videoCount;
        case _BrowseFilter.images:
          final limit = keepLoaded
              ? math.max(_LocalFolderBrowsePageState._pageSize, _images.length)
              : _LocalFolderBrowsePageState._pageSize;
          _LocalFolderBrowsePageState._replace(
            _images,
            _queryPage(LocalMediaItemKind.image, 0, limit),
          );
          _videos.clear();
          _cursorOffset = _images.length;
          _exhausted = _images.length >= _imageCount;
        case _BrowseFilter.folders:
        case _BrowseFilter.galleries:
          // 这两类整份在内存里（见 [_recomputeVisibleChildren]），一条库都不用查。
          _videos.clear();
          _images.clear();
          _cursorOffset = 0;
          _exhausted = true;
      }
      _updateToolRowLatch();
    } finally {
      _loading = false;
    }
  }

  /// 这一层**实际**按哪一档来读、来画。
  ///
  /// 停在「全部」、而这一层只有一类东西（只有视频 / 只有子文件夹 / 只有图库…）时，
  /// 预览就没有意义了：两行之后挂一条「查看全部」，逼用户多点一下才看得到其余的——
  /// 可这一层根本没有别的东西要让位。这时直接当成那一档：完整列表、可翻页。
  ///
  /// ⛔ 只改读法与画法，**不改 [_filter]**：这一层后来又多出第二类东西（扫描落批、
  /// 图库异步读回来）时，要自动回到预览，而不是被钉在某一档上。筛选胶囊此时本来
  /// 就不出现（只有「全部」+ 一段，见 build 里的 `showSegments`）。
  /// 口径与 [_segments] 一致：看不带搜索词的总数。
  _BrowseFilter get _effectiveFilter {
    if (_filter != _BrowseFilter.all) return _filter;
    final present = <_BrowseFilter>[
      if (_probedChildren.isNotEmpty) _BrowseFilter.folders,
      if (_galleries.isNotEmpty) _BrowseFilter.galleries,
      if (_videoTotal > 0) _BrowseFilter.videos,
      if (_imageTotal > 0) _BrowseFilter.images,
    ];
    return present.length == 1 ? present.single : _BrowseFilter.all;
  }

  /// 当前这一档筛选在这一层还有没有对应的东西。
  ///
  /// 口径必须与 [_segments] 里"哪几段在场"**一字不差**：段没了而 `_filter` 还指着
  /// 它，就是一张点不回去的门牌。同样用不带搜索词的总数——搜不到结果是"这次没搜着"，
  /// 不是"这一类不存在"，那时候该留在这一档让用户改词。
  bool get _filterStillExists => switch (_filter) {
    _BrowseFilter.all => true,
    _BrowseFilter.folders => _probedChildren.isNotEmpty,
    _BrowseFilter.galleries => _galleries.isNotEmpty,
    _BrowseFilter.videos => _videoTotal > 0,
    _BrowseFilter.images => _imageTotal > 0,
  };

  int _countOf(LocalMediaItemKind kind, {required bool withQuery}) {
    return _repo.countItems(
      sourceId: widget.sourceId,
      kind: kind,
      folderPath: _folder?.folderPath,
      nameQuery: withQuery ? _query : null,
      includeSubfolders: withQuery && _searchingSubtree,
    );
  }

  List<LocalMediaItem> _queryPage(
    LocalMediaItemKind kind,
    int offset,
    int limit,
  ) {
    return _repo.queryItems(
      sourceId: widget.sourceId,
      kind: kind,
      order: _order,
      folderPath: _folder?.folderPath,
      nameQuery: _query.isEmpty ? null : _query,
      includeSubfolders: _searchingSubtree,
      offset: offset,
      limit: limit,
    );
  }

  /// 「已下载」根层那一格格图库。
  ///
  /// ⛔ 只在进页、换层、下拉刷新时调：它是一次 500 条的任务表查询 + 整批 JSON
  /// 解析，挂在 `changeRevision` / `folderRevision` 上的话，扫描落批、封面回填
  /// 每来一次就重拉一遍——而这些信号跟下载任务表毫无关系。
  Future<void> _loadDownloadedGalleries() async {
    if (!_showsDownloadedGalleries) {
      // 作废可能还在飞的那一次（换层前发出去的），它回来时不许再把图库塞回来。
      // 直接赋值不 setState：调用方（换层 / 刷新）紧接着就会重建。
      _galleryGeneration++;
      _galleries = const <DownloadedGalleryRow>[];
      _visibleGalleries = const <DownloadedGalleryRow>[];
      return;
    }
    if (!Get.isRegistered<DownloadService>()) return;
    final generation = ++_galleryGeneration;
    try {
      // 已下载的图库超过 500 个时这一页只画前 500 个——那一栏「下载完成图库」是分页的，去那儿看全部。
      final tasks = await DownloadService.to.repository
          .getCompletedDownloadTasks(
            offset: 0,
            limit: 500,
            mediaType: 'gallery',
          );
      if (!mounted || generation != _galleryGeneration) return;
      final rows = await DownloadedGalleryRow.parseAllInBackground(tasks);
      if (!mounted || generation != _galleryGeneration) return;
      _update(() {
        _galleries = rows;
        _recomputeVisibleChildren();
      });
    } catch (e, s) {
      LogUtils.e(
        '读取已下载图库失败',
        tag: 'LocalFolderBrowsePage',
        error: e,
        stackTrace: s,
      );
      if (!mounted || generation != _galleryGeneration) return;
      _update(() {
        _galleries = const <DownloadedGalleryRow>[];
        _recomputeVisibleChildren();
      });
    }
  }

  /// 翻下一页。**只有**视频档与图片档有下一页可翻（见 [_loadItems] 的注释）。
  void _loadMore() {
    if (_loading || _exhausted) return;
    final kind = switch (_effectiveFilter) {
      _BrowseFilter.videos => LocalMediaItemKind.video,
      _BrowseFilter.images => LocalMediaItemKind.image,
      _ => null,
    };
    if (kind == null) return;

    _loading = true;
    try {
      final items = _queryPage(
        kind,
        _cursorOffset,
        _LocalFolderBrowsePageState._pageSize,
      );
      (kind == LocalMediaItemKind.video ? _videos : _images).addAll(items);
      _cursorOffset += items.length;
      if (items.length < _LocalFolderBrowsePageState._pageSize) {
        _exhausted = true;
      }
    } finally {
      _loading = false;
    }

    if (mounted) {
      _update(() {});
    }
  }

  /// 存档格式 `字段:asc|desc`。老版本存的是 [LocalMediaSort] 的名字，照旧认。
  LocalMediaOrder _restoreOrder() {
    if (!Get.isRegistered<ConfigService>()) {
      return _LocalFolderBrowsePageState._defaultOrder;
    }
    final stored =
        Get.find<ConfigService>()[ConfigKey.LOCAL_MEDIA_BROWSE_SORT_KEY];
    if (stored is! String) return _LocalFolderBrowsePageState._defaultOrder;
    const legacy = <String, LocalMediaOrder>{
      'nameAsc': _LocalFolderBrowsePageState._defaultOrder,
      'modifiedDesc': LocalMediaOrder(LocalMediaSortField.modified),
      'sizeDesc': LocalMediaOrder(LocalMediaSortField.size),
    };
    if (legacy[stored] case final order?) return order;
    final parts = stored.split(':');
    if (parts.length != 2) return _LocalFolderBrowsePageState._defaultOrder;
    for (final field in _LocalFolderBrowsePageState._browseSortFields) {
      if (field.name == parts[0]) {
        return LocalMediaOrder(field, ascending: parts[1] == 'asc');
      }
    }
    return _LocalFolderBrowsePageState._defaultOrder;
  }

  void _persistOrder(LocalMediaOrder order) {
    if (!Get.isRegistered<ConfigService>()) return;
    Get.find<ConfigService>()[ConfigKey.LOCAL_MEDIA_BROWSE_SORT_KEY] =
        '${order.field.name}:${order.ascending ? 'asc' : 'desc'}';
  }
}
