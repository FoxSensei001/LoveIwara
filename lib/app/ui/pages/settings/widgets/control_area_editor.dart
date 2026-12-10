import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_slider.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 播放器「左 / 中 / 右」手势区域的编辑器。
///
/// 一张 16:9 的迷你播放器预览，三个区域直接画出各自的功能（左＝双击后退、
/// 中＝播放暂停、右＝双击快进）和占比；两条分界线可以直接拖，下面再给一根
/// 滑杆做精确调整。左右两侧始终等宽（播放器里就是这么用的），所以拖任意一条
/// 分界线两侧一起动。
///
/// ⛔ 为什么不用 `onPan*`：这个控件常住在侧边抽屉里，而抽屉自己有一条横向拖拽
/// 识别器（关抽屉用）。`PanGestureRecognizer` 的判定距离是横向拖拽的两倍，
/// 手指一动抽屉先赢，分界线就永远拖不动。这里全部用 **横向拖拽识别器**（同样的
/// 判定距离，且命中链上更深的先赢）和 [GlassSlider]（内部同理）。
class ControlAreaEditor extends StatefulWidget {
  const ControlAreaEditor({
    super.key,
    required this.initialRatio,
    required this.onCommit,
  });

  /// 单侧占整个播放区宽度的比例。
  final double initialRatio;

  /// 松手 / 滑杆放开时落盘一次（拖动过程中只更新预览）。
  final ValueChanged<double> onCommit;

  static const double minRatio = 0.2;
  static const double maxRatio = 0.4;

  @override
  State<ControlAreaEditor> createState() => _ControlAreaEditorState();
}

class _ControlAreaEditorState extends State<ControlAreaEditor> {
  late double _ratio = _clamp(widget.initialRatio);

  static double _clamp(double v) =>
      v.clamp(ControlAreaEditor.minRatio, ControlAreaEditor.maxRatio);

  void _commit() => widget.onCommit(double.parse(_ratio.toStringAsFixed(2)));

  String _percent(double v) => '${(v * 100).round()}%';

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final middle = 1 - _ratio * 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: LayoutBuilder(
            builder: (context, c) {
              final w = c.maxWidth;
              final sideW = w * _ratio;
              return ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ColoredBox(color: cs.surfaceContainerHighest),
                    ),
                    // 左 / 右：同色，只有中间那块用底色，一眼分得出「两侧 vs 中间」。
                    _zone(
                      left: 0,
                      width: sideW,
                      color: cs.primary.withValues(alpha: 0.16),
                      icon: Icons.fast_rewind_rounded,
                      label: t.settings.left,
                      value: _percent(_ratio),
                      cs: cs,
                    ),
                    _zone(
                      left: sideW,
                      width: w - sideW * 2,
                      color: Colors.transparent,
                      icon: Icons.play_arrow_rounded,
                      label: t.settings.middle,
                      value: _percent(middle),
                      cs: cs,
                    ),
                    _zone(
                      left: w - sideW,
                      width: sideW,
                      color: cs.primary.withValues(alpha: 0.16),
                      icon: Icons.fast_forward_rounded,
                      label: t.settings.right,
                      value: _percent(_ratio),
                      cs: cs,
                    ),
                    _handle(x: sideW, width: w, sign: 1, cs: cs),
                    _handle(x: w - sideW, width: w, sign: -1, cs: cs),
                  ],
                ),
              );
            },
          ),
        ),
        GlassSlider(
          value: _ratio,
          min: ControlAreaEditor.minRatio,
          max: ControlAreaEditor.maxRatio,
          divisions: 20,
          label: _percent(_ratio),
          onChanged: (v) => setState(() => _ratio = _clamp(v)),
          onChangeEnd: (_) => _commit(),
        ),
      ],
    );
  }

  Widget _zone({
    required double left,
    required double width,
    required Color color,
    required IconData icon,
    required String label,
    required String value,
    required ColorScheme cs,
  }) {
    return Positioned(
      left: left,
      top: 0,
      bottom: 0,
      width: width,
      child: ColoredBox(
        color: color,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 26, color: cs.onSurface),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 分界线：细竖条 + 居中的抓手，命中区比视觉宽得多（手指好按）。
  /// [sign] 为 +1 时是左分界线（向右拖＝左侧变宽），−1 时是右分界线。
  Widget _handle({
    required double x,
    required double width,
    required int sign,
    required ColorScheme cs,
  }) {
    const hit = 40.0;
    return Positioned(
      left: x - hit / 2,
      top: 0,
      bottom: 0,
      width: hit,
      child: MouseRegion(
        cursor: SystemMouseCursors.resizeColumn,
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragUpdate: (d) => setState(
            () => _ratio = _clamp(_ratio + sign * d.delta.dx / width),
          ),
          onHorizontalDragEnd: (_) => _commit(),
          onHorizontalDragCancel: _commit,
          child: Center(
            child: Container(
              width: 6,
              height: 44,
              decoration: BoxDecoration(
                color: cs.primary,
                borderRadius: BorderRadius.circular(3),
                boxShadow: [
                  BoxShadow(
                    color: cs.shadow.withValues(alpha: 0.25),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
