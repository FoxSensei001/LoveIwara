import 'package:i_iwara/app/ui/widgets/translation_pill.dart';
import 'package:i_iwara/app/ui/widgets/markdown_translation_controller.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/ui/widgets/loading_content_transition.dart';
import 'package:i_iwara/utils/glass_perf_knobs.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/forum.model.dart';
import 'package:i_iwara/app/models/iwara_page.model.dart';
import 'package:i_iwara/app/services/api_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/services/forum_service.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/user_service.dart';
import 'package:i_iwara/app/ui/pages/forum/widgets/forum_post_dialog.dart';
import 'package:i_iwara/app/ui/pages/forum/widgets/thread_list_item_widget.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/app/ui/widgets/custom_markdown_body_widget.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/empty_widget.dart';
import 'package:i_iwara/app/ui/widgets/avatar_widget.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/markdown_original_text_toggle.dart';
import 'package:i_iwara/app/ui/pages/popular_media_list/widgets/common_media_list_widgets.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'package:i_iwara/utils/common_utils.dart';
import 'package:loading_more_list/loading_more_list.dart';
import 'package:i_iwara/app/ui/pages/forum/controllers/recent_thread_repository.dart';
import 'package:i_iwara/app/ui/pages/forum/forum_skeleton_page.dart';
import 'package:i_iwara/app/ui/pages/community/community_header_state.dart';
import 'package:shimmer/shimmer.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/app/ui/widgets/glass/liquid_glass_material.dart';
import 'package:i_iwara/app/ui/widgets/glass/scroll_to_top_fab.dart';

/// 论坛页——社区栏目的「论坛」半边。
///
/// 本页**不画自己的 header**：玻璃 header 行（头像 / 目的地下拉 / 动作胶囊）
/// 和顶部渐隐蒙层由 [CommunityPage] 统一提供，切到新闻半边时右侧胶囊才能
/// 形变而不是被整组替换。本页只负责内容区，并把影响按钮长相的那两项状态
/// 通过 [headerState] 报上去。
class ForumPage extends StatefulWidget {
  static final globalKey = GlobalKey<ForumPageState>();
  final int contentResetVersion;

  /// 由 [CommunityPage] 持有、本页写入：header 上论坛专属按钮的当前形态。
  final ValueNotifier<ForumHeaderState>? headerState;

  const ForumPage({super.key, this.contentResetVersion = 0, this.headerState});

  @override
  State<ForumPage> createState() => ForumPageState();
}

class ForumPageState extends State<ForumPage> {
  final ForumService _forumService = Get.find<ForumService>();
  final ApiService _apiService = Get.find<ApiService>();
  List<ForumCategoryTreeModel>? _categories;
  bool _isLoading = true;
  String? _error;
  int _selectedRailIndex = 0; // 修改变量名称：选中 rail 的索引（0 为 最近，其余从 _categories 中获取）
  late RecentThreadListRepository _recentThreadRepository;
  // “最近”列表的滚动控制器，用于再次点击栏目时回到顶部
  final ScrollController _recentThreadsScrollController = ScrollController();
  // 分类内容（rail 布局下同一时刻仅显示一个分类）的滚动控制器，用于回到顶部
  final ScrollController _categoryScrollController = ScrollController();

  /// 当前可见列表是否已滚过一段距离（控制右下角「回到顶部」浮钮）。
  final ValueNotifier<bool> _showBackToTop = ValueNotifier<bool>(false);
  static const double _backToTopOffset = 600;
  static const double _cardRadius = 14.0;
  static const double _pageSidePadding = 8.0;
  final double appBarHeight = GlassTokens.headerRowHeight;

  // ---- 「最近」列表分页模式 ----
  final RxBool _isPaginated = CommonConstants.isPaginated.obs;
  static const int _recentItemsPerPage = 20;
  int _recentCurrentPage = 0;
  bool _recentPageLoading = false;
  List<ForumThreadModel> _recentPaginatedItems = [];
  IndicatorStatus _recentIndicatorStatus = IndicatorStatus.fullScreenBusying;
  String? _recentErrorMessage;
  bool _recentFirstLoad = true;

  int get _recentTotalItems => _recentThreadRepository.requestTotalCount;
  int get _recentTotalPages => _recentTotalItems > 0
      ? (_recentTotalItems / _recentItemsPerPage).ceil()
      : 1;

  // ---- 全站公告卡片「显示原始文本」外部受控开关 ----

  // 置顶公告相关
  List<ForumThreadModel> _stickyAnnouncements = [];
  bool _isLoadingStickyAnnouncements = false;

  // 全站公告相关（apiq /page/sitewide-announcement）
  IwaraPageModel? _sitewideAnnouncement;
  bool _isLoadingSitewideAnnouncement = false;
  String? _sitewideAnnouncementError;

  ShapeBorder _forumCardShape(
    BuildContext context, {
    double radius = _cardRadius,
    double borderAlpha = 0.3,
  }) {
    return RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(
        color: Theme.of(
          context,
        ).colorScheme.outlineVariant.withValues(alpha: borderAlpha),
      ),
    );
  }

  Widget _buildForumLabelChip({
    required String text,
    Color? foregroundColor,
    Color? backgroundColor,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final fg = foregroundColor ?? colorScheme.onSurfaceVariant;
    final bg = backgroundColor ?? fg.withValues(alpha: 0.1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: fg,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
      ),
    );
  }

  Widget _buildForumMetaChip({
    required IconData icon,
    required String text,
    Color? foregroundColor,
    Color? backgroundColor,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final fg = foregroundColor ?? colorScheme.onSurfaceVariant;
    final bg = backgroundColor ?? fg.withValues(alpha: 0.08);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11.5, color: fg),
          const SizedBox(width: 3),
          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: fg,
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  /// 当前可见列表回到顶部（“最近”或某个分类，二者同一时刻只挂载其一）。
  void scrollCurrentListToTop() {
    for (final controller in [
      _recentThreadsScrollController,
      _categoryScrollController,
    ]) {
      if (controller.hasClients) {
        controller.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  void _scrollCurrentListToTop() => scrollCurrentListToTop();

  void _updateBackToTop() {
    bool show = false;
    for (final controller in [
      _recentThreadsScrollController,
      _categoryScrollController,
    ]) {
      if (controller.hasClients && controller.offset > _backToTopOffset) {
        show = true;
        break;
      }
    }
    if (_showBackToTop.value != show) _showBackToTop.value = show;
  }

  void tryRefreshCurrentList() {
    if (!mounted) return;
    _scrollCurrentListToTop();
    // 整体重载：分类树、最近帖子、置顶/全站公告
    refreshAll();
  }

  @override
  void initState() {
    super.initState();
    _recentThreadsScrollController.addListener(_updateBackToTop);
    _categoryScrollController.addListener(_updateBackToTop);
    _loadCategories();
    _recentThreadRepository = RecentThreadListRepository();
    if (_isPaginated.value) {
      _loadRecentPage(0);
    }
    _loadStickyAnnouncements();
    if (CommonConstants.enableForumSitewideAnnouncement) {
      _loadSitewideAnnouncement();
    }
    _publishHeaderState();
  }

  /// 把「论坛半边的按钮该长什么样」报给 [CommunityPage]。
  ///
  /// 只报状态不报 widget——按钮本身由父页构建，父页首帧就能画出完整胶囊，
  /// 不必等本页 State 挂上来。[ForumHeaderState] 实现了 `==`，值没变时
  /// [ValueNotifier] 不会触发无谓的重建。
  ///
  /// 调用点既有点按回调也有生命周期钩子（initState / didUpdateWidget），
  /// 后者跑在 build 阶段里，写入必须绕开——见 [runOutsideBuildPhase]。
  void _publishHeaderState() {
    final notifier = widget.headerState;
    if (notifier == null || !mounted) return;
    final next = ForumHeaderState(
      showPaginationToggle: _selectedRailIndex == 0,
      isPaginated: _isPaginated.value,
    );
    runOutsideBuildPhase(() {
      if (mounted) notifier.value = next;
    });
  }

  /// 切换「最近」列表的瀑布流 / 分页模式。由社区 header 上的按钮调用。
  void togglePaginationMode() {
    final newValue = !_isPaginated.value;
    _isPaginated.value = newValue;
    CommonConstants.isPaginated = newValue;
    Get.find<ConfigService>()[ConfigKey.DEFAULT_PAGINATION_MODE] = newValue;
    _publishHeaderState();

    _scrollCurrentListToTop();
    if (newValue) {
      _recentCurrentPage = 0;
      _loadRecentPage(0);
    } else {
      _recentThreadRepository.refresh(true);
    }
  }

  /// 加载「最近」列表的分页数据。
  Future<void> _loadRecentPage(int page) async {
    if (_recentPageLoading) return;

    setState(() {
      _recentPageLoading = true;
      if (_recentFirstLoad || page == 0) {
        _recentIndicatorStatus = IndicatorStatus.fullScreenBusying;
      } else {
        _recentIndicatorStatus = IndicatorStatus.loadingMoreBusying;
      }
    });

    final bool pageChanged = page != _recentCurrentPage && !_recentFirstLoad;

    try {
      final items = await _recentThreadRepository.loadPageData(
        page,
        _recentItemsPerPage,
      );

      if (!mounted) return;

      setState(() {
        _recentPaginatedItems = items;
        _recentCurrentPage = page;
        _recentPageLoading = false;
        _recentFirstLoad = false;

        if (items.isEmpty && page == 0) {
          _recentIndicatorStatus = IndicatorStatus.empty;
        } else if (items.isEmpty) {
          _recentIndicatorStatus = IndicatorStatus.noMoreLoad;
        } else {
          _recentIndicatorStatus = IndicatorStatus.none;
        }
      });

      if (pageChanged) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollCurrentListToTop();
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _recentPageLoading = false;
        _recentFirstLoad = false;
        _recentErrorMessage = CommonUtils.parseExceptionMessage(e);
        _recentIndicatorStatus = page == 0
            ? IndicatorStatus.fullScreenError
            : IndicatorStatus.error;
      });
    }
  }

  @override
  void dispose() {
    _recentThreadRepository.dispose();
    _recentThreadsScrollController.removeListener(_updateBackToTop);
    _categoryScrollController.removeListener(_updateBackToTop);
    _recentThreadsScrollController.dispose();
    _categoryScrollController.dispose();
    _showBackToTop.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ForumPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.contentResetVersion != widget.contentResetVersion) {
      _recentThreadRepository.dispose();
      _recentThreadRepository = RecentThreadListRepository();
      _resetForContentChange();
    }
  }

  void _resetForContentChange() {
    _recentThreadRepository.clear();

    setState(() {
      _selectedRailIndex = 0;
      _categories = null;
      _error = null;
      _isLoading = true;
      _stickyAnnouncements = [];
      _isLoadingStickyAnnouncements = false;
      _sitewideAnnouncement = null;
      _sitewideAnnouncementError = null;
      _isLoadingSitewideAnnouncement = false;
      // 分页态重置（仓库已重建，旧页数据/错误全部作废）
      _recentPaginatedItems = [];
      _recentCurrentPage = 0;
      _recentFirstLoad = true;
      _recentPageLoading = false;
      _recentErrorMessage = null;
      _recentIndicatorStatus = IndicatorStatus.fullScreenBusying;
    });

    _publishHeaderState();
    refreshAll();
  }

  Future<void> _loadCategories({bool isRefresh = false}) async {
    if (!isRefresh) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }

    final result = await _forumService.getForumCategoryTree();
    if (mounted) {
      setState(() {
        _isLoading = false;
        if (result.isSuccess) {
          _categories = result.data;
          _error = null;
        } else {
          _error = result.message;
          _categories = null;
        }
      });
    }
  }

  /// 整页重载（分类树 / 最近帖子 / 置顶 + 全站公告）。
  Future<void> refreshAll() async {
    // 刷新分类列表、最近帖子列表、置顶公告（并发执行）
    final tasks = <Future<void>>[
      _loadCategories(isRefresh: true),
      if (_isPaginated.value)
        _loadRecentPage(0)
      else
        _recentThreadRepository.refresh(true),
      _loadStickyAnnouncements(isRefresh: true),
      if (CommonConstants.enableForumSitewideAnnouncement)
        _loadSitewideAnnouncement(isRefresh: true),
    ];
    await Future.wait(tasks);
  }

  Future<void> _loadStickyAnnouncements({bool isRefresh = false}) async {
    if (!mounted) return;

    if (!isRefresh) {
      setState(() {
        _isLoadingStickyAnnouncements = true;
      });
    }

    final result = await _forumService.fetchStickyAnnouncements(limit: 5);

    if (mounted) {
      setState(() {
        _isLoadingStickyAnnouncements = false;
        if (result.isSuccess && result.data != null) {
          _stickyAnnouncements = result.data!;
        }
      });
    }
  }

  Future<void> _loadSitewideAnnouncement({bool isRefresh = false}) async {
    if (!mounted) return;

    if (!isRefresh) {
      setState(() {
        _isLoadingSitewideAnnouncement = true;
        _sitewideAnnouncementError = null;
      });
    }

    final result = await _apiService.fetchSitewideAnnouncement();

    if (!mounted) return;
    setState(() {
      _isLoadingSitewideAnnouncement = false;
      if (result.isSuccess && result.data != null) {
        _sitewideAnnouncement = result.data;
        _sitewideAnnouncementError = null;
      } else {
        _sitewideAnnouncement = null;
        _sitewideAnnouncementError = result.message.isNotEmpty
            ? result.message
            : slang.t.errors.failedToFetchData;
      }
    });
  }

  /// 发帖弹窗。由社区 header 上的「＋」调用。
  void showPostDialog() {
    UserService userService = Get.find<UserService>();
    if (!userService.isAuthenticated) {
      AppService.switchGlobalDrawer();
      showAppToast(slang.t.errors.pleaseLoginFirst, type: AppToastType.warning);
      return;
    }
    showAppDialog(
      ForumPostDialog(
        onSubmit: () {
          // 刷新帖子列表
          _loadCategories(isRefresh: true);
        },
      ),
    );
  }

  /// 论坛搜索。由社区 header 上的搜索键调用。
  void openSearchDialog() {
    NaviService.navigateToSearchPage(initialSegment: SearchSegment.forum);
  }

  /// 滚过一段后出现在右下角的「回到顶部」浮钮；「最近」分页模式下抬到分页栏之上。
  Widget _buildScrollToTopFab(BuildContext context) {
    return Obx(
      () => Positioned(
        // 移动端底栏可见时与搜索圆钮中心共轴；宽屏（rail 布局）用普通右边距
        right: isFloatingBarInsetActive(context)
            ? GlassTokens.floatingActionCoAxisRight(GlassTokens.pillHeight)
            : 16,
        bottom:
            MediaQuery.paddingOf(context).bottom +
            16 +
            (_isPaginated.value && _selectedRailIndex == 0
                ? PaginationBar.barHeight
                : 0),
        // group: false —— 这里只有一枚浮钮，成组没有对象可融、只剩一层的代价
        // （见 GlassChromeLayer 最后一段）。
        child: GlassChromeLayer(
          group: false,
          child: ValueListenableBuilder<bool>(
            valueListenable: _showBackToTop,
            builder: (context, visible, _) => ScrollToTopFab(
              visible: visible && GlassPerfKnobs.fab,
              onPressed: _scrollCurrentListToTop,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    // 内容要让出的高度 = 状态栏 + 玻璃 header 行。
    // header 本身由 CommunityPage 画（同一套几何），这里只负责让位。
    final double effectivePaddingTop = statusBarHeight + appBarHeight;

    return Stack(
      fit: StackFit.expand,
      children: [
        // 内容铺满整个半边，自己用 effectivePaddingTop 让出 header
        Positioned.fill(
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.axis == Axis.vertical &&
                  notification.depth == 0) {
                final show = notification.metrics.pixels >= _backToTopOffset;
                if (_showBackToTop.value != show) _showBackToTop.value = show;
              }
              return false;
            },
            child: _buildBody(context, effectivePaddingTop),
          ),
        ),
        _buildScrollToTopFab(context),
      ],
    );
  }

  Widget _buildBody(BuildContext context, double effectivePaddingTop) {
    return LoadingContentTransition(
      isLoading: _isLoading,
      child: _buildBodyContent(context, effectivePaddingTop),
    );
  }

  Widget _buildBodyContent(BuildContext context, double effectivePaddingTop) {
    // 接收 effectivePaddingTop
    if (_isLoading) {
      return ForumSkeletonPage(paddingTop: effectivePaddingTop);
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _loadCategories,
              icon: const Icon(Icons.refresh),
              label: Text(slang.t.common.retry),
            ),
          ],
        ),
      );
    }

    if (_categories == null || _categories!.isEmpty) {
      return MyEmptyWidget(onRefresh: _loadCategories);
    }

    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth < 260) {
      // 使用顶部 Tab 来切换"最近"及各分类内容
      return RefreshIndicator(
        displacement: effectivePaddingTop, // 设置下拉指示器的偏移量
        onRefresh: refreshAll,
        child: DefaultTabController(
          key: ValueKey('forum-tabs-${widget.contentResetVersion}'),
          length: _categories!.length + 1,
          child: Column(
            children: [
              TabBar(
                isScrollable: true,
                physics: const NeverScrollableScrollPhysics(),
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                tabAlignment: TabAlignment.start,
                dividerColor: Colors.transparent,
                padding: EdgeInsets.zero,
                tabs: [
                  Tab(
                    icon: const Icon(Icons.access_time),
                    text: slang.t.forum.recent,
                  ),
                  ..._categories!.map(
                    (category) => Tab(
                      icon: Icon(_getCategoryIcon(category.name)),
                      text: category.name,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _buildRecentThreads(
                      context,
                      effectivePaddingTop,
                    ), // 传递 effectivePaddingTop
                    ..._categories!.map(
                      (category) => SingleChildScrollView(
                        padding: EdgeInsets.only(
                          top: effectivePaddingTop,
                        ), // 为 TabView 中的分类内容添加顶部边距
                        child: _buildCategorySection(
                          category,
                          true,
                        ), // 传递 isInTabView = true
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // 原有宽屏布局
    return RefreshIndicator(
      displacement: effectivePaddingTop, // 设置下拉指示器的偏移量
      onRefresh: refreshAll,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 60,
            child: SingleChildScrollView(
              // 分类栏也从玻璃 header 下方开始、底部给浮动底栏让位（内容可滚到背后）
              padding: EdgeInsets.only(
                top: effectivePaddingTop,
                bottom: MediaQuery.of(context).padding.bottom,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height,
                ),
                child: IntrinsicHeight(
                  child: NavigationRail(
                    minWidth: 56,
                    selectedIndex: _selectedRailIndex,
                    onDestinationSelected: (index) {
                      setState(() {
                        _selectedRailIndex = index;
                      });
                      // 「瀑布/分页」只作用于「最近」，切走时那枚键要挤出去
                      _publishHeaderState();
                    },
                    labelType: NavigationRailLabelType.all, // 显示图标和文本
                    destinations: [
                      NavigationRailDestination(
                        icon: const Icon(Icons.access_time),
                        selectedIcon: const Icon(Icons.access_time),
                        label: Text(
                          slang.t.forum.recent,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      // 其他分类项：生成顺序保持不变
                      ..._categories!.map((category) {
                        return NavigationRailDestination(
                          icon: Icon(_getCategoryIcon(category.name)),
                          selectedIcon: Icon(_getCategoryIcon(category.name)),
                          label: Text(
                            category.name,
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: _selectedRailIndex == 0
                  ? _buildRecentThreads(
                      context,
                      effectivePaddingTop,
                    ) // 传递 effectivePaddingTop
                  : SingleChildScrollView(
                      controller: _categoryScrollController,
                      padding: EdgeInsets.only(
                        top: effectivePaddingTop, // 为分类内容添加顶部边距
                      ),
                      child: _buildCategorySection(
                        _categories![_selectedRailIndex - 1],
                        true,
                      ), // 传递 isInTabView = true
                    ),
            ),
          ),
        ],
      ),
    );
  }

  bool get _hasSitewideSection =>
      CommonConstants.enableForumSitewideAnnouncement &&
      (_isLoadingSitewideAnnouncement ||
          _sitewideAnnouncement != null ||
          _sitewideAnnouncementError != null);

  bool get _hasStickySection =>
      _isLoadingStickyAnnouncements || _stickyAnnouncements.isNotEmpty;

  /// 「最近」列表顶部的公告区块（全站公告 + 置顶公告），瀑布流和分页两种
  /// 模式共用；没有内容时返回 null。
  Widget? _buildTopSectionsSliver(double effectivePaddingTop) {
    final bool isWideScreen = MediaQuery.of(context).size.width >= 900;
    final bool hasSitewideSection = _hasSitewideSection;
    final bool hasStickySection = _hasStickySection;
    if (!hasSitewideSection && !hasStickySection) return null;

    return SliverPadding(
      padding: EdgeInsets.only(
        top: effectivePaddingTop + 8,
        left: 8,
        right: 8,
        bottom: 12,
      ),
      sliver: SliverToBoxAdapter(
        child: isWideScreen
            ? _buildTopAnnouncementsColumn(
                hasSitewideSection: hasSitewideSection,
                hasStickySection: hasStickySection,
                stickyMaxWidth: 720,
              )
            : _buildTopAnnouncementsColumn(
                hasSitewideSection: hasSitewideSection,
                hasStickySection: hasStickySection,
              ),
      ),
    );
  }

  static const SliverWaterfallFlowDelegateWithMaxCrossAxisExtent
  _recentWaterfallDelegate = SliverWaterfallFlowDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 300,
    crossAxisSpacing: 5,
    mainAxisSpacing: 5,
  );

  Widget _buildRecentThreadItem(ForumThreadModel thread) {
    return ThreadListItemWidget(
      thread: thread,
      categoryId: thread.section,
      onTap: () => NaviService.navigateToForumThreadDetailPage(
        thread.section,
        thread.id,
        initialThread: thread,
      ),
    );
  }

  Widget _buildRecentThreads(BuildContext context, double effectivePaddingTop) {
    return Obx(
      () => _isPaginated.value
          ? _buildRecentPaginated(context, effectivePaddingTop)
          : _buildRecentWaterfall(context, effectivePaddingTop),
    );
  }

  /// 瀑布流模式的「最近」列表。
  Widget _buildRecentWaterfall(
    BuildContext context,
    double effectivePaddingTop,
  ) {
    final topSliver = _buildTopSectionsSliver(effectivePaddingTop);

    return LoadingMoreCustomScrollView(
      controller: _recentThreadsScrollController,
      slivers: <Widget>[
        ?topSliver,
        LoadingMoreSliverList<ForumThreadModel>(
          SliverListConfig<ForumThreadModel>(
            extendedListDelegate: _recentWaterfallDelegate,
            itemBuilder: (context, thread, index) =>
                _buildRecentThreadItem(thread),
            sourceList: _recentThreadRepository,
            padding: EdgeInsets.only(
              top: topSliver != null ? 0 : effectivePaddingTop, // 顶部由置顶区域占位
              bottom: MediaQuery.of(context).padding.bottom, // 添加底部安全区域边距
              left: 8, // 统一左右边距
              right: 8,
            ),
            indicatorBuilder: (context, status) {
              // 判断是否为全屏状态
              final bool isFullScreenIndicator =
                  status == IndicatorStatus.fullScreenBusying ||
                  status == IndicatorStatus.fullScreenError ||
                  status == IndicatorStatus.empty;
              return buildIndicator(
                context,
                status,
                () => _recentThreadRepository.errorRefresh(),
                emptyIcon: Icons.forum_outlined,
                // 传递 paddingTop 给指示器构建函数
                paddingTop: isFullScreenIndicator ? effectivePaddingTop : 0,
              );
            },
          ),
        ),
      ],
    );
  }

  /// 分页模式的「最近」列表：公告区块 + 瀑布网格 + 底部分页栏。
  Widget _buildRecentPaginated(
    BuildContext context,
    double effectivePaddingTop,
  ) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    // 46 = 分页栏内容高度；再加悬浮模式上方的透明渐入区
    final paginationBarHeight = 46 + PaginationBar.fadeAboveExtent;
    final topSliver = _buildTopSectionsSliver(effectivePaddingTop);

    final bool isFullScreenStatus =
        _recentIndicatorStatus == IndicatorStatus.fullScreenBusying ||
        _recentIndicatorStatus == IndicatorStatus.fullScreenError ||
        (_recentIndicatorStatus == IndicatorStatus.empty &&
            _recentPaginatedItems.isEmpty);

    return Stack(
      children: [
        RefreshIndicator(
          // 下拉指示器从玻璃 header 下方弹出
          displacement: effectivePaddingTop,
          onRefresh: refreshAll,
          child: CustomScrollView(
            controller: _recentThreadsScrollController,
            physics: const ClampingScrollPhysics(),
            slivers: [
              topSliver ??
                  SliverToBoxAdapter(
                    child: SizedBox(height: effectivePaddingTop + 8),
                  ),
              if (isFullScreenStatus)
                buildIndicator(
                      context,
                      _recentIndicatorStatus,
                      () => _loadRecentPage(_recentCurrentPage),
                      emptyIcon: Icons.forum_outlined,
                      paddingTop: 0,
                      errorMessage: _recentErrorMessage,
                    ) ??
                    const SliverToBoxAdapter(child: SizedBox.shrink())
              else
                SliverPadding(
                  padding: EdgeInsets.only(
                    left: 8,
                    right: 8,
                    bottom: paginationBarHeight + bottomPadding + 4.0,
                  ),
                  sliver: SliverWaterfallFlow(
                    gridDelegate: _recentWaterfallDelegate,
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          _buildRecentThreadItem(_recentPaginatedItems[index]),
                      childCount: _recentPaginatedItems.length,
                    ),
                  ),
                ),
            ],
          ),
        ),

        // 分页控制栏
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: PaginationBar(
            currentPage: _recentCurrentPage,
            totalPages: _recentTotalPages,
            totalItems: _recentTotalItems,
            isLoading: _recentPageLoading,
            onPageChanged: _loadRecentPage,
            useBlurEffect: true,
            paddingBottom: bottomPadding,
            showBottomPadding: true,
          ),
        ),
      ],
    );
  }

  Widget _buildTopAnnouncementsColumn({
    required bool hasSitewideSection,
    required bool hasStickySection,
    double? stickyMaxWidth,
  }) {
    final children = <Widget>[];
    if (hasSitewideSection) {
      children.add(_buildSitewideAnnouncementCard());
    }
    if (hasStickySection) {
      if (children.isNotEmpty) {
        children.add(const SizedBox(height: 8));
      }
      final sticky = _buildStickyAnnouncementsCard();
      children.add(
        stickyMaxWidth == null
            ? sticky
            : Align(
                alignment: Alignment.topLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: stickyMaxWidth),
                  child: sticky,
                ),
              ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }

  Widget _buildStickyAnnouncementsCard() {
    if (_isLoadingStickyAnnouncements && _stickyAnnouncements.isEmpty) {
      return _buildStickyAnnouncementsSkeleton();
    }
    if (_stickyAnnouncements.isEmpty) {
      return const SizedBox.shrink();
    }
    return _buildStickyAnnouncementsSection();
  }

  /// 全站公告：收成一行——左边缩略图（正文第一张图），中间标题 + 一行摘要，
  /// 点整行在弹窗里看全文。正文整段铺在论坛首页会把帖子挤到屏幕外。
  Widget _buildSitewideAnnouncementCard() {
    final t = slang.Translations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    if (_isLoadingSitewideAnnouncement) {
      return _buildSitewideAnnouncementSkeleton();
    }

    if (_sitewideAnnouncementError != null) {
      return _buildSitewideAnnouncementErrorCard(
        title: t.forum.sitewide.title,
        message: _sitewideAnnouncementError!,
      );
    }

    final page = _sitewideAnnouncement;
    if (page == null) {
      return const SizedBox.shrink();
    }

    final languageCode = slang.LocaleSettings.currentLocale.languageCode;
    final body = page.localizedBody(languageCode);
    final digest = _AnnouncementDigest.parse(body);
    final title = digest.title ?? t.forum.sitewide.title;
    final compact = MediaQuery.sizeOf(context).width < 600;
    final thumbSize = compact ? const Size(80, 45) : const Size(112, 63);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showSitewideAnnouncementDialog(body: body),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 14, 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(compact ? 6 : 8),
                child: SizedBox.fromSize(
                  size: thumbSize,
                  child: ColoredBox(
                    color: colorScheme.surfaceContainerHigh,
                    child: digest.imageUrl == null
                        ? Icon(
                            Icons.campaign_rounded,
                            color: colorScheme.primary,
                            size: 22,
                          )
                        : CachedNetworkImage(
                            imageUrl: digest.imageUrl!,
                            fit: BoxFit.cover,
                            memCacheWidth:
                                (thumbSize.width *
                                        MediaQuery.devicePixelRatioOf(context))
                                    .round(),
                            errorWidget: (_, _, _) => Icon(
                              Icons.campaign_rounded,
                              color: colorScheme.primary,
                              size: 22,
                            ),
                          ),
                  ),
                ),
              ),
              SizedBox(width: compact ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        if (page.sensitive) ...[
                          _buildForumLabelChip(
                            text: t.common.sensitive,
                            foregroundColor: colorScheme.error,
                            backgroundColor: colorScheme.error.withValues(
                              alpha: 0.12,
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              height: 20 / 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.1,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (digest.summary.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        digest.summary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          height: 20 / 13,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // 只是「点这一行能展开」的提示，点击由整行接
              compact
                  ? Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: colorScheme.primary),
                      ),
                      child: Icon(
                        Icons.open_in_full_rounded,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                    )
                  : Container(
                      height: 32,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: colorScheme.primary),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            t.forum.sitewide.readMore,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.open_in_full_rounded,
                            size: 15,
                            color: colorScheme.primary,
                          ),
                        ],
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSitewideAnnouncementDialog({required String body}) {
    showAppDialogBuilder<void>(
      context: context,
      useRootNavigator: false,
      builder: (_) => _SitewideAnnouncementDialog(body: body),
    );
  }

  Widget _buildSitewideAnnouncementErrorCard({
    required String title,
    required String message,
  }) {
    final t = slang.Translations.of(context);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.campaign, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton.icon(
              onPressed: _loadSitewideAnnouncement,
              icon: const Icon(Icons.refresh),
              label: Text(t.common.retry),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSitewideAnnouncementSkeleton() {
    final baseColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlightColor = Theme.of(context).colorScheme.surface;
    final compact = MediaQuery.sizeOf(context).width < 600;
    Widget bar(double? width, double height) => Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
    );

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 10, 14, 10),
        child: Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Row(
            children: [
              bar(compact ? 80 : 112, compact ? 45 : 63),
              SizedBox(width: compact ? 12 : 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bar(180, 14),
                    const SizedBox(height: 10),
                    bar(double.infinity, 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStickyAnnouncementsSkeleton() {
    final t = slang.Translations.of(context);
    final baseColor = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlightColor = Theme.of(context).colorScheme.surface;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    height: 18,
                    width: 140,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    t.forum.leafNames.announcements,
                    style: const TextStyle(color: Colors.transparent),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                height: 12,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 12,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 12,
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySection(
    ForumCategoryTreeModel category,
    bool isInTabView,
  ) {
    // 接收 isInTabView
    final bool isWideScreen = MediaQuery.of(context).size.width > 900;
    final bool isNarrowScreen = MediaQuery.of(context).size.width < 260;
    final colorScheme = Theme.of(context).colorScheme;
    final accentColor = _getCategoryAccentColor(category.name);
    // 移除外部 Padding，因为父级 SingleChildScrollView 或 TabBarView 已处理顶部边距
    return Card(
      elevation: 0,
      margin: isNarrowScreen
          ? EdgeInsets
                .zero // 窄屏模式下不需要边距
          : const EdgeInsets.only(bottom: 16.0, left: _pageSidePadding),
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 分类标题栏
          Container(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.55,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(_cardRadius),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 18,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                const SizedBox(width: 10),
                Icon(
                  _getCategoryIcon(category.name),
                  size: 20,
                  color: accentColor,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // 子分类列表
          if (isWideScreen) _buildWideSubCategoryHeaderRow(context),
          ..._buildSeparatedChildren<ForumCategoryModel>(
            items: category.children,
            itemBuilder: (subCategory, index) {
              return _buildSubCategoryTile(
                subCategory,
                context,
                isNarrowScreen && isInTabView,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildWideSubCategoryHeaderRow(BuildContext context) {
    final t = slang.Translations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = TextStyle(
      fontSize: 12.5,
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurfaceVariant,
      height: 1.2,
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(t.forum.category, style: textStyle)),
          Expanded(
            flex: 1,
            child: Text(
              t.forum.threads,
              style: textStyle,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              t.forum.posts,
              style: textStyle,
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(flex: 3, child: Text(t.forum.lastReply, style: textStyle)),
        ],
      ),
    );
  }

  Widget _buildSubCategoryTile(
    ForumCategoryModel subCategory,
    BuildContext context,
    bool isNarrowTabLayout,
  ) {
    // 接收 isNarrowTabLayout
    final bool isWideScreen = MediaQuery.of(context).size.width > 900;
    // final bool isNarrowTabLayout = MediaQuery.of(context).size.width < 260; // 使用传入的参数

    if (isWideScreen) {
      final colorScheme = Theme.of(context).colorScheme;
      final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        height: 1.22,
      );
      final descriptionStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
        fontSize: 12,
        color: colorScheme.onSurfaceVariant,
        height: 1.2,
      );
      final statStyle = Theme.of(context).textTheme.titleSmall?.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: colorScheme.onSurfaceVariant,
        height: 1.2,
      );

      final lastThread = subCategory.lastThread;
      final Widget lastReplyWidget;
      if (lastThread != null && lastThread.lastPost != null) {
        final thread = lastThread;
        final lastPost = thread.lastPost!;
        lastReplyWidget = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => NaviService.navigateToAuthorProfilePage(
                lastPost.user.username,
                initialUser: lastPost.user,
              ),
              child: AvatarWidget(user: lastPost.user, size: 28),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (thread.sticky)
                        Padding(
                          padding: const EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.push_pin_rounded,
                            size: 14,
                            color: colorScheme.primary,
                          ),
                        ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () =>
                              NaviService.navigateToForumThreadDetailPage(
                                subCategory.id,
                                thread.id,
                                initialThread: thread,
                              ),
                          child: Text(
                            thread.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _buildForumMetaChip(
                        icon: Icons.schedule_rounded,
                        text: CommonUtils.formatFriendlyTimestamp(
                          thread.updatedAt,
                        ),
                      ),
                      _buildForumMetaChip(
                        icon: Icons.visibility_rounded,
                        text: CommonUtils.formatFriendlyNumber(thread.numViews),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      } else {
        lastReplyWidget = Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Text(
            slang.t.common.tmpNoReplies,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: descriptionStyle,
          ),
        );
      }

      return InkWell(
        onTap: () => NaviService.navigateToForumThreadListPage(subCategory.id),
        hoverColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.22),
        highlightColor: colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.18,
        ),
        splashColor: colorScheme.primary.withValues(alpha: 0.08),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      subCategory.locked
                          ? Icons.lock_rounded
                          : _getSubCategoryIcon(subCategory.id),
                      size: 18,
                      color: subCategory.locked
                          ? colorScheme.error
                          : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            subCategory.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: titleStyle,
                          ),
                          if (subCategory.description.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              subCategory.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: descriptionStyle,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    CommonUtils.formatFriendlyNumber(subCategory.numThreads),
                    style: statStyle,
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    CommonUtils.formatFriendlyNumber(subCategory.numPosts),
                    style: statStyle,
                  ),
                ),
              ),
              Expanded(flex: 3, child: lastReplyWidget),
            ],
          ),
        ),
      );
    }

    // 窄屏布局
    final colorScheme = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      fontSize: 15,
      fontWeight: FontWeight.w700,
      height: 1.22,
    );
    final descriptionStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      fontSize: 12,
      color: colorScheme.onSurfaceVariant,
      height: 1.2,
    );

    return InkWell(
      onTap: () => NaviService.navigateToForumThreadListPage(subCategory.id),
      hoverColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.22),
      highlightColor: colorScheme.surfaceContainerHighest.withValues(
        alpha: 0.18,
      ),
      splashColor: colorScheme.primary.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    subCategory.locked
                        ? Icons.lock_rounded
                        : _getSubCategoryIcon(subCategory.id),
                    size: 20,
                    color: subCategory.locked
                        ? colorScheme.error
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        subCategory.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: titleStyle,
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          _buildForumMetaChip(
                            icon: Icons.forum_outlined,
                            text: CommonUtils.formatFriendlyNumber(
                              subCategory.numThreads,
                            ),
                          ),
                          if (!isNarrowTabLayout)
                            _buildForumMetaChip(
                              icon: Icons.chat_bubble_outline_rounded,
                              text: CommonUtils.formatFriendlyNumber(
                                subCategory.numPosts,
                              ),
                            ),
                        ],
                      ),
                      if (subCategory.description.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          subCategory.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: descriptionStyle,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (subCategory.lastThread != null) ...[
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AvatarWidget(
                    user: subCategory.lastThread!.lastPost?.user,
                    size: 28,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            NaviService.navigateToForumThreadDetailPage(
                              subCategory.id,
                              subCategory.lastThread!.id,
                              initialThread: subCategory.lastThread,
                            );
                          },
                          child: Text(
                            subCategory.lastThread!.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            _buildForumMetaChip(
                              icon: Icons.schedule_rounded,
                              text: CommonUtils.formatFriendlyTimestamp(
                                subCategory.lastThread!.updatedAt,
                              ),
                            ),
                            _buildForumMetaChip(
                              icon: Icons.visibility_rounded,
                              text: CommonUtils.formatFriendlyNumber(
                                subCategory.lastThread!.numViews,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    final t = slang.Translations.of(context);
    if (categoryName == t.forum.groups.administration) {
      return Icons.admin_panel_settings;
    } else if (categoryName == t.forum.groups.global) {
      return Icons.public; // 全球使用 public 图标
    } else if (categoryName == t.forum.groups.chinese) {
      return Icons.chat; // 中文使用 chat 图标
    } else if (categoryName == t.forum.groups.japanese) {
      return Icons.translate; // 日文使用 translate 图标
    } else {
      return Icons.forum;
    }
  }

  Color _getCategoryAccentColor(String categoryName) {
    final t = slang.Translations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    if (categoryName == t.forum.groups.chinese) {
      return colorScheme.secondary;
    }
    if (categoryName == t.forum.groups.japanese) {
      return colorScheme.tertiary;
    }
    if (categoryName == t.forum.groups.global) {
      return colorScheme.primary;
    }
    return colorScheme.primary;
  }

  IconData _getSubCategoryIcon(String id) {
    switch (id) {
      case 'announcements':
        return Icons.campaign;
      case 'feedback':
        return Icons.feedback;
      case 'support':
      case 'support-zh':
      case 'support-ja':
        return Icons.help;
      case 'general':
      case 'general-zh':
      case 'general-ja':
        return Icons.forum;
      case 'guides':
        return Icons.menu_book;
      case 'questions':
      case 'questions-zh':
      case 'questions-ja':
        return Icons.question_answer;
      case 'requests':
      case 'requests-zh':
      case 'requests-ja':
        return Icons.record_voice_over;
      case 'sharing':
        return Icons.share;
      case 'korean':
        return Icons.translate;
      case 'other':
        return Icons.more_horiz;
      default:
        return Icons.forum;
    }
  }

  List<Widget> _buildSeparatedChildren<T>({
    required List<T> items,
    required Widget Function(T item, int index) itemBuilder,
    Widget separator = const Divider(height: 1),
  }) {
    if (items.isEmpty) {
      return const [];
    }

    return [
      for (int index = 0; index < items.length; index++) ...[
        itemBuilder(items[index], index),
        if (index < items.length - 1) separator,
      ],
    ];
  }

  Widget _buildStickyAnnouncementsSection() {
    final t = slang.Translations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: _forumCardShape(context),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
            child: Row(
              children: [
                Icon(
                  Icons.campaign_rounded,
                  color: colorScheme.primary,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.forum.leafNames.announcements,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                Icon(
                  Icons.push_pin_rounded,
                  color: colorScheme.primary,
                  size: 18,
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ..._buildSeparatedChildren<ForumThreadModel>(
            items: _stickyAnnouncements,
            itemBuilder: (announcement, index) {
              return InkWell(
                onTap: () {
                  NaviService.navigateToForumThreadDetailPage(
                    announcement.section,
                    announcement.id,
                    initialThread: announcement,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 11.0,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              announcement.title,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: colorScheme.onSurface,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                _buildForumMetaChip(
                                  icon: Icons.visibility_rounded,
                                  text: CommonUtils.formatFriendlyNumber(
                                    announcement.numViews,
                                  ),
                                ),
                                _buildForumMetaChip(
                                  icon: Icons.chat_bubble_outline_rounded,
                                  text: CommonUtils.formatFriendlyNumber(
                                    announcement.numPosts,
                                  ),
                                ),
                                _buildForumMetaChip(
                                  icon: Icons.schedule_rounded,
                                  text: CommonUtils.formatFriendlyTimestamp(
                                    announcement.updatedAt,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_right_rounded,
                        color: colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.55,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

/// 从公告 markdown 里取出一行卡片要用的三样：第一张图、标题、摘要。
class _AnnouncementDigest {
  const _AnnouncementDigest({this.imageUrl, this.title, this.summary = ''});

  final String? imageUrl;
  final String? title;
  final String summary;

  static final RegExp _mdImage = RegExp(r'!\[[^\]]*\]\(\s*<?([^)\s>]+)');
  static final RegExp _htmlImage = RegExp(
    r"""<img[^>]*\ssrc=["']([^"']+)["']""",
    caseSensitive: false,
  );
  static final RegExp _heading = RegExp(r'^\s{0,3}#{1,6}\s+(.*?)\s*#*\s*$');

  static _AnnouncementDigest parse(String body) {
    final imageUrl =
        _mdImage.firstMatch(body)?.group(1) ??
        _htmlImage.firstMatch(body)?.group(1);
    final titles = <String>[];
    final paras = <String>[];
    for (final raw in body.split('\n')) {
      final heading = _heading.firstMatch(raw);
      final text = _plain(heading?.group(1) ?? raw);
      if (text.isEmpty) continue;
      (heading != null ? titles : paras).add(text);
    }
    final String? title = titles.isNotEmpty
        ? titles.first
        : (paras.isNotEmpty ? paras.first : null);
    final rest = titles.isNotEmpty ? paras : paras.skip(1);
    return _AnnouncementDigest(
      imageUrl: imageUrl,
      title: title,
      summary: rest.join('  '),
    );
  }

  /// 去掉 markdown / html 记号，只留读得出来的字。
  static String _plain(String line) => line
      .replaceAll(RegExp(r'!\[[^\]]*\]\([^)]*\)'), '')
      .replaceAll(RegExp(r'\[([^\]]*)\]\([^)]*\)'), r'$1')
      .replaceAll(RegExp(r'<[^>]+>'), '')
      .replaceAll(RegExp(r'^\s*(?:>+|[-*+]\s|\d+\.\s|-{3,}|\*{3,}|_{3,})'), '')
      .replaceAll(RegExp(r'[*_`~]{1,3}'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

/// 全站公告全文弹窗：标题栏里有翻译（图标 + 语言选择）与「显示原始文本」开关。
///
/// 译文原地替换正文、可切回原文——这由 [CustomMarkdownBody] 统一处理，
/// 这里只负责发起翻译。
class _SitewideAnnouncementDialog extends StatefulWidget {
  const _SitewideAnnouncementDialog({required this.body});

  final String body;

  @override
  State<_SitewideAnnouncementDialog> createState() =>
      _SitewideAnnouncementDialogState();
}

class _SitewideAnnouncementDialogState
    extends State<_SitewideAnnouncementDialog> {
  final ConfigService _configService = Get.find();
  final MarkdownTranslationController _translation =
      MarkdownTranslationController();
  late bool _showOriginal =
      _configService[ConfigKey.SHOW_UNPROCESSED_MARKDOWN_TEXT_KEY];
  bool _hasProcessed = false;

  @override
  void dispose() {
    _translation.dispose();
    super.dispose();
  }

  void _translate() =>
      _translation.translate(widget.body, originalText: widget.body);

  Widget _buildTranslateControls(ColorScheme cs) {
    return TranslationPill(
      controller: _translation,
      onTranslate: _translate,
      height: 32,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760, maxHeight: 720),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  Icon(Icons.campaign, color: cs.primary, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      slang.t.forum.sitewide.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  MarkdownOriginalTextToggle(
                    style: MarkdownToggleStyle.glass,
                    visible: _hasProcessed,
                    showOriginal: _showOriginal,
                    padding: const EdgeInsets.only(right: 6),
                    onChanged: (v) => setState(() => _showOriginal = v),
                  ),
                  _buildTranslateControls(cs),
                  const SizedBox(width: 6),
                  GlassIconButton(
                    standalone: true,
                    icon: const Icon(Icons.close),
                    tooltip: slang.t.common.close,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: CustomMarkdownBody(
                  data: widget.body,
                  originalData: widget.body,
                  translationController: _translation,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  maxImageHeight: 420,
                  initialShowUnprocessedText: _showOriginal,
                  onProcessedContentChanged: (v) {
                    if (_hasProcessed == v) return;
                    setState(() => _hasProcessed = v);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
