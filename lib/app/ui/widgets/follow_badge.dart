import 'package:get/get.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/following_index.dart';
import 'package:i_iwara/app/services/media_state_overrides.dart';
import 'package:i_iwara/app/services/user_preference_service.dart';
import 'package:i_iwara/app/services/user_service.dart';
import 'package:material_ui/material_ui.dart';

/// 头像上「关注 / 特别关注」徽章的作用域（issue #141）。
///
/// 徽章画在 [AvatarWidget] 里，所以评论、卡片、用户列表里的头像都会带上。有两页要收着：
/// - 订阅页：作品全是关注的人发的，对勾只是噪音，只标特别关注（[specialOnly]）；
/// - 作者页：页里到处是这位作者自己，他本人不标（[exceptUserId]），留言板里别人的头像照标。
///
/// 没有这层时全部照标（再受设置里 [ConfigKey.SHOW_FOLLOWING_MARK] 约束）。
class FollowingMarkScope extends InheritedWidget {
  const FollowingMarkScope({
    super.key,
    this.specialOnly = false,
    this.exceptUserId,
    required super.child,
  });

  final bool specialOnly;
  final String? exceptUserId;

  static FollowingMarkScope? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<FollowingMarkScope>();

  @override
  bool updateShouldNotify(FollowingMarkScope oldWidget) =>
      oldWidget.specialOnly != specialOnly ||
      oldWidget.exceptUserId != exceptUserId;
}

enum FollowBadgeKind { following, special }

/// 头像右下角那枚徽章：关注 = 主题色对勾，特别关注 = 琥珀色星星（2026-12-09 用户从六版里选的 A 版）。
///
/// 关注状态：本次运行里亲手关注 / 取关过的以 [MediaStateOverrides] 为准，其余查 [FollowingIndex]
/// （作者页加载到的个人页结果）。⛔ 别读 user 自带的 `following`：列表接口里它一律是 false。
/// 特别关注读本地的 [UserPreferenceService.likedUsers]。
class FollowBadge extends StatelessWidget {
  const FollowBadge({super.key, required this.user, required this.builder});

  final User user;

  /// 拿到这一刻该画哪种徽章（null = 不画）后由调用方摆放：头像要据此挪开在线绿点。
  final Widget Function(BuildContext context, FollowBadgeKind? kind) builder;

  /// 徽章直径：头像的 42%，限制在 12~20 之间，22 的作者行头像上也认得出对勾。
  static double sizeFor(double avatarSize) =>
      (avatarSize * 0.42).clamp(12.0, 20.0);

  @override
  Widget build(BuildContext context) {
    final scope = FollowingMarkScope.of(context);
    if (user.id.isEmpty ||
        scope?.exceptUserId == user.id ||
        !Get.isRegistered<ConfigService>() ||
        !Get.isRegistered<UserPreferenceService>() ||
        !Get.isRegistered<UserService>()) {
      return builder(context, null);
    }
    final config = Get.find<ConfigService>();
    final prefs = Get.find<UserPreferenceService>();
    final users = Get.find<UserService>();
    final specialOnly = scope?.specialOnly ?? false;
    return ListenableBuilder(
      listenable: Listenable.merge([
        MediaStateOverrides.instance.followRevision,
        FollowingIndex.instance.revision,
      ]),
      builder: (context, _) => Obx(() {
        // 响应式值都先读：Obx 必须在首轮就读到响应式值（短路在后面会报 improper use）
        final enabled = config[ConfigKey.SHOW_FOLLOWING_MARK] == true;
        final special = prefs.likedUsers.any((u) => u.id == user.id);
        final me = users.currentUser.value?.id;
        if (!enabled) return builder(context, null);
        if (special) return builder(context, FollowBadgeKind.special);
        if (specialOnly) return builder(context, null);
        final following =
            MediaStateOverrides.instance.followingOf(user.id) ??
            FollowingIndex.instance.has(me, user.id);
        return builder(context, following ? FollowBadgeKind.following : null);
      }),
    );
  }
}

/// 徽章本体：实心圆 + 白色图形，外面一圈页面底色把它和头像分开。
class FollowBadgeDot extends StatelessWidget {
  const FollowBadgeDot({super.key, required this.kind, required this.size});

  final FollowBadgeKind kind;
  final double size;

  static const Color specialColor = Color(0xFFF5A524);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final special = kind == FollowBadgeKind.special;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: special ? specialColor : theme.colorScheme.primary,
        shape: BoxShape.circle,
        border: Border.all(color: theme.scaffoldBackgroundColor, width: 2),
      ),
      alignment: Alignment.center,
      child: Icon(
        special ? Icons.star_rounded : Icons.check_rounded,
        size: size * 0.66,
        color: Colors.white,
      ),
    );
  }
}
