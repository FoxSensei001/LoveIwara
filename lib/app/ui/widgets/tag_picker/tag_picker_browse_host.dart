import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_side_drawer.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/show_tag_picker_panel.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_panel.dart';

/// 窗口宽到这个数，「浏览全部标签」就改开大面板而不是在抽屉里换页。
const double _roomyBreakpoint = 840;

/// 一栏的「浏览全部标签」：上面有 [TagPickerBrowseHost] 就在宿主里原地换成
/// 面板；没有（一栏摆在弹层 / 弹窗里）就退回 [showTagPickerPanel]。
///
/// [context] 必须在宿主**下面**（一栏的宿主页面自己 build 出宿主时，用
/// `Builder` 取一个下层的 context）。
Future<void> openTagPickerBrowser(
  BuildContext context,
  TagPickerController controller, {
  String? title,
}) async {
  final host = context.findAncestorStateOfType<_TagPickerBrowseHostState>();
  // 屏幕够宽（平板、桌面）就不挤在抽屉里：开大面板，左边分组栏、右边标签墙。
  final roomy = MediaQuery.sizeOf(context).width >= _roomyBreakpoint;
  if (host != null && !roomy) {
    host._open(controller, title);
    return;
  }
  await showTagPickerPanel(
    context,
    controller.config,
    controller,
    title: title,
  );
}

/// 侧边抽屉里的「原地换页」：一栏点「浏览全部标签」时，整只抽屉的内容换成
/// [TagPickerPanel]；面板上的返回 / 完成 / Esc / 系统返回再换回表单。
///
/// 表单一直挂在底下（滚动位置、输入框里的字都在），浏览时只是不接收点按和
/// 焦点。面板从右侧滑入、淡入，退出反过来。
///
/// 抽屉宽度由 `glass_side_drawer.dart` 定死（宽屏 380），这里不加宽：面板在
/// 这个宽度下走一栏（分组目录下钻）。
class TagPickerBrowseHost extends StatefulWidget {
  const TagPickerBrowseHost({super.key, required this.child});

  /// 抽屉的表单（通常是 `GlassFilterDrawerShell`）。
  final Widget child;

  @override
  State<TagPickerBrowseHost> createState() => _TagPickerBrowseHostState();
}

class _TagPickerBrowseHostState extends State<TagPickerBrowseHost>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    reverseDuration: GlassTokens.motionDuration,
  );

  late final Animation<double> _curve = CurvedAnimation(
    parent: _anim,
    curve: GlassTokens.motionCurve,
    reverseCurve: Curves.easeInCubic,
  );

  TagPickerController? _controller;
  String? _title;

  bool get _browsing => _controller != null;

  void _open(TagPickerController controller, String? title) {
    setState(() {
      _controller = controller;
      _title = title;
    });
    _anim.forward();
  }

  Future<void> _close() async {
    if (!_browsing) return;
    await _anim.reverse();
    if (!mounted || !_anim.isDismissed) return;
    setState(() => _controller = null);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    return PopScope(
      // 浏览时系统返回 / 点遮罩不直接关抽屉；退哪一层由面板自己的 PopScope
      // 决定（退到顶时它调 onBack，也就是这里的 [_close]）。
      canPop: !_browsing,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ExcludeFocus(
            excluding: _browsing,
            child: IgnorePointer(ignoring: _browsing, child: widget.child),
          ),
          if (c != null) Positioned.fill(child: _buildPanel(context, c)),
        ],
      ),
    );
  }

  Widget _buildPanel(BuildContext context, TagPickerController c) {
    final cs = Theme.of(context).colorScheme;
    final bg =
        DrawerTheme.of(context).backgroundColor ?? cs.surfaceContainerLow;
    // 宿主包在抽屉外面，抽屉自己的圆角裁不到面板：照抽屉的形状再裁一次。
    final radius = BorderRadiusDirectional.horizontal(
      start: const Radius.circular(kGlassSideDrawerCornerRadius),
    ).resolve(Directionality.of(context));
    return FadeTransition(
      opacity: _curve,
      child: SlideTransition(
        position: _curve.drive(
          Tween(begin: const Offset(0.08, 0), end: Offset.zero),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: ColoredBox(
            color: bg,
            child: SafeArea(
              left: false,
              right: false,
              child: TagPickerPanel(
                controller: c,
                title: _title,
                background: bg,
                onBack: _close,
                onDone: _close,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
