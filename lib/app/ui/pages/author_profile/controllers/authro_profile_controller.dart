import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/signature_service.dart';
import 'package:i_iwara/utils/rx_ever.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:i_iwara/utils/logger_utils.dart';

import '../../../../../common/constants.dart';
import '../../../../models/api_request_access.model.dart';
import '../../../../models/api_result.model.dart';
import '../../../../models/user.model.dart';
import '../../../../services/api_service.dart';
import '../../../../services/following_index.dart';
import '../../../../services/user_service.dart';
import '../../comment/controllers/comment_controller.dart';

class AuthorProfileController extends GetxController {
  final String username;
  final User? initialUser;
  final ApiService _apiService = Get.find();
  final UserService _userService = Get.find();
  late CommentController commentController;

  final RxBool isProfileLoading = RxBool(true);
  final Rxn<Widget> errorWidget = Rxn<Widget>();
  final Rxn<String> authorDescription = Rxn<String>();
  final Rxn<String> headerBackgroundUrl = Rxn<String>();
  final Rxn<User> author = Rxn<User>();
  final RxInt followingCounts = 0.obs;
  final RxInt followerCounts = 0.obs;
  final RxBool isDescriptionExpanded = false.obs;

  // 添加关系状态
  final RxBool isFriendRequestPending = false.obs;
  final RxBool isCommentSheetVisible = false.obs;
  Worker? worker;

  AuthorProfileController({required this.username, this.initialUser});

  void _bindCommentController(String authorId) {
    if (Get.isRegistered<CommentController>(tag: authorId)) {
      commentController = Get.find<CommentController>(tag: authorId);
    } else {
      commentController = Get.put(
        CommentController(id: authorId, type: CommentType.profile),
        tag: authorId,
      );
    }
    // 小尾巴的上下文：作者页上没有「作品」，只有这个人——`{author}` 指的就是
    // 留言板的主人。重新绑定时也要重挂，那条闭包认的是当前这位作者。
    commentController.signatureContextBuilder = () =>
        SignatureContext(author: author.value?.name);
  }

  @override
  void onInit() {
    super.onInit();
    _applyInitialUserIfNeeded();

    initFetch();

    worker = rxEver(_userService.currentUser, (user) {
      if (user != null) {
        fetchRelationshipStatus();
      }
    });
  }

  @override
  void onClose() {
    if (author.value != null) {
      Get.delete<CommentController>(tag: author.value!.id);
    }
    worker?.dispose();
    super.onClose();
  }

  Future<void> initFetch() async {
    await fetchAuthorDescription();
    fetchFollowingCounts();
    fetchFollowerCounts();
    fetchRelationshipStatus(); // 获取关系状态
  }

  void _applyInitialUserIfNeeded() {
    final preset = initialUser;
    if (preset == null) return;
    final presetId = preset.id.trim();
    if (presetId.isEmpty || presetId.toLowerCase() == 'unknown') return;

    author.value = preset;
    authorDescription.value = preset.description;
    if (preset.header != null) {
      headerBackgroundUrl.value = preset.header!.headerUrl;
    }
    _bindCommentController(presetId);
  }

  /// 抓取作者详情
  Future<void> fetchAuthorDescription() async {
    try {
      // 双态公开读：登录带 token 拿 following 等增强，刷新中短等后匿名拿公开内容(#6)。
      final authorData = await _apiService.get(
        ApiConstants.userProfile(username),
        requestAccess: ApiRequestAccess.optionalAuthShortWait,
      );
      author.value = User.fromJson(authorData.data['user']);
      // 个人页接口给的 following 是准的（列表接口的一律是 false）：记下来给头像的关注徽章用。
      // 只记 true：匿名兜底读到的 following 也是 false，不能拿来抹掉已知的关注
      if (author.value!.following) {
        FollowingIndex.instance.record(
          _userService.currentUser.value?.id,
          author.value!.id,
          true,
        );
      }
      _bindCommentController(author.value!.id);
      authorDescription.value = authorData.data['body'];
      var header = authorData.data['header'];
      headerBackgroundUrl.value = CommonConstants.userProfileHeaderUrl(
        header?['id'],
      );
      // LogUtils.d('获取的用户信息: $authorData', 'AuthorProfileController');
    } catch (e) {
      LogUtils.e('抓取作者详情失败', tag: 'AuthorProfileController', error: e);
      errorWidget.value = Center(child: Text(t.errors.errorWhileFetching));
    } finally {
      isProfileLoading.value = false;
    }
  }

  /// 抓取作者粉丝数
  Future<void> fetchFollowerCounts() async {
    if (author.value == null) {
      return;
    }
    String userId = author.value!.id;
    try {
      final followerData = await _apiService.get(
        '${ApiConstants.userFollowers(userId)}?limit=1',
      );
      followerCounts.value = followerData.data['count'];
      LogUtils.d(
        '粉丝数: ${followerData.data['count']}',
        'AuthorProfileController',
      );
    } catch (e) {
      LogUtils.e('抓取作者粉丝数失败', tag: 'AuthorProfileController', error: e);
    }
  }

  /// 抓取作者关注数
  Future<void> fetchFollowingCounts() async {
    if (author.value == null) {
      return;
    }
    String userId = author.value!.id;
    try {
      final followingData = await _apiService.get(
        '${ApiConstants.userFollowing(userId)}?limit=1',
      );
      followingCounts.value = followingData.data['count'];
      LogUtils.d(
        '关注数: ${followingData.data['count']}',
        'AuthorProfileController',
      );
    } catch (e) {
      LogUtils.e('抓取作者关注数失败', tag: 'AuthorProfileController', error: e);
    }
  }

  /// 获取当前用户与作者的关系状态
  /// status: pending, friends, none
  Future<void> fetchRelationshipStatus() async {
    if (author.value == null || !_userService.isAuthenticated) {
      return;
    }

    String userId = author.value!.id;
    try {
      final response = await _apiService.get(
        ApiConstants.userRelationshipStatus(userId),
      );
      isFriendRequestPending.value = response.data['status'] == 'pending';
    } catch (e) {
      LogUtils.e('获取关系状态失败', tag: 'AuthorProfileController', error: e);
    }
  }

  /// 关注作者
  Future<void> followAuthor() async {
    if (author.value == null) return;
    String userId = author.value!.id;
    try {
      ApiResult res = await _userService.followUser(userId);
      if (!res.isSuccess) {
        showAppToast(
          res.message,
          type: AppToastType.error,
          position: AppToastPosition.bottom,
        );
        return;
      }
      final authorData = await _apiService.get(
        ApiConstants.userProfile(username),
      );
      author.value = User.fromJson(authorData.data['user']);
      followingCounts.value += 1;
    } finally {
      // 移除 isFollowLoading
    }
  }

  /// 取消关注作者
  Future<void> unfollowAuthor() async {
    if (author.value == null) return;
    String userId = author.value!.id;
    try {
      ApiResult res = await _userService.unfollowUser(userId);
      if (!res.isSuccess) {
        showAppToast(
          res.message,
          type: AppToastType.error,
          position: AppToastPosition.bottom,
        );
        return;
      }
      // 刷新页面
      final authorData = await _apiService.get(
        ApiConstants.userProfile(username),
      );
      author.value = User.fromJson(authorData.data['user']);
      followingCounts.value -= 1;
    } finally {
      // 移除 isFollowLoading
    }
  }
}
