import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/models/image.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/media_state_overrides.dart';
import 'package:i_iwara/app/ui/pages/popular_media_list/widgets/media_like_override_utils.dart';
import 'package:i_iwara/app/ui/pages/video_detail/services/video_detail_prefetcher.dart';
import 'package:i_iwara/app/ui/widgets/media_preview_dialog.dart';

/// 媒体卡片 / 列表行共用的那套「本地点赞覆盖 + 预览弹窗」状态。
///
/// 视频卡片、视频行、图库卡片、图库行原先各抄了一份一模一样的样板：三个字段、
/// 两个 getter、一个 `didUpdateWidget` 清覆盖、一个带忙碌态的开菜单方法。
/// 全部收到这里，卡片只需要用几个 getter 说清楚「我承载的是哪一条」。
///
/// # 为什么要有本地覆盖
///
/// 列表项的数据来自上游列表，点赞之后列表不一定会重建，`video.liked` /
/// `imageModel.liked` 会停在旧值上。所以卡片自己记一份覆盖，显示的时候优先用它；
/// 等上游真的换了数据（换了另一条，或者同一条的点赞态/赞数变了），再把覆盖清掉
/// 让位给新数据。
///
/// # 长按 / 右键 → 预览弹窗
///
/// 三点钮那只操作菜单由 `MediaActionMenuButton` 自己管（它贴着自己弹），卡片这
/// 一侧只负责预览：[openPreview] 出弹窗，[previewHeroEnabled] / [previewHeroTag]
/// / [previewHeroRadius] / [previewHeroBoxIsAllCover] 供卡片把**整只自己**挂进
/// Hero。分工与理由见 `media_preview_dialog.dart` 文件头。
mixin MediaCardActionState<T extends StatefulWidget> on State<T> {
  /// 这张卡片承载的视频。与 [actionGallery] 二选一。
  Video? get actionVideo => null;

  /// 这张卡片承载的图库。与 [actionVideo] 二选一。
  ImageModel? get actionGallery => null;

  /// 用于判断「换了另一条」的 id。
  String get actionMediaId;

  /// 数据源里的点赞态（不含本地覆盖）。
  bool get baseLiked;

  /// 数据源里的赞数（不含本地覆盖）。
  int get baseLikeCount;

  /// 打开这条媒体的详情页。
  ///
  /// 预览弹窗里那枚「打开」走它。做成抽象成员而不是可选回调：四张卡片本来就
  /// 各有一份（参数完全不同——图库要带封面/张数，视频要带回灌点赞的 extData），
  /// 声明在这儿之后，新加的卡片漏接会直接编译不过。
  Future<void> openMediaDetail();

  /// 打开这条媒体的详情页，并**直接开到 [fileId] 那张大图**（图库专用）。
  ///
  /// [gallery] 是预览弹窗为了摆出整本图已经拉到手的那份**完整详情**——交过去，
  /// 详情页就不用再走一次网络（见 `NaviService.navigateToGalleryDetailPage`）。
  ///
  /// 默认退回 [openMediaDetail]：视频那两张卡片压根不会被调到，图库那两张覆盖它。
  Future<void> openGalleryImage(ImageModel gallery, String fileId) =>
      openMediaDetail();

  bool? _likedOverride;
  int? _likeCountOverride;

  /// 预览弹窗正开着（含出入场与 Hero 回飞）。
  ///
  /// 兼作重入闸门。它**驱动视觉**（Hero 挂不挂），所以改它要 setState。
  bool _previewOpen = false;

  // 上一次见到的数据源取值。didUpdateWidget 里拿它跟当前值比，判断上游是不是
  // 真的换了数据——比对着 oldWidget 读字段等价，但不用每个卡片各写一遍。
  late String _lastMediaId;
  late bool _lastBaseLiked;
  late int _lastBaseLikeCount;

  /// 这张卡片在全局覆盖表里的类别；既不是视频也不是图库（帖子等）就没有。
  MediaStateKind? get _overrideKind => actionVideo != null
      ? MediaStateKind.video
      : actionGallery != null
      ? MediaStateKind.image
      : null;

  /// 本次运行里在任何地方改过的点赞态（见 [MediaStateOverrides]）。
  ///
  /// ⛔ 卡片自己那份 [_likedOverride] 只活在这只 State 里：列表不保活，卡片滑出
  /// 屏幕再滑回来就重建、覆盖跟着丢。全局这份不随卡片走，重建后照样读得到。
  bool? get _globalLiked {
    final kind = _overrideKind;
    if (kind == null) return null;
    return MediaStateOverrides.instance.likedOf(kind, actionMediaId);
  }

  /// 显示用的点赞态：卡片自己的覆盖 → 全局覆盖 → 数据源。
  bool get effectiveLiked => _likedOverride ?? _globalLiked ?? baseLiked;

  /// 显示用的赞数：卡片自己的覆盖优先；否则按全局点赞态把数据源的赞数挪一格。
  int get effectiveLikeCount {
    final local = _likeCountOverride;
    if (local != null) return local;
    final global = _globalLiked;
    if (global == null) return baseLikeCount;
    return MediaStateOverrides.adjustLikeCount(
      baseCount: baseLikeCount,
      baseLiked: baseLiked,
      liked: global,
    );
  }

  @override
  void initState() {
    super.initState();
    _snapshotSource();
    _seenGlobalLiked = _globalLiked;
    MediaStateOverrides.instance.likeRevision.addListener(_onGlobalLikeChanged);
  }

  /// 上一次看到的全局点赞态。拿它判断「这一条」在全局表里是不是真变了——
  /// 不能拿 [effectiveLiked] 比：它读的已经是变过之后的全局值。
  bool? _seenGlobalLiked;

  /// 全局点赞表变了：只有这张卡片那一条的点赞态真变了才重画。
  ///
  /// 变了就丢掉卡片自己那份覆盖，以全局为准——别处（详情页、另一个 tab 里的
  /// 同一条）后点的那一下才是最新的。
  void _onGlobalLikeChanged() {
    if (!mounted) return;
    final global = _globalLiked;
    if (global == _seenGlobalLiked) return;
    _seenGlobalLiked = global;
    setState(() {
      _likedOverride = null;
      _likeCountOverride = null;
    });
  }

  @override
  void didUpdateWidget(covariant T oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (shouldResetLikeOverride(
      oldId: _lastMediaId,
      newId: actionMediaId,
      oldLiked: _lastBaseLiked,
      newLiked: baseLiked,
      oldLikeCount: _lastBaseLikeCount,
      newLikeCount: baseLikeCount,
    )) {
      _likedOverride = null;
      _likeCountOverride = null;
    }
    _snapshotSource();
    _seenGlobalLiked = _globalLiked;
  }

  void _snapshotSource() {
    _lastMediaId = actionMediaId;
    _lastBaseLiked = baseLiked;
    _lastBaseLikeCount = baseLikeCount;
  }

  /// 这张卡片的缩略图此刻要不要参与 Hero 飞行。
  ///
  /// ⛔ **必须靠它把 Hero 关掉**，不能常驻：同一条媒体在一个路由里出现两次并
  /// 非不可能（详情页的相关推荐 + 侧边「接着看」抽屉），而重复的 Hero tag 在
  /// debug 下直接炸断言。同一时刻只可能有一张卡片开着预览，只让它挂 Hero，
  /// 重复从此不可能发生；顺带也省掉列表里几十个常驻 Hero 的开销。
  bool get previewHeroEnabled => _previewOpen;

  /// 卡片那侧 Hero 的 key。预览弹窗**没回飞**就关掉时（点「打开」进详情页这类）
  /// 换一个，让 Hero 整只重建。
  ///
  /// ⛔ 不换的话卡片会一直是空白：push 那段飞行落地时起点 Hero 继续顶着占位
  /// （Offstage + 不接点按），本该由回飞落地撤掉；不回飞就没人撤，直到卡片滚出
  /// 屏幕被回收（issue #125）。那时卡片正被新页盖着，重建用户看不见。
  Key get previewHeroKey => ValueKey<int>(_previewHeroGeneration);
  int _previewHeroGeneration = 0;

  /// 卡片 ↔ 弹窗面板的 Hero 标签。
  String get previewHeroTag =>
      mediaPreviewHeroTag(video: actionVideo, gallery: actionGallery);

  /// Hero 起点那只盒子的圆角。飞行途中从它过渡到面板的圆角。
  ///
  /// 默认是列表行缩略图那一档；卡片整只起飞，要盖成卡片自己的圆角。
  double get previewHeroRadius => 8;

  /// Hero 起点那只盒子里**整只都是封面**吗。
  ///
  /// - **列表行**：真。行本身是页面背景上透明的一条，没有轮廓可以形变，所以
  ///   起飞的只有缩略图本身。
  /// - **卡片**：假。整张卡（封面 + 标题 + 作者行）一起飞，封面只占顶上那条
  ///   16:9——飞行途中画的那份要照着这个摆，否则起飞第一帧就和卡片对不上。
  bool get previewHeroBoxIsAllCover => true;

  /// 鼠标停在卡片上多久才预取。滚轮滚动时卡片从光标下一张张扫过，每张只停
  /// 一两百毫秒，不该每张都发请求；真停下来看的那张才值得。
  static const Duration _hoverPrefetchDwell = Duration(milliseconds: 350);

  Timer? _hoverPrefetchTimer;

  /// 预取这条视频的详情 + 视频源，点进去直接命中缓存（不是视频卡片就什么都不做）。
  /// 见 [VideoDetailPrefetcher]。
  void prefetchVideoDetail() {
    final video = actionVideo;
    if (!mounted || video == null || video.id.isEmpty) return;
    VideoDetailPrefetcher.instance.prefetch(video.id);
  }

  /// 卡片的 `MouseRegion` 进出时调：停够 [_hoverPrefetchDwell] 才预取。
  /// 触屏不会触发 hover，这条只在有鼠标的设备上起作用。
  void onCardHoverChanged(bool hovering) {
    _hoverPrefetchTimer?.cancel();
    _hoverPrefetchTimer = null;
    if (!hovering || actionVideo == null) return;
    _hoverPrefetchTimer = Timer(_hoverPrefetchDwell, prefetchVideoDetail);
  }

  // ⛔ 不在按下（onTapDown）时预取：桌面上按下与抬手只差几十毫秒、手机上也只
  // 早 0.1 s，却会让「用户真点进来」的那次详情请求变成后台请求（不重试、不过
  // 盾），出错时错误页要晚一整跳；详情页还会走缓存分支。Opus 审查 2026-11-21。

  @override
  void dispose() {
    _hoverPrefetchTimer?.cancel();
    MediaStateOverrides.instance.likeRevision.removeListener(
      _onGlobalLikeChanged,
    );
    super.dispose();
  }

  /// 打开预览弹窗（长按 / 右键 / 操作菜单里的「预览」共用）。
  ///
  /// 视频卡片顺带预取：看预览的这几秒，正好把进详情页那两跳等掉。
  Future<void> openPreview() async {
    if (!mounted || _previewOpen) return;
    prefetchVideoDetail();
    // 先让卡片带着 Hero 重建一帧：Hero 飞行是在 push 之后的 post-frame 里才去
    // 收集两侧 Hero 的，那时这一帧已经建完，正好收得到。
    setState(() => _previewOpen = true);
    bool closedWithoutFlightBack = false;
    try {
      closedWithoutFlightBack = await showMediaPreviewDialog(
        context: context,
        video: actionVideo,
        gallery: actionGallery,
        likedOverride: effectiveLiked,
        likeCountOverride: effectiveLikeCount,
        onLikeChanged: applyLikeToggle,
        onOpenDetail: openMediaDetail,
        onOpenGalleryImage: actionGallery == null ? null : openGalleryImage,
        heroSourceRadius: previewHeroRadius,
        heroSourceIsAllCover: previewHeroBoxIsAllCover,
      );
    } finally {
      // 等的是路由**销毁**（见 showMediaPreviewDialog），所以回飞已经落地，
      // 这时候摘 Hero 不会把飞到一半的封面掐掉。
      if (mounted) {
        setState(() {
          _previewOpen = false;
          if (closedWithoutFlightBack) _previewHeroGeneration++;
        });
      }
    }
  }

  /// 菜单里点赞/取消点赞之后，把卡片自己那份显示态跟上（卡片不一定重建）。
  void applyLikeToggle(bool liked) {
    // 预取回来的详情里那份点赞态作废：详情页别拿它当新鲜数据直接显示。
    final videoId = actionVideo?.id;
    if (videoId != null) VideoDetailPrefetcher.instance.markStale(videoId);
    if (!mounted) return;
    // 接口方法成功时已经写了全局覆盖表、[_onGlobalLikeChanged] 可能已经把赞数
    // 挪过一格；点赞态已经是 [liked] 就别再挪，否则一次点赞加两。
    final count = effectiveLiked == liked
        ? effectiveLikeCount
        : effectiveLikeCount + (liked ? 1 : -1);
    setState(() {
      _likedOverride = liked;
      _likeCountOverride = count < 0 ? 0 : count;
    });
  }

  /// 从详情页回来时，把详情页写回 extData 的点赞态补到卡片上。
  ///
  /// 自己查一次 `mounted`：今天三个调用点都是在 await 之后先查过才进来的，但这是
  /// 个公开方法，下一个人在 `await Navigator.push(...)` 后直接调它是很自然的写法。
  void applyLikePatchFromExtData(Map<String, dynamic>? extData) {
    if (!mounted) return;
    if (extData == null) return;
    final liked = extData[NaviService.mediaLikePatchLikedKey];
    final likeCount = extData[NaviService.mediaLikePatchCountKey];
    if (liked is! bool || likeCount is! num) return;

    final normalizedLikeCount = likeCount.toInt() < 0 ? 0 : likeCount.toInt();
    if (effectiveLiked == liked && effectiveLikeCount == normalizedLikeCount) {
      return;
    }
    setState(() {
      _likedOverride = liked;
      _likeCountOverride = normalizedLikeCount;
    });
  }
}
