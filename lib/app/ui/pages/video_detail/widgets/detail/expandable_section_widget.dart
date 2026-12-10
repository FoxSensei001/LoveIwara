import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/tabs/shared_ui_constants.dart';

class ExpandableSectionWidget extends StatefulWidget {
  final String title;
  final IconData icon;
  final Widget child;
  final bool initiallyExpanded;
  final VoidCallback? onHelpTap;
  final bool showHelpButton;
  final bool showToggleButton;

  /// 头部右侧、展开/收起按钮左侧的自定义操作控件（如标签的「原文/译文」切换）。
  final Widget? headerAction;

  const ExpandableSectionWidget({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.initiallyExpanded = true,
    this.onHelpTap,
    this.showHelpButton = false,
    this.showToggleButton = true,
    this.headerAction,
  });

  @override
  State<ExpandableSectionWidget> createState() =>
      _ExpandableSectionWidgetState();
}

/// 标题行里的图标钮：28 见方、不撑出 48 的点按区——否则标题行被撑到 48 高，
/// 标题离下面内容的距离就比别的卡片大一截。
final ButtonStyle _headerButtonStyle = IconButton.styleFrom(
  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  padding: EdgeInsets.zero,
  minimumSize: const Size.square(28),
  maximumSize: const Size.square(28),
);

class _ExpandableSectionWidgetState extends State<ExpandableSectionWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    if (_isExpanded) {
      _animationController.value = 1.0;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleToggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.55),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: colorScheme.outline.withValues(alpha: 0.15)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: widget.showToggleButton ? _handleToggle : null,
        child: Padding(
          padding: const EdgeInsets.all(UIConstants.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(widget.icon, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: UIConstants.iconTextSpacing),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                  if (widget.headerAction != null)
                    IconButtonTheme(
                      data: IconButtonThemeData(style: _headerButtonStyle),
                      child: widget.headerAction!,
                    ),
                  if (widget.showHelpButton)
                    Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: widget.onHelpTap,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.help_outline,
                            size: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ),
                    ),
                  if (widget.showToggleButton)
                    IconButton(
                      style: _headerButtonStyle,
                      icon: AnimatedRotation(
                        turns: _isExpanded ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeOutCubic,
                        child: const Icon(Icons.keyboard_arrow_down, size: 20),
                      ),
                      onPressed: _handleToggle,
                    ),
                ],
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOutCubic,
                  );
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, -0.1),
                        end: Offset.zero,
                      ).animate(curvedAnimation),
                      child: SizeTransition(
                        sizeFactor: Tween<double>(
                          begin: 0.0,
                          end: 1.0,
                        ).animate(curvedAnimation),
                        axis: Axis.vertical,
                        alignment: Alignment.topLeft,
                        child: child,
                      ),
                    ),
                  );
                },
                child: _isExpanded
                    ? Column(
                        key: ValueKey('expanded_${widget.title}'),
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 标题行高 28、字高 20，上下各多出 4：这里补到与没有
                          // 按钮的卡片（「操作」）同样的标题到内容距离。
                          const SizedBox(
                            height: UIConstants.interElementSpacing - 4,
                          ),
                          widget.child,
                        ],
                      )
                    : SizedBox.shrink(
                        key: ValueKey('collapsed_${widget.title}'),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
