import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:i_iwara/app/ui/widgets/motion/swipe_dismiss.dart';
import 'package:material_ui/material_ui.dart';

// 底部弹层的 iOS 式叠层。
//
// 弹层上再开弹层时，下面那张缩小、退到上面那张后头，只露出一条顶边；上面那张被
// 拖动 / 横滑 / 关闭时，下面那张跟着同一份几何复原。层数不限。
//
// # 为什么量几何，而不是拿 `secondaryAnimation` 插值
//
// 1. 每张弹层高度不同、还会中途变（键盘、加载完内容、可拖拽高度的弹层），下面那张
//    该退到哪儿取决于上面那张**此刻的顶边**在哪，不是一个 0→1 的进度。
// 2. 可拖拽高度的弹层（`DraggableScrollableSheet`）往下拖时变的是自己的高度，路由
//    动画一直停在 1。
// 3. `secondaryAnimation` 只跟紧挨着的上一层，第三张弹层动的时候最底下那张收不到。
//
// 所以每条路由登记进 [_SheetStack]，下面那张在**绘制时**从最上面一张往下推出自己的
// 位置。布局先于绘制，读到的一定是这一帧的几何，不会慢一帧。

/// 每往后退一层缩小多少。
const double _kScaleStep = 0.07;

/// 最多按退几层来缩；再往后的反正只剩一条边。
const double _kMaxScaleDepth = 3;

/// 下层顶边露出在上层之上的高度。
const double _kPeek = 10;

/// 已经有弹层垫底时，新弹层的遮罩。整套 54% 再叠一遍，下面那张就黑成一片了。
const Color _kStackedBarrierColor = Colors.black26;

/// 全站底部弹层的唯一入口：`showModalBottomSheet` 的同参替代，带叠层与横滑关闭。
///
/// 一般不直接用它：有统一外壳的走 `showGlassBottomSheet` /
/// `showGlassDraggableBottomSheet`，拿不到 context 的走 `showAppBottomSheet`，它们
/// 都落到这里。
Future<T?> showStackedBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  Color? backgroundColor,
  double? elevation,
  ShapeBorder? shape,
  bool isScrollControlled = false,
  bool useRootNavigator = false,
  bool isDismissible = true,
  bool enableDrag = true,
  bool? showDragHandle,
}) {
  final NavigatorState navigator = Navigator.of(
    context,
    rootNavigator: useRootNavigator,
  );
  final MaterialLocalizations localizations = MaterialLocalizations.of(context);
  return navigator.push<T>(
    StackedBottomSheetRoute<T>(
      builder: builder,
      capturedThemes: InheritedTheme.capture(
        from: context,
        to: navigator.context,
      ),
      isScrollControlled: isScrollControlled,
      barrierLabel: localizations.scrimLabel,
      barrierOnTapHint: localizations.scrimOnTapHint(
        localizations.bottomSheetLabel,
      ),
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      isDismissible: isDismissible,
      modalBarrierColor: Theme.of(context).bottomSheetTheme.modalBarrierColor,
      enableDrag: enableDrag,
      showDragHandle: showDragHandle,
    ),
  );
}

class StackedBottomSheetRoute<T> extends ModalBottomSheetRoute<T>
    with SwipeDismissiblePopup<T> {
  StackedBottomSheetRoute({
    required super.builder,
    required super.isScrollControlled,
    super.capturedThemes,
    super.barrierLabel,
    super.barrierOnTapHint,
    super.backgroundColor,
    super.elevation,
    super.shape,
    super.isDismissible,
    super.modalBarrierColor,
    super.enableDrag,
    super.showDragHandle,
  });

  _SheetStack? _stack;
  bool _hasSheetBelow = false;

  /// 内容盒子，由 [_SheetProbe] 登记；绘制下层时拿它量这张弹层此刻的顶边。
  RenderBox? _content;

  /// 可拖拽高度的弹层：此刻高度 ÷ 打开时的高度。
  double _extentFactor = 1;

  @override
  Color get barrierColor =>
      _hasSheetBelow ? _kStackedBarrierColor : super.barrierColor;

  @override
  WidgetBuilder get builder => _buildProbed;

  Widget _buildProbed(BuildContext context) =>
      _SheetProbe(route: this, child: super.builder(context));

  @override
  void install() {
    final _SheetStack stack = _stack = _SheetStack.of(navigator!);
    _hasSheetBelow = stack.routes.isNotEmpty;
    super.install();
    stack.add(this);
    animation!.addListener(stack.changed);
    swipeProgress.addListener(stack.changed);
  }

  @override
  void dispose() {
    final _SheetStack? stack = _stack;
    if (stack != null) {
      animation?.removeListener(stack.changed);
      swipeProgress.removeListener(stack.changed);
      stack.remove(this);
    }
    super.dispose();
  }

  void _setExtentFactor(double value) {
    if (value == _extentFactor) return;
    _extentFactor = value;
    _stack?.changed();
  }

  /// 此刻露在屏幕里的高度，以及「在场程度」（0 = 完全没出现，1 = 完全打开）。
  ({double height, double presence}) _measure(double bottom) {
    final RenderBox? box = _content;
    if (box == null || !box.attached || !box.hasSize || box.size.isEmpty) {
      return (height: 0, presence: 0);
    }
    // 框架自带拖拽条时，内容上面还垫着它那一截。
    final double handle = (showDragHandle ?? false)
        ? kMinInteractiveDimension
        : 0;
    final double full = box.size.height + handle;
    // 沿父链累加布局偏移，量到自己那层 [_RenderSheetStackLayer] 为止：叠层缩放和
    // 横滑位移都是绘制期的事，不会混进来。
    double top = 0;
    RenderObject? node = box;
    while (node != null && node is! _RenderSheetStackLayer) {
      final ParentData? parentData = node.parentData;
      if (parentData is BoxParentData) top += parentData.offset.dy;
      node = node.parent;
    }
    final double visible = (bottom - (top - handle)).clamp(0.0, full);
    final double stay = 1 - swipeProgress.value;
    return (
      height: visible * stay,
      presence: visible / full * _extentFactor * stay,
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return _SheetStackLayer(
      route: this,
      topInset: MediaQuery.paddingOf(context).top,
      child: super.buildTransitions(
        context,
        animation,
        secondaryAnimation,
        RepaintBoundary(child: child),
      ),
    );
  }
}

/// 同一只导航器上正开着的底部弹层，自下而上。
class _SheetStack extends ChangeNotifier {
  static final Expando<_SheetStack> _stacks = Expando<_SheetStack>();

  static _SheetStack of(NavigatorState navigator) =>
      _stacks[navigator] ??= _SheetStack();

  final List<StackedBottomSheetRoute<dynamic>> routes =
      <StackedBottomSheetRoute<dynamic>>[];

  void add(StackedBottomSheetRoute<dynamic> route) {
    routes.add(route);
    changed();
  }

  void remove(StackedBottomSheetRoute<dynamic> route) {
    routes.remove(route);
    changed();
  }

  void changed() => notifyListeners();
}

/// 登记弹层内容的盒子，并听可拖拽高度的变化。
class _SheetProbe extends StatefulWidget {
  const _SheetProbe({required this.route, required this.child});

  final StackedBottomSheetRoute<dynamic> route;
  final Widget child;

  @override
  State<_SheetProbe> createState() => _SheetProbeState();
}

class _SheetProbeState extends State<_SheetProbe> {
  bool _onExtent(DraggableScrollableNotification notification) {
    if (notification.initialExtent > 0) {
      widget.route._setExtentFactor(
        (notification.extent / notification.initialExtent).clamp(0.0, 1.0),
      );
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<DraggableScrollableNotification>(
      onNotification: _onExtent,
      child: _SheetProbeBox(route: widget.route, child: widget.child),
    );
  }
}

class _SheetProbeBox extends SingleChildRenderObjectWidget {
  const _SheetProbeBox({required this.route, required super.child});

  final StackedBottomSheetRoute<dynamic> route;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSheetProbe(route);
}

class _RenderSheetProbe extends RenderProxyBox {
  _RenderSheetProbe(this.route);

  final StackedBottomSheetRoute<dynamic> route;
  Size? _lastSize;

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    route._content = this;
  }

  @override
  void detach() {
    if (identical(route._content, this)) route._content = null;
    super.detach();
  }

  @override
  void performLayout() {
    super.performLayout();
    // 高度变了（键盘、内容加载完、拖高拖低），下面那几张要跟着挪。
    if (size != _lastSize) {
      _lastSize = size;
      route._stack?.changed();
    }
  }
}

class _SheetStackLayer extends SingleChildRenderObjectWidget {
  const _SheetStackLayer({
    required this.route,
    required this.topInset,
    required super.child,
  });

  final StackedBottomSheetRoute<dynamic> route;
  final double topInset;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderSheetStackLayer(route: route, topInset: topInset);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderSheetStackLayer renderObject,
  ) {
    renderObject.topInset = topInset;
  }
}

/// 把自己这张弹层画到叠层里该在的位置。
class _RenderSheetStackLayer extends RenderProxyBox {
  _RenderSheetStackLayer({required this.route, required double topInset})
    : _topInset = topInset;

  final StackedBottomSheetRoute<dynamic> route;

  double _topInset;
  set topInset(double value) {
    if (value == _topInset) return;
    _topInset = value;
    markNeedsPaint();
  }

  final LayerHandle<TransformLayer> _transformLayer =
      LayerHandle<TransformLayer>();

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    route._stack?.addListener(_onStackChanged);
  }

  @override
  void detach() {
    route._stack?.removeListener(_onStackChanged);
    super.detach();
  }

  @override
  void dispose() {
    _transformLayer.layer = null;
    super.dispose();
  }

  /// 最上面那张从不变形，它自己在动的时候不用重画；[_moved] 兜住「刚从下层变回
  /// 最上层」的那一帧。
  bool _moved = false;

  void _onStackChanged() {
    if (_moved || !identical(route._stack?.routes.lastOrNull, route)) {
      markNeedsPaint();
    }
  }

  /// 从最上面一张往下推：每张的顶边都要比它上面那张高出一条 [_kPeek]。
  Matrix4? _resolveTransform() {
    final List<StackedBottomSheetRoute<dynamic>> routes =
        route._stack?.routes ?? const <StackedBottomSheetRoute<dynamic>>[];
    final int index = routes.indexOf(route);
    if (index < 0 || index == routes.length - 1) return null;

    final double bottom = size.height;
    // 再高也别顶进状态栏里。
    final double ceiling = math.max(8, _topInset * 0.75);
    double topAbove = bottom;
    double presenceAbove = 0;
    double depth = 0;
    double scale = 1;
    double lift = 0;
    for (int i = routes.length - 1; i >= index; i--) {
      final ({double height, double presence}) m = routes[i]._measure(bottom);
      scale = 1 - _kScaleStep * math.min(depth, _kMaxScaleDepth);
      final double restTop = bottom - m.height * scale;
      double top = restTop;
      if (i != routes.length - 1) {
        // 上面那张比自己高才需要往上挪；比自己矮时顶边本来就露着。
        top = math.min(restTop, topAbove - _kPeek * presenceAbove);
        top = math.min(restTop, math.max(top, ceiling));
      }
      lift = restTop - top;
      topAbove = top;
      presenceAbove = m.presence;
      depth += m.presence;
    }
    if (scale == 1 && lift == 0) return null;
    final double centerX = size.width / 2;
    return Matrix4.identity()
      ..translateByDouble(centerX, bottom - lift, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1)
      ..translateByDouble(-centerX, -bottom, 0, 1);
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final Matrix4? transform = _resolveTransform();
    _moved = transform != null;
    if (transform == null) {
      _transformLayer.layer = null;
      super.paint(context, offset);
      return;
    }
    _transformLayer.layer = context.pushTransform(
      needsCompositing,
      offset,
      transform,
      super.paint,
      oldLayer: _transformLayer.layer,
    );
  }

  @override
  void applyPaintTransform(RenderObject child, Matrix4 transform) {
    final Matrix4? own = hasSize ? _resolveTransform() : null;
    if (own != null) transform.multiply(own);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return result.addWithPaintTransform(
      transform: _resolveTransform(),
      position: position,
      hitTest: (BoxHitTestResult result, Offset position) =>
          super.hitTestChildren(result, position: position),
    );
  }
}
