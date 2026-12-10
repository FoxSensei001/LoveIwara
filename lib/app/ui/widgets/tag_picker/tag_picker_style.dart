import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 标签选择组件的尺寸。
///
/// 标签墙的布局是**算出来的**（见 [TagChipMeasurer] 与 `tag_picker_layout.dart`）：
/// 每枚标签的宽度在建 widget 之前就量好，按块的行数就能得到块高，懒加载下
/// 目录条跳转和「当前在哪一组」因此是精确的，不靠估算。所以这里的每个数都
/// 同时被布局计算和真实渲染读取——改一处两边一起变，不会漂开。
abstract final class TagPickerMetrics {
  /// 标签的可见高度。
  static const double chipHeight = 36;

  /// 标签墙一行的高度＝触摸目标高度。可见的 36 上下各让出 4 给命中区，
  /// 行间的视觉间距（8）就是这两段让出来的命中区。
  static const double rowExtent = GlassTokens.pillHeight;

  /// 同一行里两枚标签的间距。
  static const double chipSpacing = 6;

  /// 标签左右内边距。
  static const double chipPadding = 12;

  /// 标签里的小图标（锁 / 分类）。
  static const double chipIcon = 14;
  static const double chipIconGap = 4;

  /// 条数与名字之间的间距。
  static const double countGap = 6;

  /// 作品标签右半「数字 ›」的内边距与箭头。
  static const double drillPaddingLeft = 8;
  static const double drillPaddingRight = 6;
  static const double drillChevron = 14;

  /// 小组名吸顶条的高度。
  static const double sectionHeader = 36;

  /// 作品块的小标题高度。
  static const double blockHeader = 28;

  /// 块与块、小组与小组之间的留白。
  static const double blockGap = 8;

  /// 窄容器首页「全部分组」目录的一行。
  static const double directoryRow = 56;

  /// 搜索结果的一行。
  static const double resultRow = 52;

  /// 内容区左右留白。
  static const double bodyPadding = 12;

  /// 宽面板左侧分组栏。
  static const double railWidth = 164;

  /// 右侧目录条：窄 / 宽。
  static const double tocNarrow = 84;
  static const double tocWide = 140;

  /// 目录条一行（触摸目标）。
  static const double tocRow = GlassTokens.pillHeight;

  /// 面板宽度 ≥ 这个值走两栏。
  static const double wideBreakpoint = 640;

  /// 内容不到视口的这么多倍就不出目录条。
  static const double tocMinPages = 1.5;

  /// 一栏里预览类分区只排前这么多个。
  static const int previewCount = 12;

  /// 窄容器首页：超过这么多个的分区排到分组目录后面。
  static const int bigHomeSection = 24;

  /// 标签名的字样。`inherit` 为 true：真实渲染时与外层 `DefaultTextStyle` 合并，
  /// 量宽时也拿同一个外层合并（见 [TagChipMeasurer.of]）。
  static const TextStyle chipText = TextStyle(
    fontSize: 13.5,
    height: 1.2,
    fontWeight: FontWeight.w500,
  );

  /// 标签上的条数 / 作品右半的数字。
  static const TextStyle countText = TextStyle(
    fontSize: 11,
    height: 1.2,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}

/// 一枚标签的外观参数（与选中状态无关：选中不改变宽度）。
@immutable
class TagChipSpec {
  const TagChipSpec({
    required this.label,
    this.locked = false,
    this.categoryIcon = false,
    this.count,
    this.drillCount = 0,
  });

  final String label;
  final bool locked;
  final bool categoryIcon;
  final int? count;

  /// 作品右半「数字 ›」里的数字；0 表示没有右半。
  final int drillCount;
}

/// 量标签宽度。按 (文本, 字样) 缓存，同一面板里重复建模型几乎不花钱。
///
/// 宽度一律向上取整：取整后的数字相加不会有浮点误差，`Wrap` 的换行判断因此
/// 与 `tag_picker_layout.dart` 里的计算逐位一致。
class TagChipMeasurer {
  TagChipMeasurer._(this._label, this._count, this._scaler, this._direction);

  /// 在**标签真正渲染的位置**取外层字样来量。
  factory TagChipMeasurer.of(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    final label = base.merge(TagPickerMetrics.chipText);
    final count = base.merge(TagPickerMetrics.countText);
    final key = Object.hash(label, count, scaler, direction);
    final cached = _last;
    if (cached != null && cached._key == key) return cached;
    return _last = TagChipMeasurer._(label, count, scaler, direction)
      .._key = key;
  }

  static TagChipMeasurer? _last;

  final TextStyle _label;
  final TextStyle _count;
  final TextScaler _scaler;
  final TextDirection _direction;
  int _key = 0;
  final Map<String, double> _labelWidths = {};
  final Map<String, double> _countWidths = {};

  double _measure(String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: _direction,
      textScaler: _scaler,
      maxLines: 1,
    )..layout();
    final w = painter.width;
    painter.dispose();
    return w;
  }

  double labelWidth(String text) =>
      _labelWidths[text] ??= _measure(text, _label).ceilToDouble();

  double countWidth(int n) =>
      _countWidths['$n'] ??= _measure('$n', _count).ceilToDouble();

  /// 左半（名字那一半）的宽度。
  double mainWidth(TagChipSpec spec) {
    var w = TagPickerMetrics.chipPadding * 2 + labelWidth(spec.label);
    if (spec.locked || spec.categoryIcon) {
      w += TagPickerMetrics.chipIcon + TagPickerMetrics.chipIconGap;
    }
    if (spec.count != null) {
      w += TagPickerMetrics.countGap + countWidth(spec.count!);
    }
    return w.ceilToDouble();
  }

  /// 右半「数字 ›」的宽度；没有右半为 0。
  double drillWidth(TagChipSpec spec) {
    if (spec.drillCount <= 0) return 0;
    return (TagPickerMetrics.drillPaddingLeft +
            countWidth(spec.drillCount) +
            TagPickerMetrics.drillChevron +
            TagPickerMetrics.drillPaddingRight)
        .ceilToDouble();
  }

  /// 整枚的宽度，不超过 [maxWidth]（超长的名字在标签内部省略）。
  double width(TagChipSpec spec, double maxWidth) {
    final w = mainWidth(spec) + drillWidth(spec);
    return w > maxWidth ? maxWidth.floorToDouble() : w;
  }
}

/// 分组 / 二级组的名字。
abstract final class TagPickerLabels {
  static String group(slang.Translations t, String uiGroup) =>
      t.tagPicker.groups[uiGroup] ?? uiGroup;

  static String sub(slang.Translations t, String groupKey, String subKey) =>
      t.tagPicker.subs['${groupKey}_$subKey'] ?? subKey;

  /// 小组的名字：有二级组用二级组名，否则用分组名。
  static String section(slang.Translations t, TagSection s) =>
      s.subKey == null ? group(t, s.groupKey) : sub(t, s.groupKey, s.subKey!);

  /// 窄目录条里用的短名：`发色 · 瞳色` → `发色`。
  static String short(String label) => label.split(' · ').first;

  /// 标签显示名：[original] 时是站点原名，否则是译名（未收录的美化 id）。
  static String tag(TagCatalog catalog, String id, {required bool original}) {
    if (original) return id;
    return catalog[id]?.name ?? TagCatalog.prettifyId(id);
  }

  /// 搜索结果里的出处：`角色 › 原神`。
  static String path(slang.Translations t, TagCatalog catalog, TagEntry e) {
    final g = group(t, e.uiGroup);
    final p = e.parent == null ? null : catalog[e.parent!];
    return p == null ? g : '$g › ${p.name}';
  }
}

/// 分组的标识色：从主题主色按色相转出来，深浅色主题都跟着主题走。
Color tagGroupColor(ColorScheme cs, String uiGroup) {
  final i = TagCatalog.uiGroups.indexOf(uiGroup);
  final base = HSLColor.fromColor(cs.primary);
  if (uiGroup == 'other' || uiGroup == 'category' || i < 0) {
    return cs.onSurfaceVariant;
  }
  return base
      .withHue((base.hue + i * 37) % 360)
      .withSaturation(base.saturation.clamp(0.45, 0.75))
      .toColor();
}
