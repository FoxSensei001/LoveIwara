import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/user_service.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/glass_setting_tiles.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/i18n/strings.g.dart';

/// 账号「隐藏敏感内容」开关（与 iwara 网站设置页同一个账号字段 `hideSensitive`）。
///
/// 开着时，服务端会把所有带敏感标签的视频 / 图片从搜索和列表里滤掉，和标签
/// 黑名单是两回事——很多用户把 loli 之类从黑名单里删了，仍然搜不到，就是它。
/// 标签黑名单页和个人资料页共用这一行：状态读 [UserService.currentUser]，
/// 拨动后立刻写回账号（乐观更新，失败回滚并提示）。
class HideSensitiveSwitchTile extends StatelessWidget {
  const HideSensitiveSwitchTile({super.key});

  static Future<void> toggle(bool value) async {
    final result = await Get.find<UserService>().setHideSensitive(value);
    if (result.isSuccess) {
      showAppToast(
        value
            ? t.hideSensitiveReminder.turnedOn
            : t.hideSensitiveReminder.turnedOff,
        type: AppToastType.success,
      );
    } else {
      showAppToast(
        t.hideSensitiveReminder.updateFailed(error: result.message),
        type: AppToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final userService = Get.find<UserService>();
    return Obx(() {
      final user = userService.currentUser.value;
      return GlassSwitchItem(
        icon: Icons.visibility_off_outlined,
        title: Text(t.personalProfile.hideSensitiveContent),
        subtitle: Text(t.hideSensitiveReminder.desc),
        value: user?.hideSensitive ?? false,
        busy: userService.hideSensitiveUpdating.value,
        onChanged: user == null ? null : toggle,
      );
    });
  }
}
