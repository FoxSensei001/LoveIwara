part of 'tag_picker_panel.dart';

/// 内容区右侧的文字目录条：一行一个小组，当前小组下面展开它的作品块。
///
/// - 作品块列表有自己的最大高度、自己滚动，跟着当前块走；
/// - 整条跟着当前小组走（当前行滚出可视范围时自动跟过去）；
/// - [model] 为 null 时淡出并向右滑走，淡出期间仍显示最后一份内容；
/// - 子列表的展开 / 收起走 `AnimatedSize`。
class _TocStrip extends StatefulWidget {
  const _TocStrip({
    required this.model,
    required this.index,
    required this.compact,
    required this.background,
    required this.onJump,
  });

  final TagPageModel? model;
  final ValueListenable<int> index;
  final bool compact;
  final Color background;
  final ValueChanged<int> onJump;

  @override
  State<_TocStrip> createState() => _TocStripState();
}

class _TocStripState extends State<_TocStrip> {
  static const double _brkGap = 9;
  static const double _subMax = TagPickerMetrics.tocRow * 5.5;

  final ScrollController _list = ScrollController();
  TagPageModel? _last;

  @override
  void initState() {
    super.initState();
    _last = widget.model;
    widget.index.addListener(_follow);
  }

  @override
  void didUpdateWidget(_TocStrip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.model != null) _last = widget.model;
    if (oldWidget.index != widget.index) {
      oldWidget.index.removeListener(_follow);
      widget.index.addListener(_follow);
    }
  }

  @override
  void dispose() {
    widget.index.removeListener(_follow);
    _list.dispose();
    super.dispose();
  }

  /// 当前小组那一行（连同展开的子列表）滚出可视范围时，把它拉回来。
  void _follow() {
    final m = _last;
    if (m == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_list.hasClients) return;
      final cur = widget.index.value;
      if (cur < 0 || cur >= m.toc.length) return;
      final top = m.toc[cur].level == 1 ? cur : m.toc[cur].parent;
      var y = 0.0;
      for (var i = 0; i < top; i++) {
        final it = m.toc[i];
        if (it.level != 1) continue;
        if (it.brk) y += _brkGap;
        y += TagPickerMetrics.tocRow;
      }
      if (m.toc[top].brk) y += _brkGap;
      final subCount = _subItems(m, top).length;
      final h =
          TagPickerMetrics.tocRow +
          math.min(subCount * TagPickerMetrics.tocRow, _subMax);
      final pos = _list.position;
      double? to;
      if (y < pos.pixels) {
        to = y;
      } else if (y + h > pos.pixels + pos.viewportDimension) {
        to = math.min(y, y + h - pos.viewportDimension);
      }
      if (to != null) {
        _list.animateTo(
          to.clamp(0, pos.maxScrollExtent + h),
          duration: GlassTokens.motionDuration,
          curve: GlassTokens.motionCurve,
        );
      }
    });
  }

  List<int> _subItems(TagPageModel m, int top) => [
    for (var i = top + 1; i < m.toc.length && m.toc[i].level == 2; i++) i,
  ];

  @override
  Widget build(BuildContext context) {
    final visible = widget.model != null;
    final m = _last;
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0.35, 0),
        duration: GlassTokens.motionDuration,
        curve: GlassTokens.motionCurve,
        child: AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: GlassTokens.motionDuration,
          curve: GlassTokens.motionCurve,
          child: m == null ? const SizedBox.shrink() : _buildList(context, m),
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, TagPageModel m) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final tops = [
      for (var i = 0; i < m.toc.length; i++)
        if (m.toc[i].level == 1) i,
    ];
    return Semantics(
      container: true,
      label: t.tagPicker.toc,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: widget.background,
          border: Border(
            left: BorderSide(
              color: GlassTokens.stroke(cs),
              width: GlassTokens.strokeWidth,
            ),
          ),
        ),
        child: ValueListenableBuilder<int>(
          valueListenable: widget.index,
          builder: (context, cur, _) {
            final curTop = cur < 0 || cur >= m.toc.length
                ? -1
                : (m.toc[cur].level == 1 ? cur : m.toc[cur].parent);
            return FocusTraversalGroup(
              child: ListView(
                controller: _list,
                padding: const EdgeInsets.symmetric(vertical: 4),
                children: [
                  for (final i in tops) ...[
                    if (m.toc[i].brk)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 10,
                        ),
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: GlassTokens.stroke(cs),
                        ),
                      ),
                    _TocRow(
                      item: m.toc[i],
                      active: i == curTop,
                      current: i == cur,
                      compact: widget.compact,
                      onTap: () => widget.onJump(i),
                    ),
                    AnimatedSize(
                      duration: GlassTokens.motionDuration,
                      curve: GlassTokens.motionCurve,
                      alignment: Alignment.topCenter,
                      child: i == curTop && _subItems(m, i).isNotEmpty
                          ? _TocSubList(
                              key: ValueKey('sub:$i'),
                              model: m,
                              items: _subItems(m, i),
                              current: cur,
                              maxHeight: _subMax,
                              compact: widget.compact,
                              onJump: widget.onJump,
                            )
                          : const SizedBox(width: double.infinity),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 当前小组下的作品块列表：最大高度 [maxHeight]，超出时自己滚，跟着当前块走。
class _TocSubList extends StatefulWidget {
  const _TocSubList({
    super.key,
    required this.model,
    required this.items,
    required this.current,
    required this.maxHeight,
    required this.compact,
    required this.onJump,
  });

  final TagPageModel model;
  final List<int> items;
  final int current;
  final double maxHeight;
  final bool compact;
  final ValueChanged<int> onJump;

  @override
  State<_TocSubList> createState() => _TocSubListState();
}

class _TocSubListState extends State<_TocSubList> {
  final ScrollController _scroll = ScrollController();

  @override
  void didUpdateWidget(_TocSubList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.current != widget.current) _follow();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _follow() {
    final k = widget.items.indexOf(widget.current);
    if (k < 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final pos = _scroll.position;
      final y = k * TagPickerMetrics.tocRow;
      double? to;
      if (y < pos.pixels) {
        to = y;
      } else if (y + TagPickerMetrics.tocRow >
          pos.pixels + pos.viewportDimension) {
        to = y + TagPickerMetrics.tocRow - pos.viewportDimension;
      }
      if (to != null) {
        _scroll.animateTo(
          to.clamp(0, pos.maxScrollExtent),
          duration: GlassTokens.motionDuration,
          curve: GlassTokens.motionCurve,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final h = math.min(
      widget.items.length * TagPickerMetrics.tocRow,
      widget.maxHeight,
    );
    return SizedBox(
      height: h,
      child: ListView.builder(
        controller: _scroll,
        padding: EdgeInsets.zero,
        itemExtent: TagPickerMetrics.tocRow,
        itemCount: widget.items.length,
        itemBuilder: (context, k) {
          final i = widget.items[k];
          return _TocRow(
            item: widget.model.toc[i],
            active: i == widget.current,
            current: i == widget.current,
            compact: widget.compact,
            onTap: () => widget.onJump(i),
          );
        },
      ),
    );
  }
}

/// 目录条的一行（44 高）。一级是小组，二级是作品块（缩进、字小一号）。
class _TocRow extends StatelessWidget {
  const _TocRow({
    required this.item,
    required this.active,
    required this.current,
    required this.compact,
    required this.onTap,
  });

  final TagTocItem item;

  /// 所在的小组（一级行）或本块（二级行）是当前位置。
  final bool active;

  /// 恰好是当前项（画左侧的指示条）。
  final bool current;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sub = item.level == 2;
    final color = active ? cs.primary : cs.onSurfaceVariant;
    return TagPressable(
      onTap: onTap,
      selected: active,
      semanticsLabel: '${item.label} ${item.count}',
      builder: (context, press) => Container(
        height: TagPickerMetrics.tocRow,
        // 键盘焦点：整行描一圈主色。
        foregroundDecoration: press.focused
            ? BoxDecoration(
                border: Border.all(color: cs.primary, width: 1.5),
                borderRadius: BorderRadius.circular(8),
              )
            : null,
        child: Row(
          children: [
            AnimatedContainer(
              duration: GlassTokens.motionDuration,
              curve: GlassTokens.motionCurve,
              width: 3,
              height: current ? 20 : 0,
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(width: sub ? 14 : 7),
            Expanded(
              child: AnimatedDefaultTextStyle(
                duration: GlassTokens.motionDuration,
                // 必须并进外层字样：单给一个 TextStyle 会把主题的字体族丢掉。
                style: DefaultTextStyle.of(context).style.merge(
                  TextStyle(
                    fontSize: sub ? 11.5 : 12.5,
                    height: 1.15,
                    fontWeight: active && !sub
                        ? FontWeight.w600
                        : FontWeight.w400,
                    color: color,
                    decoration: press.hovered ? TextDecoration.underline : null,
                    decorationColor: color,
                  ),
                ),
                child: Text(
                  item.label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            if (!compact) ...[
              const SizedBox(width: 4),
              Text(
                '${item.count}',
                style: TagPickerMetrics.countText.copyWith(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                ),
              ),
            ],
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
