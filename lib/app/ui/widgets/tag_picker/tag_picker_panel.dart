import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_measured_box.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_chip.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_common.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_field.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_layout.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_tray.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

part 'tag_picker_panel_body.dart';
part 'tag_picker_toc.dart';
part 'tag_picker_dock.dart';
part 'tag_picker_drafts.dart';
part 'tag_picker_panel_nav.dart';
part 'tag_picker_panel_rows.dart';

/// 「面板」：浏览全部标签（弹窗 / 底部弹层 / 原地换进抽屉 / 内嵌页）。
///
/// 按**自己拿到的宽度**切换，不按平台判断：
/// - ≥640：两栏，左边分组栏（164）+ 右边内容；
/// - <640：一栏，首页是「小分区 + 全部分组目录 + 大分区」，点分组进下一级，
///   标题行出返回钮。
///
/// 内容区右侧是文字目录条（窄 84 / 宽 140），列出本页所有小组，当前小组下
/// 展开它的作品块；页面不到一屏半不出。组名吸顶。底栏是已选托盘 + 计数（或
/// 上限条）+「全部 | 任一」+ 清空 + 取消 / 应用（或完成）。
///
/// 键盘：方向键在标签间移动，Enter / 空格选中，Shift + Enter 排除，`/` 聚焦
/// 搜索，`[` `]` 上一组 / 下一组，Esc 逐级返回，Ctrl / ⌘ + Enter 应用。
///
/// 面板自己画不透明背景（[background]），高度由宿主给（必须有界）。
class TagPickerPanel extends StatefulWidget {
  const TagPickerPanel({
    super.key,
    required this.controller,
    this.title,
    this.onClose,
    this.onBack,
    this.backLeavesRoute = false,
    this.onDone,
    this.onCommit,
    this.onCancel,
    this.background,
  });

  final TagPickerController controller;

  /// 标题；为 null 用配置里的标题。
  final String? title;

  /// 标题行右侧的 ×；为 null 不出。
  final VoidCallback? onClose;

  /// 首页上的返回（抽屉里从面板回到表单）；为 null 时首页没有返回钮。
  final VoidCallback? onBack;

  /// [onBack] 就是离开所在的页面（面板自己占一整页时），而不是在宿主里原地换回
  /// 别的内容。这时退到顶以后不再拦系统返回：拦下来再由 [onBack] 去 pop 这一页，
  /// 会被同一个 [PopScope] 又拦一次，页面永远退不出去。
  final bool backLeavesRoute;

  /// live 模式底栏的「完成」；为 null 不出这个钮。
  final VoidCallback? onDone;

  /// staged 模式的「应用」。
  final VoidCallback? onCommit;

  /// staged 模式的「取消」：选择先还原到面板打开那一刻，再调它（为 null 时调
  /// [onClose]）。
  final VoidCallback? onCancel;

  /// 面板底色（吸顶组名与目录条也用它）。为 null 取对话框底色。
  final Color? background;

  @override
  State<TagPickerPanel> createState() => _TagPickerPanelState();
}

class _TagPickerPanelState extends State<TagPickerPanel> {
  final TextEditingController _query = TextEditingController();
  late final FocusNode _searchFocus = FocusNode(
    debugLabel: 'tag-picker-panel-search',
    onKeyEvent: (node, event) =>
        tagSearchKeyHandler(node, event, text: _query, controller: _c),
  );
  final FocusNode _rootFocus = FocusNode(debugLabel: 'tag-picker-panel');
  final GlobalKey<_TagPanelBodyState> _bodyKey = GlobalKey();

  late _PanelView _view;

  /// 打开那一刻的选择（staged 的「取消」还原到这里）。
  late final TagPickSnapshot _snapshot;
  bool _wide = false;

  TagPickerController get _c => widget.controller;
  TagPickerConfig get _cfg => _c.config;

  @override
  void initState() {
    super.initState();
    final g = _cfg.defaultGroup;
    _snapshot = _c.snapshot();
    _view = g != null && TagCatalog.uiGroups.contains(g)
        ? _PanelView.group(g)
        : const _PanelView.home();
    _c.addListener(_onChanged);
    _c.original.addListener(_onChanged);
  }

  @override
  void didUpdateWidget(TagPickerPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onChanged);
      oldWidget.controller.original.removeListener(_onChanged);
      _c.addListener(_onChanged);
      _c.original.addListener(_onChanged);
    }
  }

  @override
  void dispose() {
    _c.removeListener(_onChanged);
    _c.original.removeListener(_onChanged);
    _query.dispose();
    _searchFocus.dispose();
    _rootFocus.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  // ---- 导航 ----

  bool get _searching => _query.text.trim().isNotEmpty;

  /// 窄容器：分组是一层一层钻进去的。
  bool get _stackNav => !_wide;

  /// 面板自己还有上一层可退（搜索 → 作品 → 分组 → 首页）。
  bool get _hasInnerBack =>
      _searching ||
      _view.kind == _ViewKind.work ||
      (_stackNav && _view.kind != _ViewKind.home);

  bool get _canBack => _hasInnerBack || widget.onBack != null;

  /// 换页（内容区看到新的页面键就回到顶部，见 [_TagPanelBodyState]）。
  void _setView(_PanelView v) {
    _query.clear();
    setState(() => _view = v);
  }

  void _back() {
    if (_searching) {
      _query.clear();
      setState(() {});
      return;
    }
    if (_view.kind == _ViewKind.work) {
      _setView(_view.from ?? _PanelView.group(_view.group ?? 'work'));
      return;
    }
    if (_stackNav && _view.kind != _ViewKind.home) {
      _setView(const _PanelView.home());
      return;
    }
    widget.onBack?.call();
  }

  void _drill(String id) {
    final e = _c.catalog[id];
    if (e == null) return;
    _setView(_PanelView.work(id, e.uiGroup, _view));
  }

  void _cancel() {
    _c.restore(_snapshot);
    (widget.onCancel ?? widget.onClose)?.call();
  }

  void _commitOrDone() {
    if (_cfg.commit == TagPickerCommit.staged) {
      if (!_c.isEmpty) widget.onCommit?.call();
    } else {
      widget.onDone?.call();
    }
  }

  bool get _escEnabled => _canBack || widget.onClose != null;

  void _escape() {
    if (_canBack) {
      _back();
    } else {
      widget.onClose?.call();
    }
  }

  // ---- 构建 ----

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final bg =
        widget.background ??
        Theme.of(context).dialogTheme.backgroundColor ??
        cs.surfaceContainerHigh;

    return Shortcuts(
      shortcuts: const {
        CharacterActivator('/'): _FocusSearchIntent(),
        CharacterActivator('['): _StepIntent(-1),
        CharacterActivator(']'): _StepIntent(1),
        SingleActivator(LogicalKeyboardKey.escape): _BackIntent(),
        SingleActivator(LogicalKeyboardKey.enter, control: true):
            _CommitIntent(),
        SingleActivator(LogicalKeyboardKey.enter, meta: true): _CommitIntent(),
      },
      child: Actions(
        actions: {
          _FocusSearchIntent: _FnAction<_FocusSearchIntent>(
            () => !_searchFocus.hasFocus,
            (_) => _searchFocus.requestFocus(),
          ),
          _StepIntent: _FnAction<_StepIntent>(
            () => !_searchFocus.hasFocus && !_searching,
            (i) => _bodyKey.currentState?.step(i.delta),
          ),
          _BackIntent: _FnAction<_BackIntent>(() => _escEnabled, (_) {
            _escape();
          }),
          _CommitIntent: _FnAction<_CommitIntent>(
            () =>
                _cfg.commit == TagPickerCommit.staged || widget.onDone != null,
            (_) => _commitOrDone(),
          ),
        },
        child: Focus(
          focusNode: _rootFocus,
          autofocus: true,
          child: ColoredBox(
            color: bg,
            child: LayoutBuilder(
              builder: (context, box) {
                _wide = box.maxWidth >= TagPickerMetrics.wideBreakpoint;
                // 系统返回 / 点遮罩：还能往回退就先退一层（搜索 → 作品 → 分组 →
                // 首页），退到顶才轮到外面（关弹窗、离开页面，或抽屉里换回表单）。
                return PopScope(
                  canPop: widget.backLeavesRoute ? !_hasInnerBack : !_canBack,
                  onPopInvokedWithResult: (didPop, _) {
                    if (!didPop) _back();
                  },
                  child: Column(
                    children: [
                      _buildHeader(context),
                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (_wide) _buildRail(context),
                            Expanded(
                              child: _TagPanelBody(
                                key: _bodyKey,
                                controller: _c,
                                view: _view,
                                query: _query.text.trim(),
                                wide: _wide,
                                background: bg,
                                onOpenGroup: (g) =>
                                    _setView(_PanelView.group(g)),
                                onDrill: _drill,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _TagPickerDock(
                        controller: _c,
                        visible: _dockVisible,
                        onCancel: _cancel,
                        onCommit: widget.onCommit == null
                            ? null
                            : _commitOrDone,
                        onDone: widget.onDone,
                        onNeedCategory: () => _setView(const _PanelView.home()),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  bool get _dockVisible =>
      _cfg.commit != TagPickerCommit.jump &&
      !(_cfg.isPool && _view.kind == _ViewKind.home && !_searching);

  String _title(slang.Translations t) {
    if (_searching) return t.tagPicker.searchTitle;
    return widget.title ?? _cfg.title ?? t.tagPicker.title;
  }

  /// 标题前面那段灰色的路径：`标签 › 角色`、`角色 › 原神`。
  String? _crumb(slang.Translations t) {
    if (_searching) return null;
    if (_view.kind == _ViewKind.work) {
      return TagPickerLabels.group(t, _view.group ?? 'other');
    }
    if (_view.kind == _ViewKind.group && !_wide) return _title(t);
    return null;
  }

  String _headline(slang.Translations t) {
    if (_searching) return _title(t);
    if (_view.kind == _ViewKind.work) {
      return TagPickerLabels.tag(
        _c.catalog,
        _view.id!,
        original: _c.original.value,
      );
    }
    if (_view.kind == _ViewKind.group && !_wide) {
      return TagPickerLabels.group(t, _view.group!);
    }
    return _title(t);
  }

  Widget _buildHeader(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final crumb = _crumb(t);
    final title = AnimatedSwitcher(
      transitionBuilder: tagSwitcherFade,
      duration: GlassTokens.motionDuration,
      layoutBuilder: (current, previous) => Stack(
        alignment: Alignment.centerLeft,
        children: [...previous, ?current],
      ),
      child: Text.rich(
        key: ValueKey('${crumb ?? ''}|${_headline(t)}'),
        TextSpan(
          children: [
            if (crumb != null)
              TextSpan(
                text: '$crumb › ',
                style: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontWeight: FontWeight.w400,
                ),
              ),
            TextSpan(text: _headline(t)),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
    final back = AnimatedSize(
      duration: GlassTokens.motionDuration,
      curve: GlassTokens.motionCurve,
      child: _canBack
          ? Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.arrow_back),
                tooltip: t.tagPicker.back,
                onPressed: _back,
              ),
            )
          : const SizedBox(height: GlassTokens.pillHeight),
    );
    final search = TagSearchPill(
      controller: _query,
      focusNode: _searchFocus,
      onChanged: () => setState(() {}),
    );
    final trailing = <Widget>[
      const SizedBox(width: 8),
      TagOriginalToggle(controller: _c),
      if (widget.onClose != null) ...[
        const SizedBox(width: 8),
        GlassIconButton(
          standalone: true,
          icon: const Icon(Icons.close),
          tooltip: t.tagPicker.close,
          onPressed: widget.onClose,
        ),
      ],
    ];
    if (_wide) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
        child: Row(
          children: [
            back,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 260),
              child: title,
            ),
            const SizedBox(width: 12),
            Expanded(child: search),
            ...trailing,
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Column(
        children: [
          Row(
            children: [
              back,
              Expanded(child: title),
              ...trailing,
            ],
          ),
          const SizedBox(height: 8),
          search,
        ],
      ),
    );
  }

  Widget _buildRail(BuildContext context) {
    final t = slang.Translations.of(context);
    final counts = _c.catalog.groupCounts(allowed: _cfg.allowed);
    final active = _searching ? null : (_view.group ?? '');
    return SizedBox(
      width: TagPickerMetrics.railWidth,
      child: FocusTraversalGroup(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 4, 8, 12),
          children: [
            _RailItem(
              icon: Icons.auto_awesome_outlined,
              label: t.tagPicker.recommended,
              selected: active == '',
              onTap: () => _setView(const _PanelView.home()),
            ),
            for (final g in TagCatalog.uiGroups)
              if ((counts[g] ?? 0) > 0)
                _RailItem(
                  dot: tagGroupColor(Theme.of(context).colorScheme, g),
                  label: TagPickerLabels.group(t, g),
                  count: counts[g],
                  selected: active == g,
                  onTap: () => _setView(_PanelView.group(g)),
                ),
          ],
        ),
      ),
    );
  }
}
