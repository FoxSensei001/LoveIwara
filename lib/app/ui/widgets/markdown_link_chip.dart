import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:i_iwara/app/utils/markdown_formatter.dart';
import 'package:i_iwara/app/utils/url_utils.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:material_ui/material_ui.dart';

/// 正文里的网址链接画成一枚胶囊：
/// - 站内链接（视频、图库、作者、播放列表、论坛、帖子、规则、投票）：类型色 + 实心图标；
/// - 站外链接：中性灰 + 那个网站自己的图标（取不到就是「链接」图标）；
/// - 时间节点（点了跳到视频那一秒）：主题色 + 时钟图标。
///
/// 不是完整网址的（锚点、相对路径、mailto…）照包里原来的样子画。
///
/// 类型是从链接地址认出来的，所以文本里不用再拼任何前缀。
///
/// ## ⛔ 胶囊是「行内文字 + 画在文字底下的圆角底」，不是一整块控件
///
/// 第一版把整枚胶囊做成一个 `WidgetSpan`。控件在一行文字里是**不可折行**的一整
/// 块：标题一长，它要么整块掉到下一行、把上一行留空，要么被截成省略号——窄屏上
/// 稍长一点的视频标题全是这样（2026-12-11 用户报障）。
///
/// 现在标题就是普通的行内文字，跟着段落正常折行；圆角底由 [MarkdownChipText]
/// 按文字实际落在哪几行、每行占多宽逐行画出来，所以折到第二、第三行的部分
/// 一样有底色和圆角。两者必须配套使用：[markdownLinkChipGenerator] 产出带记号的
/// [LinkChipSpan]，[MarkdownChipText] 认这个记号去画底。
///
/// [dark] / [primary] 由调用方给：span 构建时手里没有 context。
SpanNodeGeneratorWithTag markdownLinkChipGenerator({
  required bool dark,
  required Color primary,
}) => SpanNodeGeneratorWithTag(
  tag: MarkdownTag.a.name,
  generator: (e, config, visitor) {
    final kind = MarkdownLinkKind.of(e.attributes['href'] ?? '');
    return kind == null
        ? LinkNode(e.attributes, config.a)
        : _LinkChipNode(
            e.attributes,
            config.a,
            kind,
            dark: dark,
            primary: primary,
          );
  },
);

/// 一种链接的图标和颜色。
class MarkdownLinkKind {
  final IconData icon;

  /// null = 跟主题色走（时间节点用）。
  final Color? color;

  /// 站外链接才有：那个网站的图标地址。
  final String? faviconUrl;

  const MarkdownLinkKind._(this.icon, this.color, {this.faviconUrl});

  static const _video = MarkdownLinkKind._(
    Icons.smart_display_rounded,
    Color(0xFFE5484D),
  );
  static const _image = MarkdownLinkKind._(
    Icons.image_rounded,
    Color(0xFF8E4EC6),
  );
  static const _profile = MarkdownLinkKind._(
    Icons.person_rounded,
    Color(0xFF3E63DD),
  );
  static const _playlist = MarkdownLinkKind._(
    Icons.playlist_play_rounded,
    Color(0xFFF08C00),
  );
  static const _forum = MarkdownLinkKind._(
    Icons.forum_rounded,
    Color(0xFF12A594),
  );
  static const _post = MarkdownLinkKind._(
    Icons.article_rounded,
    Color(0xFF30A46C),
  );
  static const _rule = MarkdownLinkKind._(
    Icons.verified_user_rounded,
    Color(0xFF687076),
  );
  static const _poll = MarkdownLinkKind._(
    Icons.poll_rounded,
    Color(0xFFD6409F),
  );
  static const _timestamp = MarkdownLinkKind._(Icons.schedule_rounded, null);
  static const _externalColor = Color(0xFF5B6470);

  /// 既不是时间节点、也不是完整网址（没有 http/https 或没有主机名）时返回 null。
  static MarkdownLinkKind? of(String href) {
    final url = href.trim();
    if (url.startsWith(MarkdownFormatter.timestampScheme)) return _timestamp;
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme != 'http' && uri.scheme != 'https') return null;

    final info = UrlUtils.parseUrl(url);
    if (info.isIwaraUrl) {
      final kind = switch (info.type) {
        IwaraUrlType.video => _video,
        IwaraUrlType.image => _image,
        IwaraUrlType.profile => _profile,
        IwaraUrlType.playlist => _playlist,
        IwaraUrlType.forum || IwaraUrlType.forumThread => _forum,
        IwaraUrlType.post => _post,
        IwaraUrlType.rule => _rule,
        IwaraUrlType.poll => _poll,
        IwaraUrlType.unknown => null,
      };
      if (kind != null) return kind;
    }
    final favicon = UrlUtils.getFaviconUrl(url);
    return MarkdownLinkKind._(
      Icons.link_rounded,
      _externalColor,
      faviconUrl: favicon.isEmpty ? null : favicon,
    );
  }

  /// 链接文字就是网址本身时，去掉协议头和 `www.`，胶囊里只留有用的那一截。
  static String tidyLabel(String label, String href) {
    final text = label.trim();
    if (text.isEmpty) return tidyLabel(href, href);
    final scheme = RegExp(r'^https?://(www\.)?', caseSensitive: false);
    if (!scheme.hasMatch(text)) return text;
    var out = text.replaceFirst(scheme, '');
    if (out.endsWith('/')) out = out.substring(0, out.length - 1);
    return out.isEmpty ? text : out;
  }
}

/// 一枚胶囊在段落里占的那一段。[MarkdownChipText] 靠这个类型认出它。
class LinkChipSpan extends TextSpan {
  const LinkChipSpan({
    required this.background,
    required this.fontSize,
    required List<InlineSpan> super.children,
  });

  final Color background;

  /// 所在段落的字号（未乘系统字号缩放），圆角底的高度按它算。
  final double fontSize;
}

class _LinkChipNode extends ElementNode {
  final Map<String, String> attributes;
  final LinkConfig linkConfig;
  final MarkdownLinkKind kind;
  final bool dark;
  final Color primary;

  _LinkChipNode(
    this.attributes,
    this.linkConfig,
    this.kind, {
    required this.dark,
    required this.primary,
  });

  @override
  InlineSpan build() {
    final url = attributes['href'] ?? '';
    final built = [for (final child in children) child.build()];
    // 链接里包的是图片（`[![图](…)](…)`）：没有标题可画，照原样放图
    var hasWidget = false;
    for (final span in built) {
      span.visitChildren((s) {
        if (s is WidgetSpan) hasWidget = true;
        return !hasWidget;
      });
    }
    if (hasWidget) return TextSpan(children: built);
    final label = MarkdownLinkKind.tidyLabel(
      built.map((s) => s.toPlainText()).join(),
      url,
    );
    final base = parentStyle ?? const TextStyle();
    final fontSize = base.fontSize ?? 15;
    // 字和图标：类型色往黑（浅色）/ 白（深色）靠一点，保证在淡底上读得清
    final color = kind.color ?? primary;
    final fg = dark
        ? Color.lerp(color, Colors.white, 0.38)!
        : Color.lerp(color, Colors.black, 0.22)!;
    void open() => linkConfig.onTap?.call(url);
    final labelStyle = base.copyWith(
      color: fg,
      fontWeight: FontWeight.w500,
      decoration: TextDecoration.none,
      // 时间节点是数字：等宽数字，几枚并排时不会一宽一窄
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final (head, rest) = _splitHead(label);

    return LinkChipSpan(
      background: color.withValues(alpha: dark ? 0.22 : 0.11),
      fontSize: fontSize,
      children: [
        WidgetSpan(
          // 按字的基线对齐：开头这一小块里的字和后面的字落在同一条线上
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: _ChipHead(
            kind: kind,
            color: fg,
            fontSize: fontSize,
            text: head,
            style: labelStyle,
            onTap: open,
          ),
        ),
        TextSpan(
          // 末尾的 U+2002 是右侧留白：它不许与前一个字分开，不会单独掉到下一行
          text: '$rest\u2002',
          style: labelStyle,
          mouseCursor: SystemMouseCursors.click,
          recognizer: TapGestureRecognizer()..onTap = open,
        ),
      ],
    );
  }

  static final RegExp _wordChar = RegExp(r"^[A-Za-z0-9@._\-:#'&+]$");

  /// 把标题拆成「跟图标绑在一起的开头」和「正常折行的其余部分」。
  ///
  /// ⛔ 图标不能单独做成一个内嵌控件：排版引擎在内嵌控件前后**总是**允许折行，
  /// 加不折行字符也拦不住——网址这种中间没有断点的标题会整串掉到下一行，把
  /// 图标孤零零留在上一行末尾。所以图标和标题的第一个词做成同一个控件。
  ///
  /// 开头取一个完整的词（字母数字连着的那一截，最多 16 个字符），不然单词会从
  /// 中间被拆到两行；中日文、表情这类逐字可折行的只取第一个字。
  static (String head, String rest) _splitHead(String label) {
    final chars = label.characters;
    if (chars.isEmpty) return ('', '');
    var count = 1;
    if (_wordChar.hasMatch(chars.first)) {
      for (final c in chars.skip(1)) {
        if (count >= 16 || !_wordChar.hasMatch(c)) break;
        count++;
      }
    }
    return (chars.take(count).string, chars.skip(count).string);
  }

  @override
  TextStyle get style =>
      parentStyle?.merge(linkConfig.style) ?? linkConfig.style;
}

/// 胶囊开头那一小块：左侧留白 + 图标 + 标题的第一个词（为什么要带上第一个词，
/// 见 [_LinkChipNode._splitHead]）。底色不在这里画，由 [MarkdownChipText] 连同
/// 后面的文字一起画。
class _ChipHead extends StatelessWidget {
  final MarkdownLinkKind kind;
  final Color color;
  final double fontSize;
  final String text;
  final TextStyle style;
  final VoidCallback onTap;

  const _ChipHead({
    required this.kind,
    required this.color,
    required this.fontSize,
    required this.text,
    required this.style,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(kind.icon, size: fontSize * 1.08, color: color);
    final favicon = kind.faviconUrl;
    // 内嵌控件已经被正文按系统字号整体缩放过一次，里面的字不能再放大一次，
    // 否则调大字号时这一块会成平方倍。
    return MediaQuery.withNoTextScaling(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.only(left: fontSize * 0.42),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (favicon == null)
                  fallback
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(fontSize * 0.22),
                    child: CachedNetworkImage(
                      imageUrl: favicon,
                      width: fontSize,
                      height: fontSize,
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 120),
                      // 加载期间先画通用图标，别留一块空白
                      placeholder: (_, _) => fallback,
                      errorWidget: (_, _, _) => fallback,
                    ),
                  ),
                SizedBox(width: fontSize * 0.28),
                Text(
                  text,
                  maxLines: 1,
                  softWrap: false,
                  // 行高压紧，这一块才不会把所在那一行撑高
                  style: style.copyWith(height: 1.2),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 一段正文。里面有胶囊时，在文字底下逐行画出它们的圆角底；没有胶囊时就是
/// 一个普通的 `Text.rich`，不多一层。
///
/// 交给 `MarkdownGenerator.richTextBuilder` 用，见 [markdownLinkChipGenerator]。
class MarkdownChipText extends StatefulWidget {
  const MarkdownChipText(this.span, {super.key});

  final InlineSpan span;

  @override
  State<MarkdownChipText> createState() => _MarkdownChipTextState();
}

class _MarkdownChipTextState extends State<MarkdownChipText> {
  final GlobalKey _textKey = GlobalKey();
  late List<_ChipRange> _ranges = _collectRanges(widget.span);

  @override
  void didUpdateWidget(MarkdownChipText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.span, widget.span)) {
      _ranges = _collectRanges(widget.span);
    }
  }

  /// 每枚胶囊在段落文字里的起止位置。数法与 `RenderParagraph` 一致：
  /// 文字按 UTF-16 长度算，一个内嵌控件算 1。
  static List<_ChipRange> _collectRanges(InlineSpan root) {
    final ranges = <_ChipRange>[];
    var offset = 0;
    void walk(InlineSpan span) {
      if (span is! TextSpan) {
        offset += 1;
        return;
      }
      final start = offset;
      offset += span.text?.length ?? 0;
      span.children?.forEach(walk);
      if (span is LinkChipSpan && offset > start) {
        ranges.add(_ChipRange(start, offset, span.background, span.fontSize));
      }
    }

    walk(root);
    return ranges;
  }

  @override
  Widget build(BuildContext context) {
    if (_ranges.isEmpty) return Text.rich(widget.span);
    return CustomPaint(
      painter: _ChipBackgroundPainter(
        textKey: _textKey,
        ranges: _ranges,
        textScaler: MediaQuery.textScalerOf(context),
      ),
      child: Text.rich(widget.span, key: _textKey),
    );
  }
}

class _ChipRange {
  const _ChipRange(this.start, this.end, this.color, this.fontSize);
  final int start;
  final int end;
  final Color color;
  final double fontSize;
}

class _ChipBackgroundPainter extends CustomPainter {
  _ChipBackgroundPainter({
    required this.textKey,
    required this.ranges,
    required this.textScaler,
  });

  final GlobalKey textKey;
  final List<_ChipRange> ranges;
  final TextScaler textScaler;

  /// `Text` 在可选中区域里会多包几层，往下找到真正排字的那个渲染对象。
  RenderParagraph? _paragraph() {
    RenderObject? node = textKey.currentContext?.findRenderObject();
    while (node != null && node is! RenderParagraph) {
      RenderObject? first;
      node.visitChildren((child) => first ??= child);
      node = first;
    }
    return node as RenderParagraph?;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // 画的时候段落已经排完版（本层的 paint 晚于子树的 layout），可以直接问它
    // 每一段文字落在哪儿。
    final paragraph = _paragraph();
    if (paragraph == null || !paragraph.hasSize) return;

    for (final range in ranges) {
      final boxes = paragraph.getBoxesForSelection(
        TextSelection(baseOffset: range.start, extentOffset: range.end),
        boxHeightStyle: ui.BoxHeightStyle.tight,
      );
      if (boxes.isEmpty) continue;

      // 同一行的小方块并成一条
      final lines = <Rect>[];
      for (final box in boxes) {
        final rect = box.toRect();
        if (rect.width <= 0) continue;
        if (lines.isNotEmpty) {
          final last = lines.last;
          final sameLine =
              rect.center.dy > last.top && rect.center.dy < last.bottom;
          if (sameLine) {
            lines[lines.length - 1] = last.expandToInclude(rect);
            continue;
          }
        }
        lines.add(rect);
      }

      final fontPx = textScaler.scale(range.fontSize);
      final height = fontPx * 1.5;
      // 折行处没有图标 / 留白撑着，底色往外多画一点，字才不会贴着边
      final bleed = fontPx * 0.3;
      final paint = Paint()..color = range.color;
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        final rect = Rect.fromLTRB(
          line.left - (i == 0 ? 0 : bleed),
          line.center.dy - height / 2,
          line.right + (i == lines.length - 1 ? 0 : bleed),
          line.center.dy + height / 2,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, Radius.circular(height / 2)),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_ChipBackgroundPainter old) =>
      !identical(old.ranges, ranges) || old.textScaler != textScaler;
}
