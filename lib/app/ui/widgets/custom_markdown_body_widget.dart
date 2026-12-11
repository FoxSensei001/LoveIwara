import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_touch.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/iwara_site.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/deep_link_service.dart';
import 'package:i_iwara/app/services/translation_service.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/horizontial_image_list.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/photo_view_wrapper_overlay.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/markdown_link_chip.dart';
import 'package:i_iwara/app/ui/widgets/markdown_translation_controller.dart';
import 'package:i_iwara/app/ui/widgets/poll/poll_embed_card.dart';
import 'package:i_iwara/app/ui/widgets/settled_opacity.dart';
import 'package:i_iwara/app/ui/widgets/translation_language_selector.dart';
import 'package:i_iwara/app/ui/widgets/translation_powered_by_widget.dart';
import 'package:i_iwara/app/utils/url_utils.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:i_iwara/utils/device_form_factor_utils.dart';
import 'package:i_iwara/utils/image_utils.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:markdown_widget/markdown_widget.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';
import 'package:i_iwara/app/utils/markdown_formatter.dart';
import 'package:i_iwara/common/enums/emoji_size_enum.dart';
import 'package:i_iwara/app/ui/widgets/emoji_preview_dialog.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_alert_dialog.dart';

class CustomMarkdownBody extends StatefulWidget {
  final String data;
  final String? originalData; // 用于翻译的原始文本，如果为null则使用data
  final bool? initialShowUnprocessedText;
  final bool clickInternalLinkByUrlLaunch; // 当为true时，内部链接也使用urllaunch打开
  final bool showTranslationButton; // 是否显示翻译按钮
  final bool translationButtonAtTop; // 翻译按钮是否显示在正文上方
  final MarkdownTranslationController? translationController; // 外部控制器
  final EdgeInsetsGeometry padding; // 新增的 padding 参数
  final double? maxImageHeight; // 限制 Markdown 图片最大高度（null 表示不限制）
  final bool skipMarkdownProcessing; // 当内容已预处理时跳过本地格式化
  final bool showHorizontalRules; // 是否显示 markdown 中的 hr 分隔线
  final String Function(String url)? urlPreprocessor; // 页面级 markdown url 预处理
  // 点击文本中的时间节点（如 1:01）时的跳转回调；为 null 时不解析时间节点
  final void Function(Duration position)? onTimestampSeek;
  // 即将跳去站内别的页面（作者、视频、图库、帖子…）之前先等宿主收尾；弹窗里用它先退场
  final Future<void> Function()? onBeforeInternalNavigation;
  // 点击正文纯文本 / 段落空白处的回调（如评论区「点按任意处回复」）。
  // SelectionArea 自带 tap 识别器且在手势竞技场里赢过外层 InkWell（更深者
  // 胜），外面包点击层接不到；必须由这里在 SelectionArea 内侧接住再透传。
  // 链接 / 图片 / 时间节点等 span 级手势比这层更深，依旧优先。
  final VoidCallback? onTap;
  // 长按正文的回调（如评论区长按弹操作菜单）。同样挂在 SelectionArea 内侧，
  // 会取代其长按选中文本的默认行为——调用方应在菜单里提供「选择复制」入口。
  // 参数是长按落点的全局坐标：菜单要贴着手指弹（见 showCommentActionsMenu），
  // 拿不到落点就只能贴着整段正文弹，长评论下会离手指很远。
  final void Function(Offset globalPosition)? onLongPress;
  // 内容处理状态变化回调：本文与格式化结果有差异时为 true。post-frame 触发，
  // 调用方可安全 setState。
  //
  // 「显示原始文本」的开关不再由本组件自己画在正文下方——它一律由外层放进
  // 已有的动作栏 / 标题行，用 only-icon 的 `MarkdownOriginalTextToggle`
  // 呈现：本回调告诉外层「有没有可切换的差异」（决定那枚钮出不出现），
  // [initialShowUnprocessedText] 回来受控当前状态。
  final ValueChanged<bool>? onProcessedContentChanged;

  /// 正文能不能按住拖选（外层那只 `SelectionArea` 要不要装）。
  ///
  /// null（默认）= 跟设备走，见 [DeviceFormFactorUtils.supportsDragTextSelection]：
  /// 头显上不装 —— 那只选中识别器与 TabBarView / PageView 同 slop 且更深，装上就把
  /// 横向翻页手势整只吃掉（那份分析写在上面那个 getter 上）。
  ///
  /// 只有「本身就是为了选文字」的地方才显式传 true（如「选择复制」一类弹窗）；
  /// 它们不在任何翻页容器里，没有可抢的手势。
  final bool? selectable;

  /// 正文段落的基准字体。给了就整体降级渲染（字号、颜色、行高），分隔线也跟着
  /// 变细变淡。
  ///
  /// ⭐ 小尾巴脚注用它：小尾巴本身就是 markdown（它会原样发到 iwara，网页端也
  /// 照 markdown 渲染），用户写的 `---`、加粗、链接都该生效——拿纯 `Text` 画会
  /// 把那条分隔线原样显示成三个横杠（2026-09-21 用户截图）。但它又必须比正文
  /// 轻，所以是**降级渲染**，不是照正文渲染。
  final TextStyle? baseTextStyle;

  const CustomMarkdownBody({
    super.key,
    required this.data,
    this.originalData,
    this.initialShowUnprocessedText,
    this.clickInternalLinkByUrlLaunch = false,
    this.showTranslationButton = false,
    this.translationButtonAtTop = false,
    this.translationController,
    this.padding = EdgeInsets.zero, // 默认 padding 为 0
    this.maxImageHeight,
    this.skipMarkdownProcessing = false,
    this.showHorizontalRules = true,
    this.urlPreprocessor,
    this.onTimestampSeek,
    this.onBeforeInternalNavigation,
    this.onTap,
    this.onLongPress,
    this.onProcessedContentChanged,
    this.selectable,
    this.baseTextStyle,
  });

  @override
  State<CustomMarkdownBody> createState() => _CustomMarkdownBodyState();
}

/// 处理结果的全应用缓存（键 = 是否高亮时间点 + 原文）。
///
/// 列表滚回来、同一段文字在多处出现时，直接拿到格式化后的结果：
/// 不再先闪一帧纯文本再跳成格式化样子，也不再把正则和链接标题请求重跑一遍。
final Map<String, ({String text, bool changed})> _processedCache = {};
const int _processedCacheCap = 400;

({String text, bool changed})? _readProcessed(String key) {
  final hit = _processedCache.remove(key);
  if (hit != null) _processedCache[key] = hit; // 挪到最新
  return hit;
}

void _writeProcessed(String key, ({String text, bool changed}) v) {
  _processedCache[key] = v;
  if (_processedCache.length > _processedCacheCap) {
    _processedCache.remove(_processedCache.keys.first);
  }
}

class _CustomMarkdownBodyState extends State<CustomMarkdownBody> {
  static const _normalImageFadeInDuration = Duration(milliseconds: 120);
  static const _normalImageResizeDuration = Duration(milliseconds: 180);
  String _displayData = '';
  bool _showOriginal = false;
  bool _hasProcessedContent = false;
  late final ConfigService _configService;
  final _markdownFormatter = MarkdownFormatter();

  // Records the current markdown's *rendered* non-emoji images, in order.
  // This lets the full-screen viewer swipe through previous/next images.
  List<_MarkdownNormalImageRecord> _lastRenderedNormalImages = const [];

  Map<String, String> get _iwaraImageHeaders => {
    'referer': Get.find<AppService>().currentSiteMode.baseUrl,
  };
  int _markdownProcessToken = 0;
  int _translationProcessToken = 0;

  // 内部翻译相关状态
  bool _isTranslating = false;
  String? _translatedText;
  String? _rawTranslatedText; // 存储未格式化的翻译文本
  bool _isTranslationComplete = false; // 标记翻译是否完成
  bool _isTranslationFailed = false; // 失败时 _translatedText 里装的是具体报错
  TranslationService? _translationService;
  StreamSubscription<String>? _translationStreamSubscription;

  TranslationService get _resolvedTranslationService {
    return _translationService ??= Get.find<TranslationService>();
  }

  @override
  void dispose() {
    _markdownProcessToken++;
    _translationProcessToken++;
    _translationStreamSubscription?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _configService = Get.find<ConfigService>();
    if (widget.showTranslationButton) {
      _resolvedTranslationService;
    }
    _displayData = widget.data;
    _showOriginal =
        widget.initialShowUnprocessedText ??
        _configService[ConfigKey.SHOW_UNPROCESSED_MARKDOWN_TEXT_KEY];
    if (widget.skipMarkdownProcessing) {
      _hasProcessedContent = false;
    } else if (!_applyCachedProcessing(widget.data)) {
      _processMarkdown(widget.data);
    }
  }

  String _processKey(String data) =>
      '${widget.onTimestampSeek != null ? 1 : 0}|$data';

  /// 命中缓存就同步用上（首帧即是格式化后的样子），返回是否命中。
  bool _applyCachedProcessing(String data) {
    final hit = _readProcessed(_processKey(data));
    if (hit == null) return false;
    _displayData = hit.text;
    _hasProcessedContent = hit.changed;
    return true;
  }

  @override
  void didUpdateWidget(CustomMarkdownBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.showTranslationButton && widget.showTranslationButton) {
      _resolvedTranslationService;
    }

    // 外部受控的「显示原始文本」开关（如全站公告卡片自己的动作行）
    if (oldWidget.initialShowUnprocessedText !=
            widget.initialShowUnprocessedText &&
        widget.initialShowUnprocessedText != null &&
        widget.initialShowUnprocessedText != _showOriginal) {
      setState(() {
        _showOriginal = widget.initialShowUnprocessedText!;
      });
    }

    if (oldWidget.data != widget.data ||
        oldWidget.originalData != widget.originalData) {
      _translationProcessToken++;
      _translationStreamSubscription?.cancel();
      _translationStreamSubscription = null;
      var cached = false;
      if (mounted) {
        setState(() {
          _displayData = widget.data;
          _translatedText = null; // 当内容变化时清除翻译结果
          _rawTranslatedText = null;
          _isTranslating = false;
          _isTranslationComplete = false;
          _isTranslationFailed = false;
          _hasProcessedContent = false;
          if (!widget.skipMarkdownProcessing) {
            cached = _applyCachedProcessing(widget.data);
          }
        });
      }
      if (!widget.skipMarkdownProcessing && !cached) {
        _processMarkdown(widget.data);
      }

      // 如果控制器发生变化或内容变化时有控制器，清除控制器中的翻译结果
      if (widget.translationController != null) {
        widget.translationController!.clearTranslation();
      }
    }
  }

  bool _isCurrentMarkdownTask(int token) {
    return mounted && token == _markdownProcessToken;
  }

  bool _isCurrentTranslationTask(int token) {
    return mounted && token == _translationProcessToken;
  }

  Future<void> _processMarkdown(String data) async {
    final token = ++_markdownProcessToken;
    String processed = data;
    bool hasChanges = false;

    // 投票链接 → 投票卡片占位。必须最先做：后面的链接格式化会把裸 URL 包成
    // `[url](url)` 并加图标前缀。
    try {
      final newProcessed = _markdownFormatter.formatPollEmbeds(processed);
      if (newProcessed != processed) hasChanges = true;
      processed = newProcessed;
    } catch (e) {
      LogUtils.e('格式化投票链接时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    try {
      final newProcessed = await _markdownFormatter.formatLinks(processed);
      if (newProcessed != processed) hasChanges = true;
      processed = newProcessed;
      if (!_isCurrentMarkdownTask(token)) return;
    } catch (e) {
      LogUtils.e('格式化链接时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    try {
      final newProcessed = _markdownFormatter.formatMarkdownLinks(processed);
      if (newProcessed != processed) hasChanges = true;
      processed = newProcessed;
      if (!_isCurrentMarkdownTask(token)) return;
    } catch (e) {
      LogUtils.e('格式化 Markdown 链接时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    try {
      final newProcessed = await _markdownFormatter.formatMentions(processed);
      if (newProcessed != processed) hasChanges = true;
      processed = newProcessed;
      if (!_isCurrentMarkdownTask(token)) return;
    } catch (e) {
      LogUtils.e('格式化提及时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    try {
      // 换行符 -> 硬换行（`  \n`）属于纯渲染层面的调整，原文与渲染结果
      // 视觉上基本一致，不应被视为“加工痕迹”，否则任何含换行的纯文本都会
      // 误触发“显示原始文本”按钮。因此这里不把它计入 hasChanges。
      // 同理，把紧跟文字的 `---` / `===` 扶正（不让上一行变成大标题）也只是
      // 让写的人的本意显示出来，不算加工。必须在补硬换行之前。
      processed = _markdownFormatter.replaceNewlines(
        _markdownFormatter.normalizeLooseBlocks(processed),
      );
      if (!_isCurrentMarkdownTask(token)) return;
    } catch (e) {
      LogUtils.e('替换换行符时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    // 时间节点高亮：仅在提供跳转回调时启用，作为最后一步避免被链接格式化加前缀
    if (widget.onTimestampSeek != null) {
      try {
        final newProcessed = _markdownFormatter.formatTimestamps(processed);
        if (newProcessed != processed) hasChanges = true;
        processed = newProcessed;
        if (!_isCurrentMarkdownTask(token)) return;
      } catch (e) {
        LogUtils.e('格式化时间节点时发生错误', error: e, tag: 'CustomMarkdownBody');
      }
    }

    // 紧挨中文的 `**加粗**` 修正：排在所有加链接的步骤之后，同样不算加工。
    try {
      processed = _markdownFormatter.repairEmphasis(processed);
    } catch (e) {
      LogUtils.e('修正强调记号时发生错误', error: e, tag: 'CustomMarkdownBody');
    }

    // 只缓存走完全程的结果（中途被新任务顶掉的上面已经 return）
    if (_isCurrentMarkdownTask(token)) {
      _writeProcessed(_processKey(data), (
        text: processed,
        changed: hasChanges,
      ));
    }
    if (_isCurrentMarkdownTask(token) &&
        (_displayData != processed || _hasProcessedContent != hasChanges)) {
      setState(() {
        _displayData = processed;
        _hasProcessedContent = hasChanges;
      });
    }
  }

  // 处理翻译
  Future<void> _handleTranslation() async {
    if (_isTranslating) return;
    final token = ++_translationProcessToken;

    if (_isCurrentTranslationTask(token)) {
      setState(() {
        _isTranslating = true;
        _isTranslationComplete = false;
        _isTranslationFailed = false;
        _rawTranslatedText = null;
        _translatedText = null;
      });
    }

    // 取消之前的流订阅
    await _translationStreamSubscription?.cancel();
    _translationStreamSubscription = null;

    // 获取用于翻译的原始文本
    final textToTranslate = widget.originalData ?? widget.data;

    // 尝试使用流式翻译
    final stream = _resolvedTranslationService.translateStream(textToTranslate);
    if (stream != null) {
      _translationStreamSubscription = stream.listen(
        (translatedText) {
          if (_isCurrentTranslationTask(token)) {
            setState(() {
              // 在翻译过程中只更新原始文本，不进行格式化
              _rawTranslatedText = translatedText;
              if (!_isTranslationComplete) {
                _translatedText = _rawTranslatedText;
              }
            });
          }
        },
        onError: (error) {
          if (_isCurrentTranslationTask(token)) {
            LogUtils.e('流式翻译出错', error: error, tag: 'CustomMarkdownBody');
            _applyTranslationFailure(_describeTranslationError(error));
          }
        },
        onDone: () {
          if (_isCurrentTranslationTask(token)) {
            // 翻译完成后，先标记翻译完成，再进行格式化处理
            setState(() {
              _isTranslationComplete = true;
              // 保持翻译中状态，但显示翻译已完成
              _translatedText = _rawTranslatedText;
            });

            // 在后台进行格式化处理
            _processTranslatedText(token);
          }
        },
      );
      return;
    }

    // 如果流式翻译不可用或被禁用，使用普通翻译
    final result = await _resolvedTranslationService.translate(textToTranslate);
    if (!_isCurrentTranslationTask(token)) return;

    if (result.isSuccess) {
      setState(() {
        _rawTranslatedText = result.data;
        _translatedText = _rawTranslatedText;
        _isTranslationComplete = true;
      });
      // 翻译完成后，进行格式化处理
      _processTranslatedText(token);
    } else {
      LogUtils.e('翻译失败: ${result.message}', tag: 'CustomMarkdownBody');
      _applyTranslationFailure(result.message);
    }
  }

  /// 统一的失败落地：把具体报错当成「译文」显示，并打上失败标记
  void _applyTranslationFailure(String message) {
    final text = message.trim().isEmpty
        ? t.common.translateFailedPleaseTryAgainLater
        : message.trim();
    setState(() {
      _rawTranslatedText = text;
      _translatedText = text;
      _isTranslationFailed = true;
      _isTranslating = false;
      _isTranslationComplete = true;
    });
  }

  /// 流里的错误既可能是服务已经拼好的文案，也可能是裸异常
  String _describeTranslationError(Object? error) {
    if (error == null) return t.common.translateFailedPleaseTryAgainLater;
    if (error is String) return error;
    return error.toString();
  }

  // 处理翻译文本的格式化
  Future<void> _processTranslatedText(int token) async {
    if (!_isCurrentTranslationTask(token)) return;
    if (_rawTranslatedText == null || _isTranslationFailed) {
      setState(() {
        _isTranslating = false;
      });
      return;
    }

    try {
      final processed = await _markdownFormatter.processTranslatedText(
        _rawTranslatedText!,
      );

      if (_isCurrentTranslationTask(token)) {
        setState(() {
          _translatedText = processed;
          _isTranslating = false;
        });
      }
    } catch (e) {
      LogUtils.e('格式化翻译文本时发生错误', error: e, tag: 'CustomMarkdownBody');
      if (_isCurrentTranslationTask(token)) {
        setState(() {
          _translatedText = _rawTranslatedText;
          _isTranslating = false;
        });
      }
    }
  }

  /// 判断是否为表情包图片，并获取表情包规格
  ///
  /// 识别规则：
  /// 1. alt文本为"emo"（标准格式，默认中等大小）
  /// 2. alt文本为"emo:text-i"、"emo:mid-i"、"emo:large-i"（指定大小）
  /// 3. alt文本包含"emoji"、"表情"、"贴图"、"sticker"、"emoticon"等关键词
  ///
  /// 返回值：如果是表情包返回对应的EmojiSize，否则返回null
  EmojiSize? _getEmojiSize(Map<String, String> attributes) {
    final altText = attributes['alt'] ?? '';

    // 检查是否为标准表情格式
    if (altText == 'emo') {
      return EmojiSize.medium; // 默认中等大小
    }

    // 检查是否为指定大小的表情格式
    if (altText.startsWith('emo:')) {
      final suffix = altText.substring(4); // 去掉"emo:"
      final size = EmojiSize.fromAltSuffix(suffix);
      if (size != null) {
        return size;
      }
      // 如果不是有效的规格，回退到默认中等大小
      return EmojiSize.medium;
    }

    return null;
  }

  bool _handleInternalIwaraLink(IwaraUrlInfo urlInfo) {
    switch (urlInfo.type) {
      case IwaraUrlType.profile:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () async => NaviService.navigateToAuthorProfilePage(urlInfo.id!),
        );
        return true;
      case IwaraUrlType.image:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () => NaviService.navigateToGalleryDetailPage(urlInfo.id!),
        );
        return true;
      case IwaraUrlType.video:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () => NaviService.navigateToVideoDetailPage(urlInfo.id!),
        );
        return true;
      case IwaraUrlType.playlist:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () async =>
              NaviService.navigateToPlayListDetail(urlInfo.id!, isMine: false),
        );
        return true;
      case IwaraUrlType.post:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () async => NaviService.navigateToPostDetailPage(urlInfo.id!, null),
        );
        return true;
      case IwaraUrlType.forum:
        if (urlInfo.id == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () async => NaviService.navigateToForumThreadListPage(urlInfo.id!),
        );
        return true;
      case IwaraUrlType.forumThread:
        if (urlInfo.id == null || urlInfo.secondaryId == null) return false;
        NaviService.navigateInSiteMode(
          urlInfo.site,
          () async => NaviService.navigateToForumThreadDetailPage(
            urlInfo.id!,
            urlInfo.secondaryId!,
          ),
        );
        return true;
      case IwaraUrlType.poll:
        // 投票不分站，不用 navigateInSiteMode 切站。
        if (urlInfo.id == null) return false;
        NaviService.navigateToPollDetailPage(urlInfo.id!);
        return true;
      case IwaraUrlType.rule:
      case IwaraUrlType.unknown:
        return false;
    }
  }

  Future<bool> _confirmOpenExternalLink(String url) async {
    if (!mounted) return false;

    // Extract domain or IP from URL
    final uri = Uri.tryParse(url);
    final displayUrl = uri?.host ?? url;

    final shouldContinue = await showAppDialog<bool>(
      Builder(
        builder: (dialogContext) => GlassAlertDialog(
          title: t.common.externalLinkWarning,
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.common.externalLinkWarningMessage),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(
                      dialogContext,
                    ).colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.link,
                        size: 20,
                        color: Theme.of(dialogContext).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          displayUrl,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(dialogContext).colorScheme.primary,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            GlassDialogAction(
              label: t.common.cancelExternalLink,
              onPressed: () => Navigator.of(dialogContext).pop(false),
            ),
            // 打开外链是这张弹窗里「有风险」的那一侧，走 destructive 语义色
            GlassDialogAction(
              label: t.common.continueToExternalLink,
              destructive: true,
              onPressed: () => Navigator.of(dialogContext).pop(true),
            ),
          ],
        ),
      ),
      dialogContext: context,
      barrierDismissible: false,
      useRootNavigator: false,
    );

    return shouldContinue == true;
  }

  void _showLinkOpenFailedToast(String href) {
    LogUtils.e('无法打开链接: $href', tag: 'CustomMarkdownBody');
    showAppToast(
      t.errors.errorWhileOpeningLink(link: href),
      type: AppToastType.error,
      position: AppToastPosition.top,
    );
  }

  Future<void> _launchUrlFromString(String href) async {
    final uri = Uri.tryParse(href);
    if (uri == null) {
      _showLinkOpenFailedToast(href);
      return;
    }
    await _launchUrl(uri, href);
  }

  Future<IwaraSite?> _pickSiteForRelativeIwaraLink(String url) async {
    if (!mounted) {
      return null;
    }

    final displayPath = url.trim();

    return showAppDialog<IwaraSite>(
      Builder(
        builder: (dialogContext) {
          final colorScheme = Theme.of(dialogContext).colorScheme;

          GlassDialogAction buildSiteButton(IwaraSite site) {
            final label = site == IwaraSite.ai
                ? t.siteMode.aiSite
                : t.siteMode.mainSite;

            return GlassDialogAction(
              label: t.siteMode.openInSite(site: label),
              onPressed: () => Navigator.of(dialogContext).pop(site),
            );
          }

          return GlassAlertDialog(
            title: t.siteMode.chooseLinkTargetTitle,
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.siteMode.chooseLinkTargetDescription),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      displayPath,
                      style: TextStyle(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    t.siteMode.chooseLinkTargetHint,
                    style: TextStyle(color: colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            actions: [
              GlassDialogAction(
                label: t.common.cancel,
                emphasized: false,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              buildSiteButton(IwaraSite.main),
              buildSiteButton(IwaraSite.ai),
            ],
          );
        },
      ),
      dialogContext: context,
      barrierDismissible: false,
      useRootNavigator: false,
    );
  }

  Future<String?> _resolveTapTargetUrl(String url) async {
    final normalizedUrl =
        widget.urlPreprocessor?.call(url.trim()) ?? url.trim();
    if (!UrlUtils.isRelativeIwaraPath(normalizedUrl)) {
      return normalizedUrl;
    }

    final selectedSite = await _pickSiteForRelativeIwaraLink(normalizedUrl);
    if (selectedSite == null) {
      return null;
    }

    return UrlUtils.resolveRelativeIwaraUrl(normalizedUrl, selectedSite);
  }

  void _onTapLink(String url) async {
    try {
      // 优先拦截时间节点跳转链接（如 iwaraseek://61）
      final trimmedUrl = url.trim();
      if (trimmedUrl.startsWith(MarkdownFormatter.timestampScheme)) {
        final secondsStr = trimmedUrl
            .substring(MarkdownFormatter.timestampScheme.length)
            .trim();
        final seconds = int.tryParse(secondsStr);
        if (seconds != null && widget.onTimestampSeek != null) {
          widget.onTimestampSeek!(Duration(seconds: seconds));
        }
        return;
      }

      final resolvedUrl = await _resolveTapTargetUrl(url);
      if (resolvedUrl == null || resolvedUrl.isEmpty) {
        return;
      }

      final resolvedUri = Uri.tryParse(resolvedUrl);
      if (resolvedUri == null) {
        _showLinkOpenFailedToast(resolvedUrl);
        return;
      }

      if (!widget.clickInternalLinkByUrlLaunch &&
          DeepLinkService.canHandleLink(resolvedUrl)) {
        await widget.onBeforeInternalNavigation?.call();
        Get.find<DeepLinkService>().processLink(resolvedUri);
        return;
      }

      final urlInfo = UrlUtils.parseUrl(resolvedUrl);

      if (!widget.clickInternalLinkByUrlLaunch && urlInfo.isIwaraUrl) {
        await widget.onBeforeInternalNavigation?.call();
      }
      if (!widget.clickInternalLinkByUrlLaunch &&
          urlInfo.isIwaraUrl &&
          _handleInternalIwaraLink(urlInfo)) {
        return;
      }

      if (!urlInfo.isIwaraUrl) {
        final shouldContinue = await _confirmOpenExternalLink(resolvedUrl);
        if (!shouldContinue) return;
      }

      await _launchUrlFromString(resolvedUrl);
    } catch (e) {
      LogUtils.e('处理链接点击时发生错误', tag: 'CustomMarkdownBody', error: e);
      _showLinkOpenFailedToast(url);
    }
  }

  Future<void> _launchUrl(Uri uri, String href) async {
    try {
      final didLaunch = await launchUrl(uri);
      if (!didLaunch) {
        _showLinkOpenFailedToast(href);
      }
    } catch (e) {
      LogUtils.e('打开链接时发生错误: $href', tag: 'CustomMarkdownBody', error: e);
      _showLinkOpenFailedToast(href);
    }
  }

  // 构建翻译按钮
  Widget _buildTranslationButton(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: _isTranslating ? null : () => _handleTranslation(),
          icon: _isTranslating
              ? SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).colorScheme.primary,
                    ),
                  ),
                )
              : Icon(
                  Icons.translate,
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
        ),
        // 不设置间隙，紧靠着放置
        TranslationLanguageSelector(
          compact: true,
          extrimCompact: true,
          selectedLanguage: _configService.currentTranslationSort,
          onLanguageSelected: (sort) {
            _configService.updateTranslationLanguage(sort);
            if (_translatedText != null) {
              _handleTranslation();
            }
          },
        ),
      ],
    );
  }

  // 构建翻译结果内容
  ImageItem _buildImageItem(String normalizedUrl, {required String id}) {
    return ImageItem(
      url: normalizedUrl,
      data: ImageItemData(
        id: id,
        url: normalizedUrl,
        originalUrl: normalizedUrl,
      ),
      headers: _iwaraImageHeaders,
    );
  }

  List<MenuItem> _buildImageMenuItems(ImageItem item) {
    return [
      MenuItem(
        title: t.galleryDetail.copyLink,
        icon: Icons.copy,
        onTap: () => ImageUtils.copyLink(item),
      ),
      if (ImageUtils.canCopyImage)
        MenuItem(
          title: t.galleryDetail.copyImage,
          icon: Icons.copy,
          onTap: () => ImageUtils.copyImage(item),
        ),
      if (GetPlatform.isDesktop)
        MenuItem(
          title: t.galleryDetail.saveAs,
          icon: Icons.download,
          onTap: () => ImageUtils.downloadImageToAppDirectory(item),
        ),
      MenuItem(
        title: t.galleryDetail.saveToAlbum,
        icon: Icons.save,
        onTap: () => ImageUtils.downloadImageToAppDirectory(item),
      ),
    ];
  }

  void _handleMarkdownImageTap(
    BuildContext context,
    String normalizedUrl,
    EmojiSize? emojiSize,
    Object? identity,
  ) {
    if (emojiSize != null) {
      EmojiPreviewDialog.show(context: context, emojiUrl: normalizedUrl);
      return;
    }

    // Prefer the rendered image list so the viewer can swipe across all images
    // in this markdown (order matches what's shown on screen).
    final records = _lastRenderedNormalImages;
    final hasRecords = records.isNotEmpty;

    int initialIndex = 0;
    if (hasRecords) {
      // 先按身份令牌对（同一个 URL 在一篇里出现多次时，只有它分得清点的是哪一张）；
      // 对不上再退回按 URL 找。
      initialIndex = records.indexWhere((r) => identical(r.identity, identity));
      if (initialIndex < 0) {
        initialIndex = records.indexWhere((r) => r.url == normalizedUrl);
      }
      if (initialIndex < 0) initialIndex = 0;
    }

    final imageItems = hasRecords
        ? records
              .asMap()
              .entries
              .map(
                (entry) => _buildImageItem(
                  entry.value.url,
                  id: 'markdown:${entry.key}',
                ),
              )
              .toList(growable: false)
        : [_buildImageItem(normalizedUrl, id: 'markdown:0')];

    pushPhotoViewWrapperOverlay(
      context: context,
      imageItems: imageItems,
      initialIndex: initialIndex,
      menuItemsBuilder: (_, imageItem) => _buildImageMenuItems(imageItem),
    );
  }

  Widget _buildEmojiImage(String normalizedUrl, EmojiSize emojiSize) {
    return Container(
      margin: emojiSize.margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(emojiSize.borderRadius),
        child: CachedNetworkImage(
          imageUrl: normalizedUrl,
          httpHeaders: _iwaraImageHeaders,
          placeholder: (context, url) => Container(
            width: emojiSize.displaySize,
            height: emojiSize.displaySize,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(emojiSize.borderRadius),
            ),
            child: Center(
              child: SizedBox(
                width: emojiSize.displaySize * 0.4,
                height: emojiSize.displaySize * 0.4,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
          errorWidget: (context, url, error) => Container(
            width: emojiSize.displaySize,
            height: emojiSize.displaySize,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(emojiSize.borderRadius),
            ),
            child: Icon(
              Icons.broken_image_outlined,
              size: emojiSize.displaySize * 0.5,
              color: Colors.grey[400],
            ),
          ),
          fit: BoxFit.contain,
          width: emojiSize.displaySize,
          height: emojiSize.displaySize,
        ),
      ),
    );
  }

  Widget _buildNormalImage(
    String normalizedUrl,
    double? maxImageHeight,
    double normalImagePlaceholderHeight,
  ) {
    const borderRadius = BorderRadius.all(Radius.circular(12));

    return ClipRRect(
      borderRadius: borderRadius,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: maxImageHeight ?? double.infinity,
        ),
        child: AnimatedSize(
          duration: _normalImageResizeDuration,
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: CachedNetworkImage(
            imageUrl: normalizedUrl,
            httpHeaders: _iwaraImageHeaders,
            fadeInDuration: _normalImageFadeInDuration,
            placeholderFadeInDuration: Duration.zero,
            fadeOutDuration: Duration.zero,
            placeholder: (context, url) => _DelayedMarkdownImagePlaceholder(
              height: normalImagePlaceholderHeight,
              borderRadius: borderRadius,
            ),
            errorWidget: (context, url, error) => Container(
              width: double.infinity,
              height: normalImagePlaceholderHeight,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: borderRadius,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t.errors.error,
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                ],
              ),
            ),
            fit: maxImageHeight == null ? BoxFit.cover : BoxFit.contain,
          ),
        ),
      ),
    );
  }

  Widget _buildMarkdownImage(
    BuildContext context,
    String url,
    Map<String, String> attributes,
    double? maxImageHeight,
    double normalImagePlaceholderHeight,
    List<_MarkdownNormalImageRecord> normalImageRecords,
  ) {
    // 投票卡片借的是图片语法（见 MarkdownFormatter.pollEmbedScheme），在这里
    // 截走：它不进大图浏览器的图片列表，也不走 URL 预处理。
    final trimmedUrl = url.trim();
    if (trimmedUrl.startsWith(MarkdownFormatter.pollEmbedScheme)) {
      final pollId = trimmedUrl.substring(
        MarkdownFormatter.pollEmbedScheme.length,
      );
      if (pollId.isNotEmpty) {
        // 图片 builder 的产物是 WidgetSpan：Flutter 会把整只子树按字号缩放
        // （_AutoScaleInlineWidget），里面的 Text 又会再按 MediaQuery 放大一次，
        // 系统字号调大时字就成了平方倍。这里关掉内层那一次。
        return MediaQuery.withNoTextScaling(
          child: PollEmbedCard(pollId: pollId),
        );
      }
    }

    try {
      final preprocessedUrl =
          widget.urlPreprocessor?.call(url.trim()) ?? url.trim();
      final normalizedUrl = UrlUtils.upgradeIwaraHttpToHttps(preprocessedUrl);
      final parsedUri = Uri.tryParse(normalizedUrl);
      if (parsedUri == null || !parsedUri.hasAbsolutePath) {
        throw FormatException(t.errors.invalidUrl);
      }

      final emojiSize = _getEmojiSize(attributes);
      final image = emojiSize != null
          ? _buildEmojiImage(normalizedUrl, emojiSize)
          : _buildNormalImage(
              normalizedUrl,
              maxImageHeight,
              normalImagePlaceholderHeight,
            );

      // 每张非表情图配一枚**身份令牌**。它曾经兼任 Hero 标签（图片飞进大图页），
      // Hero 已于 2026-09-05 整只移除，令牌留着还有用：一篇正文里同一个 URL 可能
      // 出现好几次，只有引用相等分得清用户点的是哪一张（见 [_handleMarkdownImageTap]）。
      final Object? identity = emojiSize == null ? Object() : null;

      // Keep a list of rendered non-emoji images so we can open a paged viewer.
      if (identity != null) {
        normalImageRecords.add(
          _MarkdownNormalImageRecord(url: normalizedUrl, identity: identity),
        );
      }

      return GestureDetector(
        onTap: () => _handleMarkdownImageTap(
          context,
          normalizedUrl,
          emojiSize,
          identity,
        ),
        child: MouseRegion(cursor: SystemMouseCursors.click, child: image),
      );
    } catch (e) {
      LogUtils.e('图片加载失败', tag: 'CustomMarkdownBody', error: e);
      return const Icon(Icons.error);
    }
  }

  MarkdownConfig _buildMarkdownConfig(
    BuildContext context,
    bool isDark,
    double? maxImageHeight,
    double normalImagePlaceholderHeight,
    List<_MarkdownNormalImageRecord> normalImageRecords,
  ) {
    final baseConfig = isDark
        ? MarkdownConfig.darkConfig
        : MarkdownConfig.defaultConfig;

    final baseTable = baseConfig.table;
    final base = widget.baseTextStyle;
    final cs = Theme.of(context).colorScheme;
    const mono = ['JetBrains Mono', 'Menlo', 'Consolas', 'monospace'];

    return baseConfig.copy(
      configs: [
        // 正文排版（调用方没给基准字样时）：包里默认 H1 32px、正文不设行高，
        // 放进评论 / 简介里标题比正文大一倍、中文行距挤成一团。按 1.15 左右的
        // 比例收标题，正文给 1.6 行高，颜色跟主题走。
        if (base == null) ...[
          PConfig(
            textStyle: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: cs.onSurface,
            ),
          ),
          _H1NoRule(
            style: TextStyle(
              fontSize: 22,
              height: 1.35,
              fontWeight: FontWeight.w700,
              color: cs.onSurface,
            ),
          ),
          _H2NoRule(
            style: TextStyle(
              fontSize: 19,
              height: 1.4,
              fontWeight: FontWeight.w700,
              color: cs.onSurface,
            ),
          ),
          _H3NoRule(
            style: TextStyle(
              fontSize: 17,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: cs.onSurface,
            ),
          ),
          for (final h in [H4Config.new, H5Config.new, H6Config.new])
            h(
              style: TextStyle(
                fontSize: 15.5,
                height: 1.45,
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
              ),
            ),
          BlockquoteConfig(
            sideColor: cs.primary.withValues(alpha: 0.45),
            textColor: cs.onSurfaceVariant,
            sideWith: 3,
            padding: const EdgeInsets.fromLTRB(12, 2, 0, 2),
            margin: const EdgeInsets.symmetric(vertical: 6),
          ),
          CodeConfig(
            style: TextStyle(
              fontSize: 13.5,
              fontFamilyFallback: mono,
              backgroundColor: cs.surfaceContainerHighest.withValues(
                alpha: 0.8,
              ),
            ),
          ),
          PreConfig(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: cs.surfaceContainerHighest.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(10),
            ),
            textStyle: const TextStyle(
              fontSize: 13.5,
              height: 1.5,
              fontFamilyFallback: mono,
            ),
            theme: baseConfig.pre.theme,
            language: baseConfig.pre.language,
          ),
          // 28：再窄的话有序列表的「1.」和复选框会顶到正文上
          ListConfig(
            marginLeft: 28,
            // 包里的有序序号紧贴着正文（「1.」和字之间只留 1px），这里自己画，
            // 留出间距；无序的圆点返回 null，仍用包里的。
            marker: (isOrdered, depth, index) => isOrdered
                ? Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: Text(
                        '${index + 1}.',
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.6,
                          color: cs.onSurface,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                  )
                : null,
          ),
        ],
        if (base != null) ...[
          PConfig(textStyle: base),
          // ⛔ 标题也要压下来。降级渲染的地方（脚注）本来不该出现标题，但
          // **setext 语法会凭空造出一个**：`一句话↵---` 里那句话就是 H2。
          // 已经发出去的评论改不了，所以渲染端必须扛得住——不压的话那句话会
          // 以 24px 粗体杵在 11px 的脚注里（2026-09-21 用户截图那条就是）。
          _H1NoRule(style: base.copyWith(fontWeight: FontWeight.w700)),
          _H2NoRule(style: base.copyWith(fontWeight: FontWeight.w700)),
          _H3NoRule(style: base.copyWith(fontWeight: FontWeight.w700)),
          H4Config(style: base.copyWith(fontWeight: FontWeight.w600)),
          H5Config(style: base.copyWith(fontWeight: FontWeight.w600)),
          H6Config(style: base.copyWith(fontWeight: FontWeight.w600)),
        ],
        widget.showHorizontalRules
            ? (base == null
                  ? baseConfig.hr
                  // 降级渲染时那条 `<hr>` 也要跟着轻下来：正文那条 2px 的深灰
                  // 横杠摆在 11px 的脚注里，会比它分隔的字还抢眼。
                  : HrConfig(
                      height: 1,
                      color: (base.color ?? baseConfig.hr.color).withValues(
                        alpha: 0.45,
                      ),
                    ))
            : const HrConfig(height: 0, color: Colors.transparent),
        // 当表格列较多、宽度超出屏幕时，包裹一层横向滚动以便查看被遮挡的列
        TableConfig(
          columnWidths: baseTable.columnWidths,
          defaultColumnWidth: baseTable.defaultColumnWidth,
          textDirection: baseTable.textDirection,
          border: baseTable.border,
          defaultVerticalAlignment: baseTable.defaultVerticalAlignment,
          textBaseline: baseTable.textBaseline,
          headerRowDecoration: baseTable.headerRowDecoration,
          bodyRowDecoration: baseTable.bodyRowDecoration,
          headerStyle: baseTable.headerStyle,
          bodyStyle: baseTable.bodyStyle,
          headPadding: baseTable.headPadding,
          bodyPadding: baseTable.bodyPadding,
          wrapper: (table) => SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: table,
          ),
        ),
        LinkConfig(
          onTap: _onTapLink,
          style: TextStyle(
            decoration: TextDecoration.none, // 移除下划线
            // 链接保持蓝色系（与站点一致），深色下提亮避免发闷
            color: isDark ? const Color(0xFF8AB4F8) : const Color(0xFF1A73E8),
            fontWeight: FontWeight.w500,
          ),
        ),
        ImgConfig(
          builder: (url, attributes) => _buildMarkdownImage(
            context,
            url,
            attributes,
            maxImageHeight,
            normalImagePlaceholderHeight,
            normalImageRecords,
          ),
        ),
      ],
    );
  }

  /// 上次解析的结果。markdown 解析（含语法高亮）是这个组件最贵的一步，
  /// 以前每次 build 都整段重来——翻译流式出字、父级 Obx 刷新、主题动画的每一帧
  /// 都会把整段重新解析。现在只在「文本 / 明暗 / 配色 / 样式参数」变了才重解析。
  List<Widget>? _parsedWidgets;
  List<_MarkdownNormalImageRecord> _parsedImages = const [];
  Object? _parsedKey;

  List<Widget> _parse(
    String source,
    MarkdownConfig Function(List<_MarkdownNormalImageRecord>) configFor,
    Object key,
  ) {
    if (_parsedWidgets != null && _parsedKey == key) {
      _lastRenderedNormalImages = _parsedImages;
      return _parsedWidgets!;
    }
    final images = <_MarkdownNormalImageRecord>[];
    final theme = Theme.of(context);
    final widgets = MarkdownGenerator(
      linesMargin: const EdgeInsets.symmetric(vertical: 4),
      // 链接画成带类型色的胶囊（类型从地址认，文本里不拼前缀）。生成器和
      // richTextBuilder 是配套的：前者产出带记号的行内文字，后者在文字底下
      // 逐行画圆角底，见 markdown_link_chip.dart。
      generators: [
        markdownLinkChipGenerator(
          dark: theme.brightness == Brightness.dark,
          primary: theme.colorScheme.primary,
        ),
      ],
      richTextBuilder: MarkdownChipText.new,
    ).buildWidgets(source, config: configFor(images));
    _parsedWidgets = widgets;
    _parsedImages = images;
    _parsedKey = key;
    _lastRenderedNormalImages = images;
    return widgets;
  }

  Widget _buildMarkdownContent(List<Widget> children) {
    Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
    if (widget.onTap != null || widget.onLongPress != null) {
      // 必须挂在 SelectionArea 内侧（见 onTap / onLongPress 字段注释）
      // 长按走 GlassLongPressMenuArea：除了给出落点，它还会把这根按着的
      // 手指交给弹出来的菜单（按住不抬手直接划到某一条上松手即选中）。
      content = GlassLongPressMenuArea(
        behavior: HitTestBehavior.translucent,
        onTap: widget.onTap,
        onMenu: widget.onLongPress,
        child: content,
      );
    }
    // 拖选不在场时（头显）就别装 SelectionArea：它内部那只横向拖动识别器会把
    // TabBarView 的翻页手势吃掉（见 [CustomMarkdownBody.selectable]）。
    final bool selectable =
        widget.selectable ?? DeviceFormFactorUtils.supportsDragTextSelection;
    if (!selectable) return content;
    return SelectionArea(child: content);
  }

  /// 翻译结果区的出现 / 消失过渡：淡入淡出 + 高度自顶部展开收起。
  /// [content] 为 null 表示隐藏；消失时旧内容会完整走一遍反向动画。
  Widget _animatedTranslationReveal(Widget? content) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      // 不用 FadeTransition：它停在 1.0 也留一个合成层，而这一段在每条评论 /
      // 简介里常驻（没有译文时包着一个空盒子也照留）。
      transitionBuilder: (child, animation) => SettledFadeTransition(
        opacity: animation,
        child: SizeTransition(
          sizeFactor: animation,
          alignment: Alignment.topCenter,
          child: child,
        ),
      ),
      // 默认 layoutBuilder 会把新旧子项居中叠放，翻译块是顶部对齐的流式内容，
      // 过渡期间需按左上角锚定，否则收起时会从中间往两头缩
      layoutBuilder: (currentChild, previousChildren) => Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topLeft,
        children: [...previousChildren, ?currentChild],
      ),
      child: content == null
          ? const SizedBox.shrink(key: ValueKey('translation-hidden'))
          : KeyedSubtree(
              key: const ValueKey('translation-visible'),
              child: content,
            ),
    );
  }

  /// 用户在译文上点了「原文」时，记下当时那份译文：同一份译文期间显示原文，
  /// 重新翻译（换语言等）出了新译文就自动回到译文。
  String? _originalPinnedFor;

  /// 译文**原地替换**正文（不在下面另起一块）：
  /// - 译文流式到达时就在正文位置逐字出现；
  /// - 完成后渲染成 markdown，下方一行小字可在「原文 / 译文」之间来回切；
  /// - 失败时正文保持原文，下方一行红字给出原因。
  Widget _buildContentWithTranslation(BuildContext context, Widget original) {
    final controller = widget.translationController;
    if (controller != null) {
      return Obx(() {
        // ⛔ 先把要用的 Rx 全读一遍再分支：Obx 里第一次读不能被短路掉
        final text = controller.translatedText.value;
        final translating = controller.isTranslating.value;
        final complete = controller.isTranslationComplete.value;
        final failed = controller.isTranslationFailed.value;
        final showingOriginal = controller.showingOriginal.value;
        return _composeTranslated(
          context,
          original,
          text: text,
          translating: translating,
          complete: complete,
          failed: failed,
          externalShowingOriginal: showingOriginal,
        );
      });
    }
    return _composeTranslated(
      context,
      original,
      text: _translatedText,
      translating: _isTranslating,
      complete: _isTranslationComplete,
      failed: _isTranslationFailed,
    );
  }

  Widget _composeTranslated(
    BuildContext context,
    Widget original, {
    required String? text,
    required bool translating,
    required bool complete,
    required bool failed,
    bool? externalShowingOriginal,
  }) {
    final cs = Theme.of(context).colorScheme;
    final hasText = text != null && text.trim().isNotEmpty;
    Widget body;
    Widget? footer;

    if (failed && hasText) {
      body = KeyedSubtree(key: const ValueKey('tr-original'), child: original);
      footer = Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.error_outline, size: 14, color: cs.error),
            const SizedBox(width: 6),
            Expanded(
              child: SelectableText(
                text,
                style: TextStyle(color: cs.error, fontSize: 12.5),
              ),
            ),
          ],
        ),
      );
    } else if (!hasText) {
      // 还没吐出字（或没在翻译）：原文。翻译中的动静交给翻译胶囊。
      body = KeyedSubtree(key: const ValueKey('tr-original'), child: original);
    } else if (!complete) {
      // 流式：译文直接占住正文的位置
      body = KeyedSubtree(
        key: const ValueKey('tr-streaming'),
        child: SelectableText(
          text,
          onTap: widget.onTap,
          style: TextStyle(fontSize: 14, height: 1.5, color: cs.onSurface),
        ),
      );
      footer = _translationFooter(context, showingOriginal: false);
    } else {
      // 有外部控制器时由它（也就是翻译胶囊）说了算；内置按钮那条路自己记
      final showingOriginal =
          externalShowingOriginal ?? (_originalPinnedFor == text);
      body = showingOriginal
          ? KeyedSubtree(key: const ValueKey('tr-original'), child: original)
          : KeyedSubtree(
              key: ValueKey('tr-done-${text.hashCode}'),
              child: CustomMarkdownBody(
                data: text,
                showTranslationButton: false,
                skipMarkdownProcessing: true,
                clickInternalLinkByUrlLaunch:
                    widget.clickInternalLinkByUrlLaunch,
                maxImageHeight: widget.maxImageHeight,
                selectable: widget.selectable,
                onTap: widget.onTap,
                onLongPress: widget.onLongPress,
                // 译文只是换了字，原文有的行为和样式它都得有：少传一项，
                // 翻译之后那一项就悄悄失效（时间点点了不跳、脚注字号变回正文）。
                showHorizontalRules: widget.showHorizontalRules,
                baseTextStyle: widget.baseTextStyle,
                urlPreprocessor: widget.urlPreprocessor,
                onTimestampSeek: widget.onTimestampSeek,
                onBeforeInternalNavigation: widget.onBeforeInternalNavigation,
              ),
            );
      footer = showingOriginal && externalShowingOriginal != null
          ? null
          : _translationFooter(
              context,
              showingOriginal: showingOriginal,
              // 外部胶囊本身就是「原文 / 译文」钮，这里不再重复放
              onToggle: externalShowingOriginal != null
                  ? null
                  : () => setState(() {
                      _originalPinnedFor = showingOriginal ? null : text;
                    }),
            );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // 原文 ↔ 译文的高度、宽度都可能差很多（宽屏上一段英文占满一行，译成中文
        // 只剩半行）。这里只让**高度**有过渡，三条规矩缺一不可：
        //
        // 1. 旧内容不参与定高（`heightFactor: 0`），高度只跟新内容走，由
        //    AnimatedSize 平滑过渡——否则交叉期间高度先跳到两者较大值，旧内容
        //    退场那一帧再猛地跳回去。
        // 2. 旧内容**保持自己原来的宽度**（`widthFactor: 1`）。以前把它钉成新
        //    内容的宽度（`Positioned(left: 0, right: 0)`），译文一窄，原文就在
        //    淡出的 200ms 里被当场重排成一窄条。
        // 3. 宽度不做动画、不裁剪，左上角锚定。以前 AnimatedSize 连宽度一起动
        //    又按顶部**居中**对齐，宽屏上整段文字先横移几百像素再被裁掉
        //    （2026-12-11 用户报障「宽屏上动画太夸张」）。
        ClipRect(
          clipper: const _VerticalOnlyClipper(),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topLeft,
            clipBehavior: Clip.none,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              // 旧的先退、新的后进：两段不同的文字不会叠在一起成一团重影
              switchInCurve: const Interval(0.35, 1, curve: Curves.easeOut),
              switchOutCurve: const Interval(0.45, 1, curve: Curves.easeIn),
              // 默认的过渡是 FadeTransition，停在 1.0 也留一个合成层；正文绝大
              // 多数时间都停在那里。key 的写法与默认实现一致。
              transitionBuilder: (child, animation) => SettledFadeTransition(
                key: ValueKey<Key?>(child.key),
                opacity: animation,
                child: child,
              ),
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.topLeft,
                clipBehavior: Clip.none,
                children: [
                  for (final p in previous)
                    Align(
                      alignment: Alignment.topLeft,
                      widthFactor: 1,
                      heightFactor: 0,
                      child: IgnorePointer(child: p),
                    ),
                  ?current,
                ],
              ),
              child: body,
            ),
          ),
        ),
        _animatedTranslationReveal(footer),
      ],
    );
  }

  /// 译文下方那一行：[译] 已翻译 · 原文/译文 切换 ……… 由谁提供
  Widget _translationFooter(
    BuildContext context, {
    required bool showingOriginal,
    VoidCallback? onToggle,
  }) {
    final cs = Theme.of(context).colorScheme;
    final muted = TextStyle(fontSize: 12, color: cs.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(Icons.translate, size: 13, color: cs.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(t.common.translatedTag, style: muted),
          if (onToggle != null) ...[
            Text('  ·  ', style: muted),
            InkWell(
              borderRadius: BorderRadius.circular(4),
              onTap: onToggle,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                child: Text(
                  showingOriginal
                      ? t.common.translationText
                      : t.common.originalText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: cs.primary,
                  ),
                ),
              ),
            ),
          ],
          const Spacer(),
          translationPoweredByWidget(context, fontSize: 10),
        ],
      ),
    );
  }

  Widget _buildTranslationControls(BuildContext context) {
    if (!widget.showTranslationButton) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [_buildTranslationButton(context)],
        ),
      ],
    );
  }

  /// 上次通知给外部的处理状态；build 里比对，变化才 post-frame 通知。
  bool? _lastNotifiedProcessed;

  void _notifyProcessedContent() {
    final cb = widget.onProcessedContentChanged;
    if (cb == null) return;
    final v = _hasProcessedContent;
    if (_lastNotifiedProcessed == v) return;
    _lastNotifiedProcessed = v;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) cb(v);
    });
  }

  @override
  Widget build(BuildContext context) {
    _notifyProcessedContent();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final maxImageHeight = widget.maxImageHeight;
    final normalImagePlaceholderHeight = maxImageHeight != null
        ? maxImageHeight.clamp(120.0, 260.0).toDouble()
        : 200.0;

    final source = _showOriginal ? widget.data : _displayData;
    final theme = Theme.of(context);
    final parsed = _parse(
      source,
      (images) => _buildMarkdownConfig(
        context,
        isDark,
        maxImageHeight,
        normalImagePlaceholderHeight,
        images,
      ),
      Object.hash(
        source,
        theme.colorScheme,
        theme.textTheme.bodyMedium?.fontFamily,
        MediaQuery.textScalerOf(context),
        maxImageHeight,
        widget.baseTextStyle,
        widget.showHorizontalRules,
      ),
    );
    final markdownContent = _buildMarkdownContent(parsed);

    return Padding(
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.translationButtonAtTop) _buildTranslationControls(context),
          _buildContentWithTranslation(context, markdownContent),
          if (!widget.translationButtonAtTop)
            _buildTranslationControls(context),
        ],
      ),
    );
  }
}

// 包里一到三级标题自带一条下划线（`HeadingConfig.divider`）。放在评论 / 简介这种
// 短正文里，它看起来像一条分隔线，把标题和它下面的内容隔开了；这里一律不要。
class _H1NoRule extends H1Config {
  const _H1NoRule({required super.style});

  @override
  HeadingDivider? get divider => null;
}

class _H2NoRule extends H2Config {
  const _H2NoRule({required super.style});

  @override
  HeadingDivider? get divider => null;
}

class _H3NoRule extends H3Config {
  const _H3NoRule({required super.style});

  @override
  HeadingDivider? get divider => null;
}

/// 只裁上下、不裁左右：译文切换时高度在过渡（多出来的部分要裁掉），
/// 宽度不参与过渡，不能把还没淡出的那段文字从右边切掉。
class _VerticalOnlyClipper extends CustomClipper<Rect> {
  const _VerticalOnlyClipper();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(-1e5, 0, size.width + 1e5, size.height);

  @override
  bool shouldReclip(_VerticalOnlyClipper oldClipper) => false;
}

class _MarkdownNormalImageRecord {
  final String url;

  /// 这一张在本次渲染里的身份令牌，见 [_MarkdownRenderer] 里造它的地方。
  final Object identity;

  const _MarkdownNormalImageRecord({required this.url, required this.identity});
}

class _DelayedMarkdownImagePlaceholder extends StatefulWidget {
  static const _delay = Duration(milliseconds: 120);

  final double height;
  final BorderRadius borderRadius;

  const _DelayedMarkdownImagePlaceholder({
    required this.height,
    required this.borderRadius,
  });

  @override
  State<_DelayedMarkdownImagePlaceholder> createState() =>
      _DelayedMarkdownImagePlaceholderState();
}

class _DelayedMarkdownImagePlaceholderState
    extends State<_DelayedMarkdownImagePlaceholder> {
  Timer? _timer;
  bool _showShimmer = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_DelayedMarkdownImagePlaceholder._delay, () {
      if (!mounted) return;
      setState(() {
        _showShimmer = true;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_showShimmer) {
      return SizedBox(width: double.infinity, height: widget.height);
    }

    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: widget.borderRadius,
        ),
      ),
    );
  }
}
