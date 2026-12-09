import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/frame_interp/frame_interp_service.dart';
import 'package:go_router/go_router.dart';
import 'package:i_iwara/app/models/image.model.dart';
import 'package:i_iwara/app/models/inner_playlist.model.dart';
import 'package:i_iwara/app/models/playback_queue.dart';
import 'package:i_iwara/app/services/playback_queue_service.dart';
import 'package:i_iwara/app/services/xr_immersive_service.dart';
import 'package:uuid/uuid.dart';
import 'package:i_iwara/app/models/message_and_conversation.model.dart';
import 'package:i_iwara/app/models/forum.model.dart';
import 'package:i_iwara/app/models/post.model.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/models/video_fullscreen_handoff.model.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/models/iwara_site.dart';
import 'package:i_iwara/app/utils/iwara_deep_link_utils.dart';
import 'package:i_iwara/app/utils/app_exit.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/horizontial_image_list.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/common/enums/filter_enums.dart';
import 'package:i_iwara/utils/logger_utils.dart';

import '../routes/app_router.dart';
import '../routes/home_shell_navigation.dart';
import '../ui/pages/settings/settings_section.dart';
import 'config_service.dart';
import 'gesture_guide_presenter.dart';
import '../ui/pages/video_detail/widgets/player/quest_gesture_guide_content.dart';
import '../ui/widgets/restart_app_widget.dart';
import 'message_service.dart';
import 'pop_coordinator.dart';

class AppService extends GetxService {
  // 默认标题栏高度
  // macOS 下红绿灯（原生按钮，AX 帧 [8,8 16×16]）的圆心在窗口顶部下 16pt，
  // 标题栏要和它同心，所以取 32；其它平台保持 26。
  static final double titleBarHeight = GetPlatform.isMacOS ? 32.0 : 26.0;

  final RxBool _showTitleBar = false.obs; // 是否显示标题栏 [ 全局使用 ]
  final RxBool _showRailNavi = true.obs; // 是否显示侧边栏 [ Home路由下使用 ]
  final RxBool _showBottomNavi = true.obs; // 是否显示底部导航栏 [ Home路由下使用 ]
  final RxInt _currentIndex = 0.obs; // 当前底部/侧边导航栏索引
  final Rx<IwaraSite> _currentSiteMode = IwaraSite.main.obs;
  final RxInt _siteModeVersion = 0.obs;
  final RxInt _homeContentVersion = 0.obs;

  /// One-shot guard used by router redirect logic.
  /// See `lib/app/routes/app_router.dart`.
  bool hasAppliedPreferredHomeRedirect = false;

  /// StatefulShellRoute 的 navigationShell 引用，
  /// 由 StatefulShellRoute builder 设置，
  /// 供 HomeShellScaffold NavigationRail/BottomNav tab 切换使用。
  StatefulNavigationShell? navigationShell;

  /// 导航项配置。
  ///
  /// # ⛔ 标题走 `t.bottomNav.*`，不走 `t.common.*`
  ///
  /// 底栏一格的标签宽度是有硬上限的（320dp 屏 5 格时只有约 35.6dp，见
  /// `glass_floating_tab_bar.dart` 的 `_labelMaxWidth`）。`common.subscriptions`
  /// 在英日是 `Subscriptions` / `サブスクリプション`，摆进去必然变省略号；而那两个
  /// 字样全站到处在用，不能为了底栏把它们改短。所以导航栏另起一组专用短标签。
  ///
  /// # ⛔ 必须是 getter，不能是 static 字段
  ///
  /// 写成 `static Map ... = {...}` 时它只在**首次访问**求值一次，`slang.t` 那一下
  /// 就把当时的语言钉死了——用户在设置里切了语言，底栏和侧栏还是旧语言
  /// （`navigation_order_settings_page` 没这毛病，是因为它自己另存了一份实例字段）。
  /// 改成 getter 每次现取，5 个小对象的构造开销可以忽略。
  static Map<String, NavigationItem> get navigationItems => {
    'video': NavigationItem(
      key: 'video',
      title: slang.t.bottomNav.video,
      icon: Icons.video_library,
      pageIndex: 0,
    ),
    'gallery': NavigationItem(
      key: 'gallery',
      title: slang.t.bottomNav.gallery,
      icon: Icons.photo,
      pageIndex: 1,
    ),
    'subscription': NavigationItem(
      key: 'subscription',
      title: slang.t.bottomNav.subscription,
      icon: Icons.subscriptions,
      pageIndex: 2,
    ),
    // 论坛 + 新闻合并成一个栏目，两者在页内用 header 上的目的地下拉切换，
    // 见 community_page.dart。图标固定不随半边变化——tab 的图标要稳定，
    // 用户才找得到它。
    'community': NavigationItem(
      key: 'community',
      title: slang.t.bottomNav.community,
      icon: Icons.forum,
      pageIndex: 3,
    ),
    // 本机文件：把本地播放从「视频栏里的一个数据源」抽出来，做成和线上内容
    // 平级的一等入口，因为它的浏览模型是目录树而不是信息流。
    //
    // 它是第 5 个 tab，底栏因此变成 5 tab + 搜索圆钮共 6 个元素。撑得下靠两条：
    // 标签走 `bottomNav.*` 那组专用短词，排版走 `_BarMetrics` 的紧凑档
    // （见 glass_floating_tab_bar.dart）；用不上的人还可以在导航排序设置里
    // 把它隐藏（见 HomeShellNavigation.hideableKeys）。
    'localMedia': NavigationItem(
      key: 'localMedia',
      title: slang.t.bottomNav.localMedia,
      icon: Icons.folder_open,
      pageIndex: 4,
    ),
  };

  static final GlobalKey<ScaffoldState> globalDrawerKey =
      GlobalKey<ScaffoldState>();

  AppService() {
    if (GetPlatform.isDesktop) {
      _showTitleBar.value = true;
    }
  }

  bool get showTitleBar => _showTitleBar.value;

  set showTitleBar(bool value) => {
    if (GetPlatform.isDesktop) _showTitleBar.value = value,
  };

  bool get showRailNavi => _showRailNavi.value;

  set showBottomNavi(bool value) => _showBottomNavi.value = value;

  bool get showBottomNavi => _showBottomNavi.value;

  set showRailNavi(bool value) => _showRailNavi.value = value;

  int get currentIndex => _currentIndex.value;

  set currentIndex(int value) => _currentIndex.value = value;

  IwaraSite get currentSiteMode => _currentSiteMode.value;

  int get siteModeVersion => _siteModeVersion.value;

  int get homeContentVersion => _homeContentVersion.value;

  void invalidateHomeContent() {
    _homeContentVersion.value++;
  }

  static void switchGlobalDrawer() {
    if (globalDrawerKey.currentState!.isDrawerOpen) {
      globalDrawerKey.currentState!.openEndDrawer();
    } else {
      globalDrawerKey.currentState!.openDrawer();
    }
  }

  static void hideGlobalDrawer() {
    globalDrawerKey.currentState!.closeDrawer();
  }

  void toggleTitleBar() {
    _showTitleBar.value = !_showTitleBar.value;
  }

  void updateIndex(int value) {
    _currentIndex.value = value;
  }

  static const List<String> _defaultNavigationOrder = [
    ...HomeShellNavigation.canonicalOrder,
  ];

  List<String> get navigationDisplayOrder {
    if (!Get.isRegistered<ConfigService>()) {
      return List<String>.from(_defaultNavigationOrder);
    }
    final orderRaw = Get.find<ConfigService>()[ConfigKey.NAVIGATION_ORDER];
    // Use a single normalization implementation so UI order and routing agree.
    return HomeShellNavigation.normalizeOrder(orderRaw);
  }

  int get preferredHomeBranchIndex {
    final order = navigationDisplayOrder;
    if (order.isEmpty) {
      return 0;
    }
    return HomeShellNavigation.branchIndexForKey(order.first);
  }

  String get preferredHomePath {
    // Keep in sync with StatefulShellRoute branch root paths.
    return HomeShellNavigation.pathForBranchIndex(preferredHomeBranchIndex);
  }

  Future<void> syncSiteModeFromConfig(ConfigService configService) async {
    final savedMode = configService[ConfigKey.APP_SITE_MODE] as String?;
    var site = IwaraSiteUtils.fromExtra(savedMode);
    // 启动时如果当前为 AI 站，则强制切回 TV（主）站
    if (site == IwaraSite.ai) {
      site = IwaraSite.main;
      await configService.setSetting(ConfigKey.APP_SITE_MODE, site.name);
    }
    _currentSiteMode.value = site;
  }

  /// 启动阶段直接以 [site] 起步（应用树尚未 build 时才可以这么用）。
  ///
  /// 用于"被一条 AI 站链接拉起来"的冷启动：[syncSiteModeFromConfig] 刚把站点强制
  /// 拉回主站，等 deeplink 真的去开页面时再切站，就要重启整棵树。这里趁树还没建
  /// 起来把站点定下来——不重启、不复位导航、不弹 toast，纯粹改一下内存里的值。
  Future<void> adoptStartupSiteMode(
    IwaraSite? site,
    ConfigService configService,
  ) async {
    if (site == null || _currentSiteMode.value == site) {
      return;
    }

    LogUtils.i('启动链接属于 ${site.name} 站，直接以该站点起步', 'AppService');
    _currentSiteMode.value = site;
    await configService.setSetting(ConfigKey.APP_SITE_MODE, site.name);
  }

  /// 切换全局站点模式：换掉 MaterialApp 的 key 并重启整棵子树，所有页面按新站点
  /// 从头来过。
  ///
  /// 重启会把当前页面的 State 连同它正在进行的加载一起换掉，所以**依赖"切完站
  /// 原页面自己会重新请求"是不成立的**（详情页会永远停在 loading）。切站后还要
  /// 落到某个页面时，用 [onApplied] 在新树里重新导航过去，别指望旧页面还活着。
  Future<void> applyGlobalSiteMode(
    IwaraSite site, {
    bool resetNavigation = true,
    Future<void> Function()? onApplied,
  }) async {
    if (_currentSiteMode.value == site) {
      return;
    }

    if (Get.isRegistered<ConfigService>()) {
      final configService = Get.find<ConfigService>();
      await configService.setSetting(ConfigKey.APP_SITE_MODE, site.name);
    }

    if (Get.isRegistered<MessageService>()) {
      final messageService = Get.find<MessageService>();
      final t = slang.t;
      final siteLabel = site == IwaraSite.ai
          ? t.siteMode.aiSite
          : t.siteMode.mainSite;
      // 重启会连 toast 宿主一起换掉，必须等新树起来再弹。
      messageService.queuePendingSiteModeToast(
        t.siteMode.switched(site: siteLabel),
        AppToastType.success,
      );
    }

    _currentSiteMode.value = site;
    invalidateHomeContent();

    try {
      hideGlobalDrawer();
    } catch (_) {}

    if (resetNavigation) {
      final preferredBranch = preferredHomeBranchIndex;
      final preferredPath = preferredHomePath;

      try {
        appRouter.go(preferredPath);
      } catch (_) {}

      try {
        navigationShell?.goBranch(preferredBranch, initialLocation: true);
      } catch (_) {}

      _currentIndex.value = preferredBranch;
    }

    // siteModeVersion 只有 MaterialApp 的 key 在用，和 RestartApp 是同一次重建。
    _siteModeVersion.value++;
    RestartApp.restartApp();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (onApplied != null) {
        await onApplied();
      }
    });
  }

  static void tryPop({BuildContext? context, bool closeAll = false}) {
    final ctx = context ?? rootNavigatorKey.currentContext;
    if (ctx == null) {
      LogUtils.w('tryPop: context is null, exit application', 'AppService');
      AppExit.exit();
      return;
    }

    final route = ModalRoute.of(ctx);
    LogUtils.d(
      'tryPop: closeAll=$closeAll, '
          'routeType=${route?.runtimeType}, '
          'routeCurrent=${route?.isCurrent}, '
          'rootCanPop=${rootNavigatorKey.currentState?.canPop() ?? false}, '
          'shellCanPop=${shellNavigatorKey.currentState?.canPop() ?? false}, '
          'appRouterCanPop=${appRouter.canPop()}',
      'AppService',
    );

    if (closeAll) {
      // Close overlays/drawer/internal panels until none remains.
      var safety = 16;
      while (safety-- > 0 && PopCoordinator.tryCloseOverlayOrDrawer()) {}
      return;
    }

    PopCoordinator.handleBack(ctx);
  }

  void hideSystemUI({bool hideTitleBar = true, bool hideRailNavi = true}) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    showTitleBar = !hideTitleBar;
    showRailNavi = !hideRailNavi;
  }

  void showSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    showTitleBar = true;
    showRailNavi = true;
  }
}

class NavigationItem {
  final String key;
  final String title;
  final IconData icon;
  final int pageIndex;

  const NavigationItem({
    required this.key,
    required this.title,
    required this.icon,
    required this.pageIndex,
  });
}

class NaviService {
  static const String mediaLikePatchLikedKey = '__media_like_patch_liked';
  static const String mediaLikePatchCountKey = '__media_like_patch_count';

  static void _ensureAndroidBackDispatcherPriority(String reason) {
    if (!GetPlatform.isAndroid) return;

    void apply(String phase) {
      PopCoordinator.ensureDispatcherPriority('NaviService $reason ($phase)');
      LogUtils.d(
        'ensureDispatcherPriority: reason=$reason, phase=$phase, '
            'rootCanPop=${rootNavigatorKey.currentState?.canPop() ?? false}, '
            'shellCanPop=${shellNavigatorKey.currentState?.canPop() ?? false}, '
            'appRouterCanPop=${appRouter.canPop()}',
        'NaviService',
      );
    }

    // Apply immediately (best-effort), then again after upcoming frame(s).
    // This helps in fast sequences like "dialog pop -> push detail" where
    // route transitions can temporarily disturb the dispatcher priority.
    apply('immediate');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      apply('postFrame1');
      WidgetsBinding.instance.addPostFrameCallback((_) {
        apply('postFrame2');
      });
    });
  }

  /// 跳转到作者个人主页
  static void navigateToAuthorProfilePage(
    String username, {
    User? initialUser,
    String? initialTab,
  }) {
    appRouter.push(
      IwaraDeepLinkUtils.buildAuthorProfileLocation(username, tab: initialTab),
      extra: initialUser == null
          ? null
          : AuthorProfileExtra(initialUser: initialUser),
    );
    _ensureAndroidBackDispatcherPriority('push author_profile/$username');
  }

  /// 跳转到图库详情页。
  ///
  /// [preloadedDetail] 是**已经拉到手的那份完整详情**（预览弹窗为了摆出整本图，
  /// 本来就走过一趟 `fetchGalleryDetail`）。给了它，详情页开局直接用，不再重复
  /// 发一次请求——⛔ 只有确实来自详情接口的那份才准往这里传：列表接口返回的
  /// `files` 恒为空、`body` 恒为 null，拿它开局会让描述和图整片缺着。
  ///
  /// [initialImageId] 是「进去就直接开到这张大图」——用**文件 id** 而不是下标：
  /// 图库里混着视频文件时，详情页那份清单会把首图提到最前，下标对不上。
  static Future<Object?> navigateToGalleryDetailPage(
    String id, {
    String? coverUrl,
    String? title,
    int? imageCount,
    String? authorId,
    String? authorName,
    String? authorUsername,
    String? authorAvatarUrl,
    String? authorRole,
    bool? authorPremium,
    Map<String, dynamic>? extData,
    PlaybackQueueRef? playbackQueueRef,
    ImageModel? preloadedDetail,
    String? initialImageId,
  }) async {
    if (usesQuestGestureGuide) {
      await _maybeShowFirstTimeGestureGuide(isGallery: true);
    }
    final shouldAttachExtra =
        coverUrl != null ||
        title != null ||
        imageCount != null ||
        authorId != null ||
        authorName != null ||
        authorUsername != null ||
        authorAvatarUrl != null ||
        authorRole != null ||
        authorPremium != null ||
        extData != null ||
        playbackQueueRef != null ||
        preloadedDetail != null ||
        initialImageId != null;

    final future = appRouter.push(
      '/gallery_detail/$id',
      extra: shouldAttachExtra
          ? GalleryDetailExtra(
              coverUrl: coverUrl,
              title: title,
              imageCount: imageCount,
              authorId: authorId,
              authorName: authorName,
              authorUsername: authorUsername,
              authorAvatarUrl: authorAvatarUrl,
              authorRole: authorRole,
              authorPremium: authorPremium,
              extData: extData,
              playbackQueueRef: playbackQueueRef,
              preloadedDetail: preloadedDetail,
              initialImageId: initialImageId,
            )
          : null,
    );
    _ensureAndroidBackDispatcherPriority('push gallery_detail/$id');
    return future;
  }

  /// 跳转到视频详情页
  static Future<Object?> navigateToVideoDetailPage(
    String id, {
    Map<String, dynamic>? extData,
    InnerPlaylistContext? innerPlaylistContext,
    bool forceAutoPlay = false,
    bool forceEnterFullscreen = false,
    Video? initialVideoInfo,
    VideoFullscreenHandoff? fullscreenHandoff,
    PlaybackQueueRef? playbackQueueRef,
    bool skipWatchedInQueue = false,
  }) async {
    final normalizedId = id.trim();
    if (normalizedId.isEmpty) return null;

    try {
      // ⛔ 必须读 `appRouter.state`，**不能**读
      // `routeInformationProvider.value.uri`——后者的 RouteMatchList.uri 只反映
      // 非 ImperativeRouteMatch 的匹配，而视频详情页全是 push 进来的，于是这道
      // 守卫此前**从未生效过**（同一个视频连点两次会入栈两层）。
      // 同源说明见 settings_navigation.dart 与 glass_material_intro.dart。
      final currentPath = appRouter.state.uri.path;
      final targetPath = '/video_detail/$normalizedId';
      if (currentPath == targetPath) {
        return null;
      }
    } catch (_) {
      // ignore and continue push
    }

    // 首次进入视频详情前，先展示一次手势指引页（失败不阻断正常跳转）。
    await _maybeShowFirstTimeGestureGuide();

    final future = appRouter.push(
      '/video_detail/$normalizedId',
      extra:
          extData != null ||
              innerPlaylistContext != null ||
              playbackQueueRef != null ||
              forceAutoPlay ||
              forceEnterFullscreen ||
              initialVideoInfo != null
          ? VideoDetailExtra(
              extData: extData,
              innerPlaylistContext: innerPlaylistContext,
              playbackQueueRef: playbackQueueRef,
              skipWatchedInQueue: skipWatchedInQueue,
              forceAutoPlay: forceAutoPlay,
              forceEnterFullscreen: forceEnterFullscreen,
              initialVideoInfo: initialVideoInfo,
              fullscreenHandoff: fullscreenHandoff,
            )
          : null,
    );
    _ensureAndroidBackDispatcherPriority('push video_detail/$normalizedId');
    return future;
  }

  static final _gestureGuidePresenter = GestureGuidePresenter(
    present: (location) async {
      await appRouter.push(location);
    },
  );

  /// 首次进入视频详情前展示指引；Quest 的图库入口也共用这道闸门。
  ///
  /// 先置位「已展示」再推入指引页：既保证只出现一次，也避免指引展示期间
  /// 用户再次触发跳转导致指引页重复入栈。指引流程出现任何异常都不应阻断
  /// 正常的视频详情跳转。
  static Future<void> _maybeShowFirstTimeGestureGuide({
    bool isGallery = false,
  }) async {
    try {
      if (!Get.isRegistered<ConfigService>()) return;
      await _gestureGuidePresenter.showIfNeeded(
        Get.find<ConfigService>(),
        isQuest: usesQuestGestureGuide,
        isGallery: isGallery,
      );
    } catch (e) {
      LogUtils.e('展示手势指引页失败', tag: 'AppService', error: e);
    }
  }

  /// 跳转到登录页
  static void navigateToSignInPage() {
    appRouter.push('/sign_in');
  }

  /// 跳转到搜索配置/历史页
  static void navigateToSearchPage({
    String userInputKeywords = '',
    SearchSegment initialSegment = SearchSegment.video,
    List<Filter>? initialFilters,
    String? initialSort,
    Function(String, SearchSegment, List<Filter>, String)? onSearch,
  }) {
    appRouter.push(
      '/search',
      extra: SearchPageExtra(
        userInputKeywords: userInputKeywords,
        initialSegment: initialSegment,
        initialFilters: initialFilters,
        initialSort: initialSort,
        onSearch: onSearch,
      ),
    );
  }

  /// 跳转到搜索结果页
  static void toSearchPage({
    required String searchInfo,
    required SearchSegment segment,
    String? searchType,
    Map<String, dynamic>? extData,
    List<Filter>? filters,
    String? sort,
  }) {
    appRouter.push(
      '/search_result',
      extra: SearchResultExtra(
        searchInfo: searchInfo,
        segment: segment,
        searchType: searchType,
        extData: extData,
        filters: filters,
        sort: sort,
      ),
    );
  }

  /// 跳转到播放列表详情页
  static void navigateToPlayListDetail(String id, {bool isMine = false}) {
    appRouter.push(
      '/playlist_detail/$id',
      extra: PlayListDetailExtra(isMine: isMine),
    );
  }

  /// 跳转到播放列表页
  static void navigateToPlayListPage(String userId, {bool isMine = false}) {
    appRouter.push(
      '/play_list',
      extra: PlayListExtra(userId: userId, isMine: isMine),
    );
  }

  /// 跳转到最爱页
  static void navigateToFavoritePage() {
    appRouter.push('/favorite');
  }

  /// 跳转到好友列表页
  static void navigateToFriendsPage() {
    appRouter.push('/friends');
  }

  /// 跳转到历史记录列表页
  static void navigateToHistoryListPage() {
    appRouter.push('/history_list');
  }

  /// 稍后再看列表页。加入成功的 toast 上那枚动作钮也走这里。
  static void navigateToWatchLaterPage() {
    appRouter.push('/watch_later');
  }

  static void navigateToFollowingListPage(
    String userId,
    String name,
    String username,
  ) {
    appRouter.push(
      '/following_list/$userId',
      extra: FollowsPageExtra(
        name: name,
        username: username,
        initIsFollowing: true,
      ),
    );
  }

  static void navigateToFollowersListPage(
    String userId,
    String name,
    String username,
  ) {
    appRouter.push(
      '/followers_list/$userId',
      extra: FollowsPageExtra(
        name: name,
        username: username,
        initIsFollowing: false,
      ),
    );
  }

  static void navigateToSpecialFollowsListPage(
    String userId,
    String name,
    String username,
  ) {
    appRouter.push(
      '/following_list/$userId',
      extra: FollowsPageExtra(
        name: name,
        username: username,
        initIsFollowing: true,
        initialIndex: 2,
      ),
    );
  }

  /// 跳转到帖子详情页
  static void navigateToPostDetailPage(String id, dynamic post) {
    appRouter.push(
      '/post/$id',
      extra: PostDetailExtra(initialPost: post is PostModel ? post : null),
    );
  }

  /// 跳转到投票页。投票不分站，不需要 navigateInSiteMode。
  static void navigateToPollDetailPage(String id) {
    appRouter.push('/poll/$id');
  }

  /// 跳转到图片详情页
  static void navigateToPhotoViewWrapper({
    required List<ImageItem> imageItems,
    required int initialIndex,
    required List<MenuItem> Function(BuildContext context, ImageItem item)
    menuItemsBuilder,
    bool enableMenu = true,
  }) {
    appRouter.push(
      '/photo_view_wrapper',
      extra: PhotoViewExtra(
        imageItems: imageItems,
        initialIndex: initialIndex,
        menuItemsBuilder: menuItemsBuilder,
        enableMenu: enableMenu,
      ),
    );
  }

  /// 跳转到标签黑名单页
  static void navigateToTagBlacklistPage() {
    appRouter.push('/tag_blacklist');
  }

  /// 跳转到「收藏的 Iwara 标签」管理页
  static void navigateToFavoriteIwaraTagsPage() {
    appRouter.push('/favorite_iwara_tags');
  }

  /// 跳转到「收藏的 Oreno3d 标签」管理页
  static void navigateToFavoriteOreno3dTagsPage() {
    appRouter.push('/favorite_oreno3d_tags');
  }

  /// 跳转到个人资料页
  static void navigateToPersonalProfilePage() {
    appRouter.push('/personal_profile');
  }

  /// 跳转到论坛帖子列表页
  static void navigateToForumThreadListPage(
    String categoryId, {
    String? categoryName,
  }) {
    appRouter.push(
      '/forum_threads/$categoryId',
      extra: ForumThreadListExtra(categoryName: categoryName),
    );
  }

  /// 跳转到论坛帖子详情页
  static void navigateToForumThreadDetailPage(
    String categoryId,
    String threadId, {
    ForumThreadModel? initialThread,
  }) {
    appRouter.push(
      '/forum_threads/$categoryId/$threadId',
      extra: ForumThreadDetailExtra(initialThread: initialThread),
    );
  }

  /// 在 [site] 这个站点下打开一个资源（deeplink、正文里的站内链接等）。
  ///
  /// 站点一致时就是普通的 push。需要切站时，切站会把栈复位到首页再重建整棵树，
  /// [navigate] 在新树的第一帧之后执行——**别把另一个站点的历史页面留在返回路径
  /// 上**：应用冷启动恒为主站，一条 AI 站链接进来时，栈里剩下的全是主站的列表和
  /// 详情页，留着只会让用户在错的站点里继续点下去。同一条口径见
  /// [IwaraDifferentSiteRecovery]（服务端 301 判定跨站时的自动纠正）。
  static Future<void> navigateInSiteMode(
    IwaraSite site,
    Future<void> Function() navigate,
  ) async {
    final appService = Get.find<AppService>();
    if (appService.currentSiteMode == site) {
      await navigate();
      return;
    }

    await appService.applyGlobalSiteMode(site, onApplied: navigate);
  }

  /// 跳转到通知列表页
  static void navigateToNotificationListPage() {
    appRouter.push('/notification_list');
  }

  /// 跳转到会话列表页
  static void navigateToConversationPage() {
    appRouter.push('/conversation');
  }

  // 跳转到下载任务列表页
  static void navigateToDownloadTaskListPage() {
    appRouter.push('/download_task_list');
  }

  // 跳转到补帧任务列表页
  static void navigateToFrameInterpTaskListPage() {
    appRouter.push('/frame_interp_task_list');
  }

  // 跳转到局域网补帧设置页
  static void navigateToFrameInterpRemotePage() {
    appRouter.push('/frame_interp_remote');
  }

  // 跳转到图库下载任务详情页
  static void navigateToGalleryDownloadTaskDetailPage(String taskId) {
    appRouter.push('/gallery_download_task_detail/$taskId');
  }

  /// 跳转到本机已下载图库浏览页（以文件夹形式浏览）
  static void navigateToDownloadedGalleryBrowsePage(String taskId) {
    appRouter.push('/local/gallery_browse/$taskId');
  }

  /// 跳转到消息详情页
  static void navigateToMessagePage(ConversationModel conversation) {
    appRouter.push('/message_detail/${conversation.id}', extra: conversation);
  }

  /// 跳转到本地收藏页
  static void navigateToLocalFavoritePage() {
    appRouter.push('/local_favorite');
  }

  /// 跳转到本地收藏夹详情页
  static void navigateToLocalFavoriteDetailPage(
    String folderId,
    String? folderTitle,
  ) {
    appRouter.push(
      '/local_favorite_detail/$folderId',
      extra: LocalFavoriteDetailExtra(folderTitle: folderTitle),
    );
  }

  /// 跳转到标签视频列表页
  static void navigateToTagVideoListPage(Tag tag) {
    appRouter.push('/tag_videos/${tag.id}', extra: tag);
  }

  /// 跳转到标签图库列表页
  static void navigateToTagGalleryListPage(Tag tag) {
    appRouter.push('/tag_galleries/${tag.id}', extra: tag);
  }

  /// 跳转到表情包库页面
  static void navigateToEmojiLibraryPage() {
    appRouter.push('/emoji_library');
  }

  // ===== 设置树入口 =====
  //
  // 全部退化成「push 一个路径」。历史实现是往 `/settings_page` 塞一个
  // `SettingsPageExtra(initialPage: ProxyUtil.isSupportedPlatform() ? 12 : 11)`
  // 这样的平台相关魔数索引，索引表分散在三处且要反向 ±1 修正；现在平台差异
  // 由「路由注册不注册」表达，见 [SettingsSection.isAvailable]。
  //
  // 注意这些入口是 push 而不是 go：go_router 的 push 只压一页
  // （ImperativeRouteMatch 取 matchList.last），所以从抽屉直达
  // `/settings/block` 时栈里只有屏蔽设置这一页，返回直接离开设置——
  // 这正是历史上要靠 `_isDeepLinkEntry` 特判才能做到的行为。

  // 跳转到设置页
  static void navigateToSettingsPage() {
    appRouter.push(kSettingsRootPath);
  }

  // 跳转到翻译设置页
  static void navigateToTranslationSettingsPage() {
    appRouter.push(SettingsSection.translation.path);
  }

  // 跳转到 AI 设置页（供应商档案 / 用途分配 / 用量）。
  // 搜索页那枚「用一句话搜」在还没配过 AI 时走这条：把人直接送到能配的
  // 地方，而不是只丢一句「未配置」让他自己去设置树里找。
  static void navigateToAiSettingsPage() {
    appRouter.push(SettingsSection.ai.path);
  }

  // 跳转到评论与论坛设置页（小尾巴 / 回复引用 / 表情库都在这一页）。
  // 发评论弹窗标题行那枚齿轮走这条：用户正对着小尾巴开关，想改内容就该
  // 一步到位，而不是关掉弹窗自己去设置树里翻。
  static void navigateToChatSettingsPage() {
    appRouter.push(SettingsSection.chat.path);
  }

  // 跳转到下载设置页（保存位置 / 命名）。桌面首次下载那条「存到了哪」的
  // toast 上的「更改位置」走这条。
  static void navigateToDownloadSettingsPage() {
    appRouter.push(SettingsSection.download.path);
  }

  // 跳转到内容屏蔽设置页
  static void navigateToBlockSettingsPage() {
    appRouter.push(SettingsSection.block.path);
  }

  // 跳转到诊断与反馈设置页（导出日志入口）
  static void navigateToDiagnosticsSettingsPage() {
    appRouter.push(SettingsSection.diagnostics.path);
  }

  // 跳转到布局设置页
  static void navigateToLayoutSettingsPage() {
    appRouter.push(SettingsSubRoutes.displayLayout);
  }

  // 跳转到导航排序设置页
  static void navigateToNavigationOrderSettingsPage() {
    appRouter.push(SettingsSubRoutes.displayNavigationOrder);
  }

  /// 列表上点开一条本地视频（本机文件墙、本机目录页、下载列表）。
  ///
  /// Quest 上沉浸场景活着时**不进本地播放页**，直接交给空间播放器（用户 2026-11-05）；
  /// 交付期间全局罩子转圈（`XrHandoffOverlay`），退出空间回到这张列表。交不出去才退回
  /// [navigateToLocalVideoPlayerPage]，页面会把原因摆出来。其余设备行为与它一字不差。
  ///
  /// ⛔ 只给「用户在列表上点」用。沉浸结束后的回页（`XrImmersiveService._navigateToPlayback`）
  /// 必须直接开页面，走这里会又交回空间，退不出来。
  ///
  /// 有补帧成品时默认打开成品（见 [FrameInterpService.preferredPlaybackPath]）；
  /// [original] 为 true 时照原样打开片源，只有菜单里的「播放原视频」传它。
  static Future<void> openLocalVideo({
    required String localPath,
    DownloadTask? task,
    List<DownloadTask>? allQualityTasks,
    String? localLibraryItemId,
    PlaybackQueueRef? playbackQueueRef,
    bool original = false,
  }) async {
    if (!original) {
      localPath = FrameInterpService.preferredPlaybackPath(localPath);
    }
    if (Get.isRegistered<XrImmersiveService>()) {
      final xr = Get.find<XrImmersiveService>();
      if (xr.available.value) {
        PlaybackQueue? queue;
        if (playbackQueueRef != null &&
            Get.isRegistered<PlaybackQueueService>()) {
          queue = PlaybackQueueService.to.byId(playbackQueueRef.queueId);
        }
        final result = await xr.presentLocalTarget(
          LocalPlaybackTarget(
            localPath: localPath,
            task: task,
            localLibraryItemId: localLibraryItemId,
            allQualityTasks: allQualityTasks ?? const <DownloadTask>[],
          ),
          queue: queue,
          queueItemId: playbackQueueRef?.currentItemId,
        );
        if (result != XrLocalPresentResult.failed) return;
        LogUtils.w('本地视频直接交给空间失败，退回本地播放页', 'NaviService');
      }
    }
    navigateToLocalVideoPlayerPage(
      localPath: localPath,
      task: task,
      allQualityTasks: allQualityTasks,
      localLibraryItemId: localLibraryItemId,
      playbackQueueRef: playbackQueueRef,
    );
  }

  /// 跳转到本地视频播放页面（从下载任务 / 本地库进入）
  ///
  /// [playbackQueueRef] 是那个池的引用（从下载列表、本机文件墙进来时带上）：
  /// 本地播放页的路由 id 只是个 `local_xxx` 占位，池的游标只能靠这个 ref 里的
  /// `currentItemId` 带过去——见 `PlaybackQueueNavigator`。
  ///
  /// [localLibraryItemId] 只有本机文件那一路会给，详情页据此记进度。
  static void navigateToLocalVideoPlayerPage({
    required String localPath,
    DownloadTask? task,
    List<DownloadTask>? allQualityTasks,
    String? localLibraryItemId,
    PlaybackQueueRef? playbackQueueRef,
  }) {
    // ⛔ 池引用没建起来时（本机文件那一路可能因为读库出错拿不到池）也要用稳定 id：
    // 退回随机 uuid 的话，详情页那道"同一视频不重复入栈"的守卫认不出自己，
    // 同一个文件连点两下会叠两层播放器——而两层都在往**同一条**
    // `local_media_progress` 里写进度，后关的那层把先关的那层覆盖掉。
    final stableId =
        playbackQueueRef?.currentItemId ?? localLibraryItemId?.trim();
    final routeVideoId = stableId != null && stableId.isNotEmpty
        ? localVideoRouteId(stableId)
        : 'local_${Uuid().v4()}';

    appRouter.push(
      '/video_detail/$routeVideoId',
      extra: VideoDetailExtra(
        localPath: localPath,
        localTask: task,
        localAllQualityTasks: allQualityTasks,
        localLibraryItemId: localLibraryItemId,
        playbackQueueRef: playbackQueueRef,
      ),
    );
    _ensureAndroidBackDispatcherPriority('push video_detail/$routeVideoId');
  }

  /// 跳转到本地视频播放页面（从系统「用其他应用打开」/ 深链进来的**任意文件**）。
  ///
  /// ⛔ 这条路发的是**随机**路由 id，而且这是对的：这种文件不在本地库里，没有
  /// 任何可记的身份，也就没有进度可续、没有"同一条"可认。库里的文件走
  /// [navigateToLocalVideoPlayerPage]，那边发的是 `local_<稳定 id>`。
  static void navigateToLocalVideoPlayerPageFromPath(String filePath) {
    final routeVideoId = 'local_${Uuid().v4()}';

    appRouter.push(
      '/video_detail/$routeVideoId',
      extra: VideoDetailExtra(localPath: filePath),
    );
    _ensureAndroidBackDispatcherPriority('push video_detail/$routeVideoId');
  }
}
