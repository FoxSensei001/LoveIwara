import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/user_preference_service.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker.dart';

/// 搜索筛选里「标签」这一项的取值：统一的标签选择一栏（[TagPickerField]）。
///
/// 常用池铺开，可以直接搜全部标签；「浏览全部标签」在筛选抽屉里原地换成
/// 面板（[TagPickerBrowseHost]），不在抽屉里（AI 搜索弹层）时弹出面板。
///
/// 每点一下就经 [onTagsChanged] 交回筛选项，什么时候发请求由外面的筛选抽屉
/// 决定（与其它筛选项同一条路）。
///
/// 不开排除：同一行筛选只有一个运算符（包含 / 不包含，生成 `{tags: [..]}` /
/// `{tags: ![..]}`），一行里没法同时放包含和排除的标签；要排除就把这一行的
/// 运算符换成「不包含」。多个标签之间的关系由服务端定（`[a,b]` 是任一），
/// 所以也不出「全部 | 任一」。
class TagSelectorWidget extends StatefulWidget {
  const TagSelectorWidget({
    super.key,
    required this.selectedTags,
    required this.onTagsChanged,
    this.labelText,
  });

  /// 当前选中的标签 id（受控）。
  final List<String> selectedTags;

  final ValueChanged<List<String>> onTagsChanged;

  /// 一栏标题；为 null 用「标签」。
  final String? labelText;

  @override
  State<TagSelectorWidget> createState() => _TagSelectorWidgetState();
}

class _TagSelectorWidgetState extends State<TagSelectorWidget> {
  late final TagPickerController _picker = TagPickerController(
    config: TagPickerConfig(
      title: widget.labelText,
      toggleInPlace: true,
      home: [
        TagPickerHomeSection(
          TagPickerHomeKind.pool,
          ids: _poolIds,
          onRemove: _forget,
        ),
      ],
    ),
    include: widget.selectedTags,
  )..addListener(_onPicked);

  /// 按外面传进来的值改控制器时不回调。
  bool _syncing = false;

  static List<String> _poolIds() {
    if (!Get.isRegistered<UserPreferenceService>()) return const [];
    return [
      for (final tag in Get.find<UserPreferenceService>().videoSearchTagHistory)
        tag.id,
    ];
  }

  static void _forget(String id) {
    if (!Get.isRegistered<UserPreferenceService>()) return;
    Get.find<UserPreferenceService>().removeVideoSearchTagById(id);
  }

  /// 用过的标签进「用过的标签」：取消之后它还留在这一栏里。
  void _remember(List<String> ids) {
    if (!Get.isRegistered<UserPreferenceService>()) return;
    final pref = Get.find<UserPreferenceService>();
    for (final id in ids) {
      if (!pref.videoSearchTagHistory.any((e) => e.id == id)) {
        pref.addVideoSearchTag(tagModelOf(id, _picker.catalog));
      }
    }
  }

  void _onPicked() {
    if (_syncing) return;
    final ids = _picker.includeIds;
    _remember(ids);
    if (listEquals(ids, widget.selectedTags)) return;
    widget.onTagsChanged(ids);
  }

  @override
  void didUpdateWidget(TagSelectorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // 外面改了值（清空筛选等）：控制器跟上。
    if (listEquals(widget.selectedTags, _picker.includeIds)) return;
    _syncing = true;
    _picker.clear();
    for (final id in widget.selectedTags) {
      _picker.toggle(id);
    }
    _syncing = false;
  }

  @override
  void dispose() {
    _picker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TagPickerField(
      controller: _picker,
      onBrowse: () => openTagPickerBrowser(context, _picker),
    );
  }
}
