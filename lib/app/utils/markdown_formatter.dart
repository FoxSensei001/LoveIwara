import 'package:get/get.dart';
import 'package:i_iwara/app/models/api_result.model.dart';
import 'package:i_iwara/app/models/iwara_site.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/light_service.dart';
import 'package:i_iwara/app/utils/comment_markup.dart';
import 'package:i_iwara/app/utils/url_utils.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:i_iwara/utils/common_utils.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// 处理Markdown文本格式化的工具类
class MarkdownFormatter {
  // 单例实例
  static final MarkdownFormatter _instance = MarkdownFormatter._internal();

  // 工厂构造函数
  factory MarkdownFormatter() => _instance;

  // 内部构造函数
  MarkdownFormatter._internal();

  String get _currentBaseUrl {
    if (Get.isRegistered<AppService>()) {
      return Get.find<AppService>().currentSiteMode.baseUrl;
    }
    return IwaraSite.main.baseUrl;
  }

  /// 网址里允许出现的字符：RFC 3986 的那一套 ASCII，去掉 markdown 自己要用的
  /// `[]()`。
  ///
  /// ⛔ 不能写成「非空白」：中文正文里网址后面常常不带空格直接跟字
  /// （`看https://…/abc。然后…`），「非空白」会把句号和后面整句话一起吞进链接，
  /// 点开就是 404（2026-12-11 用户报障）。非 ASCII 字符一律视为网址结束——
  /// 浏览器复制出来的网址里中文都是百分号编码过的。
  static const String _urlChar =
      r"(?:(?!(?<!/)https?://)[A-Za-z0-9\-._~:/?#@!$&'*+,;=%])";

  /// 网址的一截：普通字符，或一对**成对**的括号（`…/wiki/Foo_(bar)`）。
  /// 落单的右括号不算——`(见 https://a.com/x)` 里那个是句子的。
  /// [_urlChar] 里的前瞻让网址在下一个 `http(s)://` 前停住：两个网址之间只隔
  /// 一个逗号、甚至直接连写时，不会并成一个。前面是 `/` 的不算（网页存档那类
  /// 地址本身就是 `…/https://…`）。
  static const String _urlRun = '(?:$_urlChar|\\($_urlChar*\\))';

  /// 写了协议的网址前面不能是这些：已在链接 / 自动链接 / HTML 属性里，或是
  /// 另一个网址的中段（`…/https://…`）。
  static const String _schemeLookbehind = r'''(?<![\[<"'=/])(?<!\]\()''';

  /// 没写协议的（`www.…`、`iwara.tv/…`）要求更严：前面还不能是字母数字和
  /// `. / - @`，否则会从别的词、别的网址中间认出一截来。
  /// （不含 `_`：`_www.a.com_` 是斜体写法。）
  static const String _bareLookbehind =
      r'''(?<![\[<"'=A-Za-z0-9./\-@])(?<!\]\()''';

  /// 类型链接里 id 之后那一截（`/slug`、`?query`、`#hash`）。
  static const String _urlTail = '(?:[/?#]$_urlRun*)?';

  /// id 必须在这里结束：后面还连着 id 字符说明这不是我们认的那种地址，
  /// 交给普通网址那一趟。
  static const String _idEnd = r'(?:(?=https?://)|(?![\w\-%~]|\.\w))';

  /// 一段 id；同样在下一个 `http(s)://` 前停住（两个站内链接连写）。
  static String _id(String charClass) => '((?:(?!https?://)$charClass)+)';

  /// 协议可以不写（`iwara.tv/video/xxx`），补成 https。
  static RegExp _typed(String path) => RegExp(
    '(?:$_schemeLookbehind(?:@\\s*)?https?://|$_bareLookbehind(?:@\\s*)?)'
    '(?:www\\.)?iwara\\.tv/$path$_idEnd$_urlTail',
    caseSensitive: false,
  );

  /// 各类型链接的匹配正则。提为 static final，只在首次访问时编译一次。
  static final Map<IwaraUrlType, RegExp> _linkPatterns = {
    IwaraUrlType.video: _typed('video/${_id('[a-zA-Z0-9]')}'),
    IwaraUrlType.forum: _typed(
      'forum/${_id(r'[\w\-]')}/${_id(r'[a-zA-Z0-9\-]')}',
    ),
    IwaraUrlType.image: _typed('image/${_id('[a-zA-Z0-9]')}'),
    IwaraUrlType.profile: _typed(r'profile/([\w\-]+(?:\.[\w\-]+)*)'),
    IwaraUrlType.playlist: _typed('playlist/${_id(r'[a-zA-Z0-9\-]')}'),
    IwaraUrlType.post: _typed('post/${_id(r'[a-zA-Z0-9\-]')}'),
    IwaraUrlType.rule: _typed('rule/${_id(r'[a-zA-Z0-9\-]')}'),
  };

  /// 网址末尾这些字符是句子的标点 / markdown 的强调记号，不属于网址
  /// （`见 https://a.com/b.`、`**https://a.com**`）。
  static const String _trailingPunctuation = '.,;:!?*_~\'"';

  /// 把匹配到的网址拆成「真正的网址」和「该还给正文的尾巴」。
  static (String url, String rest) _splitUrlTail(String raw) {
    var end = raw.length;
    while (end > 0 && _trailingPunctuation.contains(raw[end - 1])) {
      end--;
    }
    return (raw.substring(0, end), raw.substring(end));
  }

  /// 不许动的片段：围栏代码、缩进代码（空行之后以 4 个空格 / Tab 开头的行）、
  /// 行内代码、已经写成 markdown 的链接与图片（地址里允许一层成对括号）、
  /// `<网址>` 自动链接。
  static final RegExp _protectedPattern = RegExp(
    r'(?:```|~~~)[\s\S]*?(?:```|~~~|$)'
    r'|(?:^|\n[ \t]*\n)(?:(?: {4}|\t)[^\n]*(?:\n|$))+'
    r'|`[^`\n]+`'
    r'|!?\[[^\]\n]*\]\((?:[^()\n]|\([^()\n]*\))*\)'
    r'|<https?://[^>\s]+>',
  );

  /// 只对「普通正文」那几段套用 [transform]，受保护的片段原样留着。
  ///
  /// ⛔ 所有往正文里加链接的步骤都必须走这里。以前各步各写一套：有的按奇偶下标
  /// 分代码块（正文以行内代码开头时整体错位，代码被改写、正文反而没处理），
  /// 有的拿整串做 `replaceAll`（同一个网址既裸着出现、又已经写在链接里时，
  /// 链接里的那个也被包一层，成了 `[标题]([标题](网址))`）。
  static String _mapPlain(
    String text,
    String Function(String plain) transform,
  ) {
    final buffer = StringBuffer();
    var last = 0;
    for (final m in _protectedPattern.allMatches(text)) {
      if (m.start > last) {
        buffer.write(transform(text.substring(last, m.start)));
      }
      buffer.write(m.group(0));
      last = m.end;
    }
    if (last < text.length) buffer.write(transform(text.substring(last)));
    return buffer.toString();
  }

  static String _idOf(IwaraUrlType type, Match match) =>
      type == IwaraUrlType.forum ? match.group(2)! : match.group(1)!;

  static final RegExp _labelUnsafe = RegExp(r'[\[\]\(\)\r\n]');

  /// 把站内链接换成「标题」链接（标题去查，查不到用「类型 + id」）。
  Future<String> formatLinks(String data) async {
    if (!data.contains('iwara.tv/')) return data;

    // 先收集、去重，再**并发**取标题（逐个 await 的话一条评论五个链接就是
    // 五次串行请求）。
    final wanted = <String, (IwaraUrlType, String)>{};
    _mapPlain(data, (plain) {
      for (final entry in _linkPatterns.entries) {
        for (final match in entry.value.allMatches(plain)) {
          final id = _idOf(entry.key, match);
          wanted['${entry.key.name}:$id'] = (entry.key, id);
        }
      }
      return plain;
    });
    if (wanted.isEmpty) return data;

    final keys = wanted.keys.toList(growable: false);
    final infos = await Future.wait(
      keys.map((k) => fetchInfo(wanted[k]!.$1, wanted[k]!.$2)),
    );
    final titles = <String, String>{};
    for (var i = 0; i < keys.length; i++) {
      final title = infos[i].isSuccess ? infos[i].data : null;
      if (title != null && title.trim().isNotEmpty) titles[keys[i]] = title;
    }

    var out = data;
    for (final entry in _linkPatterns.entries) {
      final type = entry.key;
      // 每换完一种类型，换出来的 `[标题](网址)` 就成了受保护片段，
      // 下一种类型不会再碰它。
      out = _mapPlain(
        out,
        (plain) => plain.replaceAllMapped(entry.value, (match) {
          final (matched, rest) = _splitUrlTail(match.group(0)!);
          // 前面那个 `@` 是用户手打的装饰，不是地址的一部分；没写协议的补上
          var href = matched.replaceFirst(RegExp(r'^@\s*'), '');
          if (!href.toLowerCase().startsWith('http')) href = 'https://$href';
          final id = _idOf(type, match);
          final label =
              (titles['${type.name}:$id'] ?? '${type.name.capitalize} $id')
                  .replaceAll(_labelUnsafe, '');
          // 类型图标由渲染端按地址画（见 markdown_link_chip.dart）
          return '[$label]($href)$rest';
        }),
      );
    }
    return out;
  }

  /// 获取信息
  /// 链接标题缓存：同一个视频 / 帖子链接在列表里反复出现（滚回来、同一楼被引用），
  /// 以前每次渲染都重新请求。成功结果按「类型:id」留 [_infoCacheCap] 条；
  /// 进行中的请求共用同一个 Future；失败不缓存（下次再试）。
  static final Map<String, String> _infoCache = <String, String>{};
  static final Map<String, Future<ApiResult<String>>> _infoInFlight = {};
  static const int _infoCacheCap = 600;

  Future<ApiResult<String>> fetchInfo(IwaraUrlType type, String id) {
    final key = '${type.name}:$id';
    final hit = _infoCache.remove(key);
    if (hit != null) {
      _infoCache[key] = hit; // 挪到最新
      return Future.value(ApiResult.success(data: hit));
    }
    final pending = _infoInFlight[key];
    if (pending != null) return pending;
    final future = _fetchInfoUncached(type, id)
        .then((r) {
          if (r.isSuccess && r.data != null) {
            _infoCache[key] = r.data!;
            if (_infoCache.length > _infoCacheCap) {
              _infoCache.remove(_infoCache.keys.first);
            }
          }
          return r;
        })
        .whenComplete(() {
          // ⛔ 必须是块体：箭头写法会把 remove 返回的这个 Future 自己交回给
          // whenComplete 去等，永远完成不了
          _infoInFlight.remove(key);
        });
    _infoInFlight[key] = future;
    return future;
  }

  Future<ApiResult<String>> _fetchInfoUncached(
    IwaraUrlType type,
    String id,
  ) async {
    LightService? lightService;
    try {
      lightService = Get.find<LightService>();
    } catch (e) {
      LogUtils.e('LightService 未找到', tag: 'MarkdownFormatter', error: e);
      return ApiResult.fail(t.errors.serviceNotInitialized);
    }

    try {
      switch (type) {
        case IwaraUrlType.video:
          return await lightService.fetchLightVideoTitle(id);
        case IwaraUrlType.forum:
          return await lightService.fetchLightForumTitle(id);
        case IwaraUrlType.image:
          return await lightService.fetchLightImageTitle(id);
        case IwaraUrlType.profile:
          final result = await lightService.fetchLightProfile(id);
          if (result.isSuccess && result.data != null) {
            return ApiResult.success(data: result.data!['name'] as String);
          }
          return ApiResult.fail(result.message, code: result.code);
        case IwaraUrlType.playlist:
          final result = await lightService.fetchPlaylistInfo(id);
          if (result.isSuccess && result.data != null) {
            return ApiResult.success(data: result.data.toString());
          }
          return ApiResult.fail(result.message);
        case IwaraUrlType.rule:
          return await lightService.fetchRule(id);
        default:
          return ApiResult.fail(t.errors.unknownType);
      }
    } catch (e) {
      LogUtils.e('获取信息失败', tag: 'MarkdownFormatter', error: e);
      return ApiResult.fail(t.errors.errorWhileFetching);
    }
  }

  /// 投票嵌入占位的协议：`![poll:<id>](iwara-poll://<id>)`。
  ///
  /// 借图片语法把一张投票卡片塞进正文，手法与 `![emo:icon-i](favicon)` 相同：
  /// 不用改 markdown_widget 的语法树，`CustomMarkdownBody` 的图片 builder 认到
  /// 这个协议就换成投票卡片。
  static const String pollEmbedScheme = 'iwara-poll://';

  /// 正文里的裸投票链接。
  ///
  /// 完整的 markdown 链接在 [_formatPollEmbedsInText] 里先被整段挑走，到不了这里；
  /// 前面的排除只防残缺写法：`](`、HTML 属性（`"` `'` `=`）、`<url>` 自动链接。
  /// 普通的 `(` 不排除——正文里「（见 网址）」这种括号写法照样嵌入。
  ///
  /// 投票不分站（带 AI 站的 x-site 请求主站投票照样 200），两个站的写法都认。
  static final RegExp _barePollUrlPattern = RegExp(
    // 结尾的 `?ref=…` / `#…` 一并吞掉，不然卡片后面会挂着一截残留文字。
    r'''(?<![\w/"'=<])(?<!\]\()https?://(?:www\.)?iwara\.(?:tv|ai)/poll/([a-zA-Z0-9-]+)/?(?:[?#][^\s\[\]()<>"']*)?(?![\w\-/?#])''',
    caseSensitive: false,
  );

  /// 只匹配「整条就是一个投票链接」的字符串，用于判断 `[url](url)`。
  static final RegExp _pollUrlOnlyPattern = RegExp(
    r'^https?://(?:www\.)?iwara\.(?:tv|ai)/poll/([a-zA-Z0-9-]+)/?(?:[?#]\S*)?$',
    caseSensitive: false,
  );

  static String _pollEmbed(String id) => '![poll:$id]($pollEmbedScheme$id)';

  /// 把正文里的投票链接改写成投票卡片占位（[pollEmbedScheme]）。
  ///
  /// 规则照网页端：只有「链接文字就是网址本身」的才嵌入，也就是裸 URL，或者
  /// 写成 `[网址](网址)` 的；`[点这里](投票网址)` 这种带文字的链接保持为普通
  /// 链接（点击进投票页）。行内代码里的不改写。
  ///
  /// 必须排在其它链接格式化**之前**：之后裸 URL 会被包成 `[url](url)` 并加上
  /// 图标前缀。纯字符串处理、不发请求，卡片自己去拉数据。
  String formatPollEmbeds(String data) {
    if (!data.contains('/poll/')) return data;
    // 不按奇偶下标分代码段：正文以行内代码开头时，第 0 段
    // 就是代码，奇偶会整体错位。这里直接按代码块的匹配位置切。
    final buffer = StringBuffer();
    int lastEnd = 0;
    for (final code in _codeBlockPattern.allMatches(data)) {
      if (code.start > lastEnd) {
        buffer.write(
          _formatPollEmbedsInText(data.substring(lastEnd, code.start)),
        );
      }
      buffer.write(code.group(0));
      lastEnd = code.end;
    }
    if (lastEnd < data.length) {
      buffer.write(_formatPollEmbedsInText(data.substring(lastEnd)));
    }
    return buffer.toString();
  }

  String _formatPollEmbedsInText(String text) {
    final buffer = StringBuffer();
    int lastEnd = 0;
    for (final match in _markdownLinkPattern.allMatches(text)) {
      if (match.start > lastEnd) {
        buffer.write(
          _replaceBarePollUrls(text.substring(lastEnd, match.start)),
        );
      }
      final label = (match.group(1) ?? '').trim();
      final url = (match.group(2) ?? '').trim();
      final isImage = match.start > 0 && text[match.start - 1] == '!';
      final pollMatch = _pollUrlOnlyPattern.firstMatch(url);
      if (!isImage && pollMatch != null && label == url) {
        buffer.write(_pollEmbed(pollMatch.group(1)!));
      } else {
        buffer.write(text.substring(match.start, match.end));
      }
      lastEnd = match.end;
    }
    if (lastEnd < text.length) {
      buffer.write(_replaceBarePollUrls(text.substring(lastEnd)));
    }
    return buffer.toString();
  }

  String _replaceBarePollUrls(String text) {
    return text.replaceAllMapped(
      _barePollUrlPattern,
      (match) => _pollEmbed(match.group(1)!),
    );
  }

  /// 行内代码块匹配（`code`），投票卡片改写用。
  static final RegExp _codeBlockPattern = RegExp(r'`[^`]+`');

  /// Markdown 链接匹配（`[label](url)`），投票卡片改写用。
  static final RegExp _markdownLinkPattern = RegExp(r'\[([^\]]+)\]\(([^)]+)\)');

  /// 正文中的裸网址（边界规则见 [_urlChar]）；`www.` 开头、没写协议的也认。
  static final RegExp _plainLinkPattern = RegExp(
    '(?:${_schemeLookbehind}https?://$_urlRun+'
    '|${_bareLookbehind}www\\.[A-Za-z0-9\\-]+(?:\\.[A-Za-z0-9\\-]+)+(?:[/?#]$_urlRun*)?)',
    caseSensitive: false,
  );

  /// 把裸网址包成 markdown 链接；代码和已经写成链接的不动。
  String formatMarkdownLinks(String data) {
    if (!data.contains('://') && !data.contains('www.')) return data;
    return _mapPlain(
      data,
      (plain) => plain.replaceAllMapped(_plainLinkPattern, (match) {
        final (url, rest) = _splitUrlTail(match.group(0)!);
        final href = url.toLowerCase().startsWith('http')
            ? url
            : 'https://$url';
        // 图标由渲染端画
        return '[$url]($href)$rest';
      }),
    );
  }

  /// 只含 `=` 的一行（setext 一级标题的下划线）。
  static final RegExp _setextH1Underline = RegExp(r'^ {0,3}=+[ \t]*$');

  static final RegExp _fenceLine = RegExp(r'^\s*(?:```|~~~)');

  /// 让紧跟在文字后面的 `---` / `===` 不把上一行变成大标题。
  ///
  /// markdown 里「一行字 + 紧跟一行 `---`」是二级标题、`===` 是一级标题，那条线
  /// 本身不出现。评论和简介里没有人是冲着这个语法写的：写 `---` 的意思是画条
  /// 分隔线，写 `=====` 的是拿它当装饰。这里补一个空行，`---` 还原成分隔线，
  /// `===` 保持原样的字。我们自己发出去的内容早就这么处理了
  /// （[CommentMarkup.normalizeThematicBreaks]），这一道管的是别处来的内容。
  String normalizeLooseBlocks(String data) {
    if (!data.contains('\n')) return data;
    final lines = CommentMarkup.normalizeThematicBreaks(data).split('\n');
    final out = <String>[];
    var inFence = false;
    for (final line in lines) {
      if (_fenceLine.hasMatch(line)) inFence = !inFence;
      if (!inFence &&
          _setextH1Underline.hasMatch(line) &&
          out.isNotEmpty &&
          out.last.trim().isNotEmpty) {
        out.add('');
      }
      out.add(line);
    }
    return out.join('\n');
  }

  static final RegExp _codePattern = RegExp(
    r'(?:```|~~~)[\s\S]*?(?:```|~~~|$)|`[^`\n]+`',
  );

  /// 一对 `**…**` / `~~…~~`：里面两端不是空白，中间不换行。
  static final RegExp _strongPattern = RegExp(
    r'(\*\*|~~)(?![\s*~])([^\n]+?)(?<![\s*~])\1(?![*~])',
  );

  /// markdown 眼里的标点（ASCII 标点 + 常见的全角 / 中日文标点）。
  static final RegExp _punctuation = RegExp(
    r'^[!-/:-@\[-`{-~\u00A1-\u00BF\u2010-\u2027\u2030-\u205E\u3001-\u3003'
    r'\u3008-\u3011\u3014-\u301F\uFE10-\uFE6B\uFF01-\uFF0F\uFF1A-\uFF20'
    r'\uFF3B-\uFF40\uFF5B-\uFF65]$',
  );

  static bool _isSpaceOrPunctuation(String char) =>
      char.trim().isEmpty || _punctuation.hasMatch(char);

  /// 极窄空格：markdown 认它是空白，眼睛几乎看不出来。
  static const String _hairSpace = '\u200A';

  /// 让紧挨着中文的加粗 / 删除线真的生效。
  ///
  /// ⛔ markdown 的规则是给带空格的西文定的：`**` 里侧挨着标点、外侧又直接挨着
  /// 字（没有空格也没有标点）时，它不算强调记号，两个星号会原样露在正文里。
  /// 中文不打空格，所以 `**「书名」**后面`、`**加粗。**后面` 全中招；我们把网址
  /// 包成 `[…](…)` 之后，`**看 https://a.com/**后面` 也成了这种形状（里侧是右
  /// 括号）——2026-12-11 用户报障的就是它。
  ///
  /// 修法：只在会失效的那一侧外面垫一个极窄空格。本来就能生效的写法一个字符
  /// 都不动。必须排在所有加链接的步骤**之后**（链接是失效的成因之一）。
  String repairEmphasis(String data) {
    if (!data.contains('**') && !data.contains('~~')) return data;
    // 代码里的不碰；但一对记号可以把行内代码包在里面（`**\`code\`**后面`），
    // 所以是整段匹配、跳过「从代码里开始」的那些，而不是先按代码切段。
    final code = _codePattern.allMatches(data).toList(growable: false);
    bool inCode(int offset) =>
        code.any((c) => offset >= c.start && offset < c.end);

    return data.replaceAllMapped(_strongPattern, (match) {
      if (inCode(match.start) || inCode(match.end - 1)) return match.group(0)!;
      final inner = match.group(2)!;
      final before = match.start > 0 ? data[match.start - 1] : null;
      final after = match.end < data.length ? data[match.end] : null;
      final left =
          before != null &&
          _punctuation.hasMatch(inner[0]) &&
          !_isSpaceOrPunctuation(before);
      final right =
          after != null &&
          _punctuation.hasMatch(inner[inner.length - 1]) &&
          !_isSpaceOrPunctuation(after);
      if (!left && !right) return match.group(0)!;
      final mark = match.group(1)!;
      return '${left ? _hairSpace : ''}$mark$inner$mark'
          '${right ? _hairSpace : ''}';
    });
  }

  /// 将文本中的换行符替换为两个空格和换行符
  String replaceNewlines(String data) {
    return data.replaceAll(RegExp(r'\n'), '  \n');
  }

  /// 自定义协议：时间节点跳转链接（如 `iwaraseek://61` 表示第 61 秒）
  static const String timestampScheme = 'iwaraseek://';

  /// 匹配形如 `1:01`、`1：01`(中文冒号)、`1:23:45` 的时间节点。
  /// 分、秒必须写满两位：`16:9`、`4:3` 是画面比例，不是时间。
  static final RegExp _timestampPattern = RegExp(
    r'(?<![\d:：/])(\d{1,2})[:：](\d{2})(?:[:：](\d{2}))?(?![\d:：])',
  );

  /// 将文本中的时间节点格式化为可点击的 Markdown 链接。
  ///
  /// 仅处理普通文本片段，跳过代码块与已存在的 Markdown 链接，避免破坏
  /// 链接文字/URL（例如 URL 路径里的 `12:30`）。
  String formatTimestamps(String data) => _mapPlain(data, _replaceTimestamps);

  /// 在纯文本中执行时间节点替换。
  String _replaceTimestamps(String text) {
    return text.replaceAllMapped(_timestampPattern, (match) {
      final original = match.group(0)!;
      final Duration? duration;
      if (match.group(3) != null) {
        // 时:分:秒
        duration = CommonUtils.parseTimestamp(
          hours: match.group(1),
          minutes: match.group(2)!,
          seconds: match.group(3)!,
        );
      } else {
        // 分:秒
        duration = CommonUtils.parseTimestamp(
          minutes: match.group(1)!,
          seconds: match.group(2)!,
        );
      }
      // 非法时间（如 1:99）保持原样
      if (duration == null) return original;
      // 时钟图标由渲染端画（时间节点是一枚主题色胶囊）
      return '[$original]($timestampScheme${duration.inSeconds})';
    });
  }

  /// @ 用户名匹配，提为 static final 避免每次 formatMentions 重新编译。
  /// 额外排除 `[`，避免在 Markdown 链接标题中重复包裹用户名。
  ///
  /// 名字后面还连着 `.x` / `-x` / `@x` 的整个不认（`@a.b`、`@bob-san`、`@me@site.com`）：
  /// 被 @ 的不一定是站内用户，这种写法多半是别处的账号；只认前半截会连到一个
  /// 不相干的人。句末的 `@bob.`、`@bob-` 不受影响。
  static final RegExp _mentionPattern = RegExp(
    r'(?<![\/\w\[@])@([\w\u4e00-\u9fa5]+)'
    r'(?![\w\u4e00-\u9fa5]|[.\-@][\w\u4e00-\u9fa5])',
  );

  /// 查过、站内确实没有的用户名（只记 404；网络失败不记，下次再查）。
  static final Set<String> _missingUsers = <String>{};
  static const int _missingUsersCap = 600;

  /// 站内有没有这个用户名。true 有、false 确定没有、null 这次没查出来。
  ///
  /// 查到的人和作者主页链接共用 [_infoCache]，同一个人在评论区反复被 @
  /// 只请求一次。
  Future<bool?> _userExists(String username) async {
    if (_missingUsers.contains(username)) return false;
    final result = await fetchInfo(IwaraUrlType.profile, username);
    if (result.isSuccess) return true;
    if (result.code != 404) return null;
    _missingUsers.add(username);
    if (_missingUsers.length > _missingUsersCap) {
      _missingUsers.remove(_missingUsers.first);
    }
    return false;
  }

  /// 把 @用户名 包成站内作者链接——**只包查得到的人**。
  ///
  /// 被 @ 的不一定是站内用户（别处的账号、随口一写）；见到 `@` 就连过去，点开
  /// 是个不存在的主页。所以先查，查无此人或这次没查出来的都保持原样的字。
  /// [exists] 只给测试换掉查询用。
  Future<String> formatMentions(
    String data, {
    Future<bool?> Function(String username)? exists,
  }) async {
    if (!data.contains('@')) return data;

    final names = <String>{};
    _mapPlain(data, (plain) {
      for (final match in _mentionPattern.allMatches(plain)) {
        names.add(match.group(1)!);
      }
      return plain;
    });
    if (names.isEmpty) return data;

    final list = names.toList(growable: false);
    final found = await Future.wait(list.map(exists ?? _userExists));
    final known = {
      for (var i = 0; i < list.length; i++)
        if (found[i] == true) list[i],
    };
    if (known.isEmpty) return data;

    return _mapPlain(
      data,
      (plain) => plain.replaceAllMapped(_mentionPattern, (match) {
        final mention = match.group(0)!;
        final username = match.group(1)!;
        if (!known.contains(username)) return mention;
        // 作者图标由渲染端画（站内作者链接是一枚胶囊）
        return '[$mention]($_currentBaseUrl/profile/$username)';
      }),
    );
  }

  /// 处理翻译后的文本格式化
  Future<String> processTranslatedText(String rawText) async {
    String processed = rawText;

    // 进行各种格式化处理
    processed = formatPollEmbeds(processed);
    processed = await formatLinks(processed);
    processed = formatMarkdownLinks(processed);
    processed = await formatMentions(processed);
    processed = normalizeLooseBlocks(processed);
    processed = replaceNewlines(processed);
    processed = repairEmphasis(processed);

    return processed;
  }
}
