// material.dart 不导出这一个（它住在 cupertino 那边），而 pageTransitionsTheme
// 的 iOS / macOS 两档要照抄框架默认值，只能显式借过来。
import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:flutter/gestures.dart'
    show DeviceGestureSettings, PointerDeviceKind, kTouchSlop;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/ui/widgets/motion/swipe_dismiss.dart';
import 'package:i_iwara/utils/device_form_factor_utils.dart';
import 'package:i_iwara/app/services/app_lock_service.dart';
import 'package:i_iwara/app/services/xr_immersive_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/version_service.dart';
import 'package:i_iwara/app/services/player_keybinding/keybinding_service.dart';
import 'package:i_iwara/app/services/player_keybinding/shortcut_action.dart';
import 'package:i_iwara/app/services/player_keybinding/shortcut_scope.dart';
import 'package:i_iwara/app/services/player_keybinding/text_input_focus.dart';
import 'package:i_iwara/app/services/player_keybinding/shortcut_target_registry.dart';
import 'package:i_iwara/app/services/glass_material_intro.dart';
import 'package:i_iwara/app/ui/widgets/xr_handoff_overlay.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/global_drawer_content_widget.dart';
import 'package:i_iwara/app/ui/widgets/app_lock_screen.dart';
import 'package:i_iwara/app/ui/widgets/privacy_over_lay_widget.dart';
import 'package:i_iwara/app/ui/widgets/system_bars.dart';
import 'package:i_iwara/app/ui/widgets/window_layout_widget.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:desktop_drop/desktop_drop.dart';

import 'services/theme_service.dart';
import 'services/message_service.dart';
import 'services/deep_link_service.dart';
import 'services/auth_service.dart';
import 'services/iwara_network_service.dart';
import 'services/pop_coordinator.dart';
import 'services/user_service.dart';
import 'ui/widgets/legacy_material_bridge.dart';
import 'ui/widgets/media_query_insets_fix.dart';

/// 创建默认 `ThemeData`。
///
/// Android 不再显式指定 predictive back 页面转场，恢复 Flutter 默认行为。
///
/// ⛔ 这里每加一项自定义，都要同步到 `buildLegacyThemeData`
/// （legacy_material_bridge.dart）：仍用旧 material 的三方包只看得到那一份。
ThemeData buildThemeData({required ColorScheme colorScheme}) {
  return ThemeData(
    colorScheme: colorScheme,
    useMaterial3: true,
    // 页面转场：**把会截图的几档快照都关掉**，其余照抄 Flutter 的默认表（缺项会
    // 兜底成带快照的 Zoom，所以五个平台都得写全）。
    //
    // ⛔ 为什么关快照：`ZoomPageTransitionsBuilder` 默认把进出场的页面
    // `toImageSync()` 成一张位图再动画。那次栅格化是在**父级 paint 期间**建场景
    // （`_RenderSnapshotWidget._paintAndDetachToImage` → `OffsetLayer.buildScene`），
    // 而液态玻璃的渲染对象都混了 `TransformTrackingRenderObjectMixin`：它的层在
    // `addToScene` 里发现累计变换变了就回调 `onTransformChanged()` →
    // `markNeedsPaint()`，于是在 paint 里标脏，撞上框架的
    // `owner == null || !owner!.debugDoingPaint` 断言（2026-08-30 报障，栈顶是
    // `_RenderLightweightGlass.onTransformChanged`）。
    //
    // 顺带治的还有一条老毛病：快照是一张离屏位图，里头的 `BackdropFilter` 采不到
    // 身后的像素——转场那几百毫秒里玻璃本来就是错的。
    //
    // Android 是 predictive back。旧版 flutter/material 的这一档不截图；迁到
    // material_ui 1.8 后多了 `allowSnapshotting`（默认 true），非手势的 push/pop
    // 走 FadeForwards 并截图：转场里的玻璃采不到背景，也有撞上面那条断言的风险
    // （widget test 里没复现出来）。关掉就是迁移前的原样。
    // iOS / macOS 是 Cupertino 转场，不走快照这条路。
    //
    // 手机两档外面再包一层 [SystemBarsPageTransitionsBuilder]：每一页都只在露出
    // 过半后才接管状态栏图标颜色。转场本身不变。
    //
    // 里面那层 [SwipeBackPageTransitionsBuilder] 给手机形态加整页横滑返回；平板上
    // 它原样转给里面的转场。
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: SystemBarsPageTransitionsBuilder(
          SwipeBackPageTransitionsBuilder(
            PredictiveBackPageTransitionsBuilder(allowSnapshotting: false),
          ),
        ),
        TargetPlatform.iOS: SystemBarsPageTransitionsBuilder(
          SwipeBackPageTransitionsBuilder(CupertinoPageTransitionsBuilder()),
        ),
        TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.windows: ZoomPageTransitionsBuilder(
          allowSnapshotting: false,
        ),
        TargetPlatform.linux: ZoomPageTransitionsBuilder(
          allowSnapshotting: false,
        ),
      },
    ),
    // ⛔ 触屏上不再由长按/点按唤出 tooltip（鼠标悬停不受影响，见
    // `TooltipTriggerMode` 的文档：「This property does not affect mouse
    // devices」）。
    //
    // 原因是它会**打断长按**：`Tooltip` 在触屏档默认注册一只
    // `LongPressGestureRecognizer`，500ms 一到就宣布胜利、弹出黑条并震一下，
    // 同时把同一个竞技场里的 tap 判负。而玻璃件的手感恰恰建立在「按住不放」
    // 上——按住蠕动、按住拖着玩、按住等胶囊形变，全都在 500ms 之后才开始，
    // 于是每次都被这条黑条截胡。
    //
    // 放在主题上而不是各个玻璃组件里，是因为这不是玻璃独有的毛病，而且
    // `tooltip:` 这个参数散落在 `GlassIconButton` / `GlassSurface` /
    // 裸 `Tooltip` / `IconButton` 一堆入口上，逐个去关必然漏。主题是所有
    // `Tooltip` 的共同上游（`Tooltip` 读 `TooltipTheme` 兜底），一处钉死。
    // 由 `test/glass_style_guard_test.dart` 盯着不许回退。
    tooltipTheme: const TooltipThemeData(
      triggerMode: TooltipTriggerMode.manual,
    ),
  );
}

/// Global reactive theme state – written by ThemeService / DynamicColorBuilder,
/// read by the Obx-wrapped MaterialApp.router.
final Rx<ThemeData> appLightTheme = ThemeData().obs;
final Rx<ThemeData> appDarkTheme = ThemeData.dark().obs;
final Rx<ThemeMode> appThemeMode = ThemeMode.system.obs;

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late ColorScheme lightColorScheme;
  late ColorScheme darkColorScheme;
  ThemeService themeService = Get.find<ThemeService>();
  late final _ThemeModeObserver _themeModeObserver;

  void _ensureNetworkAndUserServiceReady({int attempt = 0}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final ctx = rootNavigatorKey.currentContext;
      if (ctx != null && ctx.mounted) {
        if (Get.isRegistered<IwaraNetworkService>()) {
          Get.find<IwaraNetworkService>().setContext(ctx);
        }
        if (Get.isRegistered<AuthService>()) {
          Get.find<AuthService>().markReady();
        }
        if (Get.isRegistered<UserService>()) {
          Get.find<UserService>().markReady();
        }
        LogUtils.d(
          'Network/Auth/User services marked ready (attempt=$attempt)',
          'MyApp',
        );
        return;
      }

      if (ctx != null && !ctx.mounted) {
        LogUtils.w(
          'Found root navigator context but not mounted, retrying (attempt=$attempt)',
          'MyApp',
        );
      } else if (attempt == 0) {
        LogUtils.d('Waiting for root navigator context...', 'MyApp');
      } else {
        LogUtils.d(
          'Retrying to get root navigator context (attempt=$attempt)',
          'MyApp',
        );
      }

      Future<void>.delayed(const Duration(milliseconds: 120), () {
        if (!mounted) {
          return;
        }
        _ensureNetworkAndUserServiceReady(attempt: attempt + 1);
      });
    });
  }

  @override
  void initState() {
    super.initState();
    // Initialize back button interception (ChildBackButtonDispatcher on GoRouter)
    // so overlay/drawer close runs before GoRouter's route-pop handling.
    PopCoordinator.init();
    Get.find<VersionService>().doAutoCheckUpdate();
    Get.find<DeepLinkService>().markReady();
    // 玻璃质感的一次性提醒：自己会等到「没有链接在路上、没有别的弹窗、人确实
    // 站在首页」才弹，等不到就留到下次启动（见 GlassMaterialIntro 的类文档）。
    GlassMaterialIntro.scheduleAfterStartup();
    _ensureNetworkAndUserServiceReady();

    // 首次设置检查现在由 GoRouter redirect 处理，不需要手动跳转

    // 平台亮度监听
    _themeModeObserver = _ThemeModeObserver(
      onThemeModeChange: (brightness) {
        int currentThemeMode =
            CommonConstants.themeMode; // 0: system(动态主题), 1: light, 2: dark
        final bool useDynamicColor = themeService.useDynamicColor;
        ColorScheme? colorScheme;

        if (useDynamicColor) {
          // 使用动态颜色
          colorScheme = currentThemeMode == 1
              ? lightColorScheme
              : currentThemeMode == 2
              ? darkColorScheme
              : brightness == Brightness.light
              ? lightColorScheme
              : darkColorScheme;
        } else {
          // 使用自定义颜色，通过 seed 生成后再 harmonized，确保色彩协调性
          final Color seedColor = themeService.getCurrentThemeColor();
          colorScheme = ColorScheme.fromSeed(
            seedColor: seedColor,
            brightness: currentThemeMode == 1
                ? Brightness.light
                : currentThemeMode == 2
                ? Brightness.dark
                : brightness,
          ).harmonized();
        }

        // 使用响应式变量代替 Get.changeTheme
        appLightTheme.value = buildThemeData(colorScheme: colorScheme);
      },
    );
    WidgetsBinding.instance.addObserver(_themeModeObserver);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(_themeModeObserver);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        int currentThemeMode =
            CommonConstants.themeMode; // 0: system(动态主题), 1: light, 2: dark
        final bool useDynamicColor = themeService.useDynamicColor;
        final Color seedColor = themeService.getCurrentThemeColor();

        if (lightDynamic != null && darkDynamic != null) {
          // 记录动态颜色到常量
          CommonConstants.dynamicLightColorScheme = lightDynamic.harmonized();
          CommonConstants.dynamicDarkColorScheme = darkDynamic.harmonized();
        }

        // 如果使用动态颜色且系统支持动态颜色
        if (useDynamicColor && (lightDynamic != null && darkDynamic != null)) {
          // 使用动态颜色的 primary 作为 seed，通过 fromSeed 再 harmonized 生成完整颜色方案
          final Color dynamicSeedLight = lightDynamic.primary;
          final Color dynamicSeedDark = darkDynamic.primary;

          lightColorScheme = ColorScheme.fromSeed(
            seedColor: dynamicSeedLight,
            brightness: Brightness.light,
          ).harmonized().copyWith(surface: Colors.white);
          darkColorScheme = ColorScheme.fromSeed(
            seedColor: dynamicSeedDark,
            brightness: Brightness.dark,
          ).harmonized().copyWith(surface: Colors.black);
          // 保存到常量中
          CommonConstants.dynamicLightColorScheme = lightColorScheme;
          CommonConstants.dynamicDarkColorScheme = darkColorScheme;
        } else {
          // 使用自定义颜色，通过 seed 生成后再 harmonized，确保色彩协调性
          lightColorScheme = ColorScheme.fromSeed(
            seedColor: seedColor,
          ).harmonized();
          darkColorScheme = ColorScheme.fromSeed(
            seedColor: seedColor,
            brightness: Brightness.dark,
          ).harmonized();
        }

        // 更新响应式主题变量
        appLightTheme.value = buildThemeData(colorScheme: lightColorScheme);
        appDarkTheme.value = buildThemeData(colorScheme: darkColorScheme);
        appThemeMode.value = currentThemeMode == 0
            ? ThemeMode.system
            : currentThemeMode == 1
            ? ThemeMode.light
            : ThemeMode.dark;

        return Obx(() {
          final siteModeVersion = Get.find<AppService>().siteModeVersion;
          return MaterialApp.router(
            key: ValueKey('app-site-mode-$siteModeVersion'),
            debugShowCheckedModeBanner: false,
            title: t.common.appName,
            theme: appLightTheme.value,
            darkTheme: appDarkTheme.value,
            themeMode: appThemeMode.value,
            // 添加本地化支持
            // material_ui 自带的这一组已含 Widgets / Material / Cupertino 三份；
            // 旧版 material 的 MaterialLocalizations 是另一个类型，两套并列挂在
            // 同一个 Localizations 上，见 [legacyMaterialLocalizationsDelegates]。
            localizationsDelegates: const [
              ...GlobalMaterialLocalizations.delegates,
              ...legacyMaterialLocalizationsDelegates,
            ],
            // 直接跟着 slang 的 AppLocale 走：新增一门语言只要往 lib/i18n/
            // 丢一份 yaml，这里不用再补一行 Locale(...)。
            supportedLocales: AppLocaleUtils.supportedLocales,
            locale: LocaleSettings.currentLocale.flutterLocale,
            scrollBehavior: DeviceFormFactorUtils.isXrDevice
                ? const XrPanelScrollBehavior()
                : null,
            routerConfig: appRouter,
            builder: (context, child) {
              if (null == child) {
                return const SizedBox.shrink();
              }
              // toast 宿主必须挂在 MaterialApp **内部**：它往下找到的第一个
              // Navigator（也就是根导航器）的 Overlay 才是提示的落点，放到
              // MaterialApp 外面时那棵子树上没有 Theme / Localizations，
              // `Theme.of` 只能拿到 Flutter 的 fallback 主题（恒为浅色蓝），
              // 深色模式下整块提示会是一片亮白。
              // ⛔ touchSlop 的夹取要包在**最外层**：弹窗路由挂在根导航器上，
              // 而 builder 是套在 Router 外面的，包在这里它们才吃得到。
              // 系统栏兜底放在最外层：任何页面、弹窗、锁屏自己的声明都比它深，
              // 只有谁都没说的地方才轮到它（见 [SystemBarsThemeFallback]）。
              final Widget app = SystemBarsThemeFallback(
                child: withClampedTouchSlop(
                  context,
                  LegacyMaterialBridge(
                    child: AppToastHost(child: MyAppLayout(child: child)),
                  ),
                ),
              );
              // XR 头显：整个应用是空间里的一块面板，窗口透明（MainActivity.getBackgroundMode），
              // 这里把根部裁成圆角，面板四角透出后面的场景。半径与原生窗框的
              // `UI_PANEL_CORNER_M` 成对（20dp @ 640dp/m）。
              if (!DeviceFormFactorUtils.isXrDevice) return app;
              return ClipRRect(
                borderRadius: BorderRadius.circular(kXrPanelCornerRadiusDp),
                child: app,
              );
            },
          );
        });
      },
    );
  }
}

/// XR 头显上 2D 面板的圆角（dp）。与原生 `ImmersiveActivity.UI_PANEL_CORNER_M` 成对，改要一起改。
const double kXrPanelCornerRadiusDp = 20;

/// ⭐ 把**平台报的 touchSlop 夹到框架硬编码的 [kTouchSlop] 以内**，全应用一处。
///
/// # 「头显上子评论弹窗里的列表拖不动」的真因（2026-09-06 真机竞技场日志实锤）
///
/// 拖动的胜负只有一条规则：**谁先跨过自己的 slop，谁就当场认领手势**
/// （`DragGestureRecognizer.handleEvent` → `hasSufficientGlobalDistanceToAccept`
/// → `resolve(accepted)`）。而同一个弹窗里并排站着两只竖向拖动识别器，它们的 slop **来路不同**：
///
/// | 识别器 | slop 来自 | 头显上的值 |
/// |---|---|---|
/// | 列表的（`Scrollable` 自建） | `MediaQuery.gestureSettings`（平台上报） | **平台值** |
/// | 弹窗下拽关闭（`_BottomSheetGestureDetector`，裸 `RawGestureDetector`） | 没设 → 框架默认 | `kTouchSlop` = 18 |
///
/// Quest 3 把 touchSlop 报成 **32.2**（dpr 1.8），比 18 大，于是**弹窗那只永远先到线**，每次都自认冠军、把列表判负 ——
/// 真机日志里就是这一幕（`Accepting: VerticalDragGestureRecognizer#e6ed1(_BottomSheetGestureDetector)`）。
/// 手机上平台值远小于 18，列表先到线，所以同一份代码在手机上一直是好的。
///
/// 夹平之后两边同为 18：同一枚 move 事件里，**更深的**列表先被派发、先认领（指针路由按命中顺序，
/// 由里向外），弹窗那只退回它该待的位置 —— 列表滚到顶了才轮到它下拽。这正是手机上的行为。
///
/// ⛔ 别在弹窗里一个个补 `gestureSettings`：这是「凡是与框架内置识别器同场竞技的可配置识别器」
/// 的通病，收口在这里才是一处管全站（见记忆 `prefer-mechanism-fix-over-per-callsite`）。
/// 夹取只在平台值 > 18 时发生，手机 / 桌面上是彻底的空操作。
///
/// # ⚠️ 夹平只赢得了「同值时更深者胜」这条规则，它有另一面
///
/// 同值之后，**比 Scrollable 更深**的那族框架裸识别器反过来恒赢。头显上真被它咬到的是
/// 文本选中（`SelectionArea` / `SelectableText`，slop 也是硬编码 18、且站在正文这一层，
/// 比 TabBarView 深）：详情 tab 里横拖切不了 tab 就是它。那一族不能靠再往下夹 slop 解决，
/// 收口在 [DeviceFormFactorUtils.supportsDragTextSelection]（头显上干脆不装拖选），
/// 完整分析写在那个 getter 上。
Widget withClampedTouchSlop(BuildContext context, Widget child) {
  final MediaQueryData data = MediaQuery.of(context);
  final double? slop = data.gestureSettings.touchSlop;
  if (slop == null || slop <= kTouchSlop) return child;
  if (!_touchSlopLogged) {
    _touchSlopLogged = true;
    // 只有真夹到了才记一条：手机 / 桌面上这行永远不出现。
    LogUtils.w(
      'touchSlop 平台报 ${slop.toStringAsFixed(1)} > 框架默认 $kTouchSlop，已夹平'
          '（不夹的话，弹窗下拽一类内置识别器会恒赢，列表滚不动）',
      'GestureSlop',
    );
  }
  return MediaQuery(
    data: data.copyWith(
      gestureSettings: const DeviceGestureSettings(touchSlop: kTouchSlop),
    ),
    child: child,
  );
}

bool _touchSlopLogged = false;

/// XR 头显上整应用的滚动行为：`dragDevices` 放全。
///
/// ⚠️ 这**不是**「列表拖不动」的原因（那条是 [withClampedTouchSlop]）。真机实测头显射线报的是
/// [PointerDeviceKind.unknown]，而它本来就在 Flutter 的默认放行名单里。
///
/// 留着它是**兜底**：Flutter 默认的 `dragDevices` 刻意不含 `mouse`（桌面上按住列表拖本来就不该滚，
/// 桌面用滚轮），万一哪天头显换了输入路径、把射线报成 mouse，全站列表会一夜之间全部拖不动。
/// 头显上射线就是主输入，没有「用滚轮」这个退路，所以这里全放行。
/// 手机 / 桌面不套这套：桌面上让鼠标拖动列表会和文本选择打架。
class XrPanelScrollBehavior extends MaterialScrollBehavior {
  const XrPanelScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => PointerDeviceKind.values.toSet();
}

class _ThemeModeObserver extends WidgetsBindingObserver {
  final Function(Brightness) onThemeModeChange;

  _ThemeModeObserver({required this.onThemeModeChange});

  @override
  void didChangePlatformBrightness() {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    onThemeModeChange(brightness);
  }
}

class MyAppLayout extends StatefulWidget {
  final Widget child;

  const MyAppLayout({super.key, required this.child});

  @override
  State<MyAppLayout> createState() => _MyAppLayoutState();
}

class _MyAppLayoutState extends State<MyAppLayout> with WidgetsBindingObserver {
  bool _showPrivacyOverlay = false;
  late ConfigService _configService;
  late AppLockService _appLockService;
  DateTime? _lastPausedTime;

  // 文件拖放状态
  bool _isDragging = false;

  // 支持的视频文件扩展名
  static const List<String> _videoExtensions = [
    'mp4',
    'mkv',
    'avi',
    'mov',
    'wmv',
    'flv',
    'webm',
    'm4v',
    '3gp',
    'ts',
  ];

  @override
  void initState() {
    super.initState();
    _configService = Get.find<ConfigService>();
    _appLockService = Get.find<AppLockService>();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final messageService = Get.find<MessageService>();
      messageService.markReady();
      messageService.showPendingSiteModeToastIfAny();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Quest 看视频时面板停帧借的是 paused 通道，不是真进后台（见 XrImmersiveService.panelSuspended）。
    if (XrImmersiveService.panelSuspended) return;
    bool activeBackgroundPrivacyMode =
        _configService[ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE] ||
        _appLockService.enabled;
    switch (state) {
      case AppLifecycleState.resumed:
        _appLockService.onResumed();
        if (_showPrivacyOverlay) {
          setState(() {
            _showPrivacyOverlay = false;
          });
        }
        // 应用恢复到前台时，通知 AuthService 检查并刷新 token
        _onAppResumed();
        break;
      case AppLifecycleState.inactive:
        _appLockService.onBackgrounded(state);
        // 安卓的 inactive 不是离开前台（下拉通知栏、小窗失焦、画中画都会进来），
        // 缩略图已由系统遮住时就等 hidden 再挂，否则前台用着就被整屏盖住（#123）。
        if (GetPlatform.isAndroid &&
            _configService.recentsThumbnailProtectedNatively) {
          break;
        }
        if (activeBackgroundPrivacyMode &&
            !_appLockService.isAuthenticating.value &&
            !_showPrivacyOverlay) {
          setState(() {
            _showPrivacyOverlay = true;
          });
        }
        break;
      case AppLifecycleState.paused:
        _appLockService.onBackgrounded(state);
        // 记录进入后台的时间
        _lastPausedTime = DateTime.now();
        break;
      case AppLifecycleState.hidden:
        _appLockService.onBackgrounded(state);
        if (activeBackgroundPrivacyMode &&
            !_appLockService.isAuthenticating.value &&
            !_showPrivacyOverlay) {
          setState(() {
            _showPrivacyOverlay = true;
          });
        }
        break;
      case AppLifecycleState.detached:
        break;
    }
  }

  /// 应用恢复到前台时的处理
  void _onAppResumed() {
    // 如果应用在后台超过 1 分钟，触发 token 刷新检查
    if (_lastPausedTime != null) {
      final duration = DateTime.now().difference(_lastPausedTime!);
      if (duration.inMinutes >= 1) {
        LogUtils.d('应用在后台 ${duration.inMinutes} 分钟，检查 token 状态');
        try {
          final authService = Get.find<AuthService>();
          authService.onAppResumed();
        } catch (e) {
          LogUtils.e('恢复前台时刷新 token 失败', error: e);
        }
      }
      _lastPausedTime = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // 只在桌面平台启用文件拖放功能
    final bool isDesktop = GetPlatform.isDesktop;

    Widget content = Stack(
      children: [
        Scaffold(
          body: _shortCutsWrapper(
            context,
            _windowTitleBarFrame(context, widget.child),
          ),
        ),
        if (_showPrivacyOverlay) const PrivacyOverlay(),
        // 「正在交给空间…」：交付期间罩住整屏并挡住重复触发，见 [XrHandoffOverlay]。
        const Positioned.fill(child: XrHandoffOverlay()),
        // 拖拽悬浮提示
        if (_isDragging && isDesktop) _buildDragOverlay(context),
        Obx(
          () => _appLockService.isLocked.value
              ? const Positioned.fill(child: AppLockScreen())
              : const SizedBox.shrink(),
        ),
      ],
    );

    // 桌面平台添加文件拖放支持
    if (isDesktop) {
      content = DropTarget(
        onDragEntered: (details) {
          setState(() => _isDragging = true);
        },
        onDragExited: (details) {
          setState(() => _isDragging = false);
        },
        onDragDone: (details) {
          setState(() => _isDragging = false);
          _handleDroppedFiles(details.files);
        },
        child: content,
      );
    }

    return ApplyFixedMediaQueryInsets(child: content);
  }

  /// 构建拖拽悬浮提示
  Widget _buildDragOverlay(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.video_file,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    t.mediaPlayer.dropVideoFileHere,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    t.mediaPlayer.supportedFormats,
                    style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 处理拖放的文件
  void _handleDroppedFiles(List<DropItem> files) {
    LogUtils.i('收到拖放文件: ${files.length} 个', 'FileDrop');

    for (final file in files) {
      final String path = file.path;
      LogUtils.i('拖放文件路径: $path', 'FileDrop');

      // 检查文件扩展名
      final ext = path.toLowerCase().split('.').lastOrNull ?? '';
      if (_videoExtensions.contains(ext)) {
        LogUtils.i('识别为视频文件，准备播放: $path', 'FileDrop');
        NaviService.navigateToLocalVideoPlayerPageFromPath(path);
        return; // 只处理第一个视频文件
      }
    }

    // 如果没有找到支持的视频文件，显示提示
    showAppToast(t.mediaPlayer.noSupportedVideoFile);
  }

  Widget _shortCutsWrapper(BuildContext context, Widget child) {
    return Focus(
      // Non-focusable, only participates in event bubbling (default eventResult ignored)
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (node, event) {
        // 正在打字时，所有快捷键一律让位给输入框——这道闸门必须在最前面，
        // 且要盖住叶子作用域：用户很可能把「.」之类的可打印字符绑成了播放器
        // 快捷键，在评论框里敲它必须是输入字符，而不是调音量。
        final typing = isTextInputFocused();

        // 叶子作用域（视频/图库）：不依赖焦点，问注册表里栈顶那个合格目标。
        // 转发原始事件而非解析后的动作——进度键的长按倍速要靠 KeyUpEvent 收尾。
        if (!typing) {
          final leaf = ShortcutTargetRegistry.instance.dispatch(event);
          if (leaf == KeyEventResult.handled) return leaf;
        }

        if (event is! KeyDownEvent) return KeyEventResult.ignored;
        final service = Get.find<KeybindingService>();
        final action = service.resolve(event, ShortcutScope.global);
        if (action == null) return KeyEventResult.ignored;

        // 正在打字时，全局快捷键一律让位给输入框。
        //
        // 按键会从聚焦节点冒泡到这里，输入框并不消费 Esc/方向键之类，所以不加这道
        // 闸门的话：Esc（全局返回的默认键）会在用户写评论写到一半时把整页退掉、
        // 草稿一起丢；将来若有人把全局动作绑到字母键，打字就会满屏乱触发。
        // 这道闸门放在动作分派之前，对**所有**全局动作生效，而不只是返回。
        if (typing) {
          if (action == ShortcutAction.globalBack) {
            // 与桌面端惯例一致：第一下 Esc 先收起输入焦点，
            // 失焦之后再按才是真的返回。
            FocusManager.instance.primaryFocus?.unfocus();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        }

        if (action == ShortcutAction.globalBack) {
          // 首页根路由的二次确认退出长在 [PopCoordinator.handleBack] 的最后一档里，
          // 这里不再预判一遍 —— 每个调用点各判各的，就是侧边栏返回钮直接退出的来路。
          PopCoordinator.handleBack(context);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: child,
    );
  }

  Widget _windowTitleBarFrame(BuildContext context, Widget child) {
    return Scaffold(
      key: AppService.globalDrawerKey,
      drawer: _buildDrawer(),
      drawerEnableOpenDragGesture: false,
      body: WindowTitleBarLayout(child),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: SizedBox.expand(
        child: RepaintBoundary(child: GlobalDrawerColumns()),
      ),
    );
  }
}
