import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/markdown_translation_controller.dart';
import 'package:i_iwara/app/ui/widgets/translation_pill.dart';
import 'package:i_iwara/app/ui/widgets/translation_powered_by_widget.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/vibrate_utils.dart';
import 'package:material_ui/material_ui.dart';

Future<T?> showTranslationDialog<T>(
  BuildContext context, {
  required String text,
  bool defaultLanguageKeyMode = true,
  bool barrierDismissible = true,
  bool useRootNavigator = false,
}) {
  return showAppDialogBuilder<T>(
    context: context,
    useRootNavigator: useRootNavigator,
    barrierDismissible: barrierDismissible,
    builder: (_) => TranslationDialog(
      text: text,
      defaultLanguageKeyMode: defaultLanguageKeyMode,
    ),
  );
}

/// 翻译浮窗（标题、私信、搜索词、版本说明、发帖草稿等纯文本的翻译入口）。
///
/// 与正文翻译同一套交互：不再上下两栏「原文 / 译文」对照，而是**原地替换**——
/// 打开即翻，译文流式写进同一块正文；头部的翻译胶囊负责状态（翻译中 / ↶ 原文 /
/// 译文）和目标语言；底部一行「已翻译 · 来源」+ 复制当前显示的文字。
///
/// [defaultLanguageKeyMode] 为 false 时是「把自己写的话译成外语」（发帖框），
/// 目标语言读写的是另一个设置。
class TranslationDialog extends StatefulWidget {
  final String text;
  final bool defaultLanguageKeyMode;

  const TranslationDialog({
    super.key,
    required this.text,
    this.defaultLanguageKeyMode = true,
  });

  @override
  State<TranslationDialog> createState() => _TranslationDialogState();
}

class _TranslationDialogState extends State<TranslationDialog> {
  final ConfigService _configService = Get.find();
  final MarkdownTranslationController _translation =
      MarkdownTranslationController();

  @override
  void initState() {
    super.initState();
    // 弹窗出现后自动开始翻译
    WidgetsBinding.instance.addPostFrameCallback((_) => _translate());
  }

  @override
  void dispose() {
    _translation.dispose();
    super.dispose();
  }

  void _translate() {
    _translation.translate(
      widget.text,
      targetLanguage: widget.defaultLanguageKeyMode
          ? null
          : _configService.currentTargetLanguage,
      originalText: widget.text,
    );
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    VibrateUtils.vibrate();
    showAppToast(slang.t.download.copySuccess, type: AppToastType.success);
  }

  Widget _header(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = slang.t;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
      child: Row(
        children: [
          Icon(Icons.translate_rounded, color: cs.primary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              t.common.translate,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          Obx(
            () => TranslationPill(
              controller: _translation,
              onTranslate: _translate,
              height: 32,
              selectedLanguage: widget.defaultLanguageKeyMode
                  ? _configService.currentTranslationSort
                  : _configService.currentTargetLanguageSort,
              onLanguageChanged: widget.defaultLanguageKeyMode
                  ? _configService.updateTranslationLanguage
                  : _configService.updateTargetLanguage,
            ),
          ),
          const SizedBox(width: 4),
          GlassIconButton(
            standalone: true,
            icon: const Icon(Icons.tune_rounded),
            tooltip: t.translation.translationSettings,
            onPressed: NaviService.navigateToTranslationSettingsPage,
          ),
          GlassIconButton(
            standalone: true,
            icon: const Icon(Icons.close),
            tooltip: t.common.close,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  /// 推理模型的思考过程：默认折叠，一行可点开。
  Widget _reasoning(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Obx(() {
      final reasoning = _translation.reasoningText.value;
      final translated = _translation.translatedText.value;
      final show =
          _configService[ConfigKey.AI_TRANSLATION_SHOW_REASONING] as bool? ??
          true;
      if (!show || reasoning == null || reasoning.isEmpty) {
        return const SizedBox.shrink();
      }
      final thinking =
          _translation.isStreamTranslating && (translated?.isEmpty ?? true);
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Theme(
          data: theme.copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            dense: true,
            tilePadding: EdgeInsets.zero,
            childrenPadding: const EdgeInsets.only(bottom: 4),
            visualDensity: VisualDensity.compact,
            leading: Icon(
              Icons.psychology_alt_outlined,
              size: 18,
              color: cs.primary,
            ),
            title: Text(
              thinking
                  ? slang.t.translation.thinking
                  : slang.t.translation.thoughtProcess,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: cs.onSurfaceVariant,
              ),
            ),
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.22,
                ),
                child: SingleChildScrollView(
                  child: SelectableText(
                    reasoning,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.5,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = slang.t;
    final bodyStyle = TextStyle(
      fontSize: 15,
      height: 1.55,
      color: cs.onSurface,
    );

    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600, maxHeight: 640),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _header(context),
            const Divider(height: 1),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _reasoning(context),
                    // 正文：原文 → 译文原地替换
                    Obx(() {
                      // ⛔ Rx 先读再分支
                      final busy = _translation.isTranslating.value;
                      final failed = _translation.isTranslationFailed.value;
                      final translated = _translation.translatedText.value;
                      final showingOriginal =
                          _translation.showingOriginal.value;
                      final hasText =
                          !failed && (translated?.isNotEmpty ?? false);
                      final shown = hasText && !showingOriginal
                          ? translated!
                          : widget.text;
                      final waiting = busy && !hasText;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            layoutBuilder: (current, previous) => Stack(
                              alignment: Alignment.topLeft,
                              children: [...previous, ?current],
                            ),
                            child: AnimatedOpacity(
                              key: ValueKey(shown == widget.text),
                              duration: const Duration(milliseconds: 200),
                              // 还没出字时原文先淡着，告诉人「这段正在被换掉」
                              opacity: waiting ? 0.45 : 1,
                              child: SelectableText(shown, style: bodyStyle),
                            ),
                          ),
                          if (failed && translated != null) ...[
                            const SizedBox(height: 10),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.error_outline_rounded,
                                  size: 16,
                                  color: cs.error,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    translated,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: cs.error,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
            // 底部：已翻译 · 来源 ……… 复制
            Obx(() {
              final complete = _translation.isTranslationComplete.value;
              final failed = _translation.isTranslationFailed.value;
              final translated = _translation.translatedText.value;
              final showingOriginal = _translation.showingOriginal.value;
              final done =
                  complete && !failed && (translated?.isNotEmpty ?? false);
              final current = done && !showingOriginal
                  ? translated!
                  : widget.text;
              final muted = TextStyle(fontSize: 12, color: cs.onSurfaceVariant);
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
                child: Row(
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: done && !showingOriginal ? 1 : 0,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.translate_rounded,
                            size: 13,
                            color: cs.onSurfaceVariant,
                          ),
                          const SizedBox(width: 5),
                          Text(t.common.translatedTag, style: muted),
                          const SizedBox(width: 10),
                          translationPoweredByWidget(context, fontSize: 12),
                        ],
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      tooltip: t.download.copy,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.content_copy_rounded, size: 18),
                      onPressed: () => _copy(current),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
