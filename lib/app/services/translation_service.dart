import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/ai_provider.model.dart';
import 'package:i_iwara/app/models/ai_task.model.dart';
import 'package:i_iwara/app/models/api_result.model.dart';
import 'package:i_iwara/app/services/ai_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/deeplx_language_mapper.dart';
import 'package:i_iwara/app/utils/ai_error_describe.dart';
import 'package:i_iwara/app/utils/translation_prompt.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/logger_utils.dart';

/// 翻译服务。
///
/// 这里只剩**翻译的策略**：三家怎么选、提示词怎么拼、目标语言怎么算、
/// Google 怎么分段、DeepLX 的协议长什么样。
///
/// ⭐ 「怎么调 AI」已经不在这儿了——供应商档案、Agent 构造、流式生命周期、
/// 失败降级、记账全部归 [AiService]。AI 不再是翻译的实现细节，翻译只是 AI
/// 的**一个用途**（[AiTask.translate]），与搜索、小尾巴并列。
///
/// 代理：应用在启动时设置了 `HttpOverrides.global`，进程级覆盖所有 `HttpClient`，
/// dartantic 底层的 package:http 默认客户端会自动走用户配置的代理。
class TranslationService extends GetxService {
  final ConfigService _configService = Get.find();
  final Dio dio = Dio();

  TranslationService() {
    dio.options.persistentConnection = false;
  }

  AiService get _ai => Get.find<AiService>();

  // 流式翻译的最大超时时间（秒）
  static const int _streamTranslationTimeoutSeconds = 120;

  // Google 翻译分段与并发参数
  static const int _googleMaxChunkChars = 4500; // 单段最大字符数，留余量避免请求过大
  static const int _googleMaxConcurrency = 3; // 适量并发数，平衡速度与稳定性

  // 配置相关方法 ---------------------------

  /// 从配置服务获取指定配置项
  T? _getConfig<T>(ConfigKey key) {
    return _configService[key] as T?;
  }

  /// 获取当前翻译语言
  String _getCurrentLanguage(String? targetLanguage) {
    return targetLanguage ?? _configService.currentTranslationLanguage;
  }

  // 错误描述 ---------------------------
  //
  // 具体实现搬到了 `lib/app/utils/ai_error_describe.dart`：AI 那半边也要用同一套
  // 措辞，两边各写一份的话，同一个 401 在两处会长得不一样。

  /// 统一的失败文案：`失败原因前缀: 具体细节`
  String _failMessage(String prefix, Object error) =>
      failMessageWith(prefix, error);

  // AI 翻译 ---------------------------
  //
  // 这里只剩「翻译这件事怎么说给模型听」。怎么连、怎么流、怎么降级归 AiService。

  /// 当前目标语言对应的系统提示词。
  ///
  /// ⛔ 内置、不可配置，理由见 [TranslationPrompt]——这段话改坏了没有任何征兆，
  /// 直接表现为「AI 没按我要的语言翻译」。
  String _buildPrompt(String? targetLanguage) =>
      TranslationPrompt.build(_getCurrentLanguage(targetLanguage));

  // 翻译核心方法 ---------------------------

  /// 翻译文本，会根据配置选择谷歌翻译、AI翻译或DeepLX翻译
  Future<ApiResult<String>> translate(
    String text, {
    String? targetLanguage,
    CancelToken? cancelToken,
  }) async {
    final useAI = _getConfig<bool>(ConfigKey.USE_AI_TRANSLATION) ?? false;
    final useDeepLX =
        _getConfig<bool>(ConfigKey.USE_DEEPLX_TRANSLATION) ?? false;

    if (useDeepLX) {
      return _translateWithDeepLX(text, targetLanguage: targetLanguage);
    } else if (useAI) {
      return _translateWithAI(text, targetLanguage: targetLanguage);
    } else {
      return _translateWithGoogle(text, targetLanguage);
    }
  }

  /// 使用Google翻译服务（分段 + 适量并发）
  Future<ApiResult<String>> _translateWithGoogle(
    String text,
    String? targetLanguage,
  ) async {
    try {
      if (text.trim().isEmpty) {
        return ApiResult.success(message: '', data: '');
      }

      // ⛔ 不能整段一个 q：sl=auto 对整段只判一次语言，中英混排时判成中文，
      // 谷歌就把整段原样吐回（英文句子一个字没翻）——「点了翻译显示已翻译，
      // 正文没变化」的真因。改成按行拆，每行一个 q：同一请求里每个 q 各自
      // 判语言，再按原来的行拼回去（空行、缩进原样保留）。
      final lines = text.split('\n');
      final segments = <String>[];
      final slots = <List<int>>[]; // 每行对应 segments 里的哪几段
      for (final line in lines) {
        final body = line.trim();
        if (body.isEmpty) {
          slots.add(const []);
          continue;
        }
        final idx = <int>[];
        for (final piece in _splitTextForGoogle(
          body,
          maxChunkChars: _googleMaxChunkChars,
        )) {
          idx.add(segments.length);
          segments.add(piece);
        }
        slots.add(idx);
      }

      // 按字数凑批：一批一个 POST 请求
      final batches = <List<int>>[];
      var current = <int>[];
      var size = 0;
      for (var i = 0; i < segments.length; i++) {
        final len = segments[i].length;
        if (current.isNotEmpty && size + len > _googleMaxChunkChars) {
          batches.add(current);
          current = <int>[];
          size = 0;
        }
        current.add(i);
        size += len;
      }
      if (current.isNotEmpty) batches.add(current);

      final translated = List<String>.from(segments);
      for (int i = 0; i < batches.length; i += _googleMaxConcurrency) {
        final end = min(i + _googleMaxConcurrency, batches.length);
        final group = batches.sublist(i, end);
        final results = await Future.wait(
          group.map(
            (b) => _googleTranslateBatch([
              for (final j in b) segments[j],
            ], targetLanguage),
          ),
        );
        for (int g = 0; g < group.length; g++) {
          final b = group[g];
          final r = results[g];
          for (int k = 0; k < b.length && k < r.length; k++) {
            if (r[k].isNotEmpty) translated[b[k]] = r[k];
          }
        }
      }

      // 兜底：某段原样返回、但里面明显有「不是目标语言」的文字（翻英文时
      // 行里有汉字等）——多半是自动检测把它判成了目标语言。按文字推断源语言、
      // 指定 sl 再翻一次。
      final tl = _getCurrentLanguage(targetLanguage).toLowerCase();
      final retry = <String, List<int>>{};
      for (var i = 0; i < segments.length; i++) {
        if (translated[i].trim() != segments[i].trim()) continue;
        final sl = _guessForeignSource(segments[i], tl);
        if (sl != null) (retry[sl] ??= <int>[]).add(i);
      }
      for (final entry in retry.entries) {
        try {
          final r = await _googleTranslateBatch(
            [for (final j in entry.value) segments[j]],
            targetLanguage,
            sourceLanguage: entry.key,
          );
          for (var k = 0; k < entry.value.length && k < r.length; k++) {
            if (r[k].isNotEmpty) translated[entry.value[k]] = r[k];
          }
        } catch (_) {
          // 重试失败就保留第一遍的结果
        }
      }

      final buffer = StringBuffer();
      for (int i = 0; i < lines.length; i++) {
        if (i > 0) buffer.write('\n');
        final idx = slots[i];
        if (idx.isEmpty) {
          buffer.write(lines[i]);
          continue;
        }
        final line = lines[i];
        final lead = line.substring(0, line.length - line.trimLeft().length);
        final joined = idx.map((j) => translated[j]).join(' ');
        buffer.write('$lead$joined');
      }
      return ApiResult.success(message: '', data: buffer.toString());
    } catch (e) {
      LogUtils.e(
        slang.t.translation.translationFailed,
        tag: 'TranslationService',
        error: e,
      );
      return ApiResult.fail(
        _failMessage(slang.t.translation.translationFailed, e),
        exception: e,
      );
    }
  }

  // 将文本切分为适合 Google 翻译的片段，尽量在自然边界处断开
  List<String> _splitTextForGoogle(String text, {int maxChunkChars = 4500}) {
    if (text.length <= maxChunkChars) {
      return [text];
    }

    const boundaries = {
      '\n',
      '\r',
      '。',
      '！',
      '？',
      '；',
      '，',
      '、',
      '.',
      '!',
      '?',
      ';',
      ':',
      ' ',
    };

    final chunks = <String>[];
    int index = 0;

    while (index < text.length) {
      final remaining = text.length - index;
      int take = remaining <= maxChunkChars ? remaining : maxChunkChars;

      String slice = text.substring(index, index + take);
      if (remaining > maxChunkChars) {
        int cut = -1;
        for (int i = slice.length - 1; i >= 0; i--) {
          final ch = slice[i];
          if (boundaries.contains(ch)) {
            cut = i + 1; // 包含边界字符
            break;
          }
        }
        if (cut <= 0) {
          // 找不到自然边界，硬切
          cut = slice.length;
        }
        slice = slice.substring(0, cut);
        take = slice.length;
      }

      chunks.add(slice);
      index += take;
    }

    return chunks;
  }

  /// 按文字推断一段里「不属于目标语言」的那种语言；推不出返回 null。
  static String? _guessForeignSource(String text, String target) {
    final hasKana = RegExp(r'[\u3040-\u30ff]').hasMatch(text);
    final hasHangul = RegExp(r'[\uac00-\ud7af]').hasMatch(text);
    final hasHan = RegExp(r'[\u4e00-\u9fff]').hasMatch(text);
    final hasLatin = RegExp(r'[A-Za-z]{2,}').hasMatch(text);
    if (hasKana && !target.startsWith('ja')) return 'ja';
    if (hasHangul && !target.startsWith('ko')) return 'ko';
    if (hasHan && !target.startsWith('zh') && !target.startsWith('ja')) {
      return 'zh-CN';
    }
    if (hasLatin &&
        (target.startsWith('zh') ||
            target.startsWith('ja') ||
            target.startsWith('ko'))) {
      return 'en';
    }
    return null;
  }

  /// 一次请求翻多段：每段一个 q（POST 表单，免 URL 超长），每段各自判语言。
  /// 返回与 [segments] 等长、同序的译文（某段缺失则为空串，调用方留原文）。
  Future<List<String>> _googleTranslateBatch(
    List<String> segments,
    String? targetLanguage, {
    String sourceLanguage = 'auto',
  }) async {
    const int maxRetries = 2;
    int attempt = 0;
    final body = segments
        .map((q) => 'q=${Uri.encodeQueryComponent(q)}')
        .join('&');
    while (true) {
      try {
        final response = await dio.post(
          "https://translate.googleapis.com/translate_a/t",
          queryParameters: {
            "client": "gtx",
            "sl": sourceLanguage,
            "tl": _getCurrentLanguage(targetLanguage),
            "dt": "t",
          },
          data: body,
          options: Options(
            contentType: Headers.formUrlEncodedContentType,
            receiveTimeout: const Duration(seconds: 20),
          ),
        );
        dynamic data = response.data;
        if (data is String) data = jsonDecode(data);
        // 结构：[["译文","检测到的语言"], ...]，与 q 一一对应
        if (data is! List) throw Exception('Unexpected google response');
        final out = <String>[];
        for (final item in data) {
          if (item is List && item.isNotEmpty && item[0] is String) {
            out.add(item[0] as String);
          } else if (item is String) {
            out.add(item);
          } else {
            out.add('');
          }
        }
        if (out.every((e) => e.isEmpty)) {
          throw Exception('Empty google translation response');
        }
        return out;
      } catch (e) {
        attempt++;
        if (attempt > maxRetries) rethrow;
        await Future.delayed(Duration(milliseconds: 200 * attempt));
      }
    }
  }

  /// 一次 AI 翻译请求。流式与非流式共用，**错误措辞因此只有一份**。
  AiRequest _translateRequest(
    String text,
    String? targetLanguage, {
    Duration? timeout,
    String? timeoutMessage,
  }) => AiRequest(
    task: AiTask.translate,
    input: text,
    system: _buildPrompt(targetLanguage),
    timeout: timeout,
    timeoutMessage: timeoutMessage,
    // AiService 只回技术原因（它不知道自己在替谁干活），本域的措辞在这里贴。
    decorateError: (reason) =>
        '${slang.t.translation.aiTranslationFailed}: $reason${_aiConfigHint()}',
    streamErrorLabel: slang.t.translation.streamingTranslationFailed,
  );

  /// 使用AI服务进行翻译（非流式，经 [AiService]）
  Future<ApiResult<String>> _translateWithAI(
    String text, {
    String? targetLanguage,
  }) {
    LogUtils.i('开始 AI 翻译，文本长度: ${text.length}', 'TranslationService');
    return _ai.complete(_translateRequest(text, targetLanguage));
  }

  /// AI 翻译失败时附一句配置自查提示。
  ///
  /// 不做前置拦截：空模型名是「用服务端默认模型」的合法配置，
  /// 本地端点也可能不需要密钥，拦下来反而会挡掉本来能用的配置。
  String _aiConfigHint() {
    final missing = <String>[];
    if ((_getConfig<String>(ConfigKey.AI_TRANSLATION_API_KEY) ?? '')
        .trim()
        .isEmpty) {
      missing.add(slang.t.translation.apiKey);
    }
    if ((_getConfig<String>(ConfigKey.AI_TRANSLATION_MODEL) ?? '')
        .trim()
        .isEmpty) {
      missing.add(slang.t.translation.modelName);
    }
    if (missing.isEmpty) return '';
    return '\n(${slang.t.translation.notConfigured}: ${missing.join(' / ')})';
  }

  /// 使用DeepLX服务进行翻译
  Future<ApiResult<String>> _translateWithDeepLX(
    String text, {
    String? targetLanguage,
  }) async {
    try {
      if (text.trim().isEmpty) {
        return ApiResult.success(message: '', data: '');
      }

      final baseUrl = _getConfig<String>(ConfigKey.DEEPLX_BASE_URL) ?? '';
      final endpointType =
          _getConfig<String>(ConfigKey.DEEPLX_ENDPOINT_TYPE) ?? 'Free';
      final apiKey = _getConfig<String>(ConfigKey.DEEPLX_API_KEY) ?? '';
      final dlSession = _getConfig<String>(ConfigKey.DEEPLX_DL_SESSION) ?? '';

      if (baseUrl.isEmpty) {
        return ApiResult.fail(
          '${slang.t.translation.deeplxTranslationFailed}: '
          '${slang.t.translation.pleaseFillInDeepLXServerAddress}',
        );
      }

      // 构建请求URL
      String endpoint;
      switch (endpointType) {
        case 'Pro':
          endpoint = '/v1/translate';
          break;
        case 'Official':
          endpoint = '/v2/translate';
          break;
        default: // Free
          endpoint = '/translate';
          break;
      }

      final url = baseUrl.endsWith('/')
          ? '$baseUrl${endpoint.substring(1)}'
          : '$baseUrl$endpoint';

      // 转换语言代码
      final currentLanguage = _getCurrentLanguage(targetLanguage);
      final targetLangCode = DeepLXLanguageMapper.appToDeepLX(currentLanguage);

      // 构建请求数据
      final requestData = <String, dynamic>{
        'text': text,
        'target_lang': targetLangCode,
      };

      // 添加可选参数
      if (endpointType == 'Pro' && dlSession.isNotEmpty) {
        requestData['dl_session'] = dlSession;
      }

      // 构建请求头
      final headers = <String, String>{'Content-Type': 'application/json'};

      if (endpointType == 'Official' && apiKey.isNotEmpty) {
        headers['Authorization'] = 'DeepL-Auth-Key $apiKey';
      } else if ((endpointType == 'Free' || endpointType == 'Pro') &&
          apiKey.isNotEmpty) {
        headers['Authorization'] = 'Bearer $apiKey';
      }

      final response = await dio.post(
        url,
        data: requestData,
        options: Options(
          headers: headers,
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      if (response.statusCode != 200) {
        return ApiResult.fail(
          '${slang.t.translation.deeplxTranslationFailed}: '
                  'HTTP ${response.statusCode} ${stringifyResponseBody(response.data)}'
              .trim(),
          code: response.statusCode ?? 500,
        );
      }

      return _parseDeepLXResponse(response.data);
    } catch (e) {
      LogUtils.e(
        slang.t.translation.deeplxTranslationFailed,
        tag: 'TranslationService',
        error: e,
      );
      return ApiResult.fail(
        _failMessage(slang.t.translation.deeplxTranslationFailed, e),
        exception: e,
      );
    }
  }

  /// 解析DeepLX响应数据
  ApiResult<String> _parseDeepLXResponse(dynamic data) {
    final prefix = slang.t.translation.deeplxTranslationFailed;

    if (data is! Map<String, dynamic>) {
      return ApiResult.fail(
        '$prefix: ${slang.t.translation.invalidAPIResponseFormat} '
        '(${stringifyResponseBody(data)})',
      );
    }

    // 检查响应状态
    final code = data['code'] as int?;
    if (code != null && code != 200) {
      final serverMessage = data['message'] ?? data['msg'];
      return ApiResult.fail(
        '$prefix: code $code'
        '${serverMessage == null ? '' : ' - $serverMessage'}',
        code: code,
      );
    }

    // 获取翻译结果
    final translatedText = data['data'] as String?;
    if (translatedText == null || translatedText.isEmpty) {
      return ApiResult.fail(
        '$prefix: ${slang.t.translation.translationServiceReturnedError} '
        '(${stringifyResponseBody(data)})',
      );
    }

    return ApiResult.success(message: '', data: translatedText);
  }

  // 测试方法 ---------------------------

  /// 测试DeepLX翻译连接
  Future<ApiResult<AITestResult>> testDeepLXTranslation(
    String baseUrl,
    String endpointType,
    String apiKey,
    String dlSession, {
    String? targetLanguage,
  }) async {
    try {
      const testText = "Hello";

      if (baseUrl.isEmpty) {
        return ApiResult.success(
          data: AITestResult(
            custMessage: slang.t.translation.pleaseFillInDeepLXServerAddress,
            connectionValid: false,
          ),
        );
      }

      // 构建请求URL
      String endpoint;
      switch (endpointType) {
        case 'Pro':
          endpoint = '/v1/translate';
          break;
        case 'Official':
          endpoint = '/v2/translate';
          break;
        default: // Free
          endpoint = '/translate';
          break;
      }

      final url = baseUrl.endsWith('/')
          ? '$baseUrl${endpoint.substring(1)}'
          : '$baseUrl$endpoint';

      // 转换语言代码
      final currentLanguage = _getCurrentLanguage(targetLanguage);
      final targetLangCode = DeepLXLanguageMapper.appToDeepLX(currentLanguage);

      // 构建请求数据
      final requestData = <String, dynamic>{
        'text': testText,
        'target_lang': targetLangCode,
      };

      // 添加可选参数
      if (endpointType == 'Pro' && dlSession.isNotEmpty) {
        requestData['dl_session'] = dlSession;
      }

      // 构建请求头
      final headers = <String, String>{'Content-Type': 'application/json'};

      if (endpointType == 'Official' && apiKey.isNotEmpty) {
        headers['Authorization'] = 'DeepL-Auth-Key $apiKey';
      } else if ((endpointType == 'Free' || endpointType == 'Pro') &&
          apiKey.isNotEmpty) {
        headers['Authorization'] = 'Bearer $apiKey';
      }

      final testDio = Dio()..options.persistentConnection = false;
      final response = await testDio.post(
        url,
        data: requestData,
        options: Options(
          headers: headers,
          validateStatus: (status) => status! < 500,
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      if (response.statusCode != 200) {
        return ApiResult.success(
          code: response.statusCode ?? 500,
          data: AITestResult(
            custMessage:
                'HTTP ${response.statusCode} ${stringifyResponseBody(response.data)}'
                    .trim(),
            connectionValid: false,
          ),
        );
      }

      final data = response.data;
      if (data is! Map<String, dynamic>) {
        return ApiResult.success(
          data: AITestResult(
            custMessage: slang.t.translation.invalidAPIResponseFormat,
            connectionValid: false,
          ),
        );
      }

      // 检查DeepLX响应格式
      final code = data['code'] as int?;
      final translatedText = data['data'] as String?;

      if (code != 200 || translatedText == null || translatedText.isEmpty) {
        return ApiResult.success(
          data: AITestResult(
            custMessage: slang.t.translation.translationServiceReturnedError,
            connectionValid: false,
            rawResponse: jsonEncode(data),
          ),
        );
      }

      return ApiResult.success(
        data: AITestResult(
          rawResponse: jsonEncode(data),
          translatedText: translatedText,
          connectionValid: true,
          custMessage: slang.t.translation.testSuccess,
        ),
      );
    } catch (e) {
      LogUtils.e(
        slang.t.translation.deeplxTranslationTestFailed,
        tag: 'TranslationService',
        error: e,
      );
      return ApiResult.success(
        data: AITestResult(
          custMessage:
              '${slang.t.translation.connectionFailed}: ${describeRequestError(e)}',
          connectionValid: false,
        ),
      );
    }
  }

  // 流式翻译相关方法 ---------------------------

  /// 使用流式传输进行翻译，返回一个流。
  ///
  /// 返回 null ＝「这次不走流式」，调用方据此退回一次要完的那条路。三种情况：
  /// 用的不是 AI、用户关了流式、以及没有可用的 AI 档案。
  ///
  /// [onReasoning] 推理模型的思考过程增量回调（累计文本）；仅原生支持 thinking
  /// 的那几家会触发（见 [AiProviderKind.supportsThinking]）。
  /// [cancelToken] 兼容旧调用方而保留；AI 流式通过取消订阅来中断（取消返回的
  /// 这条 Stream 即可，[AiService] 会连底层订阅一起掐掉）。
  Stream<String>? translateStream(
    String text, {
    String? targetLanguage,
    void Function(String reasoning)? onReasoning,
    CancelToken? cancelToken,
  }) {
    final useAI = _getConfig<bool>(ConfigKey.USE_AI_TRANSLATION) ?? false;
    final useDeepLX =
        _getConfig<bool>(ConfigKey.USE_DEEPLX_TRANSLATION) ?? false;

    // 如果使用DeepLX或不使用AI，返回null（DeepLX不支持流式翻译）
    if (useDeepLX || !useAI) {
      return null;
    }

    // 检查用户是否启用了流式翻译
    final streamEnabled =
        _getConfig<bool>(ConfigKey.AI_TRANSLATION_SUPPORTS_STREAMING) ?? true;
    if (!streamEnabled) {
      return null; // 如果用户禁用了流式翻译，直接返回null
    }

    return _ai.stream(
      _translateRequest(
        text,
        targetLanguage,
        timeout: const Duration(seconds: _streamTranslationTimeoutSeconds),
        timeoutMessage: slang.t.translation.translationRequestTimeout,
      ),
      onReasoning: onReasoning,
    );
  }
}
