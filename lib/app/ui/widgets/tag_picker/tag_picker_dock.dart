part of 'tag_picker_panel.dart';

/// 面板底栏：已选托盘 + 计数（或上限条）+「全部 | 任一」，下面一排是清空 /
/// 「先选分类」/ 取消·应用（或完成）。
///
/// 被拒（超上限、已有标签）时计数抖一下并转成错误色，换成拒绝原因。
class _TagPickerDock extends StatefulWidget {
  const _TagPickerDock({
    required this.controller,
    required this.visible,
    required this.onCancel,
    required this.onCommit,
    required this.onDone,
    required this.onNeedCategory,
  });

  final TagPickerController controller;
  final bool visible;
  final VoidCallback onCancel;
  final VoidCallback? onCommit;
  final VoidCallback? onDone;
  final VoidCallback onNeedCategory;

  @override
  State<_TagPickerDock> createState() => _TagPickerDockState();
}

class _TagPickerDockState extends State<_TagPickerDock>
    with SingleTickerProviderStateMixin {
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 360),
  );
  TagPickRejection? _flash;
  int _flashSeq = 0;

  TagPickerController get _c => widget.controller;

  @override
  void initState() {
    super.initState();
    _c.rejected.addListener(_onRejected);
  }

  @override
  void didUpdateWidget(_TagPickerDock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.rejected.removeListener(_onRejected);
      _c.rejected.addListener(_onRejected);
    }
  }

  @override
  void dispose() {
    _c.rejected.removeListener(_onRejected);
    _shake.dispose();
    super.dispose();
  }

  void _onRejected() {
    final seq = ++_flashSeq;
    setState(() => _flash = _c.lastRejection);
    HapticFeedback.mediumImpact();
    if (!MediaQuery.disableAnimationsOf(context)) _shake.forward(from: 0);
    Future<void>.delayed(const Duration(milliseconds: 1600), () {
      if (mounted && seq == _flashSeq) setState(() => _flash = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return AnimatedSize(
      duration: GlassTokens.motionDuration,
      curve: GlassTokens.motionCurve,
      alignment: Alignment.topCenter,
      child: widget.visible
          ? ConstrainedBox(
              constraints: BoxConstraints(
                // 托盘很长时自己滚，不把标签墙挤没。
                maxHeight: math.max(160, mq.size.height * 0.4),
              ),
              child: _buildDock(context),
            )
          : const SizedBox(width: double.infinity),
    );
  }

  Widget _buildDock(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final cfg = _c.config;
    final staged = cfg.commit == TagPickerCommit.staged;
    final showMode = cfg.mode && _c.includeIds.length >= 2;
    final needCategory = cfg.category && !_c.hasCategory;

    final meter = AnimatedBuilder(
      animation: _shake,
      builder: (context, child) => Transform.translate(
        offset: Offset(
          math.sin(_shake.value * math.pi * 6) * 6 * (1 - _shake.value),
          0,
        ),
        child: child,
      ),
      child: _Meter(controller: _c, flash: _flash),
    );

    final actions = <Widget>[
      AnimatedSwitcher(
        transitionBuilder: tagSwitcherFade,
        duration: GlassTokens.motionDuration,
        child: _c.isEmpty
            ? const SizedBox.shrink()
            : GlassButtonGroup(
                key: const ValueKey('clear'),
                children: [
                  GlassTextActionButton(
                    label: t.tagPicker.clear,
                    destructive: true,
                    onPressed: _c.clear,
                  ),
                ],
              ),
      ),
      AnimatedSwitcher(
        transitionBuilder: tagSwitcherFade,
        duration: GlassTokens.motionDuration,
        child: needCategory
            ? GlassButtonGroup(
                key: const ValueKey('cat'),
                children: [
                  GlassTextActionButton(
                    label: t.tagPicker.needCategory,
                    onPressed: widget.onNeedCategory,
                  ),
                ],
              )
            : const SizedBox.shrink(),
      ),
      if (staged)
        GlassButtonGroup(
          children: [
            GlassTextActionButton(
              label: t.tagPicker.cancel,
              onPressed: widget.onCancel,
            ),
            GlassTextActionButton(
              label: cfg.cta ?? t.tagPicker.apply,
              emphasized: true,
              onPressed: _c.isEmpty || needCategory ? null : widget.onCommit,
            ),
          ],
        )
      else if (widget.onDone != null)
        GlassButtonGroup(
          children: [
            GlassTextActionButton(
              label: cfg.cta ?? t.tagPicker.done,
              emphasized: true,
              onPressed: widget.onDone,
            ),
          ],
        ),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: GlassTokens.stroke(cs),
            width: GlassTokens.strokeWidth,
          ),
        ),
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          12,
          8,
          12,
          8 + MediaQuery.paddingOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedTagTray(
              controller: _c,
              leading: [meter],
              trailing: [if (showMode) TagModeToggle(controller: _c)],
            ),
            const SizedBox(height: 6),
            Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }
}

/// 已选数；有上限时是「用了几个 / 上限」加一条细进度条。
class _Meter extends StatelessWidget {
  const _Meter({required this.controller, required this.flash});

  final TagPickerController controller;
  final TagPickRejection? flash;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final c = controller;
    final limit = c.config.limit;
    final String text;
    if (flash == TagPickRejection.limit && limit != null) {
      text = t.tagPicker.limitReached(limit: limit);
    } else if (flash == TagPickRejection.existing) {
      text = t.tagPicker.alreadyListed;
    } else if (limit != null) {
      text = t.tagPicker.limitUsed(used: c.used, limit: limit);
    } else {
      text = t.tagPicker.selectedCount(n: c.length);
    }
    final color = flash != null
        ? cs.error
        : (c.isFull ? cs.tertiary : cs.onSurfaceVariant);
    return SizedBox(
      height: GlassTokens.pillHeight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedSwitcher(
            transitionBuilder: tagSwitcherFade,
            duration: GlassTokens.motionDuration,
            child: Text(
              text,
              key: ValueKey(text),
              style: TagPickerMetrics.countText.copyWith(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
          if (limit != null && limit > 0) ...[
            const SizedBox(height: 4),
            SizedBox(
              width: 72,
              height: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: (c.used / limit).clamp(0.0, 1.0)),
                  duration: GlassTokens.motionDuration,
                  builder: (context, v, _) => LinearProgressIndicator(
                    value: v,
                    minHeight: 3,
                    color: color,
                    backgroundColor: GlassTokens.stroke(cs),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
