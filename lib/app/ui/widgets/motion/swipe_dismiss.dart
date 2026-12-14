import 'dart:async';
import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageTransition;
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:i_iwara/app/services/pop_coordinator.dart';
import 'package:i_iwara/utils/device_form_factor_utils.dart';
import 'package:material_ui/material_ui.dart';

// 手机形态下「在页面 / 弹窗 / 底部弹层上任意位置向右横滑，跟手关闭」。
//
// # 入口（全部收口，调用点什么都不用写）
//
// | 对象 | 挂在哪 |
// |---|---|
// | 普通页面 | 主题的 pageTransitionsTheme → [SwipeBackPageTransitionsBuilder] |
// | 弹窗 / 侧边抽屉 / 媒体预览 / 底部弹层 | 各自的路由混入 [SwipeDismissiblePopup] |
//
// 自带转场的页面（`CustomTransitionPage` / `PageRouteBuilder`：大图页、登录前的
// 引导页、宽屏设置右栏）不过主题，所以没有这个手势——大图页横滑是翻图，本来就
// 不该有。
//
// # 与页内横向手势怎么分
//
// [SwipeDismissRegion] 的渲染对象把自己排在命中路径的**最前面**，按下那一刻沿着
// 路径看手指底下有什么（见 [_claimsHorizontalDrag]）：
//
//   - 有能吃掉右滑的横向控件（还没滚到头的 TabBarView / 横向列表、播放器横滑调
//     进度、滑块、正在编辑的输入框…）→ 这根手指整个不参与，原来的交互照旧；
//   - 横向列表已经滚到最左、TabBarView 停在第一页 → 右滑对它没有意义，归关闭手势；
//   - 其余 → 归关闭手势。因为排在最前，同一个 move 事件里两边同时过线时它先认领，
//     结果不取决于手指快慢。
//
// 识别器藏在 RenderObject 里、命中路径上看不出来的控件（Material `Slider`）和自己
// 用 scale 手势转画面的区域，用 [HorizontalDragZone] 标一下。
//
// # 返回拦截
//
// 关闭一律先看路由的 `popDisposition`。有 PopScope 拦着时（未保存确认、多选态、
// 搜索态、标签面板逐级返回）页面只给一小段阻尼位移，松手后等同按一次返回，由那些
// PopScope 自己决定。`barrierDismissible: false` 的弹窗不响应。
//
// # 两个老坑
//
//   - 第二根手指：2026-08 那版用的 `swipeable_page_route` 继承框架的横拖识别器，
//     默认「只跟最新落下的那根」，掌根蹭一下页面就卡在半路。这里的
//     [_SwipeRecognizer] 从头到尾只认第一根，拖动中再落下的手指由渲染对象吃掉。
//   - Navigator 的 push / pop 会取消所有按着的手指：取消按「松手」处理，一定会走完
//     收尾动画并归还 `userGestureInProgress`。
//
// 那版 2026-09 被撤掉是因为包里松手动画的曲线过时（页面「啪」地到位）。这里页面的
// 收尾用的是框架 `_CupertinoBackGestureController.dragEnd` 现行的时长与曲线。

/// 页面松手后的收尾时长与曲线，与框架的边缘侧滑返回一致。
const Duration _kPageSettleDuration = Duration(milliseconds: 350);
const Curve _kPageSettleCurve = Curves.fastEaseInToSlowEaseOut;

/// 弹窗 / 弹层松手后的收尾时长上限与曲线。
const Duration _kPopupSettleDuration = Duration(milliseconds: 260);
const Curve _kPopupSettleCurve = Curves.easeOutCubic;

/// 页面能返回时，左边缘这一条恒归关闭手势，哪怕底下是播放器或 TabBarView——与 iOS
/// 系统边缘返回的宽度一致（这条手势层取代了框架自带的那条）。
const double _kEdgeWidth = 20;

/// 松手时每秒滑过多少个宽度就算「甩出去」。
const double _kFlingVelocity = 1;

/// 没甩的话，拖过这个比例就关。
const double _kDismissProgress = 0.4;

/// 被拦截时阻尼位移的上限，以及触发一次返回所需的手指位移。
const double _kAskMaxOffset = 44;
const double _kAskTriggerDistance = 64;

/// 标出「这块区域自己要吃横向拖动」，横滑关闭遇到它就让位。
///
/// 只给 [SwipeDismissRegion] 自动认不出来的控件用，见文件头。包在控件收口处，别在
/// 页面里一处处包。
class HorizontalDragZone extends StatelessWidget {
  const HorizontalDragZone({super.key, required this.child});

  final Widget child;

  static const Object _marker = 'horizontal-drag-zone';

  @override
  Widget build(BuildContext context) => MetaData(
    metaData: _marker,
    behavior: HitTestBehavior.translucent,
    child: child,
  );
}

/// 给主题里手机两档页面转场加上整页横滑返回。转场本身仍由 [inner] 负责。
///
/// iOS：手机形态下直接用 [CupertinoPageTransition]，不再带框架那条 20px 的边缘手势
/// 层（被整页手势取代）。安卓：平时走 [inner]（predictive back / FadeForwards），只有
/// 横滑进行中上下两页临时换成 Cupertino 的跟手平移——[inner] 的非手势转场是淡入淡出，
/// 不跟手。页面子树挂在路由自己的 GlobalKey 上，换转场不会丢状态。
class SwipeBackPageTransitionsBuilder extends PageTransitionsBuilder {
  const SwipeBackPageTransitionsBuilder(this.inner);

  final PageTransitionsBuilder inner;

  /// 每只导航器上正在横滑、或松手后还在收尾的页数。大于 0 时上下两页都用跟手的线性
  /// 平移。
  ///
  /// 不能拿 `navigator.userGestureInProgress` 代替：它为真时所有页面都不接触摸，等收尾
  /// 动画走完才归还的话，滑回上一页后要干等 350ms 才能接着滑，所以手势一松手就归还。
  /// 用计数是因为连续横滑时，前一页的收尾和后一页的拖动会叠在一起。
  static final Map<NavigatorState, int> _swiping = <NavigatorState, int>{};

  static void _begin(NavigatorState navigator) =>
      _swiping[navigator] = (_swiping[navigator] ?? 0) + 1;

  static void _end(NavigatorState navigator) {
    final int left = (_swiping[navigator] ?? 1) - 1;
    if (left > 0) {
      _swiping[navigator] = left;
    } else {
      _swiping.remove(navigator);
    }
  }

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      inner.delegatedTransition;

  @override
  Duration get transitionDuration => inner.transitionDuration;

  @override
  Duration get reverseTransitionDuration => inner.reverseTransitionDuration;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (!DeviceFormFactorUtils.isPhoneForm(context) || route.fullscreenDialog) {
      return inner.buildTransitions<T>(
        route,
        context,
        animation,
        secondaryAnimation,
        child,
      );
    }
    final bool swiping = _swiping.containsKey(route.navigator);
    final bool useCupertino =
        defaultTargetPlatform == TargetPlatform.iOS || swiping;
    return SwipeDismissRegion(
      route: route,
      child: useCupertino
          ? CupertinoPageTransition(
              primaryRouteAnimation: animation,
              secondaryRouteAnimation: secondaryAnimation,
              linearTransition: swiping || route.popGestureInProgress,
              child: child,
            )
          : inner.buildTransitions<T>(
              route,
              context,
              animation,
              secondaryAnimation,
              child,
            ),
    );
  }
}

/// 让一条浮层路由（弹窗 / 抽屉 / 底部弹层）支持横滑关闭：内容跟手右移，遮罩同步淡掉。
mixin SwipeDismissiblePopup<T> on ModalRoute<T> {
  /// 横滑进度：0 = 原位，1 = 完全滑出。叠层效果也要读它。
  final ValueNotifier<double> swipeProgress = ValueNotifier<double>(0);

  /// 不限手机形态、鼠标按住拖也算。侧边抽屉一直如此。
  bool get swipeEnabledEverywhere => false;

  /// 滑满多少像素算完全滑出。
  double swipeExtent(Size size) => size.width;

  /// 松手后就地关闭、把剩下的路交给路由自己的退场（带 Hero 回飞的预览弹窗用），
  /// 而不是先滑出屏幕再关。
  bool get swipePopsInPlace => false;

  @override
  Widget buildModalBarrier() {
    final Widget barrier = super.buildModalBarrier();
    return ValueListenableBuilder<double>(
      valueListenable: swipeProgress,
      builder: (context, progress, child) =>
          Opacity(opacity: 1 - progress.clamp(0.0, 1.0), child: child),
      child: barrier,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final Widget transition = super.buildTransitions(
      context,
      animation,
      secondaryAnimation,
      child,
    );
    if (!swipeEnabledEverywhere &&
        !DeviceFormFactorUtils.isPhoneForm(context)) {
      return transition;
    }
    return SwipeDismissRegion(route: this, popup: this, child: transition);
  }
}

/// 这次横滑按下去会发生什么。
enum _SwipeIntent {
  /// 不归我们（到底了 / 动画没走完 / 弹窗不许关）。
  none,

  /// 跟手滑走，松手关闭。
  dismiss,

  /// 有 PopScope 拦着：阻尼位移，松手等同按一次返回。
  ask,
}

class SwipeDismissRegion extends StatefulWidget {
  const SwipeDismissRegion({
    super.key,
    required this.route,
    required this.child,
    this.popup,
  });

  final ModalRoute<dynamic> route;

  /// 浮层路由传自己；普通页面不传（页面的位移由路由动画驱动）。
  final SwipeDismissiblePopup<dynamic>? popup;

  final Widget child;

  @override
  State<SwipeDismissRegion> createState() => _SwipeDismissRegionState();
}

class _SwipeDismissRegionState extends State<SwipeDismissRegion>
    with SingleTickerProviderStateMixin {
  late final _SwipeRecognizer _recognizer = _SwipeRecognizer(debugOwner: this)
    ..onStart = _handleStart
    ..onUpdate = _handleUpdate
    ..onEnd = _handleEnd;

  /// 内容的横向位移（像素）。浮层的跟手位移和被拦截时的阻尼位移都走它。
  late final AnimationController _offset = AnimationController.unbounded(
    value: 0,
    vsync: this,
  )..addListener(_syncPopupProgress);

  /// 按下时定下来的意图；null = 没有手指在拖。
  _SwipeIntent? _active;

  /// 松手后的收尾还没走完，期间不接新手势。
  bool _settling = false;

  double _askDistance = 0;

  /// 页面拖动期间向导航器登记过、还没归还的手势。
  NavigatorState? _gestureNavigator;

  /// 页面松手后的收尾动画还在走时非空；调用它结束「跟手转场」状态。可重复调用。
  VoidCallback? _finishPageSettle;

  /// 没滑过线、正在弹回原位。这时再按下去可以直接接住接着拖。
  bool _pageReturning = false;

  Size get _size => (context.findRenderObject()! as RenderBox).size;

  double get _popupExtent =>
      math.max(1, widget.popup?.swipeExtent(_size) ?? _size.width);

  @override
  void dispose() {
    _recognizer.dispose();
    _offset.dispose();
    _finishPageSettle?.call();
    // 拖到一半整棵子树被拆掉：手势必须归还，否则这只导航器上所有返回手势都会失效。
    final NavigatorState? navigator = _gestureNavigator;
    if (navigator != null) {
      _gestureNavigator = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        SwipeBackPageTransitionsBuilder._end(navigator);
        if (navigator.mounted) navigator.didStopUserGesture();
      });
    }
    super.dispose();
  }

  void _syncPopupProgress() {
    final SwipeDismissiblePopup<dynamic>? popup = widget.popup;
    if (popup == null || _active == _SwipeIntent.ask || !mounted) return;
    popup.swipeProgress.value = (_offset.value / _popupExtent).clamp(0.0, 1.0);
  }

  _SwipeIntent _resolveIntent() {
    final ModalRoute<dynamic> route = widget.route;
    final NavigatorState? navigator = route.navigator;
    if (navigator == null || !route.isCurrent || route.isFirst) {
      return _SwipeIntent.none;
    }
    if (_settling || _active != null || navigator.userGestureInProgress) {
      return _SwipeIntent.none;
    }
    if (!(route.animation?.isCompleted ?? false) && !_pageReturning) {
      return _SwipeIntent.none;
    }
    if (widget.popup != null && !route.barrierDismissible) {
      return _SwipeIntent.none;
    }
    if (_vetoed) return _SwipeIntent.ask;
    return _SwipeIntent.dismiss;
  }

  bool get _vetoed =>
      widget.route.willHandlePopInternally ||
      widget.route.popDisposition == RoutePopDisposition.doNotPop;

  // ---- 手势 ----

  void _handleStart() {
    final _SwipeIntent intent = _resolveIntent();
    if (intent == _SwipeIntent.none) return;
    _active = intent;
    _askDistance = 0;
    if (intent == _SwipeIntent.dismiss && widget.popup == null) {
      final NavigatorState navigator = widget.route.navigator!;
      _gestureNavigator = navigator;
      SwipeBackPageTransitionsBuilder._begin(navigator);
      if (_pageReturning) {
        // ignore: invalid_use_of_protected_member
        widget.route.controller!.stop();
        _finishPageSettle?.call();
      }
      navigator.didStartUserGesture();
    }
  }

  void _handleUpdate(double delta) {
    switch (_active) {
      case null:
      case _SwipeIntent.none:
        return;
      case _SwipeIntent.ask:
        _askDistance = math.max(0, _askDistance + delta);
        _offset.value =
            _kAskMaxOffset *
            (1 - math.exp(-_askDistance / (_kAskMaxOffset * 2)));
      case _SwipeIntent.dismiss:
        if (widget.popup != null) {
          _offset.value = math.max(0, _offset.value + delta);
        } else {
          // ignore: invalid_use_of_protected_member
          widget.route.controller!.value -= delta / _size.width;
        }
    }
  }

  /// [velocity]：像素每秒，向右为正。取消（手指被系统收走）按 0 处理。
  void _handleEnd(double velocity) {
    final _SwipeIntent? intent = _active;
    if (intent == null) return;
    if (intent == _SwipeIntent.ask) {
      final bool trigger =
          _askDistance >= _kAskTriggerDistance ||
          velocity / _size.width >= _kFlingVelocity;
      unawaited(_springBack());
      final NavigatorState? navigator = widget.route.navigator;
      if (trigger && widget.route.isCurrent && navigator != null) {
        PopCoordinator.maybePop(navigator);
      }
      return;
    }
    if (widget.popup != null) {
      unawaited(_settlePopup(velocity));
    } else {
      _settlePage(velocity);
    }
  }

  static bool _shouldDismiss(double progress, double velocity) {
    if (velocity.abs() >= _kFlingVelocity) return velocity > 0;
    return progress > _kDismissProgress;
  }

  /// 与框架 `_CupertinoBackGestureController.dragEnd` 同构。
  void _settlePage(double velocity) {
    final ModalRoute<dynamic> route = widget.route;
    final NavigatorState navigator = _gestureNavigator!;
    // ignore: invalid_use_of_protected_member
    final AnimationController controller = route.controller!;
    _active = null;

    final bool dismiss;
    if (!route.isCurrent) {
      // 拖动途中路由已经被别处 pop / 盖住：方向只看它还在不在栈里。
      dismiss = !route.isActive;
    } else {
      // 拖动途中才挂上的 PopScope 也要算数。
      dismiss =
          !_vetoed &&
          _shouldDismiss(1 - controller.value, velocity / _size.width);
    }

    if (dismiss) {
      if (route.isCurrent) navigator.pop();
      if (controller.isAnimating) {
        controller.animateBack(
          0,
          duration: _kPageSettleDuration,
          curve: _kPageSettleCurve,
        );
      }
    } else {
      controller.animateTo(
        1,
        duration: _kPageSettleDuration,
        curve: _kPageSettleCurve,
      );
    }

    // 动画已经交给路由自己走，手势当场归还：上一页立刻能接着滑、接着点。
    _gestureNavigator = null;
    navigator.didStopUserGesture();

    if (!controller.isAnimating) {
      SwipeBackPageTransitionsBuilder._end(navigator);
      return;
    }
    // 转场则要一直保持线性到动画走完，否则会半路换曲线跳一下。
    _pageReturning = !dismiss;
    late final AnimationStatusListener listener;
    late final VoidCallback finish;
    finish = () {
      if (_finishPageSettle != finish) return;
      _finishPageSettle = null;
      _pageReturning = false;
      controller.removeStatusListener(listener);
      SwipeBackPageTransitionsBuilder._end(navigator);
    };
    listener = (AnimationStatus status) => finish();
    _finishPageSettle = finish;
    controller.addStatusListener(listener);
  }

  Future<void> _settlePopup(double velocity) async {
    final ModalRoute<dynamic> route = widget.route;
    final SwipeDismissiblePopup<dynamic> popup = widget.popup!;
    final double extent = _popupExtent;
    final bool dismiss =
        route.isCurrent &&
        !_vetoed &&
        _shouldDismiss(_offset.value / extent, velocity / _size.width);
    if (!dismiss) {
      await _springBack();
      return;
    }

    if (popup.swipePopsInPlace) {
      _active = null;
      _settling = true;
      route.navigator!.pop();
      return;
    }

    _active = null;
    _settling = true;
    // 甩得越快收得越快，但不短于 120ms——再短就是「瞬间消失」了。
    final double remaining = math.max(0, extent - _offset.value);
    final int ms = velocity > 0
        ? (remaining / velocity * 2000).round().clamp(
            120,
            _kPopupSettleDuration.inMilliseconds,
          )
        : _kPopupSettleDuration.inMilliseconds;
    final Duration duration = Duration(milliseconds: ms);
    // 当场 pop，滑出动画继续播：等它播完再 pop 的话，这段时间里下面那层点不动也滑
    // 不动。路由自己的退场换成「停在原样，到点直接拆掉」，免得边右滑边往下掉。
    route.navigator!.pop();
    // ignore: invalid_use_of_protected_member
    final AnimationController? controller = route.controller;
    if (controller != null && controller.status == AnimationStatus.reverse) {
      unawaited(
        controller
            .animateBack(0, duration: duration, curve: const Threshold(1))
            .orCancel
            .catchError((Object _) {}),
      );
    }
    await _offset
        .animateTo(extent, duration: duration, curve: _kPopupSettleCurve)
        .orCancel
        .catchError((Object _) {});
  }

  Future<void> _springBack() async {
    _settling = true;
    await _offset
        .animateTo(
          0,
          duration: _kPopupSettleDuration,
          curve: _kPopupSettleCurve,
        )
        .orCancel
        .catchError((Object _) {});
    _active = null;
    _settling = false;
  }

  // ---- 命中判定 ----

  /// 按下时决定这根手指怎么办。[path] 是命中路径里属于本区域子树的那一段。
  _PointerRole _classify(PointerDownEvent event, Iterable<HitTestTarget> path) {
    if (_resolveIntent() == _SwipeIntent.none) return _PointerRole.ignore;

    final bool isMouse =
        event.kind == PointerDeviceKind.mouse ||
        event.kind == PointerDeviceKind.trackpad;
    if (isMouse && !(widget.popup?.swipeEnabledEverywhere ?? false)) {
      return _PointerRole.ignore;
    }

    // 里面还有一层自己能滑的（设置树的嵌套导航器）：先归它。
    for (final HitTestTarget target in path) {
      if (target is _RenderSwipeDismissRegion &&
          target.state._resolveIntent() != _SwipeIntent.none) {
        return _PointerRole.ignore;
      }
    }

    final double x = event.localPosition.dx;
    if (widget.popup == null) {
      // 安卓的系统返回手势占着左边缘，别和它同时动。
      final double systemEdge = MediaQuery.systemGestureInsetsOf(context).left;
      if (defaultTargetPlatform == TargetPlatform.android && x < systemEdge) {
        return _PointerRole.ignore;
      }
      // 被拦着（全屏播放、多选…）时边缘不再优先：框架的边缘手势那时本来就不响应，
      // 抢过来等于在全屏 / 锁定画面时蹭一下边就退出全屏。
      if (defaultTargetPlatform == TargetPlatform.iOS &&
          !_vetoed &&
          x < math.max(_kEdgeWidth, MediaQuery.paddingOf(context).left)) {
        return _PointerRole.front;
      }
    }

    if (_claimsHorizontalDrag(path)) return _PointerRole.ignore;
    // 鼠标按住拖还有选字等含义：排到最后，让里面的先认领。
    return isMouse ? _PointerRole.back : _PointerRole.front;
  }

  void _addPointer(PointerDownEvent event) {
    _recognizer
      ..gestureSettings = MediaQuery.maybeGestureSettingsOf(context)
      ..addPointer(event);
  }

  @override
  Widget build(BuildContext context) {
    return _SwipeDismissSurface(
      state: this,
      offset: _offset,
      // 页面被拦截时的阻尼位移会露出一条缝，那后面的上一页并没有在画。
      background: widget.popup == null
          ? Theme.of(context).colorScheme.surface
          : null,
      child: widget.child,
    );
  }
}

/// 手指在竞技场里的站位。
enum _PointerRole { ignore, front, back }

/// 判定「已经滑到头」的像素容差。
const double _kBoundaryTolerance = 0.5;

/// 手指底下有没有会吃掉**向右**拖动的东西。
bool _claimsHorizontalDrag(Iterable<HitTestTarget> path) {
  final Set<RenderObject> judged = <RenderObject>{};
  for (final HitTestTarget target in path) {
    if (target is RenderMetaData &&
        identical(target.metaData, HorizontalDragZone._marker)) {
      return true;
    }
    if (target is RenderEditable) {
      // 编辑中的输入框横拖是移动光标；单行长文本已经横滚过时也要能滚回去。
      final ViewportOffset offset = target.offset;
      final bool scrolled =
          target.maxLines == 1 && offset.hasPixels && offset.pixels > 0;
      if (target.hasFocus || scrolled) return true;
      continue;
    }
    // 带 onPan* / onHorizontalDrag* 的 GestureDetector，以及每一只横向 Scrollable，
    // 都会在路径上留下语义手势节点。
    if (target is RenderSemanticsGestureHandler) {
      if (target.onHorizontalDragUpdate == null) continue;
      final RenderObject? viewport = _viewportBelow(target);
      // 不是 Scrollable，是自己写的横拖区域，没有「滚到头」一说。
      if (viewport == null) return true;
      if (!judged.add(viewport)) continue;
      if (_viewportConsumesRightDrag(viewport) ?? true) return true;
      continue;
    }
    final bool? consumes = _viewportConsumesRightDrag(target);
    if (consumes == null) continue;
    judged.add(target as RenderObject);
    if (consumes) return true;
  }
  return false;
}

/// 从 Scrollable 的语义手势节点往下找它自己的 viewport。
///
/// viewport 只有在手指真的碰到内容时才进命中路径，横向标签条的空隙、卡片间距都
/// 碰不到，只有 Scrollable 那层手势节点恒在。中间是固定的一串单孩子，一分叉就说明
/// 不是 Scrollable。
RenderObject? _viewportBelow(RenderObject start) {
  RenderObject? current = start;
  for (int depth = 0; depth < 8; depth++) {
    RenderObject? onlyChild;
    int count = 0;
    current!.visitChildren((RenderObject child) {
      onlyChild = child;
      count++;
    });
    if (count != 1) return null;
    if (onlyChild is RenderAbstractViewport) return onlyChild;
    current = onlyChild;
  }
  return null;
}

/// 这只 viewport 还能不能随右滑继续滚；不是横向 viewport 时返回 null。
bool? _viewportConsumesRightDrag(HitTestTarget target) {
  if (target is! RenderAbstractViewport) return null;
  final AxisDirection direction;
  final ViewportOffset offset;
  if (target is RenderViewportBase) {
    direction = target.axisDirection;
    offset = target.offset;
  } else {
    // SingleChildScrollView 的 viewport 是私有类，没有公共基类声明这两个字段。
    final dynamic viewport = target;
    try {
      final dynamic rawDirection = viewport.axisDirection;
      final dynamic rawOffset = viewport.offset;
      if (rawDirection is! AxisDirection || rawOffset is! ViewportOffset) {
        return null;
      }
      direction = rawDirection;
      offset = rawOffset;
    } on NoSuchMethodError {
      return null;
    }
  }
  if (axisDirectionToAxis(direction) != Axis.horizontal) return null;
  if (offset is! ScrollPosition) return null;
  if (!offset.hasPixels || !offset.hasContentDimensions) return null;
  if (!offset.physics.shouldAcceptUserOffset(offset)) return null;
  // 右滑让内容右移：正向列表是偏移变小，反向列表是偏移变大。
  return direction == AxisDirection.right
      ? offset.pixels > offset.minScrollExtent + _kBoundaryTolerance
      : offset.pixels < offset.maxScrollExtent - _kBoundaryTolerance;
}

class _SwipeDismissSurface extends SingleChildRenderObjectWidget {
  const _SwipeDismissSurface({
    required this.state,
    required this.offset,
    required this.background,
    required super.child,
  });

  final _SwipeDismissRegionState state;
  final ValueListenable<double> offset;
  final Color? background;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSwipeDismissRegion(
        state: state,
        offset: offset,
        background: background,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderSwipeDismissRegion renderObject,
  ) {
    renderObject.background = background;
  }
}

/// 命中路径里本区域自己的登记。一头一尾各一条，见 [_PointerRole]。
class _SwipeHitEntry extends BoxHitTestEntry {
  _SwipeHitEntry(
    _RenderSwipeDismissRegion super.target,
    super.localPosition, {
    required this.isFront,
    required this.path,
    required this.start,
  });

  final bool isFront;

  /// 整条命中路径（活的），本区域子树占 `[start, end)`。
  final Iterable<HitTestEntry<HitTestTarget>> path;
  final int start;
  int end = 0;
}

class _RenderSwipeDismissRegion extends RenderProxyBox {
  _RenderSwipeDismissRegion({
    required this.state,
    required ValueListenable<double> offset,
    required Color? background,
  }) : _offset = offset,
       _background = background;

  final _SwipeDismissRegionState state;
  final ValueListenable<double> _offset;

  Color? _background;
  set background(Color? value) {
    if (value == _background) return;
    _background = value;
    if (_offset.value != 0) markNeedsPaint();
  }

  final Set<int> _pointersDown = <int>{};
  bool _addAtBack = false;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _offset.addListener(markNeedsPaint);
  }

  @override
  void detach() {
    _offset.removeListener(markNeedsPaint);
    super.detach();
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    if (!size.contains(position)) return false;

    final _SwipeHitEntry front = _SwipeHitEntry(
      this,
      position,
      isFront: true,
      path: result.path,
      start: result.path.length + 1,
    );
    result.add(front);

    // 拖动中再落下的手指到此为止：不让它碰到里面的按钮，也不漏到下面一层。
    if (_pointersDown.isNotEmpty && state._active != null) {
      front.end = front.start;
      return true;
    }

    final bool hit = result.addWithPaintOffset(
      offset: Offset(_offset.value, 0),
      position: position,
      hitTest: (BoxHitTestResult result, Offset transformed) =>
          child?.hitTest(result, position: transformed) ?? false,
    );
    front.end = result.path.length;
    result.add(
      _SwipeHitEntry(
        this,
        position,
        isFront: false,
        path: result.path,
        start: front.start,
      )..end = front.end,
    );
    // 弹窗四周的空白没有命中内容，要继续往下给遮罩（点空白关闭）。
    return hit;
  }

  @override
  void handleEvent(PointerEvent event, HitTestEntry<HitTestTarget> entry) {
    if (entry is! _SwipeHitEntry) return;
    if (event is PointerDownEvent) {
      if (entry.isFront) {
        _handleDown(event, entry);
      } else if (_addAtBack) {
        _addAtBack = false;
        state._addPointer(event);
      }
      return;
    }
    if (event is PointerUpEvent || event is PointerCancelEvent) {
      _pointersDown.remove(event.pointer);
    }
  }

  void _handleDown(PointerDownEvent event, _SwipeHitEntry entry) {
    _addAtBack = false;
    final bool isSecondary = _pointersDown.isNotEmpty;
    _pointersDown.add(event.pointer);
    if (isSecondary) {
      // 还没开始拖就来了第二根手指：是捏合 / 双指操作，整次都不参与。
      if (state._active == null) state._recognizer.abandon();
      return;
    }
    final Iterable<HitTestTarget> path = entry.path
        .skip(entry.start)
        .take(math.max(0, entry.end - entry.start))
        .map((HitTestEntry<HitTestTarget> e) => e.target);
    switch (state._classify(event, path)) {
      case _PointerRole.ignore:
        break;
      case _PointerRole.front:
        state._addPointer(event);
      case _PointerRole.back:
        _addAtBack = true;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final double dx = _offset.value;
    final RenderBox? child = this.child;
    if (child == null) return;
    if (dx == 0) {
      context.paintChild(child, offset);
      return;
    }
    final Color? background = _background;
    if (background != null) {
      context.canvas.drawRect(offset & size, Paint()..color = background);
    }
    context.paintChild(child, offset + Offset(dx, 0));
  }

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) {
    transform.translateByDouble(_offset.value, 0, 0, 1);
  }
}

/// 只认**向右**、只跟**第一根手指**的横拖识别器。
///
/// 没有继承 `HorizontalDragGestureRecognizer`：它两个方向都认，多指策略又会把拖动
/// 交给最新落下的那根手指（见文件头「两个老坑」）。
class _SwipeRecognizer extends OneSequenceGestureRecognizer {
  _SwipeRecognizer({super.debugOwner});

  late VoidCallback onStart;

  /// 每次移动的横向增量（像素）。
  late ValueChanged<double> onUpdate;

  /// 松手时的横向速度（像素每秒）；手指被系统收走时为 0。
  late ValueChanged<double> onEnd;

  int? _pointer;
  Offset _origin = Offset.zero;
  double _lastX = 0;
  VelocityTracker? _velocity;

  bool _arenaWon = false;
  bool _passedSlop = false;
  bool _dragging = false;

  @override
  bool isPointerAllowed(PointerDownEvent event) =>
      _pointer == null && super.isPointerAllowed(event);

  @override
  void handleNonAllowedPointer(PointerDownEvent event) {}

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    _pointer = event.pointer;
    _origin = event.position;
    _lastX = event.position.dx;
    _velocity = defaultTargetPlatform == TargetPlatform.iOS
        ? IOSScrollViewFlingVelocityTracker(event.kind)
        : VelocityTracker.withKind(event.kind);
    _velocity!.addPosition(event.timeStamp, event.position);
    _arenaWon = _passedSlop = _dragging = false;
  }

  /// 没开始拖就退出；已经在拖的不受影响。
  void abandon() {
    if (_dragging) return;
    final int? pointer = _pointer;
    if (pointer == null) return;
    resolve(GestureDisposition.rejected);
    stopTrackingPointer(pointer);
  }

  @override
  void handleEvent(PointerEvent event) {
    if (event.pointer != _pointer) return;
    if (event is PointerMoveEvent) {
      _velocity!.addPosition(event.timeStamp, event.position);
      if (_dragging) {
        final double delta = event.position.dx - _lastX;
        _lastX = event.position.dx;
        onUpdate(delta);
        return;
      }
      final Offset moved = event.position - _origin;
      final double slop = computeHitSlop(event.kind, gestureSettings);
      if (moved.dx < -slop ||
          (moved.dy.abs() > slop && moved.dy.abs() >= moved.dx)) {
        abandon();
        return;
      }
      // 明显是横着走才认，斜着划列表时不抢。
      if (moved.dx > slop && moved.dx > moved.dy.abs() * 1.2) {
        _passedSlop = true;
        _lastX = event.position.dx;
        resolve(GestureDisposition.accepted);
        _maybeStart();
      }
      return;
    }
    if (event is PointerUpEvent || event is PointerCancelEvent) {
      if (_dragging) {
        _dragging = false;
        onEnd(
          event is PointerUpEvent
              ? _velocity!.getVelocity().pixelsPerSecond.dx
              : 0,
        );
      } else {
        resolve(GestureDisposition.rejected);
      }
      stopTrackingPointer(event.pointer);
    }
  }

  void _maybeStart() {
    if (!_arenaWon || !_passedSlop || _dragging) return;
    _dragging = true;
    onStart();
  }

  @override
  void acceptGesture(int pointer) {
    if (pointer != _pointer) return;
    _arenaWon = true;
    _maybeStart();
  }

  @override
  void rejectGesture(int pointer) {
    if (pointer == _pointer) stopTrackingPointer(pointer);
  }

  @override
  void didStopTrackingLastPointer(int pointer) {
    _pointer = null;
    _velocity = null;
    _arenaWon = _passedSlop = _dragging = false;
  }

  @override
  String get debugDescription => 'swipe dismiss';
}
