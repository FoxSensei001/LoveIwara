import 'dart:math';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/oreno3d_localization_service.dart';
import 'package:i_iwara/app/services/tag_localization_service.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker.dart';
import 'package:i_iwara/app/services/user_preference_service.dart';
import 'package:i_iwara/app/ui/widgets/oreno3d_tag_picker_dialog.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/app/ui/widgets/google_search_panel_widget.dart';
import 'package:i_iwara/app/ui/widgets/search_mode_menu.dart';
import 'package:i_iwara/app/models/search_record.model.dart';
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/common/enums/filter_enums.dart';
import 'package:i_iwara/app/ui/pages/search/widgets/filter_config.dart';
import 'package:i_iwara/app/ui/pages/search/widgets/search_filter_drawer.dart';
import 'package:i_iwara/app/ui/pages/search/widgets/ai_search_sheet.dart';
import 'package:i_iwara/app/models/saved_search.model.dart';
import 'package:i_iwara/app/services/saved_search_service.dart';
import 'package:i_iwara/app/ui/pages/search/widgets/saved_search_drawer.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_saved_items_drawer.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_search_input_field.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_alert_dialog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_menu.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_composer.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_header_overlay.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_title_pill.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_adaptive_segmented_control.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_segmented_control.dart';

class SearchPage extends StatefulWidget {
  final String userInputKeywords;
  final SearchSegment initialSegment;
  final Function(String, SearchSegment, List<Filter>, String)? onSearch;
  final List<Filter>? initialFilters;
  final String? initialSort;

  const SearchPage({
    super.key,
    this.userInputKeywords = '',
    this.initialSegment = SearchSegment.video,
    this.onSearch,
    this.initialFilters,
    this.initialSort,
  });

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  late UserPreferenceService userPreferenceService;
  late final SavedSearchService _savedSearchService;

  // 搜索状态
  final RxString _searchPlaceholder = ''.obs;
  final RxString _searchErrorText = ''.obs;
  final Rx<SearchSegment> _selectedSegment = SearchSegment.video.obs;
  final RxString _selectedSort = ''.obs;

  // 筛选项状态
  final RxList<Filter> _filters = <Filter>[].obs;

  // 滚动控制器
  final ScrollController _scrollController = ScrollController();

  /// 「浏览全部标签」面板的状态：即点即跳，点一下标签就关面板、去标签列表页。
  /// 整个页面共用一只（跳走前先记下点的是谁，面板关掉后再跳）。
  late final TagPickerController _tagBrowser = TagPickerController(
    config: TagPickerConfig(
      commit: TagPickerCommit.jump,
      home: [
        TagPickerHomeSection(
          TagPickerHomeKind.pool,
          ids: () => [
            for (final tag in userPreferenceService.videoSearchTagHistory)
              tag.id,
          ],
        ),
      ],
      onJump: _onTagJump,
    ),
  );

  /// 面板里点中的标签；面板关掉后据此跳转。
  String? _pendingTagJump;

  @override
  void initState() {
    super.initState();
    userPreferenceService = Get.find<UserPreferenceService>();
    if (!Get.isRegistered<SavedSearchService>()) {
      Get.put(SavedSearchService(), permanent: true);
    }
    _savedSearchService = Get.find<SavedSearchService>();

    _controller.text = widget.userInputKeywords;
    _selectedSegment.value = widget.initialSegment;
    _selectedSort.value =
        widget.initialSort ??
        FilterConfig.getDefaultSortForSegment(widget.initialSegment);

    if (widget.initialFilters != null) {
      _filters.assignAll(widget.initialFilters!);
    }

    _updateSearchPlaceholder(userPreferenceService.videoSearchHistory);
  }

  void _updateSearchPlaceholder(List<SearchRecord> history) {
    if (history.isEmpty) {
      _searchPlaceholder.value = '';
      return;
    }

    final maxUsedTimes = history.map((e) => e.usedTimes).reduce(max);
    final now = DateTime.now();
    List<(SearchRecord, double)> weightedRecords = history.map((record) {
      double freqScore = (record.usedTimes / maxUsedTimes) * 40;
      double daysAgo = now.difference(record.lastUsedAt).inDays.toDouble();
      double timeScore = (1 - (daysAgo / 30)).clamp(0.0, 1.0) * 40;
      double randomScore = Random().nextDouble() * 20;
      return (record, freqScore + timeScore + randomScore);
    }).toList();

    weightedRecords.sort((a, b) => b.$2.compareTo(a.$2));
    final topCount = min(3, weightedRecords.length);
    final selectedIndex = Random().nextInt(topCount);
    _searchPlaceholder.value = weightedRecords[selectedIndex].$1.keyword;
  }

  void _removeHistoryItem(int index) {
    final record = userPreferenceService.videoSearchHistory[index];
    userPreferenceService.removeVideoSearchHistory(record.keyword);
  }

  void _clearHistory() {
    userPreferenceService.clearVideoSearchHistory();
  }

  /// 换板块：排序退回新板块的默认值，筛选清空（与结果页的
  /// `SearchResultController.updateSegment` 同一条规矩）。
  ///
  /// ⛔ 筛选必须跟着清。各板块的字段表不一样，而服务端对不存在的字段静默忽略：
  /// 早先这里只换板块和排序，视频板块设的 `duration` / `tags` 带到用户板块后
  /// 角标还显示着数量，实际一条都没筛（2026-12-10）。
  void _selectSegment(SearchSegment next) {
    if (next == _selectedSegment.value) return;
    _selectedSegment.value = next;
    _selectedSort.value = FilterConfig.getDefaultSortForSegment(next);
    _filters.clear();
  }

  void _handleSubmit(String value) {
    _searchErrorText.value = '';

    if (value.isNotEmpty && userPreferenceService.searchRecordEnabled.value) {
      userPreferenceService.addVideoSearchHistory(value);
    }

    LogUtils.d(
      '搜索内容: $value, 类型: ${_selectedSegment.value}, sort: ${_selectedSort.value}, filters: ${_filters.toList()}',
    );

    if (widget.onSearch != null) {
      AppService.tryPop();
      widget.onSearch!(
        value,
        _selectedSegment.value,
        _filters.toList(),
        _selectedSort.value,
      );
    } else {
      NaviService.toSearchPage(
        searchInfo: value,
        segment: _selectedSegment.value,
        filters: _filters.toList(),
        sort: _selectedSort.value,
      );
    }
  }

  void _browseOreno3d(String type, String id, String name) {
    NaviService.toSearchPage(
      searchInfo: '',
      segment: SearchSegment.oreno3d,
      searchType: type,
      extData: {'searchType': type, 'id': id, 'name': name},
      sort: _selectedSort.value,
    );
  }

  void _openOreno3dPicker() {
    showAppDialog(
      Oreno3dTagPickerDialog(
        initialType: 'tag',
        closeOnSelect: true,
        onSelected: (e) => _browseOreno3d(e.type, e.id, e.name),
      ),
    );
  }

  /// 打开「浏览全部标签」面板（窄屏底部弹层，宽屏弹窗）。
  Future<void> _openTagBrowser() async {
    _pendingTagJump = null;
    await showTagPickerPanel(
      context,
      _tagBrowser.config,
      _tagBrowser,
      title: slang.t.tagPicker.browseAll,
    );
    final id = _pendingTagJump;
    _pendingTagJump = null;
    if (id == null || !mounted) return;
    final tag = tagModelOf(id);
    // 当前在图库板块就去标签的图库列表，其余去视频列表。
    if (_selectedSegment.value == SearchSegment.image) {
      NaviService.navigateToTagGalleryListPage(tag);
    } else {
      NaviService.navigateToTagVideoListPage(tag);
    }
  }

  /// 面板里点了标签：记下来，关掉面板（面板挂在 root Navigator 上）。
  void _onTagJump(String id) {
    if (_pendingTagJump != null) return;
    _pendingTagJump = id;
    Navigator.of(context, rootNavigator: true).pop();
  }

  /// 整行的「浏览全部标签」。Oreno3D 板块不出（那里是另一套标签，有自己的
  /// 浏览入口），出现与消失都带高度过渡。
  Widget _buildTagBrowseEntry({required bool isWide}) {
    final t = slang.Translations.of(context);
    return Obx(() {
      final show = _selectedSegment.value != SearchSegment.oreno3d;
      final count = TagLocalizationService.catalog?.browsableCount();
      return AnimatedSize(
        duration: GlassTokens.motionDuration,
        curve: GlassTokens.motionCurve,
        alignment: Alignment.topCenter,
        child: AnimatedSwitcher(
          duration: GlassTokens.motionDuration,
          child: show
              ? Padding(
                  key: const ValueKey('tag-browse'),
                  padding: isWide
                      ? const EdgeInsets.only(bottom: 24)
                      : const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: TagBrowseButton(
                    label: t.tagPicker.browseAll,
                    count: count == null || count == 0 ? null : count,
                    onTap: _openTagBrowser,
                  ),
                )
              : const SizedBox(
                  key: ValueKey('tag-browse-none'),
                  width: double.infinity,
                ),
        ),
      );
    });
  }

  void _openSavedSearchDrawer() {
    showSavedSearchDrawer(
      context: context,
      onApply: _applySavedSearch,
      onAddCurrent: _promptSaveCurrentSearch,
    );
  }

  String _buildDefaultSearchName() {
    final keyword = _controller.text.trim();
    final segmentLabel = SavedSearchDrawer.segmentLabel(_selectedSegment.value);
    if (keyword.isNotEmpty) return '$segmentLabel · $keyword';
    return segmentLabel;
  }

  Future<void> _promptSaveCurrentSearch() async {
    final t = slang.Translations.of(context);
    final defaultName = _buildDefaultSearchName();
    final name = await showGlassPromptNameDialog(
      title: t.savedSearch.namePromptTitle,
      hint: t.savedSearch.nameHint,
      initialText: defaultName,
    );
    if (name == null) return;

    final search = SavedSearch(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.isEmpty ? defaultName : name,
      keyword: _controller.text,
      segment: _selectedSegment.value,
      sort: _selectedSort.value,
      filters: _filters.toList(),
    );
    await _savedSearchService.add(search);
    showAppToast(
      t.savedSearch.saveSuccess,
      type: AppToastType.success,
      position: AppToastPosition.bottom,
    );
  }

  void _applySavedSearch(SavedSearch search) {
    final extData = search.extData;
    if (extData != null) {
      final type = extData['searchType'] as String?;
      final id = extData['id'] as String?;
      final name = (extData['name'] as String?) ?? search.singleTagName;
      if (type != null && id != null) {
        NaviService.toSearchPage(
          searchInfo: '',
          segment: SearchSegment.oreno3d,
          searchType: type,
          extData: {'searchType': type, 'id': id, 'name': name},
          sort: search.sort,
        );
        return;
      }
    }

    if (userPreferenceService.searchRecordEnabled.value &&
        search.keyword.isNotEmpty) {
      userPreferenceService.addVideoSearchHistory(search.keyword);
    }
    if (widget.onSearch != null) {
      AppService.tryPop();
      widget.onSearch!(
        search.keyword,
        search.segment,
        search.filters.toList(),
        search.sort,
      );
    } else {
      NaviService.toSearchPage(
        searchInfo: search.keyword,
        segment: search.segment,
        filters: search.filters.toList(),
        sort: search.sort,
      );
    }
  }

  IconData _getSortIconFor(SearchSegment seg, String value) {
    if (seg == SearchSegment.oreno3d) {
      switch (value) {
        case 'hot':
          return Icons.trending_up;
        case 'favorites':
          return Icons.favorite;
        case 'latest':
          return Icons.schedule;
        case 'popularity':
          return Icons.star;
        default:
          return Icons.sort;
      }
    }
    switch (value) {
      case 'relevance':
        return Icons.recommend;
      case 'date':
        return Icons.schedule;
      case 'views':
        return Icons.visibility;
      case 'likes':
        return Icons.favorite;
      default:
        return Icons.sort;
    }
  }

  String _getSortLabelFor(
    SearchSegment seg,
    String value,
    slang.Translations t,
  ) {
    final sortOptions = FilterConfig.getSortOptionsForSegment(seg);
    for (final opt in sortOptions) {
      if (opt.value == value) return opt.label;
    }
    return t.common.sort;
  }

  List<GlassMenuEntry> _buildSortMenuEntries(
    SearchSegment seg,
    String currentSort,
    slang.Translations t,
  ) {
    // Oreno3D 那四条也在 FilterConfig 里，见 getSortOptionsForSegment。
    final options = FilterConfig.getSortOptionsForSegment(seg);
    return options
        .map(
          (opt) => GlassMenuOption<String>(
            value: opt.value,
            icon: _getSortIconFor(seg, opt.value),
            label: opt.label,
            selected: opt.value == currentSort,
          ),
        )
        .toList();
  }

  /// 「用一句话搜」：AI 把大白话变成搜索词 + 筛选条件。
  ///
  /// 弹窗里会把解析出来的搜索词与每一条筛选**摊开给用户看过**，他按的那枚键
  /// 就叫「用这些条件搜索」，所以这里直接提交。⛔ 反过来（只填表不提交）会让
  /// 那句文案说谎，用户按完看着页面没动，只会再按一次。
  ///
  /// ⛔ 没配过 AI 时这枚入口**照样在场**，点下去说一句「还没配」。按「配没
  /// 配过」把唯一入口藏起来，新用户就永远发现不了这个功能——小尾巴上已经栽
  /// 过一次（2026-09-20 用户报障：「菜单里根本没这个选项」）。
  Future<void> _openAiSearch() async {
    if (!isAiSearchAvailable) {
      showAppToast(
        '${slang.t.ai.searchTitle}: ${slang.t.ai.notConfigured}',
        type: AppToastType.warning,
      );
      // 直接把人送到能配的地方。只说一句「未配置」等于让他自己去设置树里找。
      NaviService.navigateToAiSettingsPage();
      return;
    }

    final result = await showAiSearchSheet(
      context,
      segment: _selectedSegment.value,
      currentSort: _selectedSort.value,
    );
    if (result == null || !mounted) return;

    _controller.text = result.query;
    _controller.selection = TextSelection.collapsed(
      offset: result.query.length,
    );
    // 板块与排序也是 AI 填的表的一部分（弹窗里已摊开给用户看过）。
    // ⛔ 换板块必须先于 filters 落下来：筛选条件是按新板块的字段表验过的，
    // 留在旧板块上那几条是画不出来的。
    _selectedSegment.value = result.segment;
    if (result.sort != null) {
      _selectedSort.value = result.sort!;
    } else if (result.segmentChanged) {
      // 换了板块又没指定排序：旧板块的排序值在新板块上可能根本不合法
      // （oreno3d 的 hot vs 视频的 date），退回新板块的默认值。
      _selectedSort.value = FilterConfig.getDefaultSortForSegment(
        result.segment,
      );
    }
    _filters.assignAll(result.filters);
    _searchErrorText.value = '';
    setState(() {});
    _handleSubmit(result.query);
  }

  /// 打开右侧「筛选」抽屉。改动即时生效（这里只是把条件记进 [_filters]，真正
  /// 发出去要等提交搜索），抽屉常驻不关。
  void _showFilterDialog(BuildContext context, SearchSegment currentSegment) {
    showSearchFilterDrawer(
      context: context,
      segment: currentSegment,
      initialFilters: _filters.toList(),
      onFiltersChanged: _filters.assignAll,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;
        return isWide ? _buildDesktopLayout() : _buildMobileLayout();
      },
    );
  }

  /// 📱 移动端布局：顶部无缝集成搜索框，水平滑动分段控制，紧凑触控历史列表
  Widget _buildMobileLayout() {
    final t = slang.Translations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final double statusBarHeight = MediaQuery.paddingOf(context).top;
    final double bottomPadding = MediaQuery.paddingOf(context).bottom;
    final double headerExtent = statusBarHeight + 58;

    return Scaffold(
      body: GlassHeaderOverlay(
        headerExtent: headerExtent,
        headerTop: statusBarHeight,
        solidExtent: statusBarHeight,
        liquid: true,
        header: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            children: [
              GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.arrow_back),
                tooltip: t.common.back,
                onPressed: () => AppService.tryPop(),
              ),
              const SizedBox(width: 8),
              // 顶部内嵌搜索输入框（液态玻璃风格）
              Expanded(
                child: Obx(
                  // 取焦层包在玻璃外面：内边距在 child 外层，当 child 会漏掉它。
                  () => GlassSearchPillTapArea(
                    focusNode: _focusNode,
                    child: GlassSurface(
                      height: 44,
                      borderRadius: BorderRadius.circular(22),
                      padding: const EdgeInsets.only(left: 12, right: 6),
                      // 输入框不跟手形变：见桌面端那处同样的说明。
                      liquidTouch: false,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search,
                            size: 18,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: GlassSearchInputField(
                              controller: _controller,
                              focusNode: _focusNode,
                              fontSize: 14.5,
                              hintText: _searchPlaceholder.value.isEmpty
                                  ? t.search.pleaseEnterSearchContent
                                  : '${t.search.searchSuggestion}: ${_searchPlaceholder.value}',
                              onChanged: () {
                                _searchErrorText.value = '';
                                setState(() {});
                              },
                              onSubmitted: _handleSubmit,
                            ),
                          ),
                          if (_controller.text.isNotEmpty)
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () {
                                _controller.clear();
                                _searchErrorText.value = '';
                                _searchPlaceholder.value = '';
                                _focusNode.requestFocus();
                                setState(() {});
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // 「用一句话搜」。恒在场，没配过 AI 时点下去会说一句。
              //
              // ⭐ 窄屏下它是**唯一一处**带强调色的 chrome：这一枚圆钮是这个
              // 功能在入口页的全部存在感（收口前它在胶囊行里还有一份带文字的
              // 副本，两份加起来才挤出了那条横滚行）。着色是为了不让它淹进
              // 一排同色圆钮里——⛔ 不要按「配没配过 AI」把它藏掉。
              GlassIconButton(
                standalone: true,
                icon: Icon(Icons.auto_awesome, color: colorScheme.primary),
                tooltip: t.ai.searchTitle,
                onPressed: _openAiSearch,
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          controller: _scrollController,
          padding: EdgeInsets.only(
            top: headerExtent + 4,
            bottom: bottomPadding + 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. 选项行：分段下拉 + 排序/筛选/更多（一行收口，不横滚）
              _buildMobileOptionsRow(),

              // 浏览全部标签（点标签直接去标签列表页）
              _buildTagBrowseEntry(isWide: false),

              // 2. Oreno3D 专属收藏区
              _buildOreno3dSection(isWide: false),

              // 3. 搜索历史记录区
              _buildHistorySection(isWide: false),
            ],
          ),
        ),
      ),
    );
  }

  /// 📱 窄屏选项行：分段下拉 ·「怎么排、怎么筛、还能干什么」图标胶囊组。
  ///
  /// # 为什么是一行、而且不横滚
  ///
  /// 收口前这里是**上下两条横向滚动行**：分段栏平铺 8 段（视频/图库/Oreno3D/
  /// 用户/播放列表/论坛/帖子/投稿），下面再跟一条 5 个文字胶囊（排序/筛选/
  /// 用一句话搜/已保存搜索/Google 搜索）。窄屏上两条都只露得出前两三项，其余
  /// 全被裁在右边；更糟的是 header 里还各有一份「用一句话搜」「已保存搜索」
  /// ——同一个入口摆了两遍，屏幕却是小屏上最缺的东西
  /// （2026-09-21 用户报障：「选项太多，对小屏用户来说很难看」）。
  ///
  /// 现在：分段走下拉钮（8 条进玻璃菜单），排序/筛选/更多收成一坨图标胶囊，
  /// 搜索框底下只剩这一行，横向一格都不用拨。读法与**搜索结果页**完全一致
  /// ——那边窄屏时也是「我在看什么」+「怎么筛、还能干什么」两组图标胶囊
  /// （见 search_result.dart 的 `_browseButtons` / `_actionButtons`）。
  Widget _buildMobileOptionsRow() {
    final t = slang.Translations.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 8),
      child: Obx(() {
        final seg = _selectedSegment.value;
        final sort = _selectedSort.value;
        final filterCount = _filters.length;
        final sortOptions = FilterConfig.getSortOptionsForSegment(seg);
        final showSort = sortOptions.isNotEmpty;

        final selectedIndex = kSearchSegmentsByPriority.indexOf(seg);
        final validIndex = selectedIndex >= 0 ? selectedIndex : 0;
        final items = kSearchSegmentsByPriority
            .map(
              (s) => GlassSegmentItem(
                label: searchSegmentLabel(s, t),
                icon: Icon(searchSegmentIcon(s), size: 16),
              ),
            )
            .toList();

        return Row(
          children: [
            // 分段：窄屏恒走下拉钮那一支（`dropdownOnly`）。8 段在 360dp 上
            // 平铺只能露出两个半，那正是 GlassAdaptiveSegmentedControl 约定
            // 里「该让位给下拉钮」的情形——这里直接把话说死，不再靠量宽赌。
            Expanded(
              child: GlassAdaptiveSegmentedControl(
                items: items,
                selectedIndex: validIndex,
                dropdownOnly: true,
                onChanged: (index) {
                  _selectSegment(kSearchSegmentsByPriority[index]);
                },
              ),
            ),
            const SizedBox(width: 8),
            GlassButtonGroup(
              // 组里按钮会随板块增减（oreno3d 没有筛选），宽度形变要认得出
              // 这是「同一坨玻璃换了内容」而不是换了一只。
              children: [
                if (showSort)
                  Builder(
                    builder: (anchorContext) => GlassIconButton(
                      icon: Icon(_getSortIconFor(seg, sort)),
                      tooltip:
                          '${t.common.sort}: ${_getSortLabelFor(seg, sort, t)}',
                      // 这枚键就是菜单的触发钮：长按也能打开，且长按不抬手可以
                      // 直接划到某一条上松手选中（见 GlassTapArea.opensOverlay）。
                      opensOverlay: true,
                      onPressed: () async {
                        final picked = await showGlassMenu<String>(
                          anchorContext: anchorContext,
                          entries: _buildSortMenuEntries(seg, sort, t),
                        );
                        if (picked != null) _selectedSort.value = picked;
                      },
                    ),
                  ),
                // oreno3d 是外站浏览，没有 iwara 那套筛选字段。
                if (seg != SearchSegment.oreno3d)
                  GlassIconButton(
                    icon: const Icon(Icons.filter_list),
                    tooltip: t.searchFilter.filterSettings,
                    showBadge: filterCount > 0,
                    badgeLabel: filterCount > 0 ? Text('$filterCount') : null,
                    onPressed: () => _showFilterDialog(context, seg),
                  ),
                Builder(
                  builder: (anchorContext) => GlassIconButton(
                    icon: const Icon(Icons.more_vert),
                    tooltip: t.common.more,
                    opensOverlay: true,
                    onPressed: () => _openMoreMenu(anchorContext, seg),
                  ),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  /// 窄屏「更多」菜单：已保存搜索 / Google 搜索 /（Oreno3D 时）浏览标签。
  ///
  /// 这三条的共同点是**它们不改这次搜索的条件**，而是另开一条路——所以收进
  /// 菜单，把行上的位置留给真正在调这次搜索的排序与筛选。
  Future<void> _openMoreMenu(
    BuildContext anchorContext,
    SearchSegment seg,
  ) async {
    final t = slang.Translations.of(context);
    const String actionSaved = 'saved';
    const String actionGoogle = 'google';
    const String actionOreno3dBrowse = 'oreno3d_browse';

    final picked = await showGlassMenu<String>(
      anchorContext: anchorContext,
      entries: [
        GlassMenuOption<String>(
          value: actionSaved,
          icon: Icons.bookmarks_outlined,
          label: t.savedSearch.title,
        ),
        if (seg == SearchSegment.oreno3d)
          GlassMenuOption<String>(
            value: actionOreno3dBrowse,
            icon: Icons.travel_explore,
            label: t.favoriteTags.browseEntry,
          ),
        GlassMenuOption<String>(
          value: actionGoogle,
          icon: Icons.public,
          label: t.search.googleSearch,
        ),
      ],
    );
    if (picked == null || !mounted) return;
    switch (picked) {
      case actionSaved:
        _openSavedSearchDrawer();
        break;
      case actionOreno3dBrowse:
        _openOreno3dPicker();
        break;
      case actionGoogle:
        GoogleSearchBottomSheet.show();
        break;
    }
  }

  /// 💻 PC / 桌面端布局：居中 Hero 搜索控制台 + 展开式分段 + 双列网格历史记录
  Widget _buildDesktopLayout() {
    final t = slang.Translations.of(context);
    final double statusBarHeight = MediaQuery.paddingOf(context).top;
    final double bottomPadding = MediaQuery.paddingOf(context).bottom;
    final double headerExtent = statusBarHeight + GlassTokens.headerRowHeight;

    return Scaffold(
      body: GlassHeaderOverlay(
        headerExtent: headerExtent,
        headerTop: statusBarHeight,
        solidExtent: statusBarHeight,
        liquid: true,
        header: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.arrow_back),
                tooltip: t.common.back,
                onPressed: () => AppService.tryPop(),
              ),
              const SizedBox(width: 12),
              GlassTitlePill(title: t.common.search),
              const Spacer(),
              GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.auto_awesome),
                tooltip: t.ai.searchTitle,
                onPressed: _openAiSearch,
              ),
              const SizedBox(width: 8),
              GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.bookmarks_outlined),
                tooltip: t.savedSearch.title,
                onPressed: _openSavedSearchDrawer,
              ),
              const SizedBox(width: 8),
              GlassIconButton(
                standalone: true,
                icon: const Icon(Icons.travel_explore),
                tooltip: t.search.googleSearch,
                onPressed: () => GoogleSearchBottomSheet.show(),
              ),
            ],
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.only(
                top: headerExtent + 16,
                bottom: bottomPadding + 32,
                left: 20,
                right: 20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Hero 搜索主卡片
                  _buildDesktopHeroConsole(),

                  const SizedBox(height: 24),

                  // 浏览全部标签（点标签直接去标签列表页）
                  _buildTagBrowseEntry(isWide: true),

                  // 2. Oreno3D 专属收藏区
                  _buildOreno3dSection(isWide: true),

                  // 3. 搜索历史区（双列/网格卡片）
                  _buildHistorySection(isWide: true),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 💻 PC 桌面 Hero 搜索主卡片
  Widget _buildDesktopHeroConsole() {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: GlassTokens.stroke(colorScheme), width: 0.8),
        // ⛔ 不吐外投影：玻璃件（半透明底 + GlassTokens.stroke）一律靠底色
        // 与描边立起来，见 GlassTokens 里已删的 shadow token 注释。
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 搜索输入栏（液态玻璃风格）
          Obx(
            // 取焦层包在玻璃外面：GlassSurface 的 padding 套在 child 外层，
            // 当 child 就正好漏掉左内边距那一条（见 GlassSearchPillTapArea）。
            () => GlassSearchPillTapArea(
              focusNode: _focusNode,
              child: GlassSurface(
                height: 52,
                borderRadius: BorderRadius.circular(26),
                padding: const EdgeInsets.only(left: 16, right: 6),
                // ⛔ 输入框这块玻璃**不跟手形变**。跟手形变是给「按钮」用的手感
                // （按住膨胀、拖着走、松手弹回），而这里按住的目的是把光标放到
                // 某个字上——胶囊在指尖底下被拉着变形，读起来就是「按坏了」。
                // 用户 2026-08-31 报的「长按它会有形变」正是这一条。
                liquidTouch: false,
                child: Row(
                  children: [
                    Icon(
                      Icons.search,
                      size: 20,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: GlassSearchInputField(
                        controller: _controller,
                        focusNode: _focusNode,
                        fontSize: 15.5,
                        hintAlpha: 0.75,
                        hintText: _searchPlaceholder.value.isEmpty
                            ? t.search.pleaseEnterSearchContent
                            : '${t.search.searchSuggestion}: ${_searchPlaceholder.value}',
                        onChanged: () {
                          _searchErrorText.value = '';
                          setState(() {});
                        },
                        onSubmitted: _handleSubmit,
                      ),
                    ),
                    if (_controller.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () {
                          _controller.clear();
                          _searchErrorText.value = '';
                          _searchPlaceholder.value = '';
                          _focusNode.requestFocus();
                          setState(() {});
                        },
                      ),
                    const SizedBox(width: 6),
                    GlassSubmitButton(
                      label: t.common.search,
                      icon: Icons.search,
                      onPressed: () => _handleSubmit(_controller.text),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 分段全展开选择器
          Obx(() {
            final selectedIndex = kSearchSegmentsByPriority.indexOf(
              _selectedSegment.value,
            );
            final validIndex = selectedIndex >= 0 ? selectedIndex : 0;
            final items = kSearchSegmentsByPriority.map((s) {
              return GlassSegmentItem(
                label: searchSegmentLabel(s, t),
                icon: Icon(searchSegmentIcon(s), size: 16),
              );
            }).toList();

            return GlassAdaptiveSegmentedControl(
              items: items,
              selectedIndex: validIndex,
              onChanged: (index) {
                _selectSegment(kSearchSegmentsByPriority[index]);
              },
            );
          }),

          const SizedBox(height: 16),

          // 桌面端工具栏（排序、高级筛选、Oreno3D 探索）
          Obx(() {
            final seg = _selectedSegment.value;
            final sort = _selectedSort.value;
            final filterCount = _filters.length;
            final sortLabel = _getSortLabelFor(seg, sort, t);
            final sortOptions = FilterConfig.getSortOptionsForSegment(seg);
            final showSort =
                seg == SearchSegment.oreno3d || sortOptions.isNotEmpty;

            return Row(
              children: [
                if (showSort)
                  Builder(
                    builder: (anchorContext) => GlassSurface(
                      // 同上：触发件要声明 opensOverlay 才有长按开菜单 + 手指接力
                      opensOverlay: true,
                      onTap: () async {
                        final picked = await showGlassMenu<String>(
                          anchorContext: anchorContext,
                          entries: _buildSortMenuEntries(seg, sort, t),
                        );
                        if (picked != null) _selectedSort.value = picked;
                      },
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getSortIconFor(seg, sort),
                            size: 18,
                            color: colorScheme.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${t.common.sort}: $sortLabel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_drop_down,
                            size: 20,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ],
                      ),
                    ),
                  ),

                if (showSort) const SizedBox(width: 10),

                if (seg != SearchSegment.oreno3d)
                  Badge(
                    isLabelVisible: filterCount > 0,
                    label: Text('$filterCount'),
                    backgroundColor: colorScheme.primary,
                    child: GlassSurface(
                      onTap: () => _showFilterDialog(context, seg),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.filter_list,
                            size: 18,
                            color: colorScheme.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            filterCount > 0
                                ? '${t.searchFilter.filterSettings} ($filterCount)'
                                : t.searchFilter.filterSettings,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                if (seg == SearchSegment.oreno3d)
                  GlassSurface(
                    onTap: _openOreno3dPicker,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.travel_explore,
                          size: 18,
                          color: colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          t.favoriteTags.browseEntry,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  /// 🔖 Oreno3D 快捷收藏区域（自适应移动/宽屏）
  Widget _buildOreno3dSection({required bool isWide}) {
    return Obx(() {
      if (_selectedSegment.value != SearchSegment.oreno3d) {
        return const SizedBox.shrink();
      }
      final t = slang.t;
      final favorites = userPreferenceService.oreno3dFavorites;
      if (favorites.isEmpty) {
        return const SizedBox.shrink();
      }

      final colorScheme = Theme.of(context).colorScheme;

      return Container(
        margin: EdgeInsets.only(
          left: isWide ? 0 : 12,
          right: isWide ? 0 : 12,
          bottom: 16,
        ),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colorScheme.surface.withValues(alpha: isWide ? 0.6 : 0.4),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: GlassTokens.stroke(colorScheme),
            width: 0.6,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.favorite_outline,
                  size: 16,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    t.favoriteTags.favoritesSection,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    NaviService.navigateToFavoriteOreno3dTagsPage();
                  },
                  icon: const Icon(Icons.settings_outlined, size: 18),
                  tooltip: t.favoriteTags.oreno3dTitle,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  color: colorScheme.outline,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: favorites.map((fav) {
                return ActionChip(
                  avatar: const Icon(Icons.tag, size: 14),
                  label: Text(
                    Oreno3dLocalizationService.displayName(
                      type: fav.type,
                      id: fav.id,
                      name: fav.name,
                    ),
                  ),
                  onPressed: () => _browseOreno3d(fav.type, fav.id, fav.name),
                );
              }).toList(),
            ),
          ],
        ),
      );
    });
  }

  /// 🕒 搜索历史区（自适应单列/双列网格）
  Widget _buildHistorySection({required bool isWide}) {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Obx(() {
      final history = userPreferenceService.videoSearchHistory;
      final hasHistory = history.isNotEmpty;

      return Container(
        margin: EdgeInsets.symmetric(horizontal: isWide ? 0 : 12),
        padding: isWide ? const EdgeInsets.all(20) : EdgeInsets.zero,
        decoration: isWide
            ? BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: GlassTokens.stroke(colorScheme),
                  width: 0.6,
                ),
              )
            : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 历史标题与操作区
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isWide ? 0 : 4,
                vertical: isWide ? 8 : 2,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.history,
                    size: 18,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    t.search.searchHistory,
                    style: TextStyle(
                      fontSize: isWide ? 15 : 13,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (hasHistory) ...[
                    const SizedBox(width: 6),
                    Text(
                      '(${history.length})',
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.outline,
                      ),
                    ),
                  ],
                  const Spacer(),
                  // 记录状态开关
                  _RecordingToggleButton(
                    userPreferenceService: userPreferenceService,
                  ),
                  if (hasHistory) ...[
                    const SizedBox(width: 8),
                    _ClearHistoryButton(
                      onClearHistory: _clearHistory,
                      isWide: isWide,
                    ),
                  ],
                ],
              ),
            ),

            SizedBox(height: isWide ? 8 : 4),

            // 历史列表 / 网格
            if (!hasHistory)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 36),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.history_toggle_off,
                        size: 40,
                        color: colorScheme.outline.withValues(alpha: 0.5),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        t.search.noSearchHistoryRecords,
                        style: TextStyle(
                          fontSize: 13,
                          color: colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else if (isWide)
              // 宽屏：双列网格卡片
              GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 10,
                  mainAxisExtent: 64,
                ),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final record = history[index];
                  return _SearchHistoryCard(
                    record: record,
                    onRemove: () => _removeHistoryItem(index),
                    onTap: () {
                      _controller.text = record.keyword;
                      _handleSubmit(record.keyword);
                    },
                  );
                },
              )
            else
              // 移动端：单列卡片流（无多余内边距）
              ListView.builder(
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final record = history[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _SearchHistoryCard(
                      record: record,
                      onRemove: () => _removeHistoryItem(index),
                      onTap: () {
                        _controller.text = record.keyword;
                        _handleSubmit(record.keyword);
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    _tagBrowser.dispose();
    super.dispose();
  }
}

/// 🕒 搜索历史卡片（鼠标悬浮高亮与整行点击）
class _SearchHistoryCard extends StatefulWidget {
  final SearchRecord record;
  final VoidCallback onRemove;
  final VoidCallback onTap;

  const _SearchHistoryCard({
    required this.record,
    required this.onRemove,
    required this.onTap,
  });

  @override
  State<_SearchHistoryCard> createState() => _SearchHistoryCardState();
}

class _SearchHistoryCardState extends State<_SearchHistoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(14);
    final subtitleText =
        '${t.search.usedTimes}: ${widget.record.usedTimes} · ${t.search.lastUsed}: ${widget.record.lastUsedAt.toString().split('.')[0]}';

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: Ink(
          decoration: BoxDecoration(
            color: _isHovered
                ? colorScheme.surfaceContainerHighest.withValues(alpha: 0.65)
                : colorScheme.surface,
            borderRadius: radius,
            border: Border.all(
              color: _isHovered
                  ? colorScheme.primary.withValues(alpha: 0.4)
                  : colorScheme.outlineVariant.withValues(alpha: 0.35),
            ),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
              child: Row(
                children: [
                  Icon(
                    Icons.history,
                    size: 18,
                    color: _isHovered
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          widget.record.keyword,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: _isHovered ? colorScheme.primary : null,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitleText,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.close,
                      size: 16,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    onPressed: widget.onRemove,
                    tooltip: t.common.delete,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔴 历史记录开关
class _RecordingToggleButton extends StatelessWidget {
  final UserPreferenceService userPreferenceService;

  const _RecordingToggleButton({required this.userPreferenceService});

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(999);

    return Obx(() {
      final enabled = userPreferenceService.searchRecordEnabled.value;
      final fg = enabled ? colorScheme.primary : colorScheme.onSurfaceVariant;
      final bg = fg.withValues(alpha: enabled ? 0.12 : 0.08);

      return Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: Ink(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: radius,
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.35),
            ),
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: () {
              userPreferenceService.setSearchRecordEnabled(!enabled);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    enabled ? Icons.history : Icons.history_toggle_off,
                    size: 16,
                    color: fg,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    enabled ? t.common.recording : t.common.paused,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: fg,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

/// 🗑️ 清空历史按钮（胶囊样式，与记录中按钮尺寸一致）
class _ClearHistoryButton extends StatelessWidget {
  final VoidCallback onClearHistory;
  final bool isWide;

  const _ClearHistoryButton({
    required this.onClearHistory,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final radius = BorderRadius.circular(999);
    final fg = colorScheme.error;
    final bg = fg.withValues(alpha: 0.08);

    return Material(
      color: Colors.transparent,
      borderRadius: radius,
      child: Ink(
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
          border: Border.all(
            color: colorScheme.outlineVariant.withValues(alpha: 0.35),
          ),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => _confirmClear(context, t),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.delete_outline, size: 16, color: fg),
                const SizedBox(width: 4),
                Text(
                  t.common.clear,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: fg,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmClear(BuildContext context, slang.Translations t) {
    showAppDialog(
      Builder(
        builder: (dialogContext) {
          return GlassAlertDialog(
            title: t.common.clear,
            content: Text(t.search.clearSearchHistoryConfirm),
            actions: [
              GlassDialogAction(
                label: t.common.cancel,
                emphasized: false,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
              GlassDialogAction(
                label: t.common.clear,
                destructive: true,
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  onClearHistory();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
