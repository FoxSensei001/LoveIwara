import 'dart:async';

import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:material_ui/material_ui.dart';

/// 作者页头部的标签胶囊（高级会员 / 身份 / 朋友 / 关注了你）。
///
/// 尺寸与翻译胶囊（TranslationPill）同一套：高 30、全圆角、左右 10 内边距，
/// 作者页一排标签和正文里的翻译胶囊看起来是一家人。
class ProfileTagChip extends StatelessWidget {
  const ProfileTagChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
    this.trailing,
    this.gradient,
  });

  final String label;

  /// 主色：底色取它的淡色、字和图标用它本身。给了 [gradient] 时字为白色。
  final Color color;
  final IconData? icon;
  final IconData? trailing;
  final Gradient? gradient;

  static const double height = 30;

  @override
  Widget build(BuildContext context) {
    final fg = gradient != null ? Colors.white : color;
    return Container(
      height: height,
      padding: EdgeInsets.only(left: 10, right: trailing != null ? 8 : 10),
      decoration: BoxDecoration(
        color: gradient == null ? color.withValues(alpha: 0.14) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              color: fg,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              height: 1,
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 4),
            Icon(trailing, size: 14, color: fg.withValues(alpha: 0.8)),
          ],
        ],
      ),
    );
  }
}

/// 作者页的身份标签（受限 / 限制 / 版主 …）。
///
/// 末尾带「?」、手形光标，看得出能点。说明浮窗：
/// - 桌面鼠标悬停即出、移开即收（移进浮窗里不收）；
/// - 点按则「钉住」，要点右上角关闭或点浮窗外面才收。
/// 释义取自网页端各身份的说明，拆成逐条要点。
class UserRoleBadge extends StatefulWidget {
  const UserRoleBadge({super.key, required this.role});

  final String role;

  @override
  State<UserRoleBadge> createState() => _UserRoleBadgeState();
}

class _UserRoleBadgeState extends State<UserRoleBadge> {
  final OverlayPortalController _portal = OverlayPortalController();
  final GlobalKey _anchorKey = GlobalKey();
  final Object _tapGroup = Object();
  bool _pinned = false;
  bool _overBadge = false;
  bool _overCard = false;
  Timer? _hoverTimer;

  @override
  void dispose() {
    _hoverTimer?.cancel();
    super.dispose();
  }

  void _show() {
    if (!_portal.isShowing) setState(_portal.show);
  }

  void _hide() {
    _hoverTimer?.cancel();
    _pinned = false;
    if (_portal.isShowing) setState(_portal.hide);
  }

  void _onHoverChanged() {
    _hoverTimer?.cancel();
    if (_pinned) return;
    if (_overBadge || _overCard) {
      _hoverTimer = Timer(const Duration(milliseconds: 220), _show);
    } else {
      // 给鼠标从标签挪到浮窗留一点时间
      _hoverTimer = Timer(const Duration(milliseconds: 180), () {
        if (!_overBadge && !_overCard && !_pinned) _hide();
      });
    }
  }

  void _onTap() {
    if (_pinned) {
      _hide();
    } else {
      _hoverTimer?.cancel();
      _pinned = true;
      _show();
    }
  }

  ({String name, Color tone, IconData icon, bool explained}) _spec(
    ColorScheme cs,
  ) {
    final r = slang.t.userRole;
    return switch (widget.role) {
      'limited' => (
        name: r.limited,
        tone: const Color(0xFFE08A00),
        icon: Icons.hourglass_top_rounded,
        explained: true,
      ),
      'restricted' => (
        name: r.restricted,
        tone: cs.error,
        icon: Icons.block_rounded,
        explained: true,
      ),
      'admin' => (
        name: r.admin,
        tone: const Color(0xFF5C6BC0),
        icon: Icons.shield_outlined,
        explained: true,
      ),
      'officer' => (
        name: r.officer,
        tone: const Color(0xFF5C6BC0),
        icon: Icons.shield_outlined,
        explained: true,
      ),
      'moderator' => (
        name: r.moderator,
        tone: const Color(0xFF5C6BC0),
        icon: Icons.shield_outlined,
        explained: true,
      ),
      'janitor' => (
        name: r.janitor,
        tone: const Color(0xFF5C6BC0),
        icon: Icons.shield_outlined,
        explained: true,
      ),
      _ => (
        name: widget.role.toUpperCase(),
        tone: const Color(0xFF5C6BC0),
        icon: Icons.shield_outlined,
        explained: false,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final spec = _spec(cs);
    final chip = ProfileTagChip(
      label: spec.name,
      color: spec.tone,
      icon: spec.icon,
      trailing: spec.explained ? Icons.help_outline_rounded : null,
    );
    if (!spec.explained) return chip;

    return TapRegion(
      groupId: _tapGroup,
      onTapOutside: (_) => _hide(),
      child: KeyedSubtree(
        key: _anchorKey,
        child: OverlayPortal(
          controller: _portal,
          overlayChildBuilder: (overlayContext) {
            // 以标签在浮层坐标系里的位置为锚，由布局委托量完可用空间再摆：
            // 横向夹在屏内，下方放不下就翻到上方。
            final anchorBox =
                _anchorKey.currentContext?.findRenderObject() as RenderBox?;
            final overlayBox =
                Overlay.of(overlayContext).context.findRenderObject()
                    as RenderBox?;
            if (anchorBox == null || overlayBox == null) {
              return const SizedBox.shrink();
            }
            final topLeft = anchorBox.localToGlobal(
              Offset.zero,
              ancestor: overlayBox,
            );
            final anchor = topLeft & anchorBox.size;
            final pad = MediaQuery.paddingOf(overlayContext);
            return Positioned.fill(
              child: CustomSingleChildLayout(
                delegate: _PopoverLayout(
                  anchor: anchor,
                  safe: EdgeInsets.fromLTRB(
                    pad.left + 12,
                    pad.top + 12,
                    pad.right + 12,
                    pad.bottom + 12,
                  ),
                ),
                child: TapRegion(
                  groupId: _tapGroup,
                  child: MouseRegion(
                    onEnter: (_) {
                      _overCard = true;
                      _onHoverChanged();
                    },
                    onExit: (_) {
                      _overCard = false;
                      _onHoverChanged();
                    },
                    child: _RoleCard(
                      role: widget.role,
                      name: spec.name,
                      tone: spec.tone,
                      icon: spec.icon,
                      onClose: _hide,
                    ),
                  ),
                ),
              ),
            );
          },
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) {
              _overBadge = true;
              _onHoverChanged();
            },
            onExit: (_) {
              _overBadge = false;
              _onHoverChanged();
            },
            child: Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _onTap,
                child: chip,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 身份说明卡：头部（图标 + 身份名 + 关闭）+ 逐条要点。
class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.role,
    required this.name,
    required this.tone,
    required this.icon,
    required this.onClose,
  });

  final String role;
  final String name;
  final Color tone;
  final IconData icon;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final r = slang.t.userRole;
    final points = <(IconData, Color, String)>[
      if (role == 'limited') ...[
        (
          Icons.check_circle_outline_rounded,
          const Color(0xFF2E9D5B),
          r.limitedCan,
        ),
        (Icons.hourglass_top_rounded, tone, r.limitedReview),
        (Icons.forum_outlined, cs.primary, r.limitedPromote),
        (Icons.warning_amber_rounded, cs.error, r.limitedBanned),
      ] else if (role == 'restricted') ...[
        (Icons.remove_circle_outline_rounded, tone, r.restrictedBasic),
        (Icons.block_rounded, tone, r.restrictedNoInteract),
        (Icons.gavel_rounded, cs.onSurfaceVariant, r.restrictedWho),
      ] else
        (
          Icons.info_outline_rounded,
          tone,
          switch (role) {
            'admin' => r.adminDesc,
            'officer' => r.officerDesc,
            'moderator' => r.moderatorDesc,
            _ => r.janitorDesc,
          },
        ),
    ];

    final maxWidth = (MediaQuery.sizeOf(context).width - 32).clamp(
      200.0,
      320.0,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, (1 - v) * -6),
          child: child,
        ),
      ),
      child: Material(
        color: cs.surfaceContainerHigh,
        elevation: 8,
        shadowColor: Colors.black38,
        borderRadius: BorderRadius.circular(16),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 6, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: tone.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(icon, size: 17, color: tone),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: onClose,
                      tooltip: slang.t.common.close,
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.close_rounded, size: 18),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                for (final (i, c, s) in points)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 4, 10, 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 1),
                          child: Icon(i, size: 16, color: c),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            s,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.45,
                              color: cs.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// 浮窗摆位：优先在标签正下方左对齐；超出左右边就往里推，
/// 下方放不下而上方放得下时翻到标签上方。
class _PopoverLayout extends SingleChildLayoutDelegate {
  _PopoverLayout({required this.anchor, required this.safe});

  final Rect anchor;
  final EdgeInsets safe;
  static const double gap = 8;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    return BoxConstraints.loose(
      Size(
        (constraints.maxWidth - safe.horizontal).clamp(0, double.infinity),
        (constraints.maxHeight - safe.vertical).clamp(0, double.infinity),
      ),
    );
  }

  @override
  Offset getPositionForChild(Size size, Size child) {
    final maxX = size.width - safe.right - child.width;
    final x = anchor.left.clamp(safe.left, maxX < safe.left ? safe.left : maxX);
    final below = anchor.bottom + gap;
    final above = anchor.top - gap - child.height;
    final fitsBelow = below + child.height <= size.height - safe.bottom;
    final fitsAbove = above >= safe.top;
    double y;
    if (fitsBelow || !fitsAbove) {
      y = below;
      final maxY = size.height - safe.bottom - child.height;
      if (!fitsBelow) y = maxY < safe.top ? safe.top : maxY;
    } else {
      y = above;
    }
    return Offset(x.toDouble(), y);
  }

  @override
  bool shouldRelayout(_PopoverLayout old) =>
      old.anchor != anchor || old.safe != safe;
}
