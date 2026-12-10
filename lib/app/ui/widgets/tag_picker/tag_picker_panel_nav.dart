part of 'tag_picker_panel.dart';

/// 面板的导航状态、快捷键意图与左侧分组栏。

enum _ViewKind { home, group, work }

@immutable
class _PanelView {
  const _PanelView.home()
    : kind = _ViewKind.home,
      group = null,
      id = null,
      from = null;
  const _PanelView.group(String this.group)
    : kind = _ViewKind.group,
      id = null,
      from = null;
  const _PanelView.work(String this.id, this.group, this.from)
    : kind = _ViewKind.work;

  final _ViewKind kind;
  final String? group;
  final String? id;
  final _PanelView? from;

  @override
  bool operator ==(Object other) =>
      other is _PanelView &&
      other.kind == kind &&
      other.group == group &&
      other.id == id;

  @override
  int get hashCode => Object.hash(kind, group, id);
}

class _FocusSearchIntent extends Intent {
  const _FocusSearchIntent();
}

class _StepIntent extends Intent {
  const _StepIntent(this.delta);
  final int delta;
}

class _BackIntent extends Intent {
  const _BackIntent();
}

class _CommitIntent extends Intent {
  const _CommitIntent();
}

/// 带启用条件的动作：不启用时按键原样冒泡（打字时 `/` 照常输入，
/// 没处可退时 Esc 交给路由关弹窗）。
class _FnAction<T extends Intent> extends Action<T> {
  _FnAction(this.enabled, this.run);

  final bool Function() enabled;
  final void Function(T intent) run;

  @override
  bool isEnabled(T intent) => enabled();

  @override
  Object? invoke(T intent) {
    run(intent);
    return null;
  }
}

/// 宽面板左侧分组栏的一行。
class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.dot,
    this.count,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? dot;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: TagPressable(
        onTap: onTap,
        selected: selected,
        builder: (context, press) => AnimatedContainer(
          duration: GlassTokens.motionDuration,
          curve: GlassTokens.motionCurve,
          height: GlassTokens.pillHeight,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: selected
                ? GlassTokens.selectedHighlight(cs)
                : press.hovered
                ? cs.onSurface.withValues(alpha: 0.06)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: press.focused
                ? Border.all(color: cs.primary, width: 1.5)
                : null,
          ),
          child: Row(
            children: [
              if (icon != null)
                Icon(icon, size: 16, color: cs.onSurfaceVariant)
              else
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
                ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    color: selected
                        ? cs.onSecondaryContainer
                        : cs.onSurfaceVariant,
                  ),
                ),
              ),
              if (count != null)
                Text(
                  '$count',
                  style: TagPickerMetrics.countText.copyWith(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
