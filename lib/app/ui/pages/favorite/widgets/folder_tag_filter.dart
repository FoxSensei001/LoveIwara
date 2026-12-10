import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/services/favorite_service.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 本地收藏夹的标签筛选区：统一的标签选择一栏，多选 AND，点一下立即生效。
///
/// 候选标签来自 [FavoriteService.getFolderTagStats]——也就是**当前收藏夹里真实
/// 存在的标签**（[TagPickerConfig.allowed]），每枚带夹内条数
/// （[TagPickerConfig.counts]），而不是热门页那套从 Iwara 接口搜来的常用池：
/// 本地收藏是离线数据，只有夹内实际出现过的标签才保证选中后有结果。
///
/// 一栏里只排条数最多的前几个；其余用搜索框，或者「按分组浏览」进面板
/// （在抽屉里原地换页，见 [TagPickerBrowseHost]）。这一区不自己限高滚动。
class FolderTagFilter extends StatefulWidget {
  const FolderTagFilter({
    super.key,
    required this.folderId,
    required this.selectedTags,
    required this.onChanged,
  });

  final String folderId;

  /// 当前已选标签（受控，由调用方持有）。
  final List<Tag> selectedTags;

  final ValueChanged<List<Tag>> onChanged;

  @override
  State<FolderTagFilter> createState() => _FolderTagFilterState();
}

class _FolderTagFilterState extends State<FolderTagFilter> {
  /// null 表示仍在读库。
  List<FolderTagStat>? _stats;

  /// 读完库才建：候选范围与条数要写进配置。
  TagPickerController? _picker;

  /// 按外面传进来的值改控制器时不回调。
  bool _syncing = false;

  @override
  void initState() {
    super.initState();
    _loadTags();
  }

  @override
  void dispose() {
    _picker?.dispose();
    super.dispose();
  }

  Future<void> _loadTags() async {
    final stats = await FavoriteService.to.getFolderTagStats(widget.folderId);
    if (!mounted) return;
    // 已选但夹内已不存在的标签（条目被删掉了）也放进候选，否则搜不到它。
    final allowed = <String>{
      for (final stat in stats) stat.tag.id,
      for (final tag in widget.selectedTags) tag.id,
    };
    final picker = TagPickerController(
      config: TagPickerConfig(
        home: const [TagPickerHomeSection(TagPickerHomeKind.folderTop)],
        toggleInPlace: true,
        allowed: allowed,
        counts: {for (final stat in stats) stat.tag.id: stat.count},
      ),
      include: widget.selectedTags.map((tag) => tag.id),
    )..addListener(_onPicked);
    setState(() {
      _stats = stats;
      _picker = picker;
    });
  }

  void _onPicked() {
    final picker = _picker;
    if (_syncing || picker == null) return;
    final ids = picker.includeIds;
    if (listEquals(ids, [for (final tag in widget.selectedTags) tag.id])) {
      return;
    }
    widget.onChanged([for (final id in ids) _tagOf(id)]);
  }

  /// id → [Tag]：优先沿用已选的、夹内统计里的（带着收藏时记下的评级），
  /// 否则按词库补。
  Tag _tagOf(String id) {
    for (final tag in widget.selectedTags) {
      if (tag.id == id) return tag;
    }
    for (final stat in _stats ?? const <FolderTagStat>[]) {
      if (stat.tag.id == id) return stat.tag;
    }
    return tagModelOf(id);
  }

  @override
  void didUpdateWidget(FolderTagFilter oldWidget) {
    super.didUpdateWidget(oldWidget);
    final picker = _picker;
    if (picker == null) return;
    final ids = [for (final tag in widget.selectedTags) tag.id];
    // 外面改了值（抽屉的重置）：控制器跟上。
    if (listEquals(ids, picker.includeIds)) return;
    _syncing = true;
    picker.clear();
    for (final id in ids) {
      picker.toggle(id);
    }
    _syncing = false;
  }

  @override
  Widget build(BuildContext context) {
    final picker = _picker;
    final Widget child;
    if (picker == null) {
      child = const SizedBox(
        key: ValueKey('loading'),
        height: 72,
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    } else if ((picker.config.allowed ?? const <String>{}).isEmpty) {
      child = _EmptyFolderTags(key: const ValueKey('empty'));
    } else {
      child = TagPickerField(
        key: const ValueKey('field'),
        controller: picker,
        onBrowse: () => openTagPickerBrowser(context, picker),
      );
    }
    return AnimatedSize(
      duration: GlassTokens.motionDuration,
      curve: GlassTokens.motionCurve,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: GlassTokens.motionDuration,
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.topCenter,
          children: [...previous, ?current],
        ),
        child: child,
      ),
    );
  }
}

/// 收藏夹里一个标签都没有：标题 + 一行空状态。
class _EmptyFolderTags extends StatelessWidget {
  const _EmptyFolderTags({super.key});

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          t.tagPicker.title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
            color: cs.onSurfaceVariant,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(
            t.favorite.noTagsInFolder,
            style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
