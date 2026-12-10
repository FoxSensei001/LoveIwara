import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/services/tag_catalog.dart';
import 'package:i_iwara/app/services/tag_localization_service.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker_config.dart';

/// 把选中的 id 换成存储 / 接口用的 [Tag]：评级与敏感位取自词库，词库没有
/// （或还没加载）时按普通标签。
Tag tagModelOf(String id, [TagCatalog? catalog]) {
  final e = (catalog ?? TagLocalizationService.catalog)?[id];
  return Tag(
    id: id,
    type: e?.type ?? 'general',
    sensitive: e?.sensitive ?? false,
  );
}

/// 一个已选标签的状态。
enum TagPickState { include, exclude }

/// 一次被拒绝的原因（见 [TagPickerController.rejected]）。
enum TagPickRejection {
  /// 已经到上限。
  limit,

  /// 已经在名单里（[TagPickerConfig.existing]）。
  existing,
}

/// 已选状态的快照，用来在 staged 模式下「取消」时还原。
@immutable
class TagPickSnapshot {
  const TagPickSnapshot._(this._selection, this._mode);

  final Map<String, TagPickState> _selection;
  final TagPickerMatchMode _mode;
}

/// 一次标签选择的状态：一栏（`TagPickerField`）和面板（`TagPickerPanel`）
/// 共用同一只，谁改了另一边立刻跟着变。
///
/// 规则全在这里收口：单选替换、已在名单里的不可选、分类互斥、到上限拒绝。
/// 每次拒绝都会让 [rejected] 加一，底栏计数条监听它抖一下。
class TagPickerController extends ChangeNotifier {
  TagPickerController({
    required this.config,
    Iterable<String> include = const [],
    Iterable<String> exclude = const [],
    TagPickerMatchMode mode = TagPickerMatchMode.all,
    bool original = false,
    TagCatalog? catalog,
  }) : _mode = mode,
       _catalog = catalog,
       original = ValueNotifier<bool>(original) {
    for (final id in include) {
      _selection[id] = TagPickState.include;
    }
    if (config.exclude) {
      for (final id in exclude) {
        _selection[id] = TagPickState.exclude;
      }
    }
  }

  final TagPickerConfig config;

  final TagCatalog? _catalog;

  /// 目录：构造时给了就用给的，否则取 [TagLocalizationService.catalog]，
  /// 词库还没加载时是空目录（所有查询返回空，不会崩）。
  TagCatalog get catalog =>
      _catalog ?? TagLocalizationService.catalog ?? _emptyCatalog;

  static final TagCatalog _emptyCatalog = TagCatalog.empty();

  /// 「译 | 原」：true 时标签显示站点原名（id）。一栏和面板共用。
  final ValueNotifier<bool> original;

  /// 「刚被拒绝」信号：每拒绝一次加一。原因见 [lastRejection]。
  final ValueNotifier<int> rejected = ValueNotifier<int>(0);

  TagPickRejection? _lastRejection;

  /// 最近一次拒绝的原因。
  TagPickRejection? get lastRejection => _lastRejection;

  // 有序：托盘按加入的先后排。
  final LinkedHashMap<String, TagPickState> _selection =
      LinkedHashMap<String, TagPickState>();

  TagPickerMatchMode _mode;

  /// 已选（含排除），按加入顺序。
  Map<String, TagPickState> get selection => UnmodifiableMapView(_selection);

  /// 已选 id，按加入顺序。分类模式下分类排在最前。
  List<String> get ids {
    final list = _selection.keys.toList();
    if (!config.category) return list;
    final cat = catalog;
    return [
      ...list.where(cat.isCategory),
      ...list.where((id) => !cat.isCategory(id)),
    ];
  }

  List<String> get includeIds => [
    for (final e in _selection.entries)
      if (e.value == TagPickState.include) e.key,
  ];

  List<String> get excludeIds => [
    for (final e in _selection.entries)
      if (e.value == TagPickState.exclude) e.key,
  ];

  int get length => _selection.length;

  bool get isEmpty => _selection.isEmpty;

  TagPickState? stateOf(String id) => _selection[id];

  bool isLocked(String id) => config.existing.contains(id);

  /// 已用名额（含 [TagPickerConfig.existing]）。
  int get used => config.existing.length + _selection.length;

  bool get isFull => config.limit != null && used >= config.limit!;

  /// 分类模式下是否已经选了分类。
  bool get hasCategory => _selection.keys.any(catalog.isCategory);

  TagPickerMatchMode get mode => _mode;

  set mode(TagPickerMatchMode value) {
    if (value == _mode) return;
    _mode = value;
    notifyListeners();
  }

  void _reject(TagPickRejection why) {
    _lastRejection = why;
    rejected.value++;
  }

  /// 点一下标签：没选就选上，选了就取消。
  ///
  /// [asExclude] 为 true（且配置允许排除）时：没选的直接加成排除；已经是
  /// 包含的改成排除；已经是排除的取消。返回这次操作有没有被接受。
  bool toggle(String id, {bool asExclude = false}) {
    if (isLocked(id)) {
      _reject(TagPickRejection.existing);
      return false;
    }
    final wantExclude = asExclude && config.exclude;
    final current = _selection[id];
    if (current != null) {
      if (wantExclude && current != TagPickState.exclude) {
        _selection[id] = TagPickState.exclude;
      } else {
        _selection.remove(id);
      }
      notifyListeners();
      return true;
    }
    if (config.single) _selection.clear();
    if (config.category && catalog.isCategory(id)) {
      _selection.removeWhere((k, _) => catalog.isCategory(k));
    }
    if (isFull) {
      _reject(TagPickRejection.limit);
      // single 模式可能已经清掉了旧的：照样通知，界面与状态保持一致。
      notifyListeners();
      return false;
    }
    _selection[id] = wantExclude ? TagPickState.exclude : TagPickState.include;
    notifyListeners();
    return true;
  }

  /// 排除：等于 `toggle(id, asExclude: true)`。配置不允许排除时等同 [toggle]。
  bool exclude(String id) => toggle(id, asExclude: true);

  /// 已选托盘里的「＋ / −」：包含与排除互换。没选的不动。
  void flip(String id) {
    final current = _selection[id];
    if (current == null || !config.exclude) return;
    _selection[id] = current == TagPickState.include
        ? TagPickState.exclude
        : TagPickState.include;
    notifyListeners();
  }

  void remove(String id) {
    if (_selection.remove(id) != null) notifyListeners();
  }

  /// 移除最后加入的一枚（搜索框为空时按退格）。
  void removeLast() {
    if (_selection.isEmpty) return;
    _selection.remove(_selection.keys.last);
    notifyListeners();
  }

  void clear() {
    if (_selection.isEmpty) return;
    _selection.clear();
    notifyListeners();
  }

  TagPickSnapshot snapshot() => TagPickSnapshot._(Map.of(_selection), _mode);

  /// 还原到 [snapshot] 那一刻（staged 模式点「取消」）。
  void restore(TagPickSnapshot snapshot) {
    _selection
      ..clear()
      ..addAll(snapshot._selection);
    _mode = snapshot._mode;
    notifyListeners();
  }

  @override
  void dispose() {
    original.dispose();
    rejected.dispose();
    super.dispose();
  }
}
