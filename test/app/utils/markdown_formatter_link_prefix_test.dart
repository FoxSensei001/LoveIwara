import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/utils/markdown_formatter.dart';

void main() {
  final formatter = MarkdownFormatter();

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

    test('Iwara 视频网址不加前缀（图标由渲染端画成胶囊）', () {
      const input = '[视频](https://iwara.tv/video/abc123)';
      expect(formatter.formatMarkdownLinks(input), equals(input));
    });
  });
}
