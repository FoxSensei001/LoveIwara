part of 'local_home_page.dart';

/// 首页的数据装载与持久化：来源 / 固定目录 / 图库计数的读取，栏目与排序的记忆，候选目录的探测。
///
/// 从 `local_home_page.dart` 原样搬出，只为把那个文件拆小。
extension _LocalHomeData on _LocalHomePageState {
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
      if (!_LocalHomePageState._coverFileUsable(cover)) {
        // ⛔ 兜底必须问「最新的**有图的**那一条」，不是「最新那一条」。
        // 缩略图是滚进视野才生成的，最新那条十有八九还没有——按它判，一个装着
        // 几十个视频的来源会一直是一张空夹子（2026-09-11 用户报的）。
        cover = null;
        for (final candidate in _repository.sourceCoverCandidates(
          sourceId: source.id,
          limit: 8,
        )) {
          if (_LocalHomePageState._coverFileUsable(candidate)) {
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
    _update(() {
      _sources = sources;
      _sourceStats = stats;
    });
    unawaited(_reloadDownloadedGalleryCount());
  }

  Future<void> _reloadDownloadedGalleryCount() async {
    if (!Get.isRegistered<DownloadService>()) return;
    try {
      final counts = await DownloadService.to.repository
          .getCompletedDownloadCounts(mediaType: 'gallery');
      if (!mounted) return;
      _update(() => _downloadedGalleryCount = counts.total);
    } catch (e) {
      LogUtils.w('读取已下载图库计数失败: $e', _LocalHomePageState._tag);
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
        rows[_LocalHomePageState._pinKey(folder.sourceId, folder.relPath)] =
            row;
      }
    }
    _update(() {
      _pinnedFolders = pinned;
      _pinnedFolderRows = rows;
      _pinnedKeys = <String>{
        for (final folder in pinned)
          _LocalHomePageState._pinKey(folder.sourceId, folder.relPath),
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
            _LocalHomePageState._pinKey(folder.sourceId, folder.relPath),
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

  ConfigService? get _config =>
      Get.isRegistered<ConfigService>() ? Get.find<ConfigService>() : null;

  int _restoreTabIndex() {
    final stored = _config?[ConfigKey.LOCAL_MEDIA_LAST_TAB_KEY];
    // ⛔ 必须夹一次：栏目数量以后改小、或库里那条被写脏时，越界的 initialIndex
    // 会让 TabController 在首帧当场断言崩掉。
    if (stored is int &&
        stored >= 0 &&
        stored < _LocalHomePageState._tabCount) {
      return stored;
    }
    return _LocalHomePageState._tabFolders;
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
    _update(() {});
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
        _LocalHomePageState._probeCandidateRoots,
        kLocalVideoExtensions.toSet(),
      );
      if (!mounted) return;
      // 期间用户可能已经自己加了源——那就不再给建议了。
      if (_hasOwnSources) return;
      _update(() => _cachedCandidates = found);
    } catch (e) {
      LogUtils.w('探测候选目录失败: $e', _LocalHomePageState._tag);
      if (mounted) _update(() => _cachedCandidates = const <String>[]);
    } finally {
      _candidatesPending = false;
    }
  }
}
