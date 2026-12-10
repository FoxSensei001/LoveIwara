import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_panel.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';

/// 弹出标签面板：窗口宽度 < 600 用底部弹层（高 88%），否则居中弹窗（最大
/// 1080 × 820，平板和桌面上把空间用起来）。
///
/// [config] 必须就是 [controller] 的配置（控制器在构造时就拿走了配置，这里
/// 只做核对）。
///
/// 返回 true 表示 staged 模式下点了「应用」；其余情况（取消、点遮罩、live 的
/// 完成 / 关闭）返回 null 或 false。staged 模式下不是「应用」的关闭一律把
/// 选择还原到打开前。
Future<bool?> showTagPickerPanel(
  BuildContext context,
  TagPickerConfig config,
  TagPickerController controller, {
  String? title,
}) async {
  assert(
    identical(config, controller.config),
    'config 必须是 controller.config（控制器在构造时就持有配置）',
  );
  final snapshot = controller.snapshot();
  final staged = config.commit == TagPickerCommit.staged;
  final narrow =
      MediaQuery.sizeOf(context).width < GlassTokens.dialogWideBreakpoint;

  Widget panel(BuildContext ctx, Color background) {
    void pop([bool? v]) => Navigator.of(ctx).pop(v);
    return TagPickerPanel(
      controller: controller,
      title: title,
      background: background,
      onClose: pop,
      onCancel: pop,
      onDone: staged ? null : pop,
      onCommit: staged ? () => pop(true) : null,
    );
  }

  bool? result;
  if (narrow) {
    result = await showGlassBottomSheet<bool>(
      context: context,
      builder: (ctx) {
        final h = MediaQuery.sizeOf(ctx).height * 0.88;
        return GlassBottomSheet(
          padding: EdgeInsets.zero,
          maxHeightFactor: 0.88,
          child: SizedBox(
            // 拖拽条占掉 16。
            height: h - 16,
            child: MediaQuery.removePadding(
              context: ctx,
              removeBottom: true,
              child: panel(
                ctx,
                GlassTokens.sheetFill(Theme.of(ctx).colorScheme),
              ),
            ),
          ),
        );
      },
    );
  } else {
    result = await showAppDialog<bool>(
      Builder(
        builder: (ctx) {
          final size = MediaQuery.sizeOf(ctx);
          final cs = Theme.of(ctx).colorScheme;
          final bg =
              Theme.of(ctx).dialogTheme.backgroundColor ??
              cs.surfaceContainerHigh;
          return Dialog(
            backgroundColor: bg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            clipBehavior: Clip.antiAlias,
            insetPadding: const EdgeInsets.all(24),
            child: SizedBox(
              width: math.min(1080, size.width - 48),
              height: math.min(820, size.height - 48),
              child: panel(ctx, bg),
            ),
          );
        },
      ),
      dialogContext: context,
    );
  }
  if (staged && result != true) controller.restore(snapshot);
  return result;
}
