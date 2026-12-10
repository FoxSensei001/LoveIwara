import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_touch.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// Shift + Enter：排除（加速键；看得见的入口是托盘的「＋ / −」与结果行的「排除」）。
class TagExcludeIntent extends Intent {
  const TagExcludeIntent();
}

/// 菜单键 / Shift + F10：打开标签菜单（加速键）。
class TagMenuIntent extends Intent {
  const TagMenuIntent();
}

/// 标签组件里所有可点的东西共用的按压层：键盘可达（Tab / 方向键）、Enter 与
/// 空格触发、悬停与焦点有反馈。
///
/// 不用 `InkWell`：它要往外找 `Material` 画水波，而标签墙的宽度是**算出来的**
/// （见 `tag_picker_layout.dart`），中间多一层 `Material` 就会换掉外层的
/// `DefaultTextStyle`，量出来的宽度与真实渲染对不上。
class TagPressable extends StatefulWidget {
  const TagPressable({
    super.key,
    required this.builder,
    this.onTap,
    this.onShiftTap,
    this.onSecondary,
    this.longPress = true,
    this.focusNode,
    this.semanticsLabel,
    this.selected,
    this.tooltip,
  });

  final Widget Function(BuildContext context, TagPressState state) builder;
  final VoidCallback? onTap;

  /// Shift + 点击 / Shift + Enter。
  final VoidCallback? onShiftTap;

  /// 右键 / 长按 / 菜单键：只做加速，同样的事必须另有看得见的入口。
  final VoidCallback? onSecondary;

  /// 长按是否由本层接（走 [GlassLongPressMenuArea]，按住的手指交给菜单，可以
  /// 不抬手直接划到某一条）。调用点自己在外面包了那一层时传 false。
  final bool longPress;
  final FocusNode? focusNode;
  final String? semanticsLabel;
  final bool? selected;
  final String? tooltip;

  @override
  State<TagPressable> createState() => _TagPressableState();
}

/// 按压层的交互状态。
@immutable
class TagPressState {
  const TagPressState({
    this.hovered = false,
    this.focused = false,
    this.pressed = false,
  });

  final bool hovered;
  final bool focused;
  final bool pressed;
}

class _TagPressableState extends State<TagPressable> {
  bool _hovered = false;
  bool _focused = false;
  bool _pressed = false;

  void _tap() {
    final shift = HardwareKeyboard.instance.isShiftPressed;
    if (shift && widget.onShiftTap != null) {
      widget.onShiftTap!();
    } else {
      widget.onTap?.call();
    }
  }

  /// 长按开菜单走 [GlassLongPressMenuArea]：菜单在这次回调的同步前缀里开出来，
  /// 还按着的手指就能接着划进菜单选中。
  Widget _withLongPress(Widget child) {
    final secondary = widget.onSecondary;
    if (secondary == null || !widget.longPress) return child;
    return GlassLongPressMenuArea(onMenu: (_) => secondary(), child: child);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    Widget child = FocusableActionDetector(
      focusNode: widget.focusNode,
      enabled: enabled,
      mouseCursor: enabled ? SystemMouseCursors.click : MouseCursor.defer,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.enter, shift: true):
            TagExcludeIntent(),
        SingleActivator(LogicalKeyboardKey.contextMenu): TagMenuIntent(),
        SingleActivator(LogicalKeyboardKey.f10, shift: true): TagMenuIntent(),
      },
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            widget.onTap?.call();
            return null;
          },
        ),
        if (widget.onShiftTap != null)
          TagExcludeIntent: CallbackAction<TagExcludeIntent>(
            onInvoke: (_) {
              widget.onShiftTap!();
              return null;
            },
          ),
        if (widget.onSecondary != null)
          TagMenuIntent: CallbackAction<TagMenuIntent>(
            onInvoke: (_) {
              widget.onSecondary!();
              return null;
            },
          ),
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
        onTapCancel: enabled ? () => setState(() => _pressed = false) : null,
        onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
        onTap: enabled ? _tap : null,
        onSecondaryTap: widget.onSecondary,
        child: _withLongPress(
          widget.builder(
            context,
            TagPressState(
              hovered: _hovered,
              focused: _focused,
              pressed: _pressed,
            ),
          ),
        ),
      ),
    );
    child = Semantics(
      button: true,
      selected: widget.selected,
      label: widget.semanticsLabel,
      excludeSemantics: widget.semanticsLabel != null,
      child: child,
    );
    if (widget.tooltip != null && widget.tooltip!.isNotEmpty) {
      // 触摸上长按留给菜单，提示只在悬停时出。
      child = Tooltip(
        message: widget.tooltip!,
        triggerMode: TooltipTriggerMode.manual,
        child: child,
      );
    }
    return child;
  }
}

/// 标签的配色（随选中状态变，但**不改变宽度**）。
@immutable
class TagChipColors {
  const TagChipColors(this.background, this.foreground, this.border);

  final Color background;
  final Color foreground;
  final Color border;

  static TagChipColors of(
    ColorScheme cs, {
    TagPickState? state,
    bool locked = false,
    TagPressState press = const TagPressState(),
  }) {
    late TagChipColors c;
    switch (state) {
      case TagPickState.include:
        c = TagChipColors(cs.primary, cs.onPrimary, cs.primary);
      case TagPickState.exclude:
        c = TagChipColors(
          cs.error.withValues(alpha: 0.14),
          cs.error,
          cs.error.withValues(alpha: 0.8),
        );
      case null:
        c = TagChipColors(
          press.hovered || press.pressed
              ? GlassTokens.pressedFill(cs)
              : GlassTokens.fill(cs),
          cs.onSurface,
          GlassTokens.stroke(cs),
        );
    }
    if (press.focused) {
      c = TagChipColors(c.background, c.foreground, cs.primary);
    }
    if (locked) {
      c = TagChipColors(
        c.background.withValues(alpha: c.background.a * 0.5),
        c.foreground.withValues(alpha: 0.5),
        c.border.withValues(alpha: c.border.a * 0.5),
      );
    }
    return c;
  }
}

/// 一枚标签：名字那一半点了选中 / 取消；作品标签另有右半「数字 ›」进它的
/// 子标签——两个独立的按钮。
///
/// [width] 给了就钉成这个宽度（面板里的标签墙，宽度由布局模型算好）；不给就
/// 按内容自然宽度（一栏、展示）。
class TagChip extends StatelessWidget {
  const TagChip({
    super.key,
    required this.spec,
    required this.onTap,
    this.state,
    this.width,
    this.mainWidth,
    this.onExclude,
    this.onDrill,
    this.drillLabel,
    this.tooltip,
    this.dotColor,
    this.focusNode,
    this.onSecondary,
  });

  final TagChipSpec spec;
  final TagPickState? state;
  final VoidCallback? onTap;

  /// 排除（Shift + 点击 / Shift + Enter / 右键菜单）；为 null 时这些加速键不生效。
  final VoidCallback? onExclude;

  /// 右键 / 长按 / 菜单键的去处；给了就盖过 [onExclude] 的右键菜单（展示用：
  /// 打开标签详情）。只做加速，同样的事必须另有看得见的入口。
  final VoidCallback? onSecondary;
  final VoidCallback? onDrill;
  final String? drillLabel;
  final String? tooltip;

  /// 整枚宽度（含右半）。
  final double? width;

  /// 左半宽度；给了 [width] 且有右半时必须给。
  final double? mainWidth;

  /// 展示用的分组色点。
  final Color? dotColor;
  final FocusNode? focusNode;

  Future<void> _menu(BuildContext context) async {
    final t = slang.Translations.of(context);
    final picked = await showGlassMenu<String>(
      anchorContext: context,
      entries: [
        GlassMenuOption(
          value: 'pick',
          label: state == null ? t.tagPicker.select : t.tagPicker.deselect,
        ),
        if (state != TagPickState.exclude)
          GlassMenuOption(
            value: 'exclude',
            label: t.tagPicker.exclude,
            destructive: true,
          ),
      ],
    );
    if (picked == 'pick') onTap?.call();
    if (picked == 'exclude') onExclude?.call();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final hasDrill = spec.drillCount > 0 && onDrill != null;
    const r = Radius.circular(TagPickerMetrics.chipHeight / 2);

    Widget main = TagPressable(
      onTap: onTap,
      onShiftTap: onExclude,
      onSecondary:
          onSecondary ?? (onExclude == null ? null : () => _menu(context)),
      focusNode: focusNode,
      selected: state != null,
      tooltip: tooltip,
      builder: (context, press) {
        final c = TagChipColors.of(
          cs,
          state: state,
          locked: spec.locked,
          press: press,
        );
        return _ChipBox(
          colors: c,
          borderRadius: hasDrill
              ? const BorderRadius.horizontal(left: r)
              : const BorderRadius.all(r),
          child: _ChipContent(
            spec: spec,
            colors: c,
            strike: state == TagPickState.exclude,
            dotColor: dotColor,
            fill: width != null,
          ),
        );
      },
    );
    if (width != null) {
      main = SizedBox(width: hasDrill ? mainWidth : width, child: main);
    }
    if (!hasDrill) return main;

    final drill = TagPressable(
      onTap: onDrill,
      semanticsLabel: drillLabel,
      tooltip: drillLabel,
      builder: (context, press) {
        final c = TagChipColors.of(cs, press: press);
        return _ChipBox(
          colors: TagChipColors(c.background, cs.onSurfaceVariant, c.border),
          borderRadius: const BorderRadius.horizontal(right: r),
          child: Padding(
            padding: const EdgeInsets.only(
              left: TagPickerMetrics.drillPaddingLeft,
              right: TagPickerMetrics.drillPaddingRight,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${spec.drillCount}',
                  style: TagPickerMetrics.countText.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: TagPickerMetrics.drillChevron,
                  color: cs.onSurfaceVariant,
                ),
              ],
            ),
          ),
        );
      },
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        main,
        if (width != null && mainWidth != null)
          SizedBox(width: width! - mainWidth!, child: drill)
        else
          drill,
      ],
    );
  }
}

/// 标签的外框：可见 36 高、居中放在 44 高的命中区里。
class _ChipBox extends StatelessWidget {
  const _ChipBox({
    required this.colors,
    required this.borderRadius,
    required this.child,
  });

  final TagChipColors colors;
  final BorderRadius borderRadius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final side = BorderSide(
      color: colors.border,
      width: GlassTokens.strokeWidth,
    );
    return SizedBox(
      height: TagPickerMetrics.rowExtent,
      // widthFactor 必须给：不给的话 Center 会撑满父级宽度，没钉宽度的标签
      // （一栏、展示）在 Wrap 里就变成一行一枚。
      child: Center(
        widthFactor: 1,
        child: AnimatedContainer(
          duration: GlassTokens.pressDuration,
          curve: Curves.easeOut,
          height: TagPickerMetrics.chipHeight,
          decoration: BoxDecoration(
            color: colors.background,
            borderRadius: borderRadius,
          ),
          // 描边画在前景：放在 decoration 里会把描边宽度算进内边距，标签内容
          // 比量出来的宽度少 1.2，名字就会被省略。
          foregroundDecoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.fromBorderSide(side),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _ChipContent extends StatelessWidget {
  const _ChipContent({
    required this.spec,
    required this.colors,
    required this.strike,
    required this.fill,
    this.dotColor,
  });

  final TagChipSpec spec;
  final TagChipColors colors;
  final bool strike;
  final bool fill;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      spec.label,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TagPickerMetrics.chipText.copyWith(
        color: colors.foreground,
        decoration: strike ? TextDecoration.lineThrough : null,
        decorationColor: colors.foreground,
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: TagPickerMetrics.chipPadding,
      ),
      child: Row(
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          if (spec.locked || spec.categoryIcon) ...[
            Icon(
              spec.locked ? Icons.lock_outline : Icons.layers_outlined,
              size: TagPickerMetrics.chipIcon,
              color: colors.foreground,
            ),
            const SizedBox(width: TagPickerMetrics.chipIconGap),
          ],
          if (fill) Flexible(child: label) else label,
          if (spec.count != null) ...[
            const SizedBox(width: TagPickerMetrics.countGap),
            Text(
              '${spec.count}',
              style: TagPickerMetrics.countText.copyWith(
                color: colors.foreground.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
