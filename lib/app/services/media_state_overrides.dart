import 'package:flutter/foundation.dart';
import 'package:i_iwara/app/models/user.model.dart';

/// 本次运行里用户亲手改过的「会变的状态」：视频 / 图库的点赞、作者的关注。
///
/// # 为什么要有它
///
/// 列表、浏览历史、本地收藏手里拿的都是**某一刻的数据快照**。用户在别处点了赞
/// 或关注了作者，这些快照不会自己变；卡片自己记的那份覆盖又只活在卡片的 State
/// 里——列表不保活，卡片滑出屏幕再滑回来就重建，覆盖跟着丢，又显示旧状态。
///
/// 这里收口：点赞 / 关注的**接口方法成功后**写进来（`VideoService`、
/// `GalleryService`、`UserService`），所有显示这些状态的地方先读这里、读不到
/// 再用自己手里的数据。新加的列表只要用同一套卡片 / 作者行，就自动跟上。
///
/// 只存在内存里、只记本次运行亲手做过的改动：重启之后各页面重新从接口拿数据，
/// 那时的数据本来就是新的。
class MediaStateOverrides {
  MediaStateOverrides._();

  static final MediaStateOverrides instance = MediaStateOverrides._();

  final Map<String, bool> _liked = {};
  final Map<String, bool> _following = {};

  /// 点赞表变了就 +1。卡片订阅它，收到后自己比一下要不要重画。
  final ValueNotifier<int> likeRevision = ValueNotifier<int>(0);

  /// 关注表变了就 +1。作者行订阅它。和点赞分开，点个赞不必惊动所有作者行。
  final ValueNotifier<int> followRevision = ValueNotifier<int>(0);

  static String _key(MediaStateKind kind, String id) => '${kind.name}:$id';

  /// 这条媒体在本次运行里被改成的点赞状态；没改过返回 null。
  bool? likedOf(MediaStateKind kind, String id) => _liked[_key(kind, id)];

  void setLiked(MediaStateKind kind, String id, bool liked) {
    if (id.isEmpty) return;
    final key = _key(kind, id);
    if (_liked[key] == liked) return;
    _liked[key] = liked;
    likeRevision.value++;
  }

  /// 这位作者在本次运行里被改成的关注状态；没改过返回 null。
  bool? followingOf(String? userId) =>
      userId == null || userId.isEmpty ? null : _following[userId];

  /// 把全局关注覆盖套到一份 user 快照上；没覆盖或已一致就原样返回同一个对象。
  ///
  /// 取关时连好友一起清掉——与关注钮自己点「取消关注」的规则一致（站点上
  /// 好友以互相关注为前提）。
  User applyFollow(User user) {
    final following = followingOf(user.id);
    if (following == null || following == user.following) return user;
    return following
        ? user.copyWith(following: true)
        : user.copyWith(following: false, friend: false);
  }

  void setFollowing(String userId, bool following) {
    if (userId.isEmpty) return;
    if (_following[userId] == following) return;
    _following[userId] = following;
    followRevision.value++;
  }

  /// 显示用的赞数：快照里的点赞状态和覆盖不一致时，按覆盖把赞数挪一格。
  ///
  /// 快照已经是新的（和覆盖一致）就原样返回，不会重复加减。
  static int adjustLikeCount({
    required int baseCount,
    required bool baseLiked,
    required bool liked,
  }) {
    if (liked == baseLiked) return baseCount;
    final next = baseCount + (liked ? 1 : -1);
    return next < 0 ? 0 : next;
  }

  /// 掉回未登录时由 `AuthService` 调用：这些都是上一个账号的状态。
  void clear() {
    if (_liked.isNotEmpty) {
      _liked.clear();
      likeRevision.value++;
    }
    if (_following.isNotEmpty) {
      _following.clear();
      followRevision.value++;
    }
  }

  @visibleForTesting
  void resetForTest() {
    _liked.clear();
    _following.clear();
  }
}

enum MediaStateKind { video, image }
