import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/services/tag_localization_service.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_common.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 「展示」：只读的标签墙（视频 / 图库详情页）。
///
/// 按分组显示：组名一行，下面是这一组的标签；只有一个分组（或词库没有分组
/// 数据）时不出组名，就是一面标签墙。点标签调 [onTap]；末尾的「⋯」打开操作弹层，每个标签一行，带字的按钮：
/// 看视频 / 常用 / 屏蔽 / 复制 / 详情。没传的回调对应的按钮不出现（复制总在）。
class TagDisplay extends StatelessWidget {
  const TagDisplay({
    super.key,
    required this.tags,
    this.onTap,
    this.onWatch,
    this.onToggleFavorite,
    this.isFavorite,
    this.onBlock,
    this.isBlocked,
    this.onCopy,
    this.onInfo,
    this.original = false,
    this.grouped = true,
    this.catalog,
  });

  /// 按分组分行、行首带组名。false 时是一面不分行的标签墙（标签很少的地方用）。
  final bool grouped;

  /// 站点原名（id）。
  final List<String> tags;
  final ValueChanged<String>? onTap;

  /// 「看视频」：按这个标签找视频。
  final ValueChanged<String>? onWatch;

  /// 「常用」：加入 / 移出常用标签。
  final ValueChanged<String>? onToggleFavorite;

  /// 某个标签当前是否在常用里（决定按钮写「加入常用」还是「移出常用」）。
  final bool Function(String id)? isFavorite;

  /// 「屏蔽」。给了 [isBlocked] 时是开关（已屏蔽的再点一下是取消屏蔽）。
  final ValueChanged<String>? onBlock;

  /// 某个标签当前是否已屏蔽（决定按钮的图标和提示）。
  final bool Function(String id)? isBlocked;

  /// 「复制」；为 null 时复制 id 到剪贴板。
  final ValueChanged<String>? onCopy;

  /// 「详情」：译名、原名、复制、翻译反馈等完整信息。给了时操作弹层每行多一枚
  /// 「详情」钮，标签上的右键 / 长按也打开它（只做加速）。
  final ValueChanged<String>? onInfo;

  /// 显示站点原名而不是译名。
  final bool original;

  /// 为 null 时取 [TagLocalizationService.catalog]（没注册时为空词库）。
  final TagCatalog? catalog;

  /// 展示用的小号标签：28 高、13 号字。这里是读的不是选的，不需要选择面板
  /// 那种 44 高的命中行。
  static const double _chipHeight = 28;
  static const double _gap = 6;
  static const double _rowGap = 10;

  TagCatalog get _catalog =>
      catalog ?? TagLocalizationService.catalog ?? TagCatalog.empty();

  /// 按分组切开：分组按 [TagCatalog.uiGroups] 的顺序，组内保持原顺序（角色里，
  /// 父作品也在列表里的排前面、按作品的顺序）。词库里没有的标签归到「其他」。
  static List<MapEntry<String, List<String>>> sections(
    TagCatalog catalog,
    List<String> tags,
  ) {
    final seen = <String>{};
    final byGroup = <String, List<String>>{};
    for (final id in tags) {
      if (!seen.add(id)) continue;
      (byGroup[catalog[id]?.uiGroup ?? 'other'] ??= []).add(id);
    }
    final works = byGroup['work'] ?? const <String>[];
    final chars = byGroup['character'];
    if (chars != null && works.isNotEmpty) {
      int rank(String id) {
        final i = works.indexOf(catalog[id]?.parent ?? '');
        return i < 0 ? works.length : i;
      }

      final order = {for (var i = 0; i < chars.length; i++) chars[i]: i};
      chars.sort((a, b) {
        final d = rank(a) - rank(b);
        return d != 0 ? d : order[a]! - order[b]!;
      });
    }
    return [
      for (final g in TagCatalog.uiGroups)
        if (byGroup[g] != null) MapEntry(g, byGroup.remove(g)!),
      for (final e in byGroup.entries) e,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final catalog = _catalog;
    final secs = sections(catalog, tags);
    if (secs.isEmpty) return const SizedBox.shrink();
    final ids = [for (final s in secs) ...s.value];
    final rows = grouped && secs.length > 1;

    Widget chip(String id) => _DisplayChip(
      key: ValueKey('disp:$id'),
      label: TagPickerLabels.tag(catalog, id, original: original),
      // 分行时组名已经在行首，标签上不再重复色点。
      dotColor: rows
          ? null
          : tagGroupColor(cs, catalog[id]?.uiGroup ?? 'other'),
      tooltip: original ? catalog[id]?.name : id,
      onTap: onTap == null ? null : () => onTap!(id),
      onSecondary: onInfo == null ? null : () => onInfo!(id),
    );

    final more = _more(context, t, cs, catalog, ids);
    if (!rows) {
      return Wrap(
        spacing: _gap,
        runSpacing: _gap,
        children: [for (final id in ids) chip(id), more],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < secs.length; i++) ...[
          if (i > 0) const SizedBox(height: _rowGap),
          Text(
            TagPickerLabels.group(t, secs[i].key),
            style: TextStyle(
              fontSize: 12,
              height: 1.2,
              fontWeight: FontWeight.w500,
              // 与相邻的 Oreno3D 卡片里的组名同色。
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: _gap,
            runSpacing: _gap,
            children: [
              for (final id in secs[i].value) chip(id),
              if (i == secs.length - 1) more,
            ],
          ),
        ],
      ],
    );
  }

  /// 末尾的「⋯」：打开操作弹层。
  Widget _more(
    BuildContext context,
    slang.Translations t,
    ColorScheme cs,
    TagCatalog catalog,
    List<String> ids,
  ) {
    return TagPressable(
      tooltip: t.tagPicker.display.actions,
      semanticsLabel: t.tagPicker.display.actions,
      onTap: () => showTagActionSheet(
        context,
        tags: ids,
        catalog: catalog,
        original: original,
        onWatch: onWatch,
        onToggleFavorite: onToggleFavorite,
        isFavorite: isFavorite,
        onBlock: onBlock,
        isBlocked: isBlocked,
        onCopy: onCopy,
        onInfo: onInfo,
      ),
      builder: (context, press) => SizedBox(
        width: _chipHeight + 4,
        height: _chipHeight,
        child: Center(
          child: AnimatedContainer(
            duration: GlassTokens.pressDuration,
            width: _chipHeight + 4,
            height: _chipHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(_chipHeight / 2),
              color: press.hovered || press.pressed
                  ? GlassTokens.pressedFill(cs)
                  : GlassTokens.fill(cs),
              border: Border.all(
                color: press.focused ? cs.primary : GlassTokens.stroke(cs),
                width: press.focused ? 1.5 : GlassTokens.strokeWidth,
              ),
            ),
            child: Icon(Icons.more_horiz, size: 16, color: cs.onSurface),
          ),
        ),
      ),
    );
  }
}

/// 展示用的一枚小标签。
class _DisplayChip extends StatelessWidget {
  const _DisplayChip({
    super.key,
    required this.label,
    this.dotColor,
    this.tooltip,
    this.onTap,
    this.onSecondary,
  });

  final String label;
  final Color? dotColor;
  final String? tooltip;
  final VoidCallback? onTap;
  final VoidCallback? onSecondary;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return TagPressable(
      onTap: onTap,
      onSecondary: onSecondary,
      tooltip: tooltip,
      builder: (context, press) => AnimatedContainer(
        duration: GlassTokens.pressDuration,
        height: TagDisplay._chipHeight,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: press.hovered || press.pressed
              ? GlassTokens.pressedFill(cs)
              : GlassTokens.fill(cs),
          borderRadius: BorderRadius.circular(TagDisplay._chipHeight / 2),
          border: Border.all(
            color: press.focused ? cs.primary : GlassTokens.stroke(cs),
            width: press.focused ? 1.5 : GlassTokens.strokeWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dotColor != null) ...[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                ),
              ),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.2,
                  color: cs.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 打开标签操作弹层：每个标签一行，带字的按钮。
///
/// 「看视频」要离开当前页：弹层先用自己的 context 关掉，等它出栈后再调
/// [onWatch]——调用方的跳转往往还要关掉弹层底下的弹窗（卡片预览），弹层还在
/// 栈顶时去 pop 会弹错路由。
Future<void> showTagActionSheet(
  BuildContext context, {
  required List<String> tags,
  TagCatalog? catalog,
  bool original = false,
  ValueChanged<String>? onWatch,
  ValueChanged<String>? onToggleFavorite,
  bool Function(String id)? isFavorite,
  ValueChanged<String>? onBlock,
  bool Function(String id)? isBlocked,
  ValueChanged<String>? onCopy,
  ValueChanged<String>? onInfo,
}) async {
  final t = slang.Translations.of(context);
  final cat = catalog ?? TagLocalizationService.catalog ?? TagCatalog.empty();
  final watch = await showGlassBottomSheet<String>(
    context: context,
    builder: (sheetContext) => GlassBottomSheet(
      title: t.tagPicker.display.actions,
      maxHeightFactor: 0.8,
      scrollable: true,
      child: _TagActionList(
        tags: tags,
        catalog: cat,
        original: original,
        onWatch: onWatch == null
            ? null
            : (id) => Navigator.of(sheetContext).pop(id),
        onToggleFavorite: onToggleFavorite,
        isFavorite: isFavorite,
        onBlock: onBlock,
        isBlocked: isBlocked,
        onCopy: onCopy,
        onInfo: onInfo,
      ),
    ),
  );
  if (watch != null) onWatch?.call(watch);
}

class _TagActionList extends StatefulWidget {
  const _TagActionList({
    required this.tags,
    required this.catalog,
    required this.original,
    this.onWatch,
    this.onToggleFavorite,
    this.isFavorite,
    this.onBlock,
    this.isBlocked,
    this.onCopy,
    this.onInfo,
  });

  final List<String> tags;
  final TagCatalog catalog;
  final bool original;
  final ValueChanged<String>? onWatch;
  final ValueChanged<String>? onToggleFavorite;
  final bool Function(String id)? isFavorite;
  final ValueChanged<String>? onBlock;
  final bool Function(String id)? isBlocked;
  final ValueChanged<String>? onCopy;
  final ValueChanged<String>? onInfo;

  @override
  State<_TagActionList> createState() => _TagActionListState();
}

class _TagActionListState extends State<_TagActionList> {
  final Set<String> _copied = {};

  void _copy(String id) {
    if (widget.onCopy != null) {
      widget.onCopy!(id);
    } else {
      Clipboard.setData(ClipboardData(text: id));
    }
    setState(() => _copied.add(id));
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final d = t.tagPicker.display;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final id in widget.tags)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: tagGroupColor(
                          cs,
                          widget.catalog[id]?.uiGroup ?? 'other',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        TagPickerLabels.tag(
                          widget.catalog,
                          id,
                          original: widget.original,
                        ),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        widget.original ? (widget.catalog[id]?.name ?? '') : id,
                        style: TextStyle(
                          fontSize: 12,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (widget.onWatch != null)
                      _ActionButton(
                        icon: Icons.play_circle_outline,
                        label: d.watch,
                        tooltip: d.watchTag(
                          name: TagPickerLabels.tag(
                            widget.catalog,
                            id,
                            original: widget.original,
                          ),
                        ),
                        onTap: () => widget.onWatch!(id),
                      ),
                    if (widget.onToggleFavorite != null)
                      _ActionButton(
                        icon: widget.isFavorite?.call(id) == true
                            ? Icons.star
                            : Icons.star_outline,
                        label: d.favorite,
                        tooltip: widget.isFavorite?.call(id) == true
                            ? d.removeFavorite
                            : d.addFavorite,
                        onTap: () {
                          widget.onToggleFavorite!(id);
                          setState(() {});
                        },
                      ),
                    if (widget.onBlock != null)
                      _ActionButton(
                        icon: widget.isBlocked?.call(id) == true
                            ? Icons.do_not_disturb_on
                            : Icons.block,
                        label: d.block,
                        tooltip: widget.isBlocked?.call(id) == true
                            ? t.tagPicker.manage.unblockTag
                            : d.blockTag,
                        destructive: true,
                        onTap: () {
                          widget.onBlock!(id);
                          setState(() {});
                        },
                      ),
                    _ActionButton(
                      icon: _copied.contains(id) ? Icons.check : Icons.copy,
                      label: d.copy,
                      tooltip: _copied.contains(id)
                          ? d.copied(id: id)
                          : d.copyId,
                      onTap: () => _copy(id),
                    ),
                    if (widget.onInfo != null)
                      _ActionButton(
                        icon: Icons.info_outline,
                        label: t.tagPicker.manage.details,
                        onTap: () => widget.onInfo!(id),
                      ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// 弹层里一枚带图标和字的按钮（44 高）。
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.tooltip,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final String? tooltip;
  final bool destructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fg = destructive ? cs.error : cs.onSurface;
    return TagPressable(
      onTap: onTap,
      tooltip: tooltip,
      builder: (context, press) => AnimatedContainer(
        duration: GlassTokens.pressDuration,
        height: GlassTokens.pillHeight,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: press.hovered || press.pressed
              ? GlassTokens.pressedFill(cs)
              : GlassTokens.fill(cs),
          borderRadius: BorderRadius.circular(GlassTokens.pillHeight / 2),
          border: Border.all(
            color: press.focused ? cs.primary : GlassTokens.stroke(cs),
            width: press.focused ? 1.5 : GlassTokens.strokeWidth,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              transitionBuilder: tagSwitcherFade,
              duration: GlassTokens.motionDuration,
              child: Icon(icon, key: ValueKey(icon), size: 18, color: fg),
            ),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 13.5, color: fg)),
          ],
        ),
      ),
    );
  }
}
