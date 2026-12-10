import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_common.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_segment.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_tray.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 「一栏」：嵌在表单一行里的标签选择（筛选抽屉、搜索条件、右栏卡片）。
///
/// 自上而下：标题行（标题 + 已选数 +「译 | 原」）→ 已选托盘 → 搜索框 →
/// 首页分区（常用 / 最近 / 用过全排；敏感、夹内、热门这类预览只取前 12 个）→
/// 整行的「浏览全部标签 N ›」。搜索结果出在搜索框下面的悬浮下拉里，不挤占
/// 页面里的位置。
///
/// 高度随内容，**自己不滚动**：放进宿主的滚动容器里（抽屉表单）。
class TagPickerField extends StatefulWidget {
  const TagPickerField({
    super.key,
    required this.controller,
    this.onBrowse,
    this.compact = false,
  });

  final TagPickerController controller;

  /// 点「浏览全部标签」。为 null 不出这一行。宿主在这里打开面板（弹窗 /
  /// 弹层用 `showTagPickerPanel`，抽屉里原地换成 `TagPickerPanel`）。
  final VoidCallback? onBrowse;

  /// 窄卡片里：搜索结果只列 6 条、预览只取 8 个。
  final bool compact;

  @override
  State<TagPickerField> createState() => _TagPickerFieldState();
}

class _TagPickerFieldState extends State<TagPickerField>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  final TextEditingController _query = TextEditingController();

  // ---- 搜索结果的悬浮下拉 ----
  final LayerLink _link = LayerLink();
  final OverlayPortalController _menu = OverlayPortalController();
  final GlobalKey _pillKey = GlobalKey();
  final Object _tapGroup = Object();
  late final AnimationController _menuAnim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 140),
    reverseDuration: const Duration(milliseconds: 100),
  );

  /// 正在编辑（删标签）的分区。
  final Set<TagPickerHomeKind> _editing = {};

  /// 点了下拉外面：收起，直到再打字或再点搜索框。
  bool _dismissed = false;
  int _lastLength = 0;

  @override
  void initState() {
    super.initState();
    _lastLength = widget.controller.length;
    widget.controller.addListener(_onSelectionChanged);
    WidgetsBinding.instance.addObserver(this);
  }

  /// 键盘弹出 / 收起、转屏：下拉的方向和限高重新算。
  @override
  void didChangeMetrics() {
    if (mounted && _menu.isShowing) setState(() {});
  }

  @override
  void didUpdateWidget(TagPickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onSelectionChanged);
      widget.controller.addListener(_onSelectionChanged);
      _lastLength = widget.controller.length;
    }
  }

  /// 在下拉里选了一个（数量变了）：清空搜索词、收起下拉，焦点留在搜索框。
  void _onSelectionChanged() {
    final n = widget.controller.length;
    if (n != _lastLength && _query.text.isNotEmpty) _query.clear();
    _lastLength = n;
    _syncMenu();
  }

  void _syncMenu() {
    if (!mounted) return;
    final want = _query.text.trim().isNotEmpty && !_dismissed;
    if (want) {
      if (!_menu.isShowing) _menu.show();
      _menuAnim.forward();
    } else if (_menu.isShowing) {
      _menuAnim.reverse().whenCompleteOrCancel(() {
        if (mounted && _menuAnim.isDismissed && _menu.isShowing) _menu.hide();
      });
    }
    setState(() {});
  }

  late final FocusNode _focus = FocusNode(
    debugLabel: 'tag-picker-field-search',
    // 原地切换的一栏看不到已选托盘：空搜索框里按退格不去删「最后一个已选」。
    onKeyEvent: (node, event) =>
        widget.controller.config.toggleInPlace &&
            event.logicalKey == LogicalKeyboardKey.backspace
        ? KeyEventResult.ignored
        : tagSearchKeyHandler(
            node,
            event,
            text: _query,
            controller: widget.controller,
          ),
  );

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.controller.removeListener(_onSelectionChanged);
    _menuAnim.dispose();
    _query.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return ListenableBuilder(
      listenable: Listenable.merge([c, c.original]),
      builder: (context, _) => _build(context),
    );
  }

  Widget _build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final c = widget.controller;
    final cfg = c.config;
    final q = _query.text.trim();
    final showMode = cfg.mode && c.includeIds.length >= 2;

    // 标题与计数占满左边，切换钮贴右。
    final header = Row(
      children: [
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  cfg.title ?? t.tagPicker.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
              AnimatedSwitcher(
                transitionBuilder: tagSwitcherFade,
                duration: GlassTokens.motionDuration,
                child: c.isEmpty
                    ? const SizedBox.shrink()
                    : Padding(
                        key: ValueKey(c.length),
                        padding: const EdgeInsets.only(left: 6),
                        child: Text(
                          '${c.length}',
                          style: TagPickerMetrics.countText.copyWith(
                            fontSize: 12,
                            color: cs.onSurfaceVariant.withValues(alpha: 0.7),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
        TagOriginalToggle(controller: c),
      ],
    );

    // 原地切换时没有托盘：已选的就在下面的分区里亮着。
    final tray = cfg.toggleInPlace
        ? const SizedBox(width: double.infinity)
        : AnimatedSize(
            duration: GlassTokens.motionDuration,
            curve: GlassTokens.motionCurve,
            alignment: Alignment.topLeft,
            child: c.isEmpty
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: AnimatedTagTray(
                      controller: c,
                      trailing: [if (showMode) TagModeToggle(controller: c)],
                    ),
                  ),
          );

    final sections = _homeSections(context, t);

    return FocusTraversalGroup(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          header,
          tray,
          const SizedBox(height: 8),
          CompositedTransformTarget(
            link: _link,
            child: TapRegion(
              groupId: _tapGroup,
              onTapInside: (_) {
                if (!_dismissed) return;
                _dismissed = false;
                _syncMenu();
              },
              onTapOutside: (_) {
                if (_dismissed || !_menu.isShowing) return;
                _dismissed = true;
                _syncMenu();
              },
              child: OverlayPortal(
                controller: _menu,
                overlayChildBuilder: (context) => _buildMenu(context, t, q),
                child: KeyedSubtree(
                  key: _pillKey,
                  child: TagSearchPill(
                    controller: _query,
                    focusNode: _focus,
                    onChanged: () {
                      _dismissed = false;
                      _syncMenu();
                    },
                  ),
                ),
              ),
            ),
          ),
          if (sections.isNotEmpty)
            AnimatedSize(
              duration: GlassTokens.motionDuration,
              curve: GlassTokens.motionCurve,
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: sections,
                ),
              ),
            ),
          if (widget.onBrowse != null) ...[
            const SizedBox(height: 6),
            _BrowseButton(controller: c, onTap: widget.onBrowse!),
          ],
        ],
      ),
    );
  }

  /// 搜索结果的悬浮下拉：与搜索框同宽，自己滚动。
  ///
  /// 方向按空间定：下面放得下就朝下开；放不下、而上面更宽裕就朝上开。高度按
  /// 内容来，最多 6 行，且不超过选定那一侧的可用空间（屏幕安全区以内、键盘
  /// 以上），所以不会伸出屏幕或钻到键盘底下。键盘弹出 / 收起时重新算一遍。
  Widget _buildMenu(BuildContext context, slang.Translations t, String q) {
    final box = _pillKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.attached || q.isEmpty) {
      return const SizedBox.shrink();
    }
    final c = widget.controller;
    final cs = Theme.of(context).colorScheme;
    // ⛔ 不能用 MediaQuery.of：外层（抽屉、弹窗的脚手架）会把键盘那一截
    // viewInsets 吃掉再往下传，拿到的是 0，下拉就钻到键盘底下去了。直接问窗口。
    final mq = MediaQueryData.fromView(View.of(context));
    const gap = 6.0;
    const edge = 12.0;
    final hits = tagPickerSearch(c, q, limit: 30);
    final pillTop = box.localToGlobal(Offset.zero).dy;
    final pillBottom = pillTop + box.size.height;
    final below =
        mq.size.height -
        math.max(mq.viewInsets.bottom, mq.padding.bottom) -
        pillBottom -
        gap -
        edge;
    final above = pillTop - mq.padding.top - gap - edge;
    final rows = hits.isEmpty ? 1 : math.min(hits.length, 6);
    final want = TagPickerMetrics.resultRow * rows + 12;
    final up = below < want && above > below;
    final maxHeight = math.max(
      TagPickerMetrics.resultRow + 12,
      math.min(want, up ? above : below),
    );
    return CompositedTransformFollower(
      link: _link,
      showWhenUnlinked: false,
      targetAnchor: up ? Alignment.topLeft : Alignment.bottomLeft,
      followerAnchor: up ? Alignment.bottomLeft : Alignment.topLeft,
      offset: Offset(0, up ? -gap : gap),
      child: Align(
        alignment: up ? Alignment.bottomLeft : Alignment.topLeft,
        child: SizedBox(
          width: box.size.width,
          child: TapRegion(
            groupId: _tapGroup,
            child: FadeTransition(
              opacity: _menuAnim,
              child: ScaleTransition(
                alignment: up ? Alignment.bottomCenter : Alignment.topCenter,
                scale: Tween<double>(begin: 0.96, end: 1).animate(
                  CurvedAnimation(
                    parent: _menuAnim,
                    curve: GlassTokens.motionCurve,
                  ),
                ),
                child: Material(
                  elevation: 10,
                  shadowColor: Colors.black38,
                  color: cs.surfaceContainerHigh,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: GlassTokens.stroke(cs),
                      width: GlassTokens.strokeWidth,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: maxHeight),
                    child: hits.isEmpty
                        ? _NoMatch(label: t.tagPicker.noMatch)
                        : ListView(
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 6,
                            ),
                            children: [
                              for (final h in hits)
                                TagResultRow(controller: c, hit: h),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _homeSections(BuildContext context, slang.Translations t) {
    final c = widget.controller;
    final cfg = c.config;
    final out = <Widget>[];
    final shown = <String>{};
    if (cfg.category) {
      final cats = c.catalog.browsable('category');
      if (cats.isNotEmpty) {
        out.add(
          _Section(
            caption: TagCaption(
              label: TagPickerLabels.group(t, 'category'),
              alert: !c.hasCategory,
            ),
            child: TagWrap(controller: c, tags: cats),
          ),
        );
      }
    }
    for (final s in cfg.home) {
      var tags = tagHomeEntries(c, s);
      if (tags.isEmpty) {
        // 分区删空了：编辑态一起收掉，不然它下次出现时直接是「点一下就删」。
        _editing.remove(s.kind);
        continue;
      }
      final total = tags.length;
      if (s.isPreview) {
        tags = tags
            .take(widget.compact ? 8 : TagPickerMetrics.previewCount)
            .toList();
      }
      final remove = s.onRemove;
      final editing = remove != null && _editing.contains(s.kind);
      final Widget caption = TagCaption(
        label: tagHomeLabel(t, s.kind),
        count: total,
      );
      out.add(
        _Section(
          caption: remove == null
              ? caption
              : Row(
                  children: [
                    Expanded(child: caption),
                    _EditToggle(
                      editing: editing,
                      label: editing ? t.tagPicker.done : t.common.edit,
                      onTap: () => setState(() {
                        if (!_editing.remove(s.kind)) _editing.add(s.kind);
                      }),
                    ),
                  ],
                ),
          child: editing
              ? Wrap(
                  spacing: TagPickerMetrics.chipSpacing,
                  children: [
                    for (final e in tags)
                      _RemovableChip(
                        key: ValueKey('rm:${e.id}'),
                        label: TagPickerLabels.tag(
                          c.catalog,
                          e.id,
                          original: c.original.value,
                        ),
                        semanticsLabel: t.tagPicker.removeTag(
                          name: TagPickerLabels.tag(
                            c.catalog,
                            e.id,
                            original: false,
                          ),
                        ),
                        onTap: () {
                          // 正在用的先取消，再从这一区删掉。
                          if (c.stateOf(e.id) != null) c.remove(e.id);
                          remove(e.id);
                          setState(() {});
                        },
                      ),
                  ],
                )
              : TagWrap(controller: c, tags: tags),
        ),
      );
      shown.addAll(tags.map((e) => e.id));
    }
    if (cfg.toggleInPlace) {
      // 已选、但不在上面任何分区里的（从搜索或浏览里选来的）：排在最前面一行，
      // 同样是点一下取消。
      final extra = [
        for (final id in c.ids)
          if (!shown.contains(id) &&
              !(cfg.category && c.catalog.isCategory(id)))
            id,
      ];
      if (extra.isNotEmpty) {
        out.insert(
          0,
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: TagWrap(
              controller: c,
              tags: tagHomeEntries(
                c,
                TagPickerHomeSection(TagPickerHomeKind.pool, ids: () => extra),
              ),
            ),
          ),
        );
      }
    }
    return out;
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.caption, required this.child});

  final Widget caption;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 2),
            child: caption,
          ),
          child,
        ],
      ),
    );
  }
}

/// 分区小标题右边的「编辑 / 完成」。
class _EditToggle extends StatelessWidget {
  const _EditToggle({
    required this.editing,
    required this.label,
    required this.onTap,
  });

  final bool editing;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return TagPressable(
      onTap: onTap,
      semanticsLabel: label,
      builder: (context, press) => AnimatedContainer(
        duration: GlassTokens.pressDuration,
        height: 26,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: editing
              ? cs.primary.withValues(alpha: 0.14)
              : press.hovered || press.pressed
              ? GlassTokens.pressedFill(cs)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(13),
          border: press.focused ? Border.all(color: cs.primary) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: editing ? cs.primary : cs.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

/// 编辑状态下的一枚标签：名字 + ×，点一下删除。
class _RemovableChip extends StatelessWidget {
  const _RemovableChip({
    super.key,
    required this.label,
    required this.semanticsLabel,
    required this.onTap,
  });

  final String label;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return TagPressable(
      onTap: onTap,
      semanticsLabel: semanticsLabel,
      builder: (context, press) => SizedBox(
        height: TagPickerMetrics.rowExtent,
        child: Center(
          widthFactor: 1,
          child: AnimatedContainer(
            duration: GlassTokens.pressDuration,
            height: TagPickerMetrics.chipHeight,
            padding: const EdgeInsets.only(
              left: TagPickerMetrics.chipPadding,
              right: 8,
            ),
            decoration: BoxDecoration(
              color: press.hovered || press.pressed
                  ? cs.error.withValues(alpha: 0.16)
                  : cs.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(
                TagPickerMetrics.chipHeight / 2,
              ),
              border: Border.all(
                color: press.focused
                    ? cs.error
                    : cs.error.withValues(alpha: 0.35),
                width: GlassTokens.strokeWidth,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TagPickerMetrics.chipText.copyWith(
                      color: cs.onSurface,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.close_rounded, size: 16, color: cs.error),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NoMatch extends StatelessWidget {
  const _NoMatch({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant),
      ),
    );
  }
}

/// 整行的「浏览全部标签 N ›」（收藏夹内筛选时是「按分组浏览」）。
class _BrowseButton extends StatelessWidget {
  const _BrowseButton({required this.controller, required this.onTap});

  final TagPickerController controller;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final allowed = controller.config.allowed;
    final n = allowed?.length ?? controller.catalog.browsableCount();
    final label = allowed != null
        ? t.tagPicker.browseByGroup
        : t.tagPicker.browseAll;
    return TagBrowseButton(label: label, count: n, onTap: onTap);
  }
}

/// 整行的浏览按钮的外观：`[格子] 文案  数量 ›`。
///
/// 一栏底部用它；不在一栏里的入口（搜索页的「浏览全部标签」）也用它，两处
/// 长得一样。[count] 为 null 不显示数量。
class TagBrowseButton extends StatelessWidget {
  const TagBrowseButton({
    super.key,
    required this.label,
    required this.onTap,
    this.count,
  });

  final String label;
  final int? count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final n = count;
    return TagPressable(
      onTap: onTap,
      builder: (context, press) => AnimatedContainer(
        duration: GlassTokens.pressDuration,
        height: GlassTokens.pillHeight + 6,
        padding: const EdgeInsets.only(left: 12, right: 8),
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
            Icon(Icons.grid_view_rounded, size: 18, color: cs.onSurface),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (n != null)
              Text(
                '$n',
                style: TagPickerMetrics.countText.copyWith(
                  fontSize: 12,
                  color: cs.onSurfaceVariant,
                ),
              ),
            Icon(Icons.chevron_right, size: 20, color: cs.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

/// 译名 / 原名的切换钮：一枚钮，亮着＝正在显示译名，点一下换。一栏和面板
/// 共用 [TagPickerController.original]。
class TagOriginalToggle extends StatelessWidget {
  const TagOriginalToggle({super.key, required this.controller});

  final TagPickerController controller;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    return ValueListenableBuilder<bool>(
      valueListenable: controller.original,
      builder: (context, original, _) {
        final cs = Theme.of(context).colorScheme;
        final on = !original;
        final label = original
            ? t.tagPicker.showTranslated
            : t.tagPicker.showOriginal;
        return TagPressable(
          onTap: () => controller.original.value = !original,
          selected: on,
          tooltip: label,
          semanticsLabel: label,
          // 命中区 44×44，看得见的圆钮 36。
          builder: (context, press) => SizedBox(
            width: GlassTokens.pillHeight,
            height: GlassTokens.pillHeight,
            child: Center(
              child: AnimatedContainer(
                duration: GlassTokens.motionDuration,
                curve: GlassTokens.motionCurve,
                width: TagPickerMetrics.chipHeight,
                height: TagPickerMetrics.chipHeight,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: on
                      ? GlassTokens.selectedHighlight(cs)
                      : press.hovered || press.pressed
                      ? cs.onSurface.withValues(alpha: 0.06)
                      : GlassTokens.fill(cs),
                  border: Border.all(
                    color: press.focused ? cs.primary : GlassTokens.stroke(cs),
                    width: press.focused ? 1.5 : GlassTokens.strokeWidth,
                  ),
                ),
                child: Icon(
                  Icons.translate,
                  size: 18,
                  color: on ? cs.onSecondaryContainer : cs.onSurfaceVariant,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// 「全部 | 任一」开关：选了 2 个以上包含标签时出现。
class TagModeToggle extends StatelessWidget {
  const TagModeToggle({super.key, required this.controller});

  final TagPickerController controller;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    return TagSegment(
      labels: [t.tagPicker.modeAll, t.tagPicker.modeAny],
      semanticsLabel: t.tagPicker.modeLabel,
      selected: controller.mode == TagPickerMatchMode.any ? 1 : 0,
      onChanged: (i) => controller.mode = i == 1
          ? TagPickerMatchMode.any
          : TagPickerMatchMode.all,
    );
  }
}
