import 'package:flutter/foundation.dart';

/// 已知的「我关注了谁」，给头像上的关注徽章用（见 FollowBadge）。
///
/// ⛔ 不能用列表接口里 user 自带的 `following`：作品列表（订阅动态、热门、按作者查）里它一律是
/// false，哪怕是关注的人；只有 `/profile/<用户名>` 给的是对的（2026-12-09 在真实账号上实测）。
///
/// 不主动拉关注列表（2026-12-09 用户决定）：只记作者页加载到的个人页结果。本次运行里亲手关注 / 取关的
/// 由 MediaStateOverrides 记，徽章先看它。所以对勾只出现在「这次打开过作者页」或「亲手关注过」的人身上。
/// 只存在内存里，按账号区分，换账号作废。
class FollowingIndex {
  FollowingIndex._();
  static final FollowingIndex instance = FollowingIndex._();

  /// 集合变了就 +1，徽章订阅它重画。
  final ValueNotifier<int> revision = ValueNotifier<int>(0);

  final Set<String> _ids = {};
  String? _owner;

  /// [userId] 是不是 [me] 已知关注的人。
  bool has(String? me, String userId) =>
      me != null && me == _owner && _ids.contains(userId);

  /// 个人页接口返回的结果（`following` 在那里是准的）。[me] 为空（未登录或匿名读到的）不记。
  void record(String? me, String userId, bool following) {
    if (me == null || me.isEmpty || userId.isEmpty) return;
    if (_owner != me) {
      _owner = me;
      _ids.clear();
    }
    final changed = following ? _ids.add(userId) : _ids.remove(userId);
    if (changed) revision.value++;
  }
}
