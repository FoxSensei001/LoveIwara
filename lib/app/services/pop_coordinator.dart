import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/services/app_lock_service.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/overlay_tracker.dart';
import 'package:i_iwara/app/utils/app_exit.dart';
import 'package:i_iwara/app/utils/exit_confirm_util.dart';
import 'package:i_iwara/utils/logger_utils.dart';

/// 统一的返回键协调器。
/// 用一个基于优先级的返回链替代 AppService.tryPop()：
///   1. 全局 Drawer 打开时 → 先关闭 Drawer
///   2. 有遮罩层（对话框 / BottomSheet 等）→ 关闭最顶部遮罩层
///   3. 设置树的嵌套 Navigator 可返回 → 先在设置内部退一层
///   4a. 根 GoRouter 路由可返回 → 优先弹出（全屏页等顶层包装）
///   4b. Shell Navigator 可返回 → 弹出 Shell 内部详情页
///   4c. GoRouter 还能返回 → 弹出其他根级路由
///   5. 都不能返回 → 二次确认后退出应用（5s 内再来一次才真退）
class PopCoordinator {
  PopCoordinator._();

  static ChildBackButtonDispatcher? _backDispatcher;
  static DateTime? _lastSystemBackConsumedAt;

  /// 防止 [handleBack] 重入。
  ///
  /// 触发场景：某个路由上同时挂了多个 [PopScope]（例如视频详情页自身的
  /// PopScope + 评论区 GridSpeedDial 内部的 PopScope）。当 GridSpeedDial 的
  /// 遮罩展开时，它的 PopScope 让路由 `popDisposition` 变为 doNotPop，于是
  /// [Navigator.maybePop] 会回调该路由上所有 PopScope 的 onPopInvoked。视频页
  /// PopScope 的兜底分支会再调用 `AppService.tryPop -> handleBack -> maybePop`，
  /// 从而无限循环把主线程卡死。首轮 maybePop 期间 GridSpeedDial 自己的
  /// onPopInvoked 已经把遮罩关掉了，后面那些重入忽略即可。
  ///
  /// ⛔ 光有这个同步标记拦不住：maybePop 先 `await willPop()` 才回调，那时
  /// handleBack 早已返回、标记已经放开。所以还要看 [_pendingMaybePops]。
  static bool _handlingBack = false;

  /// 还没走完的 maybePop 个数；PopScope 的回调都落在它大于 0 的这段时间里。
  static int _pendingMaybePops = 0;

  /// 本类里所有 maybePop 都从这里走，重入保护才罩得住它的异步回调。
  static void _maybePop(NavigatorState navigator) {
    _pendingMaybePops++;
    unawaited(
      navigator.maybePop().whenComplete(() {
        _pendingMaybePops--;
      }),
    );
  }

  /// 给返回手势用：等同按一次返回，让这条路由上的 PopScope 自己决定怎么办。
  ///
  /// 手势层不许直接调 `navigator.maybePop()`，理由见 [_handlingBack]。
  static void maybePop(NavigatorState navigator) {
    if (_handlingBack || _pendingMaybePops > 0 || _isAppLocked()) return;
    _maybePop(navigator);
  }

  /// Whether the last Android system back event was consumed by [PopCoordinator]
  /// very recently.
  ///
  /// This is used as a best-effort guard to prevent higher-level PopScopes from
  /// running their own "home root" back logic right after we already consumed
  /// the same system back (e.g. root-level overlay pop).
  static bool wasSystemBackConsumedRecently([
    Duration window = const Duration(milliseconds: 250),
  ]) {
    final t = _lastSystemBackConsumedAt;
    if (t == null) return false;
    return DateTime.now().difference(t) <= window;
  }

  static void _markSystemBackConsumed(String reason) {
    _lastSystemBackConsumedAt = DateTime.now();
    LogUtils.d('markSystemBackConsumed: reason=$reason', 'PopCoordinator');
  }

  /// 初始化系统返回键拦截。
  /// 必须在 [appRouter] 可用后调用一次（例如在 MyApp.initState 中）。
  ///
  /// 将一个 [ChildBackButtonDispatcher] 挂载到 GoRouter 的
  /// [RootBackButtonDispatcher] 上。子 dispatcher 会在自身回调 **之前**
  /// 先被检查，这样我们关闭遮罩层/抽屉的逻辑会先于 GoRouter 的路由弹出逻辑执行。
  static void init() {
    if (_backDispatcher != null) return; // already initialized
    _backDispatcher = ChildBackButtonDispatcher(appRouter.backButtonDispatcher);
    _backDispatcher!.addCallback(_handleSystemBack);
    // Defer takePriority() until after the first frame, because the Router
    // widget registers its callback on the BackButtonDispatcher during build.
    // Calling takePriority() before that triggers an assertion failure.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _backDispatcher?.takePriority();
    });
  }

  /// 在路由切换之后重新确认 ChildBackButtonDispatcher 的优先级。
  /// 某些根级路由切换（例如全屏页面的 push/pop）可能会临时抢走这个协调器的优先级。
  static void ensureDispatcherPriority(String reason) {
    final dispatcher = _backDispatcher;
    if (dispatcher == null) return;
    dispatcher.takePriority();
    LogUtils.d('ensureDispatcherPriority: reason=$reason', 'PopCoordinator');
  }

  /// 应用锁的锁屏正盖在所有东西上面吗？
  ///
  /// 锁屏是 `MaterialApp.router` 的 builder 里、Navigator **旁边**的一层
  /// Stack sibling，不是一条路由——它自己那个 `PopScope(canPop: false)`
  /// 因此拦不住任何东西：系统返回键照样落到底下的 GoRouter，在详情页锁上
  /// 再按返回，底层页面会被真的 pop 掉，解锁后人已经不在原来那一页了。
  /// 唯一够得着这条链路的地方就是返回键协调器本身。
  static bool _isAppLocked() {
    if (!Get.isRegistered<AppLockService>()) return false;
    return Get.find<AppLockService>().isLocked.value;
  }

  /// 系统返回键的回调，在 GoRouter 处理之前触发。
  static Future<bool> _handleSystemBack() async {
    // This is a new platform event. The marker only protects callbacks caused by
    // this dispatch; a second physical press must not inherit the previous one.
    _lastSystemBackConsumedAt = null;
    if (_isAppLocked()) {
      // 消费掉：锁屏期间返回键什么都不做，底层路由栈保持原样。
      _markSystemBackConsumed('appLocked');
      LogUtils.d('系统返回键：应用锁锁定中，直接消费', 'PopCoordinator');
      return true;
    }

    final consumed = tryCloseOverlayOrDrawer();
    final rootCanPop = rootNavigatorKey.currentState?.canPop() ?? false;
    final shellCanPop = shellNavigatorKey.currentState?.canPop() ?? false;
    final routerCanPop = appRouter.canPop();
    LogUtils.d(
      '系统返回键：已消费=$consumed, overlayCount=${OverlayTracker.instance.overlayCount}, '
          'rootCanPop=$rootCanPop, shellCanPop=$shellCanPop, routerCanPop=$routerCanPop',
      'PopCoordinator',
    );

    if (consumed) {
      _markSystemBackConsumed('tryCloseOverlayOrDrawer');
      return true;
    }

    // 在 Android 预测返回场景里，有些“Dialog pop -> push detail -> back”的快速序列下，
    // back 事件可能落到系统默认 finish（Activity$2.navigateBack），导致直接退出应用。
    // 这里做一个兜底：只要 Flutter 侧任意导航栈可返回，就由 PopCoordinator 统一执行 pop，
    // 并显式消费这次系统 back，避免系统 finish。
    if (rootCanPop || shellCanPop || routerCanPop) {
      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null) {
        LogUtils.d('系统返回键：兜底消费 -> handleBack()', 'PopCoordinator');
        _markSystemBackConsumed('fallback->handleBack');
        handleBack(ctx);
        return true;
      }
    }

    // 让 GoRouter / PopScope 再走一遍默认链路（例如首页根路由的退出确认）。
    return false;
  }

  /// ESC/返回键是否应该显示“再按一次退出”的二次确认。
  /// 仅在真正的首页根路由上为 true（没有遮罩层、也没有内部可弹出的栈）。
  static bool shouldConfirmExitAtHomeRoot() {
    // 锁屏期间不该出现「再按一次退出」——那条提示会盖在锁屏上。
    if (_isAppLocked()) return false;

    final scaffoldState = AppService.globalDrawerKey.currentState;
    if (scaffoldState?.isDrawerOpen ?? false) return false;
    if (OverlayTracker.instance.hasOverlay) return false;

    final shellNav = shellNavigatorKey.currentState;
    if (shellNav != null && shellNav.canPop()) return false;

    return !appRouter.canPop();
  }

  /// 按照优先级链执行一次返回动作。
  static void handleBack(BuildContext context) {
    // 锁屏期间任何返回动作都不执行（桌面端 ESC 也走这里）。
    if (_isAppLocked()) {
      LogUtils.d('handleBack -> 应用锁锁定中，忽略', 'PopCoordinator');
      return;
    }

    // 重入保护：见 [_handlingBack]。PopScope 在 maybePop 的 onPopInvoked 里
    // 再次走到这里时，直接忽略，避免无限循环。
    if (_handlingBack || _pendingMaybePops > 0) {
      LogUtils.w(
        'handleBack 重入被忽略（避免嵌套 PopScope/maybePop 递归卡死）',
        'PopCoordinator',
      );
      return;
    }
    _handlingBack = true;
    try {
      LogUtils.d(
        'handleBack 开始：overlayCount=${OverlayTracker.instance.overlayCount}, '
            'rootCanPop=${rootNavigatorKey.currentState?.canPop() ?? false}, '
            'shellCanPop=${shellNavigatorKey.currentState?.canPop() ?? false}',
        'PopCoordinator',
      );

      // 1. 如果全局 Drawer 打开，优先关闭
      final scaffoldState = AppService.globalDrawerKey.currentState;
      if (scaffoldState?.isDrawerOpen ?? false) {
        scaffoldState!.closeDrawer();
        LogUtils.d('handleBack -> 关闭全局 Drawer', 'PopCoordinator');
        return;
      }

      // 2. 关闭遮罩层（对话框 / BottomSheet 等）
      if (_tryPopOverlayRoute(context: context)) {
        LogUtils.d('handleBack -> 关闭遮罩层', 'PopCoordinator');
        return;
      }

      // 3. 设置树内部返回。
      // 必须排在 4a/4b 之前：设置壳自身只是宿主 Shell Navigator 上的**一页**，
      // 直接走 4b 会把整棵设置树一次弹掉，而不是退一层。
      if (_tryPopSettingsShell()) {
        LogUtils.d('handleBack -> 设置树内部返回', 'PopCoordinator');
        return;
      }

      final rootNav = rootNavigatorKey.currentState;
      final shellNav = shellNavigatorKey.currentState;

      // 4a. 当 root & shell 都可以返回时，优先弹出根路由。
      // 这样可以避免在有顶层全屏页（例如全屏播放器）覆盖 shell 时，错误地关闭 shell 里的详情页。
      if (rootNav != null && rootNav.canPop()) {
        // 使用 maybePop，以尊重 PopScope/WillPopScope（例如页内全屏的拦截）。
        _maybePop(rootNav);
        LogUtils.d('handleBack -> 根 Navigator maybePop', 'PopCoordinator');
        return;
      }

      // 4b. Shell Navigator 可返回（Shell 内部推入的详情页）
      if (shellNav != null && shellNav.canPop()) {
        // 使用 maybePop，以尊重 PopScope/WillPopScope（例如页内全屏的拦截）。
        _maybePop(shellNav);
        LogUtils.d('handleBack -> Shell Navigator maybePop', 'PopCoordinator');
        return;
      }

      // 4c. GoRouter 还能 pop（根级全屏页等）
      if (appRouter.canPop()) {
        appRouter.pop();
        LogUtils.d('handleBack -> GoRouter pop', 'PopCoordinator');
        return;
      }

      // 5. 已经没有可弹出的页面 → 退出应用（先二次确认）
      //
      // ⛔ 二次确认必须收在**这里**，不能只挂在系统返回键 / ESC 的调用点上：
      // 宽屏侧边栏那枚返回钮走的是 `AppService.tryPop() -> handleBack()`，
      // 绕开了那两处的 `shouldConfirmExitAtHomeRoot()` 预判，一路点到底就是
      // 「首页再点一下，应用没了，一句提示都没有」（用户 2026-09-09，PC/Quest 实测，
      // 安卓平板同一条路）。返回链的终点只有这一处，确认就该长在终点上。
      LogUtils.d('handleBack -> 无处可退，走退出二次确认', 'PopCoordinator');
      ExitConfirmUtil.handleExit(context, () => unawaited(AppExit.exit()));
    } finally {
      _handlingBack = false;
    }
  }

  /// 检查在走 GoRouter 默认返回逻辑之前，是否有需要先关闭的遮罩层或 Drawer。
  /// 如果关闭了遮罩层/Drawer（即消费了返回事件）则返回 true。
  static bool tryCloseOverlayOrDrawer() {
    // 1. 如果全局 Drawer 打开，优先关闭
    final scaffoldState = AppService.globalDrawerKey.currentState;
    if (scaffoldState?.isDrawerOpen ?? false) {
      scaffoldState!.closeDrawer();
      LogUtils.d('tryCloseOverlayOrDrawer -> 关闭全局 Drawer', 'PopCoordinator');
      return true;
    }

    // 2. 关闭挂在根 Navigator 上的遮罩层（对话框 / BottomSheet 等）
    if (_tryPopOverlayRoute(context: rootNavigatorKey.currentContext)) {
      LogUtils.d('tryCloseOverlayOrDrawer -> 关闭遮罩层', 'PopCoordinator');
      return true;
    }

    // 3. 设置树内部返回
    if (_tryPopSettingsShell()) {
      LogUtils.d('tryCloseOverlayOrDrawer -> 设置树内部返回', 'PopCoordinator');
      return true;
    }

    return false;
  }

  /// 设置树的嵌套 Navigator 还能退一层就退一层。
  ///
  /// 这里替代了历史上的 `SettingsPage.canPopInternally()/popInternally()`——
  /// 那一对静态方法要穿透一个 Widget 的静态单例去问「宽屏内部 Navigator /
  /// 窄屏手写页面栈 / currentPage 索引」三套栈里谁还有内容，既依赖实例存活，
  /// 也依赖它们被手工同步。现在只问一个 GlobalKey 的 `canPop()`。
  ///
  /// 用 maybePop 以尊重页面上的 PopScope。
  ///
  /// 只有在设置壳**确实是当前最上层**时才算数：设置树里能推出盖在自己上面的
  /// 页面（聊天设置 → 表情库走的是顶层 `/emoji_library`），此时这次返回属于
  /// 那一页，不属于设置内部——同 4a/4b 之间那条「全屏页覆盖 shell 时别误关
  /// shell 内详情页」的规则。
  static bool _tryPopSettingsShell() {
    final nav = settingsShellNavigatorKey.currentState;
    if (nav == null || !nav.canPop()) return false;

    // 根级路由盖住了整个 Shell
    if (rootNavigatorKey.currentState?.canPop() ?? false) return false;

    // 宿主 Shell Navigator 上还有别的页面压在设置壳上面
    final shellRoute = ModalRoute.of(nav.context);
    if (shellRoute != null && !shellRoute.isCurrent) return false;

    _maybePop(nav);
    return true;
  }

  /// 在正常页面 pop 之前，尝试优先关闭最顶部的遮罩路由。
  static bool _tryPopOverlayRoute({BuildContext? context}) {
    if (_tryPopFocusedPopupRoute()) {
      return true;
    }

    final rootNav = rootNavigatorKey.currentState;
    if (_tryPopPopupRoute(rootNav)) {
      return true;
    }

    // Some popup routes can be mounted on Shell navigator.
    final shellNav = shellNavigatorKey.currentState;
    if (_tryPopPopupRoute(shellNav)) {
      return true;
    }

    // 设置树的嵌套 Navigator 上也可能挂着弹层。
    if (_tryPopPopupRoute(settingsShellNavigatorKey.currentState)) {
      return true;
    }

    // 兜底：OverlayTracker 认为有遮罩层，但无法可靠判断顶部路由的类型时，
    // 尝试对根 Navigator 做一次 pop。
    if (OverlayTracker.instance.hasOverlay && _tryPopNavigator(rootNav)) {
      return true;
    }

    // 基于 context 的兜底（适用于弹窗挂在内部 Navigator 上的情况）
    if (context != null) {
      final contextNav = Navigator.maybeOf(context);
      if (OverlayTracker.instance.hasOverlay && _tryPopNavigator(contextNav)) {
        return true;
      }
    }

    return false;
  }

  static bool _tryPopFocusedPopupRoute() {
    final focusedContext = FocusManager.instance.primaryFocus?.context;
    if (focusedContext == null) {
      return false;
    }

    final focusedRoute = ModalRoute.of(focusedContext);
    if (focusedRoute is! PopupRoute) {
      return false;
    }

    final focusedNav = Navigator.maybeOf(focusedContext);
    if (_tryPopNavigator(focusedNav)) {
      LogUtils.d(
        '关闭当前焦点的 PopupRoute：${focusedRoute.runtimeType}',
        'PopCoordinator',
      );
      return true;
    }

    final focusedRootNav = Navigator.maybeOf(
      focusedContext,
      rootNavigator: true,
    );
    if (_tryPopNavigator(focusedRootNav)) {
      LogUtils.d(
        '在根 Navigator 上关闭当前焦点的 PopupRoute：${focusedRoute.runtimeType}',
        'PopCoordinator',
      );
      return true;
    }

    return false;
  }

  static bool _tryPopPopupRoute(NavigatorState? navigator) {
    if (navigator == null || !navigator.canPop()) {
      return false;
    }

    final topRoute = _peekTopRoute(navigator);
    if (topRoute is PopupRoute) {
      _popRespectingScope(navigator, topRoute);
      return true;
    }

    return false;
  }

  static Route<dynamic>? _peekTopRoute(NavigatorState navigator) {
    Route<dynamic>? topRoute;
    navigator.popUntil((route) {
      topRoute = route;
      return true;
    });
    return topRoute;
  }

  static bool _tryPopNavigator(NavigatorState? navigator) {
    if (navigator == null || !navigator.canPop()) {
      return false;
    }
    _popRespectingScope(navigator, _peekTopRoute(navigator));
    return true;
  }

  /// 弹掉最上面那条路由，但先尊重它里面的 [PopScope]。
  ///
  /// 弹层里可以有自己的层级（标签面板的分组 → 作品、抽屉里原地换出来的子页）：
  /// 它们用 `PopScope(canPop: false)` 声明「这次返回先归我」。直接 `pop()` 会
  /// 绕过这个声明，一按返回整只弹层就没了；这里改走 `maybePop()`，由路由回调
  /// 那些 PopScope 自己退一层。这次返回照样算已消费。
  static void _popRespectingScope(
    NavigatorState navigator,
    Route<dynamic>? topRoute,
  ) {
    if (topRoute is ModalRoute &&
        topRoute.popDisposition == RoutePopDisposition.doNotPop) {
      _maybePop(navigator);
      return;
    }
    navigator.pop();
  }
}
