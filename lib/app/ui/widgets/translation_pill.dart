import 'package:get/get.dart';
import 'package:i_iwara/app/models/sort.model.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/ui/widgets/markdown_translation_controller.dart';
import 'package:i_iwara/app/ui/widgets/translation_language_selector.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:material_ui/material_ui.dart';

/// 翻译胶囊：左边是「翻译 / 原文」钮，右边是目标语言选择。全站正文的翻译入口
/// 都用它（评论、帖子、简介、公告…），之前五处各抄一份。
///
/// 三态，在胶囊上直接看得出来：
/// - 没翻：翻译图标；点了开始翻译；
/// - 翻译中：胶囊展开出「翻译中」+ 转圈，底色呼吸——正文下方不再拖一根进度条；
/// - 已翻：胶囊染成强调色、变成「↶ 原文」，点了正文切回原文；此时显示「译文」，
///   再点切回译文（不重新请求）。换语言才重新翻译。
class TranslationPill extends StatefulWidget {
  const TranslationPill({
    super.key,
    required this.controller,
    required this.onTranslate,
    this.height = 30,
    this.selectedLanguage,
    this.onLanguageChanged,
  });

  /// 目标语言。默认读「阅读翻译」那个设置；发帖框里把自己写的话译成外语时，
  /// 用的是另一个「发送目标语言」设置，由调用方传进来。
  final Sort? selectedLanguage;

  /// 换语言时写回设置（默认写「阅读翻译」设置）。写完胶囊会自动重新翻译。
  final ValueChanged<Sort>? onLanguageChanged;

  final MarkdownTranslationController controller;

  /// 发起（重新）翻译。调用点自己决定译哪段文本（比如评论只译正文不译小尾巴）。
  final VoidCallback onTranslate;

  final double height;

  @override
  State<TranslationPill> createState() => _TranslationPillState();
}

class _TranslationPillState extends State<TranslationPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  void _syncBreath(bool busy) {
    // 只在翻译中跑动画：常驻 ticker 会让整页空闲时也满帧重绘
    if (busy && !_breath.isAnimating) {
      _breath.repeat(reverse: true);
    } else if (!busy && _breath.isAnimating) {
      _breath
        ..stop()
        ..value = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final configService = Get.find<ConfigService>();
    final c = widget.controller;
    final t = slang.t.common;

    return Obx(() {
      // ⛔ Rx 一律先读再分支（Obx 首读不能被短路）
      final busy = c.isTranslating.value;
      final complete = c.isTranslationComplete.value;
      final failed = c.isTranslationFailed.value;
      final text = c.translatedText.value;
      final showingOriginal = c.showingOriginal.value;
      final done =
          complete && !failed && (text?.trim().isNotEmpty ?? false) && !busy;
      final showingTranslation = done && !showingOriginal;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _syncBreath(busy);
      });

      final Color fg = showingTranslation ? cs.onPrimaryContainer : cs.primary;
      final Color base = showingTranslation
          ? cs.primaryContainer
          : cs.surfaceContainerHigh;

      final Widget leading;
      final String? label;
      if (busy) {
        leading = SizedBox(
          width: 13,
          height: 13,
          child: CircularProgressIndicator(strokeWidth: 2, color: fg),
        );
        label = t.translatingShort;
      } else if (showingTranslation) {
        leading = Icon(Icons.undo_rounded, size: 16, color: fg);
        label = t.originalText;
      } else if (done) {
        leading = Icon(Icons.translate, size: 16, color: fg);
        label = t.translationText;
      } else {
        leading = Icon(Icons.translate, size: 16, color: fg);
        label = null;
      }

      final Widget button = InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: busy ? null : (done ? c.toggleOriginal : widget.onTranslate),
        child: Padding(
          padding: EdgeInsets.only(left: 10, right: label == null ? 4 : 6),
          child: SizedBox(
            height: widget.height,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  transitionBuilder: (child, a) =>
                      ScaleTransition(scale: a, child: child),
                  child: KeyedSubtree(
                    key: ValueKey('${busy}_${showingTranslation}_$done'),
                    child: leading,
                  ),
                ),
                if (label != null) ...[
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: fg,
                      height: 1,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );

      return AnimatedBuilder(
        animation: _breath,
        builder: (context, child) {
          final Color bg = busy
              ? Color.lerp(
                  cs.surfaceContainerHigh,
                  cs.primaryContainer,
                  0.25 + 0.5 * Curves.easeInOut.transform(_breath.value),
                )!
              : base;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: child,
          );
        },
        child: Material(
          type: MaterialType.transparency,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                button,
                // 语言选择器自己不带尺寸，尺寸由这只槽位说了算
                SizedBox(
                  width: 34,
                  height: widget.height,
                  child: TranslationLanguageSelector(
                    compact: true,
                    extrimCompact: true,
                    selectedLanguage:
                        widget.selectedLanguage ??
                        configService.currentTranslationSort,
                    onLanguageSelected: (sort) {
                      (widget.onLanguageChanged ??
                          configService.updateTranslationLanguage)(sort);
                      if (c.hasTranslation || c.isTranslating.value) {
                        widget.onTranslate();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 2),
              ],
            ),
          ),
        ),
      );
    });
  }
}
