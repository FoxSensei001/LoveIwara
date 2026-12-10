import 'package:flutter/foundation.dart';

/// 选中之后什么时候生效。
enum TagPickerCommit {
  /// 点一下立即生效（列表筛选、搜索条件、上传）：底栏只有「完成」。
  live,

  /// 暂存，点「应用」才生效（屏蔽名单）：底栏是「取消 / 应用」。
  staged,

  /// 点标签直接跳走（即点即跳）：不选中，没有底栏，点了调 [TagPickerConfig.onJump]。
  jump,
}

/// 多个包含标签之间的关系。
enum TagPickerMatchMode { all, any }

/// 首页分区的种类。
enum TagPickerHomeKind {
  /// 常用标签池。
  pool,

  /// 最近用过。
  recent,

  /// 上传时用过的。
  used,

  /// 站点标记为敏感的。预览类：一栏里只取前 12 个。
  sens,

  /// 收藏夹内出现过的标签（按条数排）。预览类。
  folderTop,

  /// 热门。预览类。
  hot,
}

/// 首页的一个分区。数据由调用方用 [ids] 回调给，每次重建时取一次。
@immutable
class TagPickerHomeSection {
  const TagPickerHomeSection(this.kind, {this.ids, this.onRemove});

  final TagPickerHomeKind kind;

  /// 这一区的标签 id（按调用方想要的顺序）。为 null 时：
  /// - [TagPickerHomeKind.sens]：取词库里所有敏感且可浏览的标签；
  /// - [TagPickerHomeKind.folderTop]：取 [TagPickerConfig.allowed]，按条数排；
  /// - 其余：空（这一区不显示）。
  final List<String> Function()? ids;

  /// 把一个标签从这一区里删掉（常用池）。给了，一栏里这一区的小标题右边就出
  /// 「编辑」钮：进入编辑后每枚标签带 ×，点一下删除；再点「完成」退出。
  final ValueChanged<String>? onRemove;

  /// 预览类分区：嵌在表单里的「一栏」只排前几个，下面有整行的浏览按钮。
  bool get isPreview =>
      kind == TagPickerHomeKind.sens ||
      kind == TagPickerHomeKind.folderTop ||
      kind == TagPickerHomeKind.hot;
}

/// 一次标签选择的配置（对应原型里的 cfg）。
///
/// 同一份配置交给 [TagPickerController]、`TagPickerField` 与 `TagPickerPanel`。
@immutable
class TagPickerConfig {
  const TagPickerConfig({
    this.title,
    this.commit = TagPickerCommit.live,
    this.home = const [],
    this.exclude = false,
    this.mode = false,
    this.limit,
    this.existing = const {},
    this.single = false,
    this.cta,
    this.category = false,
    this.allowed,
    this.counts,
    this.defaultGroup,
    this.isPool = false,
    this.toggleInPlace = false,
    this.onJump,
  });

  /// 标题；为 null 用「标签」。
  final String? title;

  final TagPickerCommit commit;

  /// 首页分区，按给出的顺序排。
  final List<TagPickerHomeSection> home;

  /// 允许排除：已选托盘每枚左侧出「＋ / −」钮，搜索结果行尾出「排除」钮。
  final bool exclude;

  /// 选了 2 个以上包含标签时出「全部 | 任一」开关。
  final bool mode;

  /// 上限（含 [existing]）；满了再选会被拒绝，底栏计数条抖一下。
  final int? limit;

  /// 已经在名单里的标签：显示锁、不可选，并占用 [limit] 的名额。
  final Set<String> existing;

  /// 单选：选新的会替换旧的。
  final bool single;

  /// 主按钮文案（staged 模式）；为 null 用「应用」。
  final String? cta;

  /// 必须选一个「分类」组的标签：分类置顶，分类之间互斥，没选时底栏出占位钮。
  final bool category;

  /// 只在这些标签里选（收藏夹内筛选）；为 null 不限。
  final Set<String>? allowed;

  /// 每个标签的条数（收藏夹内筛选）；给了就在标签上显示，组内按条数排。
  final Map<String, int>? counts;

  /// 面板打开时直接进这个分组（如屏蔽名单默认进「成人」）。
  final String? defaultGroup;

  /// 常用标签管理页：首页置顶「我的常用」托盘，首页不出底栏。
  final bool isPool;

  /// 一栏里不出已选托盘：已选的标签就在下面的分区里亮着，点一下用、再点一下
  /// 不用，标签留在原地（列表筛选的「用过的标签」）。不在任何分区里的已选
  /// 标签排在最前面一行。
  final bool toggleInPlace;

  /// [TagPickerCommit.jump] 时点标签的去向。
  final ValueChanged<String>? onJump;
}
