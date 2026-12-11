import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/utils/markdown_formatter.dart';

void main() {
  final formatter = MarkdownFormatter();
  Future<bool?> everyone(String _) async => true;

  group('MarkdownFormatter.formatMarkdownLinks 链接图标前缀', () {
    test('锚点链接不加图标', () {
      const input = '[跳转](#section)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('相对路径不加图标', () {
      const input = '[文档](docs/readme.md)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('Iwara 相对路径不加图标', () {
      const input = '[视频](/video/abc123)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('mailto 不加图标', () {
      const input = '[邮件](mailto:someone@example.com)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('夹带特殊字符的非网址不加图标', () {
      const input = '[标签](#@!?)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('绝对 http/https 网址不加前缀（网站图标由渲染端画进胶囊）', () {
      const input = '[站点](https://example.com)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });

    test('裸网址包成 markdown 链接，不带前缀', () {
      expect(
        formatter.formatMarkdownLinks('看 https://example.com/a 这里'),
        equals('看 [https://example.com/a](https://example.com/a) 这里'),
      );
    });

    // 网址到哪儿为止：多带一个字符进去，点开就是 404。
    String link(String url) => '[$url]($url)';

    test('网址后面紧跟中文标点或中文，不带进链接', () {
      expect(
        formatter.formatMarkdownLinks('看https://example.com/a/b。然后'),
        equals('看${link('https://example.com/a/b')}。然后'),
      );
      expect(
        formatter.formatMarkdownLinks('地址https://example.com/a这里'),
        equals('地址${link('https://example.com/a')}这里'),
      );
    });

    test('句末标点和强调记号不带进链接', () {
      expect(
        formatter.formatMarkdownLinks('see https://example.com/end.'),
        equals('see ${link('https://example.com/end')}.'),
      );
      expect(
        formatter.formatMarkdownLinks('**https://example.com/b**'),
        equals('**${link('https://example.com/b')}**'),
      );
    });

    test('括号里的网址：括号不带进链接，方括号前的最后一个字符也不丢', () {
      expect(
        formatter.formatMarkdownLinks('(https://example.com/x)'),
        equals('(${link('https://example.com/x')})'),
      );
      expect(
        formatter.formatMarkdownLinks('【见 https://example.com/abc】'),
        equals('【见 ${link('https://example.com/abc')}】'),
      );
    });

    test('代码里的网址不动，正文以行内代码开头也不错位', () {
      expect(
        formatter.formatMarkdownLinks('`https://a.com/x` 和 https://b.com/y'),
        equals('`https://a.com/x` 和 ${link('https://b.com/y')}'),
      );
    });

    test('已经写成链接的网址不再包一层；链接文字里的 @ 不改写', () async {
      const input = '[标题 @bob](https://example.com/a) https://example.com/a';
      final out = await formatter.formatMentions(
        formatter.formatMarkdownLinks(input),
        exists: everyone,
      );
      expect(
        out,
        equals(
          '[标题 @bob](https://example.com/a) ${link('https://example.com/a')}',
        ),
      );
    });

    test('成对括号属于网址，落单的右括号不属于', () {
      const wiki = 'https://en.wikipedia.org/wiki/Foo_(bar)';
      expect(formatter.formatMarkdownLinks('$wiki 维基'), '${link(wiki)} 维基');
    });

    test('只隔一个逗号的两个网址分开认；存档式地址不拆', () {
      expect(
        formatter.formatMarkdownLinks('https://a.com/2,https://a.com/3'),
        '${link('https://a.com/2')},${link('https://a.com/3')}',
      );
      const archived = 'https://web.archive.org/web/2020/https://a.com/x';
      expect(formatter.formatMarkdownLinks(archived), link(archived));
    });

    test('www 开头没写协议的也认，地址补成 https', () {
      expect(
        formatter.formatMarkdownLinks('看www.a.com/p。'),
        '看[www.a.com/p](https://www.a.com/p)。',
      );
      expect(formatter.formatMarkdownLinks('x.www.c.com'), 'x.www.c.com');
    });

    test('缩进代码块里的网址不动', () {
      const input = '    code https://a.com/indent';
      expect(formatter.formatMarkdownLinks(input), input);
    });

    test('Iwara 视频网址不加前缀（图标由渲染端画成胶囊）', () {
      const input = '[视频](https://iwara.tv/video/abc123)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });
  });

  group('MarkdownFormatter.formatMentions 只连查得到的人', () {
    test('名字后面还连着 .x / -x 的整个不认', () async {
      for (final input in ['@a.b 你好', '@bob-san 你好', '关注 @me@site.com']) {
        expect(await formatter.formatMentions(input, exists: everyone), input);
      }
    });

    test('查无此人、没查出来的保持原样；同名只查一次', () async {
      final asked = <String>[];
      final out = await formatter.formatMentions(
        '@bob @ghost @offline @bob',
        exists: (name) async {
          asked.add(name);
          return {'bob': true, 'ghost': false}[name];
        },
      );
      expect(
        out,
        '[@bob](https://www.iwara.tv/profile/bob) @ghost @offline '
        '[@bob](https://www.iwara.tv/profile/bob)',
      );
      expect(asked, ['bob', 'ghost', 'offline']);
    });

    test('句末标点不影响', () async {
      expect(
        await formatter.formatMentions('@bob. @bob- @bob。', exists: everyone),
        '[@bob](https://www.iwara.tv/profile/bob). '
        '[@bob](https://www.iwara.tv/profile/bob)- '
        '[@bob](https://www.iwara.tv/profile/bob)。',
      );
    });
  });

  group('MarkdownFormatter.repairEmphasis 紧挨中文的加粗', () {
    const hair = '\u200A';

    test('里侧是标点、外侧直接挨着字：垫一个极窄空格', () {
      expect(formatter.repairEmphasis('**加粗。**后面'), '**加粗。**$hair后面');
      expect(
        formatter.repairEmphasis('前面**[a](https://a.com/)**后面'),
        '前面$hair**[a](https://a.com/)**$hair后面',
      );
      expect(formatter.repairEmphasis('~~「删」~~后'), '~~「删」~~$hair后');
    });

    test('本来就生效的写法一个字符都不动', () {
      for (final input in [
        '**粗**体 2**3**4 **x** **y**',
        '**ddsdad [u](https://www.baidu.com/)**',
        '**加粗。** 后面',
        '**没闭合 [u](https://a.com/x)',
        '`**「码」**后`',
      ]) {
        expect(formatter.repairEmphasis(input), input);
      }
    });
  });

  group('MarkdownFormatter.normalizeLooseBlocks', () {
    test('紧跟文字的 --- / === 不把上一行变成标题', () {
      expect(formatter.normalizeLooseBlocks('一段\n---\n之后'), '一段\n\n---\n之后');
      expect(formatter.normalizeLooseBlocks('一句\n===\n另一句'), '一句\n\n===\n另一句');
      const table = '| a | b |\n|---|---|\n| 1 | 2 |';
      expect(formatter.normalizeLooseBlocks(table), table);
    });
  });
}
