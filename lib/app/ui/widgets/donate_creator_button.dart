import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/iwara_page.model.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/services/api_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/ui/widgets/markdown_translation_controller.dart';
import 'package:i_iwara/app/ui/widgets/translation_pill.dart';
import 'package:i_iwara/app/services/user_service.dart';
import 'package:i_iwara/app/ui/widgets/action_icon_button_scaffold.dart';
import 'package:i_iwara/app/ui/widgets/custom_markdown_body_widget.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/split_button_widget.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:url_launcher/url_launcher.dart';

/// 网页端「捐」按钮的出现条件，照抄 iwara 前端 DonateButton：
/// 对方加入了创作者计划（`creatorProgram == true`，名字旁「创作者」徽章同一字段），
/// 且不是自己。
///
/// 网页端没登录也不出现（它要扣钱包）；App 这里点了只是说明 + 去网页端，
/// 没登录照样有用，所以不跟登录挂钩（2026-12-09 用户未登录时一个按钮都看不到）。
bool canDonateTo(User? user) {
  if (user == null || !user.creatorProgram) return false;
  return Get.find<UserService>().currentUser.value?.id != user.id;
}

/// 打赏入口。App 里不能直接打赏（要用站内货币 Wura），点开是说明 + 去网页端。
///
/// [iconOnly] 用作者页按钮组那种图标胶囊；否则是详情页操作栏的 [FilledActionButton]。
class DonateCreatorButton extends StatelessWidget {
  const DonateCreatorButton({
    super.key,
    required this.user,
    this.iconOnly = false,
  });

  final User? user;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // 先读 Rx（Obx 必须有可观察值），再判条件
      final me = Get.find<UserService>().currentUser.value;
      final target = user;
      if (target == null || me?.id == target.id || !canDonateTo(target)) {
        return const SizedBox.shrink();
      }
      final t = slang.t.donate;
      if (iconOnly) {
        return ActionIconButtonScaffold(
          icon: Icons.card_giftcard_rounded,
          tooltip: t.button,
          label: t.button,
          onPressed: () => showDonateInfoSheet(context, target),
        );
      }
      return FilledActionButton(
        icon: Icons.card_giftcard_rounded,
        label: t.button,
        onTap: () => showDonateInfoSheet(context, target),
      );
    });
  }
}

Future<void> showDonateInfoSheet(BuildContext context, User user) {
  return showGlassBottomSheet<void>(
    context: context,
    builder: (_) => _DonateInfoSheet(user: user),
  );
}

class _DonateInfoSheet extends StatefulWidget {
  const _DonateInfoSheet({required this.user});

  final User user;

  @override
  State<_DonateInfoSheet> createState() => _DonateInfoSheetState();
}

class _DonateInfoSheetState extends State<_DonateInfoSheet> {
  bool _wuraOpen = false;
  Future<IwaraPageModel?>? _wuraPage;
  final MarkdownTranslationController _wuraTranslation =
      MarkdownTranslationController();
  late final TapGestureRecognizer _programTap = TapGestureRecognizer()
    ..onTap = () => launchUrl(
      Uri.parse('${CommonConstants.iwaraBaseUrl}/dashboard'),
      mode: LaunchMode.externalApplication,
    );

  @override
  void dispose() {
    _programTap.dispose();
    _wuraTranslation.dispose();
    super.dispose();
  }

  /// 站方只给了英文 / 中文 / 日文三份。实际显示的那份语言 ≠ 翻译目标语言
  /// （比如界面是韩语只能退回英文，或界面中文但翻译目标设成了英文）才给翻译。
  bool _needsTranslation(IwaraPageModel page, String uiLang) {
    final String shown;
    if (uiLang.startsWith('zh') && page.bodyZh.isNotEmpty) {
      shown = 'zh';
    } else if (uiLang.startsWith('ja') && page.bodyJa.isNotEmpty) {
      shown = 'ja';
    } else {
      shown = 'en';
    }
    final target = Get.find<ConfigService>().currentTranslationLanguage
        .toLowerCase();
    return !target.startsWith(shown);
  }

  Uri get _profileUrl => Uri.parse(
    '${CommonConstants.iwaraBaseUrl}/profile/${widget.user.username}',
  );

  void _toggleWura() {
    setState(() {
      _wuraOpen = !_wuraOpen;
      _wuraPage ??= Get.find<ApiService>()
          .fetchPage('wura')
          .then((r) => r.isSuccess ? r.data : null);
    });
  }

  Future<void> _openWeb() async {
    Navigator.of(context).pop();
    await launchUrl(_profileUrl, mode: LaunchMode.externalApplication);
  }

  Widget _step(ColorScheme cs, int n, IconData icon, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$n',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: cs.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Icon(icon, size: 15, color: cs.onSurfaceVariant),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = slang.t.donate;
    final name = widget.user.name;
    final lang = slang.LocaleSettings.currentLocale.languageCode;

    return GlassBottomSheet(
      scrollable: true,
      maxHeightFactor: 0.88,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // 头部：礼物 + 「支持 某某」
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.card_giftcard_rounded,
                  color: Color(0xFFE0A100),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  t.title(name: name),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            t.lead,
            style: TextStyle(fontSize: 14, height: 1.5, color: cs.onSurface),
          ),
          const SizedBox(height: 8),
          _step(
            cs,
            1,
            Icons.confirmation_number_outlined,
            t.step1Title,
            t.step1,
          ),
          _step(
            cs,
            2,
            Icons.account_balance_wallet_outlined,
            t.step2Title,
            t.step2,
          ),
          _step(
            cs,
            3,
            Icons.card_giftcard_rounded,
            t.step3Title,
            t.step3(name: name),
          ),
          const SizedBox(height: 4),
          // 什么是 Wura：站方说明页，展开才拉
          InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: _toggleWura,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  Icon(Icons.help_outline_rounded, size: 18, color: cs.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      t.whatIsWura,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: cs.primary,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _wuraOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(Icons.expand_more_rounded, color: cs.primary),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: !_wuraOpen
                ? const SizedBox(width: double.infinity)
                // 与弹层其余内容同一条左右边距：不另套底色和内边距
                : Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(top: 4, bottom: 8),
                    child: FutureBuilder<IwaraPageModel?>(
                      future: _wuraPage,
                      builder: (context, snap) {
                        if (snap.connectionState != ConnectionState.done) {
                          return const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                          );
                        }
                        final page = snap.data;
                        if (page == null) {
                          return Text(
                            t.loadFailed,
                            style: TextStyle(fontSize: 13, color: cs.error),
                          );
                        }
                        final body = page.localizedBody(lang);
                        final markdown = CustomMarkdownBody(
                          data: body,
                          originalData: body,
                          translationController: _wuraTranslation,
                          padding: EdgeInsets.zero,
                          maxImageHeight: 220,
                        );
                        if (!_needsTranslation(page, lang)) return markdown;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TranslationPill(
                              controller: _wuraTranslation,
                              onTranslate: () => _wuraTranslation.translate(
                                body,
                                originalText: body,
                              ),
                            ),
                            const SizedBox(height: 10),
                            markdown,
                          ],
                        );
                      },
                    ),
                  ),
          ),
          const SizedBox(height: 8),
          // 为什么只有部分作者有这个按钮
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(
                  Icons.info_outline_rounded,
                  size: 16,
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Builder(
                  builder: (context) {
                    // 「创作者计划」做成链接 → 浏览器打开网页端创作者面板
                    const mark = '\u0000';
                    final parts = t.whyOnlySome(program: mark).split(mark);
                    return Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 12.5,
                          height: 1.45,
                          color: cs.onSurfaceVariant,
                        ),
                        children: [
                          TextSpan(text: parts.first),
                          TextSpan(
                            text: t.programName,
                            recognizer: _programTap,
                            mouseCursor: SystemMouseCursors.click,
                            style: TextStyle(
                              color: cs.primary,
                              fontWeight: FontWeight.w600,
                              decoration: TextDecoration.underline,
                              decorationColor: cs.primary.withValues(
                                alpha: 0.5,
                              ),
                            ),
                          ),
                          if (parts.length > 1) TextSpan(text: parts[1]),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: _openWeb,
            icon: const Icon(Icons.open_in_new_rounded, size: 18),
            label: Text(t.openWeb),
          ),
        ],
      ),
    );
  }
}
