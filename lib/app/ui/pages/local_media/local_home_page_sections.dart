part of 'local_home_page.dart';

/// 首页各块的构建：搜索胶囊、排序控件、头部按钮、来源 / 固定目录两栏、建议条、权限横幅、空态。
///
/// 从 `local_home_page.dart` 原样搬出，只为把那个文件拆小。
extension _LocalHomeSections on _LocalHomePageState {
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
      _LocalHomePageState._tabFavoriteVideos => (
        _favVideoOrder,
        _LocalHomePageState._favVideoSortFields,
        (LocalMediaOrder o) {
          _update(() => _favVideoOrder = o);
          _persistOrder(_LocalHomePageState._sortKeyFavVideos, o);
        },
      ),
      _LocalHomePageState._tabAllVideos => (
        _allVideoOrder,
        _LocalHomePageState._videoSortFields,
        (LocalMediaOrder o) {
          _update(() => _allVideoOrder = o);
          _persistOrder(_LocalHomePageState._sortKeyAllVideos, o);
        },
      ),
      _LocalHomePageState._tabAllImages => (
        _allImageOrder,
        _LocalHomePageState._imageSortFields,
        (LocalMediaOrder o) {
          _update(() => _allImageOrder = o);
          _persistOrder(_LocalHomePageState._sortKeyAllImages, o);
        },
      ),
      _LocalHomePageState._tabDownloadedVideos => (
        _downloadedVideoOrder,
        _LocalHomePageState._videoSortFields,
        (LocalMediaOrder o) {
          _update(() => _downloadedVideoOrder = o);
          _persistOrder(_LocalHomePageState._sortKeyDownloadedVideos, o);
        },
      ),
      // 文件目录 / 常用目录 / 下载完成图库这三栏摆的是**容器**不是条目，没有
      // 「按时长排」这回事，整组排序控件让位（`AnimatedSwitcher` 会收进去）。
      //
      // ⛔ 这三个常量在这里**明写**而不是并进下面那条兜底：它们是这张表唯一
      // 会被编译器检查的地方，加一栏忘了接排序时，改常量的人至少要路过这一行。
      _LocalHomePageState._tabFolders ||
      _LocalHomePageState._tabPinned ||
      _LocalHomePageState._tabDownloadedGalleries => (null, null, null),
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
              _pinnedFolderRows[_LocalHomePageState._pinKey(
                pinned.sourceId,
                pinned.relPath,
              )] ??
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
                _LocalHomePageState._pinKey(pinned.sourceId, pinned.relPath),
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
                    _LocalHomePageState._pinKey(
                      pinned.sourceId,
                      pinned.relPath,
                    ),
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
            pinned: _pinnedKeys.contains(
              _LocalHomePageState._pinKey(source.id, ''),
            ),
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

  Future<void> _showAddMenu(BuildContext anchorContext) async {
    final action = await showGlassMenu<String>(
      anchorContext: anchorContext,
      entries: _addOptions(),
    );
    if (!mounted || action == null) return;
    _runAddAction(action);
  }
}
