part of 'tag_picker_panel.dart';

/// 吸顶的组名条。底色与面板一致，盖住滚上去的标签。
class _SectionHeaderDelegate extends SliverPersistentHeaderDelegate {
  _SectionHeaderDelegate({
    required this.label,
    required this.count,
    required this.alert,
    required this.background,
    required this.padding,
  });

  final String label;
  final int count;
  final bool alert;
  final Color background;
  final EdgeInsets padding;

  @override
  double get minExtent => TagPickerMetrics.sectionHeader;

  @override
  double get maxExtent => TagPickerMetrics.sectionHeader;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    return ColoredBox(
      color: background,
      child: Padding(
        padding: padding,
        child: Align(
          alignment: Alignment.centerLeft,
          child: TagCaption(label: label, count: count, alert: alert),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_SectionHeaderDelegate old) =>
      old.label != label ||
      old.count != count ||
      old.alert != alert ||
      old.background != background ||
      old.padding != padding;
}

/// 「全部分组」目录的一行：点进该分组（窄容器的逐级导航）。
class _DirectoryRow extends StatelessWidget {
  const _DirectoryRow({
    required this.label,
    required this.count,
    required this.dot,
    required this.onTap,
    this.focusNode,
  });

  final String label;
  final int count;
  final Color dot;
  final VoidCallback onTap;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      height: TagPickerMetrics.directoryRow,
      child: TagPressable(
        onTap: onTap,
        focusNode: focusNode,
        builder: (context, press) => AnimatedContainer(
          duration: GlassTokens.pressDuration,
          margin: const EdgeInsets.symmetric(vertical: 2),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: press.hovered || press.pressed
                ? GlassTokens.pressedFill(cs)
                : GlassTokens.fill(cs),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: press.focused ? cs.primary : GlassTokens.stroke(cs),
              width: press.focused ? 1.5 : GlassTokens.strokeWidth,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '$count',
                style: TagPickerMetrics.countText.copyWith(
                  fontSize: 12,
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, size: 20, color: cs.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
