import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/translation_service.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'dart:async';
import 'package:i_iwara/app/utils/markdown_formatter.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';

/// 用于控制Markdown翻译功能的控制器
///
/// 此控制器可以被外部组件使用，以触发CustomMarkdownBody的翻译功能，
/// 同时保持外部UI的独立性。
class MarkdownTranslationController {
  // 翻译状态
  final RxBool isTranslating = false.obs;
  final Rxn<String> translatedText = Rxn<String>();
  final Rxn<String> rawTranslatedText = Rxn<String>(); // 存储未格式化的翻译文本
  final RxBool isTranslationComplete = false.obs; // 标记翻译是否完成

  // 翻译失败标记：失败时 translatedText 里装的是具体报错，不是译文
  final RxBool isTranslationFailed = false.obs;

  // 推理模型的思考过程（仅推理模型流式翻译时有值）
  final Rxn<String> reasoningText = Rxn<String>();
  bool get hasReasoning => (reasoningText.value?.isNotEmpty ?? false);

  // 控制器使用的翻译服务和Markdown格式化工具
  final TranslationService _translationService = Get.find();
  final MarkdownFormatter _markdownFormatter = MarkdownFormatter();

  // 流式翻译订阅
  StreamSubscription<String>? _translationStreamSubscription;

  // 当前翻译的取消令牌：切换语言/销毁时立即中断底层 HTTP
  CancelToken? _cancelToken;

  /// 已出译文时，用户点了「原文」：正文暂时显示原文（译文还留着，再点切回）。
  /// 翻译胶囊与正文都读它，所以两边永远一致。新一轮翻译 / 清除时归位。
  final RxBool showingOriginal = false.obs;

  // 检查是否有翻译结果
  bool get hasTranslation => translatedText.value != null;

  /// 译文已经完整到手（没失败、有字）。
  bool get hasCompletedTranslation =>
      isTranslationComplete.value &&
      !isTranslationFailed.value &&
      (translatedText.value?.trim().isNotEmpty ?? false);

  /// 在「译文 / 原文」之间切换（只在已有完整译文时有意义）。
  void toggleOriginal() {
    if (!hasCompletedTranslation) return;
    showingOriginal.value = !showingOriginal.value;
  }

  String? _sourceText;

  /// 译文与原文实质相同（原文本来就是目标语言）：不进入「已翻译」状态，
  /// 只提示一句。否则用户点了半天只看到「已翻译」，正文却一字没变。
  bool _settleIfUnchanged(String? result) {
    final source = _sourceText;
    if (source == null || result == null) return false;
    if (!translationLooksUnchanged(source, result)) return false;
    clearTranslation();
    isTranslating.value = false;
    showAppToast(slang.t.common.alreadyInTargetLanguage);
    return true;
  }

  // 检查是否正在流式翻译中
  bool get isStreamTranslating =>
      isTranslating.value && !isTranslationComplete.value;

  // 触发翻译
  Future<void> translate(
    String text, {
    String? targetLanguage,
    String? originalText,
  }) async {
    LogUtils.i('开始翻译，文本长度: ${text.length}', 'MarkdownTranslationController');

    if (isTranslating.value) {
      LogUtils.w('翻译正在进行中，忽略此次请求', 'MarkdownTranslationController');
      return;
    }

    isTranslating.value = true;
    isTranslationComplete.value = false;
    isTranslationFailed.value = false;
    showingOriginal.value = false;
    rawTranslatedText.value = null;
    translatedText.value = null;
    reasoningText.value = null;

    // 取消之前的流订阅与底层请求
    await _translationStreamSubscription?.cancel();
    _translationStreamSubscription = null;
    if (_cancelToken != null && !_cancelToken!.isCancelled) {
      _cancelToken!.cancel('new translation started');
    }
    _cancelToken = CancelToken();

    // 使用原始文本进行翻译，如果没有提供则使用传入的文本
    final textToTranslate = originalText ?? text;
    _sourceText = textToTranslate;
    LogUtils.d('待翻译文本: $textToTranslate', 'MarkdownTranslationController');

    // 尝试使用流式翻译
    final stream = _translationService.translateStream(
      textToTranslate,
      targetLanguage: targetLanguage,
      cancelToken: _cancelToken,
      onReasoning: (reasoning) {
        reasoningText.value = reasoning;
      },
    );
    if (stream != null) {
      LogUtils.i('使用流式翻译', 'MarkdownTranslationController');
      _translationStreamSubscription = stream.listen(
        (newText) {
          // ⛔ 这里**不要打日志**。流每吐一次就打一条，而 LogUtils.d 一次要走
          // logger（带调用栈）+ developer.log + LogService 三个去处；一段译文
          // 下来是几十上百条，日志本身就成了卡顿源（2026-09-21 用户报障）。
          // 出字节奏已由 AiService 的合流节拍器收口，这里只管落值。
          // 在翻译过程中只更新原始文本，不进行格式化
          rawTranslatedText.value = newText;
          if (!isTranslationComplete.value) {
            translatedText.value = newText;
          }
        },
        onError: (error) {
          LogUtils.e(
            '流式翻译出错',
            tag: 'MarkdownTranslationController',
            error: error,
          );
          _failWith(_describeStreamError(error));
        },
        onDone: () {
          LogUtils.i('流式翻译完成', 'MarkdownTranslationController');
          if (_settleIfUnchanged(rawTranslatedText.value)) return;
          // 翻译完成后，进行格式化处理
          isTranslationComplete.value = true;
          _processTranslatedText();
        },
      );
      return;
    }

    // 如果流式翻译不可用或被禁用，使用普通翻译
    LogUtils.i('使用普通翻译', 'MarkdownTranslationController');
    final result = await _translationService.translate(
      textToTranslate,
      targetLanguage: targetLanguage,
      cancelToken: _cancelToken,
    );
    LogUtils.i(
      '普通翻译结果: ${result.isSuccess ? "成功" : "失败"}, 数据长度: ${result.data?.length ?? 0}',
      'MarkdownTranslationController',
    );

    if (result.isSuccess) {
      if (_settleIfUnchanged(result.data)) return;
      rawTranslatedText.value = result.data;
      translatedText.value = rawTranslatedText.value;
      isTranslationComplete.value = true;
      // 翻译完成后，进行格式化处理
      _processTranslatedText();
    } else {
      LogUtils.e(
        '翻译失败: ${result.message}',
        tag: 'MarkdownTranslationController',
      );
      _failWith(result.message);
    }
  }

  /// 统一的失败落地：把具体报错当成「译文」显示，并打上失败标记
  void _failWith(String message) {
    final text = message.trim().isEmpty
        ? slang.t.common.translateFailedPleaseTryAgainLater
        : message.trim();
    rawTranslatedText.value = text;
    translatedText.value = text;
    isTranslationFailed.value = true;
    isTranslating.value = false;
    isTranslationComplete.value = true;
  }

  /// 流里的错误既可能是服务已经拼好的文案，也可能是裸异常
  String _describeStreamError(Object? error) {
    if (error == null) return slang.t.common.translateFailedPleaseTryAgainLater;
    if (error is String) return error;
    return error.toString();
  }

  // 处理翻译文本的格式化
  Future<void> _processTranslatedText() async {
    if (rawTranslatedText.value == null || isTranslationFailed.value) {
      isTranslating.value = false;
      isTranslationComplete.value = true;
      return;
    }

    try {
      // 使用工具类处理翻译文本的格式化
      final processed = await _markdownFormatter.processTranslatedText(
        rawTranslatedText.value!,
      );

      translatedText.value = processed;
      isTranslating.value = false;
      isTranslationComplete.value = true;
    } catch (e) {
      LogUtils.e(
        '格式化翻译文本时发生错误',
        error: e,
        tag: 'MarkdownTranslationController',
      );
      translatedText.value = rawTranslatedText.value;
      isTranslating.value = false;
      isTranslationComplete.value = true;
    }
  }

  // 清除翻译结果
  void clearTranslation() {
    translatedText.value = null;
    rawTranslatedText.value = null;
    reasoningText.value = null;
    isTranslationComplete.value = false;
    isTranslationFailed.value = false;
    showingOriginal.value = false;
  }

  void dispose() {
    _translationStreamSubscription?.cancel();
    if (_cancelToken != null && !_cancelToken!.isCancelled) {
      _cancelToken!.cancel('controller disposed');
    }
  }
}

/// 译文和原文是不是「实质相同」：去掉空白、标点、符号后**整段**完全一致才算
/// （原文本来就是目标语言，翻译服务原样吐回）。
///
/// ⛔ 不能按「九成行没变」算：以英文为主、夹几行中文的帖子翻成英文时，本来就
/// 只有那几行会变，按比例判会把真正翻好的译文整段丢掉（2026-12-10 用户报
/// 「中英混排翻英文原样不变」）。
bool translationLooksUnchanged(String source, String result) {
  final strip = RegExp(r'[\s\p{P}\p{S}]', unicode: true);
  String norm(String v) => v.replaceAll(strip, '').toLowerCase();
  final a = norm(source);
  return a.isNotEmpty && a == norm(result);
}
