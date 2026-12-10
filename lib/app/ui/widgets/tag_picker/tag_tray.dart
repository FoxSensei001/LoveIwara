import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_search_input_field.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_composer.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_touch.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 已选托盘里的一枚：`[＋/−][名字 ×]`。
///
/// - 左侧「＋ / −」：包含与排除互换（只在允许排除时出现）；
/// - 名字连同 ×：一个按钮，点一下就移除。
///
/// 命中区高 44（可见的胶囊只有 36 高）。
class TagToken extends StatelessWidget {
  const TagToken({
    super.key,
    required this.controller,
    required this.id,
    this.stateOverride,
  });

  final TagPickerController controller;
  final String id;

  /// 正在退场的那一枚已经不在选择里了，用它最后的状态画。
  final TagPickState? stateOverride;

  Future<void> _menu(BuildContext context, String name, TagPickState st) async {
    final t = slang.Translations.of(context);
    final picked = await showGlassMenu<String>(
      anchorContext: context,
      entries: [
        if (controller.config.exclude)
          GlassMenuOption(
            value: 'flip',
            label: st == TagPickState.exclude
                ? t.tagPicker.toInclude
                : t.tagPicker.toExclude,
          ),
        GlassMenuOption(
          value: 'remove',
          label: t.tagPicker.removeTag(name: name),
          destructive: true,
        ),
      ],
    );
    if (picked == 'flip') controller.flip(id);
    if (picked == 'remove') controller.remove(id);
  }

  /// 名字 + ×：整块是一个按钮，点一下就移除。允许排除时，长按 / 右键另开
  /// 菜单（改为包含 / 排除、移除）。
  Widget _body(
    BuildContext context,
    slang.Translations t, {
    required String name,
    required TagPickState st,
    required Color fg,
    required bool flip,
  }) {
    final catalog = controller.catalog;
    final exclude = st == TagPickState.exclude;
    final isCategory = controller.config.category && catalog.isCategory(id);
    final Widget body = TagPressable(
      onTap: () => controller.remove(id),
      onSecondary: flip ? () => _menu(context, name, st) : null,
      longPress: false,
      semanticsLabel: t.tagPicker.removeTag(name: name),
      tooltip: controller.original.value ? catalog[id]?.name : id,
      builder: (context, press) => ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 240),
        child: Container(
          height: GlassTokens.pillHeight,
          // 左右留白对称：左 14（前面有互换钮时 2），右 12，名字与 × 之间 6。
          padding: EdgeInsets.only(left: flip ? 2 : 14, right: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isCategory) ...[
                Icon(Icons.layers_outlined, size: 14, color: fg),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TagPickerMetrics.chipText.copyWith(
                    color: fg,
                    decoration: exclude ? TextDecoration.lineThrough : null,
                    decorationColor: fg,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(
                Icons.close,
                size: 14,
                color: fg.withValues(
                  alpha: press.hovered || press.focused || press.pressed
                      ? 1
                      : 0.72,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (!flip) return body;
    return GlassLongPressMenuArea(
      onMenu: (_) => _menu(context, name, st),
      child: body,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final st = stateOverride ?? controller.stateOf(id) ?? TagPickState.include;
    final exclude = st == TagPickState.exclude;
    final catalog = controller.catalog;
    final name = TagPickerLabels.tag(
      catalog,
      id,
      original: controller.original.value,
    );
    final isCategory = controller.config.category && catalog.isCategory(id);
    final fg = exclude ? cs.error : cs.onPrimary;
    final bg = exclude ? cs.error.withValues(alpha: 0.16) : cs.primary;

    final hasFlip = controller.config.exclude;

    Widget side({
      required IconData? icon,
      String? glyph,
      required String tooltip,
      required VoidCallback onTap,
    }) {
      return TagPressable(
        onTap: onTap,
        tooltip: tooltip,
        semanticsLabel: tooltip,
        builder: (context, press) => SizedBox(
          width: 36,
          height: GlassTokens.pillHeight,
          child: Center(
            child: AnimatedContainer(
              duration: GlassTokens.pressDuration,
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: press.hovered || press.focused || press.pressed
                    ? fg.withValues(alpha: 0.16)
                    : Colors.transparent,
              ),
              alignment: Alignment.center,
              child: glyph != null
                  ? Text(
                      glyph,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
                    )
                  : Icon(icon, size: 16, color: fg),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: GlassTokens.pillHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 可见的胶囊：36 高，居中在 44 的命中行里。
          Positioned.fill(
            top: 4,
            bottom: 4,
            child: AnimatedContainer(
              duration: GlassTokens.motionDuration,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(
                  TagPickerMetrics.chipHeight / 2,
                ),
                border: exclude
                    ? Border.all(color: cs.error, width: 1)
                    : isCategory
                    ? Border.all(
                        color: cs.onPrimary.withValues(alpha: 0.6),
                        width: 2,
                      )
                    : null,
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (hasFlip)
                side(
                  // 用图标不用文字符号：有的字体里没有减号这个字形，会画成方框。
                  icon: exclude ? Icons.remove : Icons.add,
                  tooltip: exclude
                      ? t.tagPicker.toInclude
                      : t.tagPicker.toExclude,
                  onTap: () => controller.flip(id),
                ),
              _body(context, t, name: name, st: st, fg: fg, flip: hasFlip),
            ],
          ),
        ],
      ),
    );
  }
}

/// 已选托盘：只有**新加入的那一枚**播出现动画，移除的那一枚播退场动画，
/// 其余原地不动（不整排重播）。全部换行排列，没有横向滚动。
class AnimatedTagTray extends StatefulWidget {
  const AnimatedTagTray({
    super.key,
    required this.controller,
    this.leading = const [],
    this.trailing = const [],
  });

  final TagPickerController controller;

  /// 排在托盘最前 / 最后的东西（计数、上限条、「全部 | 任一」、分类占位钮…）。
  final List<Widget> leading;
  final List<Widget> trailing;

  @override
  State<AnimatedTagTray> createState() => _AnimatedTagTrayState();
}

class _TrayEntry {
  _TrayEntry(this.id, this.anim, this.state);

  final String id;
  final AnimationController anim;
  TagPickState state;
  bool leaving = false;
}

class _AnimatedTagTrayState extends State<AnimatedTagTray>
    with TickerProviderStateMixin {
  final List<_TrayEntry> _entries = [];

  @override
  void initState() {
    super.initState();
    for (final id in widget.controller.ids) {
      _entries.add(_entry(id, initial: 1));
    }
    widget.controller.addListener(_sync);
    widget.controller.original.addListener(_rebuild);
  }

  @override
  void didUpdateWidget(AnimatedTagTray oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_sync);
      oldWidget.controller.original.removeListener(_rebuild);
      widget.controller.addListener(_sync);
      widget.controller.original.addListener(_rebuild);
      _sync();
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_sync);
    widget.controller.original.removeListener(_rebuild);
    for (final e in _entries) {
      e.anim.dispose();
    }
    super.dispose();
  }

  void _rebuild() => setState(() {});

  _TrayEntry _entry(String id, {required double initial}) {
    final anim = AnimationController(
      vsync: this,
      duration: GlassTokens.motionDuration,
      reverseDuration: GlassTokens.groupSlotExitDuration,
      value: initial,
    );
    return _TrayEntry(
      id,
      anim,
      widget.controller.stateOf(id) ?? TagPickState.include,
    );
  }

  void _sync() {
    if (!mounted) return;
    final ids = widget.controller.ids;
    final now = ids.toSet();
    // 退场：不在选择里的，原位倒放，播完再摘掉。
    for (final e in _entries) {
      if (!now.contains(e.id) && !e.leaving) {
        e.leaving = true;
        e.anim.reverse().whenCompleteOrCancel(() {
          if (!mounted || !e.leaving) return;
          setState(() => _entries.remove(e));
          e.anim.dispose();
        });
      }
    }
    // 新加入 / 退场途中又被选回来的。
    final byId = {for (final e in _entries) e.id: e};
    final next = <_TrayEntry>[];
    for (final id in ids) {
      var e = byId.remove(id);
      if (e == null) {
        e = _entry(id, initial: 0)..anim.forward();
      } else if (e.leaving) {
        e.leaving = false;
        e.anim.forward();
      }
      e.state = widget.controller.stateOf(id) ?? e.state;
      next.add(e);
    }
    // 还在退场的留在原来的相对位置上。
    final merged = <_TrayEntry>[];
    var k = 0;
    for (final e in _entries) {
      if (e.leaving) {
        merged.add(e);
      } else if (k < next.length) {
        merged.add(next[k++]);
      }
    }
    while (k < next.length) {
      merged.add(next[k++]);
    }
    setState(() {
      _entries
        ..clear()
        ..addAll(merged);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: TagPickerMetrics.chipSpacing,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ...widget.leading,
        for (final e in _entries)
          KeyedSubtree(
            key: ValueKey('tok:${e.id}'),
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: e.anim,
                curve: GlassTokens.groupSlotCurve,
              ),
              axis: Axis.horizontal,
              alignment: Alignment.centerLeft,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1).animate(
                  CurvedAnimation(parent: e.anim, curve: Curves.easeOutBack),
                ),
                child: FadeTransition(
                  opacity: e.anim,
                  child: IgnorePointer(
                    ignoring: e.leaving,
                    child: TagToken(
                      controller: widget.controller,
                      id: e.id,
                      stateOverride: e.leaving ? e.state : null,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ...widget.trailing,
      ],
    );
  }
}

/// 搜索框：玻璃输入壳 + 放大镜 + 清空钮。整只胶囊都是取焦命中区。
///
/// 用 [GlassInputSurface] 而不是 `GlassSurface`：它常常落在会滚动的容器里
/// （抽屉表单），而列表里的条目不能放 `GlassSurface`（见
/// `liquid_glass_material.dart` 文件头）。
class TagSearchPill extends StatelessWidget {
  const TagSearchPill({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    return GlassSearchPillTapArea(
      focusNode: focusNode,
      child: SizedBox(
        height: GlassTokens.pillHeight,
        child: GlassInputSurface(
          borderRadius: GlassTokens.pillHeight / 2,
          child: Row(
            children: [
              const SizedBox(width: 12),
              Icon(Icons.search, size: 20, color: cs.onSurfaceVariant),
              const SizedBox(width: 8),
              Expanded(
                child: GlassSearchInputField(
                  controller: controller,
                  focusNode: focusNode,
                  hintText: t.tagPicker.searchHint,
                  onChanged: onChanged,
                  onSubmitted: onSubmitted ?? (_) {},
                ),
              ),
              ListenableBuilder(
                listenable: controller,
                builder: (context, _) => AnimatedSwitcher(
                  duration: GlassTokens.motionDuration,
                  transitionBuilder: (child, a) =>
                      ScaleTransition(scale: a, child: child),
                  child: controller.text.isEmpty
                      ? const SizedBox(width: 6, key: ValueKey('none'))
                      : TagPressable(
                          key: const ValueKey('clear'),
                          tooltip: t.tagPicker.clearSearch,
                          semanticsLabel: t.tagPicker.clearSearch,
                          onTap: () {
                            controller.clear();
                            onChanged();
                            focusNode.requestFocus();
                          },
                          builder: (context, press) => SizedBox(
                            width: GlassTokens.pillHeight,
                            height: GlassTokens.pillHeight,
                            child: Center(
                              child: Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: cs.onSurface.withValues(
                                    alpha: press.hovered ? 0.16 : 0.1,
                                  ),
                                ),
                                child: Icon(
                                  Icons.close,
                                  size: 14,
                                  color: cs.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 搜索框为空时按退格删掉最后一枚已选；按 ↓ 进结果。挂在搜索框的 FocusNode 上。
KeyEventResult tagSearchKeyHandler(
  FocusNode node,
  KeyEvent event, {
  required TextEditingController text,
  required TagPickerController controller,
}) {
  if (event is! KeyDownEvent) return KeyEventResult.ignored;
  if (event.logicalKey == LogicalKeyboardKey.backspace &&
      text.text.isEmpty &&
      !controller.isEmpty) {
    controller.removeLast();
    return KeyEventResult.handled;
  }
  if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
    node.focusInDirection(TraversalDirection.down);
    return KeyEventResult.handled;
  }
  return KeyEventResult.ignored;
}
