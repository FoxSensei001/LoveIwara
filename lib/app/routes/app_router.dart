import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:i_iwara/app/routes/home_shell_navigation.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/services/overlay_tracker.dart';
import 'package:i_iwara/app/services/page_departure_guard.dart';
import 'package:i_iwara/app/models/message_and_conversation.model.dart';
import 'package:i_iwara/app/models/forum.model.dart';
import 'package:i_iwara/app/models/inner_playlist.model.dart';
import 'package:i_iwara/app/models/post.model.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/models/image.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/models/video_fullscreen_handoff.model.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/models/iwara_news.model.dart';
import 'package:i_iwara/app/utils/iwara_deep_link_utils.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/horizontial_image_list.dart';
import 'package:i_iwara/utils/logger_utils.dart';

// 页面相关的 import
import 'package:i_iwara/app/ui/pages/home/home_shell_scaffold.dart';
import 'package:i_iwara/app/ui/pages/popular_media_list/popular_video_list_page.dart';
import 'package:i_iwara/app/ui/pages/popular_media_list/popular_gallery_list_page.dart';
import 'package:i_iwara/app/ui/pages/subscriptions/subscriptions_page.dart';
import 'package:i_iwara/app/ui/pages/community/community_page.dart';
import 'package:i_iwara/app/ui/pages/home_page.dart';
import 'package:i_iwara/app/ui/pages/news/news_detail_page.dart';
import 'package:i_iwara/app/ui/pages/first_time_setup/first_time_setup_page.dart';
import 'package:i_iwara/app/ui/pages/login/login_page_wrapper.dart';
import 'package:i_iwara/app/ui/pages/sign_in/sing_in_page.dart';
import 'package:i_iwara/app/ui/pages/video_detail/video_detail_page_v2.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/player/video_gesture_guide_page.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/player/quest_gesture_guide_content.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/gallery_detail_page.dart';
import 'package:i_iwara/app/ui/pages/author_profile/author_profile_page.dart';
import 'package:i_iwara/app/ui/pages/search/search_page.dart';
import 'package:i_iwara/app/ui/pages/search/search_result.dart';
import 'package:i_iwara/app/ui/pages/play_list/play_list_detail.dart';
import 'package:i_iwara/app/ui/widgets/fade_branch_container.dart';
import 'package:i_iwara/app/ui/pages/play_list/play_list.dart';
import 'package:i_iwara/app/ui/pages/favorites/my_favorites.dart';
import 'package:i_iwara/app/ui/pages/friends/friends_page.dart';
import 'package:i_iwara/app/ui/pages/history/history_list_page.dart';
import 'package:i_iwara/app/models/playback_queue.dart';
import 'package:i_iwara/app/ui/pages/watch_later/watch_later_page.dart';
import 'package:i_iwara/app/ui/pages/settings/ai_provider_detail_page.dart';
import 'package:i_iwara/app/ui/pages/settings/settings_page.dart';
import 'package:i_iwara/app/ui/pages/settings/settings_section.dart';
import 'package:i_iwara/app/ui/pages/settings/google_translation_settings_page.dart';
import 'package:i_iwara/app/ui/pages/settings/history_update_logs_page.dart';
import 'package:i_iwara/app/ui/pages/settings/log_viewer_page.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/deeplx_translation_setting_widget.dart';
import 'package:i_iwara/app/ui/pages/download/download_task_list_page.dart';
import 'package:i_iwara/app/ui/pages/frame_interp/frame_interp_remote_page.dart';
import 'package:i_iwara/app/ui/pages/frame_interp/frame_interp_task_list_page.dart';
import 'package:i_iwara/app/ui/pages/local_media/downloaded_gallery_browse_page.dart';
import 'package:i_iwara/app/ui/pages/local_media/local_folder_browse_page.dart';
import 'package:i_iwara/app/ui/pages/local_media/local_folder_route.dart';
import 'package:i_iwara/app/ui/pages/local_media/local_home_page.dart';
import 'package:i_iwara/app/ui/pages/download/gallery_download_task_detail_page.dart';
import 'package:i_iwara/app/ui/pages/notifications/notification_list_page.dart';
import 'package:i_iwara/app/ui/pages/conversation/conversation_page.dart';
import 'package:i_iwara/app/ui/pages/conversation/widgets/message_list_widget.dart';
import 'package:i_iwara/app/ui/pages/poll_detail/poll_detail_page.dart';
import 'package:i_iwara/app/ui/pages/post_detail/post_detail_page.dart';
import 'package:i_iwara/app/ui/pages/forum/thread_list_page.dart';
import 'package:i_iwara/app/ui/pages/forum/thread_detail_page.dart';
import 'package:i_iwara/app/ui/pages/tag_videos/tag_video_list_page.dart';
import 'package:i_iwara/app/ui/pages/tag_videos/tag_gallery_list_page.dart';
import 'package:i_iwara/app/ui/pages/follows/follows_page.dart';
import 'package:i_iwara/app/ui/pages/favorite/favorite_list_page.dart';
import 'package:i_iwara/app/ui/pages/favorite/favorite_folder_detail_page.dart';
import 'package:i_iwara/app/ui/pages/tag_blacklist/tag_blacklist_page.dart';
import 'package:i_iwara/app/ui/pages/favorite_tags/favorite_tags_page.dart'
    show FavoriteIwaraTagsPage, FavoriteOreno3dTagsPage;
import 'package:i_iwara/app/ui/pages/profile/personal_profile_page.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/gallery_up_next.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/my_gallery_photo_view_wrapper.dart';
import 'package:i_iwara/app/ui/pages/emoji_library/emoji_library_page.dart';
import 'package:i_iwara/app/ui/pages/settings/layout_settings_page.dart';
import 'package:i_iwara/app/ui/pages/settings/navigation_order_settings_page.dart';
import 'package:i_iwara/common/gallery_image_quality.dart';
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/common/enums/filter_enums.dart';

/// 全局 RouteObserver，供实现 RouteAware 的页面使用（例如视频详情页等）。
final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();
final NavigatorObserver navigationRootObserver = _NavigationLogObserver('root');
final NavigatorObserver navigationShellObserver = _NavigationLogObserver(
  'shell',
);

/// 上一次 Shell builder 看到的分支索引。
int? _lastShellBranchIndex;

/// 离开「本机文件」栏目时清掉后台派生队列。
///
/// ⛔ 挂在这里而不是 `LocalHomePage.dispose`：它在 `StatefulShellBranch` 里，
/// 切底部栏目时整棵子树保活，`dispose` 永远不来，接在那里的清理一次都不会跑。
/// 分支索引也不能读 `AppService.currentIndex`，那个值有好几处各自写，不保证和
/// 真实分支同步；Shell builder 每次导航都拿到 go_router 权威的
/// `navigationShell.currentIndex`，所以在这里判「从 localMedia 切走」这条边。
///
/// 只清**后台**队列：前台是用户视野里卡片请求的，回到栏目时它们会重新发起。
/// 从本机文件点开视频不会触发这里（分支没变），那种情况由播放器页的
/// pause/resumeBackground 负责。
///
/// builder 在 build 阶段调用，不能在里面直接改状态，所以推迟到帧后执行。
void _onShellBranchMaybeChanged(int index) {
  final previous = _lastShellBranchIndex;
  _lastShellBranchIndex = index;
  final localBranch = HomeShellNavigation.branchIndexByKey['localMedia'];
  if (previous == null || previous == index || previous != localBranch) return;
  WidgetsBinding.instance.addPostFrameCallback((_) {
    LocalMediaDerivationService.maybe?.clearBackground();
  });
}

/// 全局根 Navigator 的 key，用于访问根导航的 context。
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

/// Home Shell（包含 NavigationRail + BottomNav Scaffold）的 Navigator key。
/// 详情页会推入到这个 Navigator 中，从而保持 Shell 结构一直可见。
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey<NavigatorState>();

/// 设置树（`/settings/**`）那层嵌套 Shell 的 Navigator key。
///
/// 设置的分区页 / 三级页都推入这个 Navigator，宽屏时它就是右栏，左栏由
/// [SettingsShell] 常驻渲染（不是路由，所以切分区时左栏不参与转场）。
///
/// [PopCoordinator] 靠这个 key 判断「设置内部还能不能退一层」——它替代了历史上
/// `SettingsPage.canPopInternally()` 那个基于 Widget 静态单例的特例：
/// 同样是一个 GlobalKey 的 `canPop()`，无状态、无生命周期，和
/// [rootNavigatorKey] / [shellNavigatorKey] 完全同构。
final GlobalKey<NavigatorState> settingsShellNavigatorKey =
    GlobalKey<NavigatorState>();

/// 按分支索引获取对应的首页栏目页 Widget（实现了 [HomeWidgetInterface]）。
/// 分支顺序与下方 [StatefulShellRoute] 的 branches 一一对应：
/// 0=视频 1=图集 2=订阅 3=社区（论坛 + 新闻） 4=本机文件。
Widget? _homeBranchWidget(int branchIndex) {
  switch (branchIndex) {
    case 0:
      return PopularVideoListPage.globalKey.currentWidget;
    case 1:
      return PopularGalleryListPage.globalKey.currentWidget;
    case 2:
      return SubscriptionsPage.globalKey.currentWidget;
    case 3:
      return CommunityPage.globalKey.currentWidget;
    case 4:
      return LocalHomePage.globalKey.currentWidget;
    default:
      return null;
  }
}

/// 当用户在底部/侧边导航栏再次点击“当前所在栏目”时调用：
/// 触发该栏目页回到顶部并重新加载当前子 tab（已访问过的其他子 tab 也会在下次切换时刷新）。
void refreshHomeBranch(int branchIndex) {
  final widget = _homeBranchWidget(branchIndex);
  if (widget is HomeWidgetInterface) {
    (widget as HomeWidgetInterface).refreshCurrent();
  }
}

/// 详情页顶部「回到主页」：回到与当前内容**同类**的那个首页页签。
///
/// 落点判定收口在 [HomeShellNavigation.homeBranchKeyForMedia]（那里写了为什么
/// 不需要在进详情时记住来路）。这里只负责两件事：
///
/// 1. 订阅栏还要再落到「视频 / 图库」中对应的那一半——先切子页签再换路由，
///    栏目淡入时就已经在正确的那半上；
/// 2. 用 `go()` 而**不是** `goBranch()`：详情页是压在 Shell 的 Navigator 上的，
///    `goBranch` 只换栏目、不会把压在上面的详情页弹掉。
void goHomeForMedia(MediaType type) {
  final appService = Get.find<AppService>();
  final int originBranch =
      appService.navigationShell?.currentIndex ?? appService.currentIndex;
  final String targetKey = HomeShellNavigation.homeBranchKeyForMedia(
    HomeShellNavigation.keyForBranchIndex(originBranch),
    isGallery: type == MediaType.IMAGE,
  );

  if (targetKey == 'subscription') {
    SubscriptionsPage.showMediaTab(type);
  }

  appRouter.go(HomeShellNavigation.pathForKey(targetKey));
  appService.currentIndex = HomeShellNavigation.branchIndexForKey(targetKey);
}

/// 构建一个全站二级页的标准 `Page`：所有平台统一走框架默认的 [MaterialPage]，
/// 转场与返回手势全部交给框架——iOS / macOS 由主题里的
/// `CupertinoPageTransitionsBuilder` 接管（原生边缘侧滑手势 + 框架调校好的松手
/// 收尾动画），Android 是 predictive back，桌面是 Zoom。
///
/// # 为什么不再用 `swipeable_page_route` 做「整页跟手侧滑」（2026-09 移除）
///
/// 那套实现在 iOS 上把松手后的收尾动画做成了「瞬间完成」：包 0.4.8 复制的
/// `_CupertinoBackGestureController.dragEnd` 是框架 2024-08（#153765）重调**之前**
/// 的旧版，判定退出后用 `Curves.fastLinearToSlowEaseIn`（Cubic(0.18, 1.0, 0.04,
/// 1.0)，初始斜率十几倍于原生）补完剩余距离——前两三帧就走完九成，之后几百毫秒
/// 只是缓慢爬行，上下两页（下页视差跟随同一个 controller 值）一起「啪」地到位，
/// 没有原生转场的衔接感。而 video_detail 这类走 `builder:` 默认 [MaterialPage] 的
/// 页面用的是框架原生手势（固定 350ms + 实测拟合曲线），手感一直是正的。与其
/// fork 包同步参数，不如退回框架默认；代价是手势区从全屏缩回最左边缘。
///
/// 页面上的 [PopScope] / PopCoordinator 返回拦截对原生边缘手势同样生效
/// （`canPop: false` 时手势不响应），选择态、播放页全屏那层拦截不受影响。
Page<void> buildDefaultPage(GoRouterState state, Widget child) {
  return MaterialPage<void>(
    key: state.pageKey,
    name: state.name ?? state.fullPath,
    arguments: state.extra,
    child: child,
  );
}

/// 全局唯一的 GoRouter 实例。
final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  observers: [
    OverlayTracker.root,
    PageDepartureGuard.root,
    navigationRootObserver,
  ],
  onException: (context, state, router) {
    final normalizedLocation = IwaraDeepLinkUtils.normalizeToAppLocation(
      state.uri,
    );
    if (normalizedLocation != null) {
      LogUtils.i(
        '将外部 deeplink 归一化为应用内路由: ${state.uri} -> $normalizedLocation',
        'AppRouter',
      );
      router.go(normalizedLocation);
      return;
    }

    LogUtils.e(
      'GoRouter 未匹配到路由: ${state.uri}',
      tag: 'AppRouter',
      error: state.error,
    );
    router.go('/');
  },
  redirect: _guardRedirect,
  routes: [
    // 首次启动设置页 —— 顶层路由，不在 Shell 中
    GoRoute(
      path: '/first_time_setup',
      name: 'first_time_setup',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const FirstTimeSetupPage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),

    // 登录 / 注册页 —— 顶层路由，不在 Shell 中
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/sign_in',
      name: 'sign_in',
      builder: (context, state) => const SignInPage(),
    ),

    // 手势指引 —— 顶层全屏路由，不在 Shell 中；Quest 图库入口预选图库页签
    GoRoute(
      path: '/video_gesture_guide',
      name: 'video_gesture_guide',
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        fullscreenDialog: true,
        child: VideoGestureGuidePage(
          initialQuestMedia: state.uri.queryParameters['media'] == 'gallery'
              ? QuestGuideMedia.gallery
              : QuestGuideMedia.video,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    ),

    // ====================================================================
    // 外层 ShellRoute：提供带 NavigationRail + BottomNav 的整体框架。
    // 详情页会推入到该 Shell 的 Navigator 中，从而让框架（包含 NavigationRail）
    // 始终保持可见。
    // ====================================================================
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      observers: [
        OverlayTracker.shell,
        PageDepartureGuard.shell,
        routeObserver,
        navigationShellObserver,
      ],
      // go_router 17 起该值默认 true：会把 GoRouter 的根观察者（OverlayTracker.root、
      // navigationRootObserver）额外挂到本 Shell 的 Navigator 上。而 OverlayTracker
      // 的 root/shell 两个实例共享同一个静态计数器，shell 内弹层会被重复计数。
      // 保持 false 以维持「根与 shell 观察者各管一个 Navigator」的既有分工。
      notifyRootObserver: false,
      builder: (context, state, child) {
        return HomeShellScaffold(currentPath: state.uri.path, child: child);
      },
      routes: [
        // 内层 StatefulShellRoute：各 Tab 状态保留的切换。
        // 容器不用默认 indexedStack（硬切），换成 FadeBranchContainer：
        // 切分支时新页在旧页上方轻淡入（Telegram 式）。
        StatefulShellRoute(
          // 同上：避免根观察者被重复挂载到各分支 Navigator。
          notifyRootObserver: false,
          builder: (context, state, navigationShell) {
            // 存储 shell 引用，供 HomeShellScaffold 使用 goBranch()
            // 从 NavigationRail/BottomNav 进行 Tab 切换。
            Get.find<AppService>().navigationShell = navigationShell;
            _onShellBranchMaybeChanged(navigationShell.currentIndex);
            return navigationShell;
          },
          navigatorContainerBuilder: (context, navigationShell, children) =>
              FadeBranchContainer(
                currentIndex: navigationShell.currentIndex,
                children: children,
              ),
          branches: [
            // 分支 0：视频（热门视频）
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/',
                  name: 'popular_videos',
                  builder: (context, state) => Obx(() {
                    final homeContentVersion =
                        Get.find<AppService>().homeContentVersion;
                    return PopularVideoListPage(
                      key: PopularVideoListPage.globalKey,
                      contentResetVersion: homeContentVersion,
                    );
                  }),
                ),
              ],
            ),
            // 分支 1：图集
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/gallery',
                  name: 'gallery',
                  builder: (context, state) => Obx(() {
                    final homeContentVersion =
                        Get.find<AppService>().homeContentVersion;
                    return PopularGalleryListPage(
                      key: PopularGalleryListPage.globalKey,
                      contentResetVersion: homeContentVersion,
                    );
                  }),
                ),
              ],
            ),
            // 分支 2：订阅
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/subscriptions',
                  name: 'subscriptions',
                  builder: (context, state) => Obx(() {
                    final homeContentVersion =
                        Get.find<AppService>().homeContentVersion;
                    final currentSite = Get.find<AppService>().currentSiteMode;
                    return SubscriptionsPage(
                      key: SubscriptionsPage.globalKey,
                      site: currentSite,
                      contentResetVersion: homeContentVersion,
                    );
                  }),
                ),
              ],
            ),
            // 分支 3：社区（论坛 + 新闻）
            //
            // 两者原本各占一个 branch，底栏因此要摆 5 个 tab + 1 个搜索圆钮
            // 共 6 个元素，太挤。现在合成一个 branch，页内用 header 上的
            // 目的地下拉在「论坛 / 新闻·更新 / 新闻·文章 / 新闻·广播」之间切，
            // 两个子页都在同一棵子树里保活（见 community_page.dart）。
            //
            // `/forum` 与 `/news` 仍然可用——它们被下面的 redirect 路由折叠到
            // 这里，老的深链 / 分享链接 / AndroidManifest 里的 App Links 不受影响。
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/community',
                  name: 'community_home',
                  builder: (context, state) => Obx(() {
                    final homeContentVersion =
                        Get.find<AppService>().homeContentVersion;
                    return CommunityPage(
                      key: CommunityPage.globalKey,
                      contentResetVersion: homeContentVersion,
                      initialDestination: CommunityDestination.fromQuery(
                        tab: state.uri.queryParameters['tab'],
                        newsCategory:
                            IwaraDeepLinkUtils.resolveNewsCategoryType(
                              state.uri.queryParameters['category'],
                            ),
                      ),
                      initialNewsLanguage:
                          IwaraDeepLinkUtils.resolveNewsLanguage(
                            state.uri.queryParameters['lang'],
                          ),
                    );
                  }),
                ),
              ],
            ),
            // 分支 4：本机文件
            //
            // 这一栏的浏览模型是目录树，不是信息流，所以它不能再当「视频栏里的
            // 一个数据源」——那样用户点一下目录期待进去，却只能换掉整屏列表。
            // 根页 `/local` 是文件管理器的「设备根」，往下每一层走
            // `/local/browse`（压在同一只 Shell Navigator 上，导航栏保持可见）。
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/local',
                  name: 'local_home',
                  builder: (context, state) => Obx(() {
                    final homeContentVersion =
                        Get.find<AppService>().homeContentVersion;
                    return LocalHomePage(
                      key: LocalHomePage.globalKey,
                      contentResetVersion: homeContentVersion,
                    );
                  }),
                ),
              ],
            ),
          ],
        ),

        // ---- 老栏目路径 -> 社区栏目（保深链兼容，不建页面只做重定向） ----
        //
        // 注意：`/news/:postId`（新闻详情）是另一条独立路由，路径不同，
        // 不会被这里吃掉。
        GoRoute(
          path: '/forum',
          redirect: (context, state) => HomeShellNavigation.legacyTabLocation(
            'forum',
            state.uri.queryParameters,
          ),
        ),
        GoRoute(
          path: '/news',
          redirect: (context, state) => HomeShellNavigation.legacyTabLocation(
            'news',
            state.uri.queryParameters,
          ),
        ),

        // ========== 详情类页面（挂在 Shell 内部，导航栏保持可见） ==========

        // 本机目录浏览：`/local` 那一栏往下的每一层都走这条路由。
        //
        // ⛔ 目录的相对路径走 query 不走 path 段——它天然带 `/`
        //（`番剧/进击的巨人/第一季`），塞进 path 会被当成多级路由拆开。
        // 地址口径只此一份，见 [LocalFolderRoute]。
        GoRoute(
          path: LocalFolderRoute.path,
          name: LocalFolderRoute.name,
          pageBuilder: (context, state) {
            final parsed = LocalFolderRoute.parse(state.uri.queryParameters);
            if (parsed == null) {
              // 没有 source 就没有目录可言（多半是手敲或过期的深链）。
              // 退回本机文件栏目的根，而不是画一屏错误。
              return buildDefaultPage(state, const LocalHomePage());
            }
            return buildDefaultPage(
              state,
              LocalFolderBrowsePage(
                sourceId: parsed.sourceId,
                relPath: parsed.relPath,
              ),
            );
          },
        ),

        // 本机已下载图库浏览：以沿用打开文件夹的形式浏览已下载图库。
        GoRoute(
          path: '/local/gallery_browse/:taskId',
          name: 'local_gallery_browse',
          pageBuilder: (context, state) {
            final taskId = state.pathParameters['taskId'];
            if (taskId == null || taskId.isEmpty) {
              return buildDefaultPage(state, const LocalHomePage());
            }
            return buildDefaultPage(
              state,
              DownloadedGalleryBrowsePage(taskId: taskId),
            );
          },
        ),

        // 图片浏览包装页 —— 挂在 Shell 内部，避免 root/shell 双栈竞争返回。
        GoRoute(
          path: '/photo_view_wrapper',
          name: 'photo_view_wrapper',
          pageBuilder: (context, state) {
            final extra = state.extra as PhotoViewExtra;
            return CustomTransitionPage(
              key: state.pageKey,
              opaque: false,
              barrierColor: Colors.transparent,
              child: buildPhotoViewWrapperChild(extra),
              transitionDuration: extra.instant
                  ? Duration.zero
                  : const Duration(milliseconds: 300),
              reverseTransitionDuration: const Duration(milliseconds: 300),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) =>
                      FadeTransition(opacity: animation, child: child),
            );
          },
        ),

        // 视频详情
        GoRoute(
          path: '/news/:postId',
          name: 'news_detail',
          pageBuilder: (context, state) {
            final postId = int.tryParse(state.pathParameters['postId'] ?? '');
            final postUrl = state.uri.queryParameters['url'];
            final extra = state.extra;
            final newsExtra = extra is NewsDetailExtra ? extra : null;
            final resolvedPostUrl = postUrl == null || postUrl.isEmpty
                ? newsExtra?.postUrl
                : postUrl;
            if (postId == null &&
                (resolvedPostUrl == null || resolvedPostUrl.isEmpty) &&
                newsExtra == null) {
              return buildDefaultPage(
                state,
                const Scaffold(body: Center(child: Text('Invalid news route'))),
              );
            }
            return buildDefaultPage(
              state,
              NewsDetailPage(
                postId: postId,
                postUrl: resolvedPostUrl,
                previewData: newsExtra,
              ),
            );
          },
        ),

        GoRoute(
          path: '/video_detail/:videoId',
          name: 'video_detail',
          builder: (context, state) {
            final videoId = state.pathParameters['videoId']!;
            final extra = state.extra;
            if (extra is VideoDetailExtra) {
              return MyVideoDetailPage(
                videoId: videoId,
                extData: extra.extData,
                localPath: extra.localPath,
                localTask: extra.localTask,
                localAllQualityTasks: extra.localAllQualityTasks,
                localLibraryItemId: extra.localLibraryItemId,
                innerPlaylistContext: extra.innerPlaylistContext,
                playbackQueueRef: extra.playbackQueueRef,
                skipWatchedInQueue: extra.skipWatchedInQueue,
                forceAutoPlay: extra.forceAutoPlay,
                forceEnterFullscreen: extra.forceEnterFullscreen,
                initialVideoInfo: extra.initialVideoInfo,
                fullscreenHandoff: extra.fullscreenHandoff,
              );
            }
            final extData = extra is Map<String, dynamic> ? extra : null;
            return MyVideoDetailPage(videoId: videoId, extData: extData);
          },
        ),

        // 图集详情
        GoRoute(
          path: '/gallery_detail/:galleryId',
          name: 'gallery_detail',
          builder: (context, state) {
            final galleryId = state.pathParameters['galleryId']!;
            final extra = state.extra;
            final galleryExtra = extra is GalleryDetailExtra ? extra : null;
            return GalleryDetailPage(
              imageModelId: galleryId,
              initialCoverUrl: galleryExtra?.coverUrl,
              initialTitle: galleryExtra?.title,
              initialImageCount: galleryExtra?.imageCount,
              initialAuthorId: galleryExtra?.authorId,
              initialAuthorName: galleryExtra?.authorName,
              initialAuthorUsername: galleryExtra?.authorUsername,
              initialAuthorAvatarUrl: galleryExtra?.authorAvatarUrl,
              initialAuthorRole: galleryExtra?.authorRole,
              initialAuthorPremium: galleryExtra?.authorPremium,
              extData: galleryExtra?.extData,
              playbackQueueRef: galleryExtra?.playbackQueueRef,
              preloadedDetail: galleryExtra?.preloadedDetail,
              initialImageId: galleryExtra?.initialImageId,
              presentInSpace: galleryExtra?.presentInSpace ?? false,
              openImageViewer: galleryExtra?.openImageViewer ?? false,
            );
          },
        ),

        // 作者主页
        GoRoute(
          path: '/author_profile/:userName',
          name: 'author_profile',
          builder: (context, state) {
            final username = state.pathParameters['userName']!;
            final extra = state.extra;
            final authorProfileExtra = extra is AuthorProfileExtra
                ? extra
                : null;
            return AuthorProfilePage(
              username: username,
              initialUser: authorProfileExtra?.initialUser,
              initialTabIndex:
                  IwaraDeepLinkUtils.resolveAuthorProfileInitialTabIndex(
                    state.uri.queryParameters['tab'],
                  ),
            );
          },
        ),

        // 搜索配置页
        GoRoute(
          path: '/search',
          name: 'search',
          pageBuilder: (context, state) {
            final extra = state.extra as SearchPageExtra?;
            return buildDefaultPage(
              state,
              SearchPage(
                userInputKeywords: extra?.userInputKeywords ?? '',
                initialSegment: extra?.initialSegment ?? SearchSegment.video,
                initialFilters: extra?.initialFilters,
                initialSort: extra?.initialSort,
                onSearch: extra?.onSearch,
              ),
            );
          },
        ),

        // 搜索结果页
        GoRoute(
          path: '/search_result',
          name: 'search_result',
          pageBuilder: (context, state) {
            final extra = state.extra as SearchResultExtra?;
            return buildDefaultPage(
              state,
              SearchResult(
                initialSearch: extra?.searchInfo ?? '',
                initialSegment: extra?.segment ?? SearchSegment.video,
                initialSearchType: extra?.searchType,
                extData: extra?.extData,
                initialFilters: extra?.filters,
                initialSort: extra?.sort,
              ),
            );
          },
        ),

        // 播放列表详情
        GoRoute(
          path: '/playlist_detail/:id',
          name: 'playlist_detail',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            final extra = state.extra as PlayListDetailExtra?;
            return PlayListDetailPage(
              playlistId: id,
              isMine: extra?.isMine ?? false,
            );
          },
        ),

        // 播放列表列表页
        GoRoute(
          path: '/play_list',
          name: 'play_list',
          builder: (context, state) {
            final extra = state.extra as PlayListExtra?;
            return PlayListPage(
              userId: extra?.userId ?? '',
              isMine: extra?.isMine ?? false,
            );
          },
        ),

        // 我的收藏
        GoRoute(
          path: '/favorite',
          name: 'favorite',
          builder: (context, state) => const MyFavorites(),
        ),

        // 好友列表
        GoRoute(
          path: '/friends',
          name: 'friends',
          builder: (context, state) => const FriendsPage(),
        ),

        // 历史记录列表
        GoRoute(
          path: '/history_list',
          name: 'history_list',
          builder: (context, state) => const HistoryListPage(),
        ),

        // 稍后再看（纯本地列表）
        GoRoute(
          path: '/watch_later',
          name: 'watch_later',
          builder: (context, state) => const WatchLaterPage(),
        ),

        // 旧路径兼容：外部 deeplink / 历史书签仍可能指向 /settings_page。
        GoRoute(
          path: '/settings_page',
          name: 'settings_page',
          redirect: (context, state) => kSettingsRootPath,
        ),

        // ========== 设置树：嵌套 Shell（宽屏双栏 / 窄屏单栏） ==========
        //
        // 分区页与三级页都是**真路由**，栈由 go_router 唯一持有：
        // 没有内部 _pageStack、没有 currentPage 索引、没有 PopScope 手工编排。
        // 平台差异表达成「这条路由注册不注册」（见 SettingsSection.isAvailable），
        // 而不是历史上那套 `ProxyUtil.isSupportedPlatform() ? 12 : 11` 的魔数索引。
        ShellRoute(
          navigatorKey: settingsShellNavigatorKey,
          // 同 Home Shell：避免根观察者被重复挂载导致 overlay 重复计数。
          notifyRootObserver: false,
          builder: (context, state, child) =>
              SettingsShell(location: state.uri.path, child: child),
          routes: [
            GoRoute(
              path: kSettingsRootPath,
              name: 'settings',
              pageBuilder: (context, state) => _buildSettingsPage(
                context,
                state,
                (_) => SettingsListPage(location: state.uri.path),
              ),
            ),
            for (final section in SettingsSection.values)
              if (section.isAvailable)
                GoRoute(
                  path: section.path,
                  name: section.routeName,
                  pageBuilder: (context, state) => _buildSettingsPage(
                    context,
                    state,
                    (isWide) => section.buildPage(isWideScreen: isWide),
                  ),
                  routes: _settingsSubRoutesOf(section),
                ),
          ],
        ),

        // 下载任务列表
        GoRoute(
          path: '/download_task_list',
          name: 'download_task_list',
          builder: (context, state) => const DownloadTaskListPage(),
        ),

        // 补帧任务列表
        GoRoute(
          path: '/frame_interp_task_list',
          name: 'frame_interp_task_list',
          builder: (context, state) => const FrameInterpTaskListPage(),
        ),
        // 局域网补帧（电脑：开放服务；手机：交给电脑）
        GoRoute(
          path: '/frame_interp_remote',
          name: 'frame_interp_remote',
          builder: (context, state) => const FrameInterpRemotePage(),
        ),

        // 图集下载任务详情
        GoRoute(
          path: '/gallery_download_task_detail/:taskId',
          name: 'gallery_download_task_detail',
          builder: (context, state) {
            final taskId = state.pathParameters['taskId']!;
            return GalleryDownloadTaskDetailPage(taskId: taskId);
          },
        ),

        // 通知列表
        GoRoute(
          path: '/notification_list',
          name: 'notification_list',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const NotificationListPage()),
        ),

        // 会话列表
        GoRoute(
          path: '/conversation',
          name: 'conversation',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const ConversationPage()),
        ),

        // 会话详情（消息列表）
        GoRoute(
          path: '/message_detail/:conversationId',
          name: 'message_detail',
          pageBuilder: (context, state) {
            final conversationId = state.pathParameters['conversationId']!;
            final conversation = _resolveConversationForMessageDetail(
              state,
              conversationId,
            );
            return buildDefaultPage(
              state,
              MessageListWidget(
                conversation: conversation,
                fromNarrowScreen: true,
              ),
            );
          },
        ),

        // 帖子详情
        GoRoute(
          path: '/post/:id',
          name: 'post_detail',
          pageBuilder: (context, state) {
            final id = state.pathParameters['id']!;
            final extra = state.extra;
            final postExtra = extra is PostDetailExtra ? extra : null;
            final initialPost =
                postExtra?.initialPost ?? (extra is PostModel ? extra : null);
            return buildDefaultPage(
              state,
              PostDetailPage(postId: id, initialPost: initialPost),
            );
          },
        ),

        // 投票
        GoRoute(
          path: '/poll/:id',
          name: 'poll_detail',
          pageBuilder: (context, state) => buildDefaultPage(
            state,
            PollDetailPage(pollId: state.pathParameters['id']!),
          ),
        ),

        // 论坛帖子列表
        GoRoute(
          path: '/forum_threads/:categoryId',
          name: 'forum_thread_list',
          pageBuilder: (context, state) {
            final categoryId = state.pathParameters['categoryId']!;
            final extra = state.extra as ForumThreadListExtra?;
            return buildDefaultPage(
              state,
              ThreadListPage(
                categoryId: categoryId,
                categoryName: extra?.categoryName ?? '',
              ),
            );
          },
        ),

        // 论坛帖子详情
        GoRoute(
          path: '/forum_threads/:categoryId/:threadId',
          name: 'forum_thread_detail',
          pageBuilder: (context, state) {
            final categoryId = state.pathParameters['categoryId']!;
            final threadId = state.pathParameters['threadId']!;
            final extra = state.extra;
            final threadExtra = extra is ForumThreadDetailExtra ? extra : null;
            final initialThread =
                threadExtra?.initialThread ??
                (extra is ForumThreadModel ? extra : null);
            return buildDefaultPage(
              state,
              ThreadDetailPage(
                categoryId: categoryId,
                threadId: threadId,
                initialThread: initialThread,
              ),
            );
          },
        ),

        // 标签视频列表
        GoRoute(
          path: '/tag_videos/:tagId',
          name: 'tag_videos',
          pageBuilder: (context, state) {
            final tag = _resolveTag(state);
            return buildDefaultPage(state, TagVideoListPage(tag: tag));
          },
        ),

        // 标签图集列表
        GoRoute(
          path: '/tag_galleries/:tagId',
          name: 'tag_galleries',
          pageBuilder: (context, state) {
            final tag = _resolveTag(state);
            return buildDefaultPage(state, TagGalleryListPage(tag: tag));
          },
        ),

        // 关注列表
        GoRoute(
          path: '/following_list/:userId',
          name: 'following_list',
          builder: (context, state) {
            final userId = state.pathParameters['userId']!;
            final extra = _resolveFollowsExtra(
              state,
              userId: userId,
              defaultIsFollowing: true,
              defaultInitialIndex: 0,
            );
            return FollowsPage(
              userId: userId,
              name: extra.name,
              username: extra.username,
              initIsFollowing: extra.initIsFollowing,
              initialIndex: extra.initialIndex,
            );
          },
        ),

        // 粉丝列表
        GoRoute(
          path: '/followers_list/:userId',
          name: 'followers_list',
          builder: (context, state) {
            final userId = state.pathParameters['userId']!;
            final extra = _resolveFollowsExtra(
              state,
              userId: userId,
              defaultIsFollowing: false,
              defaultInitialIndex: 1,
            );
            return FollowsPage(
              userId: userId,
              name: extra.name,
              username: extra.username,
              initIsFollowing: extra.initIsFollowing,
              initialIndex: extra.initialIndex,
            );
          },
        ),

        // 本地收藏夹列表
        GoRoute(
          path: '/local_favorite',
          name: 'local_favorite',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const FavoriteListPage()),
        ),

        // 本地收藏夹详情
        GoRoute(
          path: '/local_favorite_detail/:folderId',
          name: 'local_favorite_detail',
          pageBuilder: (context, state) {
            final folderId = state.pathParameters['folderId']!;
            final extra = state.extra as LocalFavoriteDetailExtra?;
            return buildDefaultPage(
              state,
              FavoriteFolderDetailPage(
                folderId: folderId,
                folderTitle: extra?.folderTitle,
              ),
            );
          },
        ),

        // 标签黑名单
        GoRoute(
          path: '/tag_blacklist',
          name: 'tag_blacklist',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const TagBlacklistPage()),
        ),

        // 收藏的 Iwara 标签管理
        GoRoute(
          path: '/favorite_iwara_tags',
          name: 'favorite_iwara_tags',
          builder: (context, state) => const FavoriteIwaraTagsPage(),
        ),

        // 收藏的 Oreno3d 标签管理（原作/角色/标签）
        GoRoute(
          path: '/favorite_oreno3d_tags',
          name: 'favorite_oreno3d_tags',
          builder: (context, state) => const FavoriteOreno3dTagsPage(),
        ),

        // 个人资料页
        GoRoute(
          path: '/personal_profile',
          name: 'personal_profile',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const PersonalProfilePage()),
        ),

        // 表情库
        GoRoute(
          path: '/emoji_library',
          name: 'emoji_library',
          pageBuilder: (context, state) =>
              buildDefaultPage(state, const EmojiLibraryPage()),
        ),
      ],
    ),
  ],
);

/// 构建一个设置树里的页面。
///
/// 转场分两档：
/// - 窄屏走 [buildDefaultPage]，和全站其它二级页（视频详情 / 帖子详情
///   / 搜索结果…）**完全一致**。历史实现里那套设置页独有的「右滑入 + 底层左移
///   30% 视差」手写动画连同 `HorizontalDragGestureRecognizer` 一起删掉了。
/// - 宽屏只有右栏在动（左栏在 Shell builder 里，不参与路由转场），沿用原来
///   双栏 AnimatedSwitcher 的 200ms 横推观感。
///
/// 页面本体包一层 [Builder] 再读宽度：这样窗口 resize 时 `isWideScreen` 会跟着
/// 变，而不是被冻结在 push 那一刻。
///
/// 外面那层 [ColoredBox] 是必需的：设置各页的骨架 `GlassSettingsScaffold` 最终
/// 落到 `GlassHeaderOverlay`，那只是个 `Stack`，**自己不画底色**——静态时底色由
/// 双栏骨架/宿主 Scaffold 提供，看不出问题；可一旦进入路由转场，两张透明页会
/// 直接叠在一起，上一页的内容透过来就是「视觉残留」。M3 下
/// `canvasColor == scaffoldBackgroundColor == colorScheme.surface`，所以这里补
/// 的底色和原本透出来的完全一致，静态观感不变。
Page<void> _buildSettingsPage(
  BuildContext context,
  GoRouterState state,
  Widget Function(bool isWideScreen) builder,
) {
  final Widget child = Builder(
    builder: (context) => ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: builder(
        MediaQuery.sizeOf(context).width > kSettingsTwoPaneBreakpoint,
      ),
    ),
  );

  final bool isWide =
      MediaQuery.sizeOf(context).width > kSettingsTwoPaneBreakpoint;
  if (!isWide) {
    return buildDefaultPage(state, child);
  }

  return CustomTransitionPage<void>(
    key: state.pageKey,
    name: state.name ?? state.fullPath,
    arguments: state.extra,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    child: child,
    transitionsBuilder: _settingsPaneTransition,
  );
}

/// 宽屏右栏的转场：M3 fade-through + 一小段 X 位移（横向平级切换的原生手法）。
///
/// 关键是**出场页也要动**。此前只给入场页做了整幅横推、出场页原地不动，于是切
/// 分区时旧页会一直杵在下面直到新页盖满——读起来就是「上一页的残留」。这里让
/// 旧页先淡出（前 40%）、新页后淡入（后 60%），中间那一小段露出的是同色底，
/// 两页内容不会在半透明状态下互相叠加。
Widget _settingsPaneTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  const double shift = 0.04;

  // 出场：有新页压上来时，本页向左让位并淡出。
  final Animation<Offset> outgoingSlide =
      Tween<Offset>(begin: Offset.zero, end: const Offset(-shift, 0)).animate(
        CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeInCubic),
      );
  final Animation<double> outgoingFade = Tween<double>(begin: 1, end: 0)
      .animate(
        CurvedAnimation(
          parent: secondaryAnimation,
          curve: const Interval(0, 0.4, curve: Curves.easeOut),
        ),
      );

  // 入场：从右侧一小段位移滑入并淡入。
  final Animation<Offset> incomingSlide = Tween<Offset>(
    begin: const Offset(shift, 0),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
  final Animation<double> incomingFade = CurvedAnimation(
    parent: animation,
    curve: const Interval(0.4, 1, curve: Curves.easeIn),
  );

  return SlideTransition(
    position: outgoingSlide,
    child: FadeTransition(
      opacity: outgoingFade,
      child: SlideTransition(
        position: incomingSlide,
        child: FadeTransition(opacity: incomingFade, child: child),
      ),
    ),
  );
}

GoRoute _settingsSubRoute(
  String path,
  String name,
  Widget Function(bool isWideScreen) builder,
) => GoRoute(
  path: path,
  name: name,
  pageBuilder: (context, state) => _buildSettingsPage(context, state, builder),
);

/// 带路径参数的三级页（AI 供应商详情那条）。
///
/// 单开一个而不是给 [_settingsSubRoute] 加个可空参数，是因为绝大多数三级页
/// 压根不需要 state，让它们每个都接一个用不上的入参只会让调用点更难读。
GoRoute _settingsSubRouteWithState(
  String path,
  String name,
  Widget Function(GoRouterState state, bool isWideScreen) builder,
) => GoRoute(
  path: path,
  name: name,
  pageBuilder: (context, state) =>
      _buildSettingsPage(context, state, (isWide) => builder(state, isWide)),
);

/// 分区页下面的三级页。路径即层级，宽窄屏走同一条路由
/// （历史实现是「宽屏塞进右栏内部 Navigator、窄屏 push 到 Shell 顶层」两套实现）。
List<RouteBase> _settingsSubRoutesOf(SettingsSection section) =>
    switch (section) {
      SettingsSection.translation => [
        _settingsSubRoute(
          'google',
          'settings_translation_google',
          (isWide) => GoogleTranslationSettingsPage(isWideScreen: isWide),
        ),
        _settingsSubRoute(
          'deeplx',
          'settings_translation_deeplx',
          (isWide) => DeepLXTranslationSettingsPage(isWideScreen: isWide),
        ),
      ],
      SettingsSection.display => [
        _settingsSubRoute(
          'layout',
          'settings_display_layout',
          (isWide) => LayoutSettingsPage(isWideScreen: isWide),
        ),
        // 两个入口（显示设置直接进 / 布局设置里再进）push 的是同一条路由，
        // `push` 只压一页，所以两条路径下的返回都停在各自的上一页。
        _settingsSubRoute(
          'navigation_order',
          'settings_display_navigation_order',
          (isWide) => NavigationOrderSettingsPage(isWideScreen: isWide),
        ),
      ],
      SettingsSection.ai => [
        _settingsSubRouteWithState(
          'provider/:id',
          'settings_ai_provider',
          (state, isWide) => AiProviderDetailPage(
            providerId: Uri.decodeComponent(state.pathParameters['id'] ?? ''),
            isWideScreen: isWide,
          ),
        ),
      ],
      SettingsSection.about => [
        _settingsSubRoute(
          'changelog',
          'settings_about_changelog',
          (_) => const HistoryUpdateLogsPage(),
        ),
      ],
      SettingsSection.diagnostics => [
        _settingsSubRoute(
          'logs',
          'settings_diagnostics_logs',
          (isWide) => LogViewerPage(isWideScreen: isWide),
        ),
      ],
      _ => const <RouteBase>[],
    };

class _NavigationLogObserver extends NavigatorObserver {
  _NavigationLogObserver(this.scope);

  final String scope;

  String _describeRoute(Route<dynamic>? route) {
    if (route == null) return 'null';
    final name = route.settings.name;
    return '${route.runtimeType}(name=$name, hash=${route.hashCode})';
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    LogUtils.d(
      '路由 didPush: scope=$scope, route=${_describeRoute(route)}, '
          'previous=${_describeRoute(previousRoute)}',
      'NavObserver',
    );
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    LogUtils.d(
      '路由 didPop: scope=$scope, route=${_describeRoute(route)}, '
          'previous=${_describeRoute(previousRoute)}',
      'NavObserver',
    );
    super.didPop(route, previousRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    LogUtils.d(
      '路由 didRemove: scope=$scope, route=${_describeRoute(route)}, '
          'previous=${_describeRoute(previousRoute)}',
      'NavObserver',
    );
    super.didRemove(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    LogUtils.d(
      '路由 didReplace: scope=$scope, new=${_describeRoute(newRoute)}, '
          'old=${_describeRoute(oldRoute)}',
      'NavObserver',
    );
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
  }
}

/// 路由重定向守卫：检查首次设置是否已完成。
String? _guardRedirect(BuildContext context, GoRouterState state) {
  try {
    final configService = Get.find<ConfigService>();
    final appService = Get.find<AppService>();
    final bool isFirstTimeSetupCompleted =
        configService[ConfigKey.FIRST_TIME_SETUP_COMPLETED];
    final preferredHomePath = appService.preferredHomePath;

    final isOnSetupPage = state.matchedLocation == '/first_time_setup';

    if (!isFirstTimeSetupCompleted && !isOnSetupPage) {
      LogUtils.i('首次设置未完成，重定向到首次设置页面', 'AppRouter');
      return '/first_time_setup';
    }

    if (isFirstTimeSetupCompleted && isOnSetupPage) {
      LogUtils.i('首次设置已完成，重定向到首页', 'AppRouter');
      return preferredHomePath;
    }

    if (isFirstTimeSetupCompleted &&
        state.matchedLocation == '/' &&
        preferredHomePath != '/') {
      // Redirect only once per app session, otherwise the Video tab (path '/'
      // in branch 0) would become unreachable when preferredHomePath != '/'.
      if (!appService.hasAppliedPreferredHomeRedirect) {
        appService.hasAppliedPreferredHomeRedirect = true;
        LogUtils.i('根据导航顺序重定向首页: / -> $preferredHomePath', 'AppRouter');
        return preferredHomePath;
      }
    }

    // Once we are away from '/', disable future preferred-home redirects.
    if (state.matchedLocation != '/' &&
        !appService.hasAppliedPreferredHomeRedirect) {
      appService.hasAppliedPreferredHomeRedirect = true;
    }
  } catch (e) {
    LogUtils.e('路由守卫检查首次设置状态出错', tag: 'AppRouter', error: e);
  }
  return null;
}

Tag _resolveTag(GoRouterState state) {
  final extra = state.extra;
  if (extra is Tag) return extra;

  final tagId = state.pathParameters['tagId'];
  if (tagId == null || tagId.isEmpty) {
    LogUtils.w('标签路由缺少 tagId，回退为空 Tag', 'AppRouter');
    return Tag(id: '', type: '');
  }

  LogUtils.w('标签路由缺少 Tag extra，使用 tagId=$tagId 回退构造 Tag', 'AppRouter');
  return Tag(id: tagId, type: '');
}

FollowsPageExtra _resolveFollowsExtra(
  GoRouterState state, {
  required String userId,
  required bool defaultIsFollowing,
  required int defaultInitialIndex,
}) {
  final extra = state.extra;
  if (extra is FollowsPageExtra) return extra;

  LogUtils.w('关注/粉丝路由缺少 FollowsPageExtra，使用 userId=$userId 回退构造', 'AppRouter');

  return FollowsPageExtra(
    name: userId,
    username: userId,
    initIsFollowing: defaultIsFollowing,
    initialIndex: defaultInitialIndex,
  );
}

ConversationModel _resolveConversationForMessageDetail(
  GoRouterState state,
  String conversationId,
) {
  final extra = state.extra;
  if (extra is ConversationModel) return extra;

  final now = DateTime.now();
  final fallbackUser = User(
    id: 'unknown',
    name: 'Unknown',
    username: 'unknown',
  );
  LogUtils.w(
    'message_detail 路由缺少 ConversationModel extra，使用 conversationId=$conversationId 回退构造会话',
    'AppRouter',
  );

  return ConversationModel(
    id: conversationId,
    createdAt: now,
    updatedAt: now,
    participants: [fallbackUser],
    lastMessage: MessageModel(
      id: 'fallback-$conversationId',
      conversation: conversationId,
      createdAt: now,
      updatedAt: now,
      user: fallbackUser,
    ),
  );
}

/// 按 [PhotoViewExtra] 建出大图页。
///
/// ⛔ 这里原来是 `Function.apply(MyGalleryPhotoViewWrapper.new, …)` 加两条
/// `catch (NoSuchMethodError / ArgumentError)` 兜底，而且**在两个文件里逐字节
/// 重复了两遍**（另一份在 `photo_view_wrapper_overlay.dart`）。构造函数就在同一
/// 个包里、编译期已知，反射调用唯一的作用是把「参数名对不上」从**编译期错误**
/// 降级成**运行期静默降级**——兜底那两支只传了五个参数，画质切换、清单同步、
/// Hero（当时还在）全都悄悄失效，一行日志都没有。直接构造即可：真出现签名漂移，编译就过
/// 不去。
Widget buildPhotoViewWrapperChild(PhotoViewExtra extra) {
  return MyGalleryPhotoViewWrapper(
    galleryItems: extra.imageItems,
    initialIndex: extra.initialIndex,
    menuItemsBuilder: extra.menuItemsBuilder,
    enableMenu: extra.enableMenu,
    standardGalleryItems: extra.standardImageItems,
    originalGalleryItems: extra.originalImageItems,
    initialQuality: normalizeGalleryImageQuality(extra.initialQuality),
    onQualityChanged: extra.onQualityChanged,
    onIndexChanged: extra.onIndexChanged,
    upNext: extra.upNext,
  );
}

// ========== 供复杂参数路由使用的额外数据类 ==========

class GalleryDetailExtra {
  final String? coverUrl;
  final String? title;
  final int? imageCount;
  final String? authorId;
  final String? authorName;
  final String? authorUsername;
  final String? authorAvatarUrl;
  final String? authorRole;
  final bool? authorPremium;
  final Map<String, dynamic>? extData;

  /// 图库池的引用（只有两个字符串，池的真身在 `PlaybackQueueService`）。
  ///
  /// 从「接着看」抽屉里点到下一个图库、或者从一个**有池可交接**的列表页进来时
  /// 带过来。为 null 就是"这次进来没有上下文"，详情页照常只提供稍后再看那一支。
  final PlaybackQueueRef? playbackQueueRef;

  /// 已经拉到手的那份完整详情。见 `NaviService.navigateToGalleryDetailPage`。
  final ImageModel? preloadedDetail;

  /// 进去就直接开到这张大图的**文件 id**。同上。
  final String? initialImageId;

  /// Quest：页面落地、详情到手就整本交给空间画廊（沉浸面板「接着看」里点的图库）。
  final bool presentInSpace;

  /// 详情到手就**自动开大图页**（从第一张开始）。
  ///
  /// 只有一条路会传 true：用户正在大图页里开「接着看」挑了下一个图库。那边的
  /// 语义对标播放器全屏连播——换一本不该把人踢回详情页，所以新页就位后要自己
  /// 把大图页再开起来（见 `GalleryUpNext`）。
  final bool openImageViewer;

  const GalleryDetailExtra({
    this.coverUrl,
    this.title,
    this.imageCount,
    this.authorId,
    this.authorName,
    this.authorUsername,
    this.authorAvatarUrl,
    this.authorRole,
    this.authorPremium,
    this.extData,
    this.playbackQueueRef,
    this.preloadedDetail,
    this.initialImageId,
    this.presentInSpace = false,
    this.openImageViewer = false,
  });
}

class AuthorProfileExtra {
  final User? initialUser;

  const AuthorProfileExtra({this.initialUser});
}

class VideoDetailExtra {
  final Map<String, dynamic>? extData;
  final String? localPath;
  final DownloadTask? localTask;
  final List<DownloadTask>? localAllQualityTasks;

  /// 本地库里这条文件的稳定 id（`local_media_items.id`）。
  ///
  /// ⛔ 与路由段上那个 `local_xxx` 是两回事：路由 id 只是"这是本地视频"的记号，
  /// 而进度、身份要认的是这个。只有从本地库进来时才有值。
  final String? localLibraryItemId;
  final InnerPlaylistContext? innerPlaylistContext;
  final bool forceAutoPlay;
  final bool forceEnterFullscreen;
  final Video? initialVideoInfo;
  final VideoFullscreenHandoff? fullscreenHandoff;

  /// 视频池的引用：**只有两个字符串**，池的真身与游标在
  /// `PlaybackQueueService` 里。刻意不传整份条目列表——那样池会随页面生灭，
  /// 分页翻到第 8 页的游标一销毁就得从头拉。
  final PlaybackQueueRef? playbackQueueRef;

  /// 续播时跳不跳过已看完的。由用户点播时所在的筛选 tab 决定
  /// （`全部` 不跳 / `未看完` 跳）。
  final bool skipWatchedInQueue;

  const VideoDetailExtra({
    this.extData,
    this.localPath,
    this.localTask,
    this.localAllQualityTasks,
    this.localLibraryItemId,
    this.innerPlaylistContext,
    this.playbackQueueRef,
    this.skipWatchedInQueue = false,
    this.forceAutoPlay = false,
    this.forceEnterFullscreen = false,
    this.initialVideoInfo,
    this.fullscreenHandoff,
  });
}

class PostDetailExtra {
  final PostModel? initialPost;

  const PostDetailExtra({this.initialPost});
}

class NewsDetailExtra {
  final int? postId;
  final String? postUrl;
  final String title;
  final String excerpt;
  final DateTime publishedAt;
  final DateTime updatedAt;
  final IwaraNewsLanguage language;
  final String? featuredImageUrl;
  final String heroTag;

  const NewsDetailExtra({
    this.postId,
    this.postUrl,
    required this.title,
    required this.excerpt,
    required this.publishedAt,
    required this.updatedAt,
    required this.language,
    this.featuredImageUrl,
    required this.heroTag,
  });
}

class ForumThreadListExtra {
  final String? categoryName;

  const ForumThreadListExtra({this.categoryName});
}

class ForumThreadDetailExtra {
  final ForumThreadModel? initialThread;

  const ForumThreadDetailExtra({this.initialThread});
}

class SearchPageExtra {
  final String userInputKeywords;
  final SearchSegment initialSegment;
  final List<Filter>? initialFilters;
  final String? initialSort;
  final Function(String, SearchSegment, List<Filter>, String)? onSearch;

  const SearchPageExtra({
    this.userInputKeywords = '',
    this.initialSegment = SearchSegment.video,
    this.initialFilters,
    this.initialSort,
    this.onSearch,
  });
}

class SearchResultExtra {
  final String searchInfo;
  final SearchSegment segment;
  final String? searchType;
  final Map<String, dynamic>? extData;
  final List<Filter>? filters;
  final String? sort;

  const SearchResultExtra({
    required this.searchInfo,
    required this.segment,
    this.searchType,
    this.extData,
    this.filters,
    this.sort,
  });
}

class PlayListDetailExtra {
  final bool isMine;
  const PlayListDetailExtra({this.isMine = false});
}

class PlayListExtra {
  final String userId;
  final bool isMine;
  const PlayListExtra({required this.userId, this.isMine = false});
}

class FollowsPageExtra {
  final String name;
  final String username;
  final bool initIsFollowing;
  final int initialIndex;

  const FollowsPageExtra({
    required this.name,
    required this.username,
    this.initIsFollowing = true,
    this.initialIndex = 0,
  });
}

class LocalFavoriteDetailExtra {
  final String? folderTitle;
  const LocalFavoriteDetailExtra({this.folderTitle});
}

class PhotoViewExtra {
  final List<ImageItem> imageItems;
  final int initialIndex;
  final List<MenuItem> Function(BuildContext context, ImageItem item)
  menuItemsBuilder;
  final bool enableMenu;
  final List<ImageItem>? standardImageItems;
  final List<ImageItem>? originalImageItems;
  final String initialQuality;
  final ValueChanged<String>? onQualityChanged;

  /// 大图页翻到第几张就回报一次。
  ///
  /// 图库详情页拿它把底下那条横向清单同步滚过去——大图页是**盖在**详情页上的
  /// 一层，不同步的话退出来清单还停在当初点进去的那张
  /// （见 `HorizontalImageListController`）。
  final ValueChanged<int>? onIndexChanged;

  /// **不要转场，直接就位**。
  ///
  /// 从预览弹窗「点开 / 拖出」一张图进来时用：那条路上屏幕已经被一帧「和大图页
  /// 长得一模一样」的画面钉住了（见 `media_preview_dialog.dart`），大图页再自己
  /// 淡入一次就是在那帧底下多演一遍——撤帧那一刻必然闪。
  final bool instant;

  /// 图库详情页手上那份「接着看」，只有从图库详情页开的大图页才有。
  /// 成因见 [GalleryUpNext]。
  final GalleryUpNext? upNext;

  const PhotoViewExtra({
    required this.imageItems,
    required this.initialIndex,
    required this.menuItemsBuilder,
    this.enableMenu = true,
    this.standardImageItems,
    this.originalImageItems,
    this.initialQuality = galleryImageQualityStandard,
    this.onQualityChanged,
    this.onIndexChanged,
    this.instant = false,
    this.upNext,
  });
}
