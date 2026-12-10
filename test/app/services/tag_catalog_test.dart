import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';

void main() {
  final tags =
      (jsonDecode(File('assets/data/iwara_tags.min.json').readAsStringSync())
              as Map<String, dynamic>)['tags']
          as Map<String, dynamic>;
  final catalog = TagCatalog.fromTags(tags, 'zh-CN');

  test('每个 id 按原名搜索，第一条都是它自己', () {
    final misses = <String>[];
    for (final id in tags.keys) {
      final hits = catalog.search(id, limit: 1);
      if (hits.isEmpty || hits.first.id != id) misses.add(id);
    }
    expect(misses, isEmpty);
  });

  test("search('loli') 第一条是 loli（隐藏项也搜得到）", () {
    expect(catalog.search('loli').first.id, 'loli');
  });

  test('浏览名单里没有别名和隐藏项', () {
    for (final g in TagCatalog.uiGroups) {
      final list = catalog.browsable(g);
      expect(list.where((e) => e.alias != null || e.hidden), isEmpty);
      for (final s in catalog.sectionsOf(g)) {
        expect(s.tags.where((e) => e.alias != null || e.hidden), isEmpty);
      }
    }
  });

  test('字段全部缺失的旧词库也能建目录', () {
    final old = TagCatalog.fromTags({
      'foo_bar': <String, dynamic>{},
      'baz': {'n': 'not a map', 'g': 42, 'r': 'x'},
      'qux': null,
      'with_name': {
        'n': {'en': 'With Name'},
      },
    }, 'zh-CN');
    expect(old.length, 4);
    expect(old['foo_bar']!.name, 'foo bar');
    expect(old['with_name']!.name, 'With Name');
    expect(old.browsable('other').length, 4);
    expect(old.sectionsOf('other').single.tags.length, 4);
    expect(old.sectionsOf('character'), isEmpty);
    expect(old.childrenOf('foo_bar'), isEmpty);
    expect(old.search('baz').first.id, 'baz');
  });
}
