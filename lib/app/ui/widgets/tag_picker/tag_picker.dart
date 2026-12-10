/// 统一的标签选择 / 浏览组件。
///
/// - 一栏 [TagPickerField]：嵌在表单里；
/// - 面板 [TagPickerPanel]：浏览全部标签（[showTagPickerPanel] 弹出）；
/// - 展示 [TagDisplay]：只读的标签墙 + 操作弹层。
///
/// 选择状态都在 [TagPickerController] 里，行为由 [TagPickerConfig] 描述。
library;

export 'package:i_iwara/app/ui/widgets/tag_picker/show_tag_picker_panel.dart';
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_display.dart';
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_browse_host.dart';
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_controller.dart';
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_field.dart'
    show TagPickerField, TagOriginalToggle, TagModeToggle, TagBrowseButton;
export 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_panel.dart';
