import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/pages/search/iwara_search_syntax.dart';
import 'package:i_iwara/common/enums/filter_enums.dart';
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

class FilterConfig {
  // 通用排序项（非 Oreno3D）
  static List<FilterFieldOption> _buildCommonSortVideoImage() {
    return [
      FilterFieldOption(
        value: 'date',
        label: slang.t.searchFilter.sortTypes.latest,
      ),
      FilterFieldOption(
        value: 'relevance',
        label: slang.t.searchFilter.sortTypes.relevance,
      ),
      FilterFieldOption(
        value: 'views',
        label: slang.t.searchFilter.sortTypes.views,
      ),
      FilterFieldOption(
        value: 'likes',
        label: slang.t.searchFilter.sortTypes.likes,
      ),
    ];
  }

  static List<FilterFieldOption> _buildCommonSortOthers() {
    return [
      FilterFieldOption(
        value: 'date',
        label: slang.t.searchFilter.sortTypes.latest,
      ),
      FilterFieldOption(
        value: 'relevance',
        label: slang.t.searchFilter.sortTypes.relevance,
      ),
    ];
  }

  /// Oreno3D 是**另一个站**的索引，排序值与 iwara 那套完全不同。
  ///
  /// ⛔ 这份列表原先在四处各抄了一遍（搜索页的菜单与标签、结果页的菜单与
  /// 「要不要显示排序钮」的判断），`getSortOptionsForSegment` 反倒对它返回空表。
  /// 收口到这里之后「本板块能怎么排」只有一个问法——AI 搜索也才问得出来。
  static List<FilterFieldOption> _buildOreno3dSort() {
    return [
      FilterFieldOption(value: 'hot', label: slang.t.oreno3d.sortTypes.hot),
      FilterFieldOption(
        value: 'favorites',
        label: slang.t.oreno3d.sortTypes.favorites,
      ),
      FilterFieldOption(
        value: 'latest',
        label: slang.t.oreno3d.sortTypes.latest,
      ),
      FilterFieldOption(
        value: 'popularity',
        label: slang.t.oreno3d.sortTypes.popularity,
      ),
    ];
  }

  static List<FilterFieldOption> getSortOptionsForSegment(
    SearchSegment segment,
  ) {
    switch (segment) {
      case SearchSegment.video:
      case SearchSegment.image:
        return _buildCommonSortVideoImage();
      case SearchSegment.post:
      case SearchSegment.user:
      case SearchSegment.playlist:
      case SearchSegment.forum:
      case SearchSegment.forum_posts:
        return _buildCommonSortOthers();
      case SearchSegment.oreno3d:
        return _buildOreno3dSort();
    }
  }

  static String getDefaultSortForSegment(SearchSegment segment) {
    if (segment == SearchSegment.oreno3d) return 'latest';
    return 'date';
  }

  static const Map<FilterFieldType, List<FilterOperator>> _operators = {
    FilterFieldType.STRING: [
      FilterOperator.CONTAINS,
      FilterOperator.EQUALS,
      FilterOperator.NOT_EQUALS,
    ],
    FilterFieldType.NUMBER: [
      FilterOperator.EQUALS,
      FilterOperator.NOT_EQUALS,
      FilterOperator.GREATER_THAN,
      FilterOperator.GREATER_EQUAL,
      FilterOperator.LESS_THAN,
      FilterOperator.LESS_EQUAL,
      FilterOperator.RANGE,
    ],
    FilterFieldType.DATE: [
      FilterOperator.EQUALS,
      FilterOperator.NOT_EQUALS,
      FilterOperator.GREATER_THAN,
      FilterOperator.GREATER_EQUAL,
      FilterOperator.LESS_THAN,
      FilterOperator.LESS_EQUAL,
      FilterOperator.RANGE,
    ],
    FilterFieldType.BOOLEAN: [FilterOperator.EQUALS],
    FilterFieldType.STRING_ARRAY: [FilterOperator.IN, FilterOperator.NOT_IN],
    FilterFieldType.SELECT: [FilterOperator.EQUALS, FilterOperator.NOT_EQUALS],
  };

  static List<FilterOperator> getOperatorsForType(FilterFieldType type) {
    return _operators[type] ?? [];
  }

  static final Map<SearchSegment, FilterContentType> _contentTypes = {
    SearchSegment.user: FilterContentType(
      id: 'users',
      name: slang.t.searchFilter.users,
      fields: [
        FilterField(
          name: 'username',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.username,
          iconData: Icons.person,
          iconColor: Colors.teal,
        ),
        FilterField(
          name: 'name',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.nickname,
          iconData: Icons.badge,
          iconColor: Colors.cyan,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.registrationDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
        FilterField(
          name: 'body',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.description,
          iconData: Icons.description,
          iconColor: Colors.indigo,
        ),
      ],
    ),
    SearchSegment.video: FilterContentType(
      id: 'videos',
      name: slang.t.searchFilter.videos,
      fields: [
        FilterField(
          name: 'title',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.title,
          iconData: Icons.title,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'body',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.description,
          iconData: Icons.description,
          iconColor: Colors.indigo,
        ),
        FilterField(
          name: 'tags',
          type: FilterFieldType.STRING_ARRAY,
          displayName: slang.t.searchFilter.tags,
          iconData: Icons.label,
          iconColor: Colors.red,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.publishDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
        FilterField(
          name: 'private',
          type: FilterFieldType.BOOLEAN,
          displayName: slang.t.searchFilter.private,
          iconData: Icons.lock,
          iconColor: Colors.grey,
        ),
        FilterField(
          name: 'duration',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.duration,
          iconData: Icons.timer,
          iconColor: Colors.orange,
        ),
        FilterField(
          name: 'likes',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.likes,
          iconData: Icons.favorite,
          iconColor: Colors.red,
        ),
        FilterField(
          name: 'views',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.views,
          iconData: Icons.visibility,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'comments',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.comments,
          iconData: Icons.comment,
          iconColor: Colors.green,
        ),
        FilterField(
          name: 'rating',
          type: FilterFieldType.SELECT,
          displayName: slang.t.searchFilter.rating,
          iconData: Icons.star,
          iconColor: Colors.amber,
          options: [
            FilterFieldOption(value: '', label: slang.t.searchFilter.all),
            FilterFieldOption(
              value: 'ecchi',
              label: slang.t.searchFilter.adult,
            ),
            FilterFieldOption(
              value: 'general',
              label: slang.t.searchFilter.general,
            ),
          ],
        ),
      ],
    ),
    SearchSegment.image: FilterContentType(
      id: 'images',
      name: slang.t.searchFilter.images,
      fields: [
        FilterField(
          name: 'title',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.title,
          iconData: Icons.title,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'tags',
          type: FilterFieldType.STRING_ARRAY,
          displayName: slang.t.searchFilter.tags,
          iconData: Icons.label,
          iconColor: Colors.red,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.publishDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
        FilterField(
          name: 'views',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.views,
          iconData: Icons.visibility,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'comments',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.comments,
          iconData: Icons.comment,
          iconColor: Colors.green,
        ),
        FilterField(
          name: 'images',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.imageCount,
          iconData: Icons.image,
          iconColor: Colors.pink,
        ),
        FilterField(
          name: 'likes',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.likes,
          iconData: Icons.favorite,
          iconColor: Colors.red,
        ),
        FilterField(
          name: 'body',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.description,
          iconData: Icons.description,
          iconColor: Colors.indigo,
        ),
        FilterField(
          name: 'rating',
          type: FilterFieldType.SELECT,
          displayName: slang.t.searchFilter.rating,
          iconData: Icons.star,
          iconColor: Colors.amber,
          options: [
            FilterFieldOption(value: '', label: slang.t.searchFilter.all),
            FilterFieldOption(
              value: 'ecchi',
              label: slang.t.searchFilter.adult,
            ),
            FilterFieldOption(
              value: 'general',
              label: slang.t.searchFilter.general,
            ),
          ],
        ),
      ],
    ),
    SearchSegment.post: FilterContentType(
      id: 'posts',
      name: slang.t.searchFilter.posts,
      fields: [
        FilterField(
          name: 'title',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.title,
          iconData: Icons.title,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'body',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.content,
          iconData: Icons.description,
          iconColor: Colors.indigo,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.publishDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
      ],
    ),
    SearchSegment.forum: FilterContentType(
      id: 'forum_threads',
      name: slang.t.searchFilter.forumThreads,
      fields: [
        FilterField(
          name: 'title',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.title,
          iconData: Icons.title,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.publishDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
      ],
    ),
    SearchSegment.forum_posts: FilterContentType(
      id: 'forum_posts',
      name: slang.t.searchFilter.forumPosts,
      fields: [
        FilterField(
          name: 'body',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.content,
          iconData: Icons.description,
          iconColor: Colors.indigo,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.publishDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
      ],
    ),
    SearchSegment.playlist: FilterContentType(
      id: 'playlists',
      name: slang.t.searchFilter.playlists,
      fields: [
        FilterField(
          name: 'title',
          type: FilterFieldType.STRING,
          isLocalizable: true,
          displayName: slang.t.searchFilter.title,
          iconData: Icons.title,
          iconColor: Colors.blue,
        ),
        FilterField(
          name: 'author',
          type: FilterFieldType.STRING,
          displayName: slang.t.searchFilter.author,
          iconData: Icons.person_outline,
          iconColor: Colors.deepPurple,
        ),
        FilterField(
          name: 'videos',
          type: FilterFieldType.NUMBER,
          displayName: slang.t.searchFilter.videoCount,
          iconData: Icons.video_library,
          iconColor: Colors.purple,
        ),
        FilterField(
          name: 'date',
          type: FilterFieldType.DATE,
          displayName: slang.t.searchFilter.createDate,
          iconData: Icons.calendar_today,
          iconColor: Colors.brown,
        ),
      ],
    ),
  };

  static FilterContentType? getContentType(SearchSegment segment) {
    return _contentTypes[segment];
  }

  /// 这个板块里叫 [name] 的字段；没有就是 null。
  static FilterField? fieldFor(SearchSegment segment, String name) {
    for (final field in getContentType(segment)?.fields ?? const []) {
      if (field.name == name) return field;
    }
    return null;
  }

  /// 一条筛选填得合不合法。null ＝没问题。
  ///
  /// ⛔ 收口在这里而不是各页各写一份：筛选抽屉与 AI 搜索弹窗用的是同一张卡
  /// （`FilterRowWidget`），校验跟着卡走才不会漂。
  ///
  /// 拦的都是**发出去服务端直接 500** 的写法（2026-12-10 实测）：区间只填一头、
  /// 数值字段给了小数或非数字（`{likes>1.5}`、`{likes>abc}`）。
  static String? validateFilter(Filter filter, SearchSegment segment) =>
      validateFilterForField(filter, fieldFor(segment, filter.field));

  /// [validateFilter] 的本体。[field] 为 null（字段不属于这个板块）时只做与
  /// 类型无关的检查。
  static String? validateFilterForField(Filter filter, FilterField? field) {
    if (filter.operator != FilterOperator.RANGE) {
      final text = filter.value is String
          ? (filter.value as String).trim()
          : '';
      // 还没填的不算错：它根本不会被拼进查询（见 generateFilterString）。
      if (text.isEmpty) return null;
      if (field?.type == FilterFieldType.NUMBER && int.tryParse(text) == null) {
        return slang.t.searchFilter.pleaseEnterValidNumber;
      }
      if (field?.type == FilterFieldType.DATE && _dayBounds(text) == null) {
        return slang.t.searchFilter.pleaseEnterValidDate;
      }
      return null;
    }

    if (filter.value is! Map) return slang.t.searchFilter.rangeValueFormatError;

    final rangeValue = filter.value as Map;
    final from = rangeValue['from']?.toString().trim();
    final to = rangeValue['to']?.toString().trim();

    if (from == null || from.isEmpty) {
      return slang.t.searchFilter.pleaseFillStartValue;
    }
    if (to == null || to.isEmpty) {
      return slang.t.searchFilter.pleaseFillEndValue;
    }

    if (field?.type == FilterFieldType.NUMBER) {
      final low = int.tryParse(from);
      final high = int.tryParse(to);
      if (low == null || high == null) {
        return slang.t.searchFilter.pleaseEnterValidNumber;
      }
      if (low >= high) {
        return slang.t.searchFilter.startValueMustBeLessThanEndValue;
      }
    } else if (field?.type == FilterFieldType.DATE) {
      final first = _dayBounds(from);
      final last = _dayBounds(to);
      if (first == null || last == null) {
        return slang.t.searchFilter.pleaseEnterValidDate;
      }
      // 起止同一天是合法的：就是「那一天」。
      if (first.start > last.start) {
        return slang.t.searchFilter.startDateMustBeBeforeEndDate;
      }
    }
    return null;
  }

  /// 「某一天」在本地时区的起止秒，**含头含尾**（当天 0:00:00 ~ 23:59:59）。
  ///
  /// ⛔ 日期筛选选的是一天，服务端比的是秒。早先直接拿当天 0 点的秒数去套
  /// 运算符：「等于」成了 `{date=秒}`（实测 0 条）、「≤ 某天」不含那天、区间
  /// 不含结束日、起止同一天 0 条（2026-12-10 实测）。所以一律先换成这一天的
  /// 起止，再按运算符取用，见 [_dateFilterString]。
  static ({int start, int end})? _dayBounds(String text) {
    final parsed = DateTime.tryParse(text.trim());
    if (parsed == null) return null;
    final local = parsed.toLocal();
    final start = DateTime(local.year, local.month, local.day);
    final next = DateTime(local.year, local.month, local.day + 1);
    return (
      start: start.millisecondsSinceEpoch ~/ 1000,
      end: next.millisecondsSinceEpoch ~/ 1000 - 1,
    );
  }

  /// 日期字段的单值运算符。区间 `[a..b]` 两头都含（实测 `{likes: [100..200]}`
  /// 与 `>=100` 且 `<=200` 同数），`!=[a..b]` 是它的补集（全站 − 那一天）。
  static String _dateFilterString(
    String fieldName,
    FilterOperator operator,
    String text,
  ) {
    final day = _dayBounds(text);
    if (day == null) return '';
    return switch (operator) {
      FilterOperator.NOT_EQUALS => '{$fieldName!=[${day.start}..${day.end}]}',
      FilterOperator.GREATER_THAN => '{$fieldName>${day.end}}',
      FilterOperator.GREATER_EQUAL => '{$fieldName>=${day.start}}',
      FilterOperator.LESS_THAN => '{$fieldName<${day.start}}',
      FilterOperator.LESS_EQUAL => '{$fieldName<=${day.end}}',
      _ => '{$fieldName: [${day.start}..${day.end}]}',
    };
  }

  /// 一组筛选 → 花括号串（空格分隔）。
  ///
  /// ⛔ 字段不属于这个板块的整条跳过。服务端对不存在的字段**静默忽略**：把视频
  /// 板块的 `{duration>600}` 发到用户板块，回来的是全部用户（实测 414319），
  /// 看着像筛过了其实没有。早先这里是 `orElse: fields.first`，拿第一个字段的
  /// 类型去拼别人的字段名。
  static String composeFilterString(
    List<Filter> filters,
    SearchSegment segment,
  ) {
    return [
      for (final filter in filters)
        if (fieldFor(segment, filter.field) case final field?)
          generateFilterString(filter, field),
    ].where((s) => s.isNotEmpty).join(' ');
  }

  /// 搜索框里的关键词 + 筛选抽屉里的条件 → 发给搜索仓库的那**一条**查询串。
  ///
  /// ⭐ 只有这一处拼：搜索结果页按它拼，AI 试搜也按它拼。两边各写一份的话，
  /// 模型验过的那条查询与用户按下搜索后真正发出去的迟早对不上（引号补没补、
  /// 筛选放前放后），「它说试过有 300 条、我点进去是空的」就是这么来的。
  ///
  /// ⛔ 关键词先补引号**再**拼筛选：筛选串里全是花括号，混进来会被一起当成待
  /// 加引号的词。oreno3d 是另一个站的搜索，不吃这套语法。
  static String composeSearchQuery({
    required String keyword,
    required SearchSegment segment,
    required List<Filter> filters,
    required bool exactMatch,
  }) {
    var query = keyword;
    if (segment != SearchSegment.oreno3d && exactMatch) {
      query = autoQuoteKeyword(query);
    }
    final filterStrings = composeFilterString(filters, segment);
    return filterStrings.isEmpty ? query : '$query $filterStrings';
  }

  /// 一条筛选 → 一对花括号；填得不完整或不合法就是空串（这一条不发）。
  ///
  /// ⛔ 宁可不发也别发坏的：数值给了非整数、文本只有空格，服务端都是 500，
  /// 整次搜索变成错误页。界面上的校验（[validateFilter]）是第一道，这里是
  /// 兜底——已保存的搜索、AI 填的表都不经过输入框。
  static String generateFilterString(Filter filter, FilterField field) {
    final fieldName = filter.locale != null
        ? '${filter.field}_${filter.locale}'
        : filter.field;
    final raw = filter.value;

    if (filter.operator == FilterOperator.RANGE) {
      if (raw is! Map) return '';
      final from = raw['from']?.toString().trim() ?? '';
      final to = raw['to']?.toString().trim() ?? '';
      // 半开区间服务端不报错、直接回 0 条（实测 `{likes: [100..]}`），所以
      // 两头都要有。
      if (from.isEmpty || to.isEmpty) return '';

      if (field.type == FilterFieldType.DATE) {
        final first = _dayBounds(from);
        final last = _dayBounds(to);
        if (first == null || last == null || first.start > last.start) {
          return '';
        }
        return '{$fieldName: [${first.start}..${last.end}]}';
      }
      if (field.type == FilterFieldType.NUMBER &&
          (int.tryParse(from) == null || int.tryParse(to) == null)) {
        return '';
      }
      return '{$fieldName: [$from..$to]}';
    }

    if (filter.operator == FilterOperator.IN ||
        filter.operator == FilterOperator.NOT_IN) {
      if (raw is! List) return '';
      final items = [
        for (final item in raw)
          if ('$item'.trim().isNotEmpty) '$item'.trim(),
      ];
      if (items.isEmpty) return '';
      final negate = filter.operator == FilterOperator.NOT_IN ? '!' : '';
      return '{$fieldName: $negate[${items.join(',')}]}';
    }

    if (raw == null || raw is Map || raw is List) return '';
    final text = raw.toString().trim();
    if (text.isEmpty) return '';

    if (field.type == FilterFieldType.DATE) {
      return _dateFilterString(fieldName, filter.operator, text);
    }
    if (field.type == FilterFieldType.NUMBER && int.tryParse(text) == null) {
      return '';
    }
    if (filter.operator == FilterOperator.CONTAINS) {
      return '{$fieldName: $text}';
    }
    return '{$fieldName${filter.operator.value}$text}';
  }

  static String getOperatorLabel(FilterOperator operator) {
    switch (operator) {
      case FilterOperator.CONTAINS:
        return slang.t.searchFilter.contains;
      case FilterOperator.EQUALS:
        return slang.t.searchFilter.equals;
      case FilterOperator.NOT_EQUALS:
        return slang.t.searchFilter.notEquals;
      case FilterOperator.GREATER_THAN:
        return slang.t.searchFilter.greaterThan;
      case FilterOperator.GREATER_EQUAL:
        return slang.t.searchFilter.greaterEqual;
      case FilterOperator.LESS_THAN:
        return slang.t.searchFilter.lessThan;
      case FilterOperator.LESS_EQUAL:
        return slang.t.searchFilter.lessEqual;
      case FilterOperator.RANGE:
        return slang.t.searchFilter.range;
      case FilterOperator.IN:
        return slang.t.searchFilter.kIn;
      case FilterOperator.NOT_IN:
        return slang.t.searchFilter.notIn;
    }
  }
}
