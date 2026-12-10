import 'package:cached_network_image/cached_network_image.dart';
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
/// 类型是从链接地址认出来的，所以文本里不用再拼任何前缀——以前拼的是系统 emoji
/// 和一张网站图标的图片，各平台长得不一样，颜色也和正文不搭。
SpanNodeGeneratorWithTag markdownLinkChipGenerator() =>
    SpanNodeGeneratorWithTag(
      tag: MarkdownTag.a.name,
      generator: (e, config, visitor) {
        final kind = MarkdownLinkKind.of(e.attributes['href'] ?? '');
        return kind == null
            ? LinkNode(e.attributes, config.a)
            : _LinkChipNode(e.attributes, config.a, kind);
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
    if (!text.startsWith('http://') && !text.startsWith('https://')) {
      return text;
    }
    var out = text.replaceFirst(RegExp(r'^https?://(www\.)?'), '');
    if (out.endsWith('/')) out = out.substring(0, out.length - 1);
    return out.isEmpty ? text : out;
  }
}

class _LinkChipNode extends ElementNode {
  final Map<String, String> attributes;
  final LinkConfig linkConfig;
  final MarkdownLinkKind kind;

  _LinkChipNode(this.attributes, this.linkConfig, this.kind);

  @override
  InlineSpan build() {
    final url = attributes['href'] ?? '';
    final label = children.map((c) => c.build().toPlainText()).join();
    final base = parentStyle ?? const TextStyle();
    return WidgetSpan(
      // 按字的基线对齐：胶囊里的字和旁边的正文落在同一条线上。
      // （用 middle 的话是拿胶囊的几何中心去对这一行的中线，字会比正文高或低一点。）
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: _LinkChip(
        kind: kind,
        label: MarkdownLinkKind.tidyLabel(label, url),
        base: base,
        onTap: () => linkConfig.onTap?.call(url),
      ),
    );
  }

  @override
  TextStyle get style =>
      parentStyle?.merge(linkConfig.style) ?? linkConfig.style;
}

class _LinkChip extends StatelessWidget {
  final MarkdownLinkKind kind;
  final String label;

  /// 所在段落的字样：字号、字体、字重都跟着它，胶囊才像正文的一部分。
  final TextStyle base;
  final VoidCallback onTap;

  const _LinkChip({
    required this.kind,
    required this.label,
    required this.base,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fontSize = base.fontSize ?? 15;
    // 字和图标：类型色往黑（浅色）/ 白（深色）靠一点，保证在淡底上读得清
    final color = kind.color ?? Theme.of(context).colorScheme.primary;
    final fg = dark
        ? Color.lerp(color, Colors.white, 0.38)!
        : Color.lerp(color, Colors.black, 0.22)!;
    final bg = color.withValues(alpha: dark ? 0.22 : 0.11);
    final iconSize = fontSize * 1.08;
    final fallbackIcon = Icon(kind.icon, size: iconSize, color: fg);
    final favicon = kind.faviconUrl;

    // WidgetSpan 里的子树已经被正文按字号整体缩放过一次，里面的字不能再按系统
    // 字号放大一次，否则调大字号时胶囊会成平方倍。
    return MediaQuery.withNoTextScaling(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.fromLTRB(
              fontSize * 0.42,
              fontSize * 0.1,
              fontSize * 0.55,
              fontSize * 0.1,
            ),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (favicon == null)
                  fallbackIcon
                else
                  ClipRRect(
                    borderRadius: BorderRadius.circular(fontSize * 0.22),
                    child: CachedNetworkImage(
                      imageUrl: favicon,
                      width: fontSize,
                      height: fontSize,
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 120),
                      placeholder: (_, _) =>
                          SizedBox.square(dimension: fontSize),
                      errorWidget: (_, _, _) => fallbackIcon,
                    ),
                  ),
                SizedBox(width: fontSize * 0.28),
                // 胶囊不能折行：标题太长就在这一行里截断
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: fontSize,
                      fontFamily: base.fontFamily,
                      fontFamilyFallback: base.fontFamilyFallback,
                      // 行高压紧，胶囊才不会把所在那一行撑高
                      height: 1.2,
                      fontWeight: FontWeight.w500,
                      // 时间节点是数字：等宽数字，几枚并排时不会一宽一窄
                      fontFeatures: const [FontFeature.tabularFigures()],
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
