import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 一栏和面板共用的那几件事：点标签、首页分区取数、搜索结果行。

/// 点一下标签：即点即跳的配置直接跳走，否则选中 / 取消。
void tagPickerTap(TagPickerController c, String id, {bool exclude = false}) {
  if (c.config.commit == TagPickerCommit.jump) {
    c.config.onJump?.call(id);
    return;
  }
  if (exclude) {
    c.exclude(id);
  } else {
    c.toggle(id);
  }
}

/// 排除动作（加速键用）；配置不允许排除时为 null。
VoidCallback? tagPickerExcluder(TagPickerController c, String id) =>
    c.config.exclude && c.config.commit != TagPickerCommit.jump
    ? () => c.exclude(id)
    : null;

/// 首页一个分区的标签（已按 [TagPickerConfig.allowed] 过滤）。
///
/// 调用方给的 id 词库里没有时（常用池里从站点加的标签、收藏夹里的老标签、
/// 词库还没加载完）不丢掉，补一枚只有 id 的条目：落进「其他」，名字是美化
/// 后的 id。丢掉的话这些标签在一栏里就再也点不到了。
List<TagEntry> tagHomeEntries(
  TagPickerController c,
  TagPickerHomeSection section,
) {
  final catalog = c.catalog;
  final allowed = c.config.allowed;
  List<String> ids;
  if (section.ids != null) {
    ids = section.ids!();
  } else if (section.kind == TagPickerHomeKind.sens) {
    ids = [
      for (final e in catalog.order(
        catalog.all.where((e) => e.sensitive && e.browsable),
      ))
        e.id,
    ];
  } else if (section.kind == TagPickerHomeKind.folderTop && allowed != null) {
    final counts = c.config.counts ?? const <String, int>{};
    ids = allowed.toList()
      ..sort((a, b) => (counts[b] ?? 0).compareTo(counts[a] ?? 0));
  } else {
    ids = const [];
  }
  final seen = <String>{};
  return [
    for (final id in ids)
      if (id.isNotEmpty &&
          seen.add(id) &&
          (allowed == null || allowed.contains(id)))
        catalog[id] ?? _bareEntry(catalog.localeKey, id),
  ];
}

/// 词库外标签的占位条目，按 (语言, id) 缓存。
final Map<String, TagEntry> _bareEntries = {};

TagEntry _bareEntry(String localeKey, String id) => _bareEntries.putIfAbsent(
  '$localeKey|$id',
  () => TagCatalog.fromTags({id: const <String, dynamic>{}}, localeKey)[id]!,
);

/// 首页分区的名字。
String tagHomeLabel(slang.Translations t, TagPickerHomeKind kind) =>
    switch (kind) {
      TagPickerHomeKind.pool => t.tagPicker.home.pool,
      TagPickerHomeKind.recent => t.tagPicker.home.recent,
      TagPickerHomeKind.used => t.tagPicker.home.used,
      TagPickerHomeKind.sens => t.tagPicker.home.sens,
      TagPickerHomeKind.folderTop => t.tagPicker.home.folderTop,
      TagPickerHomeKind.hot => t.tagPicker.home.hot,
    };

/// 一条搜索结果：词库里的标签，或「未收录」的自由标签（[entry] 为 null）。
class TagSearchHit {
  const TagSearchHit(this.id, this.entry);

  final String id;
  final TagEntry? entry;
}

/// 搜索：扫全量（隐藏项、别名都搜得到）。只出词库里有的标签。
List<TagSearchHit> tagPickerSearch(
  TagPickerController c,
  String query, {
  required int limit,
}) {
  final q = query.trim();
  if (q.isEmpty) return const [];
  final catalog = c.catalog;
  final hits = [
    for (final e in catalog.search(q, limit: limit, allowed: c.config.allowed))
      TagSearchHit(e.id, e),
  ];
  return hits;
}

/// 搜索结果的一行：`[色点] 名字  id · 分组 › 作品 · 同 X  [条数]  [排除]`。
///
/// 结果在原地替换列表，不弹浮层；行尾的「排除」是看得见的排除入口。
class TagResultRow extends StatelessWidget {
  const TagResultRow({super.key, required this.controller, required this.hit});

  final TagPickerController controller;
  final TagSearchHit hit;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final c = controller;
    final catalog = c.catalog;
    final e = hit.entry;
    final st = c.stateOf(hit.id);
    final original = c.original.value;
    final name = TagPickerLabels.tag(catalog, hit.id, original: original);
    final aliasTo = e?.alias == null ? null : catalog[e!.alias!];
    final detail = e == null
        ? t.tagPicker.unknownTag
        : [
            original ? e.name : e.id,
            TagPickerLabels.path(t, catalog, e),
            if (aliasTo != null)
              t.tagPicker.sameAs(
                name: TagPickerLabels.tag(
                  catalog,
                  aliasTo.id,
                  original: original,
                ),
              ),
          ].join(' · ');
    final count = c.config.counts?[hit.id];
    final nameColor = switch (st) {
      TagPickState.include => cs.primary,
      TagPickState.exclude => cs.error,
      null => cs.onSurface,
    };
    final canExclude =
        c.config.exclude && c.config.commit != TagPickerCommit.jump;

    return SizedBox(
      height: TagPickerMetrics.resultRow,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: TagPressable(
              onTap: () => tagPickerTap(c, hit.id),
              onShiftTap: tagPickerExcluder(c, hit.id),
              selected: st != null,
              builder: (context, press) => AnimatedContainer(
                duration: GlassTokens.pressDuration,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: press.hovered || press.pressed
                      ? cs.onSurface.withValues(alpha: 0.06)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: press.focused
                      ? Border.all(color: cs.primary, width: 1.5)
                      : e == null
                      ? Border.all(color: GlassTokens.stroke(cs))
                      : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: e == null
                            ? cs.outline
                            : tagGroupColor(cs, e.uiGroup),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      flex: 0,
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: nameColor,
                          decoration: st == TagPickState.exclude
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: nameColor,
                        ),
                      ),
                    ),
                    if (st != null) ...[
                      const SizedBox(width: 6),
                      Icon(
                        st == TagPickState.exclude
                            ? Icons.remove_circle
                            : Icons.check_circle,
                        size: 16,
                        color: nameColor,
                      ),
                    ],
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        detail,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ),
                    if (count != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        '$count',
                        style: TagPickerMetrics.countText.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          if (canExclude) ...[
            const SizedBox(width: 6),
            TagPressable(
              onTap: () => c.exclude(hit.id),
              selected: st == TagPickState.exclude,
              builder: (context, press) => AnimatedContainer(
                duration: GlassTokens.pressDuration,
                constraints: const BoxConstraints(
                  minWidth: GlassTokens.pillHeight,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: press.hovered || st == TagPickState.exclude
                      ? cs.error.withValues(alpha: 0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: press.focused ? cs.error : GlassTokens.stroke(cs),
                    width: press.focused ? 1.5 : GlassTokens.strokeWidth,
                  ),
                ),
                child: Text(
                  t.tagPicker.exclude,
                  style: TextStyle(fontSize: 13, color: cs.error),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 分区小标题：`名字  条数`，可带一个提示点（分类必选但还没选）。
class TagCaption extends StatelessWidget {
  const TagCaption({
    super.key,
    required this.label,
    this.count,
    this.alert = false,
  });

  final String label;
  final int? count;
  final bool alert;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: cs.onSurfaceVariant,
            ),
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 6),
          Text(
            '$count',
            style: TagPickerMetrics.countText.copyWith(
              fontSize: 11.5,
              color: cs.onSurfaceVariant.withValues(alpha: 0.7),
            ),
          ),
        ],
        AnimatedSwitcher(
          duration: GlassTokens.motionDuration,
          transitionBuilder: (child, a) =>
              ScaleTransition(scale: a, child: child),
          child: alert
              ? Padding(
                  key: const ValueKey('alert'),
                  padding: const EdgeInsets.only(left: 6),
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: cs.error,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              : const SizedBox.shrink(key: ValueKey('none')),
        ),
      ],
    );
  }
}

/// 一组标签，自然宽度换行排（一栏与首页预览用；面板的大墙走布局模型）。
class TagWrap extends StatelessWidget {
  const TagWrap({
    super.key,
    required this.controller,
    required this.tags,
    this.drill = false,
    this.onDrill,
  });

  final TagPickerController controller;
  final List<TagEntry> tags;
  final bool drill;
  final ValueChanged<String>? onDrill;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final c = controller;
    return Wrap(
      spacing: TagPickerMetrics.chipSpacing,
      children: [
        for (final e in tags)
          buildTagChip(context, t, c, e, drill: drill, onDrill: onDrill),
      ],
    );
  }
}

/// 建一枚标签（一栏 / 面板共用）。[width] / [mainWidth] 由布局模型给。
Widget buildTagChip(
  BuildContext context,
  slang.Translations t,
  TagPickerController c,
  TagEntry e, {
  bool drill = false,
  ValueChanged<String>? onDrill,
  TagChipSpec? spec,
  double? width,
  double? mainWidth,
  FocusNode? focusNode,
}) {
  final original = c.original.value;
  final s = spec ?? tagChipSpec(c, e, drill: drill, original: original);
  return TagChip(
    key: ValueKey('chip:${e.id}'),
    spec: s,
    state: c.stateOf(e.id),
    width: width,
    mainWidth: mainWidth,
    focusNode: focusNode,
    tooltip: original ? e.name : (e.name == e.id ? null : e.id),
    onTap: () => tagPickerTap(c, e.id),
    onExclude: tagPickerExcluder(c, e.id),
    onDrill: s.drillCount > 0 && onDrill != null ? () => onDrill(e.id) : null,
    drillLabel: s.drillCount > 0
        ? t.tagPicker.drillInto(name: s.label, n: s.drillCount)
        : null,
  );
}

/// 一枚标签的外观参数（布局模型与渲染共用）。
TagChipSpec tagChipSpec(
  TagPickerController c,
  TagEntry e, {
  required bool drill,
  required bool original,
}) {
  final catalog = c.catalog;
  final allowed = c.config.allowed;
  final kids = !drill
      ? 0
      : allowed == null
      ? catalog.kidsCount(e.id)
      : catalog.childrenOf(e.id, allowed: allowed).length;
  return TagChipSpec(
    label: TagPickerLabels.tag(catalog, e.id, original: original),
    locked: c.isLocked(e.id),
    categoryIcon: c.config.category && e.group == 'category',
    count: c.config.counts == null ? null : (c.config.counts![e.id] ?? 0),
    drillCount: kids,
  );
}

/// [AnimatedSwitcher] 用的淡入淡出，过渡本身**不带 key**。
///
/// 框架默认的那只把子组件的 key 套在过渡上：A → B → A 切得比动画快时，还在退场的
/// 那份 A 和新进场的 A 撞 key，debug 下断言「Duplicate keys found」、这一帧画不出来。
/// 不带 key 时框架按进场序号给每一份编号，就不会撞。
Widget tagSwitcherFade(Widget child, Animation<double> animation) =>
    FadeTransition(opacity: animation, child: child);
