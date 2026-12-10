import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/services/tag_name_index.dart';
import 'package:i_iwara/app/ui/pages/search/iwara_search_syntax.dart';
import 'package:i_iwara/app/ui/pages/search/widgets/filter_config.dart';
import 'package:i_iwara/common/enums/filter_enums.dart';
import 'package:i_iwara/common/enums/media_enums.dart';

/// 2026-12-10 对着真实接口量出来的几条硬约束（见 FilterConfig 与
/// iwara_search_syntax.dart 上的说明）。
void main() {
  Filter f(String field, FilterOperator op, Object value, {String? locale}) =>
      Filter(
        id: field,
        field: field,
        operator: op,
        value: value,
        locale: locale,
      );

  String video(Filter filter) =>
      FilterConfig.composeFilterString([filter], SearchSegment.video);

  int seconds(int y, int m, int d) =>
      DateTime(y, m, d).millisecondsSinceEpoch ~/ 1000;

  test('日期按「一整天」发：等于是当天的闭区间，≤ 含当天，区间含结束日', () {
    final start = seconds(2026, 11, 1);
    final end = seconds(2026, 11, 2) - 1;
    expect(
      video(f('date', FilterOperator.EQUALS, '2026-11-01')),
      '{date: [$start..$end]}',
    );
    expect(
      video(f('date', FilterOperator.NOT_EQUALS, '2026-11-01')),
      '{date!=[$start..$end]}',
    );
    expect(
      video(f('date', FilterOperator.GREATER_THAN, '2026-11-01')),
      '{date>$end}',
    );
    expect(
      video(f('date', FilterOperator.GREATER_EQUAL, '2026-11-01')),
      '{date>=$start}',
    );
    expect(
      video(f('date', FilterOperator.LESS_THAN, '2026-11-01')),
      '{date<$start}',
    );
    expect(
      video(f('date', FilterOperator.LESS_EQUAL, '2026-11-01')),
      '{date<=$end}',
    );

    final sameDay = f('date', FilterOperator.RANGE, {
      'from': '2026-11-01',
      'to': '2026-11-01',
    });
    expect(video(sameDay), '{date: [$start..$end]}');
    expect(FilterConfig.validateFilter(sameDay, SearchSegment.video), isNull);

    final reversed = f('date', FilterOperator.RANGE, {
      'from': '2026-11-02',
      'to': '2026-11-01',
    });
    expect(video(reversed), '');
    expect(
      FilterConfig.validateFilter(reversed, SearchSegment.video),
      isNotNull,
    );
  });

  test('会让服务端 500 的值不发出去，校验也拦得住', () {
    for (final bad in ['1.5', 'abc', '1 000']) {
      final filter = f('likes', FilterOperator.GREATER_THAN, bad);
      expect(video(filter), '', reason: bad);
      expect(
        FilterConfig.validateFilter(filter, SearchSegment.video),
        isNotNull,
        reason: bad,
      );
    }
    expect(
      video(f('likes', FilterOperator.GREATER_THAN, ' 100 ')),
      '{likes>100}',
    );
    expect(
      video(f('likes', FilterOperator.RANGE, {'from': '1.5', 'to': '9'})),
      '',
    );
    expect(
      video(f('likes', FilterOperator.RANGE, {'from': '100', 'to': ''})),
      '',
    );
    expect(video(f('title', FilterOperator.CONTAINS, '   ', locale: 'en')), '');
    expect(
      video(f('title', FilterOperator.CONTAINS, ' miku ', locale: 'en')),
      '{title_en: miku}',
    );
  });

  test('字段不属于这个板块的筛选整条跳过', () {
    final filters = [
      f('duration', FilterOperator.GREATER_THAN, '600'),
      f('tags', FilterOperator.IN, ['hatsune_miku']),
      f('date', FilterOperator.GREATER_EQUAL, '2026-11-01'),
    ];
    expect(
      FilterConfig.composeFilterString(filters, SearchSegment.user),
      '{date>=${seconds(2026, 11, 1)}}',
    );
    expect(
      FilterConfig.composeSearchQuery(
        keyword: 'miku',
        segment: SearchSegment.user,
        filters: filters.take(2).toList(),
        exactMatch: false,
      ),
      'miku',
    );
  });

  test('补引号只给靠分词器切词的文字：韩文、拉丁不补', () {
    expect(autoQuoteKeyword('初音ミク'), '"初音ミク"');
    expect(autoQuoteKeyword('한국'), '한국');
    expect(autoQuoteKeyword('댄스 원신'), '댄스 원신');
    expect(willAutoQuote('한국'), isFalse);
    expect(autoQuoteKeyword('miku dance'), 'miku dance');
    // 表情符号是代理对，早先被坏掉的字符区间当成了「两个 CJK 字」。
    expect(autoQuoteKeyword('\u{1F600}\u{1F600}'), '\u{1F600}\u{1F600}');
    expect(keywordMatchesLoosely('한국'), isFalse);
    expect(keywordMatchesLoosely('初音ミク'), isTrue);
    // 兼容汉字区（U+F900 起）仍然算汉字。
    expect(autoQuoteKeyword('\u{F900}\u{F901}'), '"\u{F900}\u{F901}"');
    // 全角空格会毁掉引擎的 AND，顺手规整成半角。
    expect(autoQuoteKeyword('初音ミク　ダンス'), '"初音ミク" "ダンス"');
  });

  test('拉丁字母之间的斜杠是名字的一部分，不当别名分隔符', () {
    final index = TagNameIndex.fromTags({
      'fate_grand_order': {
        'n': {'en': 'Fate/Grand Order', 'ja': 'Fate/Grand Order'},
      },
      'albedo': {
        'n': {'zh-CN': '雅儿贝德/阿贝多', 'ja': '小夜/SAYO'},
      },
    });
    expect(index.match('Fate'), isNull);
    expect(index.match('Fate/Grand Order')?.aliases['en'], 'Fate/Grand Order');
    expect(index.match('阿贝多')?.slugs, ['albedo']);
    expect(index.match('SAYO')?.slugs, ['albedo']);
  });
}
