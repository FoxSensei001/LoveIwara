import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/dto/profile_user_dto.dart';
import 'package:i_iwara/app/models/dto/user_request_dto.dart';
import 'package:i_iwara/app/models/page_data.model.dart';
import 'package:i_iwara/app/models/api_request_access.model.dart';
import 'package:i_iwara/app/models/user_notification_count.model.dart';
import 'package:i_iwara/i18n/strings.g.dart';

import '../../common/constants.dart';
import '../../utils/logger_utils.dart';
import '../models/user_avatar.model.dart';
import '../models/user_notifications.model.dart';
import '../models/api_result.model.dart';
import '../models/user.model.dart';
import '../models/tag.model.dart';
import 'hide_sensitive_reminder.dart';
import 'login_service.dart';
import 'media_state_overrides.dart';
import 'api_service.dart';
import 'auth_service.dart';
import 'storage_service.dart';
import 'upload_service.dart';

class UserService extends GetxService {
  final AuthService _authService = Get.find<AuthService>();
  final ApiService _apiService = Get.find<ApiService>();
  final StorageService _storage = StorageService();

  final String _tag = '[UserService]';

  bool _isReady = false;
  bool _pendingBackgroundRefresh = false;
  bool _pendingNotificationRefresh = false;

  Rxn<User> currentUser = Rxn<User>();
  RxInt notificationCount = RxInt(0);
  RxInt friendRequestsCount = RxInt(0);
  RxInt messagesCount = RxInt(0);
  Timer? _notificationTimer;
  Future<void>? _notificationRefreshInFlight;

  // 操作锁，确保资料更新和获取串行执行
  Future<void>? _operationLock;

  // 认证状态监听
  StreamSubscription<bool>? _authStateSubscription;
  StreamSubscription<AuthSessionState>? _sessionStateSubscription;

  // 本次会话里 /user 是否拉成功过。断网启动时只显示了缓存（或什么都没有），
  // 网络恢复、会话收敛回 authenticated 时据此补拉一次。
  bool _profileFreshThisSession = false;
  bool _profileRefreshInFlight = false;
  DateTime? _lastReachableProfileRetryAt;

  // 「网络通了」信号每个响应都会来一次；/user 自己失败的回包也算，
  // 不限流就会一个失败响应接一个重拉。
  static const Duration _reachableProfileRetryCooldown = Duration(seconds: 30);

  /// AuthService 转来的「收到了 HTTP 响应」信号：资料本次会话还没拉成就补拉。
  void onNetworkReachable() {
    // isLogining：fetchUserProfile 正在拉，这个信号多半就是它自己的响应。
    if (_profileFreshThisSession ||
        _profileRefreshInFlight ||
        isLogining.value ||
        !_isReady) {
      return;
    }
    if (!_authService.isAuthenticated || !_authService.hasRefreshToken) return;
    final last = _lastReachableProfileRetryAt;
    final now = DateTime.now();
    if (last != null && now.difference(last) < _reachableProfileRetryCooldown) {
      return;
    }
    _lastReachableProfileRetryAt = now;
    LogUtils.d('$_tag 网络已恢复，补拉本次会话还没拉成的用户资料');
    _refreshUserDataInBackground();
  }

  // 缓存相关
  User? _cachedUser;
  DateTime? _lastUserDataUpdate;
  // 用户数据缓存有效期应该与 refresh_token 有效期保持一致（30天）
  // 但考虑到数据新鲜度，设置为7天比较合理
  static const Duration _cacheValidDuration = Duration(days: 7);

  /// 资料是否已加载（仅用于头像/资料展示，不代表登录态）。
  bool get hasLoadedProfile => currentUser.value != null;

  RxBool isLogining = RxBool(false);

  // 登录态权威源：基于 token（委托 AuthService.sessionState）。
  bool get isAuthenticated => _authService.isAuthenticated;

  String get userAvatar =>
      currentUser.value?.avatar?.avatarUrl ?? CommonConstants.defaultAvatarUrl;

  /// 封装加锁的操作
  Future<T> _performLockedOperation<T>(Future<T> Function() operation) async {
    final previousLock = _operationLock;
    final completer = Completer<void>();
    _operationLock = completer.future;
    try {
      await previousLock;
      return await operation();
    } finally {
      completer.complete();
    }
  }

  // 开始通知计数定时任务
  void startNotificationTimer() {
    if (_notificationTimer == null) {
      _notificationTimer = Timer.periodic(const Duration(minutes: 15), (
        timer,
      ) async {
        if (_authService.isAuthenticated) {
          await refreshNotificationCount();
        }
      });
      // 立即执行一次
      if (_authService.isAuthenticated) {
        if (_isReady) {
          Future.delayed(const Duration(milliseconds: 800), () {
            if (_authService.isAuthenticated) {
              refreshNotificationCount();
            }
          });
        } else {
          _pendingNotificationRefresh = true;
        }
      }
    }
  }

  // 停止通知计数定时任务
  void stopNotificationTimer() {
    _notificationTimer?.cancel();
    _notificationTimer = null;
    _notificationRefreshInFlight = null;
  }

  void clearAllNotificationCounts() {
    stopNotificationTimer();
    notificationCount.value = 0;
    friendRequestsCount.value = 0;
    messagesCount.value = 0;
  }

  // 获取通知计数
  Future<void> refreshNotificationCount() async {
    if (!_authService.isAuthenticated) {
      return;
    }

    final existingRefresh = _notificationRefreshInFlight;
    if (existingRefresh != null) {
      return existingRefresh;
    }

    late final Future<void> refreshFuture;
    refreshFuture = () async {
      try {
        final result = await fetchUserNotificationCount();
        if (result.data != null) {
          notificationCount.value = result.data?.notifications ?? 0;
          friendRequestsCount.value = result.data?.friendRequests ?? 0;
          messagesCount.value = result.data?.messages ?? 0;
        }
      } catch (e) {
        LogUtils.e('获取通知计数失败', tag: _tag, error: e);
      } finally {
        if (identical(_notificationRefreshInFlight, refreshFuture)) {
          _notificationRefreshInFlight = null;
        }
      }
    }();

    _notificationRefreshInFlight = refreshFuture;
    return refreshFuture;
  }

  @override
  void onClose() {
    stopNotificationTimer();
    _authStateSubscription?.cancel();
    _sessionStateSubscription?.cancel();
    super.onClose();
  }

  UserService() {
    LogUtils.d('$_tag 初始化用户服务');

    // 监听认证状态变化
    _setupAuthStateListener();

    // bool 流在 degradedOffline → authenticated 时不变（都是 true），上面的
    // 监听收不到「网络恢复、token 补刷成功」，得看会话状态本身。
    _sessionStateSubscription = _authService.sessionState.listen((state) {
      if (state == AuthSessionState.authenticated &&
          !_profileFreshThisSession &&
          _authService.hasRefreshToken) {
        LogUtils.d('$_tag 会话恢复为已认证，补拉本次会话还没拉成的用户资料');
        _refreshUserDataInBackground();
      }
    });

    // 如果当前已经认证，初始化用户数据
    if (_authService.isAuthenticated) {
      _initializeUserData();
    }
  }

  /// 标记 App UI 已就绪（首帧渲染完成），允许后台网络刷新。
  void markReady() {
    if (_isReady) return;
    _isReady = true;

    if (_pendingBackgroundRefresh) {
      _pendingBackgroundRefresh = false;
      _refreshUserDataInBackground();
    }
    if (_pendingNotificationRefresh) {
      _pendingNotificationRefresh = false;
      refreshNotificationCount();
    }
  }

  // 设置认证状态监听器
  void _setupAuthStateListener() {
    _authStateSubscription = _authService.authStateStream.listen((
      isAuthenticated,
    ) {
      LogUtils.d('$_tag 认证状态变化: $isAuthenticated');

      if (isAuthenticated) {
        // 用户已认证，初始化用户数据
        _initializeUserData();
      } else {
        // 用户未认证，清理数据
        _clearUserData();
      }
    });
  }

  // 初始化用户数据
  void _initializeUserData() {
    // 以 refresh token 为准：access token 可能仍在刷新中重建，
    // /user 请求会在 ApiService 层等待刷新完成(#4)。
    if (_authService.hasRefreshToken) {
      try {
        LogUtils.d('$_tag 存在有效TOKEN，尝试加载用户数据');
        // 先尝试加载缓存的用户数据
        _loadCachedUserData();
        // 后台异步刷新用户数据
        _refreshUserDataInBackground();
      } catch (e) {
        LogUtils.e('$_tag 初始化用户失败', error: e);
        // 错误处理已经在 AuthService 中统一处理
      }
    } else {
      LogUtils.d('$_tag 未登录');
    }
  }

  // 清理用户数据
  void _clearUserData() {
    _profileFreshThisSession = false;
    _lastReachableProfileRetryAt = null;
    currentUser.value = null;
    _cachedUser = null;
    _lastUserDataUpdate = null;
    clearAllNotificationCounts();
    stopNotificationTimer();

    LogUtils.d('$_tag 用户数据已清理');
  }

  /// 重新登录/切号时调用：清空旧账号的内存资料与计数，
  /// 等待调用方随后 fetchUserProfile 加载新账号(A5)。
  /// 不动持久缓存（其已按 token subject 绑定，会在加载时自动校验丢弃）。
  void beginReauth() {
    _profileFreshThisSession = false;
    _lastReachableProfileRetryAt = null;
    currentUser.value = null;
    _cachedUser = null;
    _lastUserDataUpdate = null;
    clearAllNotificationCounts();
    LogUtils.d('$_tag 切号/重登：已清空旧账号内存资料');
  }

  // 抓取用户资料。返回是否成功，便于调用方(如登录页)据此决定提示文案(#3)。
  Future<bool> fetchUserProfile() async {
    return _performLockedOperation(() async {
      try {
        isLogining.value = true;
        LogUtils.d('$_tag 开始抓取用户资料');
        final response = await _apiService.get<Map<String, dynamic>>(
          '/user',
          requestAccess: ApiRequestAccess.authRequired,
          maxNetworkRetries: 0,
        );
        LogUtils.d('$_tag 获取到用户资料响应');

        final data = response.data!;
        var user = User.fromJson(data['user']);

        // Extract description and header from profile
        if (data['profile'] != null) {
          if (data['profile']['body'] != null) {
            user = user.copyWith(description: data['profile']['body']);
          }
          if (data['profile']['header'] != null) {
            user = user.copyWith(
              header: UserAvatar.fromJson(data['profile']['header']),
            );
          }
        }

        // Extract notifications
        if (data['notifications'] != null) {
          user = user.copyWith(
            notifications: UserNotifications.fromJson(data['notifications']),
          );
        }

        currentUser.value = user;
        _profileFreshThisSession = true;

        // 保存到缓存
        await _saveCachedUserData(user);

        LogUtils.d('$_tag 用户资料解析完成: ${user.name}');
        // 获取到用户资料后启动通知计数定时器
        startNotificationTimer();
        return true;
      } catch (e) {
        LogUtils.e('抓取用户资料失败', error: e);
        return false;
      } finally {
        isLogining.value = false;
      }
    });
  }

  // 登录
  Future<void> logout() async {
    try {
      await _authService.logout();
      currentUser.value = null;
    } catch (e) {
      LogUtils.e('用户登出失败', error: e);
      throw AuthServiceException(t.errors.failedToOperate);
    }
  }

  /// 关注
  Future<ApiResult> followUser(String userId) async {
    // 检查用户ID是否为空
    if (userId.isEmpty) {
      return ApiResult.fail(t.errors.invalidParameter);
    }

    // 登录
    if (!_authService.isAuthenticated) {
      LoginService.showLogin();
      return ApiResult.fail(t.errors.pleaseLoginFirst);
    }

    try {
      await _apiService.post(ApiConstants.userFollowOrUnfollow(userId));
      // 列表卡片的「已关注」标记按它显示（见 MediaStateOverrides）。
      MediaStateOverrides.instance.setFollowing(userId, true);
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('关注失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 取消关注
  Future<ApiResult> unfollowUser(String userId) async {
    // 检查用户ID是否为空
    if (userId.isEmpty) {
      return ApiResult.fail(t.errors.invalidParameter);
    }

    // 登录
    if (!_authService.isAuthenticated) {
      LoginService.showLogin();
      return ApiResult.fail(t.errors.pleaseLoginFirst);
    }

    try {
      await _apiService.delete(ApiConstants.userFollowOrUnfollow(userId));
      // 列表卡片的「已关注」标记按它显示（见 MediaStateOverrides）。
      MediaStateOverrides.instance.setFollowing(userId, false);
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('取消关注失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 移除朋友
  Future<ApiResult> removeFriend(String userId) async {
    // 检查用户ID是否为空
    if (userId.isEmpty) {
      return ApiResult.fail(t.errors.invalidParameter);
    }

    // 登录
    if (!_authService.isAuthenticated) {
      LoginService.showLogin();
      return ApiResult.fail(t.errors.pleaseLoginFirst);
    }

    try {
      await _apiService.delete(ApiConstants.userAddOrRemoveFriend(userId));
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('移除朋友失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 发送朋友申请
  Future<ApiResult> addFriend(String userId) async {
    // 检查用户ID是否为空
    if (userId.isEmpty) {
      return ApiResult.fail(t.errors.invalidParameter);
    }

    // 登录
    if (!_authService.isAuthenticated) {
      LoginService.showLogin();
      return ApiResult.fail(t.errors.pleaseLoginFirst);
    }

    try {
      await _apiService.post(ApiConstants.userAddOrRemoveFriend(userId));
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('发送朋友申请失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 接受朋友请求
  Future<ApiResult> acceptFriendRequest(String requestId) async {
    return addFriend(requestId);
  }

  /// 拒绝朋友请求
  Future<ApiResult> rejectFriendRequest(String requestId) async {
    return removeFriend(requestId);
  }

  /// 取消朋友请求
  Future<ApiResult> cancelFriendRequest(String requestId) async {
    return removeFriend(requestId);
  }

  /// 朋友列表
  Future<ApiResult<PageData<User>>> fetchFriends({
    int page = 0,
    int limit = 20,
    required String userId,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.userFriends(userId),
        queryParameters: {'page': page, 'limit': limit},
      );

      final List<User> results = (response.data['results'] as List)
          .map((userJson) => User.fromJson(userJson))
          .map((user) => user.copyWith(friend: true))
          .toList();

      final PageData<User> pageData = PageData(
        page: response.data['page'],
        limit: response.data['limit'],
        count: response.data['count'],
        results: results,
      );
      return ApiResult.success(data: pageData);
    } catch (e) {
      LogUtils.e('获取朋友列表失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 代办请求列表
  Future<ApiResult<PageData<UserRequestDTO>>> fetchUserFriendsRequests({
    int page = 0,
    int limit = 20,
    required String userId,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.userFriendsRequests(userId),
        queryParameters: {'page': page, 'limit': limit},
      );

      final List<UserRequestDTO> results = (response.data['results'] as List)
          .map((userJson) => UserRequestDTO.fromJson(userJson))
          .toList();

      final PageData<UserRequestDTO> pageData = PageData(
        page: response.data['page'],
        limit: response.data['limit'],
        count: response.data['count'],
        results: results,
      );
      return ApiResult.success(data: pageData);
    } catch (e) {
      LogUtils.e('获取朋友请求列表失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 获取关注的用户
  Future<ApiResult<PageData<User>>> fetchFollowingUsers({
    int page = 0,
    int limit = 20,
    required String userId,
    CancelToken? cancelToken,
    bool rethrowErrors = false,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.userFollowing(userId),
        queryParameters: {'page': page, 'limit': limit},
        cancelToken: cancelToken,
      );

      final List<User> results = (response.data['results'] as List)
          .map((item) => User.fromJson(item['user']))
          .toList();

      final PageData<User> pageData = PageData(
        page: response.data['page'],
        limit: response.data['limit'],
        count: response.data['count'],
        results: results,
      );
      return ApiResult.success(data: pageData);
    } catch (e) {
      if (rethrowErrors || (e is DioException && CancelToken.isCancel(e))) {
        rethrow;
      }
      LogUtils.e('获取关注用户列表失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 获取粉丝
  Future<ApiResult<PageData<User>>> fetchFollowers({
    int page = 0,
    int limit = 20,
    required String userId,
    CancelToken? cancelToken,
    bool rethrowErrors = false,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.userFollowers(userId),
        queryParameters: {'page': page, 'limit': limit},
        cancelToken: cancelToken,
      );

      final List<User> results = (response.data['results'] as List)
          .map((item) => User.fromJson(item['follower']))
          .toList();

      final PageData<User> pageData = PageData(
        page: response.data['page'],
        limit: response.data['limit'],
        count: response.data['count'],
        results: results,
      );
      return ApiResult.success(data: pageData);
    } catch (e) {
      if (rethrowErrors || (e is DioException && CancelToken.isCancel(e))) {
        rethrow;
      }
      LogUtils.e('获取粉丝列表失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 获取当前的用户信息
  /// /user
  Future<ApiResult<ProfileUserDto>> fetchProfileUser() async {
    try {
      final response = await _apiService.get(ApiConstants.user);
      return ApiResult.success(data: ProfileUserDto.fromJson(response.data));
    } catch (e) {
      LogUtils.e('获取当前用户信息失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 更新用户信息
  /// /user/:userId
  /// @putbody {
  ///   "name": "username",
  ///   "body": "description",
  ///   // 如果更新黑名单，则给出此参数
  ///   "tagBlacklist": [
  ///     "tag_id"
  ///   ]
  /// }
  Future<ApiResult<User>> updateUserProfile({
    List<String>? tagBlacklist,
    String? name,
    String? body,
    UploadedImage? avatar,
    UploadedImage? header,
    bool? hideSensitive,
    UserNotifications? notifications,
  }) async {
    final Map<String, dynamic> data = {};

    if (tagBlacklist != null) {
      data['tagBlacklist'] = tagBlacklist;
    }

    if (name != null) {
      data['name'] = name;
    }

    if (body != null) {
      // API expects "body" for description
      data['body'] = body;
    }

    if (avatar != null) {
      data['avatar'] = avatar.toJson();
    }

    if (header != null) {
      data['header'] = header.toJson();
    }

    if (hideSensitive != null) {
      data['hideSensitive'] = hideSensitive;
    }

    if (notifications != null) {
      data['notifications'] = notifications.toJson();
    }

    return _performLockedOperation(() async {
      if (data.isNotEmpty) {
        try {
          User? updatedUser;

          if (body != null || header != null) {
            // 更新个人简介或标题图片，使用 /profile/{username} 接口
            // 注意：此处 username 理论上不为空，如果为空可能导致请求失败
            final username = currentUser.value?.username;
            if (username == null || username.isEmpty) {
              return ApiResult.fail(t.errors.invalidParameter);
            }

            await _apiService.put('/profile/$username', data: data);

            // 手动更新本地 user 的 description 或 header
            if (currentUser.value != null) {
              updatedUser = currentUser.value!;
              if (body != null) {
                updatedUser = updatedUser.copyWith(description: body);
              }
              if (header != null) {
                updatedUser = updatedUser.copyWith(
                  header: UserAvatar.fromJson(header.toJson()),
                );
              }
              currentUser.value = updatedUser;
              await _saveCachedUserData(updatedUser);
            }
          } else {
            // 更新其他信息（如昵称、黑名单、隐私、通知），使用 /user/{id} 接口
            final userId = currentUser.value?.id;
            if (userId == null || userId.isEmpty) {
              return ApiResult.fail(t.errors.invalidParameter);
            }

            final response = await _apiService.put(
              ApiConstants.userWithId(userId),
              data: data,
            );

            // 智能修复：兼容扁平对象和嵌套对象结构
            final responseData = response.data;
            // 响应里到底有没有 hideSensitive：没有时 User.fromJson 会把它解析成
            // false，下面要保留本地值，否则改个昵称 / 通知开关就把「隐藏敏感
            // 内容」开关冲成关。
            final rawUser = responseData is Map
                ? (responseData['user'] ?? responseData)
                : null;
            final responseHasHideSensitive =
                rawUser is Map && rawUser.containsKey('hideSensitive');
            if (responseData != null) {
              if (responseData['user'] != null) {
                // 嵌套结构: {"user": {...}, "notifications": {...}}
                updatedUser = User.fromJson(responseData['user']);
                if (responseData['notifications'] != null) {
                  updatedUser = updatedUser.copyWith(
                    notifications: UserNotifications.fromJson(
                      responseData['notifications'],
                    ),
                  );
                }
              } else {
                // 扁平结构: 直接就是 User 对象
                updatedUser = User.fromJson(responseData);
              }
            }

            // 保留本地的 description 和 header，因为 /user 系列接口通常不返回这些 profile 字段
            if (updatedUser != null) {
              updatedUser = updatedUser.copyWith(
                description: currentUser.value?.description,
                header: currentUser.value?.header,
                // 如果返回的对象里没有通知信息，保留本地现有的
                notifications:
                    updatedUser.notifications ??
                    currentUser.value?.notifications,
                hideSensitive: responseHasHideSensitive
                    ? updatedUser.hideSensitive
                    : currentUser.value?.hideSensitive,
              );

              currentUser.value = updatedUser;
              await _saveCachedUserData(updatedUser);
            }
          }

          return ApiResult.success(data: currentUser.value ?? updatedUser!);
        } catch (e) {
          LogUtils.e('更新用户信息失败', error: e);
          return ApiResult.fail(t.errors.failedToOperate);
        }
      }
      return ApiResult.fail(t.errors.invalidParameter);
    });
  }

  /// 「隐藏敏感内容」开关正在写回账号（黑名单页、个人资料页、提醒弹窗共用）。
  final RxBool hideSensitiveUpdating = RxBool(false);

  /// 切换账号的「隐藏敏感内容」（GET /user → user.hideSensitive；
  /// PUT /user/{id} { hideSensitive }，与网站设置页同一个接口）。
  ///
  /// 开着时，所有带敏感标签的视频 / 图片都会被服务端从搜索和列表里滤掉，
  /// 与标签黑名单无关。乐观更新 [currentUser]，失败回滚。
  Future<ApiResult<void>> setHideSensitive(bool value) async {
    final user = currentUser.value;
    if (user == null) return ApiResult.fail(t.errors.invalidParameter);
    if (hideSensitiveUpdating.value) {
      return ApiResult.fail(t.errors.failedToOperate);
    }
    final previous = user.hideSensitive;
    hideSensitiveUpdating.value = true;
    currentUser.value = user.copyWith(hideSensitive: value);
    try {
      final result = await updateUserProfile(hideSensitive: value);
      final current = currentUser.value;
      // 请求途中退出 / 换了号：回滚或纠正都不能写到别的账号上。
      final latest = current?.id == user.id ? current : null;
      if (!result.isSuccess) {
        if (latest != null) {
          currentUser.value = latest.copyWith(hideSensitive: previous);
        }
        return ApiResult.fail(result.message);
      }
      // PUT 的响应体不一定带 hideSensitive（缺省会被解析成 false），以本次写入值为准。
      if (latest != null && latest.hideSensitive != value) {
        currentUser.value = latest.copyWith(hideSensitive: value);
        await _saveCachedUserData(currentUser.value!);
      }
      return ApiResult.success();
    } finally {
      hideSensitiveUpdating.value = false;
    }
  }

  /// 用一次 /user 响应里的 hideSensitive 刷新本地（黑名单页拉资料时顺带同步）。
  void syncHideSensitive(bool value) {
    final user = currentUser.value;
    if (user == null || user.hideSensitive == value) return;
    currentUser.value = user.copyWith(hideSensitive: value);
  }

  /// 标记消息已读(单个)
  /// /notifications/:id/read
  Future<ApiResult<void>> markNotificationAsRead(String notificationId) async {
    try {
      await _apiService.post(
        ApiConstants.userNotificationWithId(notificationId),
      );
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('标记消息已读失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 标记消息已读(全部)
  /// /notifications/all/read
  Future<ApiResult<void>> markAllNotificationAsRead() async {
    try {
      await _apiService.post(ApiConstants.userNotificationAllRead);
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('标记消息已读失败', error: e);
      return ApiResult.fail(t.errors.failedToOperate);
    }
  }

  /// 获取消息 count
  /// /user/counts
  Future<ApiResult<UserNotificationCount>> fetchUserNotificationCount() async {
    try {
      final response = await _apiService.get(
        ApiConstants.userCounts,
        requestAccess: ApiRequestAccess.authRequired,
        maxNetworkRetries: 0,
      );
      return ApiResult.success(
        data: UserNotificationCount.fromJson(response.data),
      );
    } catch (e) {
      LogUtils.e('获取消息 count 失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  /// 获取通知信息
  /// /user/:id/notifications
  /// 结构体
  /// {
  ///   /// 必须存在的字段 notNull
  ///   id, // notNull
  ///   type, // notNull 操作，比如 newComment有新的评论，newReply有新的回复
  ///   createdAt, // notNull 创建时间
  ///   updatedAt, // notNull 更新时间
  ///   read, // notNull 是否已读
  ///
  ///   /// 目前我就找到了这两种情况，所以后面在实现列表渲染时，还要记录报错 （未设计的情况，然后给个提示UI和复制按钮，可以复制该JSON）
  ///   /// 特殊情况1: type: newReply 并且有 comment、vide，此时表示有视频的回复
  ///   /// 特殊情况2: type: newComment 并且有 comment、profile (对应user.model.dart)，此时表示有人在作者详情页给自己发了评论
  /// }
  Future<ApiResult<PageData<Map<String, dynamic>>>> fetchUserNotifications(
    String userId, {
    int page = 0,
    int limit = 20,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.userNotifications(userId),
        queryParameters: {'page': page, 'limit': limit},
      );
      final List<Map<String, dynamic>> results =
          (response.data['results'] as List)
              .map((item) => item as Map<String, dynamic>)
              .toList();
      final PageData<Map<String, dynamic>> pageData = PageData(
        page: response.data['page'],
        limit: response.data['limit'],
        count: response.data['count'],
        results: results,
      );
      return ApiResult.success(data: pageData);
    } catch (e) {
      LogUtils.e('获取通知信息失败', error: e);
      return ApiResult.fail(t.errors.failedToFetchData);
    }
  }

  // 添加处理登出的方法（优化版）
  void handleLogout() {
    LogUtils.d('$_tag 接收到登出通知');
    _clearUserData();

    // 清理缓存文件
    _clearCachedUserData();

    LogUtils.d('$_tag 用户服务状态已清理');
  }

  // 加载缓存的用户数据
  Future<void> _loadCachedUserData() async {
    try {
      final cachedUserJson = await _storage.readSecureData(
        KeyConstants.cachedUserData,
      );
      final lastUpdateStr = await _storage.readSecureData(
        KeyConstants.cachedUserDataTimestamp,
      );

      if (cachedUserJson != null && lastUpdateStr != null) {
        // 校验缓存归属：当前 token subject 已知时，缓存 subject 必须与之一致，
        // 否则判定为跨账号残留并丢弃(#5)——这也覆盖了旧缓存未写 subject(null)的情况。
        // 仅当当前 subject 无法解析时才宽松沿用，避免误登出。
        final cachedSubject = await _storage.readSecureData(
          KeyConstants.cachedUserDataSubject,
        );
        final currentSubject = _authService.tokenManager.authTokenSubject;
        if (currentSubject != null && cachedSubject != currentSubject) {
          LogUtils.w(
            '$_tag 缓存用户数据归属不符(cached=$cachedSubject, current=$currentSubject)，丢弃',
          );
          await _clearCachedUserData();
          return;
        }

        final lastUpdate = DateTime.tryParse(lastUpdateStr);
        if (lastUpdate != null) {
          _lastUserDataUpdate = lastUpdate;

          // 检查缓存是否还有效
          final now = DateTime.now();
          final cacheAge = now.difference(lastUpdate);

          if (cacheAge <= _cacheValidDuration) {
            final userMap = jsonDecode(cachedUserJson) as Map<String, dynamic>;
            _cachedUser = User.fromJson(userMap);
            currentUser.value = _cachedUser;

            LogUtils.d('$_tag 成功加载缓存的用户数据，缓存年龄: ${cacheAge.inMinutes}分钟');

            // 启动通知计数定时器
            startNotificationTimer();
            return;
          } else {
            LogUtils.d('$_tag 缓存的用户数据已过期，缓存年龄: ${cacheAge.inHours}小时');
          }
        }
      }

      LogUtils.d('$_tag 没有有效的缓存用户数据');
    } catch (e) {
      LogUtils.e('$_tag 加载缓存用户数据失败', error: e);
    }
  }

  // 保存用户数据到缓存
  Future<void> _saveCachedUserData(User user) async {
    try {
      _cachedUser = user;
      _lastUserDataUpdate = DateTime.now();

      final userJson = jsonEncode(user.toJson());
      await _storage.writeSecureData(KeyConstants.cachedUserData, userJson);
      await _storage.writeSecureData(
        KeyConstants.cachedUserDataTimestamp,
        _lastUserDataUpdate!.toIso8601String(),
      );
      // 绑定缓存归属的账号标识(#5)。
      final subject = _authService.tokenManager.authTokenSubject;
      if (subject != null) {
        await _storage.writeSecureData(
          KeyConstants.cachedUserDataSubject,
          subject,
        );
      } else {
        await _storage.deleteSecureData(KeyConstants.cachedUserDataSubject);
      }

      LogUtils.d('$_tag 用户数据已缓存');
    } catch (e) {
      LogUtils.e('$_tag 缓存用户数据失败', error: e);
    }
  }

  // 清理缓存的用户数据
  Future<void> _clearCachedUserData() async {
    try {
      await _storage.deleteSecureData(KeyConstants.cachedUserData);
      await _storage.deleteSecureData(KeyConstants.cachedUserDataTimestamp);
      await _storage.deleteSecureData(KeyConstants.cachedUserDataSubject);
      LogUtils.d('$_tag 缓存用户数据已清理');
    } catch (e) {
      LogUtils.e('$_tag 清理缓存用户数据失败', error: e);
    }
  }

  // 后台异步刷新用户数据
  void _refreshUserDataInBackground() {
    if (!_isReady) {
      _pendingBackgroundRefresh = true;
      LogUtils.d('$_tag App UI 未就绪，延后后台刷新用户数据');
      return;
    }

    // 启动那次和「会话恢复补拉」可能前后脚触发，在途时不再叠一次。
    // 标记必须同步打上：两路触发常在同一轮事件里先后到达。
    if (_profileRefreshInFlight || !_authService.hasRefreshToken) return;
    _profileRefreshInFlight = true;

    // 以 refresh token 为准：access token 可能仍在重建，
    // /user 请求会在 ApiService 层等待刷新完成(#4)。
    Future.microtask(() async {
      try {
        LogUtils.d('$_tag 开始后台刷新用户数据');
        // 启动阶段短暂延后，确保网络栈（Cloudflare context）已绑定
        await Future.delayed(const Duration(milliseconds: 800));
        // 等的这 800ms 里 fetchUserProfile（登录页）可能已经拉成了。
        if (_profileFreshThisSession) return;
        await _fetchUserProfileSilently();
      } catch (e) {
        LogUtils.w('$_tag 后台刷新用户数据失败: $e');
        // 网络错误时不清理现有的用户数据和token
      } finally {
        _profileRefreshInFlight = false;
      }
    });
  }

  // 静默获取用户资料（不影响UI状态）
  Future<void> _fetchUserProfileSilently() async {
    return _performLockedOperation(() async {
      try {
        LogUtils.d('$_tag 开始静默抓取用户资料');
        final response = await _apiService.get<Map<String, dynamic>>(
          '/user',
          requestAccess: ApiRequestAccess.authRequired,
          maxNetworkRetries: 0,
        );
        LogUtils.d('$_tag 静默获取到用户资料响应');

        final data = response.data!;
        var user = User.fromJson(data['user']);

        // Extract description and header from profile
        if (data['profile'] != null) {
          if (data['profile']['body'] != null) {
            user = user.copyWith(description: data['profile']['body']);
          }
          if (data['profile']['header'] != null) {
            user = user.copyWith(
              header: UserAvatar.fromJson(data['profile']['header']),
            );
          }
        }

        // Extract notifications
        if (data['notifications'] != null) {
          user = user.copyWith(
            notifications: UserNotifications.fromJson(data['notifications']),
          );
        }

        currentUser.value = user;
        _profileFreshThisSession = true;

        // 保存到缓存
        await _saveCachedUserData(user);

        LogUtils.d('$_tag 用户资料静默更新完成: ${user.name}');

        // 启动恢复已登录会话、静默刷新资料后，按需提醒「网站默认标签黑名单」。
        // 复用本次 /user 响应里的 tagBlacklist，零额外请求；内部对已提醒过的
        // 用户名做持久化去重，覆盖不会再走手动登录的老用户。
        final blacklist = data['tagBlacklist'] is List
            ? (data['tagBlacklist'] as List)
                  .map((e) => Tag.fromJson(e as Map<String, dynamic>))
                  .toList()
            : <Tag>[];
        // 同一份响应里的 user.hideSensitive 也顺带检查「隐藏敏感内容」，两张弹窗排队。
        unawaited(
          HideSensitiveReminder.runAccountFilterReminders(
            blacklist: blacklist,
            hideSensitive: user.hideSensitive,
          ),
        );

        // 获取到用户资料后启动通知计数定时器
        startNotificationTimer();
      } catch (e) {
        // 核心改动：我们在这里捕获所有异常，并且不再向上抛出(rethrow)。
        LogUtils.w('$_tag 静默抓取用户资料失败，已静默处理: $e');
      }
    });
  }
}
