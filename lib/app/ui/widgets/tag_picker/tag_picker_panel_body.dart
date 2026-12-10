part of 'tag_picker_panel.dart';

/// 面板的内容区：搜索结果，或者当前页（首页 / 分组页 / 作品页）的标签墙 +
/// 右侧目录条。
///
/// 标签墙是懒加载的：每个小组一个 `SliverMainAxisGroup`（吸顶组名 + 按块懒建
/// 的 `SliverVariedExtentList`），块里才是 `Wrap`。块高由 [TagPageModel] 预先
/// 算准，所以目录跳转、当前组判断都是精确值（算法见 `tag_picker_layout.dart`）。
class _TagPanelBody extends StatefulWidget {
  const _TagPanelBody({
    super.key,
    required this.controller,
    required this.view,
    required this.query,
    required this.wide,
    required this.background,
    required this.onOpenGroup,
    required this.onDrill,
  });

  final TagPickerController controller;
  final _PanelView view;
  final String query;
  final bool wide;
  final Color background;
  final ValueChanged<String> onOpenGroup;
  final ValueChanged<String> onDrill;

  @override
  State<_TagPanelBody> createState() => _TagPanelBodyState();
}

class _TagPanelBodyState extends State<_TagPanelBody> {
  // 不记滚动位置：换页时滚动区按页面键重建，新页面从顶部开始。
  final ScrollController _scroll = ScrollController(keepScrollOffset: false);
  final ValueNotifier<int> _tocIndex = ValueNotifier<int>(-1);

  /// 每块第一枚标签的焦点：`[` `]` 跳组后把焦点落到那一组。
  Map<int, FocusNode> _blockFocus = {};

  TagPageModel? _model;

  /// 按键缓存的模型（同一页可能同时要「留目录条」与「全宽」两份）。
  final Map<String, TagPageModel> _models = {};
  double _leadExtent = 0;
  bool _animating = false;
  double? _jumpPixels;

  TagPickerController get _c => widget.controller;
  TagPickerConfig get _cfg => _c.config;

  bool get _hasLead => _cfg.isPool && widget.view.kind == _ViewKind.home;

  /// 实测的「我的常用」托盘高度；这一页没有托盘时为 0。
  double get _lead => _hasLead ? _leadExtent : 0.0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_spy);
  }

  @override
  void didUpdateWidget(_TagPanelBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.view != widget.view ||
        (oldWidget.query.isEmpty) != (widget.query.isEmpty)) {
      // 换页：回到顶部，旧页的焦点节点等新页建好再释放。
      final old = _blockFocus;
      _blockFocus = {};
      _jumpPixels = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for (final n in old.values) {
          n.dispose();
        }
        _spy();
      });
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _tocIndex.dispose();
    for (final n in _blockFocus.values) {
      n.dispose();
    }
    super.dispose();
  }

  // ---- 目录：当前位置 / 跳转 ----

  /// 当前这一页的滚动位置。
  ///
  /// 搜索与标签墙之间切换时，退场的那一页还会淡出一小段时间，它的滚动区仍挂在
  /// [_scroll] 上：这时控制器上有两个位置，直接读 `position` 会抛错。新页后挂上，取最后一个。
  ScrollPosition get _position => _scroll.positions.last;

  void _spy() {
    final m = _model;
    if (m == null || !_scroll.hasClients || _animating) return;
    final px = _position.pixels;
    if (_jumpPixels != null) {
      // 跳到页尾时滚不到目标处，停在原地就保持跳转时点亮的那一项。
      if ((px - _jumpPixels!).abs() < 1) return;
      _jumpPixels = null;
    }
    _tocIndex.value = m.currentIndex(px, leadExtent: _lead);
  }

  Future<void> _jump(int index, {bool focus = false}) async {
    final m = _model;
    if (m == null || index < 0 || index >= m.toc.length) return;
    final item = m.toc[index];
    _tocIndex.value = index;
    if (!_scroll.hasClients) return;
    final target = item.lead ? 0.0 : item.jumpOffset + _lead;
    final reduce = MediaQuery.disableAnimationsOf(context);
    _animating = true;
    try {
      if (reduce) {
        _scroll.jumpTo(target);
      } else {
        await _scroll.animateTo(
          target,
          duration: const Duration(milliseconds: 280),
          curve: GlassTokens.motionCurve,
        );
      }
    } finally {
      _animating = false;
    }
    if (!mounted || !_scroll.hasClients) return;
    // animateTo 会被页尾截住；最终停在哪，就以哪为「跳转位置」。
    _jumpPixels = _position.pixels;
    _tocIndex.value = index;
    if (focus && item.section >= 0) {
      final block = item.block < 0 ? 0 : item.block;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _blockFocus[item.section * 10000 + block]?.requestFocus();
      });
    }
  }

  /// `[` / `]`：上一组 / 下一组。
  void step(int delta) {
    final m = _model;
    if (m == null || m.toc.isEmpty) return;
    final firsts = [
      for (var i = 0; i < m.toc.length; i++)
        if (m.toc[i].level == 1) i,
    ];
    final cur = _tocIndex.value < 0 ? 0 : _tocIndex.value;
    final curTop = m.toc[cur].level == 1 ? cur : m.toc[cur].parent;
    final pos = math.max(0, firsts.indexOf(curTop));
    final next = (pos + delta).clamp(0, firsts.length - 1);
    _jump(firsts[next], focus: true);
  }

  // ---- 页面模型 ----

  TagPageModel _buildModel(
    slang.Translations t,
    TagChipMeasurer measurer,
    double maxWidth,
  ) {
    final original = _c.original.value;
    final key = [
      widget.view.kind,
      widget.view.group,
      widget.view.id,
      widget.wide,
      original,
      maxWidth,
      _c.hasCategory,
      _hasLead ? _c.length : -1,
      identityHashCode(_c.catalog),
      identityHashCode(measurer),
      t.$meta.locale,
    ].join('|');
    final hit = _models[key];
    if (hit != null) return hit;
    if (_models.length >= 4) _models.clear();
    final model = TagPageModel.build(
      drafts: _PageDrafts(
        controller: _c,
        view: widget.view,
        wide: widget.wide,
        t: t,
      ).build(),
      maxWidth: maxWidth,
      measurer: measurer,
      specOf: (e, {required drill}) =>
          tagChipSpec(_c, e, drill: drill, original: original),
      leadLabel: _hasLead ? t.tagPicker.home.mine : null,
      leadCount: _c.length,
    );
    return _models[key] = model;
  }

  // ---- 构建 ----

  @override
  Widget build(BuildContext context) {
    final searching = widget.query.isNotEmpty;
    return AnimatedSwitcher(
      transitionBuilder: tagSwitcherFade,
      duration: GlassTokens.motionDuration,
      child: KeyedSubtree(
        key: ValueKey(searching),
        child: searching ? _buildResults(context) : _buildPage(context),
      ),
    );
  }

  Widget _buildResults(BuildContext context) {
    final t = slang.Translations.of(context);
    final hits = tagPickerSearch(_c, widget.query, limit: 60);
    if (hits.isEmpty) {
      return Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            t.tagPicker.noMatch,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }
    return FocusTraversalGroup(
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        itemCount: hits.length,
        itemExtent: TagPickerMetrics.resultRow,
        itemBuilder: (context, i) => TagResultRow(controller: _c, hit: hits[i]),
      ),
    );
  }

  Widget _buildPage(BuildContext context) {
    final t = slang.Translations.of(context);
    final measurer = TagChipMeasurer.of(context);
    return LayoutBuilder(
      builder: (context, box) {
        const pad = TagPickerMetrics.bodyPadding;
        final tocW = widget.wide
            ? TagPickerMetrics.tocWide
            : TagPickerMetrics.tocNarrow;
        // 先按「留出目录条」排；排完不到一屏半就不出目录条，按全宽重排。
        var model = _buildModel(
          t,
          measurer,
          (box.maxWidth - pad * 2 - tocW).floorToDouble(),
        );
        var showToc =
            model.toc.length >= 2 &&
            model.extent + _lead >=
                box.maxHeight * TagPickerMetrics.tocMinPages;
        if (!showToc) {
          model = _buildModel(
            t,
            measurer,
            (box.maxWidth - pad * 2).floorToDouble(),
          );
        }
        final changed = !identical(model, _model);
        _model = model;
        if (changed) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _spy());
        }
        final inset = showToc ? tocW : 0.0;
        final innerWidth = (box.maxWidth - pad * 2 - inset).floorToDouble();

        return Stack(
          children: [
            Positioned.fill(
              child: FocusTraversalGroup(
                child: CustomScrollView(
                  // 换页就换一只滚动区：直接从顶部建起。沿用旧的那只会先按
                  // 旧的滚动位置画一帧新内容、下一帧再跳回顶部，看着就是闪一下。
                  key: ValueKey(widget.view),
                  controller: _scroll,
                  slivers: [
                    if (_hasLead)
                      SliverToBoxAdapter(
                        child: GlassMeasuredBox(
                          onSize: (s) {
                            if (mounted && s.height != _leadExtent) {
                              setState(() => _leadExtent = s.height);
                            }
                          },
                          child: _buildLead(t, pad, inset),
                        ),
                      ),
                    for (var si = 0; si < model.sections.length; si++)
                      _sectionSliver(
                        model.sections[si],
                        si,
                        pad,
                        inset,
                        innerWidth,
                        measurer,
                      ),
                    const SliverToBoxAdapter(child: SizedBox(height: 16)),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              right: 0,
              width: tocW,
              child: _TocStrip(
                model: showToc ? model : null,
                index: _tocIndex,
                compact: !widget.wide,
                background: widget.background,
                onJump: (i) => _jump(i),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildLead(slang.Translations t, double pad, double inset) {
    return Padding(
      padding: EdgeInsets.fromLTRB(pad, 4, pad + inset, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: TagPickerMetrics.blockHeader,
            child: Align(
              alignment: Alignment.centerLeft,
              child: TagCaption(label: t.tagPicker.home.mine, count: _c.length),
            ),
          ),
          AnimatedTagTray(controller: _c),
        ],
      ),
    );
  }

  Widget _sectionSliver(
    TagPageSection s,
    int si,
    double pad,
    double inset,
    double innerWidth,
    TagChipMeasurer measurer,
  ) {
    return SliverMainAxisGroup(
      key: ValueKey('sec:${s.key}'),
      slivers: [
        if (s.label != null)
          SliverPersistentHeader(
            pinned: true,
            delegate: _SectionHeaderDelegate(
              label: s.label!,
              count: s.count,
              alert: s.alert,
              background: widget.background,
              padding: EdgeInsets.only(left: pad, right: pad + inset),
            ),
          ),
        SliverVariedExtentList(
          itemExtentBuilder: (i, _) =>
              i < s.blocks.length ? s.blocks[i].extent : null,
          delegate: SliverChildBuilderDelegate(
            (context, bi) => Padding(
              padding: EdgeInsets.only(left: pad, right: pad + inset),
              child: s.directory
                  ? _directory(s.blocks[bi], si, bi)
                  : _block(s.blocks[bi], si, bi, innerWidth, measurer),
            ),
            childCount: s.blocks.length,
          ),
        ),
      ],
    );
  }

  FocusNode _focusFor(int si, int bi) => _blockFocus.putIfAbsent(
    si * 10000 + bi,
    () => FocusNode(debugLabel: 'tag-block-$si-$bi'),
  );

  Widget _block(
    TagPageBlock b,
    int si,
    int bi,
    double innerWidth,
    TagChipMeasurer measurer,
  ) {
    final t = slang.Translations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (b.title != null)
          SizedBox(
            height: TagPickerMetrics.blockHeader,
            child: Align(
              alignment: Alignment.centerLeft,
              child: TagCaption(label: b.title!, count: b.tags.length),
            ),
          ),
        SizedBox(
          width: innerWidth,
          child: Wrap(
            spacing: TagPickerMetrics.chipSpacing,
            children: [
              for (var i = 0; i < b.tags.length; i++)
                buildTagChip(
                  context,
                  t,
                  _c,
                  b.tags[i],
                  spec: b.specs[i],
                  width: b.widths[i],
                  mainWidth: b.widths[i] - measurer.drillWidth(b.specs[i]),
                  onDrill: widget.onDrill,
                  focusNode: i == 0 ? _focusFor(si, bi) : null,
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _directory(TagPageBlock b, int si, int bi) {
    final t = slang.Translations.of(context);
    final counts = _c.catalog.groupCounts(allowed: _cfg.allowed);
    return Column(
      children: [
        for (var i = 0; i < b.directoryGroups.length; i++)
          _DirectoryRow(
            focusNode: i == 0 ? _focusFor(si, bi) : null,
            label: TagPickerLabels.group(t, b.directoryGroups[i]),
            count: counts[b.directoryGroups[i]] ?? 0,
            dot: tagGroupColor(
              Theme.of(context).colorScheme,
              b.directoryGroups[i],
            ),
            onTap: () => widget.onOpenGroup(b.directoryGroups[i]),
          ),
      ],
    );
  }
}
