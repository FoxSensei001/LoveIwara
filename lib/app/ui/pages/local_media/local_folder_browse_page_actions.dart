part of 'local_folder_browse_page.dart';

/// 目录页的操作：打开视频 / 图片、条目菜单、目录封面、固定、位置与更多菜单、移除来源、补授权限。
///
/// 从 `local_folder_browse_page.dart` 原样搬出，只为把那个文件拆小。
extension _LocalFolderBrowseActions on _LocalFolderBrowsePageState {
  /// [original]：有补帧成品时也播原片（菜单里的「播放原视频」）。
  Future<void> _openVideo(LocalMediaItem item, {bool original = false}) async {
    if (!item.isPlayableNow) {
      // 不许只丢一句「不在磁盘上了」：说清是哪种找不到、给出路（重扫 / 认领
      // 改名件 / 移除记录）。找回来了就直接打开找回的那一条。
      final found = await showLocalItemMissingDialog(item);
      if (mounted) _reloadFromDb();
      if (found == null || !mounted) return;
      item = found;
    }
    // 按**当前这一层目录**建池，让播放器底栏的「下一个」和播完续播都留在同目录里。
    //
    // ⛔ 排序必须是页面此刻正在用的那一档（[_order]），不能图省事写死一个默认值：
    // 排序是池身份的一部分（见 `PlaybackQueueService.localLibraryQueueId` 与
    // `LocalLibraryPlaybackQueue` 的类注释）。池按添加时间排、列表按名称排的话，
    // 用户点第 3 集，「下一个」会是个毫不相干的东西。
    //
    // `folderPath` 传 `_folder?.folderPath`——和本页列条目时用的是同一个值
    // （见 [_loadMore]），退化分支（`_folder == null`，见类注释）自然落成
    // 「整个来源的扁平列表」，与页面显示的范围仍旧一致。
    // ⚠️ 搜索着的时候池里仍是**整层**的视频，不是搜出来的那几条：池的身份只由
    // （来源 + 目录 + 排序）构成，没有"关键词"这一维，硬塞进去等于给每个关键词
    // 造一个池。代价是此刻按「下一个」可能跳到一条没在列表里的视频——比起为一次
    // 临时的查找污染池身份（它还要被播放器、抽屉、XR 面板三处认），这是轻的那头。
    PlaybackQueueRef? queueRef;
    try {
      final queue = PlaybackQueueService.to.openLocalLibrary(
        sourceId: widget.sourceId,
        // 「含子文件夹」搜出来的可能在下面某一层：池按它自己那一层建，
        // 否则池里根本没有它，「下一个」无从谈起。
        folderPath: _searchingSubtree ? item.folderPath : _folder?.folderPath,
        // 名称正序时仍按老的 `nameAsc` 建池：播放器抽屉与 XR 面板开目录池时
        // 写死的就是它（池身份含排序），同一个目录两种写法会变成两个池。
        sort: LocalMediaSort.nameAsc,
        order: _order == _LocalFolderBrowsePageState._defaultOrder
            ? null
            : _order,
        title: _queueTitle,
      );
      queueRef = PlaybackQueueRef(
        queueId: queue.queueId,
        currentItemId: item.id,
      );
    } catch (e) {
      // 建池失败（读库出错、服务还没起来）不该拦住播放：照旧只带播放目标过去，
      // 无非是这一次没有「下一个」。
      LogUtils.e('本机目录建播放池失败', tag: 'LocalFolderBrowsePage', error: e);
    }

    await NaviService.openLocalVideo(
      localPath: item.resolvePlaybackTarget(),
      localLibraryItemId: item.id,
      playbackQueueRef: queueRef,
      original: original,
    );
  }

  void _openImage(LocalMediaItem item) {
    var rows = <({String id, String path})>[];
    try {
      rows = _repo.itemPathsPage(
        kind: LocalMediaItemKind.image,
        sourceId: widget.sourceId,
        folderPath: _folder?.folderPath,
        order: _order,
        // 搜索着的时候，相册里也只该有搜出来的那几张：网格上看得见的是什么，
        // 左右滑过去的就该是什么。
        nameQuery: _query.isEmpty ? null : _query,
        includeSubfolders: _searchingSubtree,
        limit: _LocalFolderBrowsePageState._imageViewerLimit,
      );
    } catch (e) {
      LogUtils.w('读取大图页路径失败: $e', 'LocalFolderBrowsePage');
    }
    var paths = rows.map((row) => row.path).toList();
    if (paths.isEmpty) {
      rows = [for (final e in _images) (id: e.id, path: e.path)];
      paths = _images.map((e) => e.path).toList();
    }
    // NAS 图：大图页要知道每张属于哪台 NAS、指纹是多少（缓存键），按 id 取回整条。
    // 本地目录不走这一趟。
    Map<String, LocalMediaItem>? davItems;
    if (DavPath.isDav(item.path)) {
      // 已经翻出来的直接用，其余一次批量查回（分片 `id IN (…)`）。⛔ 别逐条
      // getItem：上限 [_imageViewerLimit] 张就是 5000 次同步查询，点一下卡一会儿。
      final loaded = {for (final e in _images) e.id: e, item.id: item};
      final fetched = _repo.getItemsByIds([
        for (final row in rows)
          if (!loaded.containsKey(row.id)) row.id,
      ]);
      davItems = {};
      for (final row in rows) {
        final full = loaded[row.id] ?? fetched[row.id];
        if (full != null) davItems[row.path] = full;
      }
    }
    openLocalImageViewer(context, paths, item.path, davItems: davItems);
  }

  /// 长按一个文件 → 「设置封面」（只有视频有）与「删除」。
  ///
  /// ⛔ 这两条是有门槛的，别顺手往里加。这张卡上曾经挂过「预览」和「移到分类」，
  /// 两个都是把下载列表的语义搬到了本机文件上，已经整只删掉（见
  /// `local_media_item_card.dart` 的类文档）。留下来的这两条都是**文件管理器本来
  /// 就该有**的动作：一个改磁盘上的文件，一个改这条内容的门面。
  ///
  /// 「设置封面」只给视频：图片自己就是封面，给它挑封面没有意义。
  Future<void> _showItemMenu(
    BuildContext anchorContext,
    LocalMediaItem item,
  ) async {
    final folderCoverSource = _folderCoverSourceOf(item);
    await showLocalMediaItemMenu(
      anchorContext: anchorContext,
      item: item,
      folderCoverSource: folderCoverSource,
      onPlay: ({required bool original}) =>
          _openVideo(item, original: original),
      // 就站在这个目录里，「在文件夹中显示」是原地踏步。
      showRevealInFolder: false,
      onSetAsFolderCover: folderCoverSource != null
          ? () => _setFolderCover(folderCoverSource)
          : null,
      onChanged: () {
        if (mounted) _reloadFromDb();
      },
      onDeleted: (deletedItem) {
        if (!mounted) return;
        _update(() {
          final videosBefore = _videos.length;
          final imagesBefore = _images.length;
          _videos.removeWhere((e) => e.id == deletedItem.id);
          _images.removeWhere((e) => e.id == deletedItem.id);
          final removedVideos = videosBefore - _videos.length;
          final removedImages = imagesBefore - _images.length;
          // 结果集缩短了：**正在翻页的那一类**删掉几条游标就退几条，否则下一页漏条。
          final removed = _effectiveFilter == _BrowseFilter.videos
              ? removedVideos
              : _effectiveFilter == _BrowseFilter.images
              ? removedImages
              : 0;
          _cursorOffset = math.max(0, _cursorOffset - removed);
          // 计数跟着走：不减的话「查看全部 96 个」会一直比实际多，而那一档点进去
          // 只有 95 条——一个永远对不上的数字比没有数字更让人疑心。
          _videoTotal = math.max(0, _videoTotal - removedVideos);
          _imageTotal = math.max(0, _imageTotal - removedImages);
          _videoCount = math.max(0, _videoCount - removedVideos);
          _imageCount = math.max(0, _imageCount - removedImages);
          // 删掉的正好是这一档的最后一条：这一档就此不存在了，得退回「全部」，
          // 否则筛选胶囊上那一段消失、整屏却报「这个文件夹是空的」（而这一层
          // 可能还有两百个子文件夹）。[_loadItems] 里那道归一化会接手。
          if (!_filterStillExists || _effectiveFilter != _loadedFilter) {
            _loadItems();
          }
        });
      },
    );
  }

  /// 拿这一条当目录封面时用哪张图。
  ///
  /// 图片就是它自己；视频用卡片上正显示的那张（[LocalMediaItem.coverImagePath]：
  /// 自定义封面 > sidecar > 抓帧缓存）——⛔ 别在这里另写一份优先级，卡片上看到
  /// 的和设成目录封面的必须是同一张。
  /// 视频还没派生出封面时返回 null——那一条菜单干脆不出现，比出现了点下去没反应好。
  String? _folderCoverSourceOf(LocalMediaItem item) {
    if (_folder == null) return null;
    // NAS 图片的 path 是 `dav:/…`，设成目录封面会被 `Image.file` 画成碎图；
    // 它能用的只有拉进本机缓存的那张（coverImagePath 已按此分流）。
    if (item.kind == LocalMediaItemKind.image && !DavPath.isDav(item.path)) {
      return item.path.isEmpty ? null : item.path;
    }
    final cover = item.coverImagePath;
    return cover == null || cover.isEmpty ? null : cover;
  }

  void _setFolderCover(String coverPath) {
    final ok = _repo.setFolderCover(
      sourceId: widget.sourceId,
      relPath: widget.relPath,
      coverPath: coverPath,
    );
    if (!mounted) return;
    if (ok) {
      showAppToast(slang.t.localMedia.browse.folderCoverSet);
      _update(_loadFolderData);
    }
  }

  /// 顶栏那颗 ☆：「设为常用 / 取消常用」的快捷键。
  ///
  /// ⛔ 它和 ⋮ 菜单里那一条是**同一份实现**（[LocalFolderActions.handle]），不许
  /// 在这里再写一遍置顶逻辑——两份各自算 `sortOrder`、各自发 toast，改一处另一处
  /// 就开始说不一样的话。这里只负责"按下去"这件事。
  void _togglePin() {
    if (_folder == null) return;
    unawaited(_folderActions.handle(context, _isPinned ? 'unpin' : 'pin'));
  }

  /// 这一层目录能做的事，与**外面那张卡的 ⋮ 一模一样**（见 [LocalFolderActions]
  /// 的类注释）。顶栏那颗 ☆ 只是「设为常用」的快捷键，不是它的唯一入口。
  LocalFolderActions get _folderActions => LocalFolderActions(
    sourceId: widget.sourceId,
    relPath: widget.relPath,
    folderPath: _folder?.folderPath,
    pinned: _isPinned,
    coverPinned: _folder?.coverPinned ?? false,
    hidden: _isHidden,
    displayName: (_folder == null || _folder!.name.isEmpty)
        ? (_source?.displayName ?? '')
        : _folder!.name,
    canRescan: _source != null && Get.isRegistered<LocalMediaScanService>(),
    // 「移除来源」：只要当前脚下这个源不是内建源，随时支持从浏览页中移除。
    // 删完后 pop 弹回外层页面。
    onRemove: (_source != null && !_source!.isBuiltIn)
        ? () => unawaited(_removeThisSource())
        : null,
    // ⛔ 删的就是脚下这一层：留在原地是一屏空壳，而顶栏那些动作还都点得动
    // （同 [_removeThisSource] 里那条 pop 的理由）。
    onDeleted: () {
      if (mounted) appRouter.pop();
    },
    // 刚把**脚下这一层**藏起来：开关开着就留在原地（卡片会变半透明，取消隐藏
    // 的路还在原处），关着就得走——按约定这一层此刻不该存在，留着就是一页
    // 「从目录树里再也走不回来」的内容。
    onHidden: () {
      if (!mounted) return;
      if (_showHidden) {
        _update(_loadFolderData);
      } else {
        appRouter.pop();
      }
    },
    onChanged: () {
      if (!mounted) return;
      _update(_loadFolderData);
    },
  );

  /// 在自己这一页上把脚下这个源删掉，然后把自己弹掉。
  ///
  /// ⛔ 删完必须 pop：这一页的全部内容都来自那个源，留在原地就是一屏"来源已经不
  /// 在了"的空壳，而且顶栏那些动作还都点得动。
  Future<void> _removeThisSource() async {
    final source = _source;
    if (source == null) return;
    final removed = await confirmAndRemoveLocalSource(
      context: context,
      source: source,
    );
    if (!removed || !mounted) return;
    // ⛔ 不止弹自己：一路点进来时，下面几层也全是这个源的目录页，只弹一层就落进
    // 上一层的空壳（同上）。把栈顶连着的、属于这个源的目录页一口气弹掉，回到
    // 进这个源之前的那一页（通常是首页）。
    final navigator = Navigator.of(context);
    final doomed = _LiveBrowsePages.routesOfSource(source.id);
    final route = ModalRoute.of(context);
    if (route == null || !doomed.contains(route) || !route.isCurrent) {
      appRouter.pop();
      return;
    }
    navigator.popUntil((r) => r.isFirst || !doomed.contains(r));
  }

  Future<void> _grantMediaStoreAccess() async {
    final source = _source;
    if (source == null || _requestingAccess) return;
    _update(() => _requestingAccess = true);
    try {
      final granted = await PermissionService.to.requestMediaStoreAccess();
      if (!mounted) return;
      if (!granted) {
        showAppToast(
          slang.t.localMedia.mediaStorePermissionDenied,
          type: AppToastType.error,
        );
        return;
      }
      await _scanThisFolder();
    } finally {
      if (mounted) _update(() => _requestingAccess = false);
    }
  }
}
