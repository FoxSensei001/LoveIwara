part of 'tag_picker_panel.dart';

/// 把当前页（首页 / 分组页 / 作品页）的内容整理成 [TagSectionDraft]，交给
/// [TagPageModel.build] 排版。
///
/// - 首页：分类（必选时）→ 小分区 →（窄容器）全部分组目录 → 大分区；
/// - 分组页：词库的小组（`sectionsOf`），大组按作品分块；
/// - 作品页：作品本身 → 角色 → 分部·续作 → 其他。
///
/// 没有作品分块的长列表按 [_chunk] 个一块切开，让懒加载有粒度可切。
class _PageDrafts {
  _PageDrafts({
    required TagPickerController controller,
    required this.view,
    required this.wide,
    required this.t,
  }) : _c = controller;

  static const int _chunk = 80;

  final TagPickerController _c;
  final _PanelView view;
  final bool wide;
  final slang.Translations t;

  List<TagBlockDraft> _chunked(List<TagEntry> tags) => [
    for (var i = 0; i < tags.length; i += _chunk)
      TagBlockDraft(tags: tags.sublist(i, math.min(i + _chunk, tags.length))),
  ];

  String _short(String label) => wide ? label : TagPickerLabels.short(label);

  List<TagSectionDraft> build() {
    switch (view.kind) {
      case _ViewKind.home:
        return _home();
      case _ViewKind.group:
        return _group(view.group!);
      case _ViewKind.work:
        return _work(view.id!);
    }
  }

  TagSectionDraft? _category() {
    if (!_c.config.category) return null;
    final cats = _c.catalog.browsable(
      'category',
      allowed: _c.config.allowed,
      counts: _c.config.counts,
    );
    if (cats.isEmpty) return null;
    final label = TagPickerLabels.group(t, 'category');
    return TagSectionDraft(
      key: 'home.category',
      label: label,
      tocLabel: _short(label),
      count: cats.length,
      blocks: _chunked(cats),
      alert: !_c.hasCategory,
    );
  }

  List<TagSectionDraft> _home() {
    final small = <TagSectionDraft>[];
    final big = <TagSectionDraft>[];
    final cat = _category();
    if (cat != null) small.add(cat);
    for (final s in _c.config.home) {
      final tags = tagHomeEntries(_c, s);
      if (tags.isEmpty) continue;
      final label = tagHomeLabel(t, s.kind);
      final d = TagSectionDraft(
        key: 'home.${s.kind.name}',
        label: label,
        tocLabel: _short(label),
        count: tags.length,
        blocks: _chunked(tags),
        drill: true,
      );
      (tags.length > TagPickerMetrics.bigHomeSection ? big : small).add(d);
    }
    final out = [...small];
    if (!wide || (small.isEmpty && big.isEmpty)) {
      final counts = _c.catalog.groupCounts(allowed: _c.config.allowed);
      final groups = [
        for (final g in TagCatalog.uiGroups)
          if ((counts[g] ?? 0) > 0) g,
      ];
      if (groups.isNotEmpty) {
        out.add(
          TagSectionDraft(
            key: 'home.dir',
            label: t.tagPicker.allGroups,
            tocLabel: _short(t.tagPicker.allGroups),
            count: groups.length,
            directory: true,
            blocks: [TagBlockDraft(tags: const [], directoryGroups: groups)],
          ),
        );
      }
    }
    return out..addAll(big);
  }

  List<TagSectionDraft> _group(String g) {
    final catalog = _c.catalog;
    final original = _c.original.value;
    final sections = catalog.sectionsOf(
      g,
      allowed: _c.config.allowed,
      counts: _c.config.counts,
    );
    final out = <TagSectionDraft>[];
    String? prev;
    for (final s in sections) {
      final label = TagPickerLabels.section(t, s);
      final blocks = s.blocks == null
          ? _chunked(s.tags)
          : [
              for (final b in s.blocks!)
                TagBlockDraft(
                  tags: b.tags,
                  parentId: b.parentId,
                  title: b.parentId == null
                      ? t.tagPicker.otherBlock
                      : TagPickerLabels.tag(
                          catalog,
                          b.parentId!,
                          original: original,
                        ),
                ),
            ];
      out.add(
        TagSectionDraft(
          key: s.key,
          label: label,
          tocLabel: _short(label),
          count: s.tags.length,
          blocks: blocks,
          brk: prev != null && prev != s.groupKey,
          drill: true,
          alert:
              _c.config.category && s.groupKey == 'category' && !_c.hasCategory,
        ),
      );
      prev = s.groupKey;
    }
    return out;
  }

  List<TagSectionDraft> _work(String id) {
    final catalog = _c.catalog;
    final self = catalog[id];
    if (self == null) return const [];
    final kids = catalog.childrenOf(
      id,
      allowed: _c.config.allowed,
      counts: _c.config.counts,
    );
    final chars = <TagEntry>[];
    final sequels = <TagEntry>[];
    final others = <TagEntry>[];
    for (final k in kids) {
      if (k.uiGroup == 'character') {
        chars.add(k);
      } else if (k.uiGroup == 'work') {
        sequels.add(k);
      } else {
        others.add(k);
      }
    }
    final name = TagPickerLabels.tag(catalog, id, original: _c.original.value);
    TagSectionDraft part(String key, String label, List<TagEntry> tags) =>
        TagSectionDraft(
          key: 'work.$key',
          label: label,
          tocLabel: _short(label),
          count: tags.length,
          blocks: _chunked(tags),
          drill: key == 'sequels',
        );
    return [
      // 作品本身那一枚：没有吸顶条，目录上显示作品名。
      TagSectionDraft(
        key: 'work.self',
        label: null,
        tocLabel: _short(name),
        count: 1,
        blocks: [
          TagBlockDraft(tags: [self]),
        ],
      ),
      if (chars.isNotEmpty)
        part('characters', t.tagPicker.work.characters, chars),
      if (sequels.isNotEmpty)
        part('sequels', t.tagPicker.work.sequels, sequels),
      if (others.isNotEmpty) part('others', t.tagPicker.work.others, others),
    ];
  }
}
