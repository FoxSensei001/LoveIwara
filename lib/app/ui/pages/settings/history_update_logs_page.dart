import 'dart:async';
import 'dart:collection';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:i_iwara/app/models/update_info.model.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/version_service.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/glass_setting_tiles.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/settings_app_bar.dart';
import 'package:i_iwara/app/ui/widgets/media_query_insets_fix.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/common_utils.dart';

/// 历史更新日志页（从「关于」推入）。
///
/// ⭐ 显示的是官网 gh-pages 上的那一页（`releases.html`），用户 2026-12-10 定的：
/// 网站那页与这里读的是同一份 `update_logs.yaml`，但多了只列已发布版本、发布日、
/// 最新 / 预发布标签、GitHub 链接、`#issue` 可点、大版本的图文介绍——两边各维护
/// 一份展示只会越走越远，所以直接嵌网页。
///
/// flutter_inappwebview 没有 Linux 实现，Linux 上退回原来的原生列表
/// （[_NativeChangelogPage]，直接解析 `update_logs.yaml`）。
class HistoryUpdateLogsPage extends StatelessWidget {
  const HistoryUpdateLogsPage({super.key});

  static bool get _webViewSupported =>
      !kIsWeb && defaultTargetPlatform != TargetPlatform.linux;

  @override
  Widget build(BuildContext context) => _webViewSupported
      ? const _WebChangelogPage()
      : const _NativeChangelogPage();
}

/// 官网更新日志页的地址。
const _releasesPageUrl =
    'https://foxsensei001.github.io/LoveIwara/releases.html';

class _WebChangelogPage extends StatefulWidget {
  const _WebChangelogPage();

  @override
  State<_WebChangelogPage> createState() => _WebChangelogPageState();
}

class _WebChangelogPageState extends State<_WebChangelogPage> {
  InAppWebViewController? _webController;
  double _progress = 0;
  bool _failed = false;

  /// 网站的语言码（tw＝繁中，其余是 ISO 两位码）。与应用的 12 种语言一一对应。
  static String _siteLang(Locale locale) {
    const supported = {
      'zh', 'en', 'ja', 'ko', 'de', 'es', 'fr', 'id', 'ru', 'th', 'vi', //
    };
    final code = locale.languageCode.toLowerCase();
    if (code == 'zh') {
      final hant =
          locale.scriptCode == 'Hant' ||
          const {'TW', 'HK', 'MO'}.contains(locale.countryCode);
      return hant ? 'tw' : 'zh';
    }
    return supported.contains(code) ? code : 'en';
  }

  /// 页面脚本跑之前先注入：语言 / 深浅色写进网站自己认的 localStorage 键
  /// （页首那段脚本一上来就读 `li-lang` / `li-theme`），再藏掉网站自己的
  /// 顶栏、页脚和大标题——应用里已经有标题栏了，两层标题是重复的。
  ///
  /// ⛔ 背景改透明：网站的底色和应用主题不是同一个色值，不透明的话这一页
  /// 会是一块颜色略不一样的方块。
  String _bootstrapScript({
    required String lang,
    required bool dark,
    required double bottomInset,
  }) {
    final css = [
      'header.top, footer, .rn-hero .badge-link, .rn-hero h1, .rn-hero .lead { display: none !important; }',
      ':root { --hdr: 0px !important; }',
      'html, body { background: transparent !important; }',
      '.rn-hero { padding-top: 4px !important; }',
      '.rn-block { padding-top: 12px !important; }',
      'body { padding-bottom: ${bottomInset.round() + 16}px !important; }',
    ].join('\n');
    return '''
try { localStorage.setItem('li-lang', '$lang'); localStorage.setItem('li-theme', '${dark ? 'dark' : 'light'}'); } catch (e) {}
(function () {
  var s = document.createElement('style');
  s.textContent = ${_jsString(css)};
  (document.head || document.documentElement).appendChild(s);
})();
''';
  }

  /// JSON 字符串字面量本身就是合法的 JS 字符串字面量，转义交给它。
  static String _jsString(String s) => jsonEncode(s);

  /// 只有这一页自己（含页内锚点）留在 WebView 里；GitHub、issue、官网首页
  /// 这些外链交给系统浏览器——在一个设置子页里逛别的网站，返回键就乱了。
  static bool _isSamePage(WebUri? uri) {
    if (uri == null) return true;
    final target = Uri.parse(_releasesPageUrl);
    return uri.scheme == 'about' ||
        (uri.host == target.host && uri.path == target.path);
  }

  Future<void> _openExternally([Uri? uri]) => launchUrl(
    uri ?? Uri.parse(_releasesPageUrl),
    mode: LaunchMode.externalApplication,
  );

  void _retry() {
    setState(() {
      _failed = false;
      _progress = 0;
    });
    _webController?.reload();
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final bottomInset = computeBottomSafeInset(MediaQuery.of(context));
    final script = _bootstrapScript(
      lang: _siteLang(Localizations.localeOf(context)),
      dark: theme.brightness == Brightness.dark,
      bottomInset: bottomInset,
    );

    return GlassSettingsScaffold(
      title: t.settings.historyUpdateLogs,
      actions: [
        GlassIconButton(
          standalone: true,
          icon: const Icon(Icons.open_in_new_rounded),
          tooltip: t.videoDetail.openInBrowser,
          onPressed: _openExternally,
        ),
      ],
      slivers: [
        SliverFillRemaining(
          hasScrollBody: true,
          child: Stack(
            children: [
              InAppWebView(
                initialUrlRequest: URLRequest(url: WebUri(_releasesPageUrl)),
                initialUserScripts: UnmodifiableListView([
                  UserScript(
                    source: script,
                    injectionTime: UserScriptInjectionTime.AT_DOCUMENT_START,
                  ),
                ]),
                initialSettings: InAppWebViewSettings(
                  transparentBackground: true,
                  useShouldOverrideUrlLoading: true,
                  supportZoom: false,
                ),
                // 外层是 CustomScrollView：不抢先拿下手势，竖向拖动会被外层吞掉。
                gestureRecognizers: {
                  Factory<OneSequenceGestureRecognizer>(
                    () => EagerGestureRecognizer(),
                  ),
                },
                onWebViewCreated: (c) => _webController = c,
                shouldOverrideUrlLoading: (controller, action) async {
                  final uri = action.request.url;
                  if (_isSamePage(uri)) return NavigationActionPolicy.ALLOW;
                  if (uri != null) unawaited(_openExternally(uri));
                  return NavigationActionPolicy.CANCEL;
                },
                onProgressChanged: (_, p) {
                  if (mounted) setState(() => _progress = p / 100);
                },
                onReceivedError: (_, request, error) {
                  if (request.isForMainFrame ?? true) {
                    if (mounted) setState(() => _failed = true);
                  }
                },
                onReceivedHttpError: (_, request, response) {
                  if ((request.isForMainFrame ?? true) &&
                      (response.statusCode ?? 0) >= 400) {
                    if (mounted) setState(() => _failed = true);
                  }
                },
              ),
              // 顶部细进度条：加载完淡出，出现与消失都有过渡。
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: AnimatedOpacity(
                  opacity: _progress < 1 && !_failed ? 1 : 0,
                  duration: const Duration(milliseconds: 220),
                  child: LinearProgressIndicator(
                    value: _progress > 0 ? _progress : null,
                    minHeight: 2,
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ),
              Positioned.fill(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _failed
                      ? ColoredBox(
                          key: const ValueKey('failed'),
                          color: theme.scaffoldBackgroundColor,
                          child: Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(t.errors.failedToFetchData),
                                const SizedBox(height: 16),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GlassTextActionButton(
                                      label: t.videoDetail.openInBrowser,
                                      onPressed: _openExternally,
                                    ),
                                    const SizedBox(width: 8),
                                    GlassTextActionButton(
                                      label: t.common.retry,
                                      emphasized: true,
                                      onPressed: _retry,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      : const SizedBox.shrink(key: ValueKey('ok')),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 原生列表（Linux 用）：直接解析 `update_logs.yaml`。
///
/// 玻璃化：GlassSettingsScaffold 骨架 + 每个版本一张 [GlassExpansionCard]
/// （替代裸 Scaffold/AppBar/ExpansionTile）。
class _NativeChangelogPage extends StatefulWidget {
  const _NativeChangelogPage();

  @override
  State<_NativeChangelogPage> createState() => _NativeChangelogPageState();
}

class _NativeChangelogPageState extends State<_NativeChangelogPage> {
  final VersionService _versionService = Get.find();
  bool _isLoading = true;
  List<UpdateInfo> _updateLogs = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadUpdateLogs();
  }

  Future<void> _loadUpdateLogs() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      List<UpdateInfo> logs = await _versionService.fetchAllUpdateLogs();
      setState(() {
        _updateLogs = logs;
      });
    } catch (e) {
      setState(() {
        _error = slang.t.errors.failedToFetchData;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final bottomInset = computeBottomSafeInset(MediaQuery.of(context));
    return GlassSettingsScaffold(
      title: t.settings.historyUpdateLogs,
      // 由「关于」页推入；即使是宽屏双栏，这里也保留返回钮（它不是左栏可选的分区）。
      slivers: [
        if (_isLoading || _error != null || _updateLogs.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _buildPlaceholder(context, t),
          )
        else
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 16 + bottomInset),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    _buildVersionCard(context, t, _updateLogs[index]),
                childCount: _updateLogs.length,
              ),
            ),
          ),
      ],
    );
  }

  /// 加载中 / 出错 / 空态的整屏占位。
  Widget _buildPlaceholder(BuildContext context, slang.Translations t) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_error!),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _loadUpdateLogs,
              child: Text(t.common.retry),
            ),
          ],
        ),
      );
    }
    return Center(child: Text(t.settings.noUpdateLogs));
  }

  Widget _buildVersionCard(
    BuildContext context,
    slang.Translations t,
    UpdateInfo update,
  ) {
    final configService = Get.find<ConfigService>();
    String locale = configService[ConfigKey.APPLICATION_LOCALE] ?? 'en';
    if (locale == 'system') {
      locale = CommonUtils.getDeviceLocale();
    }
    final changes = update.getLocalizedChanges(locale);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassExpansionCard(
        icon: Icons.history,
        title: Text(
          t.settings.versionLabel.replaceAll('{version}', update.version),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          t.settings.releaseDateLabel.replaceAll('{date}', update.date),
        ),
        children: [
          if (changes.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Text(t.settings.noChanges),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final change in changes)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('•  '),
                          Expanded(child: Text(change)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
