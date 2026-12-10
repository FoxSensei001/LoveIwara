import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';

/// 两段的切换（「译 | 原」「全部 | 任一」）。
///
/// 不用 `GlassSegmentedControl`：它内部是一条横向滚动的胶囊，而标签组件里
/// 不放任何横向滚动（抽屉自己响应横向拖动关闭，见 `glass_side_drawer.dart`）。
/// 外观取同一套 token：[GlassTokens.fill] 底、[GlassTokens.stroke] 描边、
/// [GlassTokens.selectedHighlight] 选中块。
class TagSegment extends StatelessWidget {
  const TagSegment({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
    this.tooltips,
    this.semanticsLabel,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;
  final List<String>? tooltips;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      label: semanticsLabel,
      child: Container(
        height: GlassTokens.pillHeight,
        decoration: BoxDecoration(
          color: GlassTokens.fill(cs),
          borderRadius: BorderRadius.circular(GlassTokens.pillHeight / 2),
          border: Border.all(
            color: GlassTokens.stroke(cs),
            width: GlassTokens.strokeWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < labels.length; i++)
              TagPressable(
                onTap: () => onChanged(i),
                selected: i == selected,
                tooltip: tooltips?[i],
                // 命中区是整格 44×44（至少），选中块在里面缩进 3。
                builder: (context, press) => Container(
                  constraints: const BoxConstraints(
                    minWidth: GlassTokens.pillHeight,
                  ),
                  padding: const EdgeInsets.all(3),
                  child: AnimatedContainer(
                    duration: GlassTokens.motionDuration,
                    curve: GlassTokens.motionCurve,
                    constraints: const BoxConstraints(minWidth: 38),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i == selected
                          ? GlassTokens.selectedHighlight(cs)
                          : press.hovered
                          ? cs.onSurface.withValues(alpha: 0.06)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(19),
                      border: press.focused
                          ? Border.all(color: cs.primary, width: 1.5)
                          : null,
                    ),
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: i == selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: i == selected
                            ? cs.onSecondaryContainer
                            : cs.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
