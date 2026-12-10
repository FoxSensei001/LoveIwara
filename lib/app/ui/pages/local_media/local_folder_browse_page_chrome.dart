part of 'local_folder_browse_page.dart';

/// 目录页的工具行与提示：筛选分段、搜索范围条、重扫 / 权限提示、分区标题。
///
/// 从 `local_folder_browse_page.dart` 原样搬出，只为把那个文件拆小。
extension _LocalFolderBrowseChrome on _LocalFolderBrowsePageState {
  Widget _buildMediaStoreAccessHint(BuildContext context) => _buildNotice(
    context,
    visible: _needsMediaStoreAccess,
    text: slang.t.localMedia.mediaStorePermissionNeeded,
    actionLabel: slang.t.localMedia.mediaStoreGrantAction,
    onAction: _requestingAccess
        ? null
        : () => unawaited(_grantMediaStoreAccess()),
  );

  Widget _buildRescanHint(BuildContext context) {
    final canRescan =
        _source != null && Get.isRegistered<LocalMediaScanService>();
    return _buildNotice(
      context,
      visible: _needsRescanForTree,
      text: slang.t.localMedia.browse.notScannedYet,
      actionLabel: canRescan ? slang.t.localMedia.rescan : null,
      onAction: () {
        // 退场动画途中源可能已经没了（这一行还画着、但不接手势）。
        final source = _source;
        if (source != null) {
          unawaited(LocalMediaScanService.to.scanSource(source));
        }
      },
    );
  }

  /// [visible]：sliver 常驻，有无交给 [LocalRevealBox]（出现与消失都带动画）。
  Widget _buildNotice(
    BuildContext context, {
    required bool visible,
    required String text,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: LocalRevealBox(
        visible: visible,
        // 里面有玻璃件：显隐走颜色通道 + materialize，不套透明度层（见
        // [LocalRevealBox] 的文档）。
        builder: (context, m) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Card(
            margin: EdgeInsets.zero,
            elevation: 0,
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.5 * m,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.info_outline,
                    size: 18,
                    color: theme.colorScheme.primary.withValues(alpha: m),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      text,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: m,
                        ),
                      ),
                    ),
                  ),
                  if (actionLabel != null) ...[
                    const SizedBox(width: 8),
                    GlassButtonGroup(
                      materialize: m,
                      children: [
                        GlassTextActionButton(
                          label: actionLabel,
                          emphasized: true,
                          onPressed: onAction,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 「查看全部 N 个 ›」——预览视图里每个区块的收尾。
  ///
  /// ⛔ 它不是"展开这一段"，而是**切到那一档**：展开 1243 张图片仍旧会把下面的
  /// 区块推到天边去，那正是这次要解决的毛病。
  Widget _buildViewAllSliver(String label, _BrowseFilter target) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Align(
          alignment: Alignment.center,
          child: GlassButtonGroup(
            children: [
              GlassTextActionButton(
                label: label,
                onPressed: () => _switchFilter(target),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 顶栏第二行：筛选胶囊 + 搜索。两者**互斥地占用这一行**。
  ///
  /// ⛔ 别想把它们并排塞进去：窄屏上 5 段胶囊本来就要退化成下拉钮，再分一半宽度
  /// 给输入框，剩下的够写三个字。
  Widget _buildToolRow(
    BuildContext context,
    List<({_BrowseFilter filter, String label, IconData icon})> segments,
    bool showSegments, {
    double materialize = 1.0,
  }) {
    final t = slang.t.localMedia.browse;
    final colorScheme = Theme.of(context).colorScheme;

    // 没有可筛的东西（只有一类）时，这一行本来就是为搜索而在的，不必再点一下展开。
    final bool searchTakesRow = _searchOpen || !showSegments;
    Widget searchRow(double materialize) {
      return Row(
        children: [
          Expanded(
            // 取焦层包在玻璃**外面**：内边距在 child 外层，当 child 会漏掉左边
            // 那一条最常被点到的死区（见 [GlassSearchPillTapArea] 的类注释）。
            child: GlassSearchPillTapArea(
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
                      // 跟着材质一起淡入淡出（颜色通道，不建图层）：与筛选行交叉
                      // 显隐的那 200ms 里，它不该满不透明地压在分段胶囊上。
                      color: colorScheme.onSurfaceVariant.withValues(
                        alpha: materialize.clamp(0.0, 1.0),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GlassSearchInputField(
                        controller: _searchController,
                        focusNode: _searchFocus,
                        hintText: t.searchHint,
                        onChanged: _onSearchChanged,
                        // 这里的回车不"提交"——结果早就跟着输入变了。它只是收键盘。
                        onSubmitted: (_) => _searchFocus.unfocus(),
                      ),
                    ),
                    // 有没有字跟着输入框走，而不是跟着页面重建走：⛔ 以前读的是
                    // build 那一刻的 `text`，打第一个字时这一页并不重建（结果要等
                    // 去抖），✕ 要等 260ms 后才冒出来；删光字时同理迟一拍才消失。
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _searchController,
                      builder: (context, value, _) {
                        if (value.text.isEmpty) return const SizedBox.shrink();
                        return IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          tooltip: t.clearSearch,
                          onPressed: () {
                            _searchDebounce?.cancel();
                            _searchController.clear();
                            _update(() {
                              _query = '';
                              _loadItems();
                              _recomputeVisibleChildren();
                            });
                            // 列表从搜索结果缩回第一页，同 [_resetScroll] 的理由。
                            _resetScroll();
                            _searchFocus.requestFocus();
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (showSegments) ...[
            const SizedBox(width: 8),
            GlassButtonGroup(
              materialize: materialize,
              children: [
                GlassIconButton(
                  icon: const Icon(Icons.close),
                  tooltip: t.clearSearch,
                  onPressed: _clearSearch,
                ),
              ],
            ),
          ],
        ],
      );
    }

    Widget segmentsRow(double materialize) {
      final selected = segments.indexWhere((s) => s.filter == _filter);
      return Row(
        children: [
          Expanded(
            child: GlassAdaptiveSegmentedControl(
              materialize: materialize,
              // ⛔ 找不到就落回 0（「全部」）。重扫之后某一类可能整个消失，而
              // `_filter` 还指着它——传 -1 进去分段控件会画不出高亮块。
              selectedIndex: selected < 0 ? 0 : selected,
              onChanged: (index) => _switchFilter(segments[index].filter),
              items: <GlassSegmentItem>[
                for (final segment in segments)
                  GlassSegmentItem(
                    label: segment.label,
                    icon: Icon(segment.icon),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GlassButtonGroup(
            materialize: materialize,
            children: [
              GlassIconButton(
                icon: const Icon(Icons.search),
                tooltip: t.searchInFolder,
                onPressed: () {
                  _update(() => _searchOpen = true);
                  // 展开那一帧输入框还没进树，这一下取焦得等它落位。
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) _searchFocus.requestFocus();
                  });
                },
              ),
            ],
          ),
        ],
      );
    }

    // ⛔ 筛选 ↔ 搜索不许硬切：两行叠在同一格里交叉显隐。显隐走 [GlassReveal]
    // 喂给玻璃件的 `materialize`（材质淡入、不建 Opacity 层，液态折射不断），
    // 与这一行整体出场时乘上的 [materialize] 相乘。不在场的那一行不接手势，
    // 退场跑完整只不建。
    return Stack(
      fit: StackFit.expand,
      children: [
        GlassReveal(
          visible: !searchTakesRow,
          slideFrom: Offset.zero,
          builder: (context, m) => segmentsRow(materialize * m),
        ),
        GlassReveal(
          visible: searchTakesRow,
          slideFrom: Offset.zero,
          builder: (context, m) => searchRow(materialize * m),
        ),
      ],
    );
  }

  /// [showHeaders]：下面紧跟着区块标题（它自带上边距）时，栏底不再多留缝。
  Widget _buildSearchScopeBar(
    BuildContext context, {
    required bool showHeaders,
  }) {
    final t = slang.t.localMedia;
    final colorScheme = Theme.of(context).colorScheme;
    final bool visible = _showsSearchScopeBar;
    final int found =
        _visibleChildren.length +
        _visibleGalleries.length +
        _videoCount +
        _imageCount;
    // 高度收放与材质淡入是两件事：[GlassReveal] 管材质与位移（不建 Opacity
    // 层，液态折射不断），外层 AnimatedSize 让下面的结果平滑让位 / 回填。
    return AnimatedSize(
      duration: GlassTokens.motionDuration,
      curve: GlassTokens.motionCurve,
      alignment: Alignment.topCenter,
      child: GlassReveal(
        visible: visible,
        slideFrom: const Offset(0, -0.25),
        builder: (context, m) => Padding(
          // 栏顶到 header 底缘恒为 [_contentTopGap]，有无区块标题都不跳：
          // 没有标题时列表顶部让位已经带着这道缝，栏就不再加上边距，改由
          // 下边距把首排卡片隔开；有标题时反过来（标题自带上边距）。
          padding: EdgeInsets.fromLTRB(
            16,
            showHeaders ? _LocalFolderBrowsePageState._contentTopGap : 0,
            16,
            showHeaders ? 0 : _LocalFolderBrowsePageState._contentTopGap,
          ),
          child: Row(
            children: [
              Text(
                t.searchResultCount(count: found),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  // 文字的淡入走颜色通道，同 [GlassSurface.materialize]。
                  color: colorScheme.onSurfaceVariant.withValues(alpha: m),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GlassAdaptiveSegmentedControl(
                  alignment: Alignment.centerRight,
                  height: 36,
                  materialize: m,
                  selectedIndex: _searchSubfolders ? 1 : 0,
                  onChanged: (index) {
                    final bool next = index == 1;
                    if (next == _searchSubfolders) return;
                    _update(() {
                      _searchSubfolders = next;
                      if (_query.isNotEmpty) _loadItems();
                    });
                    // 换了范围，结果整只换人、缩回第一页（同 [_resetScroll]）。
                    if (_query.isNotEmpty) _resetScroll();
                  },
                  items: <GlassSegmentItem>[
                    GlassSegmentItem(label: t.searchThisFolderOnly),
                    GlassSegmentItem(label: t.searchIncludeSubfolders),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
