import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/default_tag_blacklist_reminder.dart';
import 'package:i_iwara/app/services/user_service.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_alert_dialog.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// iwara 账号设置里的「隐藏敏感内容」（`user.hideSensitive`）默认是开着的：
/// 所有带敏感标签的视频 / 图片都会被服务端从搜索和列表里滤掉，和标签黑名单
/// 是两回事——把 loli 之类从黑名单里删了，开着它照样搜不到。很多用户不知道。
///
/// 与 [DefaultTagBlacklistReminder] 同一套规则：已登录 + 该用户名没被提醒过 +
/// 开关开着时弹一次（弹出即记下，怎么关都只提醒一次），可以当场关掉，或去
/// 标签黑名单页（顶部有同一个开关和说明）。触发点也相同：手动登录成功后、
/// 启动静默刷新资料后。
class HideSensitiveReminder {
  HideSensitiveReminder._();

  static const String _tag = 'HideSensitiveReminder';

  /// 本次运行内已处理过的用户名（登录 / 启动两条路径并发时只弹一次）；
  /// 跨会话的「只提醒一次」由 [ConfigKey.HIDE_SENSITIVE_REMINDER_SEEN_USERS] 保证。
  static final Set<String> _handledUsernames = <String>{};

  /// 先跑默认黑名单提醒，再跑本提醒：两张弹窗排队，不叠在一起。
  /// 用户在黑名单提醒里选了「去管理」时不再弹本提醒（黑名单页顶部就是这个开关），
  /// 也不记为已提醒，下次启动再说。
  ///
  /// 登录与启动静默刷新两条路径可能并发：第二路若照常往下走，黑名单那张因为
  /// 「本次已处理」直接返回 false，第二路就会立刻弹出本提醒、叠在第一路的
  /// 黑名单弹窗上，「选了去管理就不弹」也拦不住。所以按用户名整段串行：
  /// 第一路在途时第二路直接让开。
  static Future<void> runAccountFilterReminders({
    List<Tag>? blacklist,
    bool? hideSensitive,
  }) async {
    String? username;
    try {
      username = Get.find<UserService>().currentUser.value?.username;
    } catch (_) {
      username = null;
    }
    if (username == null || username.isEmpty) return;
    if (!_inFlightUsernames.add(username)) return;
    try {
      final wentToManage = await DefaultTagBlacklistReminder.checkAndRemind(
        blacklist: blacklist,
      );
      if (wentToManage) return;
      await checkAndRemind(hideSensitive: hideSensitive);
    } finally {
      _inFlightUsernames.remove(username);
    }
  }

  /// [runAccountFilterReminders] 正在跑的用户名（见上）。
  static final Set<String> _inFlightUsernames = <String>{};

  /// [hideSensitive] 为 null 时读 [UserService.currentUser]（登录 / 静默刷新都已写好）。
  static Future<void> checkAndRemind({bool? hideSensitive}) async {
    try {
      final userService = Get.find<UserService>();
      final user = userService.currentUser.value;
      final username = user?.username;
      if (user == null || username == null || username.isEmpty) return;
      if (_handledUsernames.contains(username)) return;

      final configService = Get.find<ConfigService>();
      final seenUsers = List<String>.from(
        configService[ConfigKey.HIDE_SENSITIVE_REMINDER_SEEN_USERS] as List? ??
            const [],
      );
      if (seenUsers.contains(username)) {
        _handledUsernames.add(username);
        return;
      }
      _handledUsernames.add(username);

      if (!(hideSensitive ?? user.hideSensitive)) return;

      seenUsers.add(username);
      await configService.setSetting(
        ConfigKey.HIDE_SENSITIVE_REMINDER_SEEN_USERS,
        seenUsers,
      );

      await showAppDialog(
        const _HideSensitiveReminderDialog(),
        barrierDismissible: false,
      );
    } catch (e, s) {
      LogUtils.e('隐藏敏感内容提醒检查失败', tag: _tag, error: e, stackTrace: s);
    }
  }
}

class _HideSensitiveReminderDialog extends StatefulWidget {
  const _HideSensitiveReminderDialog();

  @override
  State<_HideSensitiveReminderDialog> createState() =>
      _HideSensitiveReminderDialogState();
}

class _HideSensitiveReminderDialogState
    extends State<_HideSensitiveReminderDialog> {
  bool _busy = false;

  Future<void> _turnOff() async {
    setState(() => _busy = true);
    final result = await Get.find<UserService>().setHideSensitive(false);
    if (!mounted) return;
    if (result.isSuccess) {
      AppService.tryPop();
      showAppToast(
        t.hideSensitiveReminder.turnedOff,
        type: AppToastType.success,
      );
    } else {
      setState(() => _busy = false);
      showAppToast(
        t.hideSensitiveReminder.updateFailed(error: result.message),
        type: AppToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GlassAlertDialog(
      title: t.hideSensitiveReminder.reminderTitle,
      scrollable: true,
      content: Text(t.hideSensitiveReminder.reminderContent),
      actions: [
        GlassDialogAction(
          label: t.hideSensitiveReminder.keepOn,
          emphasized: false,
          onPressed: _busy ? null : () => AppService.tryPop(),
        ),
        GlassDialogAction(
          label: t.hideSensitiveReminder.goSettings,
          emphasized: false,
          onPressed: _busy
              ? null
              : () {
                  AppService.tryPop();
                  NaviService.navigateToTagBlacklistPage();
                },
        ),
        GlassDialogAction(
          label: t.hideSensitiveReminder.turnOff,
          loading: _busy,
          onPressed: _busy ? null : _turnOff,
        ),
      ],
    );
  }
}
