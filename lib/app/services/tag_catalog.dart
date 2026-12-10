/// 标签目录：统一标签选择 / 浏览组件的数据层。
///
/// 从词库 JSON 的 `tags` 段建出来，纯 Dart，不依赖 Get / Flutter，可以在单测里
/// 直接拿 `assets/data/iwara_tags.min.json` 跑。
///
/// # 两份名单
///
/// - **浏览名单**（[browsable] / [sectionsOf] / [childrenOf]）：去掉别名（`a`）
///   和隐藏项（`h=1`）。分组浏览里一个东西只出现一次，别名只会让墙上多出一枚
///   一模一样的标签。
/// - **搜索名单**（[search]）：扫全量。屏蔽、精确筛选都要按站点上真实存在的 id
///   来，隐藏项和别名都必须搜得到；别名行由界面标出它对应的规范标签。
///
/// # 旧词库
///
/// 旧缓存或 CDN 上的旧词库可能完全没有分组字段（`g / u / p / r / a / h`）：
/// 这时所有标签都落进 `other`，[sectionsOf] 只出一个小组，不会抛异常。
library;

import 'package:i_iwara/app/services/tag_name_index.dart' show foldSearchText;

/// 目录里的一个标签。
class TagEntry {
  TagEntry._({
    required this.id,
    required this.name,
    required this.type,
    required this.sensitive,
    required this.group,
    required this.sub,
    required this.parent,
    required this.rank,
    required this.alias,
    required this.hidden,
    required this.searchNames,
  });

  /// 站点上的标签 id（原名）。
  final String id;

  /// 当前语言的译名；缺失时依次回退英文名、美化后的 id。
  final String name;

  /// 评级类型（词库的 `y`：`general` / `ecchi` / `character` …）。
  final String type;

  /// 站点标记为敏感。
  final bool sensitive;

  /// 一级组（词库的 `g`），缺省或不认识的值都当 `other`。
  /// 界面上 `act` 与 `fetish` 合成一组，见 [uiGroup]。
  final String group;

  /// 二级组（词库的 `u`）。
  final String? sub;

  /// 父级 id（词库的 `p`）：角色指向作品、续作指向本作。
  final String? parent;

  /// 知名度 1–3（词库的 `r`，缺省 1）。
  final int rank;

  /// 同义指向的规范 id（词库的 `a`）。有值的标签不进浏览名单。
  final String? alias;

  /// 不进浏览（词库的 `h=1`），但照样搜得到。
  final bool hidden;

  /// 只用于搜索的四种语言名字（原样，未折叠）。展示一律用 [name]。
  final List<String> searchNames;

  /// 界面上的一级组（`act` / `fetish` 合并为 `adult`）。
  String get uiGroup => TagCatalog.uiGroupOf(group);

  /// 浏览名单里有没有它。
  bool get browsable => alias == null && !hidden;

  @override
  String toString() => 'TagEntry($id)';
}

/// 小组里按作品再分出来的一块。[parentId] 为 null 表示「其他」。
class TagBlock {
  const TagBlock({required this.parentId, required this.tags});

  final String? parentId;
  final List<TagEntry> tags;
}

/// 一个分组页里的一个小组。
class TagSection {
  const TagSection({
    required this.key,
    required this.subKey,
    required this.groupKey,
    required this.tags,
    this.blocks,
  });

  /// 小组的唯一键：没有二级组的分组就是组名（`creator`），否则是
  /// `组名.二级组`（`character.game`）。
  final String key;

  /// 二级组；没有二级组表的分组为 null。
  final String? subKey;

  /// 词库里的一级组（成人页里是 `act` 或 `fetish`，不是 `adult`），
  /// 用来查二级组的名字。
  final String groupKey;

  /// 小组里的全部标签（已排序）。
  final List<TagEntry> tags;

  /// 按作品分出的块；小组不够大或成不了块时为 null。
  final List<TagBlock>? blocks;
}

/// 标签目录。构造很轻（只解析字段），搜索用的折叠文本在第一次搜索时才建。
class TagCatalog {
  TagCatalog._(this._byId, this.localeKey) {
    for (final e in _byId.values) {
      if (!e.browsable) continue;
      final p = e.parent;
      if (p == null) continue;
      (_kids[p] ??= <TagEntry>[]).add(e);
    }
  }

  /// 空目录：词库还没加载时的兜底，所有查询都返回空。
  factory TagCatalog.empty() => TagCatalog._(<String, TagEntry>{}, 'en');

  /// 从词库 JSON 的 `tags` 段建目录：`{id: {y, s, n: {..}, g, u, p, r, a, h}}`。
  ///
  /// 任何字段缺失或类型不对都不抛异常：分组字段缺失落进 `other`，名字缺失
  /// 回退美化后的 id。
  factory TagCatalog.fromTags(Map<String, dynamic> tags, String localeKey) {
    final byId = <String, TagEntry>{};
    tags.forEach((id, value) {
      if (id.isEmpty) return;
      final map = value is Map ? value : const <String, dynamic>{};
      final rawNames = map['n'];
      final names = <String, String>{};
      if (rawNames is Map) {
        for (final locale in _nameLocales) {
          final n = rawNames[locale];
          if (n is String && n.trim().isNotEmpty) names[locale] = n.trim();
        }
      }
      final name = names[localeKey] ?? names['en'] ?? prettifyId(id);
      final g = map['g'];
      final group = g is String && _knownGroups.contains(g) ? g : 'other';
      final r = map['r'];
      final rank = r is num ? r.toInt().clamp(1, 3) : 1;
      byId[id] = TagEntry._(
        id: id,
        name: name,
        type: map['y'] is String ? map['y'] as String : 'general',
        sensitive: _truthy(map['s']),
        group: group,
        sub: _str(map['u']),
        parent: _str(map['p']),
        rank: rank,
        alias: _str(map['a']),
        hidden: _truthy(map['h']),
        searchNames: List.unmodifiable(names.values),
      );
    });
    return TagCatalog._(byId, localeKey);
  }

  /// 建目录时用的语言 key（`zh-CN` / `zh-TW` / `ja` / `en`）。
  final String localeKey;

  final Map<String, TagEntry> _byId;

  /// 父级 id → 浏览名单里的子标签（未排序）。
  final Map<String, List<TagEntry>> _kids = {};

  /// 界面上的一级组，按显示顺序。
  static const List<String> uiGroups = [
    'work',
    'character',
    'music',
    'genre',
    'appearance',
    'outfit',
    'adult',
    'creator',
    'format',
    'category',
    'other',
  ];

  /// 二级组表：一级组 → 二级组键（按显示顺序）。没有表的一级组不分小组。
  /// 名字走 i18n（`tagPicker.subs`，键为 `一级组_二级组`）。
  static const Map<String, List<String>> subGroups = {
    'work': [
      'game',
      'anime_manga',
      'vtuber',
      'vocal_synth',
      'film_tv',
      'other',
    ],
    'character': [
      'game',
      'anime_manga',
      'vtuber',
      'vocal_synth',
      'film_tv',
      'original',
      'other',
    ],
    'music': ['song', 'artist'],
    'appearance': ['hair_eyes', 'body', 'species', 'other'],
    'outfit': [
      'swimwear',
      'underwear',
      'uniform',
      'traditional',
      'costume',
      'accessory',
      'exposure',
      'other',
    ],
    'act': [
      'sex',
      'oral',
      'anal',
      'masturbation',
      'toy',
      'group',
      'position',
      'other',
    ],
    'fetish': [
      'relationship',
      'domination',
      'body',
      'fluid',
      'monster',
      'other',
    ],
    'genre': [
      'dance',
      'story',
      'music_video',
      'animation',
      'parody',
      'setting',
      'other',
    ],
    'format': ['quality', 'orientation', 'camera', 'vr', 'tool', 'other'],
  };

  /// 小组至少多少个标签才考虑按作品分块。
  static const int blockMinSection = 50;

  /// 一个作品至少多少个标签才单独成块；不到的归进「其他」。
  static const int blockMinParent = 5;

  static const List<String> _nameLocales = ['zh-CN', 'zh-TW', 'ja', 'en'];

  static const Set<String> _knownGroups = {
    'work',
    'character',
    'music',
    'creator',
    'appearance',
    'outfit',
    'act',
    'fetish',
    'genre',
    'format',
    'category',
    'other',
  };

  static bool _truthy(Object? v) => v == 1 || v == true || v == '1';

  static String? _str(Object? v) => v is String && v.isNotEmpty ? v : null;

  /// 把 id 美化成可读文本：`3d_custom_girl` → `3d custom girl`。
  static String prettifyId(String id) => id.replaceAll('_', ' ');

  /// 词库一级组 → 界面一级组。
  static String uiGroupOf(String group) =>
      group == 'act' || group == 'fetish' ? 'adult' : group;

  /// 目录里的标签总数（含别名与隐藏项）。
  int get length => _byId.length;

  bool get isEmpty => _byId.isEmpty;

  /// 按 id 取标签；不在词库里返回 null。
  TagEntry? operator [](String id) => _byId[id];

  bool contains(String id) => _byId.containsKey(id);

  /// 全部标签（含别名与隐藏项）。
  Iterable<TagEntry> get all => _byId.values;

  /// 是不是「分类」组的标签（上传时必选恰好一个的那一组）。
  bool isCategory(String id) => _byId[id]?.group == 'category';

  /// 浏览名单里一个标签有多少子标签。
  int kidsCount(String id) => _kids[id]?.length ?? 0;

  bool _allows(TagEntry e, Set<String>? allowed) =>
      allowed == null || allowed.contains(e.id);

  /// 组内排序：给了 [counts] 时按条数多的在前；否则知名度高的在前，其次子
  /// 标签多的在前，其次 id 字典序。
  List<TagEntry> order(Iterable<TagEntry> tags, {Map<String, int>? counts}) {
    final list = tags.toList();
    if (counts != null) {
      list.sort((a, b) {
        final c = (counts[b.id] ?? 0).compareTo(counts[a.id] ?? 0);
        return c != 0 ? c : a.id.compareTo(b.id);
      });
      return list;
    }
    list.sort((a, b) {
      var c = b.rank.compareTo(a.rank);
      if (c != 0) return c;
      c = kidsCount(b.id).compareTo(kidsCount(a.id));
      if (c != 0) return c;
      return a.id.compareTo(b.id);
    });
    return list;
  }

  /// 一个界面分组里可浏览的标签（去掉别名和隐藏项），已排序。
  ///
  /// [allowed] 不为 null 时只留这些 id（收藏夹内筛选）。
  List<TagEntry> browsable(
    String uiGroup, {
    Set<String>? allowed,
    Map<String, int>? counts,
  }) => order(
    _byId.values.where(
      (e) => e.browsable && e.uiGroup == uiGroup && _allows(e, allowed),
    ),
    counts: counts,
  );

  /// 每个界面分组可浏览的标签数；没有标签的分组不在表里。
  Map<String, int> groupCounts({Set<String>? allowed}) {
    final out = <String, int>{};
    for (final e in _byId.values) {
      if (!e.browsable || !_allows(e, allowed)) continue;
      out.update(e.uiGroup, (n) => n + 1, ifAbsent: () => 1);
    }
    return out;
  }

  /// 浏览名单的总数。
  int browsableCount({Set<String>? allowed}) =>
      _byId.values.where((e) => e.browsable && _allows(e, allowed)).length;

  /// 一个界面分组按二级组拆成的小组（顺序照 [subGroups]），大小组再按作品分块。
  ///
  /// 成人页先排 `act` 的小组，再排 `fetish` 的。二级组缺失或不认识的标签归进
  /// 该组的 `other`；该组没有 `other` 时归进最后一个二级组。
  List<TagSection> sectionsOf(
    String uiGroup, {
    Set<String>? allowed,
    Map<String, int>? counts,
  }) {
    final tags = browsable(uiGroup, allowed: allowed, counts: counts);
    final out = <TagSection>[];
    void split(String g, List<TagEntry> list) {
      if (list.isEmpty) return;
      final keys = subGroups[g];
      if (keys == null) {
        out.add(
          TagSection(
            key: g,
            subKey: null,
            groupKey: g,
            tags: list,
            blocks: _blocksOf(list),
          ),
        );
        return;
      }
      final fallback = keys.contains('other') ? 'other' : keys.last;
      final buckets = {for (final k in keys) k: <TagEntry>[]};
      for (final t in list) {
        final s = t.sub;
        buckets[s != null && buckets.containsKey(s) ? s : fallback]!.add(t);
      }
      for (final k in keys) {
        final b = buckets[k]!;
        if (b.isEmpty) continue;
        out.add(
          TagSection(
            key: '$g.$k',
            subKey: k,
            groupKey: g,
            tags: b,
            blocks: _blocksOf(b),
          ),
        );
      }
    }

    if (uiGroup == 'adult') {
      split('act', tags.where((t) => t.group == 'act').toList());
      split('fetish', tags.where((t) => t.group == 'fetish').toList());
    } else {
      split(uiGroup, tags);
    }
    return out;
  }

  /// 小组 ≥ [blockMinSection] 个、且至少 2 个父级各有 ≥ [blockMinParent] 个
  /// 时才分块：大的父级按标签数从多到少各成一块，其余归进「其他」块（放最后）。
  List<TagBlock>? _blocksOf(List<TagEntry> tags) {
    if (tags.length < blockMinSection) return null;
    final byParent = <String, List<TagEntry>>{};
    for (final t in tags) {
      final p = t.parent;
      if (p == null || !_byId.containsKey(p)) continue;
      (byParent[p] ??= <TagEntry>[]).add(t);
    }
    final big =
        byParent.entries.where((e) => e.value.length >= blockMinParent).toList()
          ..sort((a, b) {
            final c = b.value.length.compareTo(a.value.length);
            return c != 0 ? c : a.key.compareTo(b.key);
          });
    if (big.length < 2) return null;
    final inBig = {for (final e in big) e.key};
    final rest = tags.where((t) => !inBig.contains(t.parent)).toList();
    return [
      for (final e in big) TagBlock(parentId: e.key, tags: e.value),
      if (rest.isNotEmpty) TagBlock(parentId: null, tags: rest),
    ];
  }

  /// 浏览名单里 [id] 的子标签（作品 → 它的角色 / 续作），已排序。
  List<TagEntry> childrenOf(
    String id, {
    Set<String>? allowed,
    Map<String, int>? counts,
  }) => order(
    (_kids[id] ?? const <TagEntry>[]).where((e) => _allows(e, allowed)),
    counts: counts,
  );

  // ---- 搜索 ----

  List<_SearchKey>? _searchKeys;

  List<_SearchKey> _keys() =>
      _searchKeys ??= [for (final e in _byId.values) _SearchKey.of(e)];

  /// 扫全量（含别名与隐藏项）搜索。
  ///
  /// 排序：完整 id 相等一定排第一；其次名字（含 id 本身与四种语言名）相等、
  /// 前缀、包含；同分时知名度高的在前，别名略往后让，再按 id 字典序。
  /// 每个名字既按小写原样比，也按 [foldSearchText] 折叠后比（全半角、假名、
  /// 标点与空白不敏感）。
  List<TagEntry> search(String query, {int limit = 30, Set<String>? allowed}) {
    final raw = query.trim();
    final q = raw.toLowerCase();
    if (q.isEmpty || limit <= 0) return const [];
    final fq = foldSearchText(raw);
    final scored = <({int score, TagEntry entry})>[];
    for (final k in _keys()) {
      final e = k.entry;
      if (!_allows(e, allowed)) continue;
      int base;
      if (e.id == raw) {
        base = 300;
      } else if (k.idLower == q) {
        base = 250;
      } else {
        base = 0;
        for (final s in k.lower) {
          base = _better(base, s, q);
          if (base == 100) break;
        }
        if (base < 100 && fq.isNotEmpty) {
          for (final s in k.folded) {
            base = _better(base, s, fq);
            if (base == 100) break;
          }
        }
      }
      if (base == 0) continue;
      scored.add((
        score: base * 10 + e.rank * 2 - (e.alias != null ? 1 : 0),
        entry: e,
      ));
    }
    scored.sort((a, b) {
      final c = b.score.compareTo(a.score);
      return c != 0 ? c : a.entry.id.compareTo(b.entry.id);
    });
    return [for (final s in scored.take(limit)) s.entry];
  }

  static int _better(int current, String s, String q) {
    if (s.isEmpty) return current;
    if (s == q) return 100;
    if (current < 60 && s.startsWith(q)) return 60;
    if (current < 30 && s.contains(q)) return 30;
    return current;
  }
}

/// 一个标签的全部可搜文本（小写原样一份、折叠后一份）。
class _SearchKey {
  _SearchKey(this.entry, this.idLower, this.lower, this.folded);

  factory _SearchKey.of(TagEntry e) {
    final idLower = e.id.toLowerCase();
    final lower = <String>{
      idLower,
      idLower.replaceAll('_', ' '),
      for (final n in e.searchNames) n.toLowerCase(),
    };
    final folded = <String>{for (final s in lower) foldSearchText(s)}
      ..remove('');
    return _SearchKey(e, idLower, lower.toList(), folded.toList());
  }

  final TagEntry entry;
  final String idLower;
  final List<String> lower;
  final List<String> folded;
}
