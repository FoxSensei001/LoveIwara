import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/motion/swipe_dismiss.dart';

/// `Slider` 的收口替代品。
///
/// 与 [GlassSwitchListTile] 同一个理由：设置页里的滑块恒在滚动容器里，不接
/// 真液态 lens，只统一颜色到 [GlassTokens]。是 `Slider` 的直接替换，参数
/// 透传，不改变调用点的行为。
class GlassSlider extends StatelessWidget {
  const GlassSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0.0,
    this.max = 1.0,
    this.divisions,
    this.label,
    this.onChangeStart,
    this.onChangeEnd,
  });

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final int? divisions;
  final String? label;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: cs.primary,
        inactiveTrackColor: GlassTokens.fill(cs),
        thumbColor: cs.primary,
        overlayColor: cs.primary.withValues(alpha: 0.12),
      ),
      // 整页横滑关闭认不出 Slider（识别器藏在 RenderObject 里），在这里标出来。
      child: HorizontalDragZone(
        child: Slider(
          value: value,
          onChanged: onChanged,
          min: min,
          max: max,
          divisions: divisions,
          label: label,
          onChangeStart: onChangeStart,
          onChangeEnd: onChangeEnd,
        ),
      ),
    );
  }
}
