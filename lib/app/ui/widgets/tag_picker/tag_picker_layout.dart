import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_style.dart';

/// 面板内容的**布局模型**：在建 widget 之前把每个小组、每个作品块的高度算好。
///
/// # 为什么要算
///
/// 角色页有 1300 多个标签，内容区以「小组 / 作品块」为单位做成 sliver 懒加载，
/// 屏幕外的块根本没建出来。没建的块高度未知，目录条的跳转和「当前在哪一组」
/// 就只能估——估错了点「原神」会落到「崩坏：星穹铁道」中间。
///
/// 所以这里先量好每枚标签的宽度（[TagChipMeasurer]，宽度取整），按 `Wrap` 的
/// 规则（放不下就换行）数出每块的行数，块高＝标题 + 行数 × 行高 + 留白。真实
/// 渲染时每枚标签用 `SizedBox` 钉成同一个宽度、块用 `SliverVariedExtentList`
/// 钉成同一个高度，所以跳转位置与吸顶判断都是**精确**的，不是估算。
///
/// 唯一不在模型里的是首页顶上的「我的常用」托盘（[TagPageModel.leadKey]）：
/// 它带进出场动画、高度会变，由面板实测后加到所有偏移上。
class TagPageModel {
  TagPageModel._(this.sections, this.toc, this.extent, this.leadKey);

  final List<TagPageSection> sections;
  final List<TagTocItem> toc;

  /// 不含「我的常用」托盘的总高。
  final double extent;

  /// 首页顶上的实测托盘对应的目录项 key；没有为 null（见类注释）。
  final String? leadKey;

  /// 按 [maxWidth] 把 [drafts] 排成模型。
  static TagPageModel build({
    required List<TagSectionDraft> drafts,
    required double maxWidth,
    required TagChipMeasurer measurer,
    required TagChipSpec Function(TagEntry e, {required bool drill}) specOf,
    String? leadLabel,
    int leadCount = 0,
  }) {
    final sections = <TagPageSection>[];
    final toc = <TagTocItem>[];
    if (leadLabel != null) {
      toc.add(
        TagTocItem(
          level: 1,
          label: leadLabel,
          count: leadCount,
          brk: false,
          jumpOffset: 0,
          lead: true,
        ),
      );
    }
    var y = 0.0;
    for (final d in drafts) {
      final start = y;
      final header = d.label == null ? 0.0 : TagPickerMetrics.sectionHeader;
      y += header;
      final blocks = <TagPageBlock>[];
      for (final b in d.blocks) {
        final specs = [for (final e in b.tags) specOf(e, drill: d.drill)];
        final widths = [for (final s in specs) measurer.width(s, maxWidth)];
        final rows = d.directory ? 0 : wrapRows(widths, maxWidth);
        final titleH = b.title == null ? 0.0 : TagPickerMetrics.blockHeader;
        final body = d.directory
            ? b.directoryGroups.length * TagPickerMetrics.directoryRow
            : rows * TagPickerMetrics.rowExtent;
        final extent = titleH + body + TagPickerMetrics.blockGap;
        blocks.add(
          TagPageBlock(
            title: b.title,
            parentId: b.parentId,
            tags: b.tags,
            specs: specs,
            widths: widths,
            directoryGroups: b.directoryGroups,
            offset: y,
            extent: extent,
          ),
        );
        y += extent;
      }
      final section = TagPageSection(
        key: d.key,
        label: d.label,
        count: d.count,
        brk: d.brk,
        directory: d.directory,
        alert: d.alert,
        blocks: blocks,
        offset: start,
        extent: y - start,
      );
      final sIndex = sections.length;
      sections.add(section);
      final p1 = toc.length;
      toc.add(
        TagTocItem(
          level: 1,
          label: d.tocLabel ?? d.label ?? '',
          count: d.count,
          brk: d.brk,
          jumpOffset: start,
          section: sIndex,
        ),
      );
      // 只有带小标题的块（作品块 /「其他」）进目录；大组按数量切开的无名块不进。
      if (blocks.length > 1) {
        for (var i = 0; i < blocks.length; i++) {
          if (blocks[i].title == null) continue;
          toc.add(
            TagTocItem(
              level: 2,
              label: blocks[i].title ?? '',
              count: blocks[i].tags.length,
              brk: false,
              // 吸顶的组名压在块的头上，跳过去时让出它的高度。
              jumpOffset: blocks[i].offset - header,
              section: sIndex,
              block: i,
              parent: p1,
            ),
          );
        }
      }
    }
    return TagPageModel._(sections, toc, y, leadLabel == null ? null : 'lead');
  }

  /// `Wrap` 的换行规则：这一行已有东西、再放这一枚会超出就换行。
  static int wrapRows(List<double> widths, double maxWidth) {
    if (widths.isEmpty) return 0;
    var rows = 1;
    var run = 0.0;
    var count = 0;
    for (final w in widths) {
      if (count > 0 && run + TagPickerMetrics.chipSpacing + w > maxWidth) {
        rows++;
        run = w;
        count = 1;
      } else {
        run += (count > 0 ? TagPickerMetrics.chipSpacing : 0) + w;
        count++;
      }
    }
    return rows;
  }

  /// 滚到 [scrollOffset]（已减去托盘高度）时，目录条上该亮哪一项。
  int currentIndex(double scrollOffset, {double leadExtent = 0}) {
    if (toc.isEmpty) return -1;
    var cur = 0;
    for (var i = 0; i < toc.length; i++) {
      final item = toc[i];
      final at = item.lead ? 0.0 : item.jumpOffset + leadExtent;
      if (at <= scrollOffset + 8) cur = i;
    }
    return cur;
  }
}

/// 建模型之前的一个小组：标签已经挑好、排好序。
class TagSectionDraft {
  TagSectionDraft({
    required this.key,
    required this.label,
    required this.count,
    required this.blocks,
    this.tocLabel,
    this.brk = false,
    this.drill = false,
    this.directory = false,
    this.alert = false,
  });

  final String key;

  /// 吸顶组名；为 null 不出吸顶条（如作品页顶上那一枚作品本身）。
  final String? label;

  /// 目录条上的名字；为 null 用 [label]。
  final String? tocLabel;
  final int count;
  final List<TagBlockDraft> blocks;

  /// 和上一个小组之间在目录条上画一道分隔（成人页的行为 / 癖好）。
  final bool brk;

  /// 作品标签带右半「数字 ›」。
  final bool drill;

  /// 「全部分组」目录：块里是 [TagBlockDraft.directoryGroups] 的行，不是标签墙。
  final bool directory;

  /// 组名旁挂一个提示点（分类必选但还没选）。
  final bool alert;
}

class TagBlockDraft {
  TagBlockDraft({
    required this.tags,
    this.title,
    this.parentId,
    this.directoryGroups = const [],
  });

  final List<TagEntry> tags;

  /// 块的小标题（作品名或「其他」）；为 null 不出小标题。
  final String? title;
  final String? parentId;
  final List<String> directoryGroups;
}

class TagPageSection {
  TagPageSection({
    required this.key,
    required this.label,
    required this.count,
    required this.brk,
    required this.directory,
    required this.alert,
    required this.blocks,
    required this.offset,
    required this.extent,
  });

  final String key;
  final String? label;
  final int count;
  final bool brk;
  final bool directory;
  final bool alert;
  final List<TagPageBlock> blocks;

  /// 小组顶部在内容里的位置（不含托盘）。
  final double offset;
  final double extent;
}

class TagPageBlock {
  TagPageBlock({
    required this.title,
    required this.parentId,
    required this.tags,
    required this.specs,
    required this.widths,
    required this.directoryGroups,
    required this.offset,
    required this.extent,
  });

  final String? title;
  final String? parentId;
  final List<TagEntry> tags;
  final List<TagChipSpec> specs;
  final List<double> widths;
  final List<String> directoryGroups;
  final double offset;
  final double extent;
}

class TagTocItem {
  TagTocItem({
    required this.level,
    required this.label,
    required this.count,
    required this.brk,
    required this.jumpOffset,
    this.section = -1,
    this.block = -1,
    this.parent = -1,
    this.lead = false,
  });

  /// 1＝小组，2＝小组里的作品块。
  final int level;
  final String label;
  final int count;
  final bool brk;

  /// 跳到这一项时的滚动位置（不含托盘）。
  final double jumpOffset;
  final int section;
  final int block;

  /// 二级项所属的一级项在 toc 里的下标。
  final int parent;

  /// 首页顶上的实测托盘。
  final bool lead;
}
