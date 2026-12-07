import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';

import 'package:dio/dio.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart'
    show ExtendedNestedScrollViewState;
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/frame_interp/frame_interp_service.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/services/webdav/webdav_gateway.dart';
import 'package:i_iwara/app/services/http_client_factory.dart';
import 'package:i_iwara/app/services/webdav/webdav_service.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/models/history_record.dart';
import 'package:i_iwara/app/models/local_media/local_vr_hints.dart';
import 'package:i_iwara/app/repositories/history_repository.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart'
    show GlassButtonGroup, GlassTextActionButton;
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_folder_menu.dart'
    show reloginRemoteSource;
import 'package:i_iwara/app/repositories/oreno3d_match_cache_repository.dart';
import 'package:i_iwara/app/utils/local_vr_filename_detector.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/services/logging/hang_breadcrumb.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/services/xr_immersive_service.dart';
import 'package:i_iwara/app/services/oreno3d_client.dart' show Oreno3dClient;
import 'package:i_iwara/app/models/playback_queue.dart';
import 'package:i_iwara/app/utils/iwara_different_site_recovery.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/utils/oreno3d_match_util.dart';
import 'package:i_iwara/app/models/oreno3d_video.model.dart';
import 'package:i_iwara/app/models/vr_format.model.dart';
import 'package:i_iwara/app/services/vr_format_override_service.dart';
import 'package:i_iwara/app/utils/vr_format_detector.dart';
import 'package:i_iwara/app/utils/vr_geometry.dart';
import 'package:i_iwara/app/services/playback_history_service.dart';
import 'package:i_iwara/app/ui/pages/video_detail/controllers/player_notice.dart';
import 'package:i_iwara/app/ui/pages/video_detail/controllers/related_media_controller.dart';
import 'package:i_iwara/app/services/external_player_service.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/cast_sheet.dart';
import 'package:i_iwara/app/ui/pages/video_detail/widgets/external_player_sheet.dart';
import 'package:i_iwara/app/ui/widgets/error_widget.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/services/message_service.dart';
import 'package:i_iwara/common/anime4k_presets.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/common/enums/media_enums.dart';
import 'package:i_iwara/utils/android_pip.dart';
import 'package:i_iwara/utils/desktop_native_fullscreen.dart';
import 'package:i_iwara/app/services/page_departure_guard.dart';
import 'package:i_iwara/utils/live_players.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/rx_ever.dart';
import 'package:i_iwara/utils/mpv_tuning.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:volume_controller/volume_controller.dart';

import '../../../../../utils/common_utils.dart';
import '../../../../../utils/device_form_factor_utils.dart';
import '../../../../../utils/easy_throttle.dart';
import '../../../../../utils/glsl_shader_service.dart';
import '../../../../../utils/mpv_shader_failure_detector.dart';
import '../../../../models/user.model.dart';
import 'package:i_iwara/app/models/watch_later_item.model.dart';
import 'package:i_iwara/app/services/overlay_tracker.dart';
import 'package:i_iwara/app/services/watch_later_service.dart';
import '../../../../models/video_source.model.dart';
import '../../../../models/video.model.dart' as video_model;
import '../../../../models/video_fullscreen_handoff.model.dart';
import '../../../../services/api_service.dart';
import '../../../../services/config_service.dart';
import '../../../../services/favorite_service.dart';
import '../../../../services/play_list_service.dart';
import '../../../../services/user_service.dart';
import '../../../../services/download_service.dart';
import '../../../../services/x_version_salt_service.dart';
import '../../../../models/download/download_task.model.dart';
import '../../../../models/download/download_task_ext_data.model.dart';
import '../widgets/player/custom_slider_bar_shape_widget.dart';
import '../widgets/player/vr/vr_gyro_tracker.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import '../widgets/private_or_deleted_video_widget.dart';
import '../services/video_cache_manager.dart';
import '../services/video_detail_prefetcher.dart';
import 'package:i_iwara/app/services/cast/cast_service.dart';
import 'package:i_iwara/utils/proxy/app_proxy_tunnel.dart';

enum VideoDetailPageLoadingState {
  init, // 初始化
  loadingVideoInfo, // 加载视频信息
  loadingVideoSource, // 获取视频播放源
  idle, // 空闲状态
  applyingSolution, // 应用解决方案
  addingListeners, // 添加监听器
  successFecthVideoDurationInfo, // 成功获取视频时长信息
  successFecthVideoHeightInfo, // 成功获取视频高度信息
  playerError, // 播放器错误
}

/// 一次「播放/暂停」操作解析出的方向。
enum PlayPauseIntent {
  play,
  pause,

  /// 取消「已请求但尚未开始」的首次播放：除了记下暂停意图，还要把封面从
  /// 加载转圈退回可点播放的状态。
  cancelPendingInitialPlayback,
}

/// 什么时候自动进入全屏。
///
/// **默认 [off]** —— 这是新增能力，不是新默认行为。
enum AutoFullscreenMode {
  /// 关：不自动进全屏（默认）
  off,

  /// 播放真的开始的那一刻才进。关掉了首次自动播放的用户会停在初始封面上，
  /// 按下播放才全屏。
  onPlaybackStart,

  /// 一进详情页就进，不等播放。配合关掉的自动播放，会得到一个全屏的初始封面
  /// 等着用户按播放——这是这一档的正常结果，不是缺陷。
  onDetailPageEnter,
}

/// 把配置里存的字符串还原成档位；认不出来一律回到 [AutoFullscreenMode.off]，
/// 这样脏数据/旧版本遗留值都退到「什么都不做」，绝不会意外把功能打开。
AutoFullscreenMode autoFullscreenModeFromConfig(dynamic value) {
  return AutoFullscreenMode.values.firstWhere(
    (mode) => mode.name == value,
    orElse: () => AutoFullscreenMode.off,
  );
}

/// 自动进入**哪一种**全屏。
///
/// 这两种全屏在本应用里是并存且互斥的两件事，不是同一个东西的两种实现：
/// - [systemFullscreen]：`isFullscreen`，移动端真旋转、桌面端让操作系统把窗口变全屏。
/// - [appFullscreen]：`isDesktopAppFullScreen`，**仅桌面端**。窗口大小不变，
///   隐藏侧边导航、保留标题栏，整只应用变成播放器。
enum AutoFullscreenKind {
  /// 系统全屏（默认，与手动点全屏钮一致）
  systemFullscreen,

  /// 应用全屏（仅桌面端；移动端会回落到 [systemFullscreen]）
  appFullscreen,
}

/// 把配置里存的字符串还原成类型；认不出来一律回到 [AutoFullscreenKind.systemFullscreen]。
AutoFullscreenKind autoFullscreenKindFromConfig(dynamic value) {
  return AutoFullscreenKind.values.firstWhere(
    (kind) => kind.name == value,
    orElse: () => AutoFullscreenKind.systemFullscreen,
  );
}

/// 触发自动全屏判定的时机。
enum AutoFullscreenTrigger {
  /// 详情页已经拿到足够信息（知道这不是私密/外站视频了）
  detailPageReady,

  /// 播放真的开始了（`player.stream.playing` 翻成 true）
  playbackStarted,
}

/// 画面尺寸：视频画面在播放区域内的适配方式。
enum PlayerScreenFitMode {
  fit, // 适应：保持比例完整显示
  stretch, // 拉伸：铺满播放区域，可能变形
  cover, // 填充：保持比例铺满并裁剪超出部分
  ratio16x9, // 强制 16:9
  ratio4x3, // 强制 4:3
}

PlayerScreenFitMode playerScreenFitModeFromConfig(dynamic value) {
  return PlayerScreenFitMode.values.firstWhere(
    (mode) => mode.name == value,
    orElse: () => PlayerScreenFitMode.fit,
  );
}

PlayerScreenFitMode initialPlayerScreenFitMode({
  required bool rememberScreenFitMode,
  required dynamic storedMode,
}) {
  if (!rememberScreenFitMode) return PlayerScreenFitMode.fit;
  return playerScreenFitModeFromConfig(storedMode);
}

enum VideoCenterOverlayState {
  sourceError,
  loadingVideoInfo,
  initialPlaybackCover,
  initialPlaybackLoading,
  preparingPlayer,
  seeking,
  rebufferingWhilePlaying,
  playbackControls,
}

class MyVideoStateController extends GetxController
    with GetSingleTickerProviderStateMixin, WidgetsBindingObserver
    implements PageDepartureAware {
  final String? videoId;
  final Map<String, dynamic>? extData;
  final bool forceAutoPlay;
  final video_model.Video? initialVideoInfo;

  /// 路由带进来的视频池引用。只用于**跨站切换后重开本页**时把「接着看」上下文带过去
  /// （池的真身在 `PlaybackQueueService`，切站重建整棵树也活着）。
  final PlaybackQueueRef? playbackQueueRef;
  final VideoFullscreenHandoff? fullscreenHandoff;
  final AppService appS = Get.find();
  late Player player;
  late VideoController videoController;
  VolumeController? volumeController;
  final PlaybackHistoryService _playbackHistoryService = Get.find();
  final ApiService _apiService = Get.find();
  final ConfigService _configService = Get.find();

  // 缓存相关
  static final VideoCacheManager _cacheManager = VideoCacheManager();

  // DLNA 投屏服务
  CastService get _castService => CastService.instance;

  // Oreno3D相关状态
  final Rxn<Oreno3dVideoDetail> oreno3dVideoDetail = Rxn<Oreno3dVideoDetail>();
  final RxBool isOreno3dMatching = false.obs; // 是否正在匹配oreno3d视频

  // 视频详情页信息
  RxBool isCommentSheetVisible = false.obs; // 评论面板是否可见
  OtherAuthorzMediasController? otherAuthorzVideosController; // 作者的其他视频控制器

  // 收藏和播放列表状态
  final RxBool isInAnyFavorite = false.obs; // 视频是否在任何收藏夹中
  final RxBool isInAnyPlaylist = false.obs; // 视频是否在任何播放列表中
  final RxBool hasAnyDownloadTask = false.obs; // 视频是否有任何下载任务（任意清晰度）

  // ==================== 本地视频播放模式相关 ====================
  /// 是否为本地视频播放模式
  final bool isLocalVideoMode;

  /// 本地视频文件路径（本地模式下使用）
  final String? localVideoPath;

  /// 本地视频下载任务信息（从下载任务进入时有效）
  final DownloadTask? localVideoTask;

  /// 同一视频的所有已下载清晰度任务列表（用于清晰度切换）
  final List<DownloadTask> localVideoAllQualityTasks;

  /// 本地库里这条文件的稳定 id（`local_media_items.id`）。非本地库来源为 null。
  ///
  /// # ⛔ 为什么不是把它灌进 [videoId]
  ///
  /// `videoId == null` 在本类里是一道**闸门**，不是缺口：它挡住了
  /// [checkFavoriteAndPlaylistStatus] / [checkDownloadTaskStatus] /
  /// `_updateCachedVideoAuthor` 三处对 Iwara 的请求。灌一个本地 id 进去
  /// 会把这三处解锁，拿着一个服务端根本不认识的串去打接口。
  ///
  /// 所以本地身份走**独立字段**：要本地记忆的地方读它（进度、VR 格式覆盖，见
  /// [vrOverrideKey]），要 Iwara 身份的地方继续被 `videoId == null` 挡住。
  final String? localLibraryItemId;

  /// NAS 条目这一次打开用的本机网关地址（进程级，不落盘）。本地 / 在线恒为 null。
  String? _remotePlaybackUrl;

  // 状态
  // 播放器状态
  Duration currentPosition = Duration.zero;
  final Rx<Duration> totalDuration = Duration.zero.obs;
  final RxBool videoPlaying = true.obs;
  final RxBool videoBuffering = true.obs;
  final RxBool sliderDragLoadFinished = true.obs; // 拖动进度条加载完成
  final RxDouble playerPlaybackSpeed = 1.0.obs; // 播放速度
  final RxBool isDesktopAppFullScreen = false.obs; // 是否是应用全屏

  /// 进入「应用全屏」（仅桌面端）。
  ///
  /// **收口成方法，不要再各处直接给 [isDesktopAppFullScreen] 赋值。** 这个标志与
  /// `hideSystemUI/showSystemUI` 是**成对**的，分开写迟早漏一半——历史上就漏出过
  /// 「窗口无法拖动、被锁死在视频分区」（见 video_detail_page_v2.dart dispose 处的注释）。
  void enterDesktopAppFullscreen() {
    if (_isDisposed) return;
    // 应用全屏是桌面端独有的概念，移动端没有「窗口」可言
    if (!GetPlatform.isDesktop) return;
    if (isDesktopAppFullScreen.value) return;
    // 仅隐藏侧边导航，保留顶栏，避免顶部 safeArea 留白丢失
    appS.hideSystemUI(hideTitleBar: false);
    isDesktopAppFullScreen.value = true;
  }

  /// 退出「应用全屏」，并把系统 UI 收回来。[enterDesktopAppFullscreen] 的逆操作。
  void exitDesktopAppFullscreen() {
    if (_isDisposed) return;
    if (!isDesktopAppFullScreen.value) return;
    isDesktopAppFullScreen.value = false;
    appS.showSystemUI();
  }

  bool _suppressFullscreenCleanupOnce = false;
  bool firstLoaded = false;
  bool _initialPlaybackDecisionResolved = false;
  final RxBool hasRequestedInitialPlayback = false.obs;
  Future<void>? _videoSourceFetchFuture;
  bool _pendingOpenPlayerAfterVideoSourceFetch = false;
  Duration _deferredInitialPlaybackPosition = Duration.zero;
  bool _isStartingDeferredInitialPlayback = false;

  /// 媒体正在打开时用户按了播放（[requestInitialPlayback] 那时只能登记、不能再开一次）。
  /// 打开完成后的对账据此补播——不管这次打开是预热、出错重开还是切清晰度。
  bool _playRequestedWhileOpening = false;

  /// 在视频源尚未加载完成时，用户点击了暂停或离开了当前页面。
  /// 此时 player 还未 open，直接 pause() 无效；加载完成后的延迟初始播放
  /// 必须尊重这个意图，不能自动开始播放（否则会出现"页面已切走仍听到背景声音"）。
  bool _suppressAutoPlayOnReady = false;
  // 显示用的时间变量
  final Rx<Duration> toShowCurrentPosition = Duration.zero.obs;
  Timer? _displayUpdateTimer;

  // 锁定隐藏工具栏
  final RxBool isToolbarsLocked = false.obs;

  // 视频信息 | 详情页状态
  final Rx<VideoDetailPageLoadingState> pageLoadingState =
      VideoDetailPageLoadingState.init.obs;
  final Rxn<Widget> mainErrorWidget = Rxn<Widget>(); // 错误信息
  final Rxn<String> videoErrorMessage = Rxn<String>(); // 视频错误信息
  final Rxn<String> videoSourceErrorMessage = Rxn<String>(); // 视频源错误信息
  final Rxn<video_model.Video> videoInfo = Rxn<video_model.Video>(); // 视频信息
  final RxBool videoPlayerReady = false.obs; // 播放器是否准备好
  final RxnInt videoLoadingSpeedBytesPerSecond = RxnInt(); // 当前视频加载速率（bytes/s）
  final RxInt sourceVideoWidth = 1920.obs; // 视频宽度
  final RxInt sourceVideoHeight = 1080.obs; // 视频高度
  final RxDouble aspectRatio = (16 / 9).obs; // 视频宽高比

  /// 画面尺寸（见 [PlayerScreenFitMode]）。
  /// 只影响画面在播放区域内的渲染方式，不改变 [aspectRatio] 参与的布局计算。
  /// 修改请走 [setScreenFitMode]，以便同步复位缩放状态。
  final Rx<PlayerScreenFitMode> screenFitMode = PlayerScreenFitMode.fit.obs;

  /// 切换画面尺寸。缩放层的平移钳制按 [aspectRatio] 推算画面矩形，与强制
  /// 比例/拉伸后的实际画面不一致，因此切换时立即复位缩放/平移/旋转。
  void setScreenFitMode(
    PlayerScreenFitMode mode, {
    bool persistAsDefault = false,
  }) {
    if (screenFitMode.value != mode) {
      resetVideoZoomImmediately();
      screenFitMode.value = mode;
    }
    if (persistAsDefault &&
        _configService[ConfigKey.REMEMBER_SCREEN_FIT_MODE_KEY] == true) {
      _configService[ConfigKey.DEFAULT_SCREEN_FIT_MODE_KEY] = mode.name;
    }
  }

  // ── VR 片源格式（L1）与平面环视视角 ──────────────────────────────────────

  /// 当前**生效**的片源格式：投影 + 立体编排 + 「谁定的」。
  ///
  /// ⛔ **推断永远走不进这里。** Iwara 既不给格式元数据、文件里也不带球面标记
  /// （实测 st3d/sv3d 零命中），所以「这是不是 VR 片」原理上不可知。机器认为
  /// 是 VR 时只挂一条建议（[vrSuggestion] + 画面上那条提示），画面**照旧按平面
  /// 播**，等用户点头才换几何。真正会写进这里的只有两种来源：用户当场选的，
  /// 以及用户从前对这条视频选过、被 [VrFormatOverrideService] 记住的。
  ///
  /// 兜底方向是刻意的：认不出来一律当普通平面视频放。把普通视频误判成 VR 会
  /// 得到一幅完全没法看的画面，代价远大于把 VR 当平面放（顶多挤扁，还能看）。
  final Rx<VrFormatVerdict> vrFormatVerdict = const VrFormatVerdict.inferred(
    VrSourceFormat.flatMono,
    confidence: 0.9,
  ).obs;

  /// 机器认为这条视频「可能是 VR」时挂在这里的建议档，null 表示看着是普通视频。
  ///
  /// 它**不影响画面**，只喂两处 UI：画面上那条「这可能是 VR 视频」提示，以及
  /// 播放模式菜单里给建议档打的那枚标（让用户一眼看出该选哪一档）。
  final Rxn<VrFormatVerdict> vrSuggestion = Rxn<VrFormatVerdict>();

  /// 画面上那条 VR 建议提示要不要显示。
  final RxBool showVrSuggestionTip = false.obs;

  /// 提示在屏幕上停留多久。比续播提示（8 秒）长一档：那条只要「知道了」，
  /// 这条要用户先接受「我在看的可能是 VR 片」这件事，再决定点不点。
  static const Duration kVrSuggestionDwell = Duration(seconds: 12);

  Timer? _vrSuggestionTimer;

  /// 本条视频已经主动提过一次。提示是**一次性告知**，被用户关掉或自动到期之后
  /// 不再冒出来——建议本身还留在 [vrSuggestion] 里，顶栏那个入口随时够得着。
  bool _vrSuggestionOffered = false;

  VrSourceFormat get vrFormat => vrFormatVerdict.value.format;

  /// 交给 XR 沉浸空间时用的格式：用户选过就用他的，没选过就**采纳机器的建议**。
  ///
  /// ⚠️ 这里和平面播放器**刻意不一样**（那边推断一律不自动生效，见
  /// [vrFormatVerdict]），因为两边猜错的代价不对称：
  ///
  ///   - 平面播放器里换几何是把一幅画面拆开重铺，猜错就是「视频坏了」，而画面
  ///     就在眼前、提示也在，问一句的成本极低；
  ///   - 头显里没有「不选」这个选项——片子总得贴在某个形状上。等距片贴上平面
  ///     幕布同样没法看，此时「不猜」并不比「猜错」安全，反倒把 Quest 上原本
  ///     一进去就正确的观感（真机验过：Equirect180 + LeftRight 全对）弄丢了。
  ///     用户在空间控制面板里随时能改。
  VrSourceFormat get vrFormatForImmersive {
    if (vrFormatVerdict.value.source == VrVerdictSource.userSpecified) {
      return vrFormat;
    }
    return vrSuggestion.value?.format ?? vrFormat;
  }

  /// 需不需要走 VR 呈现层：只要不是「平面 + 单目」就要（单眼裁切或平面环视）。
  bool get needsVrPresentation => vrFormat != VrSourceFormat.flatMono;

  /// 当前是不是球面片源（要走平面环视重映射，而不只是裁一只眼）。
  bool get isVrPanorama => vrFormat.projection != VrProjection.flat;

  /// 环视视角：偏航（左右转头）、俯仰（抬头低头）、竖直视野角。
  ///
  /// 刻意**只活在会话里**，不落盘也不跨视频继承——视角是「我现在正看哪儿」，
  /// 不是偏好；下次打开还停在上次转到的角度只会让人以为画面坏了。
  final RxDouble vrYaw = 0.0.obs;
  final RxDouble vrPitch = 0.0.obs;
  final RxDouble vrFovY = VrGeometry.defaultFovY.obs;

  /// 陀螺仪转视角：把手机的转动当成拖动一样加到 [vrYaw] / [vrPitch] 上。
  ///
  /// 挂在控制器上而不是画面 widget 上：内嵌和全屏两块画面共用这一份视角，
  /// 各订一份传感器的话每次转动会被加两遍。什么时候真正订阅传感器由环视画面
  /// 报上来（见 [VrGyroTracker.setViewerActive]），非 VR 视频永远不会碰到它。
  late final VrGyroTracker vrGyroTracker = VrGyroTracker(
    onDelta: (deltaYaw, deltaPitch) =>
        nudgeVrView(deltaYaw: deltaYaw, deltaPitch: deltaPitch),
  );

  /// 阶段A（文本怀疑）的结果，留着给阶段B 复用。
  VrSuspicion _vrSuspicion = VrSuspicion.none;

  /// 本地库条目是否已成功注入 VR 线索。用于防止被后续本地播放生成的占位 Video 元数据覆盖。
  bool _vrSuspicionSeededFromLocal = false;

  /// 上一次跑推断时的输入指纹。`videoInfo` 会因为点赞数/视频源/作者信息等无关字段
  /// 反复 copyWith，指纹一样就跳过，免得每次都重算一遍。
  String? _vrInferenceSignature;

  /// 用户覆盖已经生效：此后推断一律让路。
  bool _vrOverrideApplied = false;

  /// 覆盖表只查一次（查不到就是没有，不必反复问库）。
  bool _vrOverrideLookupDone = false;

  Worker? _vrFormatWorker;

  VrFormatOverrideService? get _vrOverrideService =>
      Get.isRegistered<VrFormatOverrideService>()
      ? Get.find<VrFormatOverrideService>()
      : null;

  /// 覆盖表用哪把钥匙：在线视频用 [videoId]，本机文件用 [localLibraryItemId]。
  ///
  /// 两个命名空间天生不撞——Iwara 的 id 是不带短横线的一串 hex，本机条目 id 是
  /// `<源 uuid>-<路径 sha1>`，长度和形状都不一样——所以合用 `video_vr_override`
  /// 一张表是安全的。这也不是新发明：沉浸态那一侧**早就在这么读**（见
  /// `XrPlaylistSource._resolveLocalLibrary`，它拿本机条目 id 直接查这张表）；
  /// 写入侧从前只认 [videoId]，于是那条读永远读到 null。
  String? get vrOverrideKey {
    final online = videoId?.trim();
    if (online != null && online.isNotEmpty) return online;
    final local = localLibraryItemId?.trim();
    if (local != null && local.isNotEmpty) return local;
    return null;
  }

  /// 本机文件也有队列身份；匿名文件只在本控制器会话内稳定，不暴露文件路径。
  String get immersiveMediaId {
    final local = localLibraryItemId?.trim();
    return local != null && local.isNotEmpty
        ? local
        : vrOverrideKey ?? 'local:${identityHashCode(this)}';
  }

  /// 把库里记着的手动覆盖读回来，压过一切推断。只跑一次。
  ///
  /// ⛔ 挂在 [_initVrFormatTracking]（也就是 onInit）而不是"详情到手时"：本机
  /// 文件根本没有 `videoInfo`，挂在那条线上等于本地永远读不到自己的覆盖。放在
  /// 起播之前还顺带解决了在线那条路的时序——覆盖赶在第一帧之前生效，不再有
  /// "先按推断铺一帧再换几何"的闪跳。
  Future<void> _loadStoredVrOverride() async {
    if (_vrOverrideLookupDone) return;
    _vrOverrideLookupDone = true;
    final id = vrOverrideKey;
    if (id == null) return;
    final stored = await _vrOverrideService?.get(id);
    if (_isDisposed || stored == null) return;
    // 查表还没回来用户就自己选过了：他刚表的态比库里那份新，别盖回去。
    if (vrFormatVerdict.value.source == VrVerdictSource.userSpecified) return;
    _vrOverrideApplied = true;
    vrFormatVerdict.value = VrFormatVerdict.userSpecified(stored);
    resetVrView();
  }

  /// 本地库条目 VR 线索植入：从 SQLite 读取派生阶段已写好的 vr_format_json 作为阶段 A 的输入。
  ///
  /// 若条目带有派生阶段预存的宽高，还会立即触发一次阶段 B 终判，使本地 VR 视频在起播前即可挂上格式建议。
  void _seedVrSuspicionFromLocalLibrary() {
    try {
      final id = localLibraryItemId;
      if (id == null || id.isEmpty) return;

      final item = _localLibraryRepository?.getItem(id);
      if (item == null) return;

      final hints = LocalVrHints.fromJson(item.vrFormatJson);
      if (hints == null || hints.strength == LocalVrSignalStrength.none) return;

      _vrSuspicion = VrSuspicion(
        suspected: true,
        negated: false,
        projectionHint: hints.projection,
        stereoHint: hints.stereo,
        width: item.width,
        height: item.height,
      );
      _vrSuspicionSeededFromLocal = true;

      _applyInferredVerdict(
        VrFormatDetector.decideWithDimensions(_vrSuspicion),
      );
    } catch (e) {
      LogUtils.w('从本地库初始化 VR 线索失败: $e', 'MyVideoStateController');
    }
  }

  /// 挂上「详情到手就重跑推断」的监听。
  ///
  /// 走 [rxEver] 而不是 GetX 的 `ever()`：后者在「订阅→取消→再订阅」之后会永久
  /// 失聪，第二次进同一个页面起就静默收不到值（见 rx_ever.dart 的说明）。
  void _initVrFormatTracking() {
    // ⛔ 次序不能反：`_loadStoredVrOverride` 是**异步**的（要查库），而 seed 是同步的。
    // 先 seed 的话，`_vrOverrideApplied` 那一刻还是 false，`_applyInferredVerdict`
    // 拦不住——于是一个用户已经手动钉成「平面」的片子，会照样被挂上一条
    // 「建议按 180 SBS 播放」的提示（`_loadStoredVrOverride` 只改 verdict，
    // 不会回头把已经挂上的 `vrSuggestion` 撤掉）。等它落地再 seed。
    unawaited(
      _loadStoredVrOverride().then((_) {
        if (_isDisposed) return;
        _seedVrSuspicionFromLocalLibrary();
      }),
    );
    _vrFormatWorker = rxEver(
      videoInfo,
      (_) => unawaited(_refreshVrFormatFromMetadata()),
    );
    unawaited(_refreshVrFormatFromMetadata());
  }

  /// 阶段A + 阶段A 自带尺寸的阶段B：详情到手时跑。
  Future<void> _refreshVrFormatFromMetadata() async {
    if (_isDisposed) return;
    // 本地库条目已在初始化阶段从 local_media_items.vr_format_json 植入线索（seed），
    // 且本地播放模式后续会创建仅含标题占位字段的 Video 对象触发本方法；
    // 此时若继续计算，会用缺失标签和宽高的空线索把已就绪的本地 VR 线索覆盖回 VrSuspicion.none，
    // 因此本地库条目一旦 seed 过即直接早退，不重复计算。
    if (_vrSuspicionSeededFromLocal) return;
    final video = videoInfo.value;
    if (video == null) return;
    // 外链视频的画面不由我们渲染（走站外嵌入），它那条分支还会把 aspectRatio
    // 写死成 16:9，掺进来只会污染判定。
    if (video.isExternalVideo) return;

    if (_vrOverrideApplied) return;

    final tagIds = video.tags?.map((t) => t.id).toList();
    final signature = [
      video.title ?? '',
      video.body ?? '',
      tagIds?.join(',') ?? '',
      '${video.file?.width}x${video.file?.height}',
    ].join('\u0000');
    if (signature == _vrInferenceSignature) return;
    _vrInferenceSignature = signature;

    _vrSuspicion = VrFormatDetector.suspectFromMetadata(
      title: video.title,
      body: video.body,
      tags: tagIds,
      width: video.file?.width,
      height: video.file?.height,
    );
    _applyInferredVerdict(VrFormatDetector.decideWithDimensions(_vrSuspicion));
  }

  /// 阶段B：拿到播放器上报的真实宽高后复判。
  ///
  /// ⚠️ 只从 [_updateAspectRatio] 调。宽高必须是**解码器报上来的真值**——
  /// 外链视频那条分支会把 `aspectRatio` 直接写成 16:9 并同时置
  /// `videoPlayerReady = true`，读它会把真 VR 片反判成平面。而
  /// [_updateAspectRatio] 只在 `player.stream.height` 回调里跑，天然只拿得到真值。
  void _refreshVrFormatFromPlayback() {
    if (_isDisposed || _vrOverrideApplied) return;
    if (videoInfo.value?.isExternalVideo == true) return;
    _applyInferredVerdict(
      VrFormatDetector.decideWithDimensions(
        _vrSuspicion,
        width: sourceVideoWidth.value,
        height: sourceVideoHeight.value,
      ),
    );
  }

  void _applyInferredVerdict(VrFormatVerdict? verdict) {
    // null 的语义是「没有可用宽高，判决推迟」，不是「判成平面」——直接返回，
    // 等起播后 _refreshVrFormatFromPlayback 再来一次。
    if (verdict == null || _isDisposed || _vrOverrideApplied) return;

    // ⛔ 推断出 VR **不自动换几何**，只挂建议。
    //
    // 换几何是把整幅画面拆开重铺，判错的观感是「视频坏了」，而这条判断的最后
    // 一道裁判只是宽高比 ≈2:1——2.0:1 也是一种真实存在的电影画幅，撞上就会把
    // 一部普通片当场拆成两半。反过来漏判的代价只是「没自动切」，而提示就摆在
    // 画面上、顶栏入口也一直在，用户点两下就到位。两边不对称，所以宁可漏。
    if (verdict.isVr) {
      _armVrSuggestionTip(verdict);
      return;
    }

    // 判成平面：连带把之前挂过的建议撤掉（宽高比改口了，之前那条不再成立）。
    vrSuggestion.value = null;
    hideVrSuggestionTip();
    if (vrFormatVerdict.value == verdict) return;
    final bool formatChanged = vrFormatVerdict.value.format != verdict.format;
    vrFormatVerdict.value = verdict;
    if (formatChanged) resetVrView();
  }

  /// 挂上 VR 建议，并在画面已经跑起来时亮出那条提示。
  ///
  /// 提示刻意等 [videoPlayerReady]：38% 的视频在详情期就拿得到 file 宽高，那时
  /// 画面还是一块加载中的黑底，提示浮在上面像是加载失败的报错。剩下 62% 本来就
  /// 要等起播后复判，两条路径因此统一到「画面出来了才提示」。
  /// 起播后的复判由 [_updateAspectRatio] 保证一定会再来一次，不会漏。
  void _armVrSuggestionTip(VrFormatVerdict verdict) {
    if (_isDisposed || _vrOverrideApplied) return;
    vrSuggestion.value = verdict;
    if (_vrSuggestionOffered || !videoPlayerReady.value) return;
    _vrSuggestionOffered = true;
    showVrSuggestionTip.value = true;
    _vrSuggestionTimer?.cancel();
    _vrSuggestionTimer = Timer(kVrSuggestionDwell, () {
      if (_isDisposed) return;
      showVrSuggestionTip.value = false;
    });
  }

  /// 收起 VR 建议提示（用户点了 ×、选过格式、或判决改口了）。
  void hideVrSuggestionTip() {
    showVrSuggestionTip.value = false;
    _vrSuggestionTimer?.cancel();
  }

  /// 用户手动选定播放模式：立即生效、不需要确认、按视频**永久**记住。
  ///
  /// 复位缩放的理由与 [setScreenFitMode] 完全一样：缩放层的平移钳制是按
  /// [aspectRatio] 推算画面矩形的，换了几何就立刻失准。沿用同一条妥协，不引入
  /// 新机制。
  void setVrFormat(VrSourceFormat format) {
    if (_isDisposed) return;
    final bool changed = vrFormatVerdict.value.format != format;
    _vrOverrideApplied = true;
    _vrOverrideLookupDone = true;
    // 用户已经表态，建议提示就该收起来——不管他选的是不是建议的那一档。
    _vrSuggestionOffered = true;
    hideVrSuggestionTip();
    vrFormatVerdict.value = VrFormatVerdict.userSpecified(format);
    if (changed) {
      resetVideoZoomImmediately();
      resetVrView();
    }
    final id = vrOverrideKey;
    if (id == null) return;
    unawaited(_vrOverrideService?.put(id, format) ?? Future<void>.value());
  }

  /// 空间面板上给这条片子定了视频类型：2D 这边当场改口成同一档。
  ///
  /// ⛔ 不走 [setVrFormat]：那会再写一次库，而且写的是**不带**空间精确档的版本，
  /// 把服务刚存下的全幅 / 鱼眼视场角当场抹掉。库已经由 `XrImmersiveService` 写过了。
  void _onImmersiveVrFormatPicked(String formatKey, VrSourceFormat format) {
    if (_isDisposed || formatKey != vrOverrideKey) return;
    final bool changed = vrFormatVerdict.value.format != format;
    _vrOverrideApplied = true;
    _vrOverrideLookupDone = true;
    _vrSuggestionOffered = true;
    hideVrSuggestionTip();
    vrFormatVerdict.value = VrFormatVerdict.userSpecified(format);
    if (changed) {
      resetVideoZoomImmediately();
      resetVrView();
    }
  }

  /// 撤销手动覆盖，把默认档交回给自动推断。
  ///
  /// ⛔ 必须**当场**把生效档打回平面，不能指望随后的复判来覆盖：推断出 VR 时只
  /// 挂建议、不写 [vrFormatVerdict]（见 [_applyInferredVerdict]），复判一句话都
  /// 不会往里写。少了这一步，「恢复自动识别」点完画面还是 VR、来源还是「已手动
  /// 指定」，整个动作看着像没生效。
  void resetVrFormatToInferred() {
    if (_isDisposed) return;
    _vrOverrideApplied = false;
    _vrInferenceSignature = null;
    vrFormatVerdict.value = const VrFormatVerdict.inferred(
      VrSourceFormat.flatMono,
      confidence: 0.9,
    );
    // 交回自动 = 回到「没人表过态」的状态，所以那条建议提示的一次性额度也退回去：
    // 复判如果仍然认为是 VR，用户应当重新看到它。
    _vrSuggestionOffered = false;
    vrSuggestion.value = null;
    hideVrSuggestionTip();
    final id = vrOverrideKey;
    if (id != null) {
      unawaited(_vrOverrideService?.remove(id) ?? Future<void>.value());
    }
    resetVideoZoomImmediately();
    resetVrView();
    unawaited(_refreshVrFormatFromMetadata());
    _refreshVrFormatFromPlayback();
  }

  /// 环视视角复位到正前方与默认视野。
  void resetVrView() {
    vrYaw.value = 0;
    vrPitch.value = 0;
    vrFovY.value = VrGeometry.defaultFovY;
  }

  /// 拖动改视角。角度增量由手势层按「横拖过整个播放区 = 转过一个水平视野」标定。
  void nudgeVrView({double deltaYaw = 0, double deltaPitch = 0}) {
    if (_isDisposed) return;
    final projection = vrFormat.projection;
    vrYaw.value = VrGeometry.normalizeYaw(vrYaw.value + deltaYaw, projection);
    vrPitch.value = VrGeometry.clampPitch(vrPitch.value + deltaPitch);
  }

  /// 捏合/滚轮改视野角。[factor] > 1 表示放大（视野收窄）。
  void scaleVrFov(double factor) {
    if (_isDisposed || !factor.isFinite || factor <= 0) return;
    vrFovY.value = VrGeometry.clampFovY(vrFovY.value / factor);
  }

  final RxList<VideoResolution> videoResolutions = <VideoResolution>[].obs;
  final Rxn<String> currentResolutionTag = Rxn<String>();
  final RxBool isDescriptionExpanded = false.obs;
  final RxBool isFullscreen = false.obs;

  /// 本页是否已经自动进过一次全屏。
  ///
  /// 自动进全屏只发生在 **Initial Entry**：从作者页退回来、暂停后再播、
  /// 换清晰度重开媒体，都会让判定被重新触发，但那些都不是首次进入。
  /// 一个 controller 实例对应一个视频详情页，所以这个闸门以实例为界。
  bool _autoFullscreenEntered = false;

  Worker? _autoFullscreenWorkerMainError;
  Worker? _autoFullscreenWorkerSourceError;
  Worker? _autoFullscreenWorkerVideoInfo;

  /// 这个视频现在**根本播不了**：私密/被删、外站视频、或视频源出错。
  ///
  /// 三种情况在自动全屏这件事上的待遇完全一样（不进、已经在里面就退出来），
  /// 所以收成同一个判据，而不是三处各写一遍。
  bool get isPlaybackBlocked =>
      mainErrorWidget.value != null ||
      videoSourceErrorMessage.value != null ||
      videoInfo.value?.isExternalVideo == true;

  /// 用户选的自动全屏时机。默认 [AutoFullscreenMode.off]。
  AutoFullscreenMode get autoFullscreenMode => autoFullscreenModeFromConfig(
    _configService[ConfigKey.AUTO_ENTER_FULLSCREEN_MODE_KEY],
  );

  /// 用户选的全屏类型。默认 [AutoFullscreenKind.systemFullscreen]。
  AutoFullscreenKind get autoFullscreenKind => autoFullscreenKindFromConfig(
    _configService[ConfigKey.AUTO_ENTER_FULLSCREEN_KIND_KEY],
  );

  /// 现在是不是已经在**任何一种**全屏里了。
  ///
  /// 自动进全屏不该在用户已经全屏时再插一脚——不管他当初进的是哪一种。
  bool get isAnyFullscreenActive =>
      isFullscreen.value || isDesktopAppFullScreen.value;

  /// 本 controller 是不是正**占着**桌面原生全屏。
  ///
  /// ⛔ 比 [isAnyFullscreenActive] 多一种：**接手了会话但还没来得及进全屏**。
  /// 全屏连播换片时，新页在 onInit 里就同步接手了会话（见那里的注释），而真正
  /// 的 `enterFullscreen()` 要等到下一帧。这中间如果视频信息先回来说"这条播不了"
  /// （命中缓存时就是这个时序），只看 [isAnyFullscreenActive] 会判成"不在全屏里、
  /// 不用管"——然后下一帧照样把用户推进一个只有错误页的满屏窗口。
  bool get holdsDesktopFullscreen =>
      isAnyFullscreenActive ||
      (GetPlatform.isDesktop &&
          fullscreenHandoff?.nativeFullscreenActive == true &&
          DesktopNativeFullscreen.isActive);

  /// 这次实际要进哪种全屏。
  ///
  /// 应用全屏只有桌面端有；移动端选中了也一律回落到系统全屏，
  /// 否则在手机上选了这一档会变成「设置开着但什么都不发生」。
  @visibleForTesting
  static AutoFullscreenKind resolveAutoFullscreenKind({
    required AutoFullscreenKind configured,
    required bool isDesktop,
  }) => isDesktop ? configured : AutoFullscreenKind.systemFullscreen;

  /// 这一次触发该不该自动进全屏。
  ///
  /// 档位与触发时机是**配对**的：选「播放时再进入」就只认 [playbackStarted]，
  /// 选「进入详情页便进入」就只认 [detailPageReady]。两档共用同一套排除条件，
  /// 否则加一档就要把私密视频、PiP、全屏接力这些判断再抄一遍。
  @visibleForTesting
  static bool shouldAutoEnterFullscreen({
    required AutoFullscreenMode mode,
    required AutoFullscreenTrigger trigger,
    required bool alreadyEntered,
    required bool isAnyFullscreenActive,
    required bool isPiPMode,
    required bool hasFullscreenHandoff,
    required bool isPlaybackBlocked,
    required bool hasVideoInfo,
  }) {
    if (mode == AutoFullscreenMode.off) return false;

    // 档位决定听哪一声枪响
    final AutoFullscreenTrigger expected = switch (mode) {
      AutoFullscreenMode.onPlaybackStart =>
        AutoFullscreenTrigger.playbackStarted,
      AutoFullscreenMode.onDetailPageEnter =>
        AutoFullscreenTrigger.detailPageReady,
      AutoFullscreenMode.off => AutoFullscreenTrigger.playbackStarted,
    };
    if (trigger != expected) return false;

    // 「进入详情页便进入」也要先知道这是个什么视频：videoInfo 还没回来时
    // 无从判断私密/外站，这时进去就得再退出来，白闪一下。
    if (trigger == AutoFullscreenTrigger.detailPageReady && !hasVideoInfo) {
      return false;
    }

    // Initial Entry 之外不再自动进（回到已看过的页面、暂停后再播都不算）
    if (alreadyEntered) return false;
    // 已经在全屏里（系统的或应用的都算）就不用再进
    if (isAnyFullscreenActive) return false;
    // 边界 5：PiP 期间既不自动进也不自动退
    if (isPiPMode) return false;
    // 全屏接力（从全屏播放列表抽屉点进来的那条路）自己会强制全屏，
    // 两个执行者会互相打架
    if (hasFullscreenHandoff) return false;
    // 私密/被删、外站、源错误：全屏里只会看到一张错误页
    if (isPlaybackBlocked) return false;
    return true;
  }

  /// 已经在全屏里，但这个视频其实播不了——该退回详情页把错误摆出来。
  ///
  /// 只在这项能力打开时生效：关着的时候本功能不改变任何既有行为。
  @visibleForTesting
  static bool shouldAutoExitFullscreenForBlockedPlayback({
    required AutoFullscreenMode mode,
    required bool isAnyFullscreenActive,
    required bool isPiPMode,
    required bool isPlaybackBlocked,
  }) {
    if (mode == AutoFullscreenMode.off) return false;
    if (!isAnyFullscreenActive) return false;
    if (isPiPMode) return false;
    return isPlaybackBlocked;
  }

  /// 桌面端：窗口还铺满整块屏幕，可这条片子根本播不了。
  ///
  /// 与「自动进入全屏」那项能力**无关**——[shouldAutoExitFullscreenForBlockedPlayback]
  /// 是那项能力自己的契约（关着就不改变任何既有行为），而这一条要收的是另一件
  /// 事：**全屏会话和屏幕上演的东西对不上**。
  ///
  /// 「接着看」在全屏里换到一条私密/被删/站外的视频时，新页照样会接手全屏
  /// （交接件就是这么设计的），可它永远等不到画面——用户看到的是一个铺满显示器、
  /// 藏掉了标题栏和侧边导航、里面却只有一张错误页的窗口，退不出去也拖不动
  /// （2026-08-31 用户报障）。这跟他有没有打开「自动进入全屏」毫无关系。
  ///
  /// 只管桌面端：移动端全屏没有"窗口几何"可言，那边停在全屏里看错误页是既有
  /// 行为，不在这次的范围内。
  @visibleForTesting
  static bool shouldDropDesktopFullscreenForBlockedPlayback({
    required bool isDesktop,
    required bool holdsDesktopFullscreen,
    required bool isPiPMode,
    required bool isPlaybackBlocked,
  }) {
    if (!isDesktop) return false;
    if (!holdsDesktopFullscreen) return false;
    // 边界：PiP 期间既不自动进也不自动退（与自动全屏那条同一个理由）
    if (isPiPMode) return false;
    return isPlaybackBlocked;
  }

  /// **自动全屏的唯一决策入口。** 进与退都在这里，两个时机共用一条路径。
  ///
  /// [AutoFullscreenTrigger.playbackStarted] 挂在 `player.stream.playing` 上
  /// 而不是播放按钮回调上：「开始播放」有三条路走到（用户按播放、首次进入自动
  /// 播放、延迟初始播放在媒体就绪后自己开播），挂按钮只覆盖得到第一条，而自动
  /// 播放那条正是这项功能最主要的场景。
  ///
  /// [AutoFullscreenTrigger.detailPageReady] 挂在 videoInfo / 错误态的变化上：
  /// 「进入详情页」这件事对本功能而言的真正含义是「已经知道这视频是什么了」。
  void _reconcileAutoFullscreen(AutoFullscreenTrigger trigger) {
    if (_isDisposed) return;
    final AutoFullscreenMode mode = autoFullscreenMode;

    if (shouldAutoExitFullscreenForBlockedPlayback(
          mode: mode,
          isAnyFullscreenActive: isAnyFullscreenActive,
          isPiPMode: isPiPMode.value,
          isPlaybackBlocked: isPlaybackBlocked,
        ) ||
        shouldDropDesktopFullscreenForBlockedPlayback(
          isDesktop: GetPlatform.isDesktop,
          holdsDesktopFullscreen: holdsDesktopFullscreen,
          isPiPMode: isPiPMode.value,
          isPlaybackBlocked: isPlaybackBlocked,
        )) {
      LogUtils.d('[自动全屏] 视频播不了，退出全屏把错误摆到详情页上', 'MyVideoStateController');
      // 两种全屏都要退：用户当初进的是哪一种，这里就得把哪一种收回去。
      exitDesktopAppFullscreen();
      if (isFullscreen.value) unawaited(exitFullscreen());
      // ⛔ 交还桌面全屏会话。上一行只在**已经进了全屏**时才收得掉；接手了会话
      // 却还没进全屏的那一种（见 [holdsDesktopFullscreen]）只有这一笔收得掉，
      // 少了它窗口就会铺满屏幕停在详情页上。放手后没人接，孤儿会话收尾会把
      // 全屏、窗口几何、标题栏和侧边导航一起还回来。
      DesktopNativeFullscreen.release(this);
      return;
    }

    if (!shouldAutoEnterFullscreen(
      mode: mode,
      trigger: trigger,
      alreadyEntered: _autoFullscreenEntered,
      isAnyFullscreenActive: isAnyFullscreenActive,
      isPiPMode: isPiPMode.value,
      hasFullscreenHandoff: fullscreenHandoff != null,
      isPlaybackBlocked: isPlaybackBlocked,
      hasVideoInfo: hasVideoInfoForPlaybackUi,
    )) {
      return;
    }

    final AutoFullscreenKind kind = resolveAutoFullscreenKind(
      configured: autoFullscreenKind,
      isDesktop: GetPlatform.isDesktop,
    );
    _autoFullscreenEntered = true;
    LogUtils.d(
      '[自动全屏] ${mode.name} / ${trigger.name} / ${kind.name} -> 进入全屏',
      'MyVideoStateController',
    );
    switch (kind) {
      case AutoFullscreenKind.systemFullscreen:
        // 方向不用在这里操心：竖屏视频进竖屏全屏由 _syncNativeFullscreenOrientation
        // 负责，宽高比晚一步解出来时 _updateAspectRatio 会再同步一次。
        unawaited(enterFullscreen());
      case AutoFullscreenKind.appFullscreen:
        enterDesktopAppFullscreen();
    }
  }

  /// 监听「详情页信息就位 / 视频变成播不了」的三个来源。
  ///
  /// 用 [rxEver] 而不是 GetX 的 `ever`：后者走 stream，取消一次订阅之后会永久
  /// 失聪（见 rx_ever.dart 的文档）。
  void _setupAutoFullscreenWatchers() {
    _autoFullscreenWorkerMainError = rxEver<Widget?>(
      mainErrorWidget,
      (_) => _reconcileAutoFullscreen(AutoFullscreenTrigger.detailPageReady),
    );
    _autoFullscreenWorkerSourceError = rxEver<String?>(
      videoSourceErrorMessage,
      (_) => _reconcileAutoFullscreen(AutoFullscreenTrigger.detailPageReady),
    );
    _autoFullscreenWorkerVideoInfo = rxEver<video_model.Video?>(
      videoInfo,
      (_) => _reconcileAutoFullscreen(AutoFullscreenTrigger.detailPageReady),
    );
    // 信息可能在挂监听之前就已经就位（本地视频、initialVideoInfo 直接带进来），
    // 那样监听器永远等不到变化，「进入详情页便进入全屏」这档就会静默失效。
    _reconcileAutoFullscreen(AutoFullscreenTrigger.detailPageReady);
  }

  void _disposeAutoFullscreenWatchers() {
    _autoFullscreenWorkerMainError?.dispose();
    _autoFullscreenWorkerMainError = null;
    _autoFullscreenWorkerSourceError?.dispose();
    _autoFullscreenWorkerSourceError = null;
    _autoFullscreenWorkerVideoInfo?.dispose();
    _autoFullscreenWorkerVideoInfo = null;
  }

  final RxList<VideoSource> currentVideoSourceList = <VideoSource>[].obs;

  // ---- 视频画面缩放 / 平移 / 旋转（双指捏合 + 旋转、Ctrl+滚轮、拖动移动画面）----
  /// 当前画面缩放倍数（1.0 表示原始大小）
  final RxDouble videoZoomScale = 1.0.obs;

  /// 当前画面平移偏移（相对于画面中心，单位：逻辑像素）
  final Rx<Offset> videoZoomOffset = const Offset(0, 0).obs;

  /// 当前画面旋转角度（弧度）
  final RxDouble videoZoomRotation = 0.0.obs;

  /// 还原信号：自增以通知缩放层执行带动画的复位
  final RxInt videoZoomResetSignal = 0.obs;

  /// 打断信号：换坐标系（切视频 / 进出全屏）时让缩放层 stop() 掉进行中的复位动画，
  /// 否则那条动画还会在新画面上继续写缩放值。
  final RxInt videoZoomInterruptSignal = 0.obs;

  /// 是否正在进行双指捏合
  bool isPinchingVideo = false;

  /// 画面是否已被缩放/平移/旋转
  bool get isVideoZoomed =>
      (videoZoomScale.value - 1.0).abs() > 0.0001 ||
      videoZoomOffset.value != const Offset(0, 0) ||
      videoZoomRotation.value.abs() > 0.0001;

  /// 单指拖动类手势（进度/音量/亮度）是否应让位：
  /// - 双指捏合进行中始终让位；
  /// - 桌面端缩放后，鼠标拖动用于平移画面，因此让位进度/音量，避免与平移冲突；
  /// - 移动端缩放后单指手势保持原有行为（平移改由双指拖动），不让位。
  bool get shouldBlockSingleFingerGesture =>
      isPinchingVideo || (GetPlatform.isDesktop && isVideoZoomed);

  /// 由缩放层写入当前的缩放 / 平移 / 旋转
  void applyVideoZoom(double scale, Offset offset, double rotation) {
    videoZoomScale.value = scale;
    videoZoomOffset.value = offset;
    videoZoomRotation.value = rotation;
  }

  /// 请求带动画地还原画面（缩放层监听 [videoZoomResetSignal]）
  void requestResetVideoZoom() {
    if (!isVideoZoomed) return;
    videoZoomResetSignal.value++;
  }

  /// 立即还原画面（无动画），用于切换视频/全屏等场景
  void resetVideoZoomImmediately() {
    if (_isDisposed) return;
    videoZoomInterruptSignal.value++;
    isPinchingVideo = false;
    if (videoZoomScale.value != 1.0) {
      videoZoomScale.value = 1.0;
    }
    if (videoZoomOffset.value != const Offset(0, 0)) {
      videoZoomOffset.value = const Offset(0, 0);
    }
    if (videoZoomRotation.value != 0.0) {
      videoZoomRotation.value = 0.0;
    }
  }

  // 快进和后退时间设置
  final RxList<BufferRange> buffers = <BufferRange>[].obs; // 缓冲区段列表

  late AnimationController animationController;

  StreamSubscription<bool>? bufferingSubscription;
  StreamSubscription<Duration>? positionSubscription;
  StreamSubscription<Duration?>? durationSubscription;
  StreamSubscription<int?>? widthSubscription;
  StreamSubscription<int?>? heightSubscription;
  StreamSubscription<bool>? playingSubscription;
  StreamSubscription<Duration>? bufferSubscription;
  StreamSubscription<String>? errorSubscription; // 添加错误监听订阅
  StreamSubscription<dynamic>? repeatSettingSubscription; // 监听循环播放设置变更
  StreamSubscription<bool>? completedSubscription; // 监听播放结束（池内续播用）

  /// 一条播完之后做什么。由页面注入：controller 不认识路由，也不该认识视频池。
  /// 只有「池内续播」开着时才会被调用（见 `player.stream.completed` 那条订阅）。
  Future<void> Function()? onPlaybackCompleted;

  /// 正在换到池里的下一条。换页是异步的，这道一次性闸门挡住"连跳两条"。
  bool _advancingInQueue = false;
  StreamSubscription<dynamic>?
  continueInQueueSettingSubscription; // 监听「池内续播」设置变更
  StreamSubscription<PlayerLog>? mpvLogSubscription; // 监听 mpv 日志，用于捕获着色器渲染失败

  /// 当前真正下发给 mpv 的 Anime4K 预设 ID（空串表示未启用）
  String activeAnime4KPresetId = '';
  bool _isAutoDisablingAnime4K = false;

  Timer? _autoHideTimer;
  final _autoHideDelay = const Duration(seconds: 3); // 3秒后自动隐藏
  final RxBool _isInteracting = false.obs; // 是否正在交互（如拖动进度条）
  final RxBool _isHoveringToolbar = false.obs; // 是否正在悬浮在工具栏上
  final RxBool _isMouseHoveringPlayer = false.obs; // 是否鼠标悬浮在播放器上
  bool _isMouseHoverToolbarRevealSuppressed = false;
  Timer? _mouseMovementTimer; // 鼠标移动检测定时器

  // 是否显示进度预览
  final RxBool isSeekPreviewVisible = false.obs;
  // 预览位置
  final Rx<Duration> previewPosition = Duration.zero.obs;

  // 历史记录
  final HistoryRepository _historyRepository = HistoryRepository();

  // 添加一个新的变量来跟踪是否正在等待seek完成
  final RxBool isWaitingForSeek = false.obs;

  // 添加一个标志位，表示是否正在横向拖拽
  final RxBool isHorizontalDragging = false.obs;

  // 添加一个标志位，表示是否正在通过手势调节音量
  bool _isAdjustingVolumeByGesture = false;
  // 添加音量监听器的取消函数
  StreamSubscription<double>? _volumeListenerDisposer;

  // 在类的成员变量区域添加:
  final RxBool showResumePositionTip = false.obs;
  final Rx<Duration> resumePosition = Duration.zero.obs;
  Timer? _resumeTipTimer;

  // 在类成员变量区域添加画中画状态标识
  final RxBool isPiPMode = false.obs;

  // PiP 状态是全局的。路由栈里可能同时有多个视频详情页，如果谁都响应 enabled，
  // 非当前页的 controller 也会进入 PiP 并触发 player.play()。
  // 用一个“PiP 所有者”标记，确保只有触发 PiP 的那个 controller 响应 PiP enabled。
  static String? _pipOwnerKey;
  final String _pipControllerKey = UniqueKey().toString();
  bool _pipEnableInFlight = false;

  /// 系统推来的进出画中画事件，见 [_handlePiPStatus]。
  StreamSubscription<bool>? _pipModeSubscription;

  /// 谁设了「离开应用时自动进小窗」。系统里这个开关只有一份，所以和 [_pipOwnerKey]
  /// 一样是静态的。有两个来源：设置里的「回桌面自动进小窗」（[_syncPiPAutoEnter]，
  /// 条件满足就一直设着），以及 [enterPiPMode] 当场失败时的一次性兜底。
  static String? _pipAutoEnterOwnerKey;

  /// 设下去的那份宽高，和 [_pipAutoEnterOwnerKey] 是同一份系统状态。用来去重，
  /// 以及换片后宽高变了时重设。
  static (int, int)? _pipAutoEnterSize;

  /// 本页设的自动进小窗是不是 [enterPiPMode] 的一次性兜底：兜底进过一次就撤、
  /// 进来要补一次 play；设置开关设的两样都不做。
  bool _pipAutoEnterIsFallback = false;

  /// 「回桌面自动进小窗」开关、投屏状态、弹层数量的订阅，变了就 [_syncPiPAutoEnter]。
  StreamSubscription<dynamic>? _pipAutoEnterSettingSubscription;
  StreamSubscription<bool>? _pipAutoEnterCastingSubscription;
  StreamSubscription<int>? _pipAutoEnterOverlaySubscription;

  // 在MyVideoStateController类成员变量区域添加
  final RxBool isSlidingBrightnessZone = false.obs; // 是否在滑动亮度区域
  final RxBool isSlidingVolumeZone = false.obs; // 是否在滑动音量区域
  final RxBool isLongPressing = false.obs; // 是否在长按
  final RxDouble currentLongPressSpeed = 1.0.obs; // 长按时的当前播放速度（可通过滑动调整）
  final RxBool isShowingPlaybackSpeedInfo = false.obs; // 是否在显示倍速调整的临时提示

  // 节流相关变量
  Timer? _positionUpdateThrottleTimer;
  static const _positionUpdateThrottleInterval = Duration(
    milliseconds: 200,
  ); // 正常模式200ms节流间隔
  static const _longPressPositionUpdateInterval = Duration(
    milliseconds: 500,
  ); // 长按模式500ms节流间隔
  Duration _lastPosition = Duration.zero;

  // 在类成员变量区域添加
  Timer? _lockButtonHideTimer;
  final RxBool isLockButtonVisible = true.obs;

  /// 首次获取到 `videoInfo` 后再展示工具栏，避免在 loading 阶段误导用户可操作。
  bool _initialToolbarsShownAfterVideoInfoReady = false;

  // 添加 Dio CancelToken
  final CancelToken _cancelToken = CancelToken();
  // 添加 disposed 标志位
  bool _isDisposed = false;

  /// onInit 已经把代理（`http-proxy`）和 mpv 网络参数（超时、重连、缓冲上限）
  /// 设到播放器上了。[resetVideoInfo] 打开前等它，理由见那里。
  final Completer<void> _playerConfigApplied = Completer<void>();

  void _markPlayerConfigApplied() {
    if (!_playerConfigApplied.isCompleted) _playerConfigApplied.complete();
  }

  bool _isRouteCovered = false;
  // 添加随机ID用于节流key，避免与其他视频实例冲突
  late final String randomId;

  /// 播放提示中枢。mpv 日志、投屏与无源等提示统一收敛到这里，由播放器右上角的
  /// 胶囊呈现；不再走 SnackBar —— 那条路会盖住播放条并吞掉它的点击（issue #110）。
  late final PlayerNoticeCenter noticeCenter;

  /// 上一次判定「播放确实往前走了」时的位置基准，用于给 noticeCenter 报进展。
  Duration _lastPlaybackAdvanceMark = Duration.zero;

  /// 在线源打开失败后已经自动重试了几次（见 [_scheduleOpenFailureRetry]）。
  /// 播放真的往前走了、或用户在错误浮层上点了重试，才清零。
  int _openFailureRetries = 0;
  static const int _maxOpenFailureRetries = 3;

  /// 已确认在服务器上 404 的清晰度，探测换档时跳过。清零时机同上。
  final Set<String> _missingSourceLabels = <String>{};

  /// 正在探测地址状态：mpv 一次失败可能连报好几条，只探一次。
  bool _probingOpenFailure = false;

  // 添加倍速播放防抖定时器
  Timer? _speedChangeDebouncer;
  Timer? _bufferUpdateThrottleTimer;

  // 预览播放器相关变量
  Player? previewPlayer;
  VideoController? previewVideoController;
  Timer? _previewSeekThrottleTimer;
  Timer? _previewInitDebounceTimer;
  Timer? _previewAutoDisposeTimer;
  String? previewVideoUrl;
  final RxBool isPreviewPlayerReady = false.obs;
  StreamSubscription<Duration?>? previewDurationSubscription;
  StreamSubscription<bool>? previewPlayingSubscription;
  bool _isPreviewPlayerInitializing = false;
  bool _isPreviewPlayerReinitializeRequested = false;
  bool _isPreviewSeekInFlight = false;
  int _previewGeneration = 0;
  // 预览 seek 最新目标位置；定时器负责在限流窗口尾沿补发最终位置。
  Duration? _latestPreviewSeekPosition;
  int _seekGeneration = 0;

  // 滚动相关状态管理
  final RxDouble scrollRatio = 0.0.obs; // 滚动比例
  late final ScrollController scrollController = ScrollController();

  late final nestedScrollViewKey = GlobalKey<ExtendedNestedScrollViewState>();

  // 视频源过期管理
  Timer? _videoSourceExpirationTimer; // 视频源过期检查定时器
  DateTime? _currentVideoSourceExpireTime; // 视频源的过期时间（所有清晰度共享）

  // 播放器健康快照定时器（用于崩溃诊断）
  Timer? _healthSnapshotTimer;

  static const String _demuxerCacheStateProperty = 'demuxer-cache-state';
  bool _isDemuxerCacheStateObserved = false;
  bool _isLoadingSpeedObservationPending = false;
  bool _isCurrentMediaNetworkSource = false;
  bool _isCurrentMediaSourceOpening = false;
  int _mediaSourceGeneration = 0;
  int? _activeLoadingSpeedGeneration;

  String get videoLoadingSpeedText {
    final int? bytesPerSecond = videoLoadingSpeedBytesPerSecond.value;
    if (bytesPerSecond == null || bytesPerSecond <= 0) {
      return '';
    }
    return formatTransferRateForDisplay(bytesPerSecond);
  }

  static String formatTransferRateForDisplay(int bytesPerSecond) {
    const units = ['B/s', 'KB/s', 'MB/s', 'GB/s'];
    double size = bytesPerSecond.toDouble();
    int unitIndex = 0;

    while (size >= 1000 && unitIndex < units.length - 1) {
      size /= 1000;
      unitIndex++;
    }

    final String sizeText = size >= 10
        ? size.toStringAsFixed(0)
        : size.toStringAsFixed(1);
    return '$sizeText ${units[unitIndex]}';
  }

  @visibleForTesting
  static int? parseBytesPerSecond(dynamic rawValue) {
    if (rawValue == null) {
      return null;
    }
    if (rawValue is num) {
      return rawValue.isFinite ? rawValue.round() : null;
    }
    if (rawValue is String) {
      final String normalized = rawValue.trim();
      if (normalized.isEmpty) {
        return null;
      }
      final num? parsed = num.tryParse(normalized);
      if (parsed == null || !parsed.isFinite) {
        return null;
      }
      return parsed.round();
    }
    return null;
  }

  @visibleForTesting
  static int? parseDemuxerCacheStateLoadingSpeed(String value) {
    if (value.trim().isEmpty) {
      return null;
    }
    final dynamic decoded = json.decode(value);
    if (decoded is! Map<String, dynamic>) {
      return null;
    }
    return parseBytesPerSecond(decoded['raw-input-rate']);
  }

  void _updateVideoLoadingSpeed(int? bytesPerSecond) {
    if (_isDisposed ||
        isLocalVideoMode ||
        !_isCurrentMediaNetworkSource ||
        _isCurrentMediaSourceOpening ||
        _activeLoadingSpeedGeneration != _mediaSourceGeneration) {
      videoLoadingSpeedBytesPerSecond.value = null;
      return;
    }
    if (bytesPerSecond == null || bytesPerSecond <= 0) {
      videoLoadingSpeedBytesPerSecond.value = null;
      return;
    }
    videoLoadingSpeedBytesPerSecond.value = bytesPerSecond;
  }

  void _handleDemuxerCacheStateProperty(String value) {
    try {
      _updateVideoLoadingSpeed(parseDemuxerCacheStateLoadingSpeed(value));
    } catch (e) {
      _updateVideoLoadingSpeed(null);
      LogUtils.d('解析 demuxer-cache-state 失败: $e', 'MyVideoStateController');
    }
  }

  Future<void> _observePlayerLoadingSpeed() async {
    if (_isDisposed ||
        isLocalVideoMode ||
        !_isCurrentMediaNetworkSource ||
        player.platform is! NativePlayer ||
        _isDemuxerCacheStateObserved ||
        _isLoadingSpeedObservationPending) {
      return;
    }

    final NativePlayer nativePlayer = player.platform as NativePlayer;
    _isLoadingSpeedObservationPending = true;
    try {
      await nativePlayer.observeProperty(_demuxerCacheStateProperty, (
        String value,
      ) async {
        _handleDemuxerCacheStateProperty(value);
      });
      _isDemuxerCacheStateObserved = true;
    } catch (e) {
      LogUtils.w('注册播放器加载速率监听失败: $e', 'MyVideoStateController');
    } finally {
      _isLoadingSpeedObservationPending = false;
    }
  }

  Future<void> _unobservePlayerLoadingSpeed() async {
    if (player.platform is! NativePlayer) {
      _isDemuxerCacheStateObserved = false;
      _isLoadingSpeedObservationPending = false;
      _activeLoadingSpeedGeneration = null;
      videoLoadingSpeedBytesPerSecond.value = null;
      return;
    }

    final NativePlayer nativePlayer = player.platform as NativePlayer;
    try {
      if (_isDemuxerCacheStateObserved) {
        await nativePlayer.unobserveProperty(
          _demuxerCacheStateProperty,
          waitForInitialization: false,
        );
      }
    } catch (e) {
      LogUtils.w('取消播放器加载速率监听失败: $e', 'MyVideoStateController');
    } finally {
      _isDemuxerCacheStateObserved = false;
      _isLoadingSpeedObservationPending = false;
      _activeLoadingSpeedGeneration = null;
      videoLoadingSpeedBytesPerSecond.value = null;
    }
  }

  /// 当前正在播（或正在打开）的媒体地址。
  ///
  /// 只在 [_beginCurrentMediaSourceOpen] 里写 —— 那是本控制器**所有** `player.open`
  /// 的唯一收口点，所以这里不会漏掉任何一条播放路径（清晰度切换、无缝换源、
  /// 本地文件、稍后再看续播都走它）。
  String? currentMediaSource;

  int _beginCurrentMediaSourceOpen(String source) {
    currentMediaSource = source;
    final String? scheme = Uri.tryParse(source)?.scheme.toLowerCase();
    _isCurrentMediaNetworkSource = scheme == 'http' || scheme == 'https';
    _isCurrentMediaSourceOpening = true;
    // 本控制器所有的 player.open 都经过这里，因此这里是记录「媒体已发起打开」
    // 唯一可靠的收口点。见 [_hasIssuedMediaSourceOpen] 的说明。
    _hasIssuedMediaSourceOpen = true;
    videoLoadingSpeedBytesPerSecond.value = null;
    return ++_mediaSourceGeneration;
  }

  /// 当前视频是否已经发起过 `player.open`（成功或仍在进行中）。
  ///
  /// 存在的理由是一个真实且极易撞上的窗口：`resetVideoInfo` 返回之后
  /// [videoPlayerReady] **仍然是 false**（它要等 height 流回调才置位），而
  /// `_isStartingDeferredInitialPlayback` 这时已经释放。在这个窗口里再请求一次
  /// 首次播放，就会对同一个地址第二次 `player.open`——「正在添加监听器」从头再来，
  /// 转圈看起来永远不结束。
  ///
  /// 真机可稳定复现：关掉「首次进入自动播放」→ 点播放 → 加载转圈时再按一次空格。
  /// 打开失败时由 [_finishCurrentMediaSourceOpen] 复位，好让用户能重试。
  bool _hasIssuedMediaSourceOpen = false;

  void _finishCurrentMediaSourceOpen(
    int? generation, {
    required bool succeeded,
  }) {
    if (generation == null || generation != _mediaSourceGeneration) {
      return;
    }
    _isCurrentMediaSourceOpening = false;
    if (succeeded) {
      _activeLoadingSpeedGeneration = generation;
      _maybeHandOffToImmersive(generation);
    } else {
      // 打开失败：把标记收回去，否则用户再也发不起重试。
      _hasIssuedMediaSourceOpen = false;
      // 「按了空间播放正等着」的转圈同理收掉：这一下已经没有下文了。
      immersivePresentPending.value = false;
      _abortImmersiveSwitchIfPending('open failed');
      _isCurrentMediaNetworkSource = false;
      _activeLoadingSpeedGeneration = null;
    }
    videoLoadingSpeedBytesPerSecond.value = null;
  }

  /// 用户在详情页封面上点了「播放」——片源一就绪就交给空间播放器。
  bool _immersiveRequested = false;

  /// 沉浸场景此刻可用（Quest 且场景活着）。standard 变体恒为 false。
  bool get _xrImmersiveAvailable =>
      Get.isRegistered<XrImmersiveService>() &&
      Get.find<XrImmersiveService>().available.value;

  /// 「按下了封面上的播放、幕布还没接手」这段窗口，给封面那枚钮转圈用。
  ///
  /// ⛔ 这段**不是一个 await 能盖住的**：片源没打开时这一下只是排了个队
  /// （[requestInitialPlayback] → 取详情 / 取源 → 打开 → 收口点才交出去），
  /// `presentInImmersive()` 的 future 早就 return 了。所以状态挂在控制器上，
  /// 由真正的交付点（[_handOffToImmersive]）和失败点（[_finishCurrentMediaSourceOpen]）
  /// 收回来；「这条片子根本播不了」那一族由页面侧连同 [isPlaybackBlocked] 一起判
  /// （错误页一出现，转圈自然不再画）。
  final RxBool immersivePresentPending = false.obs;

  /// 详情页封面上的「播放」：把当前视频交给空间播放器。
  ///
  /// 片源已经打开就直接交；还没打开（Quest 上首次进入不自动起播）就先走
  /// [requestInitialPlayback]，打开完成的收口点会把它交出去。
  Future<void> presentInImmersive() async {
    if (_isDisposed) return;
    _immersiveRequested = true;
    immersivePresentPending.value = true;
    final url = currentMediaSource;
    if (url != null &&
        url.isNotEmpty &&
        Get.isRegistered<XrImmersiveService>()) {
      _immersiveHandOffGeneration = _mediaSourceGeneration;
      await _handOffToImmersive(Get.find<XrImmersiveService>(), url);
      return;
    }
    await requestInitialPlayback();
  }

  /// 已经交给空间播放器的那一代媒体源。同一条片子只交一次；换清晰度 / 换源会生成
  /// 新的一代，届时再交一次（沉浸侧按 url 判断是否同一条片，不会重载）。
  int? _immersiveHandOffGeneration;

  /// Quest 上：片源一打开就交给空间播放器，面板里的播放器暂停让位。
  ///
  /// 收口在 [_finishCurrentMediaSourceOpen]（所有 `player.open` 的唯一出口），所以
  /// 清晰度切换、无缝换源、本地文件、续播全都会经过这里。
  /// 露出条件只问「沉浸场景在不在」（standard 变体永远 false），不问设备。
  void _maybeHandOffToImmersive(int generation) {
    if (_immersiveHandOffGeneration == generation) return;
    if (!Get.isRegistered<XrImmersiveService>()) return;
    final xr = Get.find<XrImmersiveService>();
    if (!xr.available.value) return;
    // Quest 上详情页的播放器区域是一张封面 + 播放钮：用户没点播放、也不是从「接着看」
    // 换片进来（forceAutoPlay）的，片源开了也不交出去。
    if (!forceAutoPlay && !_immersiveRequested) return;
    final url = currentMediaSource;
    if (url == null || url.isEmpty) return;
    _immersiveHandOffGeneration = generation;
    unawaited(_handOffToImmersive(xr, url));
  }

  /// 交付的唯一出入口：无论成没成，出来时封面上的转圈都要收掉
  /// （见 [immersivePresentPending]）。
  Future<void> _handOffToImmersive(XrImmersiveService xr, String url) async {
    try {
      await _presentToImmersive(xr, url);
    } finally {
      immersivePresentPending.value = false;
    }
  }

  Future<void> _presentToImmersive(XrImmersiveService xr, String url) async {
    final generation = _mediaSourceGeneration;
    // 清晰度清单：在线各档 + 本机已下载完成、文件真在的各档。当前档有本地文件就用本地
    // 文件播（省下等网络的时间，用户 2026-09-05 要求），面板上也能在各档之间切。
    final sources = await _immersiveSources();
    if (_isDisposed || generation != _mediaSourceGeneration) return;
    // 清晰度按用户偏好（2D 底栏 / 沉浸面板上一次选的那档，都落在 DEFAULT_QUALITY_KEY）
    // 匹配：精确 → 向下最接近 → 都没有就最低档。本地文件优先在 [_immersiveSources] 里已经
    // 按档顶掉了在线地址。
    final preferred = (_configService[ConfigKey.DEFAULT_QUALITY_KEY] as String?)
        ?.trim();
    final chosen = pickPreferredSource(
      sources,
      preferred == null || preferred.isEmpty
          ? currentResolutionTag.value
          : preferred,
    );
    final currentLabel = chosen?.label ?? currentResolutionTag.value ?? '';
    // ⛔ 位置：面板里的播放器在 Quest 上不起播，`currentPosition` 多半还是 0；
    // 历史进度躺在 `_deferredInitialPlaybackPosition` 里，要把它交出去沉浸端才能续播。
    final position = currentPosition > Duration.zero
        ? currentPosition
        : _deferredInitialPlaybackPosition;
    videoPlaying.value = false;
    await player.pause();
    if (_isDisposed || generation != _mediaSourceGeneration) return;
    final ok = await xr.present(
      url: chosen?.url ?? url,
      format: vrFormatForImmersive,
      title: videoInfo.value?.title?.trim() ?? '',
      author: videoInfo.value?.user?.name ?? '',
      videoId: videoId,
      mediaId: immersiveMediaId,
      localLibraryItemId: localLibraryItemId,
      localPath: localVideoPath,
      localTask: localVideoTask,
      localAllQualityTasks: localVideoAllQualityTasks,
      formatKey: vrOverrideKey,
      width: sourceVideoWidth.value,
      height: sourceVideoHeight.value,
      positionMs: position.inMilliseconds,
      sources: sources,
      sourceLabel: currentLabel,
    );
    LogUtils.i(
      '空间播放提交结果 committed=$ok mediaId=$immersiveMediaId',
      'MyVideoStateController',
    );
    if (_isDisposed) return;
    if (!ok && _immersiveHandOffGeneration == generation) {
      _immersiveHandOffGeneration = null;
    }
  }

  /// 交给空间播放器的清晰度清单。
  ///
  /// 在线各档来自 [videoResolutions]；本地那份查下载库里**这条视频**完成了的任务，
  /// 逐个 stat 文件（下载页删过、系统清过缓存都可能让记录还在文件没了）。同一档有本地
  /// 文件就用本地地址顶掉在线地址；只有本地没有在线的档（本地模式）也列进去。
  /// 在线视频的 [quality] 档已经下载好时，实际该打开的本地文件；没下载 / 原片
  /// 不在时为 null（调用方照旧走在线直链）。
  ///
  /// 这一档有现成的补帧版就用补帧版，与本机播放「默认看补帧版」同一口径
  /// （[FrameInterpService.preferredPlaybackPath]）。补帧版被用户在外面删掉时，
  /// 那边现问一次文件在不在、不在就退回原下载文件。
  Future<String?> _downloadedPlaybackPath(String quality) async {
    final id = videoId;
    if (id == null) return null;
    final savePath = await Get.find<DownloadService>()
        .getCompletedVideoLocalPath(id, quality);
    if (savePath == null) return null;
    return FrameInterpService.preferredPlaybackPath(savePath);
  }

  /// 本地多清晰度时，某一档该打开的文件。
  ///
  /// 正在播的是补帧成品（默认就是它，见 FrameInterpService.preferredPlaybackPath）
  /// 时，各档也换成各自的补帧成品——否则清晰度面板标着原片那档、刷新 / 出错重试
  /// / 切档 / 进沉浸都会悄悄退回原片。用户点的是「播放原视频」时不换。
  String _qualityPlaybackPath(String savePath) {
    final playing = localVideoPath;
    final interp = FrameInterpService.maybe;
    if (playing == null || interp == null) return savePath;
    if (!interp.isInterpolatedOutput(playing)) return savePath;
    return FrameInterpService.preferredPlaybackPath(savePath);
  }

  Future<List<XrMediaSource>> _immersiveSources() async {
    final byLabel = <String, XrMediaSource>{};
    for (final r in videoResolutions) {
      if (r.url.isEmpty) continue;
      byLabel[r.label] = XrMediaSource(
        label: r.label,
        url:
            isLocalVideoMode &&
                !r.url.startsWith('file://') &&
                !r.url.startsWith('content://') &&
                // NAS 条目的网关地址本来就是 URL，再套 Uri.file 就成了死路径。
                !r.url.startsWith('http://') &&
                !r.url.startsWith('https://')
            ? Uri.file(r.url).toString()
            : r.url,
        local: isLocalVideoMode,
      );
    }
    final id = videoId;
    if (id != null && id.isNotEmpty && Get.isRegistered<DownloadService>()) {
      try {
        final tasks = await DownloadService.to.repository.getVideoTasksByMedia(
          id,
        );
        for (final task in tasks) {
          if (task.status != DownloadStatus.completed) continue;
          if (task.extData?.type != DownloadTaskExtDataType.video) continue;
          final ext = VideoDownloadExtData.fromJson(task.extData!.data);
          final quality = ext.quality?.trim();
          if (quality == null || quality.isEmpty) continue;
          final path = _qualityPlaybackPath(task.savePath);
          if (path.isEmpty || !File(path).existsSync()) continue;
          byLabel[quality] = XrMediaSource(
            label: quality,
            url: Uri.file(path).toString(),
            local: true,
          );
        }
      } catch (e) {
        LogUtils.d('查本地清晰度失败: $e', 'MyVideoStateController');
      }
    }
    // 从高到低排，「向下降级」按位置找。
    final sorted = CommonUtils.sortVideoResolutionsByQuality([
      for (final s in byLabel.values)
        VideoResolution(label: s.label, url: s.url),
    ]);
    return [for (final r in sorted) byLabel[r.label]!];
  }

  /// 本页是沉浸面板点「下一条」换进来的（forceAutoPlay）却打不开：让幕布收掉「正在加载下一条」、
  /// 把老片放回去。不然要等原生那只 45s 看门狗。
  void _abortImmersiveSwitchIfPending(String reason) {
    if (!forceAutoPlay || !Get.isRegistered<XrImmersiveService>()) return;
    // 已经交出去了：换片由原生的预加载接管（失败它自己放老片回去），这里再喊停会掐掉在途的预加载。
    if (_immersiveHandOffGeneration != null || _immersiveSwitchAborted) return;
    final xr = Get.find<XrImmersiveService>();
    if (!xr.available.value) return;
    final id = immersiveMediaId;
    _immersiveSwitchAborted = true;
    LogUtils.w(
      '换进来的片子打不开，通知幕布放弃换片 videoId=$id reason=$reason',
      'MyVideoStateController',
    );
    unawaited(xr.abortSwitch(mediaId: id, reason: reason));
  }

  bool _immersiveSwitchAborted = false;
  final List<Worker> _immersiveSwitchWorkers = <Worker>[];

  /// 「这条播不了」的所有来源收成一处喊停（[isPlaybackBlocked]：详情失败 / 视频源失败 / 外站视频）。
  ///
  /// ⛔ 原先只有「取详情」的两个 catch 里手写了喊停：详情拿到了、**视频源**却取失败 / 没有可播档 /
  /// 是外站视频时没人通知原生，幕布上的老片就一直停在「正在加载下一条」，干等 45s 看门狗。
  /// 以后新增的错误出口只要落到这几个 Rx 上就自动覆盖，别再一处处补调用。
  void _setupImmersiveSwitchAbortWatchers() {
    if (!forceAutoPlay) return;
    void check(Object? _) {
      if (_isDisposed || !isPlaybackBlocked) return;
      _abortImmersiveSwitchIfPending(
        videoSourceErrorMessage.value ??
            (videoInfo.value?.isExternalVideo == true ? 'external video' : ''),
      );
    }

    _immersiveSwitchWorkers.addAll([
      rxEver<Widget?>(mainErrorWidget, check),
      rxEver<String?>(videoSourceErrorMessage, check),
      rxEver<video_model.Video?>(videoInfo, check),
    ]);
    check(null);
  }

  void _disposeImmersiveSwitchAbortWatchers() {
    for (final w in _immersiveSwitchWorkers) {
      w.dispose();
    }
    _immersiveSwitchWorkers.clear();
  }

  /// 空间播放器被服务端拒了（直链 `expires` 到期）：与定时刷新同一条路，立刻重取清单再推回去。
  /// 只接本页这条；同一时刻只跑一次刷新（[_isRefreshingVideoSource]），原生侧也只会为一条片子问一次。
  void _onImmersiveSourceExpired(String expiredVideoId) {
    if (_isDisposed || expiredVideoId != videoId) return;
    LogUtils.w('空间播放器报播放地址过期，立即刷新片源', 'MyVideoStateController');
    unawaited(_refreshVideoSourceBeforeExpiration());
  }

  /// 刷新后的清晰度清单推给空间播放器（幕布上正放的是本页这条时）。
  ///
  /// 2D 那条路是 `_switchToRefreshedUrl` 重开面板里的播放器；Quest 上面板播放器不起播
  /// （`videoPlayerReady` 恒为 false），于是过期处理在这里补上：原生按当前那一档换到新地址、接着当前位置放。
  Future<void> _pushRefreshedSourcesToImmersive() async {
    if (_isDisposed || !Get.isRegistered<XrImmersiveService>()) return;
    final xr = Get.find<XrImmersiveService>();
    final id = immersiveMediaId;
    if (xr.nowPlayingId != id) return;
    final sources = await _immersiveSources();
    if (_isDisposed) return;
    await xr.updateSources(mediaId: id, sources: sources);
  }

  /// 空间播放器结束（返回应用 / 换片 / 退出场景）：把最后位置接回面板里的播放器，
  /// 观看历史随页面关闭时的常规路径一起保存。换过片就跳到那条视频的页面。
  void _onImmersiveEnded(String endedMediaId, int positionMs, int durationMs) {
    if (_isDisposed) return;
    // 不是本页这条的 ended 由 XrImmersiveService 自己处置（回写历史 / 必要时导航），这里不管。
    if (endedMediaId != immersiveMediaId) return;
    final target = Duration(milliseconds: positionMs);
    currentPosition = target;
    if (durationMs > 0) {
      totalDuration.value = Duration(milliseconds: durationMs);
    }
    _saveLocalLibraryProgress(target, totalDuration.value, flush: true);
    unawaited(player.seek(target));
  }

  MyVideoStateController(
    this.videoId, {
    this.extData,
    this.forceAutoPlay = false,
    this.initialVideoInfo,
    this.fullscreenHandoff,
    this.playbackQueueRef,
  }) : isLocalVideoMode = false,
       localVideoPath = null,
       localVideoTask = null,
       localVideoAllQualityTasks = const [],
       localLibraryItemId = null;

  /// 本地视频播放模式构造函数
  /// [localPath] 本地视频文件路径
  /// [task] 下载任务信息（可选，从下载任务进入时传入）
  /// [allQualityTasks] 同一视频的所有已下载清晰度任务列表（可选）
  ///
  /// [localLibraryItemId] 只有**本地库**那条路会给（扫描建库出来的文件）：它是
  /// 记进度、认身份的那把钥匙，见字段说明。下载任务与外部文件打开的本地播放不传。
  ///
  /// [forceAutoPlay] 与 [fullscreenHandoff] 是给「接着看」的下载池用的：从池里
  /// 换到下一条已下载的片子时，和在线那条路一样要直接开播、并且把全屏状态接过
  /// 来（没有交接就会先以非全屏渲染一帧，桌面端还会把全屏窗口几何错记成"进
  /// 全屏前的尺寸"）。手动点开一条下载任务时两者都是默认值，行为不变。
  MyVideoStateController.forLocalVideo({
    required String localPath,
    DownloadTask? task,
    List<DownloadTask>? allQualityTasks,
    this.localLibraryItemId,
    this.forceAutoPlay = false,
    this.fullscreenHandoff,
  }) : videoId = task != null
           ? VideoDownloadExtData.fromJson(task.extData!.data).id
           : null,
       extData = null,
       initialVideoInfo = null,
       playbackQueueRef = null,
       isLocalVideoMode = true,
       localVideoPath = localPath,
       localVideoTask = task,
       localVideoAllQualityTasks = allQualityTasks ?? [];

  @override
  void onInit() async {
    super.onInit();
    LocalMediaDerivationService.maybe?.pauseBackground(); // 与 onClose 成对
    _isDisposed = false; // 初始化时确保标志位为 false
    // 「被别的页面盖住就收尾」那道监控要认得本页，见 [PageDepartureGuard]。
    PageDepartureGuard.attach(this);
    if (Get.isRegistered<XrImmersiveService>()) {
      final xr = Get.find<XrImmersiveService>();
      xr.onImmersiveEnded = _onImmersiveEnded;
      xr.onImmersiveEndedMediaId = immersiveMediaId;
      xr.onSourceRefreshRequested = _onImmersiveSourceExpired;
      xr.onSourceRefreshRequestedMediaId = immersiveMediaId;
      xr.onVrFormatPicked = _onImmersiveVrFormatPicked;
      // 可用性是缓存值，进页面刷一次，好让第一条片源打开时就能判断要不要交出去。
      unawaited(xr.refreshAvailability());
    }
    final rememberScreenFitMode =
        _configService[ConfigKey.REMEMBER_SCREEN_FIT_MODE_KEY] == true;
    if (rememberScreenFitMode) {
      final storedMode =
          _configService[ConfigKey.DEFAULT_SCREEN_FIT_MODE_KEY] as String;
      final parsedMode = initialPlayerScreenFitMode(
        rememberScreenFitMode: rememberScreenFitMode,
        storedMode: storedMode,
      );
      screenFitMode.value = parsedMode;
      if (storedMode != parsedMode.name) {
        LogUtils.w(
          '无效的默认画面尺寸配置: $storedMode，已恢复为 ${parsedMode.name}',
          'MyVideoStateController',
        );
        _configService[ConfigKey.DEFAULT_SCREEN_FIT_MODE_KEY] = parsedMode.name;
      }
    }
    // 应用默认播放倍速：新视频按用户配置的默认倍速起播（1.0 表示正常速度）
    playerPlaybackSpeed.value =
        (_configService[ConfigKey.DEFAULT_PLAYBACK_SPEED_KEY] as double)
            .clamp(0.1, 4.0)
            .toDouble();
    // 生成随机ID用于节流key
    randomId =
        '${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(1000000)}';
    noticeCenter = PlayerNoticeCenter(
      tag: 'MyVideoStateController',
      // 必须直接读播放器的位置：本类的 currentPosition 在 seek / 拖动期间是刻意冻住的，
      // 拿它记「问题出现在第几秒」会全部落在同一个时间点上。
      currentPosition: () => player.state.position,
      isSuppressed: () => _isDisposed || isPiPMode.value,
      // 本地文件 / content:// 一律不是网络源，「请检查网络」对它们毫无意义。
      isNetworkSource: () => _isCurrentMediaNetworkSource,
    );
    LogUtils.i(
      '初始化 MyVideoStateController，videoId: $videoId (RSS: ${LogUtils.currentRssMb()}MB)',
      'MyVideoStateController',
    );
    _initVrFormatTracking();
    _setupImmersiveSwitchAbortWatchers();
    try {
      // 添加生命周期观察者
      WidgetsBinding.instance.addObserver(this);
      LogUtils.d('已添加生命周期观察者', 'MyVideoStateController');

      if (GetPlatform.isAndroid) {
        _pipModeSubscription = AndroidPip.modeChanges.listen(_handlePiPStatus);
        // 新开一个详情页就撤掉上一页留下的自动进小窗，否则回桌面缩进小窗的是这一页。
        // 设置开着的话，本页开播时会由 [_syncPiPAutoEnter] 重新设上。
        unawaited(_disarmPiPAutoEnter(onlyMine: false));
      }

      // 动画
      animationController = AnimationController(
        duration: const Duration(milliseconds: 140),
        reverseDuration: const Duration(milliseconds: 120),
        vsync: this,
      );
      LogUtils.d('已初始化 animationController', 'MyVideoStateController');

      // 工具栏显隐已改为淡入淡出（直接以 animationController 作为不透明度），
      // 原先的 top/bottomBarAnimation 位移动画随之移除。
      if (isLocalVideoMode) {
        // 本地播放模式：保持原行为，初始显示工具栏
        animationController.forward();
        if (!_configService[ConfigKey.DEFAULT_KEEP_VIDEO_TOOLBAR_VISABLE]) {
          // 添加自动隐藏工具栏的定时器
          _resetAutoHideTimer();
          // 添加自动隐藏锁定按钮的定时器
          _lockButtonHideTimer = Timer(const Duration(seconds: 3), () {
            if (isToolbarsLocked.value) {
              isLockButtonVisible.value = false;
            }
          });
        }
      } else {
        // 在线模式：在视频信息未获取前仅显示 loading（避免用户误以为可控制）
        animationController.value = 0.0;
        isLockButtonVisible.value = false;
      }

      // ⛔ 全屏接力必须**在 onInit 里同步接手**会话，不能等 enterFullscreen()。
      //
      // 旧页销毁时会 release，release 发现「原生全屏还开着但没人在里面演出」
      // 就会当作孤儿会话收掉——把用户踢出全屏。而 enterFullscreen() 是异步的
      // （中间还 await 了一次 resolve），等它跑完再登记，接力就成了空窗。
      // 窗口几何快照归会话所有，不必再从交接件里往回抄。
      if (fullscreenHandoff?.nativeFullscreenActive == true) {
        DesktopNativeFullscreen.acquire(this);
      }

      // 初始化 VideoController
      player = LivePlayers.create(
        label: '详情主播放器',
        configuration: PlayerConfiguration(
          bufferSize: _getBufferSize(), // 根据配置设置缓冲区大小
          title: 'i_iwara Video Player',
          // 启用异步模式以提高性能
          // 注意：在 macOS 上开启 async: true 可能会导致热重启时崩溃，因此在调试模式下关闭
          async: !kDebugMode,
          // 设置合适的协议白名单
          protocolWhitelist: const [
            'file',
            'http',
            'https',
            'tcp',
            'tls',
            'crypto',
            'hls',
            'applehttp',
            'udp',
            'rtp',
            'data',
            'httpproxy',
            'content', // Android content:// URI 支持
            'fd', // 处理某些设备上 content:// 转 fd:// 的场景
          ],
        ),
      );

      videoController = VideoController(
        player,
        configuration: VideoControllerConfiguration(
          enableHardwareAcceleration:
              _configService[ConfigKey.ENABLE_HARDWARE_ACCELERATION],
          hwdec: _configService[ConfigKey.ENABLE_HARDWARE_ACCELERATION]
              ? _configService[ConfigKey.HARDWARE_DECODING]
              : null,
          // 添加Android平台特定配置来减少ImageReader缓冲区压力
          // androidAttachSurfaceAfterVideoParameters: false,
        ),
      );

      // 播放中切换“循环播放”开关时，立即同步到当前播放器实例
      repeatSettingSubscription = _configService.settings[ConfigKey.REPEAT_KEY]!
          .listen((_) async {
            if (_isDisposed) return;
            await _applyRepeatMode();
          });

      // 「池内续播」会让循环失效，所以它变了也得重新下发一次播放模式——
      // 只监听 REPEAT_KEY 的话，用户在播放中打开续播，mpv 里那份 single 循环
      // 还会留着，一条播完先自己重播一遍再被换掉。
      continueInQueueSettingSubscription = _configService
          .settings[ConfigKey.CONTINUE_IN_QUEUE_KEY]!
          .listen((_) async {
            if (_isDisposed) return;
            await _applyRepeatMode();
          });

      // 「回桌面自动进小窗」开关、投屏状态、弹层数量一变就重算（挂在 player 建好之后：
      // 判据要读 player.state.playing）。
      if (GetPlatform.isAndroid) {
        _pipAutoEnterSettingSubscription = _configService
            .settings[ConfigKey.AUTO_ENTER_PIP_ON_LEAVE_KEY]!
            .listen((_) => _syncPiPAutoEnter());
        _pipAutoEnterCastingSubscription = _castService.isCasting.listen(
          (_) => _syncPiPAutoEnter(),
        );
        _pipAutoEnterOverlaySubscription = OverlayTracker
            .instance
            .overlayCountChanges
            .listen((_) => _syncPiPAutoEnter());
      }

      // 添加滚动监听器
      scrollController.addListener(_scrollListener);

      // 移动端初始化音量控制器
      if (GetPlatform.isAndroid || GetPlatform.isIOS) {
        volumeController = VolumeController.instance;
        volumeController?.showSystemUI = false;
        _bindSystemVolumeListener();
      }

      // 本地视频模式：直接初始化本地视频播放，不需要网络请求
      // 注意：需要先初始化本地视频，但不能 return，后面还有通用配置需要应用
      bool shouldSkipOnlineVideoInit = false;
      if (isLocalVideoMode) {
        _initLocalVideoPlayback();
        shouldSkipOnlineVideoInit = true;
      }

      if (!shouldSkipOnlineVideoInit && videoId == null) {
        mainErrorWidget.value = CommonErrorWidget(
          text: slang.t.videoDetail.videoIdIsEmpty,
          children: [
            ElevatedButton(
              onPressed: () => AppService.tryPop(),
              child: Text(slang.t.common.back),
            ),
          ],
        );
        return;
      }

      // 在线视频模式的初始化逻辑
      if (!shouldSkipOnlineVideoInit) {
        if (initialVideoInfo != null) {
          videoInfo.value = initialVideoInfo!;
          _showInitialToolbarsAfterVideoInfoReadyIfNeeded();
        }

        if (videoId != null &&
            initialVideoInfo != null &&
            (initialVideoInfo!.fileUrl != null ||
                initialVideoInfo!.isExternalVideo)) {
          _cacheManager.cacheVideoInfo(videoId!, initialVideoInfo!);
        }

        // 使用 WidgetsBinding.instance.addPostFrameCallback 确保基础设置完成
        // WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_isDisposed) {
          fetchVideoDetail(videoId!);
          // 处理从oreno3d传入的详情信息
          _handleOreno3dExtData();
        }
        // });
      }

      // 音量初始化逻辑
      if (GetPlatform.isAndroid || GetPlatform.isIOS) {
        // 更新配置为当前的系统音量
        double currentVolume = await volumeController?.getVolume() ?? 0.4;
        _configService.setSetting(
          ConfigKey.VOLUME_KEY,
          currentVolume,
          save: true,
        );
        LogUtils.d('使用系统音量: $currentVolume', 'MyVideoStateController');
      } else {
        // 桌面平台：根据“记住音量”配置决定使用上次音量还是默认音量（仅 PC 生效）
        bool keepLastVolume = _configService[ConfigKey.KEEP_LAST_VOLUME_KEY];
        if (keepLastVolume) {
          double lastVolume = _configService[ConfigKey.VOLUME_KEY];
          setVolume(lastVolume, save: false);
          LogUtils.d('使用记住的音量: $lastVolume', 'MyVideoStateController');
        } else {
          double defaultVolume = 1;
          setVolume(defaultVolume, save: false);
          LogUtils.d('使用默认音量: $defaultVolume', 'MyVideoStateController');
        }
      }

      // 设置亮度
      setDefaultBrightness();

      // 想办法让native player默认走系统代理（仅在线视频需要）
      if (!isLocalVideoMode &&
          player.platform is NativePlayer &&
          _configService[ConfigKey.USE_PROXY]) {
        bool useProxy = _configService[ConfigKey.USE_PROXY];
        String proxyUrl = _configService[ConfigKey.PROXY_URL];
        LogUtils.i(
          '使用代理: $useProxy, 代理地址: $proxyUrl',
          'MyVideoStateController',
        );
        if (useProxy && proxyUrl.isNotEmpty) {
          // 如果是以 https 开头的地址，需要转换为 http
          var finalProxyUrl = proxyUrl;
          if (proxyUrl.startsWith('https://')) {
            finalProxyUrl = proxyUrl.replaceFirst('https://', 'http://');
          }
          // 如果没有以 http 开头，需要加上 http://
          if (!proxyUrl.startsWith('http://')) {
            finalProxyUrl = 'http://$proxyUrl';
          }
          (player.platform as dynamic).setProperty('http-proxy', finalProxyUrl);
        }
      }

      // 应用音视频配置
      await _applyPlayerConfiguration();
      _markPlayerConfigApplied();

      // 自动全屏：监听「详情页信息就位 / 这个视频播不了」的三个来源
      _setupAutoFullscreenWatchers();

      // 启动显示时间更新定时器
      _startDisplayTimer();

      // 启动健康快照定时器（用于崩溃诊断）
      _startHealthSnapshotTimer();
    } catch (e) {
      LogUtils.e('初始化失败: $e', tag: 'MyVideoStateController', error: e);
      if (!_isDisposed) {
        String errorMessage = CommonUtils.parseExceptionMessage(e);
        mainErrorWidget.value = CommonErrorWidget(
          text: errorMessage,
          children: [
            ElevatedButton(
              onPressed: () => AppService.tryPop(),
              child: Text(slang.t.common.back),
            ),
          ],
        );
      }
    } finally {
      // 半路失败、提前 return 也要放行：不然等着打开的那一路会永远挂住。
      _markPlayerConfigApplied();
    }
  }

  /// 把播放进度报给「稍后再看」。
  ///
  /// 判定与前台闸门都在 [WatchLaterService.reportPlaybackProgress] 里，这里只
  /// 负责喂数据；不在稍后再看里的视频，那边按 item_id 更新 0 行，无副作用。
  void _reportWatchLaterProgress(Duration position) {
    final id = videoId;
    if (id == null || id.isEmpty || isLocalVideoMode) return;
    final total = totalDuration.value;
    if (total <= Duration.zero) return;
    try {
      WatchLaterService.to.reportPlaybackProgress(
        videoId: id,
        position: position,
        duration: total,
      );
    } catch (e) {
      // 稍后再看是个附属能力，它出问题不该影响播放。
      LogUtils.w('上报稍后再看进度失败: $e', 'MyVideoStateController');
    }
  }

  // ==================== 本地库进度（local_media_progress） ====================
  //
  // ⛔ 这一整块**不能**复用 `video_playback_history`：那张表按 Iwara videoId 记、
  // 跟着浏览历史一起删（删历史就忘掉进度）。而本地文件最该记住的恰恰是
  // 「两周后回来接着看第 3 集」（本地文件不会消失，线上视频会）。
  // 所以走 v23 的 `local_media_progress`：显式 `completed` 列，**永不清理**。

  LocalMediaRepository? _localLibraryRepositoryCache;

  /// 只有本地库来源才有仓储；下载任务 / 外部文件打开的本地播放不落这张表。
  LocalMediaRepository? get _localLibraryRepository {
    final id = localLibraryItemId;
    if (id == null || id.isEmpty) return null;
    try {
      return _localLibraryRepositoryCache ??= LocalMediaRepository();
    } catch (e) {
      LogUtils.w('本地库仓储不可用: $e', 'MyVideoStateController');
      return null;
    }
  }

  /// 上一次落库的时间戳，节流用。
  DateTime? _lastLocalProgressWriteAt;

  /// 这条本地文件上次看到哪儿了。已看完的从头开始（否则一进来就跳到最后几秒）。
  Duration _resolveLocalLibraryResumePosition() {
    if (_configService[ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS] != true) {
      return Duration.zero;
    }
    final repository = _localLibraryRepository;
    if (repository == null) return Duration.zero;
    try {
      final row = repository.getProgress(localLibraryItemId!);
      if (row == null || row.completed) return Duration.zero;
      // 与在线那条路同一个手法：往回退 4 秒，接得上话头。
      final total = row.durationMs;
      final target = row.positionMs - 4000;
      if (target <= 0) return Duration.zero;
      return Duration(
        milliseconds: total != null && total > 0
            ? target.clamp(0, total)
            : target,
      );
    } catch (e) {
      LogUtils.w('读取本地库进度失败: $e', 'MyVideoStateController');
      return Duration.zero;
    }
  }

  /// 把进度写回本地库。
  ///
  /// [flush] 为真时无视节流（页面收尾那一次必须落）。播放中每 5 秒落一次：
  /// 这是本地 sqlite 的一次 upsert，没有网络，而**进程被杀是常态**
  /// （Android 后台回收 / Quest 摘下头显），只在 dispose 里写等于把绝大多数
  /// 观看进度交给运气。
  void _saveLocalLibraryProgress(
    Duration position,
    Duration duration, {
    bool flush = false,
  }) {
    // ⛔ 写和读走**同一道开关**。只在读那头判的话，用户关掉「记录并恢复播放进度」
    // 之后行为是"不再续播了"（对），但 `local_media_progress` 仍在一条条累积——
    // 而这张表按设计是**永不清理**的，且它会以进度条的形式显示在「接着看」的每一行上。
    // 用户既没法解释那些进度条是哪来的，也没有任何入口能清掉它们。
    if (_configService[ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS] != true) {
      return;
    }
    final repository = _localLibraryRepository;
    if (repository == null) return;
    if (duration <= Duration.zero) return;

    final now = DateTime.now();
    if (!flush) {
      final last = _lastLocalProgressWriteAt;
      if (last != null && now.difference(last) < const Duration(seconds: 5)) {
        return;
      }
    }
    _lastLocalProgressWriteAt = now;

    final positionMs = position.inMilliseconds;
    final durationMs = duration.inMilliseconds;
    // 「看完」：≥90%，或者只剩不到 10 秒（片尾字幕、结尾静帧都会让用户在到达
    // 100% 之前就离开）。
    //
    // ⛔ 后半条**只对长于一分钟的片子成立**：一段 9 秒的短片，位置 0 的时候
    // "剩余不到 10 秒"就已经为真了——一打开就被记成看完，下次点开还从头放，
    // 而列表上却画着满格进度。短片只认 90% 那一条。
    final nearEnd = durationMs > 60000 && durationMs - positionMs < 10000;
    final completed = positionMs >= durationMs * 0.9 || nearEnd;
    try {
      repository.saveProgress(
        itemId: localLibraryItemId!,
        // 看完的那一条位置归零：下次点开是从头放，而"看过"由 completed 列说。
        positionMs: completed ? 0 : positionMs,
        durationMs: durationMs,
        completed: completed,
      );
    } catch (e) {
      // 记进度是附属能力，它出问题不该影响播放。
      LogUtils.w('保存本地库进度失败: $e', 'MyVideoStateController');
    }
  }

  /// 视频正常打开了：如果之前被标过失效（比如撞上一次瞬时 404），摘掉标记。
  void _clearWatchLaterInvalid() {
    final id = videoId;
    if (id == null || id.isEmpty || isLocalVideoMode) return;
    try {
      WatchLaterService.to.clearInvalid(id, WatchLaterItemType.video);
    } catch (e) {
      LogUtils.w('清除稍后再看失效标记失败: $e', 'MyVideoStateController');
    }
  }

  /// 撞到「私有无权限 / 已删除」时，把稍后再看里的这一条标成失效。
  void _markWatchLaterInvalid() {
    final id = videoId;
    if (id == null || id.isEmpty || isLocalVideoMode) return;
    try {
      WatchLaterService.to.markInvalid(id, WatchLaterItemType.video);
    } catch (e) {
      LogUtils.w('标记稍后再看失效失败: $e', 'MyVideoStateController');
    }
  }

  /// 根据配置应用循环模式。
  /// 使用 PlaylistMode.single 实现单视频结束后自动重播。
  Future<void> _applyRepeatMode() async {
    if (_isDisposed) return;

    // 「池内续播」与「播放结束重播」是互斥的两种收尾方式：前者开着时后者不生效
    // （设置页里那一项也会跟着灰掉并说明原因，不做静默失效）。
    final bool continueInQueue =
        _configService[ConfigKey.CONTINUE_IN_QUEUE_KEY] == true;
    final bool repeatEnabled =
        !continueInQueue && _configService[ConfigKey.REPEAT_KEY] == true;
    final PlaylistMode playlistMode = repeatEnabled
        ? PlaylistMode.single
        : PlaylistMode.none;

    try {
      await player.setPlaylistMode(playlistMode);
      LogUtils.d(
        '已应用循环模式: ${repeatEnabled ? "single" : "none"}',
        'MyVideoStateController',
      );
    } catch (e) {
      LogUtils.w('应用循环模式失败: $e', 'MyVideoStateController');
    }
  }

  bool _resolvePlayStateForInitialEntry() {
    if (_initialPlaybackDecisionResolved) {
      return videoPlaying.value;
    }

    _initialPlaybackDecisionResolved = true;
    final shouldAutoPlay = _shouldAutoPlayOnInitialEntry;
    LogUtils.d('首次进入视频详情页自动播放: $shouldAutoPlay', 'MyVideoStateController');
    return shouldAutoPlay;
  }

  bool get _shouldAutoPlayOnInitialEntry =>
      forceAutoPlay ||
      // Quest 上播放器区域只是封面，进页面不起播（起了也只是白占带宽），等用户点播放。
      (!_xrImmersiveAvailable &&
          (_configService[ConfigKey.AUTO_PLAY_VIDEO_ON_FIRST_ENTER] as bool));

  /// 「关掉了首次自动播放、用户还没按过播放」。
  ///
  /// ⛔ 不再看 [videoPlayerReady]：媒体可能已经被 [_prewarmDeferredPlayback] 在
  /// 暂停状态下预先打开（就绪了），但用户没点播放，播放意图仍然是「等着」。
  bool get _shouldKeepInitialPlaybackDeferred =>
      !isLocalVideoMode &&
      videoInfo.value != null &&
      videoInfo.value?.isExternalVideo != true &&
      !_shouldAutoPlayOnInitialEntry &&
      !hasRequestedInitialPlayback.value;

  /// 封面挡到「媒体就绪**并且**用户按过播放」为止。
  ///
  /// 预热（[_prewarmDeferredPlayback]）会让媒体在封面底下先就绪，所以只看
  /// [videoPlayerReady] 不够——那样封面会在用户没点任何东西时自己消失。
  bool get shouldShowInitialPlaybackCover =>
      !_isDisposed &&
      !isLocalVideoMode &&
      videoInfo.value != null &&
      videoInfo.value?.isExternalVideo != true &&
      !_shouldAutoPlayOnInitialEntry &&
      !(videoPlayerReady.value && hasRequestedInitialPlayback.value) &&
      videoSourceErrorMessage.value == null;

  bool get isWaitingForInitialPlaybackStart =>
      shouldShowInitialPlaybackCover && hasRequestedInitialPlayback.value;

  bool get hasVideoInfoForPlaybackUi =>
      isLocalVideoMode || videoInfo.value != null;

  bool get shouldShowInitialPlaybackLoadingChrome =>
      shouldShowInitialPlaybackCover && isWaitingForInitialPlaybackStart;

  bool get shouldShowPlaybackChrome =>
      hasVideoInfoForPlaybackUi &&
      (!shouldShowInitialPlaybackCover ||
          shouldShowInitialPlaybackLoadingChrome);

  bool get shouldShowLoadingBackButton =>
      !hasVideoInfoForPlaybackUi ||
      (shouldShowInitialPlaybackCover &&
          !shouldShowInitialPlaybackLoadingChrome);

  bool get shouldShowOverlayHud =>
      hasVideoInfoForPlaybackUi && !shouldShowInitialPlaybackCover;

  VideoCenterOverlayState get centerOverlayState => resolveCenterOverlayState(
    hasVideoSourceError: videoSourceErrorMessage.value != null,
    isLocalVideoMode: isLocalVideoMode,
    hasVideoInfo: videoInfo.value != null,
    pageLoadingState: pageLoadingState.value,
    shouldShowInitialPlaybackCover: shouldShowInitialPlaybackCover,
    isWaitingForInitialPlaybackStart: isWaitingForInitialPlaybackStart,
    videoPlayerReady: videoPlayerReady.value,
    isWaitingForSeek: isWaitingForSeek.value,
    videoBuffering: videoBuffering.value,
    videoPlaying: videoPlaying.value,
  );

  Future<void> requestInitialPlayback() async {
    if (_isDisposed ||
        isLocalVideoMode ||
        videoInfo.value?.isExternalVideo == true) {
      return;
    }

    showToolbars();

    // 用户显式请求播放，撤销此前在加载阶段产生的暂停意图。
    _suppressAutoPlayOnReady = false;

    // ⛔ 必须在「已就绪」分支之前置位：预热过的媒体此刻已经就绪，封面要靠它
    // 才知道用户按过播放、可以撤了（见 [shouldShowInitialPlaybackCover]）。
    hasRequestedInitialPlayback.value = true;
    _markStartup('点播放');
    // 预热期间限过预读，真要看了就放开，否则边播边只攒几秒，弱网下更容易卡。
    await _releasePrewarmReadaheadLimit();

    if (videoPlayerReady.value) {
      if (!videoPlaying.value) {
        await player.play();
        animateToTop();
      }
      return;
    }

    // 媒体已经打开、或正在打开：只能让它播，**绝不能再打开一次**。
    // 少了这道守卫，加载态下每按一次播放都会重开同一个地址，转圈永远不结束。
    if (_hasIssuedMediaSourceOpen) {
      if (_isCurrentMediaSourceOpening) {
        // 打开还在路上。方法开头已经把 _suppressAutoPlayOnReady 置回 false，
        // 打开完成后的对账（见 resetVideoInfo）会据此决定最终播放状态。
        _playRequestedWhileOpening = true;
        return;
      }
      await player.play();
      animateToTop();
      return;
    }

    if (currentVideoSourceList.isNotEmpty) {
      await _startDeferredInitialPlayback(playOnOpen: true);
      return;
    }

    await fetchVideoSource(openPlayerAfterFetch: true);
  }

  /// 加载尚未完成，但**播放已经在路上**——只要媒体就绪它就会自己开播。
  ///
  /// [videoPlaying] 在这个阶段是 false，所以任何只看它的「播放/暂停」开关都会
  /// 把这一下误判成「开始播放」。
  bool get isPlaybackPending =>
      !isLocalVideoMode &&
      videoInfo.value?.isExternalVideo != true &&
      !videoPlayerReady.value &&
      !_suppressAutoPlayOnReady &&
      videoSourceErrorMessage.value == null &&
      (hasRequestedInitialPlayback.value || _shouldAutoPlayOnInitialEntry);

  /// **全应用唯一的「播放/暂停」开关入口。**
  ///
  /// 在此之前有六处各自手写 `if (videoPlaying) 暂停 else 播放`：快捷键、中央
  /// 按钮、底部工具栏、双击手势、宽屏顶栏……每一处都只看 [videoPlaying]，于是在
  /// 加载阶段全都错得一模一样——那时 videoPlaying 还是 false，但播放已经在路上，
  /// 用户按下去想的是「停」，代码却理解成「再请求一次播放」。
  ///
  /// 方向判定抽成了纯函数 [resolvePlayPauseIntent]，可以直接单测。
  Future<void> togglePlayback() async {
    if (_isDisposed) return;
    switch (resolvePlayPauseIntent(
      videoPlaying: videoPlaying.value,
      isPlaybackPending: isPlaybackPending,
      isWaitingForInitialPlaybackStart: isWaitingForInitialPlaybackStart,
    )) {
      case PlayPauseIntent.play:
        await playFromUserAction();
      case PlayPauseIntent.pause:
        pausePlayback();
      case PlayPauseIntent.cancelPendingInitialPlayback:
        cancelPendingInitialPlayback();
    }
  }

  /// 这一次「播放/暂停」应当往哪个方向走。
  ///
  /// 规则只有一条：**已经在播、或马上就要播，都算「停」**。区分 [PlayPauseIntent.pause]
  /// 与 [PlayPauseIntent.cancelPendingInitialPlayback] 是因为后者还要把封面从
  /// 「加载转圈」退回「可点播放」，否则用户取消了却还在转圈。
  @visibleForTesting
  static PlayPauseIntent resolvePlayPauseIntent({
    required bool videoPlaying,
    required bool isPlaybackPending,
    required bool isWaitingForInitialPlaybackStart,
  }) {
    if (!videoPlaying && !isPlaybackPending) return PlayPauseIntent.play;
    return isWaitingForInitialPlaybackStart
        ? PlayPauseIntent.cancelPendingInitialPlayback
        : PlayPauseIntent.pause;
  }

  /// 取消「已经请求、但还没真正开始」的首次播放。
  ///
  /// 与 [pausePlayback] 的差别在于它还要把 [hasRequestedInitialPlayback] 收回去：
  /// 否则封面会继续显示加载转圈，而用户明明已经取消了。
  void cancelPendingInitialPlayback() {
    if (_isDisposed) return;
    // pausePlayback 会记下暂停意图（_suppressAutoPlayOnReady），
    // 打开完成后的对账据此不自动开播。
    pausePlayback();
    hasRequestedInitialPlayback.value = false;
  }

  /// 用户明确要看（进小窗）时开播。封面还在＝首次播放没开始：必须走
  /// [requestInitialPlayback]，否则预热过的媒体会在封面底下出声。
  Future<void> _playForExplicitIntent() async {
    if (_isDisposed) return;
    if (shouldShowInitialPlaybackCover) {
      await requestInitialPlayback();
    } else {
      await player.play();
    }
  }

  Future<void> playFromUserAction() async {
    if (_isDisposed) {
      return;
    }

    // 封面还在 = 首次播放还没开始。预热过的媒体虽然已就绪，也得走首次播放那条
    // 路，否则只调了 player.play()，封面不知道该撤、用户看到的是封面底下在出声。
    final shouldBootstrapDeferredPlayback =
        shouldShowInitialPlaybackCover ||
        shouldBootstrapDeferredPlaybackOnUserPlay(
          isLocalVideoMode: isLocalVideoMode,
          isExternalVideo: videoInfo.value?.isExternalVideo == true,
          videoPlayerReady: videoPlayerReady.value,
        );

    if (shouldBootstrapDeferredPlayback) {
      await requestInitialPlayback();
      return;
    }

    // 用户显式请求播放，撤销此前在加载阶段产生的暂停意图。
    _suppressAutoPlayOnReady = false;

    if (!videoPlaying.value) {
      await player.play();
      animateToTop();
    }
  }

  /// 暂停播放（用户点击暂停按钮或离开当前页面时调用）。
  ///
  /// 与直接调用 [player.pause] 不同，此方法在视频源尚未加载完成时也能正确工作：
  /// 它会记录暂停意图（[_suppressAutoPlayOnReady]），使得加载完成后的延迟初始
  /// 播放不会自动开始，从而避免"页面已切走却仍听到背景声音"的问题。
  void pausePlayback() {
    if (_isDisposed) return;
    _suppressAutoPlayOnReady = true;
    // 立即反映到 UI（切换为播放图标），即便此时 player 尚未 open。
    videoPlaying.value = false;
    try {
      player.pause();
    } catch (e) {
      LogUtils.w('暂停播放时出错: $e', 'MyVideoStateController');
    }
  }

  @visibleForTesting
  static bool shouldBootstrapDeferredPlaybackOnUserPlay({
    required bool isLocalVideoMode,
    required bool isExternalVideo,
    required bool videoPlayerReady,
  }) {
    return !isLocalVideoMode && !isExternalVideo && !videoPlayerReady;
  }

  @visibleForTesting
  static bool shouldOpenPlayerAfterVideoSourceFetch({
    required bool requestedByCurrentCall,
    required bool requestedByPendingCall,
  }) {
    return requestedByCurrentCall || requestedByPendingCall;
  }

  @visibleForTesting
  static ({bool shouldOpenPlayer, bool nextPendingRequest})
  resolveOpenPlayerAfterVideoSourceFetch({
    required bool requestedByCurrentCall,
    required bool requestedByPendingCall,
  }) {
    final shouldOpenPlayer = shouldOpenPlayerAfterVideoSourceFetch(
      requestedByCurrentCall: requestedByCurrentCall,
      requestedByPendingCall: requestedByPendingCall,
    );

    return (
      shouldOpenPlayer: shouldOpenPlayer,
      nextPendingRequest: shouldOpenPlayer ? false : requestedByPendingCall,
    );
  }

  @visibleForTesting
  static VideoCenterOverlayState resolveCenterOverlayState({
    required bool hasVideoSourceError,
    required bool isLocalVideoMode,
    required bool hasVideoInfo,
    required VideoDetailPageLoadingState pageLoadingState,
    required bool shouldShowInitialPlaybackCover,
    required bool isWaitingForInitialPlaybackStart,
    required bool videoPlayerReady,
    required bool isWaitingForSeek,
    required bool videoBuffering,
    required bool videoPlaying,
  }) {
    if (hasVideoSourceError) {
      return VideoCenterOverlayState.sourceError;
    }

    final isLoadingVideoInfo =
        !isLocalVideoMode &&
        !hasVideoInfo &&
        (pageLoadingState == VideoDetailPageLoadingState.loadingVideoInfo ||
            pageLoadingState == VideoDetailPageLoadingState.init);
    if (isLoadingVideoInfo) {
      return VideoCenterOverlayState.loadingVideoInfo;
    }

    if (shouldShowInitialPlaybackCover) {
      return isWaitingForInitialPlaybackStart
          ? VideoCenterOverlayState.initialPlaybackLoading
          : VideoCenterOverlayState.initialPlaybackCover;
    }

    if (!videoPlayerReady) {
      return VideoCenterOverlayState.preparingPlayer;
    }

    if (isWaitingForSeek) {
      return VideoCenterOverlayState.seeking;
    }

    if (videoBuffering && videoPlaying) {
      return VideoCenterOverlayState.rebufferingWhilePlaying;
    }

    return VideoCenterOverlayState.playbackControls;
  }

  bool _consumeOpenPlayerAfterVideoSourceFetchRequest({
    required bool openPlayerAfterFetch,
  }) {
    final decision = resolveOpenPlayerAfterVideoSourceFetch(
      requestedByCurrentCall: openPlayerAfterFetch,
      requestedByPendingCall: _pendingOpenPlayerAfterVideoSourceFetch,
    );
    _pendingOpenPlayerAfterVideoSourceFetch = decision.nextPendingRequest;
    return decision.shouldOpenPlayer;
  }

  /// 预热时 mpv 最多往前攒几秒（`cache-secs`）。
  ///
  /// 暂停状态下 mpv 照样会把缓存灌满到 `demuxer-max-bytes`（默认 40MB、扩大
  /// 缓冲时 64MB，见 [_getBufferSize]）。用户可能只是进来看评论、根本不播，所以预热只攒够「一点
  /// 播放就能出画面」的量：1080p Source 约 10Mbps，8 秒 ≈ 10MB，540p 只有
  /// 两三 MB。用户一按播放就恢复原值（见 [_releasePrewarmReadaheadLimit]）。
  ///
  /// 运行期改 `cache-secs` 有效：mpv 的 demux 线程每轮都会检查选项变更并
  /// 重算预读上限（demux.c `update_opts`）。
  static const String _prewarmCacheSecs = '8';

  /// 预热前 `cache-secs` 的原值；非 null 表示预读正被预热限着。
  String? _cacheSecsBeforePrewarm;
  bool _prewarmReadaheadLimited = false;

  /// 一次预热正在路上（读写 cache-secs 到发出打开之间）。没有它，同时进来的第二次
  /// 预热会在复查时看到第一次的打开、把第一次设下的预读限制当成自己的给撤了。
  bool _isPrewarming = false;

  /// 「关掉首次自动播放」的用户：视频源到手后，在**暂停状态**下把媒体先打开。
  ///
  /// 原来要等用户点了播放才开始 `player.open`，连 CDN、TLS 握手、读文件头、
  /// 跳到历史进度、缓冲，全部压在点击之后。预热把这些挪到用户看简介、看评论
  /// 的时间里：点播放时多半已经就绪，直接出画面。
  ///
  /// 封面照旧挡在上面（[shouldShowInitialPlaybackCover] 要求「就绪且按过播放」），
  /// 用户看到的和以前一样，只是点下去快了。
  ///
  /// 不预热的情况：
  /// - 头显：播放器区域只是封面，真正播放交给空间播放器，预热只是白占带宽；
  /// - 投屏中：画面在电视上，本机不该再拉一路；
  /// - 页面被盖住：用户已经走了，等回来（[resumeFromCoveredRoute]）再说。
  Future<void> _prewarmDeferredPlayback() async {
    if (_isDisposed ||
        _isPrewarming ||
        !_shouldKeepInitialPlaybackDeferred ||
        _hasIssuedMediaSourceOpen ||
        _isStartingDeferredInitialPlayback ||
        currentVideoSourceList.isEmpty ||
        videoSourceErrorMessage.value != null ||
        DeviceFormFactorUtils.isXrDevice ||
        _xrImmersiveAvailable ||
        _castService.isCasting.value ||
        _isRouteCovered) {
      return;
    }

    LogUtils.i('首次自动播放已关闭：在暂停状态下预先打开视频', 'MyVideoStateController');
    _isPrewarming = true;
    try {
      await _limitReadaheadForPrewarm();
      // 读写 cache-secs 那一下里，用户可能已经点了播放、走了正常的打开——
      // 再预热一次就是对同一个地址第二次 open。
      if (_isDisposed ||
          hasRequestedInitialPlayback.value ||
          _hasIssuedMediaSourceOpen ||
          _isStartingDeferredInitialPlayback) {
        await _releasePrewarmReadaheadLimit();
        return;
      }
    } finally {
      _isPrewarming = false;
    }
    await _startDeferredInitialPlayback(playOnOpen: false, prewarm: true);
  }

  Future<void> _limitReadaheadForPrewarm() async {
    if (player.platform is! NativePlayer) return;
    final NativePlayer platform = player.platform as NativePlayer;
    try {
      final String original = await platform.getProperty('cache-secs');
      // 读原值的这一下里用户可能已经点了播放——那就别再限了。
      if (_isDisposed ||
          hasRequestedInitialPlayback.value ||
          _prewarmReadaheadLimited) {
        return;
      }
      _cacheSecsBeforePrewarm = original;
      // 先置位再发：此后任何一次 release 都排在这次 setProperty 之后执行
      // （两者都先 await 同一个已完成的初始化 future，FFI 调用按发出顺序落地）。
      _prewarmReadaheadLimited = true;
      await platform.setProperty('cache-secs', _prewarmCacheSecs);
    } catch (e) {
      LogUtils.w('预热时限制预读失败: $e', 'MyVideoStateController');
    }
  }

  Future<void> _releasePrewarmReadaheadLimit() async {
    if (!_prewarmReadaheadLimited) return;
    _prewarmReadaheadLimited = false;
    final String? original = _cacheSecsBeforePrewarm;
    _cacheSecsBeforePrewarm = null;
    if (_isDisposed ||
        original == null ||
        original.isEmpty ||
        player.platform is! NativePlayer) {
      return;
    }
    try {
      final NativePlayer platform = player.platform as NativePlayer;
      // 预热攒了多少：用来核对 cache-secs 运行期修改真的生效（应 ≈8 秒，
      // 不该是几十秒）。
      final String cachedSecs = await platform.getProperty(
        'demuxer-cache-duration',
      );
      LogUtils.i(
        '放开预热的预读限制：预热期间已缓存 ${cachedSecs}s，cache-secs 恢复为 $original',
        'MyVideoStateController',
      );
      await platform.setProperty('cache-secs', original);
    } catch (e) {
      LogUtils.w('恢复预读上限失败: $e', 'MyVideoStateController');
    }
  }

  /// 关掉首次自动播放、还没按过播放（媒体可能已被预热打开）。
  ///
  /// 这段时间里播放器的「位置」只是停在历史进度上，用户什么都没看：不能报给
  /// 稍后再看、不能写播放历史，否则光是进一次详情页就会改动进度记录。
  bool get _hasNotStartedDeferredPlayback =>
      !isLocalVideoMode &&
      videoInfo.value?.isExternalVideo != true &&
      !_shouldAutoPlayOnInitialEntry &&
      !hasRequestedInitialPlayback.value;

  // ------------------------------------------------------------ 起播耗时分解

  /// 从进详情页到画面真正动起来，每一段花了多久。开播那一刻打一行日志，
  /// 之后不再记（切清晰度、续播那些重开不算起播）。
  ///
  /// 用来回答「用户到底在等什么」：等接口、等 CDN、还是等缓冲。
  final Stopwatch _startupClock = Stopwatch();
  final Map<String, int> _startupMarks = <String, int>{};
  bool _startupReported = false;

  /// 同名标记只记第一次。
  void _markStartup(String label) {
    if (_startupReported || isLocalVideoMode) return;
    if (!_startupClock.isRunning) _startupClock.start();
    _startupMarks.putIfAbsent(label, () => _startupClock.elapsedMilliseconds);
  }

  /// 在播 + 不在缓冲 + 宽高已知 才算画面真的动起来了。
  ///
  /// ⛔ 不能只看 playing：`open(play: true)` 一发出去 mpv 就报 playing=true，
  /// 那时连文件头都还没读，拿它当「开播」会把整段等待算成 0（Mac 实测）。
  void _reportStartupIfFirstPlay() {
    if (_startupReported || isLocalVideoMode || _startupMarks.isEmpty) return;
    if (!player.state.playing ||
        player.state.buffering ||
        sourceVideoHeight.value <= 0) {
      return;
    }
    _markStartup('开播');
    _startupReported = true;
    _startupClock.stop();
    final summary = _startupMarks.entries
        .map((e) => '${e.key}@${e.value}ms')
        .join(' → ');
    LogUtils.i('起播耗时: $summary', 'MyVideoStateController');
  }

  Future<void> _startDeferredInitialPlayback({
    required bool playOnOpen,
    bool prewarm = false,
  }) async {
    if (_isDisposed ||
        _isStartingDeferredInitialPlayback ||
        currentVideoSourceList.isEmpty ||
        videoInfo.value == null) {
      return;
    }

    _isStartingDeferredInitialPlayback = true;
    try {
      final resolvedVideoResolutions =
          CommonUtils.convertVideoSourcesToResolutions(
            currentVideoSourceList,
            filterPreview: true,
          );
      if (resolvedVideoResolutions.isEmpty) {
        videoSourceErrorMessage.value = slang.t.videoDetail.noVideoSourceFound;
        return;
      }

      final defaultResolutionTag =
          _configService[ConfigKey.DEFAULT_QUALITY_KEY] as String;
      final hasPreferredResolution =
          CommonUtils.findUrlByResolutionTag(
            resolvedVideoResolutions,
            defaultResolutionTag,
          ) !=
          null;
      final targetResolutionTag = hasPreferredResolution
          ? defaultResolutionTag
          : resolvedVideoResolutions.first.label;

      // 若加载阶段用户已点击暂停或离开了页面，则尊重该意图，加载完成后不自动播放。
      final bool effectivePlayOnOpen = playOnOpen && !_suppressAutoPlayOnReady;

      await resetVideoInfo(
        title: videoInfo.value!.title ?? '',
        resolutionTag: targetResolutionTag,
        videoResolutions: resolvedVideoResolutions,
        position: _deferredInitialPlaybackPosition,
        playOnOpen: effectivePlayOnOpen,
        prewarm: prewarm,
      );

      // 这里只**登记待办**，不点亮提示。
      //
      // 两层理由：
      // 1. 算出来 ≠ 用过。关掉「首次进入自动播放」时历史进度早就算好了，但用户
      //    没点播放之前根本没跳转，那会儿提示「已从 xx 继续播放」是在撒谎。
      //    resetVideoInfo 还被切清晰度复用，那条路不经过这里，也不会误报。
      // 2. `player.open` 返回 ≠ 画面出来了。后面还有加监听器、缓冲、首帧，网络
      //    差时能拖好几秒。在这一刻就开始烧 8 秒的停留计时，用户看到提示时它已经
      //    快没了——真机上正是这个观感。真正点亮放在位置流里，见
      //    [_maybeRevealPendingResumeTip]。
      if (videoErrorMessage.value == null &&
          videoSourceErrorMessage.value == null &&
          shouldOfferResumeTip(_deferredInitialPlaybackPosition)) {
        _pendingResumeTipPosition = _deferredInitialPlaybackPosition;
      }
    } finally {
      _isStartingDeferredInitialPlayback = false;
    }
  }

  /// 初始化本地视频播放
  /// 从本地文件路径初始化播放，支持从下载任务或纯本地文件进入
  Future<void> _initLocalVideoPlayback() async {
    if (_isDisposed) return;

    LogUtils.i('初始化本地视频播放模式: $localVideoPath', 'MyVideoStateController');

    int? mediaSourceGeneration;
    try {
      pageLoadingState.value = VideoDetailPageLoadingState.loadingVideoSource;

      // 验证本地文件是否存在
      if (localVideoPath == null || localVideoPath!.isEmpty) {
        throw Exception(slang.t.mediaPlayer.localVideoPathEmpty);
      }

      // NAS 条目：路径是 `dav:/…`，不在本机。播放地址是本机网关的回环地址，
      // **打开这一刻现算**（端口/token 进程级，绝不存下来）；本地那套存在检查、
      // `file://` 拼接一概不适用。
      final isRemote = DavPath.isDav(localVideoPath);
      _remotePlaybackUrl = null;
      if (isRemote) {
        final itemId = localLibraryItemId;
        if (itemId == null) {
          throw Exception(slang.t.mediaPlayer.localVideoPathEmpty);
        }
        try {
          _remotePlaybackUrl = await WebDavService.instance.gatewayUrlForItem(
            itemId,
          );
        } on WebDavUnavailable catch (e) {
          // 凭据缺失 / 读不出：不当普通异常抛（那条路只给「重试」，重试多少次
          // 都一样），直接给带「重新登录」的错误页。
          _showRemotePlaybackFailure(e.state);
          return;
        }
        if (_isDisposed) return;
      }

      LogUtils.d('检查文件是否存在: $localVideoPath', 'MyVideoStateController');

      // 处理不同类型的 URI
      String pathToCheck = localVideoPath!;
      bool isContentUri = pathToCheck.startsWith('content://');
      // 当从特定厂商文件管理器（如 ColorOS）返回的 content:// URI 实际上包含真实路径时，
      // 我们尝试解析出真实的文件路径，优先使用 file:// 打开以绕过 media_kit 的 content:// 问题
      String? fileSchemePathOverride;

      if (isContentUri) {
        // Android content:// URI 需要特殊处理
        // 先解码 URL 编码的字符
        pathToCheck = Uri.decodeFull(pathToCheck);
        LogUtils.d(
          'content:// URI 已解码: $pathToCheck',
          'MyVideoStateController',
        );

        // 针对 ColorOS 文件管理器返回的形如：
        // content://com.coloros.filemanager/root/storage/emulated/0/Download/xxx.mp4
        // 的 URI，尝试提取真实文件路径 /storage/emulated/0/Download/xxx.mp4
        const colorOsPrefix = 'content://com.coloros.filemanager/root';
        if (pathToCheck.startsWith(colorOsPrefix)) {
          final fsPath = pathToCheck.substring(colorOsPrefix.length);
          if (fsPath.startsWith('/storage')) {
            fileSchemePathOverride = fsPath;
            pathToCheck = fsPath;
            isContentUri = false; // 后续按普通文件路径处理
            LogUtils.d(
              '检测到 ColorOS 文件管理 URI，转换为文件路径: $fsPath',
              'MyVideoStateController',
            );
          }
        }
      } else if (pathToCheck.startsWith('file://')) {
        pathToCheck = Uri.parse(pathToCheck).toFilePath();
        LogUtils.d(
          '从 file:// URI 转换为路径: $pathToCheck',
          'MyVideoStateController',
        );
      }

      // 只有非 content:// URI 才能进行文件存在检查（NAS 条目不在本机，也不查）
      if (!isContentUri && !isRemote) {
        final file = File(pathToCheck);
        if (!await file.exists()) {
          throw Exception(
            slang.t.mediaPlayer.localVideoFileNotExists(path: pathToCheck),
          );
        }

        LogUtils.d(
          '文件存在，大小: ${await file.length()} bytes',
          'MyVideoStateController',
        );
      }

      // 构建本地视频的清晰度列表
      _buildLocalVideoResolutions();

      // 如果有下载任务信息，设置视频标题等元数据
      if (localVideoTask != null) {
        final extData = VideoDownloadExtData.fromJson(
          localVideoTask!.extData!.data,
        );
        // 创建一个简单的 videoInfo 用于显示
        videoInfo.value = video_model.Video(
          id: extData.id ?? '',
          title: extData.title ?? localVideoTask!.fileName,
          user: User(
            id: '',
            username: extData.authorUsername ?? '',
            name: extData.authorName ?? '',
          ),
        );
        LogUtils.d(
          '使用下载任务信息: ${videoInfo.value?.title}',
          'MyVideoStateController',
        );
      } else {
        // 纯本地文件，使用文件名作为标题
        final fileName = isRemote
            ? DavPath.basename(pathToCheck)
            : pathToCheck.split('/').last;
        videoInfo.value = video_model.Video(
          id: '',
          title: fileName,
          user: User(id: '', username: '', name: ''),
        );
        LogUtils.d('使用文件名作为标题: $fileName', 'MyVideoStateController');
      }

      // 设置播放模式
      await _applyRepeatMode();

      // 打开本地视频文件
      // 对于 content:// URI，直接使用解码后的 URI
      // 对于普通路径，转换为 file:// URI
      String mediaPath;
      if (_remotePlaybackUrl != null) {
        mediaPath = _remotePlaybackUrl!;
      } else if (fileSchemePathOverride != null) {
        // 优先使用我们解析出的真实文件路径
        mediaPath = 'file://$fileSchemePathOverride';
      } else if (localVideoPath!.startsWith('content://')) {
        // content:// URI 需要解码 URL 编码字符并直接使用
        mediaPath = Uri.decodeFull(localVideoPath!);
      } else if (localVideoPath!.startsWith('file://')) {
        mediaPath = localVideoPath!;
      } else {
        mediaPath = 'file://$localVideoPath';
      }

      LogUtils.i(
        '准备打开视频文件: ${WebDavGateway.redact(mediaPath)}',
        'MyVideoStateController',
      );
      final shouldAutoPlay = _resolvePlayStateForInitialEntry();
      videoPlaying.value = shouldAutoPlay;
      // 本地库的续播位置（非本地库来源恒为 zero，行为一字不变）。
      final resumePosition = _resolveLocalLibraryResumePosition();
      if (resumePosition > Duration.zero) {
        currentPosition = resumePosition;
        toShowCurrentPosition.value = resumePosition;
      }
      mediaSourceGeneration = _beginCurrentMediaSourceOpen(mediaPath);
      await player.open(
        Media(mediaPath, start: resumePosition),
        play: shouldAutoPlay,
      );
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: true);
      LogUtils.i('视频文件已打开', 'MyVideoStateController');

      // 「已从 xx 继续播放」只**登记待办**，真正点亮等画面出来（同在线那条路的
      // [_maybeRevealPendingResumeTip]）：这一刻 player.open 才刚返回，首帧还没
      // 到，此时开始烧停留计时会让用户看见提示时它已经快没了。
      if (shouldOfferResumeTip(resumePosition)) {
        _pendingResumeTipPosition = resumePosition;
      }

      // 设置监听器（必须在 player.open 之后调用）
      _setupListenersAfterOpen();
      _applyPlaybackSpeedAfterOpen();

      // 应用 Shader 设置
      await setShader();

      videoPlayerReady.value = true;
      pageLoadingState.value = VideoDetailPageLoadingState.idle;

      LogUtils.i('本地视频播放初始化成功', 'MyVideoStateController');
    } catch (e) {
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: false);
      LogUtils.e('本地视频播放初始化失败: $e', tag: 'MyVideoStateController', error: e);
      if (!_isDisposed) {
        String errorMessage = CommonUtils.parseExceptionMessage(e);
        mainErrorWidget.value = CommonErrorWidget(
          text: slang.t.mediaPlayer.unableToPlayLocalVideo(error: errorMessage),
          children: [
            ElevatedButton(
              onPressed: () => AppService.tryPop(),
              child: Text(slang.t.common.back),
            ),
          ],
        );
      }
    }
  }

  /// 从本地下载任务构建清晰度列表
  void _buildLocalVideoResolutions() {
    videoResolutions.clear();

    if (localVideoAllQualityTasks.isEmpty) {
      // 没有多清晰度信息，只添加当前文件
      if (localVideoPath != null) {
        String quality = slang.t.mediaPlayer.local;
        String urlPath = localVideoPath!;
        // NAS 条目：唯一一档就是网关地址（切清晰度 / 交给空间播放器都从这里取）。
        final remoteUrl = _remotePlaybackUrl;
        if (remoteUrl != null) {
          videoResolutions.add(VideoResolution(label: quality, url: remoteUrl));
          currentResolutionTag.value = quality;
          return;
        }

        // 针对 ColorOS 文件管理器返回的 content://com.coloros.filemanager/root/...，
        // 在构建清晰度列表时也尝试转换为真实文件路径，保持与播放器打开时一致
        if (urlPath.startsWith('content://')) {
          final decoded = Uri.decodeFull(urlPath);
          const colorOsPrefix = 'content://com.coloros.filemanager/root';
          if (decoded.startsWith(colorOsPrefix)) {
            final fsPath = decoded.substring(colorOsPrefix.length);
            if (fsPath.startsWith('/storage')) {
              urlPath = 'file://$fsPath';
              LogUtils.d(
                '本地清晰度列表使用 ColorOS 解析路径: $urlPath',
                'MyVideoStateController',
              );
            }
          }
        }

        if (localVideoTask != null) {
          final extData = VideoDownloadExtData.fromJson(
            localVideoTask!.extData!.data,
          );
          quality = extData.quality ?? slang.t.mediaPlayer.local;
        }
        videoResolutions.add(
          VideoResolution(
            label: quality,
            url: urlPath.startsWith('file://') ? urlPath : 'file://$urlPath',
          ),
        );
        currentResolutionTag.value = quality;
      }
    } else {
      // 有多个清晰度，按清晰度排序添加
      final sortedTasks = List<DownloadTask>.from(localVideoAllQualityTasks)
        ..sort((a, b) {
          final aQuality =
              VideoDownloadExtData.fromJson(a.extData!.data).quality ?? '';
          final bQuality =
              VideoDownloadExtData.fromJson(b.extData!.data).quality ?? '';
          return _compareQuality(bQuality, aQuality); // 降序排列
        });

      for (final task in sortedTasks) {
        if (task.status == DownloadStatus.completed) {
          final extData = VideoDownloadExtData.fromJson(task.extData!.data);
          final quality = extData.quality ?? slang.t.mediaPlayer.unknown;
          final savePath = _qualityPlaybackPath(task.savePath);
          final path = savePath.startsWith('file://')
              ? savePath
              : 'file://$savePath';
          videoResolutions.add(VideoResolution(label: quality, url: path));
        }
      }

      // 设置当前清晰度为正在播放的那个
      if (localVideoTask != null) {
        final extData = VideoDownloadExtData.fromJson(
          localVideoTask!.extData!.data,
        );
        currentResolutionTag.value =
            extData.quality ?? videoResolutions.first.label;
      } else {
        currentResolutionTag.value = videoResolutions.first.label;
      }
    }

    LogUtils.d(
      '本地视频清晰度列表: ${videoResolutions.map((r) => r.label).join(", ")}',
      'MyVideoStateController',
    );
  }

  /// 比较两个清晰度标签（用于排序）
  int _compareQuality(String a, String b) {
    final order = ['Source', '1080', '720', '540', '360'];
    final aIndex = order.indexOf(a);
    final bIndex = order.indexOf(b);
    if (aIndex == -1 && bIndex == -1) return a.compareTo(b);
    if (aIndex == -1) return 1;
    if (bIndex == -1) return -1;
    return aIndex.compareTo(bIndex);
  }

  /// 系统推来的进出画中画事件（原生 `onPictureInPictureModeChanged`），不轮询。
  ///
  /// ⛔ 别换回 `floating` 插件的 `pipStatusStream`：插件单例第一次订阅就起一只 10ms
  /// 的 `Timer.periodic` 且永不停（2026-10-17 profile：列表滚动时占 UI isolate 7%）。
  void _handlePiPStatus(bool inPip) {
    if (_isDisposed) return;

    if (inPip) {
      final autoEntered = _pipAutoEnterOwnerKey == _pipControllerKey;
      // 只允许 PiP 所有者更新 PiP UI 状态，避免后台详情页误入 PiP 并抢占播放。
      // 离开应用时由系统自动进来的，所有者就是设了自动进小窗的那一页。
      if (_pipOwnerKey != _pipControllerKey) {
        if (!autoEntered) return;
        _pipOwnerKey = _pipControllerKey;
      }
      if (!isPiPMode.value) {
        isPiPMode.value = true;
        // 走「离开时自动进入」兜底进来的：用户点过小窗，进了就该播（当场进入那条路
        // 在 [enterPiPMode] 里自己 play）。设置开关只在播放中才设，不必再补。
        if (autoEntered && _pipAutoEnterIsFallback) {
          unawaited(_playForExplicitIntent());
        }
      }
      return;
    }

    if (isPiPMode.value) {
      isPiPMode.value = false;
      // 从全屏缩进小窗的：全屏叠加层没有重建，不会再藏一次系统栏，展开后状态栏会露出来。
      if (isFullscreen.value) appS.hideSystemUI();
    }
    if (_pipOwnerKey == _pipControllerKey) {
      _pipOwnerKey = null;
      // 一次性兜底用过就撤；设置开关设的留着，下面按当前条件重算。
      final keepSetting =
          _pipAutoEnterOwnerKey == _pipControllerKey &&
          !_pipAutoEnterIsFallback;
      if (!keepSetting) unawaited(_disarmPiPAutoEnter(onlyMine: false));
    }
    _syncPiPAutoEnter();
  }

  Future<void> _disarmPiPAutoEnter({bool onlyMine = true}) async {
    final owner = _pipAutoEnterOwnerKey;
    if (owner == null || (onlyMine && owner != _pipControllerKey)) return;
    _pipAutoEnterOwnerKey = null;
    _pipAutoEnterSize = null;
    await AndroidPip.setAutoEnter();
  }

  /// 小窗的宽高比。宽高还没拿到时按 16:9；原生侧会把超出系统范围的比例夹到边界上。
  (int, int) get _pipAspectSize {
    final width = sourceVideoWidth.value;
    final height = sourceVideoHeight.value;
    return width > 0 && height > 0 ? (width, height) : (16, 9);
  }

  /// 设置里的「回桌面自动进小窗」此刻该不该生效：开关开着、本页在最上面（没被别的
  /// 页面盖住）、正在播放、没在投屏。全屏在同一个路由里，不影响判断。
  ///
  /// 另有三种情况不设：
  /// - 有弹层（评论框、播放器设置抽屉、菜单）浮着：小窗里会盖住画面；进小窗时把它
  ///   收掉的话，写了一半的评论就没了。
  /// - 开着应用锁或后台隐私模式：小窗期间 Activity 只是 paused，应用锁不开始计时，
  ///   点开小窗就绕过了锁；旧系统上小窗里显示的还会是隐私遮罩。
  /// - 头显：不支持画中画，设置项也不显示，但配置可能从备份还原成开着。
  bool get _wantsPiPAutoEnter =>
      !_isDisposed &&
      !_isRouteCovered &&
      _configService[ConfigKey.AUTO_ENTER_PIP_ON_LEAVE_KEY] == true &&
      _configService[ConfigKey.APP_LOCK_ENABLED] != true &&
      _configService[ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE] != true &&
      !DeviceFormFactorUtils.isXrDevice &&
      !OverlayTracker.instance.hasOverlay &&
      player.state.playing &&
      !_castService.isCasting.value;

  /// 按 [_wantsPiPAutoEnter] 设上或撤掉「离开应用时自动进小窗」，宽高变了就重设。
  ///
  /// 播放状态、宽高、开关、投屏、页面被盖住/露出、进出小窗时都会调。只发通道
  /// 调用、不 await：同一条通道上的调用按发出顺序执行，先撤后设不会乱序。
  void _syncPiPAutoEnter() {
    if (!GetPlatform.isAndroid) return;
    final mine = _pipAutoEnterOwnerKey == _pipControllerKey;
    if (!_wantsPiPAutoEnter) {
      // 一次性兜底不归这个开关管，留给它自己的撤销时机（见 [enterPiPMode]）。
      if (mine && !_pipAutoEnterIsFallback) {
        unawaited(_disarmPiPAutoEnter());
      }
      return;
    }
    final size = _pipAspectSize;
    if (mine && _pipAutoEnterSize == size) return;
    // 兜底设下的那份照旧是兜底（用户点过小窗，进来要补 play、进过一次就撤），
    // 这里只更新宽高；撤掉之后再由开关按自己的规则重设。
    if (!mine) _pipAutoEnterIsFallback = false;
    _pipAutoEnterOwnerKey = _pipControllerKey;
    _pipAutoEnterSize = size;
    unawaited(_armPiPAutoEnter(size));
  }

  Future<void> _armPiPAutoEnter((int, int) size) async {
    final ok = await AndroidPip.setAutoEnter(width: size.$1, height: size.$2);
    if (ok) return;
    // 没设上（设备不支持画中画等）：把账抹掉，别以为已经设好了。
    if (_pipAutoEnterOwnerKey == _pipControllerKey &&
        _pipAutoEnterSize == size) {
      _pipAutoEnterOwnerKey = null;
      _pipAutoEnterSize = null;
    }
  }

  // 设置亮度
  /// 处理从oreno3d传入的扩展数据
  void _handleOreno3dExtData() {
    if (extData != null && extData!.containsKey('oreno3dVideoDetailInfo')) {
      try {
        final oreno3dData =
            extData!['oreno3dVideoDetailInfo'] as Map<String, dynamic>;
        oreno3dVideoDetail.value = Oreno3dVideoDetail.fromJson(oreno3dData);
        isOreno3dMatching.value = false;
        LogUtils.d(
          '成功从extData获取oreno3d视频详情信息: ${oreno3dVideoDetail.value?.title}',
          'MyVideoStateController',
        );
      } catch (e) {
        LogUtils.e(
          '解析oreno3d扩展数据失败: $e',
          tag: 'MyVideoStateController',
          error: e,
        );
      }
    }
  }

  /// 匹配流程里最多为多少个候选项拉详情页做 ID 校验。
  ///
  /// 候选是按 [Oreno3dMatchUtil.candidateScore] 降序排的，分数低于
  /// [Oreno3dMatchUtil.verifyGate] 的一个都不拉，所以真正用满 3 次的情况很少。
  /// 配合 [Oreno3dMatchUtil.buildSearchQueries] 最多 3 条查询，单次匹配的网络
  /// 请求上限是 3 搜索 + 3 详情。
  static const int _maxOreno3dProbes = 3;

  /// 通过视频标题和作者名匹配oreno3d视频信息。
  ///
  /// 流程：缓存 → 逐条查询 → 本地打分 → 只为高分候选拉详情页做 iwara ID 校验。
  /// 匹配依据始终只有 iwara ID（打分只决定「值不值得为它发一次请求」），
  /// 因此不存在误报。结论无论正负都会写入 [Oreno3dMatchCacheRepository]。
  Future<void> _tryMatchOreno3dVideo() async {
    // 如果已经匹配到oreno3d视频信息，则不进行匹配
    if (oreno3dVideoDetail.value != null ||
        videoInfo.value == null ||
        _isDisposed) {
      return;
    }

    final videoTitle = videoInfo.value?.title;
    final authorName = videoInfo.value?.user?.name;
    // 当前 iwara 视频ID，作为唯一可靠的匹配依据
    final currentIwaraId = videoId ?? videoInfo.value?.id;

    if (videoTitle == null || videoTitle.isEmpty) return;
    if (currentIwaraId == null || currentIwaraId.isEmpty) return;

    // 设置加载状态
    isOreno3dMatching.value = true;

    // 在 try 外声明，确保所有 return / 异常路径都能在 finally 中 close，避免 Dio 实例泄漏
    Oreno3dClient? oreno3dClient;
    try {
      // 检查是否已被销毁
      if (_isDisposed) return;

      final cache = _oreno3dMatchCache();
      // 后台匹配不是用户发起的：撞盾只许无头自动过，别拿验证页盖住正在看的视频。
      oreno3dClient = Oreno3dClient(interactiveChallenge: false);

      // 跨查询去重：同一条 oreno3d 视频可能在多条查询下都进入候选列表。
      final probedOreno3dIds = <String>{};
      // 详情页校验次数。缓存那一次也算在内，否则「缓存失效再重搜」那条路会多打一次。
      var probeCount = 0;

      // 1. 先查缓存。命中正结果就直接按 ID 取详情，一次搜索都不用发。
      final cached = cache?.lookup(currentIwaraId);
      if (cached != null) {
        if (cached.isMissingOnOreno3d) {
          LogUtils.d(
            '缓存记录 oreno3d 上没有该视频($currentIwaraId)，跳过匹配',
            'MyVideoStateController',
          );
          return;
        }
        probedOreno3dIds.add(cached.oreno3dId!);
        probeCount++;
        final cachedDetail = await _probeOreno3dCandidate(
          oreno3dClient,
          cached.oreno3dId!,
          currentIwaraId,
        );
        if (_isDisposed) return;
        if (cachedDetail != null) {
          oreno3dVideoDetail.value = cachedDetail;
          LogUtils.d(
            '命中 oreno3d 匹配缓存: ${cachedDetail.title}',
            'MyVideoStateController',
          );
          return;
        }
        // 对面条目被删或换了 ID，缓存作废，往下重新搜。
        cache?.forget(currentIwaraId);
      }

      // 2. 逐条查询。oreno3d 站内是 AND 语义，一条查询带多个词才够窄；
      //    命中不了时它会返回整站热门榜，所以下面必须先打分再决定要不要拉详情。
      final queries = Oreno3dMatchUtil.buildSearchQueries(
        videoTitle,
        authorName,
      );
      // 只要出现过网络故障，就不能把「没找到」写成负缓存——那是查不了，不是没有。
      var hadNetworkFailure = false;
      // 「确认没有」的前提是**真的搜过**。一次都没搜成（查询集为空、或每条查询都失败）
      // 时写负缓存，等于凭空判定这条视频不在 oreno3d 上。
      var searchSucceeded = false;

      queryLoop:
      for (final keyword in queries) {
        if (_isDisposed) return;
        if (probeCount >= _maxOreno3dProbes) break;

        Oreno3dSearchResult searchResult;
        try {
          searchResult = await oreno3dClient.searchVideos(keyword: keyword);
        } catch (e) {
          // 单条查询失败不应中断整个流程，继续尝试下一条。
          if (_isDisposed) return;
          hadNetworkFailure = true;
          LogUtils.d(
            'oreno3d 搜索"$keyword"失败，尝试下一条查询: $e',
            'MyVideoStateController',
          );
          continue;
        }
        if (_isDisposed) return;
        searchSucceeded = true;

        final ranked = _rankOreno3dCandidates(
          searchResult.videos,
          videoTitle,
          authorName,
        );

        for (final candidate in ranked) {
          if (_isDisposed) return;
          // 已按分数降序，遇到第一个不够格的就可以整条查询结束。
          if (candidate.score < Oreno3dMatchUtil.verifyGate) break;
          if (probeCount >= _maxOreno3dProbes) break queryLoop;
          if (!probedOreno3dIds.add(candidate.video.id)) continue;

          probeCount++;
          final Oreno3dVideoDetail? detail;
          try {
            detail = await _probeOreno3dCandidate(
              oreno3dClient,
              candidate.video.id,
              currentIwaraId,
            );
          } catch (e) {
            if (_isDisposed) return;
            hadNetworkFailure = true;
            LogUtils.d(
              'oreno3d 校验候选(${candidate.video.id})失败: $e',
              'MyVideoStateController',
            );
            continue;
          }
          if (_isDisposed) return;
          if (detail == null) continue;

          oreno3dVideoDetail.value = detail;
          cache?.remember(currentIwaraId, detail.id);
          LogUtils.d(
            '成功匹配oreno3d视频(查询="$keyword", 已通过iwara ID校验): ${detail.title}',
            'MyVideoStateController',
          );
          return;
        }
      }

      if (searchSucceeded && !hadNetworkFailure) {
        // 确认 oreno3d 上没有：写负缓存（带较短 TTL，见仓库注释）。
        cache?.remember(currentIwaraId, null);
      }
      LogUtils.d(
        '未找到与当前iwara视频ID($currentIwaraId)匹配的oreno3d视频'
            '(查询: ${queries.length}条, 校验详情: $probeCount次, '
            '搜索成功: $searchSucceeded, 网络故障: $hadNetworkFailure)',
        'MyVideoStateController',
      );
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.e(
          '匹配oreno3d视频失败: $e',
          tag: 'MyVideoStateController',
          error: e,
        );
      }
    } finally {
      // 释放临时创建的 oreno3d 客户端及其底层 Dio，避免每次进详情页泄漏
      oreno3dClient?.close();
      // 无论成功还是失败，都要清除加载状态
      if (!_isDisposed) {
        isOreno3dMatching.value = false;
      }
    }
  }

  /// 取匹配结果缓存仓库。数据库尚未初始化（例如部分测试环境）时返回 null，
  /// 匹配流程照常跑，只是不走缓存。
  Oreno3dMatchCacheRepository? _oreno3dMatchCache() {
    try {
      return Oreno3dMatchCacheRepository();
    } catch (e) {
      LogUtils.d('oreno3d 匹配缓存不可用，本次不使用缓存: $e', 'MyVideoStateController');
      return null;
    }
  }

  /// 拉一个候选项的详情页做 iwara ID 校验，对上了才返回解析结果。
  /// 校验不通过（含 404）返回 null；网络故障向上抛，由调用方区分「没有」与「查不了」。
  Future<Oreno3dVideoDetail?> _probeOreno3dCandidate(
    Oreno3dClient client,
    String oreno3dId,
    String iwaraId,
  ) {
    return client.getVideoDetailIfIwaraIdMatches(oreno3dId, iwaraId);
  }

  /// 对 oreno3d 搜索结果按匹配优先级排序（分数降序）。
  ///
  /// 注意：这里只决定「先为哪些候选项发详情请求、以及值不值得发」，
  /// 真正的匹配仍需用 iwara ID 校验。
  List<_ScoredOreno3dCandidate> _rankOreno3dCandidates(
    List<Oreno3dVideo> videos,
    String videoTitle,
    String? authorName,
  ) {
    final scored =
        videos
            .map(
              (video) => _ScoredOreno3dCandidate(
                video,
                Oreno3dMatchUtil.candidateScore(
                  iwaraTitle: videoTitle,
                  iwaraAuthor: authorName,
                  candidateTitle: video.title,
                  candidateAuthor: video.author,
                ),
              ),
            )
            .toList()
          ..sort((a, b) => b.score.compareTo(a.score));
    return scored;
  }

  // 设置亮度
  void setDefaultBrightness() {
    // 如果没有设置过亮度，则不设置默认值
    if (!CommonConstants.isSetBrightness) return;
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      bool keepLastBrightnessKey =
          _configService[ConfigKey.KEEP_LAST_BRIGHTNESS_KEY];
      if (keepLastBrightnessKey) {
        double lastBrightness = _configService[ConfigKey.BRIGHTNESS_KEY];
        try {
          LogUtils.d("设置亮度: $lastBrightness", '详情页路由监听');
          ScreenBrightness().setApplicationScreenBrightness(lastBrightness);
        } catch (e) {
          LogUtils.e('设置亮度失败: $e', tag: 'MyVideoStateController', error: e);
        }
      }
    }
  }

  // 获取缓冲区大小（针对 1080p Source ~10Mbps：默认约 16s，扩大约 50s）
  /// 默认前向缓冲（`demuxer-max-bytes`）。
  ///
  /// 2026-11-21 由 20 MB 加到 40 MB（用户拍板，FEEDBACK_LOG 决定表）。实测：
  /// 1080p60 的 Source 约 9.2 Mbit/s，20 MB 只够约 18 秒；播放中网速降到
  /// 4 Mbit/s 持续 50 秒，20 MB 卡 2 次共 10.1 秒，40 MB 不卡。起播时间与缓冲
  /// 大小无关（mpv 有数据就开播，不等缓冲攒满）。代价只是内存，攒满才占满。
  static const int _defaultForwardBufferBytes = 40 * 1024 * 1024;

  /// 默认后向缓冲（`demuxer-max-back-bytes`）：往回跳时不用重新连服务器。
  /// 16 MB 在 Source 码率下约 14 秒，够「后退 10 秒」那一下。比前向小，是把
  /// 内存让给更要紧的前向：峰值比原来（前后各 20 MB）只多约 16 MB。
  static const int _defaultBackBufferBytes = 16 * 1024 * 1024;

  /// 「扩大缓冲区」开着时前后都用它（与改动前一致）。
  static const int _expandedBufferBytes = 64 * 1024 * 1024;

  bool get _expandBuffer => _configService[ConfigKey.EXPAND_BUFFER] == true;

  /// 交给 `PlayerConfiguration.bufferSize`。⛔ media_kit 拿它**同时**设前向和
  /// 后向两个上限，后向要在 [_applyPlayerConfigurationInner] 里单独改回来。
  int _getBufferSize() =>
      _expandBuffer ? _expandedBufferBytes : _defaultForwardBufferBytes;

  int _getBackBufferSize() =>
      _expandBuffer ? _expandedBufferBytes : _defaultBackBufferBytes;

  // 应用播放器配置
  Future<void> _applyPlayerConfiguration() =>
      // ⛔ 下面每一个 `setProperty` 都是同步的 `mpv_set_property_string` FFI
      // 调用（media_kit `real.dart`，`async` 配置只管 `_setProperty`，管不到
      // 这个公开方法），要拿 mpv 的 core 锁。core 线程一旦忙住，这里就把主
      // isolate 一起钉在原地——留个名字，下次卡死时看得见是钉在这儿。
      HangBreadcrumb.guard('mpv-apply-config', _applyPlayerConfigurationInner);

  Future<void> _applyPlayerConfigurationInner() async {
    if (player.platform is! NativePlayer) return;

    final platform = player.platform as NativePlayer;

    // mpv 网络调优（issue #110）：media_kit 把 network-timeout 硬编码成 5 秒，
    // 过短的超时会让 mpv 频繁自我重连，而重连时的 TLS close_notify 正是那条
    // `tcp: ffurl_write returned 0xffffd8ba`。详见 MpvTuning 的注释。
    await MpvTuning.apply(player);

    // 后向缓冲单独设：media_kit 建播放器时把它和前向设成了同一个 bufferSize。
    // 失败只记日志——退回的是前后同大，播放照常。
    try {
      final backBytes = _getBackBufferSize().toString();
      await platform.setProperty('demuxer-max-back-bytes', backBytes);
      LogUtils.d(
        '缓冲上限: 前向 ${_getBufferSize() >> 20} MB, 后向 ${_getBackBufferSize() >> 20} MB',
        'MyVideoStateController',
      );
    } catch (e) {
      LogUtils.w('设置 demuxer-max-back-bytes 失败: $e', 'MyVideoStateController');
    }

    try {
      // 设置视频同步模式
      String videoSync = _configService[ConfigKey.VIDEO_SYNC];
      await platform.setProperty("video-sync", videoSync);
      LogUtils.d('设置视频同步模式: $videoSync', 'MyVideoStateController');

      // 允许加载被 mpv 判定为“潜在不安全”的播放列表/URL（content://、fd:// 等）
      // 参考 media-kit issue #1002
      // 还是没效果，只能先用 copy 大法临时解决了
      await platform.setProperty("load-unsafe-playlists", "yes");
      LogUtils.d('允许加载潜在不安全的播放列表/URL', 'MyVideoStateController');

      // ⛔ 安卓音频输出（ao）不许在这里改：media_kit 创建播放器时已给安卓所有
      // 播放器设了 `ao=opensles`（real.dart `_create`）。这里以前按设置开关改成
      // `audiotrack,opensles`，那就是 issue #138 的根因——我们打包的 libmpv
      // （mpv 78d43740，2023-09）里 ao_audiotrack 的 jmethodID 是进程级全局表，
      // 一个实例释放就清空它，另一个 audiotrack 实例的线程随即 `mid == null`
      // abort（叠两个详情页再返回必现）。上游 mpv 46fe3cded0 才加了引用计数。

      // 设置硬件解码
      bool enableHA = _configService[ConfigKey.ENABLE_HARDWARE_ACCELERATION];
      if (enableHA) {
        String hwdec = _configService[ConfigKey.HARDWARE_DECODING];
        await platform.setProperty("hwdec", hwdec);
        LogUtils.d('设置硬件解码: $hwdec', 'MyVideoStateController');
      } else {
        await platform.setProperty("hwdec", "no");
        LogUtils.d('禁用硬件解码', 'MyVideoStateController');
      }
    } catch (e) {
      LogUtils.e('应用播放器配置失败: $e', tag: 'MyVideoStateController', error: e);
    }
  }

  @override
  void onClose() {
    LogUtils.i('MyVideoStateController onClose 被调用', 'MyVideoStateController');
    LocalMediaDerivationService.maybe?.resumeBackground();
    _isDisposed = true;
    // 立刻撤，不等后面几个 await 之后的常规清理：这段时间里回桌面，系统会把一个
    // 没人认领的页面缩进小窗。
    unawaited(_disarmPiPAutoEnter());
    videoZoomInterruptSignal.value++;
    PageDepartureGuard.detach(this);
    if (Get.isRegistered<XrImmersiveService>()) {
      final xr = Get.find<XrImmersiveService>();
      if (xr.onImmersiveEnded == _onImmersiveEnded) {
        xr.onImmersiveEnded = null;
        xr.onImmersiveEndedMediaId = null;
      }
      if (xr.onSourceRefreshRequested == _onImmersiveSourceExpired) {
        xr.onSourceRefreshRequested = null;
        xr.onSourceRefreshRequestedMediaId = null;
      }
      if (xr.onVrFormatPicked == _onImmersiveVrFormatPicked) {
        xr.onVrFormatPicked = null;
      }
    }

    // ⛔ 桌面全屏会话在这里放手，**不在** relinquishFullscreenForRouteHandoff 里。
    //
    // 这是「桌面端已经不在全屏播放了」唯一靠得住的信号：页面被 pushReplacement
    // 顶掉、被强退、被换成一条根本播不了的片子（站外短链 / 私密视频），都只会
    // 走到这里。放手之后如果原生全屏还开着却没人接手，[DesktopNativeFullscreen]
    // 会当作孤儿会话收掉——退全屏、还原窗口几何、把标题栏和侧边导航放回来。
    // 少了这一笔，窗口就会铺满屏幕停在详情页上（2026-08-31 用户报障）。
    DesktopNativeFullscreen.release(this);

    // 移动端若在全屏中被直接销毁（如路由强退，未经 PopScope 正常退出）时，
    // 兜底恢复系统 UI 与方向基线，避免停留在横屏/隐藏状态栏。正常退出走
    // exitFullscreen（含 native 退出与方向恢复）；路由接力时
    // relinquishFullscreenForRouteHandoff 已将 isFullscreen 置 false，此处自然跳过。
    if (isFullscreen.value && (GetPlatform.isAndroid || GetPlatform.isIOS)) {
      try {
        appS.showSystemUI();
      } catch (e) {
        LogUtils.e('销毁时恢复系统 UI 失败', tag: 'MyVideoStateController', error: e);
      }
      unawaited(DeviceFormFactorUtils.applyMobileOrientationPolicy());
    }

    // Controller 销毁时如果仍持有 PiP 所有权，释放它，避免残留状态影响后续 PiP。
    if (_pipOwnerKey == _pipControllerKey) {
      _pipOwnerKey = null;
    }

    // 首先取消所有定时器，避免dispose后还有回调执行
    _positionUpdateThrottleTimer?.cancel();
    _displayUpdateTimer?.cancel();
    _lockButtonHideTimer?.cancel();
    _autoHideTimer?.cancel();
    _mouseMovementTimer?.cancel();
    _resumeTipTimer?.cancel();
    _vrSuggestionTimer?.cancel();
    _speedChangeDebouncer?.cancel();
    _bufferUpdateThrottleTimer?.cancel();
    _previewSeekThrottleTimer?.cancel();
    _previewInitDebounceTimer?.cancel();
    _previewAutoDisposeTimer?.cancel();
    _videoSourceExpirationTimer?.cancel();
    _healthSnapshotTimer?.cancel();
    // 提示中枢自带停留计时器与 Rx，放在这里一并释放，
    // 避免销毁后计时器回调再去改已经没人看的状态。
    noticeCenter.dispose();
    LogUtils.d('所有定时器已取消', 'MyVideoStateController');

    // 取消网络请求
    _cancelToken.cancel("Controller is being disposed");
    LogUtils.d('网络请求已取消', 'MyVideoStateController');

    WidgetsBinding.instance.removeObserver(this);

    // 系统栏样式不用在这里恢复：页面一摘掉，它的声明就不在图层树里了，
    // 下一帧自然轮到下面那一页或根上的主题兜底（见 system_bars.dart）。

    animationController.dispose();
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();

    final historyVideoId = videoId;
    final historyPosition = currentPosition;
    // 预热打开过、但用户一直没按播放：时长虽然拿到了，人其实没看。按 0 处理，
    // 下面的「duration <= 0 不写」就会跳过——和没预热时进出详情页的结果一样。
    final historyDuration = _hasNotStartedDeferredPlayback
        ? Duration.zero
        : totalDuration.value;
    // ⛔ 本地库的进度**同步落**，不能跟着下面那串异步收尾走：写库本身是同步的
    // （sqlite3 同步 API），而异步收尾要先 await 掉播放器 dispose 那一串，
    // 进程在这中间被杀（后台回收 / 摘下头显）这一次就白记了。
    _saveLocalLibraryProgress(historyPosition, historyDuration, flush: true);
    unawaited(
      _disposeAsyncResources(
        videoId: historyVideoId,
        position: historyPosition,
        duration: historyDuration,
      ).catchError((Object error, StackTrace stackTrace) {
        LogUtils.e(
          '异步释放视频资源失败',
          tag: 'MyVideoStateController',
          error: error,
          stackTrace: stackTrace,
        );
      }),
    );
    super.onClose();
  }

  Future<void> _disposeAsyncResources({
    required String? videoId,
    required Duration position,
    required Duration duration,
  }) async {
    await _runCleanupStep('取消播放器订阅', _cancelSubscriptions);
    await _runCleanupStep('取消配置订阅', _cancelConfigSubscriptions);
    await _runCleanupStep(
      '取消系统音量订阅',
      () async => _volumeListenerDisposer?.cancel(),
    );
    await _runCleanupStep(
      '取消画中画订阅',
      () async => _pipModeSubscription?.cancel(),
    );
    await _runCleanupStep('撤销离开时自动画中画', _disarmPiPAutoEnter);
    await _runCleanupStep(
      '取消自动全屏监听',
      () async => _disposeAutoFullscreenWatchers(),
    );
    await _runCleanupStep(
      '取消沉浸换片喊停监听',
      () async => _disposeImmersiveSwitchAbortWatchers(),
    );
    await _runCleanupStep('取消 VR 格式监听', () async {
      _vrFormatWorker?.dispose();
      _vrFormatWorker = null;
      vrGyroTracker.dispose();
    });
    await _runCleanupStep('停止加载速率监听', _unobservePlayerLoadingSpeed);
    await _runCleanupStep('释放预览播放器', _disposePreviewPlayer);
    await _runCleanupStep('释放主播放器', player.dispose);
    LogUtils.i(
      '主播放器已释放 (RSS: ${LogUtils.currentRssMb()}MB)',
      'MyVideoStateController',
    );

    if (videoId == null ||
        duration <= Duration.zero ||
        _configService[ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS] != true) {
      return;
    }

    // 开头几秒当作没看（删行）、末尾几秒记成看完，口径在服务里。
    await _runCleanupStep(
      '保存播放历史',
      () => _playbackHistoryService.recordPosition(
        videoId,
        duration.inMilliseconds,
        position.inMilliseconds,
      ),
    );
  }

  Future<void> _runCleanupStep(
    String operation,
    Future<void> Function() cleanup,
  ) async {
    try {
      await cleanup();
    } catch (e, stackTrace) {
      try {
        LogUtils.e(
          '$operation失败',
          tag: 'MyVideoStateController',
          error: e,
          stackTrace: stackTrace,
        );
      } catch (loggingError) {
        debugPrint(
          '$operation failed; logging also failed with '
          '${loggingError.runtimeType}',
        );
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // LogUtils.d('应用生命周期状态变更: $state', 'MyVideoStateController');

    // 当应用从后台恢复到前台时
    if (state == AppLifecycleState.resumed) {
      // LogUtils.d('应用进入前台，设置默认屏幕亮度', 'MyVideoStateController');
      setDefaultBrightness();
      // 进出事件是兜底之外的唯一信号；万一漏了（例如系统报已进入却没真进），回前台时对一次账。
      if (isPiPMode.value && GetPlatform.isAndroid) {
        unawaited(
          AndroidPip.isInPip().then((inPip) {
            if (!inPip) _handlePiPStatus(false);
          }),
        );
      }
    }

    super.didChangeAppLifecycleState(state);
  }

  // 取消监听
  Future<void> _cancelSubscriptions() async {
    await Future.wait([
      bufferingSubscription?.cancel() ?? Future.value(),
      positionSubscription?.cancel() ?? Future.value(),
      durationSubscription?.cancel() ?? Future.value(),
      widthSubscription?.cancel() ?? Future.value(),
      heightSubscription?.cancel() ?? Future.value(),
      playingSubscription?.cancel() ?? Future.value(),
      bufferSubscription?.cancel() ?? Future.value(),
      errorSubscription?.cancel() ?? Future.value(), // 取消错误监听订阅
      mpvLogSubscription?.cancel() ?? Future.value(),
      completedSubscription?.cancel() ?? Future.value(),
    ]);
  }

  /// 取消**配置项**的监听。
  ///
  /// ⛔ 它们刻意不在 [_cancelSubscriptions] 里：那个方法每次**切清晰度/换源**
  /// 都会被调（见 `resetVideoInfo` 一带），而它只在 `onInit` 建过一次、
  /// `_setupListenersAfterOpen` 也不重建 —— 混在一起的结果是「切过一次清晰度
  /// 之后，播放中再改『循环播放』/『池内续播』就不再下发给 mpv 了」。
  /// 这两条订阅的寿命应该跟 controller 走，只在 [onClose] 收。
  Future<void> _cancelConfigSubscriptions() async {
    await Future.wait([
      repeatSettingSubscription?.cancel() ?? Future.value(),
      continueInQueueSettingSubscription?.cancel() ?? Future.value(),
      _pipAutoEnterSettingSubscription?.cancel() ?? Future.value(),
      _pipAutoEnterCastingSubscription?.cancel() ?? Future.value(),
      _pipAutoEnterOverlaySubscription?.cancel() ?? Future.value(),
    ]);
  }

  /// 进页面时等预取最多等多久。正常情况下详情约 0.4–0.9 s、视频源约
  /// 1.2–1.7 s，而且预取早就出发了；超过这个数多半是那条请求卡住了
  /// （预取不重试、超时 15 s），不如自己发一份（自己的请求带重试）。预取那份
  /// 照样跑完，结果进缓存不浪费。
  static const Duration _prefetchGateTimeout = Duration(seconds: 3);

  /// 等预取的闸门；按时等到返回 true，超时返回 false。闸门本身只会正常完成。
  Future<bool> _awaitPrefetchGate(Future<void> gate) async {
    var arrived = true;
    await gate.timeout(
      _prefetchGateTimeout,
      onTimeout: () {
        arrived = false;
      },
    );
    return arrived;
  }

  /// 获取视频详情信息
  void fetchVideoDetail(String videoId) async {
    if (_isDisposed) return;

    LogUtils.i('开始获取视频详情，videoId: $videoId', 'MyVideoStateController');
    _markStartup('进详情');
    pageLoadingState.value = VideoDetailPageLoadingState.loadingVideoInfo;
    videoErrorMessage.value = null;
    mainErrorWidget.value = null;

    // 卡片悬停 / 长按预览时发起的预取还在路上：接着等它，不另发一份。
    // 闸门只会正常完成；预取失败时下面照常查缓存、不中就自己请求，错误页由这里给。
    if (_cacheManager.getVideoInfo(videoId) == null) {
      final pendingPrefetch = VideoDetailPrefetcher.instance.pendingDetail(
        videoId,
      );
      if (pendingPrefetch != null) {
        _markStartup(
          await _awaitPrefetchGate(pendingPrefetch)
              ? '等到预取的详情'
              : '预取详情没及时回来，自己请求',
        );
        if (_isDisposed) return;
      }
    }

    // 检查视频信息缓存
    final cachedVideoInfo = _cacheManager.getVideoInfo(videoId);
    if (cachedVideoInfo != null) {
      final bool cachedHasPlayableDetail =
          cachedVideoInfo.fileUrl != null || cachedVideoInfo.isExternalVideo;

      // 刚预取回来的详情（一分钟内、卡片上没点过赞）点赞态是新鲜的，不必再
      // 补拉一次 `/video/<id>`（见下方 `_refreshVideoLikeInfo`）。
      final bool cachedIsFresh = VideoDetailPrefetcher.instance.consumeFresh(
        videoId,
        cachedVideoInfo,
      );
      // 缓存命中时，先将 liked 和 numLikes 设置为 null 表示 loading 状态
      // （注：`copyWith` 是 `?? this.x` 写法，传 null 实际保留缓存值）
      videoInfo.value = cachedVideoInfo.copyWith(liked: null, numLikes: null);
      _showInitialToolbarsAfterVideoInfoReadyIfNeeded();

      if (cachedHasPlayableDetail) {
        // 视频源是起播的关键路径，第一个发（理由同下方网络分支）。
        if (cachedVideoInfo.fileUrl != null &&
            !cachedVideoInfo.isExternalVideo) {
          fetchVideoSource();
        } else if (cachedVideoInfo.isExternalVideo) {
          // 对于站外视频，直接设置为idle状态
          pageLoadingState.value = VideoDetailPageLoadingState.idle;
          // 设置站外视频的默认宽高比（16:9）
          aspectRatio.value = 16 / 9;
          // 站外视频不需要播放器准备，直接设置为true
          videoPlayerReady.value = true;
          LogUtils.d('站外视频（缓存命中），直接设置为idle状态', 'MyVideoStateController');
        }

        // 让出一拍，等视频源请求真正发出去（理由同下方网络分支）。
        await Future<void>.delayed(Duration.zero);
        if (_isDisposed) return;

        // 收藏 / 播放列表 / 下载状态（不阻塞UI渲染）
        _clearWatchLaterInvalid();
        unawaited(checkFavoriteAndPlaylistStatus());
        unawaited(checkDownloadTaskStatus());

        // 附带任务并行执行，但不等待
        Future.wait(<Future<void>>[
          _addHistoryRecord(),
          if (cachedVideoInfo.user?.id case final String authorId)
            _initializeAuthorVideosController(authorId),
          // Oreno3D 匹配只在没有 extData 的情况下做
          if (oreno3dVideoDetail.value == null &&
              (extData == null ||
                  !extData!.containsKey('oreno3dVideoDetailInfo')))
            _tryMatchOreno3dVideo(),
          // 异步请求最新点赞信息
          if (!cachedIsFresh) _refreshVideoLikeInfo(videoId, cachedVideoInfo),
        ]).catchError((e) {
          if (!_isDisposed) {
            LogUtils.w('并行任务执行失败: $e', 'MyVideoStateController');
          }
          return <void>[];
        });

        return;
      }

      LogUtils.d('缓存命中但缺少可播放详情，继续请求完整视频详情: $videoId', 'MyVideoStateController');
      _cacheManager.clearVideoCache(videoId);
      fetchVideoDetail(videoId);
      return;
    } else {
      try {
        if (_isDisposed) return;

        // 1. 获取视频信息(私密视频会以异常的形式捕获)
        var res = await _apiService.get(
          '/video/$videoId',
          cancelToken: _cancelToken,
        );

        if (_isDisposed) return;

        videoInfo.value = video_model.Video.fromJson(res.data);
        IwaraDifferentSiteRecovery.markResolved('video:$videoId');

        // 缓存视频信息
        _cacheManager.cacheVideoInfo(videoId, videoInfo.value!);

        _showInitialToolbarsAfterVideoInfoReadyIfNeeded();

        if (videoInfo.value == null) {
          if (!_isDisposed) {
            mainErrorWidget.value = CommonErrorWidget(
              text: slang.t.videoDetail.videoInfoIsEmpty,
              children: [
                ElevatedButton(
                  onPressed: () => AppService.tryPop(),
                  child: Text(slang.t.common.back),
                ),
              ],
            );
          }
          return;
        }

        // 获取作者ID用于后续操作
        String? authorId = videoInfo.value!.user?.id;

        // 1. 视频源是起播的关键路径，第一个发。下面的附带任务各自在第一个
        //    await 之前都有同步工作（写历史、建作者列表控制器、oreno3d 打分），
        //    排在它前面就是让起播干等。
        if (videoInfo.value!.fileUrl != null &&
            !videoInfo.value!.isExternalVideo) {
          fetchVideoSource();
        } else if (videoInfo.value!.isExternalVideo) {
          // 对于站外视频，直接设置为idle状态
          pageLoadingState.value = VideoDetailPageLoadingState.idle;
          // 设置站外视频的默认宽高比（16:9）
          aspectRatio.value = 16 / 9;
          // 站外视频不需要播放器准备，直接设置为true
          videoPlayerReady.value = true;
          LogUtils.d('站外视频，跳过视频源获取，直接设置为idle状态', 'MyVideoStateController');
        }

        // 让出一拍：视频源请求的微任务链先走到真正的网络发送，再发别的。
        // 详情接口刚用完的那条连接（已握过手）正空闲在池里，谁先走到
        // `_getConnection` 谁拿到；其余请求要各自重新握手（经代理约 0.65–1.5 s）。
        // 下面的状态查询链路比视频源短，同一拍发出去会抢在它前面。
        await Future<void>.delayed(Duration.zero);
        if (_isDisposed) return;

        // 2. 收藏 / 播放列表 / 下载状态只依赖 videoId，紧接着查。
        //    ⛔ 以前排在 `await Future.wait(附带任务)` 之后，而 oreno3d 匹配最多要
        //    3 次搜索 + 3 次详情（还要过代理），按钮状态因此晚好几秒才对。
        _clearWatchLaterInvalid();
        unawaited(checkFavoriteAndPlaylistStatus());
        unawaited(checkDownloadTaskStatus());

        // 3. 附带任务，互不依赖，并行跑；各自内部已吞掉异常。
        final List<Future<void>> parallelTasks = [
          _addHistoryRecord(),
          if (authorId != null) _initializeAuthorVideosController(authorId),
          // Oreno3D 匹配只在没有 extData 的情况下做
          if (oreno3dVideoDetail.value == null &&
              (extData == null ||
                  !extData!.containsKey('oreno3dVideoDetailInfo')))
            _tryMatchOreno3dVideo(),
        ];
        await Future.wait(parallelTasks);
      } on DioException catch (e) {
        if (_isDisposed || e.type == DioExceptionType.cancel) {
          LogUtils.w('请求被取消或Controller已销毁', 'MyVideoStateController');
          return;
        }
        LogUtils.e(
          '获取视频详情失败 (Dio): $e',
          tag: 'MyVideoStateController',
          error: e,
        );

        // 跨站资源（主站模式打开 AI 站视频，或反之）：不是加载失败，而是站点选错了。
        // 切站会退回首页并重建整棵树，本页连同评论/相关一起作废，由 reopen 在新
        // 站点重新开一张干净的详情页，所以这里什么都不用做，直接 return。
        //
        // ⛔ reopen 要把**进来时的意图**一并带过去：Quest 上从沉浸面板「接着看」点到另一个站的片，
        // 本页是 forceAutoPlay 进来的（片源一开就 present 回幕布）；重开的那张若是裸的详情页，
        // 幕布就会停在「正在加载下一条」等到超时，用户回应用看到的也不是那条片的详情页。
        // 视频池引用同理（否则重开后「接着看」只剩稍后再看）。
        if (await IwaraDifferentSiteRecovery.recover(
          e,
          resourceKey: 'video:$videoId',
          reopen: () => NaviService.navigateToVideoDetailPage(
            videoId,
            forceAutoPlay: forceAutoPlay || _immersiveRequested,
            playbackQueueRef: playbackQueueRef,
          ),
        )) {
          return;
        }
        // 走到这里 = 这张页面打不开了（跨站也救不回 / 私密 / 删除 / 其它）。幕布若正等着这条，放它一马。
        _abortImmersiveSwitchIfPending(CommonUtils.parseExceptionMessage(e));

        if (!_isDisposed) {
          if (e.response?.statusCode == 403) {
            var data = e.response?.data;
            if (data != null &&
                data['message'] != null &&
                data['message'] == 'errors.privateVideo') {
              User author = User.fromJson(data['data']['user']);
              mainErrorWidget.value = PrivateOrDeletedVideoWidget(
                author: author,
                isPrivate: true,
              );
              // 在稍后再看里的话，把它标成失效——列表页会画成灰卡片 + 「已失效」
              // 角标。只标记不删除（点一下东西就消失太惊悚）。
              _markWatchLaterInvalid();
            }
          } else if (e.response?.statusCode == 404) {
            _markWatchLaterInvalid();
            mainErrorWidget.value = PrivateOrDeletedVideoWidget(
              isPrivate: false,
            );
          } else {
            String errorMessage = CommonUtils.parseExceptionMessage(e);
            mainErrorWidget.value = CommonErrorWidget(
              text: errorMessage,
              children: [
                ElevatedButton(
                  onPressed: () => AppService.tryPop(),
                  child: Text(slang.t.common.back),
                ),
              ],
            );
          }
        }
      } catch (e) {
        if (!_isDisposed) {
          LogUtils.e(
            '获取视频详情失败 (Other): $e',
            tag: 'MyVideoStateController',
            error: e,
          );
          String errorMessage = CommonUtils.parseExceptionMessage(e);
          _abortImmersiveSwitchIfPending(errorMessage);
          mainErrorWidget.value = CommonErrorWidget(
            text: errorMessage,
            children: [
              ElevatedButton(
                onPressed: () => AppService.tryPop(),
                child: Text(slang.t.common.back),
              ),
            ],
          );
        }
      }
    }
  }

  void _showInitialToolbarsAfterVideoInfoReadyIfNeeded() {
    if (_isDisposed || isLocalVideoMode) return;
    if (_initialToolbarsShownAfterVideoInfoReady) return;
    if (videoInfo.value == null) return;
    if (mainErrorWidget.value != null) return;

    _initialToolbarsShownAfterVideoInfoReady = true;
    showToolbars();

    // keep-visible 配置下不应启动自动隐藏相关定时器
    if (_configService[ConfigKey.DEFAULT_KEEP_VIDEO_TOOLBAR_VISABLE]) {
      _autoHideTimer?.cancel();
      return;
    }

    // 添加自动隐藏锁定按钮的定时器（与 onInit 的行为保持一致）
    _lockButtonHideTimer?.cancel();
    _lockButtonHideTimer = Timer(const Duration(seconds: 3), () {
      if (_isDisposed) return;
      if (isToolbarsLocked.value) {
        isLockButtonVisible.value = false;
      }
    });
  }

  /// 添加历史记录（异步）
  Future<void> _addHistoryRecord() async {
    try {
      if (videoInfo.value != null) {
        final historyRecord = HistoryRecord.fromVideo(videoInfo.value!);
        LogUtils.d(
          '添加历史记录: ${historyRecord.toJson()}',
          'MyVideoStateController',
        );
        await _historyRepository.addRecordWithCheck(historyRecord);
        if (_isDisposed) return;
      }
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.e('添加历史记录失败', tag: 'MyVideoStateController', error: e);
      }
    }
  }

  /// 初始化作者视频控制器（异步）
  Future<void> _initializeAuthorVideosController(String authorId) async {
    try {
      otherAuthorzVideosController = OtherAuthorzMediasController(
        mediaId: videoId!,
        userId: authorId,
        mediaType: MediaType.VIDEO,
      );
      otherAuthorzVideosController!.fetchRelatedMedias();
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.e('初始化作者视频控制器失败', tag: 'MyVideoStateController', error: e);
      }
    }
  }

  /// 获取视频源信息
  Future<void> fetchVideoSource({
    bool forceRefresh = false,
    bool? openPlayerAfterFetch,
  }) async {
    if (_isDisposed || videoInfo.value?.fileUrl == null) return;

    final shouldOpenPlayerAfterFetch =
        openPlayerAfterFetch ?? !_shouldKeepInitialPlaybackDeferred;

    if (shouldOpenPlayerAfterFetch) {
      _pendingOpenPlayerAfterVideoSourceFetch = true;
    }

    if (_videoSourceFetchFuture != null) {
      if (shouldOpenPlayerAfterFetch) {
        hasRequestedInitialPlayback.value = true;
      }
      LogUtils.d('视频源请求已在进行中，复用当前请求', 'MyVideoStateController');
      return _videoSourceFetchFuture!;
    }

    final future = _fetchVideoSourceInternal(
      forceRefresh: forceRefresh,
      openPlayerAfterFetch: shouldOpenPlayerAfterFetch,
    );
    _videoSourceFetchFuture = future;
    try {
      await future;
    } finally {
      if (identical(_videoSourceFetchFuture, future)) {
        _videoSourceFetchFuture = null;
      }
    }
    // 源到手、用户又没要求立刻播：先在暂停状态下把媒体打开（条件全在里面判）。
    unawaited(_prewarmDeferredPlayback());
  }

  /// 首次打开时要跳到的历史进度；失败、关了进度记录、或已经播过（切清晰度等
  /// 重取源）都返回 0。不抛异常，好让调用方把它和网络请求并行等。
  Future<Duration> _loadInitialResumePosition() async {
    try {
      if (!firstLoaded &&
          _configService[ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS]) {
        return await _playbackHistoryService.resumePosition(videoId!);
      }
    } catch (e) {
      LogUtils.e('还原历史记录失败: $e', tag: 'MyVideoStateController', error: e);
    }
    return Duration.zero;
  }

  Future<void> _fetchVideoSourceInternal({
    required bool forceRefresh,
    required bool openPlayerAfterFetch,
  }) async {
    if (_isDisposed || videoInfo.value?.fileUrl == null) return;

    if (openPlayerAfterFetch) {
      hasRequestedInitialPlayback.value = true;
    }

    pageLoadingState.value = VideoDetailPageLoadingState.loadingVideoSource;
    videoErrorMessage.value = null;
    // 从错误浮层回来（用户点了重试）：之前的判死和重试计数一笔勾销。
    // 自动重试自己调进来时错误浮层还没出，计数照常累加。
    if (videoSourceErrorMessage.value != null) {
      _openFailureRetries = 0;
      _missingSourceLabels.clear();
    }
    videoSourceErrorMessage.value = null;

    final cacheKey = videoInfo.value!.fileUrl!;
    final logVideoUrl = videoInfo.value!.fileUrl!;

    // 历史进度和视频源互不依赖：先把查库发出去，网络请求同时进行，
    // 两边都回来再用——原来是查完库才发请求，白白串行。
    final Future<Duration> resumePositionFuture = _loadInitialResumePosition();

    // 预取的视频源还在路上：接着等它（同 fetchVideoDetail 开头那段）。
    if (!forceRefresh && _cacheManager.getVideoSources(cacheKey) == null) {
      final pendingPrefetch = VideoDetailPrefetcher.instance.pendingSources(
        cacheKey,
      );
      if (pendingPrefetch != null) {
        _markStartup(
          await _awaitPrefetchGate(pendingPrefetch)
              ? '等到预取的视频源'
              : '预取视频源没及时回来，自己请求',
        );
        if (_isDisposed) return;
      }
    }
    var cachedSources = _cacheManager.getVideoSources(cacheKey);
    // 缓存里的链接快到期（与刷新定时器同一个 5 分钟提前量）：拿它开播只会
    // 半路 403，直接当没缓存，重新要一份。
    if (cachedSources != null && _videoSourcesExpireSoon(cachedSources)) {
      LogUtils.d('缓存视频源快过期，重新获取: $logVideoUrl', 'MyVideoStateController');
      _cacheManager.removeVideoSources(cacheKey);
      cachedSources = null;
    }

    if (cachedSources != null && !forceRefresh) {
      _deferredInitialPlaybackPosition = await resumePositionFuture;
      if (_isDisposed) return;
      _markStartup('视频源(缓存)');
      final serializedSources = cachedSources
          .map(
            (source) => {
              'id': source.id,
              'name': source.name,
              'view': source.view,
              'download': source.download,
              'type': source.type,
            },
          )
          .toList();
      LogUtils.d(
        '使用缓存视频源($logVideoUrl): ${jsonEncode(serializedSources)}',
        'MyVideoStateController',
      );
      _updateCurrentVideoSources(cachedSources);
      videoResolutions.value = CommonUtils.convertVideoSourcesToResolutions(
        cachedSources,
        filterPreview: true,
      );
      videoInfo.value = videoInfo.value!.copyWith(videoSources: cachedSources);
      // ⛔ 缓存分支以前不记过期时间、不起刷新定时器：缓存最多放 30 分钟，
      // 链接可能已经快到期，看到一半就 403。现在悬停预取让这条分支成了常态。
      _updateVideoSourceExpireTime(cachedSources);

      if (_isDisposed) return;

      final shouldOpenPlayerWhenReady =
          _consumeOpenPlayerAfterVideoSourceFetchRequest(
            openPlayerAfterFetch: openPlayerAfterFetch,
          );

      // 与网络分支一样在 finally 里置 idle。以前缓存分支不置：不立刻打开、或
      // 打开提前返回（清晰度列表为空等）时会停在 loadingVideoSource，清晰度 /
      // 下载按钮看它判「加载中」而一直置灰。悬停预取让这条分支成了常态。
      try {
        if (shouldOpenPlayerWhenReady) {
          await _startDeferredInitialPlayback(
            playOnOpen:
                _resolvePlayStateForInitialEntry() ||
                hasRequestedInitialPlayback.value,
          );
        }
      } finally {
        if (!_isDisposed) {
          pageLoadingState.value = VideoDetailPageLoadingState.idle;
        }
      }
      if (_isDisposed) return;
      _setupVideoSourceExpirationTimer();
      return;
    }

    try {
      if (forceRefresh && cachedSources != null) {
        LogUtils.i('强制刷新视频源，忽略缓存: $logVideoUrl', 'MyVideoStateController');
      }

      final fileUrl = videoInfo.value!.fileUrl!;
      final res = await XVersionSaltService.instance.requestVideoSources(
        fileUrl,
        (headers) => _apiService.get(
          fileUrl,
          headers: headers,
          cancelToken: _cancelToken,
        ),
        // 播放：重签失败时宁可先放低清，也别让视频打不开
        keepFirstOnRetryFailure: true,
        checkSiteTimeout: XVersionSaltService.playbackCheckSiteTimeout,
      );

      if (_isDisposed) return;
      _markStartup('视频源(网络)');
      _deferredInitialPlaybackPosition = await resumePositionFuture;
      if (_isDisposed) return;

      final List<dynamic> data = res.data;
      final List<VideoSource> sources = data
          .map((item) => VideoSource.fromJson(item))
          .toList();

      final serializedSources = sources
          .map(
            (source) => {
              'id': source.id,
              'name': source.name,
              'view': source.view,
              'download': source.download,
              'type': source.type,
            },
          )
          .toList();
      LogUtils.d(
        '接口获取视频源($logVideoUrl): ${jsonEncode(serializedSources)}',
        'MyVideoStateController',
      );

      // 签名失效时的 360 清单不进缓存：盐值修好后重开同一个视频，
      // 不该在 30 分钟里一直拿到它；之前的旧条目也删掉，链接快过期了
      if (XVersionSaltService.looksUnsigned(res.data)) {
        _cacheManager.removeVideoSources(cacheKey);
      } else {
        _cacheManager.cacheVideoSources(cacheKey, sources);
      }
      _updateCurrentVideoSources(sources);
      videoResolutions.value = CommonUtils.convertVideoSourcesToResolutions(
        sources,
        filterPreview: true,
      );

      _updateVideoSourceExpireTime(sources);

      videoInfo.value = videoInfo.value!.copyWith(videoSources: sources);

      if (_isDisposed) return;

      final shouldOpenPlayerWhenReady =
          _consumeOpenPlayerAfterVideoSourceFetchRequest(
            openPlayerAfterFetch: openPlayerAfterFetch,
          );

      if (shouldOpenPlayerWhenReady) {
        await _startDeferredInitialPlayback(
          playOnOpen:
              _resolvePlayStateForInitialEntry() ||
              hasRequestedInitialPlayback.value,
        );
      }

      _setupVideoSourceExpirationTimer();
    } catch (e) {
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      if (!_isDisposed) {
        LogUtils.e(
          '获取视频源失败 (Other): $e',
          tag: 'MyVideoStateController',
          error: e,
        );
        videoSourceErrorMessage.value = errorMessage;
      }
    } finally {
      if (!_isDisposed) {
        pageLoadingState.value = VideoDetailPageLoadingState.idle;
      }
    }
  }

  /// 刷新定时器在过期前多久动手；缓存里的链接离过期不到这么久也不再拿来开播。
  static const Duration _videoSourceRefreshLead = Duration(minutes: 5);

  static DateTime? _videoSourcesExpireTime(List<VideoSource> sources) {
    for (final source in sources) {
      final view = source.view;
      if (view == null) continue;
      final expireTime = CommonUtils.getVideoLinkExpireTime(view);
      if (expireTime != null) return expireTime;
    }
    return null;
  }

  static bool _videoSourcesExpireSoon(List<VideoSource> sources) {
    final expireTime = _videoSourcesExpireTime(sources);
    if (expireTime == null) return false;
    return DateTime.now().isAfter(expireTime.subtract(_videoSourceRefreshLead));
  }

  /// 从清单里取链接的过期时间（所有清晰度共用一个，取到第一个即可）。
  void _updateVideoSourceExpireTime(List<VideoSource> sources) {
    _currentVideoSourceExpireTime = _videoSourcesExpireTime(sources);
    if (_currentVideoSourceExpireTime != null) {
      LogUtils.d(
        '视频源过期时间: $_currentVideoSourceExpireTime',
        'MyVideoStateController',
      );
    }
  }

  /// 切换清晰度
  Future<void> switchResolution(String resolutionTag) async {
    // 检查控制器是否已销毁
    if (_isDisposed) {
      return;
    }

    if (resolutionTag == currentResolutionTag.value) {
      return;
    }

    // 通过tag找出对应的视频源
    String? url = CommonUtils.findUrlByResolutionTag(
      videoResolutions,
      resolutionTag,
    );
    if (url == null || url.isEmpty) {
      noticeCenter.reportApp(PlayerNoticeKind.noVideoSource);
      return;
    }

    // 错误浮层还在时用户自己换了档（「这一档缺失，可以换一档」就是让人这么做的）：
    // 撤掉浮层再按新档打开，否则新档播起来了浮层还盖着。新档也打不开会重新报。
    if (videoSourceErrorMessage.value != null) {
      videoSourceErrorMessage.value = null;
      _openFailureRetries = 0;
    }

    // 如果播放器已经准备好，使用无缝切换模式
    if (videoPlayerReady.value) {
      await _switchResolutionSeamlessly(
        resolutionTag,
        url,
        playOnOpen: videoPlaying.value,
      );
    } else {
      // 如果播放器还未准备好，使用原有的重置模式
      await resetVideoInfo(
        title: videoInfo.value!.title ?? '',
        resolutionTag: resolutionTag,
        videoResolutions: videoResolutions.toList(),
        position: currentPosition,
        playOnOpen: videoPlaying.value,
      );
    }
  }

  /// 无缝切换分辨率（不显示骨架屏）
  Future<void> _switchResolutionSeamlessly(
    String resolutionTag,
    String url, {
    Duration? startPosition,
    bool playOnOpen = true,
  }) async {
    if (_isDisposed) return;
    int? mediaSourceGeneration;

    // 尝试从本地下载获取文件
    String finalUrl = url;
    if (videoId != null) {
      try {
        final localPath = await _downloadedPlaybackPath(resolutionTag);

        if (localPath != null && !_isDisposed) {
          // 使用本地文件路径
          finalUrl = 'file://$localPath';
          LogUtils.i(
            '使用本地下载文件播放: videoId=$videoId, quality=$resolutionTag, path=$localPath',
            'MyVideoStateController',
          );
        }
      } catch (e) {
        LogUtils.w('检查本地文件失败，使用在线播放: $e', 'MyVideoStateController');
      }
    }

    // 设置缓冲状态，显示 loading 动画
    videoLoadingSpeedBytesPerSecond.value = null;
    videoBuffering.value = true;

    // 取消现有订阅但不重置 videoPlayerReady
    await _cancelSubscriptions();
    if (_isDisposed) return;

    // 清理缓冲区
    _clearBuffers();

    // 更新分辨率信息
    currentResolutionTag.value = resolutionTag;
    sliderDragLoadFinished.value = true;

    try {
      // 打开新的视频源
      videoPlaying.value = playOnOpen;
      LogUtils.i(
        '播放器即将播放视频源 [无缝切换] - 分辨率: $resolutionTag, URL: ${WebDavGateway.redact(finalUrl)}, 起始位置: ${startPosition?.inSeconds ?? currentPosition.inSeconds}秒, 是否本地文件: ${finalUrl.startsWith("file://")}',
        'MyVideoStateController',
      );
      mediaSourceGeneration = _beginCurrentMediaSourceOpen(finalUrl);
      await player.open(
        Media(finalUrl, start: startPosition ?? currentPosition),
        play: playOnOpen,
      );
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: true);
      await _applyRepeatMode();

      if (_isDisposed) return;

      // 重新设置监听器（包括 buffering 监听器）
      _setupListenersAfterOpen();
      // 切换清晰度后恢复当前播放倍速（open 会把倍速重置为 1.0）
      _applyPlaybackSpeedAfterOpen();
    } catch (e) {
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: false);
      if (_isDisposed) return;
      LogUtils.e('无缝切换分辨率失败: $e', tag: 'MyVideoStateController', error: e);

      // 切换失败时清理状态
      videoBuffering.value = false;

      // 如果无缝切换失败，回退到重置模式
      videoErrorMessage.value =
          '${slang.t.videoDetail.player.errorWhileLoadingVideoSource}: $e';
    }
  }

  /// 重置视频信息并加载新视频
  Future<void> resetVideoInfo({
    required String title,
    required String resolutionTag,
    required List<VideoResolution> videoResolutions,
    Duration position = Duration.zero,
    bool playOnOpen = true,

    /// 由 [_prewarmDeferredPlayback] 发起：用户还没按播放，打开期间按下的那一下
    /// 要在打开完成后补上（见下面的对账）。
    bool prewarm = false,
  }) async {
    if (_isDisposed) return;
    // 不是预热的打开都是「真要看」：预热留下的预读限制不能带过去。
    if (!prewarm) await _releasePrewarmReadaheadLimit();
    pageLoadingState.value = VideoDetailPageLoadingState.applyingSolution;
    videoLoadingSpeedBytesPerSecond.value = null;
    // 重置状态
    await _cancelSubscriptions();
    _clearBuffers();

    this.videoResolutions.value = videoResolutions;
    currentPosition = position;
    currentResolutionTag.value = resolutionTag;
    sliderDragLoadFinished.value = true;
    videoBuffering.value = true;
    videoPlaying.value = playOnOpen;
    videoErrorMessage.value = null; // 清空之前的错误信息
    mainErrorWidget.value = null;

    // 设置播放模式
    await _applyRepeatMode();

    String? url = CommonUtils.findUrlByResolutionTag(
      videoResolutions,
      resolutionTag,
    );
    if (url == null || url.isEmpty) {
      if (!_isDisposed) {
        mainErrorWidget.value = CommonErrorWidget(
          text: slang.t.videoDetail.noVideoSourceFound,
          children: [
            ElevatedButton(
              onPressed: () => AppService.tryPop(),
              child: Text(slang.t.common.back),
            ),
          ],
        );
      }
      return;
    }

    // 尝试从本地下载获取文件
    String finalUrl = url;
    if (videoId != null) {
      try {
        final localPath = await _downloadedPlaybackPath(resolutionTag);

        if (localPath != null && !_isDisposed) {
          // 使用本地文件路径
          finalUrl = 'file://$localPath';
          LogUtils.i(
            '使用本地下载文件播放: videoId=$videoId, quality=$resolutionTag, path=$localPath',
            'MyVideoStateController',
          );
        }
      } catch (e) {
        LogUtils.w('检查本地文件失败，使用在线播放: $e', 'MyVideoStateController');
      }
    }

    // ⛔ 先等 onInit 把代理和 mpv 网络参数设好再打开。详情 + 视频源都命中缓存
    // （预取过）时，从 fetchVideoDetail 走到这里只隔几个微任务，而 onInit 在
    // 手机上还停在取系统音量的平台通道上、桌面上停在逐条 setProperty 的 await
    // 之间——不等的话第一次打开不走应用代理、超时还是 media_kit 的 5 秒
    // （Opus 审查 2026-11-21）。网络分支隔着一整次请求，原本就赶得上。
    if (!_playerConfigApplied.isCompleted) {
      await _playerConfigApplied.future;
    }
    if (_isDisposed) return;
    int? mediaSourceGeneration;
    try {
      LogUtils.i(
        '播放器即将播放视频源 [重置模式] - 分辨率: $resolutionTag, URL: $finalUrl, 起始位置: ${currentPosition.inSeconds}秒, 是否本地文件: ${finalUrl.startsWith("file://")}',
        'MyVideoStateController',
      );
      mediaSourceGeneration = _beginCurrentMediaSourceOpen(finalUrl);
      _markStartup(prewarm ? '预热打开' : '打开');
      await player.open(
        Media(finalUrl, start: currentPosition),
        play: playOnOpen,
      );
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: true);
      _markStartup('打开返回');
      final playRequestedWhileOpening = _playRequestedWhileOpening;
      _playRequestedWhileOpening = false;
      // 打开是异步的，这期间用户完全可能改主意（在加载转圈上按了暂停）。
      // playOnOpen 是**打开之前**算出来的，而 open(play: true) 又会盖掉期间那次
      // pause()，所以必须在打开之后按最终意图再对一次账，否则「加载中按暂停」
      // 看起来完全没生效。
      if (playOnOpen && _suppressAutoPlayOnReady) {
        await player.pause();
        videoPlaying.value = false;
      } else if (!playOnOpen &&
          !_suppressAutoPlayOnReady &&
          (playRequestedWhileOpening ||
              (prewarm && hasRequestedInitialPlayback.value))) {
        // 反方向的同一笔账：这次是暂停着打开的（预热，或预热后出错重开、切清晰度），
        // 打开途中用户按了播放——那一下在 requestInitialPlayback 里只登记了意图
        // （媒体正在打开，不能再开一次），这里补上。
        await _releasePrewarmReadaheadLimit();
        await player.play();
        videoPlaying.value = true;
      }
      // open 返回只代表 loadfile 发出去了；连服务器、读文件头都在这之后，
      // 这一段在界面上叫「正在连接视频服务器」。
      pageLoadingState.value = VideoDetailPageLoadingState.addingListeners;
    } catch (e) {
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: false);
      _playRequestedWhileOpening = false;
      if (_isDisposed) return;
      if (prewarm && !hasRequestedInitialPlayback.value) {
        // 用户还没要看，预热失败不该把错误页甩到他脸上；点播放时会正常重新打开，
        // 真打不开那次再报。
        LogUtils.w('预热打开视频失败，等用户点播放再试: $e', 'MyVideoStateController');
        await _releasePrewarmReadaheadLimit();
        return;
      }
      LogUtils.e('Player open 出错: $e', tag: 'MyVideoStateController', error: e);
      videoErrorMessage.value =
          '${slang.t.videoDetail.player.errorWhileLoadingVideoSource}: $e';
      return;
    }
    if (_isDisposed) return;
    try {
      _setupListenersAfterOpen();
      _applyPlaybackSpeedAfterOpen();

      await setShader();
    } catch (e) {
      if (_isDisposed) return;
      LogUtils.e('设置监听器时出错: $e', tag: 'MyVideoStateController', error: e);
      videoErrorMessage.value =
          '${slang.t.videoDetail.player.errorWhileSettingUpListeners}: $e';
    }
  }

  // 封装监听器设置
  void _setupListenersAfterOpen() {
    if (_isDisposed) return;

    // 每条 player.open 路径都汇到这里，是重置提示状态唯一可靠的收口点：
    // 上一个视频（或上一档清晰度）的问题不能算到下一个头上。
    noticeCenter.reset();
    _lastPlaybackAdvanceMark = Duration.zero;

    _setupPositionListener();
    unawaited(_observePlayerLoadingSpeed());

    // 缓冲
    bufferingSubscription = player.stream.buffering.listen((buffering) async {
      if (_isDisposed) return;
      if (videoBuffering.value != buffering) {
        videoLoadingSpeedBytesPerSecond.value = null;
      }
      videoBuffering.value = buffering;
      if (buffering) {
        _markStartup('开始缓冲');
      } else {
        _reportStartupIfFirstPlay();
      }
    });

    // 总时长
    durationSubscription = player.stream.duration.listen((duration) async {
      if (_isDisposed) return;
      totalDuration.value = duration;
      _markStartup('拿到时长');
      pageLoadingState.value =
          VideoDetailPageLoadingState.successFecthVideoDurationInfo;
    });

    // 宽度
    widthSubscription = player.stream.width.listen((width) {
      if (_isDisposed) return;
      if (width != null) {
        sourceVideoWidth.value = width;
      }
    });

    // 高度
    heightSubscription = player.stream.height.listen((height) {
      if (_isDisposed) return;
      if (height != null) {
        sourceVideoHeight.value = height;
        _markStartup('拿到宽高');
        // 缓冲结束可能先于宽高到达，这里再问一次。
        _reportStartupIfFirstPlay();
        // [tip]: 发现每次都是先监听到 width，再监听到height，所以这里先更新宽高比
        pageLoadingState.value =
            VideoDetailPageLoadingState.successFecthVideoHeightInfo;
        _updateAspectRatio();
        _syncPiPAutoEnter();
      }
    });

    // 播放状态
    playingSubscription = player.stream.playing.listen((playing) {
      if (_isDisposed) return;
      if (playing != videoPlaying.value) {
        videoPlaying.value = playing;
      }
      if (playing) {
        _reportStartupIfFirstPlay();
        _reconcileAutoFullscreen(AutoFullscreenTrigger.playbackStarted);
      }
      _syncPiPAutoEnter();
    });

    // 播完了。这里**只负责报告事件**，"接下来播谁"由页面注入
    // （[onPlaybackCompleted]）——controller 不该知道路由和视频池的存在。
    completedSubscription = player.stream.completed.listen((completed) {
      if (_isDisposed || !completed) return;
      final callback = onPlaybackCompleted;
      if (callback == null) return;
      // 单曲循环开着时 mpv 自己会重播，不该再触发续播；两者互斥的判定统一在
      // _applyRepeatMode 里，这里只看最终生效的那一份配置。
      if (_configService[ConfigKey.CONTINUE_IN_QUEUE_KEY] != true) return;

      // ⛔ 有弹层开着时不续播。didPushNext 里特意让弹层不打断播放，于是视频
      // 完全可能在菜单/弹窗开着的时候播完；这时换页会把那个弹层留在新页上、
      // 锚点还指着已销毁的旧页。等用户关掉弹层再说（下一条得他自己点）。
      if (OverlayTracker.instance.hasOverlay) {
        LogUtils.d('有弹层开着，跳过这次池内续播', 'MyVideoStateController');
        return;
      }

      // ⛔ 一次性闸门：换页是异步的，期间若再收到一次 completed 就会连跳两条
      // （第二次还可能替换掉已经不是自己的那一页）。
      if (_advancingInQueue) return;
      _advancingInQueue = true;
      // ⛔ 必须复位。正常路径下换页会把这个 controller 整个销毁，看着像"不用管"，
      // 但两种情况下页面**不会**换：池到底了、或页面已经不 mounted。那时闸门会
      // 永久卡在 true，这条视频之后再也不会续播（用户拖回去重播到结尾也没用）。
      // 而且换片机制将来要换成「原地换片」——那时 controller 不再重建，
      // 不复位就等于"续播只生效一次"。
      callback().whenComplete(() {
        if (_isDisposed) return;
        _advancingInQueue = false;
      });
    });

    // 缓冲区
    bufferSubscription = player.stream.buffer.listen((bufferDuration) {
      if (_isDisposed) return;
      _addBufferRange(bufferDuration);
    });

    // 播放日志：Anime4K 兜底与提示中枢共用这一条流。必须读 log 而不是 error，
    // 因为 media_kit 到 stream.error 时已经把 prefix/level 丢了，而「音频解码失败」
    // 和「视频解码失败」只能靠 prefix 区分 —— 分错了就会去劝用户改视频解码器。
    mpvLogSubscription?.cancel();
    mpvLogSubscription = player.stream.log.listen((log) {
      if (_isDisposed) return;
      // GPU 渲染异常（Anime4K 着色器兜底）。早退只能作用在这个分支内，
      // 否则没开 Anime4K 时整条日志流都到不了 noticeCenter。
      if (activeAnime4KPresetId.isNotEmpty &&
          MpvShaderFailureDetector.isRenderFailure(
            prefix: log.prefix,
            level: log.level,
            text: log.text,
          )) {
        unawaited(_autoDisableAnime4KOnRenderFailure(log));
      }
      noticeCenter.reportLog(
        prefix: log.prefix,
        level: log.level,
        text: log.text,
      );
    });

    // 异常
    errorSubscription = player.stream.error.listen((error) {
      if (_isDisposed) return;

      final String event = error;
      // ⛔ 网关地址里有进程 token 和 NAS 上的文件名，不能原样落日志。
      LogUtils.w(
        '播放器错误事件: ${WebDavGateway.redactIn(event)}',
        'MyVideoStateController',
      );

      // NAS 条目打不开：网关（本机回环）知道真实原因，去问它，给用户一句具体的话。
      // 不走下面那套「在线直链节流重试」——那是为 Iwara 直链过期设计的。
      if (_remotePlaybackUrl != null &&
          event.startsWith('Failed to open http://127.0.0.1')) {
        unawaited(_reportRemotePlaybackFailure());
        return;
      }

      // 针对常见网络/打开失败错误进行节流重试。
      // ffurl_write 与 ffurl_read 是同一件事的两个方向（mpv 主动断连时也会报），
      // 只匹配读会漏掉一半的重连时机。
      if (event.startsWith('Failed to open https://') ||
          event.startsWith('Can not open external file https://') ||
          event.startsWith('tcp: ffurl_read returned ') ||
          event.startsWith('tcp: ffurl_write returned ') ||
          event.contains('Connection timed out') ||
          event.startsWith('tcp: Connection to ')) {
        // 记录出错时的播放位置
        final Duration savedErrorPosition = currentPosition;

        // 「打不开地址」先问清楚地址本身怎么了：文件在服务器上 404 时，重取源、
        // 重开播放器多少次都一样（2026-11-18 用户报：一直转圈）。
        if (event.startsWith('Failed to open https://')) {
          unawaited(_handleOnlineOpenFailure(savedErrorPosition));
          return;
        }

        _scheduleOpenFailureRetry(savedErrorPosition);
        return;
      }

      // 解码器错误：不再弹 SnackBar。stream.error 丢了 prefix，无法区分是音频还是
      // 视频解码器出的问题，照着它劝用户改「视频解码器」经常是南辕北辙；
      // 面向用户的结论由 noticeCenter 从 stream.log 里按 prefix 分类后给出。
      if (event.startsWith('Could not open codec')) {
        LogUtils.w('检测到解码器错误: $event', 'MyVideoStateController');
        return;
      }

      // 可忽略的打开类错误，静默返回，避免打扰
      if (event.startsWith('Failed to open .') ||
          event.startsWith('Cannot open') ||
          event.startsWith('Can not open')) {
        LogUtils.i('检测到可忽略的打开类错误，已静默处理: $event', 'MyVideoStateController');
        return;
      }

      // 其他错误只落日志。SnackBar 会盖住播放条并连它的点击一起吃掉（issue #110），
      // 而这些原文（端口、错误码）对用户也没有可操作性。
      LogUtils.e(
        '视频加载错误: ${WebDavGateway.redactIn(event)}',
        tag: 'MyVideoStateController',
      );
    });
  }

  /// 在线源打开失败后的自动重试：重取源（链接可能过期）再重开播放器。
  ///
  /// ⛔ 有上限。早先没有上限：每 10 秒重取一次、重开一次，地址只要一直打不开，
  /// 画面就永远停在转圈，用户看不到任何说法（2026-11-18 用户报障）。
  void _scheduleOpenFailureRetry(Duration savedErrorPosition) {
    LogUtils.i(
      '检测到网络/打开失败错误，开始节流重试，出错位置: $savedErrorPosition',
      'MyVideoStateController',
    );
    EasyThrottle.throttle(
      '${randomId}_player.stream.error.retry',
      const Duration(milliseconds: 10000),
      () async {
        if (_isDisposed) return;
        // 已经判死（文件缺失 / 重试用完）就别再开播放器，否则错误页会被
        // 下一次取源清掉，又回到转圈。
        if (videoSourceErrorMessage.value != null) return;
        if (!(videoBuffering.value && buffers.isEmpty)) return;
        if (_openFailureRetries >= _maxOpenFailureRetries) {
          _stopPlaybackWithError(slang.t.videoDetail.playbackRetryExhausted);
          return;
        }
        _openFailureRetries++;
        LogUtils.i(
          '开始第 $_openFailureRetries 次重试刷新播放器，当前缓冲状态: '
              'buffering=${videoBuffering.value}, buffers=${buffers.length}',
          'MyVideoStateController',
        );
        await fetchVideoSource(forceRefresh: true);
        final bool ok = await refreshPlayer(seekTo: savedErrorPosition);
        if (!ok) {
          LogUtils.w('重试刷新播放器失败', 'MyVideoStateController');
        }
      },
    );
  }

  /// mpv 报「Failed to open https://…」：先探一下当前清晰度地址的 HTTP 状态。
  ///
  /// - 404 / 410：这一档的文件在服务器上没有，重试也没用，直接给错误浮层。
  ///   再探一下其余正片清晰度，只为挑说法：还有取得到（或探不通）的，就说
  ///   「这一档缺失，可以在清晰度菜单里换一档」；正片档全都 404，就说视频
  ///   文件在服务器上不存在。（实例：An7kifYn7bMZS6 的 Source/540/360 只会
  ///   分到 acheron / yuko，两台都回 404，只有 preview 还在。）
  /// - ⛔ 不自动换档，preview 也不算正片（2026-11-18 用户纠正：「不应该是替换
  ///   到preview档，而是应该用报错等形式提示用户」，随后「也改成报错」）。换不
  ///   换、换哪一档由用户自己在清晰度菜单里选。
  /// - 其他状态或探不通：照旧走 [_scheduleOpenFailureRetry]（链接过期、网络
  ///   抖动这类重取源能救回来）。
  Future<void> _handleOnlineOpenFailure(Duration savedErrorPosition) async {
    if (_isDisposed || _probingOpenFailure) return;
    if (videoSourceErrorMessage.value != null) return;
    final String? label = currentResolutionTag.value;
    final String? url = CommonUtils.findUrlByResolutionTag(
      videoResolutions,
      label,
    );
    if (url == null || !url.startsWith('https://')) {
      _scheduleOpenFailureRetry(savedErrorPosition);
      return;
    }

    _probingOpenFailure = true;
    try {
      final int? status = await _probeMediaUrlStatus(url);
      if (_isDisposed) return;
      if (!_isMissingStatus(status)) {
        _scheduleOpenFailureRetry(savedErrorPosition);
        return;
      }
      LogUtils.w(
        '清晰度 [$label] 的文件在服务器上不存在 (HTTP $status)，停止重试',
        'MyVideoStateController',
      );
      if (label != null) _missingSourceLabels.add(label);

      // 只探到第一档「可能还在」的为止：用来决定错误文案，不换档。
      var otherMayExist = false;
      for (final resolution in videoResolutions.toList()) {
        if (resolution.label == label ||
            _isPreviewLabel(resolution.label) ||
            _missingSourceLabels.contains(resolution.label)) {
          continue;
        }
        final int? other = await _probeMediaUrlStatus(resolution.url);
        if (_isDisposed) return;
        if (_isMissingStatus(other)) {
          _missingSourceLabels.add(resolution.label);
          continue;
        }
        // 2xx 或探不通：都算「说不准还在」，让用户自己去试。
        otherMayExist = true;
        break;
      }
      if (_isDisposed) return;

      _stopPlaybackWithError(
        otherMayExist
            ? slang.t.videoDetail.qualityFileMissingOnServer(
                quality: CommonUtils.getQualityDisplayLabel(slang.t, label),
              )
            : slang.t.videoDetail.sourceFileMissingOnServer,
      );
    } finally {
      _probingOpenFailure = false;
    }
  }

  static bool _isMissingStatus(int? status) => status == 404 || status == 410;

  static bool _isPreviewLabel(String label) => label.toLowerCase() == 'preview';

  /// 只取 1 个字节问状态码。不带额外请求头，和 mpv 发出去的请求保持一致。
  /// 探不通（超时、断网）返回 null。
  Future<int?> _probeMediaUrlStatus(String url) async {
    try {
      final client = HttpClientFactory.instance.createHttpClient();
      final request = await client
          .getUrl(Uri.parse(url))
          .timeout(const Duration(seconds: 10));
      request.headers.set(HttpHeaders.rangeHeader, 'bytes=0-0');
      final response = await request.close().timeout(
        const Duration(seconds: 10),
      );
      final status = response.statusCode;
      // 服务器不认 Range 时会回整个文件：不读正文，直接断开。
      await response.listen((_) {}).cancel();
      return status;
    } catch (e) {
      LogUtils.w('探测视频地址失败: $e', 'MyVideoStateController');
      return null;
    }
  }

  /// 不再自动重试：收起转圈，播放器中央换成源错误浮层（带「重试」）。
  void _stopPlaybackWithError(String message) {
    if (_isDisposed) return;
    LogUtils.w('停止自动重试: $message', 'MyVideoStateController');
    videoBuffering.value = false;
    videoSourceErrorMessage.value = message;
    _abortImmersiveSwitchIfPending(message);
  }

  /// NAS 条目打开失败：向网关补一次 HEAD 问清原因（它会把上游 401/403 原样回传，
  /// 连不上 / 证书不符回 502 + `X-Dav-Error`），换成错误页 + 重试。
  Future<void> _reportRemotePlaybackFailure() async {
    final url = _remotePlaybackUrl;
    if (url == null || _isDisposed) return;
    var state = LocalMediaRemoteState.unreachable;
    final client = createDirectHttpClient();
    try {
      final request = await client
          .openUrl('HEAD', Uri.parse(url))
          .timeout(const Duration(seconds: 15));
      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );
      await response.drain<void>();
      if (response.statusCode == 401 || response.statusCode == 403) {
        state = LocalMediaRemoteState.authFailed;
      } else if (response.headers.value('X-Dav-Error') == 'cert') {
        state = LocalMediaRemoteState.certUntrusted;
      }
    } catch (_) {
      // 连网关都问不通：按连不上处理。
    } finally {
      client.close(force: true);
    }
    if (_isDisposed) return;
    _showRemotePlaybackFailure(state);
  }

  /// NAS 条目放不了的错误页。
  ///
  /// 连不上：「重试」有意义。登录失效 / 证书变了 / 读不出密码：重试多少次都一样，
  /// 所以把「重新登录」摆在最前面，登上之后直接重开这一条。源状态顺手落库，
  /// 回到本机文件页时来源卡与目录页横幅说的是同一件事。
  void _showRemotePlaybackFailure(LocalMediaRemoteState state) {
    if (_isDisposed) return;
    final itemId = localLibraryItemId;
    final repository = LocalMediaRepository();
    final item = itemId == null ? null : repository.getItem(itemId);
    final source = item == null ? null : repository.getSource(item.sourceId);
    if (source != null && source.remoteState != state) {
      repository.upsertSource(
        source.copyWith(
          remoteState: state,
          offline: state == LocalMediaRemoteState.unreachable,
        ),
      );
    }
    final needsLogin = state != LocalMediaRemoteState.unreachable;
    void retry() {
      mainErrorWidget.value = null;
      unawaited(_initLocalVideoPlayback());
    }

    videoBuffering.value = false;
    pageLoadingState.value = VideoDetailPageLoadingState.idle;
    mainErrorWidget.value = CommonErrorWidget(
      text: slang.t.mediaPlayer.unableToPlayNasVideo(
        error: WebDavService.describeState(state),
      ),
      children: [
        GlassButtonGroup(
          children: [
            if (needsLogin && source != null)
              GlassTextActionButton(
                label: slang.t.localMedia.webdav.relogin,
                emphasized: true,
                onPressed: () async {
                  final context = rootNavigatorKey.currentContext;
                  if (context == null) return;
                  final latest = repository.getSource(source.id) ?? source;
                  if (await reloginRemoteSource(
                    context: context,
                    source: latest,
                  )) {
                    retry();
                  }
                },
              ),
            GlassTextActionButton(
              label: slang.t.common.retry,
              emphasized: !needsLogin,
              onPressed: retry,
            ),
            GlassTextActionButton(
              label: slang.t.common.back,
              onPressed: () => AppService.tryPop(),
            ),
          ],
        ),
      ],
    );
  }

  /// 刷新播放器（重开当前清晰度与进度）
  Future<bool> refreshPlayer({Duration? seekTo}) async {
    if (_isDisposed) return false;

    try {
      final String? tag = currentResolutionTag.value;
      final String? url = tag == null
          ? null
          : CommonUtils.findUrlByResolutionTag(videoResolutions, tag);

      // 若无法定位当前清晰度 URL，则回退到 resetVideoInfo 使用现有分辨率列表
      if (url == null || url.isEmpty) {
        await resetVideoInfo(
          title: videoInfo.value?.title ?? '',
          resolutionTag:
              currentResolutionTag.value ??
              (_configService[ConfigKey.DEFAULT_QUALITY_KEY] as String),
          videoResolutions: videoResolutions.toList(),
          position: seekTo ?? currentPosition,
          playOnOpen: videoPlaying.value,
        );
        return true;
      }

      final String defaultTag =
          (_configService[ConfigKey.DEFAULT_QUALITY_KEY] is String)
          ? (_configService[ConfigKey.DEFAULT_QUALITY_KEY] as String)
          : '';
      final String fallbackTag = videoResolutions.isNotEmpty
          ? videoResolutions.first.label
          : defaultTag;
      final String resolvedTag = (tag ?? defaultTag).isNotEmpty
          ? (tag ?? defaultTag)
          : fallbackTag;

      if (resolvedTag.isEmpty) {
        await resetVideoInfo(
          title: videoInfo.value?.title ?? '',
          resolutionTag: currentResolutionTag.value ?? defaultTag,
          videoResolutions: videoResolutions.toList(),
          position: seekTo ?? currentPosition,
          playOnOpen: videoPlaying.value,
        );
        return true;
      }

      await _switchResolutionSeamlessly(
        resolvedTag,
        url,
        startPosition: seekTo,
        playOnOpen: videoPlaying.value,
      );
      return true;
    } catch (e) {
      LogUtils.e('刷新播放器失败: $e', tag: 'MyVideoStateController', error: e);
      return false;
    }
  }

  /// 设置视频源过期定时器
  void _setupVideoSourceExpirationTimer() {
    _videoSourceExpirationTimer?.cancel();
    if (_isDisposed || _isRouteCovered) return;

    // 如果没有过期时间，则不设置定时器
    if (_currentVideoSourceExpireTime == null) {
      return;
    }

    final expireTime = _currentVideoSourceExpireTime!;

    // 计算刷新时间：在过期前5分钟刷新
    final refreshTime = expireTime.subtract(_videoSourceRefreshLead);
    final now = DateTime.now();

    if (now.isAfter(refreshTime)) {
      // 已经过期或即将过期，立即刷新
      LogUtils.w('视频源即将过期或已过期，立即刷新', 'MyVideoStateController');
      _refreshVideoSourceBeforeExpiration();
    } else {
      // 设置定时器在刷新时间触发
      final delay = refreshTime.difference(now);
      LogUtils.d(
        '设置视频源刷新定时器，将在 ${delay.inMinutes} 分钟后刷新 (过期时间: $expireTime)',
        'MyVideoStateController',
      );

      _videoSourceExpirationTimer = Timer(delay, () {
        _refreshVideoSourceBeforeExpiration();
      });
    }
  }

  /// 一次片源刷新正在路上（定时到点与原生报过期可能撞在一起，只跑一份）。
  bool _isRefreshingVideoSource = false;

  /// 刷新视频源（过期时间管理）
  Future<void> _refreshVideoSourceBeforeExpiration() async {
    if (_isDisposed || _isRouteCovered || videoInfo.value?.fileUrl == null) {
      return;
    }
    if (_isRefreshingVideoSource) return;
    _isRefreshingVideoSource = true;

    LogUtils.i('开始刷新视频源（过期时间管理）', 'MyVideoStateController');

    try {
      // 强制刷新视频源
      final fileUrl = videoInfo.value!.fileUrl!;
      var res = await XVersionSaltService.instance.requestVideoSources(
        fileUrl,
        (headers) => _apiService.get(
          fileUrl,
          headers: headers,
          cancelToken: _cancelToken,
        ),
        keepFirstOnRetryFailure: true,
        checkSiteTimeout: XVersionSaltService.playbackCheckSiteTimeout,
      );

      if (_isDisposed || _isRouteCovered) return;

      List<dynamic> data = res.data;
      List<VideoSource> sources = data
          .map((item) => VideoSource.fromJson(item))
          .toList();

      // 更新缓存
      final cacheKey = videoInfo.value!.fileUrl!;
      if (XVersionSaltService.looksUnsigned(res.data)) {
        _cacheManager.removeVideoSources(cacheKey);
      } else {
        _cacheManager.cacheVideoSources(cacheKey, sources);
      }
      _updateCurrentVideoSources(sources);

      // 解析过期时间（所有清晰度的过期时间都一样，只需解析一次）
      _currentVideoSourceExpireTime = null;
      for (var source in sources) {
        if (source.view != null) {
          final expireTime = CommonUtils.getVideoLinkExpireTime(source.view!);
          if (expireTime != null) {
            _currentVideoSourceExpireTime = expireTime;
            LogUtils.d('刷新后视频源过期时间: $expireTime', 'MyVideoStateController');
            break; // 找到一个有效的过期时间即可
          }
        }
      }

      // 如果当前正在播放，需要更新播放器的URL。
      // ⛔ 幕布上正放的是本页这条时**跳过**：面板里的播放器在 Quest 上只是暂停着占位，重开它会经
      // `_finishCurrentMediaSourceOpen` 再 present 一次（把用户在面板上改过的视频类型冲掉）；
      // 新地址由下面的 [_pushRefreshedSourcesToImmersive] 直接推给原生换源。
      final immersivePlayingThis =
          videoId != null &&
          Get.isRegistered<XrImmersiveService>() &&
          Get.find<XrImmersiveService>().nowPlayingId == videoId;
      if (!immersivePlayingThis &&
          currentResolutionTag.value != null &&
          videoPlayerReady.value) {
        String? newUrl = CommonUtils.findUrlByResolutionTag(
          CommonUtils.convertVideoSourcesToResolutions(
            sources,
            filterPreview: true,
          ),
          currentResolutionTag.value!,
        );

        if (newUrl != null) {
          // 无缝切换到新的URL（保持播放位置）
          await _switchToRefreshedUrl(newUrl);
        }
      }

      // 同时更新 videoResolutions（用于清晰度切换选择器）
      videoResolutions.value = CommonUtils.convertVideoSourcesToResolutions(
        sources,
        filterPreview: true,
      );

      // Quest：幕布上正放的是本页这条 → 新地址推给空间播放器（2D 那条路上面已经重开过了）。
      await _pushRefreshedSourcesToImmersive();

      // 重新设置定时器
      _setupVideoSourceExpirationTimer();

      LogUtils.i('视频源刷新成功', 'MyVideoStateController');
    } catch (e) {
      if (_isDisposed || _isRouteCovered) return;
      LogUtils.e('刷新视频源失败: $e', tag: 'MyVideoStateController', error: e);
      // 如果刷新失败，5分钟后重试
      _videoSourceExpirationTimer = Timer(const Duration(minutes: 5), () {
        _refreshVideoSourceBeforeExpiration();
      });
    } finally {
      _isRefreshingVideoSource = false;
    }
  }

  /// 切换到刷新后的视频URL（无缝切换）
  Future<void> _switchToRefreshedUrl(String newUrl) async {
    if (_isDisposed) return;
    LogUtils.d('切换到刷新后的视频URL: $newUrl', 'MyVideoStateController');

    int? mediaSourceGeneration;
    try {
      // 保存当前播放位置和播放状态
      final savedPosition = currentPosition;
      final isPlaying = videoPlaying.value;

      // 打开新URL，保持播放状态
      mediaSourceGeneration = _beginCurrentMediaSourceOpen(newUrl);
      await player.open(Media(newUrl, start: savedPosition), play: isPlaying);
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: true);
      await _applyRepeatMode();
      // 源刷新后恢复当前播放倍速（open 会把倍速重置为 1.0）
      _applyPlaybackSpeedAfterOpen();

      LogUtils.i('成功切换到新的视频URL', 'MyVideoStateController');
    } catch (e) {
      _finishCurrentMediaSourceOpen(mediaSourceGeneration, succeeded: false);
      LogUtils.e('切换视频URL失败: $e', tag: 'MyVideoStateController', error: e);
    }
  }

  /// 更新视频宽高比
  void _updateAspectRatio() async {
    if (_isDisposed) return;

    aspectRatio.value = sourceVideoWidth.value / sourceVideoHeight.value;
    videoPlayerReady.value = true;
    firstLoaded = true;
    // 阶段B：真实宽高到手，复判片源格式（≈2:1 才认等距投影）。
    _refreshVrFormatFromPlayback();
    LogUtils.d(
      '[更新后的宽高比] $aspectRatio, 视频高度: $sourceVideoHeight, 视频宽度: $sourceVideoWidth',
      'MyVideoStateController',
    );
    if (isFullscreen.value && (GetPlatform.isAndroid || GetPlatform.isIOS)) {
      unawaited(_syncNativeFullscreenOrientation());
    }
  }

  /// 移动端进入/更新系统全屏时按视频比例选择设备方向并真实旋转：
  /// 竖屏视频且用户开启「竖屏视频竖屏全屏」→ 竖屏；其余（含宽比例视频）→ 强制横屏。
  Future<void> _syncNativeFullscreenOrientation() async {
    if (!isFullscreen.value || (!GetPlatform.isAndroid && !GetPlatform.isIOS)) {
      return;
    }

    final bool renderVerticalVideoInVerticalScreen =
        _configService[ConfigKey.RENDER_VERTICAL_VIDEO_IN_VERTICAL_SCREEN];
    // 只按视频自身比例判定「竖屏视频」，不读 MediaQuery 当前朝向——设备被竖屏偏好
    // 锁住时 MediaQuery 会一直报竖屏，会让横屏视频拿不到横屏指令，正是「平板/手机
    // 竖持点全屏出不来横屏」的根因之一。
    final bool isVerticalVideo = aspectRatio.value > 0 && aspectRatio.value < 1;

    LogUtils.i(
      '[全屏方向] 进入全屏 aspectRatio=${aspectRatio.value.toStringAsFixed(3)} '
          '竖屏视频=$isVerticalVideo 竖屏全屏配置=$renderVerticalVideoInVerticalScreen',
      'MyVideoStateController',
    );

    if (renderVerticalVideoInVerticalScreen && isVerticalVideo) {
      await CommonUtils.defaultEnterNativeFullscreen(toVerticalScreen: true);
    } else {
      // 非竖屏视频一律强制真实横屏：两个横屏方向都允许，设备真旋转。
      await CommonUtils.defaultEnterNativeFullscreen();
    }
  }

  /// 进入全屏模式
  Future<void> enterFullscreen() async {
    if (isFullscreen.value) return;
    // 全屏切换时复位画面缩放，避免内嵌与全屏之间残留缩放状态
    resetVideoZoomImmediately();

    // 保存进入全屏前的播放状态
    final wasPlaying = videoPlaying.value;
    var reuseNativeFullscreen =
        fullscreenHandoff?.nativeFullscreenActive == true;
    if (reuseNativeFullscreen && GetPlatform.isDesktop) {
      // ⛔ 这里**不能**问 windowManager.isFullScreen()：桌面全屏是 media_kit 的
      // Utils.EnterNativeFullscreen 开的，window_manager 在 Windows 上对此一无
      // 所知，那个查询恒答 false。答 false 就意味着下面会把「当前这个已经满屏的
      // 窗口几何」缓存成"进全屏前的几何"，把交接过来的原始尺寸整个覆盖掉——
      // 全屏连播换一条，退出全屏窗口就铺满整块屏幕。见 [DesktopNativeFullscreen]。
      reuseNativeFullscreen = await DesktopNativeFullscreen.resolve();
    }

    if (!reuseNativeFullscreen) {
      await cacheDesktopWindowGeometryBeforeFullscreen();
    }
    // 登记「我在这个全屏里演出」。没有这一笔，会话就成了没人认领的孤儿——
    // 详见 [DesktopNativeFullscreen] 里 acquire/release 那一节。
    DesktopNativeFullscreen.acquire(this);
    isFullscreen.value = true;
    appS.hideSystemUI();

    // 移动端：设备真实旋转到目标方向（系统全屏，系统方向与画面一致）；
    // 桌面端：系统窗口全屏。
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      await _syncNativeFullscreenOrientation();
    } else if (!reuseNativeFullscreen) {
      await CommonUtils.defaultEnterNativeFullscreen();
    }

    // 同步播放状态
    if (wasPlaying) {
      await player.play();
    } else {
      await player.pause();
    }
  }

  /// 退出全屏模式
  Future<void> exitFullscreen() async {
    if (!isFullscreen.value) return;
    // 全屏切换时复位画面缩放，避免内嵌与全屏之间残留缩放状态
    resetVideoZoomImmediately();

    // 保存退出全屏前的播放状态
    final wasPlaying = videoPlaying.value;
    appS.showSystemUI();
    // 先注销演出者再退原生全屏：这条路自己就把全屏收干净了，孤儿检查醒来时
    // 会话早已不 active，不会重复收尾。
    DesktopNativeFullscreen.release(this);
    try {
      await CommonUtils.defaultExitNativeFullscreen();
    } catch (e, s) {
      LogUtils.e(
        '退出系统全屏失败（仍将尝试恢复UI状态）',
        tag: 'MyVideoStateController',
        error: e,
        stackTrace: s,
      );
    }

    // 移动端恢复方向基线：手机锁回竖屏、平板交还系统。media_kit 退出全屏会把
    // 方向放开为自由，而我们保留了全局锁竖屏策略，必须重新应用，避免退出后
    // 手机停留在横屏。桌面端此调用为 no-op。
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      await DeviceFormFactorUtils.applyMobileOrientationPolicy();
    }

    if (GetPlatform.isDesktop) {
      // Some desktop environments may not fire WindowListener callbacks
      // reliably when leaving native fullscreen. Ensure Flutter-side state
      // always returns to the normal video detail layout.
      isDesktopAppFullScreen.value = false;
      isFullscreen.value = false;
      unawaited(
        restoreDesktopWindowGeometryAfterFullscreen(
          reason: 'exitFullscreen() fallback',
        ),
      );
    } else {
      isFullscreen.value = false;
    }
    // 同步播放状态
    if (wasPlaying) {
      await player.play();
    } else {
      await player.pause();
    }
  }

  /// [PageDepartureAware]：本页此刻是不是真的占着全屏。
  ///
  /// 只报系统 / 原生窗口全屏。桌面「应用全屏」不算——它保留标题栏，跳到别的页面
  /// 不会把人锁住（见 [PageDepartureGuard] 的说明）。
  @override
  bool get isPresentingFullscreen => isFullscreen.value;

  /// [PageDepartureAware]：交还全屏。[exitFullscreen] 本身就是幂等的。
  @override
  Future<void> releaseFullscreen() => exitFullscreen();

  /// 有别的页面盖到本页上面了，该收的尾。
  ///
  /// # 两个调用点，一份实现
  ///
  ///   - 详情页的 `didPushNext`——常规覆盖；
  ///   - [PageDepartureGuard]——push 那一刻还有临时层（「接着看」抽屉、预览弹窗）
  ///     浮着，`didPushNext` 开头那道 `OverlayTracker.hasOverlay` 闸门把整份收尾
  ///     挡掉了（它数的是全局弹层数，分不清"浮在我上面的抽屉"和"盖住我的新页面"）。
  ///
  /// 两边都调得到，所以**必须幂等**：[suspendForCoveredRoute] 自带 `_isRouteCovered`
  /// 闸门，[pausePlayback] 与 [setDefaultBrightness] 重复执行也无副作用。
  @override
  void onCoveredByAnotherPage() {
    if (_isDisposed) return;
    LogUtils.d('被别的页面盖住，暂停并复位', 'MyVideoStateController');
    // 否则回桌面时缩进小窗的是盖在上面的那一页。
    unawaited(_disarmPiPAutoEnter());
    // 兜底失败后留下的所有权也一并交还：不然上面那页自动进小窗时，被盖住的这页
    // 也会响应进入事件、切成小窗布局。
    if (_pipOwnerKey == _pipControllerKey && !isPiPMode.value) {
      _pipOwnerKey = null;
    }
    suspendForCoveredRoute();
    pausePlayback();
    setDefaultBrightness();
    // 应用全屏藏掉的是侧边导航——新页面顶着它出现就跳不出视频分区了。
    if (isDesktopAppFullScreen.value) appS.showSystemUI();
  }

  VideoFullscreenHandoff? buildFullscreenHandoff() {
    if (!isFullscreen.value) {
      return null;
    }

    return const VideoFullscreenHandoff(nativeFullscreenActive: true);
  }

  void relinquishFullscreenForRouteHandoff() {
    if (!isFullscreen.value) {
      return;
    }

    _suppressFullscreenCleanupOnce = true;
    // ⛔ **不在这里注销演出者。** 这一步跑在 pushReplacement 之前，此刻新页还
    // 不存在；提前放手，孤儿检查就会把一次正常的接力当成"没人要了"，当场把
    // 用户踢出全屏。注销留到 onClose——那时新页早已在 onInit 里接手。
    isFullscreen.value = false;
  }

  bool consumeFullscreenCleanupSuppression() {
    final suppressed = _suppressFullscreenCleanupOnce;
    _suppressFullscreenCleanupOnce = false;
    return suppressed;
  }

  /// 拍一张进全屏前的窗口几何。
  ///
  /// 真正的实现在 [DesktopNativeFullscreen]——快照是**窗口**的属性，不是某一页
  /// 的属性。挂在 controller 上的那一版靠 `VideoFullscreenHandoff` 一页页传，
  /// 换到一条播不了的片子（站外短链 / 私密视频）就断在那里，窗口再也回不去。
  Future<void> cacheDesktopWindowGeometryBeforeFullscreen() =>
      DesktopNativeFullscreen.captureGeometry();

  /// 把窗口还原成进全屏前那一组。没有快照就什么都不做。
  Future<void> restoreDesktopWindowGeometryAfterFullscreen({
    required String reason,
  }) => DesktopNativeFullscreen.restoreGeometry(reason: reason);

  /// 全屏是**系统侧**退出的（macOS 绿灯钮 / WM 快捷键 / 桌面环境自己的手势），
  /// 没走 [exitFullscreen]。把 Flutter 侧的状态与会话登记一次性收回来。
  ///
  /// ⛔ 注销演出者这一笔不能漏：漏掉的话本 controller 会以"还在全屏里演出"的
  /// 身份留在会话登记表里，之后任何一次真正的孤儿会话都会被这条幽灵记录挡住，
  /// 再也收不掉。
  void syncFullscreenExitedBySystem({required String reason}) {
    DesktopNativeFullscreen.markExited();
    DesktopNativeFullscreen.release(this);
    exitDesktopAppFullscreen();
    isFullscreen.value = false;
    appS.showSystemUI();
    unawaited(restoreDesktopWindowGeometryAfterFullscreen(reason: reason));
  }

  // 重置自动隐藏定时器
  void _resetAutoHideTimer() {
    _autoHideTimer?.cancel();

    // 如果正在交互或悬浮在工具栏上，不启动定时器
    if (_isInteracting.value || _isHoveringToolbar.value || _isDisposed) {
      return;
    }

    _autoHideTimer = Timer(_autoHideDelay, () {
      // 如果控制器已被dispose或者正在交互或悬浮在工具栏上，不执行隐藏
      if (_isDisposed ||
          !_isInteracting.value &&
              !_isHoveringToolbar.value &&
              animationController.value == 1.0) {
        // 再次检查dispose状态，避免dispose后调用
        if (!_isDisposed) {
          animationController.reverse();
          isLockButtonVisible.value = false; // 同时隐藏锁定按钮
        }
      }
    });
  }

  // 设置交互状态
  void setInteracting(bool value) {
    _isInteracting.value = value;
    if (!value) {
      resetDisplayPosition();
      // 交互结束时重置定时器
      _resetAutoHideTimer();
    } else {
      // 交互开始时取消定时器
      _autoHideTimer?.cancel();
    }
  }

  // 设置工具栏悬浮状态
  void setToolbarHovering(bool value) {
    // hover 不可信的设备（XR 射线）上收不到 exit：一旦记成「悬停中」，
    // 自动隐藏定时器就再也不会启动，工具栏与其上的 Seek Preview 会永久常驻。
    if (value && !DeviceFormFactorUtils.supportsPointerHover) {
      return;
    }
    _isHoveringToolbar.value = value;
    if (value) {
      // 悬浮时取消定时器
      _autoHideTimer?.cancel();
    } else {
      // 离开时重置定时器
      _resetAutoHideTimer();
    }
  }

  @visibleForTesting
  static bool shouldRevealToolbarsOnMouseHover({
    required bool hoverFeatureEnabled,
    required bool isToolbarsLocked,
    required bool isSuppressed,
    bool pointerHoverSupported = true,
  }) {
    return hoverFeatureEnabled &&
        pointerHoverSupported &&
        !isToolbarsLocked &&
        !isSuppressed;
  }

  bool get _canRevealToolbarsOnMouseHover {
    return shouldRevealToolbarsOnMouseHover(
      hoverFeatureEnabled:
          _configService[ConfigKey.ENABLE_MOUSE_HOVER_SHOW_TOOLBAR] == true,
      isToolbarsLocked: isToolbarsLocked.value,
      isSuppressed: _isMouseHoverToolbarRevealSuppressed,
      pointerHoverSupported: DeviceFormFactorUtils.supportsPointerHover,
    );
  }

  void setMouseHoverToolbarRevealSuppressed(bool value) {
    if (_isMouseHoverToolbarRevealSuppressed == value) {
      return;
    }

    _isMouseHoverToolbarRevealSuppressed = value;
    if (value) {
      _mouseMovementTimer?.cancel();
      _isMouseHoveringPlayer.value = false;
    }
  }

  // 设置鼠标悬浮播放器状态
  void setMouseHoveringPlayer(bool value) {
    if (!_canRevealToolbarsOnMouseHover) {
      return;
    }

    _isMouseHoveringPlayer.value = value;
    if (value) {
      // 鼠标进入播放器时显示工具栏
      if (!animationController.isCompleted) {
        animationController.forward();
        isLockButtonVisible.value = true;
      }
    } else {
      // 鼠标离开播放器时取消所有定时器并重置
      _mouseMovementTimer?.cancel();
      _resetAutoHideTimer();
    }
  }

  // 处理鼠标在播放器内移动
  void onMouseMoveInPlayer() {
    if (!_canRevealToolbarsOnMouseHover) {
      return;
    }

    // 显示工具栏
    if (!animationController.isCompleted) {
      animationController.forward();
      isLockButtonVisible.value = true;
    }

    // 取消之前的移动定时器
    _mouseMovementTimer?.cancel();

    // 设置新的定时器，鼠标停止移动3秒后启动自动隐藏
    _mouseMovementTimer = Timer(_autoHideDelay, () {
      // 只有在鼠标还在播放器内且没有其他交互时才隐藏
      if (_isMouseHoveringPlayer.value &&
          !_isInteracting.value &&
          !_isHoveringToolbar.value) {
        _resetAutoHideTimer();
      }
    });
  }

  /// 立即隐藏顶部/底部工具栏（无动画）。
  /// 移动端进入/退出全屏的瞬间调用：形变动画期间只呈现干净的视频画面，
  /// 工具栏不跟着缩放漂移，落定后由用户点按再唤出。
  void hideToolbarsImmediately() {
    _autoHideTimer?.cancel();
    animationController.value = 0.0;
    isLockButtonVisible.value = false;
  }

  // 修改现有的 toggleToolbars 方法
  void toggleToolbars() {
    if (animationController.isCompleted) {
      animationController.reverse();
      _autoHideTimer?.cancel(); // 用户主动隐藏时取消定时器
      isLockButtonVisible.value = false; // 隐藏锁定按钮
    } else {
      animationController.forward();
      isLockButtonVisible.value = true; // 显示锁定按钮
      _resetAutoHideTimer();
    }
  }

  // 修改 showToolbars 方法
  void showToolbars() {
    if (!animationController.isCompleted) {
      animationController.forward();
      isLockButtonVisible.value = true; // 显示锁定按钮
      _resetAutoHideTimer();
    } else {
      // 如果已经显示，仅重置定时器
      _resetAutoHideTimer();
    }
  }

  void hideToolbars() {
    if (!animationController.isDismissed) {
      animationController.reverse();
    }
    _autoHideTimer?.cancel();
    isLockButtonVisible.value = false;
  }

  // 设置当前视频的播放倍率
  // [persistAsDefault] 为 true 且开启了"记住播放倍速"时，会把该倍速写入配置作为默认倍速，
  // 后续打开的新视频会自动应用。手势长按结束后的恢复调用应传 false，避免覆盖默认值。
  void setPlaybackSpeed(double speed, {bool persistAsDefault = false}) {
    final double clampedSpeed = speed.clamp(0.1, 4.0).toDouble();
    playerPlaybackSpeed.value = clampedSpeed;
    player.setRate(clampedSpeed);
    if (persistAsDefault &&
        _configService[ConfigKey.REMEMBER_PLAYBACK_SPEED_KEY] == true) {
      _configService[ConfigKey.DEFAULT_PLAYBACK_SPEED_KEY] = clampedSpeed;
    }
  }

  /// 在 player.open 之后重新应用当前播放倍速。
  /// media_kit 每次 open 都会把倍速重置为 1.0，所以切换清晰度/重载视频后需要恢复。
  void _applyPlaybackSpeedAfterOpen() {
    if (_isDisposed) return;
    // 长按快进进行中时，生效的是临时倍速，应恢复它而非普通倍速，避免松手前被打断
    if (isLongPressing.value) {
      player.setRate(currentLongPressSpeed.value.clamp(0.1, 4.0).toDouble());
      return;
    }
    final double speed = playerPlaybackSpeed.value.clamp(0.1, 4.0).toDouble();
    if (speed != 1.0) {
      player.setRate(speed);
    }
  }

  void setLongPressPlaybackSpeedByConfiguration() {
    // 取消之前的防抖定时器
    _speedChangeDebouncer?.cancel();

    // 使用防抖机制，避免频繁设置播放速度
    _speedChangeDebouncer = Timer(const Duration(milliseconds: 50), () {
      if (!_isDisposed) {
        double speed = _configService[ConfigKey.LONG_PRESS_PLAYBACK_SPEED_KEY];
        player.setRate(speed);
        currentLongPressSpeed.value = speed;
        LogUtils.d('设置长按播放速度: ${speed}x', 'MyVideoStateController');
      }
    });
  }

  /// 更新长按时的播放速度（临时调整，不保存到配置）
  /// [speed] 新的播放速度，范围 0.1 - 4.0
  void updateLongPressSpeed(double speed) {
    // 限制速度范围
    double clampedSpeed = speed.clamp(0.1, 4.0);
    // 保留一位小数
    clampedSpeed = (clampedSpeed * 10).roundToDouble() / 10;

    if (!_isDisposed && isLongPressing.value) {
      player.setRate(clampedSpeed);
      currentLongPressSpeed.value = clampedSpeed;
      LogUtils.d('更新长按播放速度: ${clampedSpeed}x', 'MyVideoStateController');
    }
  }

  /// 设置音量
  /// [安卓、IOS] 使用系统volumeController
  /// 其他平台使用player.setVolume
  /// volume: 0.0-1.0
  void setVolume(double volume, {bool save = true}) {
    _isAdjustingVolumeByGesture = true;
    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      volumeController?.setVolume(volume);
    } else {
      player.setVolume(volume * 100);
    }
    _configService.setSetting(ConfigKey.VOLUME_KEY, volume, save: save);
    _isAdjustingVolumeByGesture = false;
  }

  void _addBufferRange(Duration bufferDuration) {
    // 如果总时长为0，说明视频还未加载，不处理缓冲
    if (totalDuration.value.inMilliseconds == 0) return;

    // 使用节流机制，避免频繁的缓冲区操作
    if (_bufferUpdateThrottleTimer?.isActive ?? false) return;

    _bufferUpdateThrottleTimer = Timer(const Duration(milliseconds: 300), () {
      if (_isDisposed) return;
      _performBufferUpdate(bufferDuration);
    });
  }

  void _performBufferUpdate(Duration bufferDuration) {
    final Duration start = currentPosition;
    final Duration end = bufferDuration;

    // 如果缓冲时长小于等于当前播放位置，或大于总时长，则忽略
    if (end <= Duration.zero || end > totalDuration.value) {
      return;
    }

    BufferRange newRange = BufferRange(start: start, end: end);
    List<BufferRange> updatedBuffers = List<BufferRange>.from(buffers);

    // 简化的缓冲区合并逻辑
    bool merged = false;
    for (int i = 0; i < updatedBuffers.length && !merged; i++) {
      BufferRange existingRange = updatedBuffers[i];
      if (existingRange.overlapsOrAdjacent(newRange)) {
        updatedBuffers[i] = existingRange.merge(newRange);
        merged = true;
      }
    }

    if (!merged) {
      updatedBuffers.add(newRange);
    }

    // 移除过期的缓冲区并排序
    updatedBuffers.removeWhere(
      (range) =>
          range.end <= currentPosition || range.start >= totalDuration.value,
    );

    if (updatedBuffers.isNotEmpty) {
      updatedBuffers.sort((a, b) => a.start.compareTo(b.start));
    }

    buffers.value = updatedBuffers;
  }

  void _clearBuffers() {
    buffers.clear();
  }

  /// 显示/隐藏进度预
  void showSeekPreview(bool show) {
    isSeekPreviewVisible.value = show;
    if (show) {
      ensurePreviewPlayerReady();
      return;
    }

    schedulePreviewPlayerDispose();

    if (!_isInteracting.value) {
      resetDisplayPosition();
    }
  }

  /// 预热预览播放器。除拖拽外，桌面端悬停进度条时也应调用，
  /// 否则预览播放器只会在拖拽开始后才冷启动，画面来不及加载。
  void ensurePreviewPlayerReady() {
    _previewInitDebounceTimer?.cancel();
    _previewAutoDisposeTimer?.cancel();
    unawaited(_ensurePreviewPlayerReady());
  }

  /// 悬停预热的去抖版本：鼠标顺路划过进度条不应触发播放器创建和网络加载，
  /// 停留超过去抖时长才真正预热
  void ensurePreviewPlayerReadyDebounced() {
    _previewAutoDisposeTimer?.cancel();
    _previewInitDebounceTimer?.cancel();
    _previewInitDebounceTimer = Timer(const Duration(milliseconds: 250), () {
      if (_isDisposed) return;
      ensurePreviewPlayerReady();
    });
  }

  /// 调度延迟释放预览播放器（悬停离开/拖拽结束后调用）
  void schedulePreviewPlayerDispose() {
    _previewInitDebounceTimer?.cancel();
    _previewAutoDisposeTimer?.cancel();

    // 初始化还在进行中（previewPlayer 尚未赋值）时也要调度销毁，
    // 否则快速划过时初始化完成后的播放器会一直存活到页面关闭
    if (_isDisposed ||
        (previewPlayer == null && !_isPreviewPlayerInitializing)) {
      return;
    }

    _previewAutoDisposeTimer = Timer(const Duration(seconds: 30), () {
      if (_isDisposed || isSeekPreviewVisible.value || _isInteracting.value) {
        return;
      }
      unawaited(_disposePreviewPlayer());
    });
  }

  Future<void> _ensurePreviewPlayerReady() async {
    if (_isDisposed || _isRouteCovered || isLocalVideoMode) {
      return;
    }
    if (previewPlayer != null) return;
    if (_isPreviewPlayerInitializing) {
      _isPreviewPlayerReinitializeRequested = true;
      return;
    }
    if (currentVideoSourceList.isEmpty) {
      return;
    }
    await _initializePreviewPlayer();
  }

  /// 更新预览位置
  void updateSeekPreview(Duration position) {
    previewPosition.value = position;
    if (isSeekPreviewVisible.value) {
      _syncDisplayPosition(position);
      updatePreviewSeek(position);
    }
  }

  void resetDisplayPosition() {
    _syncDisplayPosition(currentPosition);
  }

  void _syncDisplayPosition(Duration position) {
    toShowCurrentPosition.value = position;
  }

  /// 快进 / 快退一步的目标位置。
  ///
  /// 纯函数，边界语义与历史实现保持一致：向前越界钉到 [total]（[total] 未知即为
  /// 零时，结果同样是零）；向后越界钉到零。抽出来是为了让「连按累加」和两端钳制
  /// 能被单测覆盖——调用方每次都拿**当前**位置来算，而 [handleSeek] 是同步推进
  /// `currentPosition` 的，因此连按天然累加。
  static Duration resolveSeekStepTarget({
    required Duration current,
    required Duration total,
    required int stepSeconds,
    required bool forward,
  }) {
    if (forward) {
      return current.inSeconds + stepSeconds < total.inSeconds
          ? Duration(seconds: current.inSeconds + stepSeconds)
          : total;
    }
    return current.inSeconds - stepSeconds > 0
        ? Duration(seconds: current.inSeconds - stepSeconds)
        : Duration.zero;
  }

  /// 跳转到 [newPosition]。
  ///
  /// [startPlayback] 为 false（默认）时**保持当前播放/暂停状态**：暂停时拖进度条、
  /// 双击快进、按方向键都只改位置，不会把视频弄成播放态。此前这里无条件
  /// `videoPlaying = true` + `player.play()`，于是「只想微调进度」总是连带开播。
  /// 仅「点简介/评论里的时间戳跳转」这类明确表达了播放意图的入口才传 true。
  Future<void> handleSeek(
    Duration newPosition, {
    bool startPlayback = false,
  }) async {
    final generation = ++_seekGeneration;
    // 标记正在等待seek完成
    isWaitingForSeek.value = true;

    // 如果是回退进度，则清空缓冲区
    if (newPosition < currentPosition) {
      _clearBuffers();
    } else {
      // 清理失效的缓冲区
      List<BufferRange> updatedBuffers = buffers.where((range) {
        return range.end > newPosition && range.start < totalDuration.value;
      }).toList();

      buffers.value = updatedBuffers;
    }

    // 先更新UI位置，立即同步到显示位置，避免进度条跳回。
    // 这一行是同步的，因此连按快进时后一次能从前一次的新位置继续累加。
    currentPosition = newPosition;
    _syncDisplayPosition(newPosition);

    final bool shouldPlay = startPlayback || videoPlaying.value;
    videoPlaying.value = shouldPlay;

    try {
      // 暂停态跳转不唤起播放：mpv 在暂停下同样可以 seek。
      if (shouldPlay) {
        await player.play();
      }
      await player.seek(newPosition);
    } catch (e, stackTrace) {
      if (!_isDisposed) {
        LogUtils.e(
          '播放器 seek 失败',
          tag: 'MyVideoStateController',
          error: e,
          stackTrace: stackTrace,
        );
      }
    } finally {
      // 较旧的 seek 完成时不能清除新请求仍在使用的交互状态。
      if (generation == _seekGeneration) {
        isWaitingForSeek.value = false;
        isHorizontalDragging.value = false;
      }
    }
  }

  /// 点击简介/评论中的时间节点时跳转到对应时间。
  ///
  /// - 外站视频无法 seek，直接忽略（双保险，调用方一般也不会传回调）。
  /// - 本地与在线视频均支持；位置会被 clamp 到 [Duration.zero, totalDuration]。
  /// - 若播放器尚未就绪，先触发初始播放并等待就绪后再 seek。
  Future<void> seekFromTextReference(Duration position) async {
    if (_isDisposed) return;
    if (videoInfo.value?.isExternalVideo == true) return;

    Duration target = position < Duration.zero ? Duration.zero : position;

    // 首次播放还没开始时，先走首次播放。⛔ 不能只看「是否就绪」：预热过的媒体
    // 已经就绪，跳过这里就会在封面底下开播，历史、稍后再看、预读上限都以为
    // 用户没开始看。
    if ((!videoPlayerReady.value || shouldShowInitialPlaybackCover) &&
        !isLocalVideoMode) {
      await requestInitialPlayback();
    }

    // 等待播放器就绪（最多约 5 秒），避免在未 open 时 seek 失败
    if (!videoPlayerReady.value) {
      for (int i = 0; i < 50 && !videoPlayerReady.value; i++) {
        await Future.delayed(const Duration(milliseconds: 100));
        if (_isDisposed) return;
      }
    }

    // 就绪后按实际时长 clamp
    final total = totalDuration.value;
    if (total > Duration.zero && target > total) {
      target = total;
    }

    // 点时间戳是明确的播放意图，这里显式要求开播（handleSeek 默认保持暂停态）。
    await handleSeek(target, startPlayback: true);

    // handleSeek 会恢复播放（videoPlaying=true），窄屏下固定头部会从“收缩态的工具栏
    // 高度”重新展开为完整视频高度。但此时滚动偏移仍停留在收缩位置，scrollRatio > 0，
    // 顶部工具栏浮层（顶栏）不会自动隐藏，导致展开后的播放器顶部残留一条顶栏。
    // 这里把滚动归零（与 playFromUserAction / 顶栏播放按钮一致），让 scrollRatio 回到 0，
    // 顶栏随之淡出。
    animateToTop();
  }

  // 添加关闭提示的方法:
  void hideResumePositionTip() {
    showResumePositionTip.value = false;
    // 用户已经表态（或提示已到期），待办一并作废，免得稍后又冒出来。
    _pendingResumeTipPosition = null;
    _resumeTipTimer?.cancel();
  }

  /// 提示在屏幕上停留多久。
  ///
  /// 比工具栏的 3 秒自动隐藏长：这条提示带着一个「从头播放」按钮，用户得先读懂
  /// 再决定要不要点。历史上它跟着工具栏一起淡出，于是观感是「闪一下就没了」；
  /// 现在它不参与工具栏的显隐，收起工具栏也不影响它活满这段时间。
  static const Duration kResumeTipDwell = Duration(seconds: 8);

  /// 低于这个进度就不值得打扰用户。
  ///
  /// 还原时本来就会往回退 4 秒，所以「看了几秒就退出」的视频还原出来往往是 0~2 秒，
  /// 这种情况下弹一条「已从 00:01 继续播放」纯属噪音。
  static const Duration kMinResumeTipPosition = Duration(seconds: 3);

  /// 这次还原出来的位置值不值得提示用户。纯函数，便于直接单测。
  @visibleForTesting
  static bool shouldOfferResumeTip(Duration restoredPosition) =>
      restoredPosition >= kMinResumeTipPosition;

  /// 已经跳到历史进度、但**画面还没真正跑起来**，提示暂存在这里。
  ///
  /// 一旦位置流报出「在播、不缓冲、进度确实落在历史位置上」，就把它兑现成提示；
  /// 若那一刻的进度并不在历史位置附近（说明这次还原压根没生效，或用户已经自己
  /// 跳到别处），就直接作废——宁可不提示，也不能提示一件没发生的事。
  Duration? _pendingResumeTipPosition;

  /// 这一帧位置回调是否该把待办的续播提示兑现出来。纯函数，便于直接单测。
  ///
  /// [slack] 是容差：mpv 从 `start:` 打开后报的第一个位置可能略早于目标。
  @visibleForTesting
  static bool shouldRevealResumeTipNow({
    required Duration pendingPosition,
    required Duration currentPosition,
    required bool videoBuffering,
    required bool videoPlaying,
    Duration slack = const Duration(seconds: 2),
  }) {
    if (videoBuffering || !videoPlaying) return false;
    return currentPosition + slack >= pendingPosition;
  }

  /// 位置流每次真正更新显示进度时问一次：待办的续播提示能不能兑现了。
  ///
  /// 判定是**一次性**的：只要画面已经在跑（在播且不缓冲），这一刻的进度就是最终
  /// 答案——落在历史位置上就提示，落在别处就作废，不留悬念也不需要超时兜底。
  void _maybeRevealPendingResumeTip(Duration position) {
    final pending = _pendingResumeTipPosition;
    if (pending == null) return;
    // 还在缓冲 / 还没开播：继续等，画面没出来之前不能开始烧停留计时。
    if (videoBuffering.value || !videoPlaying.value) return;
    _pendingResumeTipPosition = null;
    if (shouldRevealResumeTipNow(
      pendingPosition: pending,
      currentPosition: position,
      videoBuffering: videoBuffering.value,
      videoPlaying: videoPlaying.value,
    )) {
      _armResumePositionTip(pending);
    }
  }

  /// 播放确实从历史进度接上了——亮出提示，并给用户一个反悔的入口。
  void _armResumePositionTip(Duration restoredPosition) {
    if (_isDisposed || !shouldOfferResumeTip(restoredPosition)) return;
    resumePosition.value = restoredPosition;
    showResumePositionTip.value = true;
    // 提示已经不跟着工具栏淡出了（见 `BottomToolbar._buildResumeTip`），
    // 所以这里**不再**强行叫出工具栏、也不压制它的自动隐藏：工具栏该怎么收就
    // 怎么收，提示自己活满 [kResumeTipDwell]。
    _resumeTipTimer?.cancel();
    _resumeTipTimer = Timer(kResumeTipDwell, () {
      if (_isDisposed) return;
      hideResumePositionTip();
    });
  }

  /// 「从头播放」：放弃这次历史进度，回到片头。
  ///
  /// 只跳位置、不动历史记录本身——用户继续看下去自然会把它覆盖掉；
  /// 若在这里顺手删了记录，用户误点之后就再也找不回原来的进度了。
  Future<void> restartFromBeginning() async {
    hideResumePositionTip();
    await handleSeek(Duration.zero);
  }

  /// 设置 Anime4K Shader
  Future<void> setShader({String? presetId, bool synchronized = true}) async {
    if (player.platform is! NativePlayer) return;

    final pp = player.platform as NativePlayer;

    // 等待播放器初始化
    await pp.waitForPlayerInitialization;
    await pp.waitForVideoControllerInitializationIfAttached;

    // 如果没有指定预设ID，使用配置中的默认值
    final targetPresetId =
        presetId ?? _configService[ConfigKey.ANIME4K_PRESET_ID];

    // 如果预设ID为空字符串，表示禁用 Anime4K，清空 shader
    if (targetPresetId.isEmpty) {
      activeAnime4KPresetId = '';
      await pp.command(['change-list', 'glsl-shaders', 'clr', '']);
      LogUtils.d('已清除 Anime4K shaders', 'MyVideoStateController');
      return;
    }

    try {
      // 获取预设
      final preset = Anime4KPresets.getPresetById(targetPresetId);
      if (preset == null) {
        LogUtils.w('未找到 Anime4K 预设: $targetPresetId', 'MyVideoStateController');
        return;
      }

      // 构建 shader 路径
      final shaderPaths = await _buildShaderPaths(preset);
      if (shaderPaths == null) {
        // 着色器文件不可用时保持关闭状态：把 mpv 读不到的路径塞进 glsl-shaders
        // 只会让它静默渲染失败（黑屏且仍有声音），比不开启更糟
        activeAnime4KPresetId = '';
        await pp.command(['change-list', 'glsl-shaders', 'clr', '']);
        LogUtils.w(
          'Anime4K 着色器文件不可用，已跳过应用: ${preset.id}',
          'MyVideoStateController',
        );
        return;
      }

      // 设置 shader
      activeAnime4KPresetId = targetPresetId;
      await pp.command(['change-list', 'glsl-shaders', 'set', shaderPaths]);

      LogUtils.d(
        '成功设置 Anime4K 预设: ${preset.name} (${preset.shaders.length} 个 shaders)',
        'MyVideoStateController',
      );
    } catch (e) {
      LogUtils.e(
        '设置 Anime4K shader 失败: $e',
        tag: 'MyVideoStateController',
        error: e,
      );
      // 失败时清空 shader
      activeAnime4KPresetId = '';
      await pp.command(['change-list', 'glsl-shaders', 'clr', '']);
    }
  }

  /// 检测到 GPU 渲染失败时自动关闭 Anime4K
  ///
  /// 黑屏状态下用户无法从画面上判断问题来源，这里直接恢复到无着色器的渲染路径，
  /// 并把配置一并置空，避免下一个视频、下一次启动继续黑屏。
  Future<void> _autoDisableAnime4KOnRenderFailure(PlayerLog log) async {
    if (_isAutoDisablingAnime4K) return;
    _isAutoDisablingAnime4K = true;

    final String failedPresetId = activeAnime4KPresetId;
    activeAnime4KPresetId = '';

    LogUtils.e(
      '检测到 GPU 渲染错误，自动关闭 Anime4K 预设 $failedPresetId: [${log.prefix}] ${log.text}',
      tag: 'MyVideoStateController',
    );

    try {
      _configService[ConfigKey.ANIME4K_PRESET_ID] = '';

      if (!_isDisposed && player.platform is NativePlayer) {
        await (player.platform as NativePlayer).command([
          'change-list',
          'glsl-shaders',
          'clr',
          '',
        ]);
      }

      if (Get.isRegistered<MessageService>()) {
        Get.find<MessageService>().showMessage(
          slang.t.anime4k.autoDisabledOnRenderFailure,
          AppToastType.warning,
        );
      }
    } catch (e) {
      LogUtils.e('自动关闭 Anime4K 失败', tag: 'MyVideoStateController', error: e);
    } finally {
      _isAutoDisablingAnime4K = false;
    }
  }

  /// 构建 shader 路径列表；任一文件不可用时返回 null（调用方应放弃应用 shader）
  Future<String?> _buildShaderPaths(Anime4KPreset preset) async {
    try {
      // 获取 GLSL 着色器服务
      if (!Get.isRegistered<GlslShaderService>()) {
        LogUtils.w('GLSL 着色器服务未注册', 'MyVideoStateController');
        return null;
      }
      final glslShaderService = Get.find<GlslShaderService>();

      final tempShaderPaths = await glslShaderService.resolveShaderPaths(
        preset.shaders,
      );
      if (tempShaderPaths == null) return null;

      // 根据平台拼接路径分隔符
      return tempShaderPaths.join(GetPlatform.isWindows ? ';' : ':');
    } catch (e) {
      LogUtils.e('构建 shader 路径失败', tag: 'MyVideoStateController', error: e);
      return null;
    }
  }

  /// 切换 Anime4K 预设
  Future<void> switchAnime4KPreset(String presetId) async {
    // 更新配置
    _configService.setSetting(ConfigKey.ANIME4K_PRESET_ID, presetId);
    // 应用新预设
    await setShader(presetId: presetId);
  }

  /// 进入画中画模式。失败一律在这里落日志并提示，调用方不必 await。
  ///
  /// [beforeEnter] 在确认设备支持之后、真正进入之前执行（工具栏用它退出全屏）：
  /// 不支持的设备上点了按钮，不该先被踢出全屏再弹提示。
  Future<void> enterPiPMode({VoidCallback? beforeEnter}) async {
    if (_isDisposed || _pipEnableInFlight) return;

    final (width, height) = _pipAspectSize;

    _pipEnableInFlight = true;
    try {
      if (!await AndroidPip.isSupported()) {
        _showPiPMessage(slang.t.videoDetail.pipUnsupported);
        return;
      }
      if (_isDisposed) return;
      beforeEnter?.call();
      _pipOwnerKey = _pipControllerKey;
      LogUtils.d('进入画中画模式，宽高：$width:$height', 'MyVideoStateController');

      final result = await AndroidPip.enter(width: width, height: height);
      if (_isDisposed) return;
      if (result.entered) {
        isPiPMode.value = true;
        await _playForExplicitIntent();
        return;
      }

      LogUtils.w(
        '进入画中画失败：${result.failure?.name}，${result.detail}',
        'MyVideoStateController',
      );
      // 系统拒绝「当场」进入（Activity 不在 resumed）时，改设离开应用时自动进小窗：
      // 用户回一趟桌面就能进，不必再回来重点一次。只在 Android 12+ 有效，见
      // [AndroidPipEnterResult.canDeferToLeave]。被别的页面盖住、本页关闭、
      // 新开详情页、进出过一次小窗，都会撤销。
      if (result.canDeferToLeave &&
          await AndroidPip.setAutoEnter(width: width, height: height)) {
        if (_isDisposed) {
          // 等结果的这段时间里 onClose 已经跑过，没人会再来撤它。
          await AndroidPip.setAutoEnter();
          return;
        }
        _pipAutoEnterOwnerKey = _pipControllerKey;
        _pipAutoEnterSize = (width, height);
        _pipAutoEnterIsFallback = true;
        _showPiPMessage(slang.t.videoDetail.pipEnterOnLeaveHint);
        return;
      }
      if (_pipOwnerKey == _pipControllerKey) {
        _pipOwnerKey = null;
      }
      _showPiPMessage(
        result.failure == AndroidPipFailure.unsupported
            ? slang.t.videoDetail.pipUnsupported
            : slang.t.videoDetail.pipEnterFailed,
      );
    } finally {
      _pipEnableInFlight = false;
    }
  }

  void _showPiPMessage(String message) {
    if (!Get.isRegistered<MessageService>()) return;
    Get.find<MessageService>().showMessage(message, AppToastType.warning);
  }

  // 统一的position监听器设置
  void _setupPositionListener() {
    positionSubscription = player.stream.position.listen((position) async {
      // 在回调中检查控制器是否已销毁
      if (_isDisposed) return;

      if (!videoPlayerReady.value) {
        return;
      }

      // 只有在不是等待seek完成且不在横向拖拽的状态下才更新位置
      if (!isWaitingForSeek.value && !isHorizontalDragging.value) {
        // 根据当前状态选择节流间隔
        final throttleInterval = isLongPressing.value
            ? _longPressPositionUpdateInterval
            : _positionUpdateThrottleInterval;

        // 节流处理
        if (_positionUpdateThrottleTimer?.isActive ?? false) {
          // 保存最新位置，但不立即更新
          _lastPosition = position;
          return;
        }

        // 更新位置并设置节流定时器
        currentPosition = position;
        _lastPosition = position;
        // 同时更新显示位置，确保进度条UI能正确显示
        toShowCurrentPosition.value = position;

        // 进度确实往前走了 5 秒以上，说明刚才那串报错并没有真的打断播放，
        // 把提示收起来。往回跳（seek）只挪基准，不算推进。
        if (position < _lastPlaybackAdvanceMark) {
          _lastPlaybackAdvanceMark = position;
        } else if (position - _lastPlaybackAdvanceMark >=
            const Duration(seconds: 5)) {
          _lastPlaybackAdvanceMark = position;
          noticeCenter.onPlaybackAdvanced();
          _openFailureRetries = 0;
          _missingSourceLabels.clear();
        }

        // 显示进度刚刚更新过了 —— 这才是「用户真的看到画面在这个位置上」的时刻，
        // 续播提示要等到这里才点亮。
        _maybeRevealPendingResumeTip(position);

        // 顺带把进度报给「稍后再看」——它自己判"看完没有"（≥90% 或剩余<10s），
        // 并且只在应用处于前台时才写 watched。
        //
        // ⛔ 不能复用 video_playback_history：那张表跟着浏览历史一起删，
        // 用户删一条历史不该连「稍后再看」的看完状态一起丢。
        //
        // 预热打开、用户还没按播放：位置只是停在历史进度上，不算看过。
        if (!_hasNotStartedDeferredPlayback) {
          _reportWatchLaterProgress(position);
        }

        // 本地库那条路的进度（自己节流，见 [_saveLocalLibraryProgress]）。
        _saveLocalLibraryProgress(position, totalDuration.value);

        _positionUpdateThrottleTimer = Timer(throttleInterval, () {
          // 定时器触发时，如果最新位置与当前显示位置不同，则更新
          if (_isDisposed) return;
          if (_lastPosition != currentPosition) {
            currentPosition = _lastPosition;
            toShowCurrentPosition.value = _lastPosition;
          }
        });
      }
      sliderDragLoadFinished.value = true;
    });
  }

  void showLockButton() {
    if (isToolbarsLocked.value) {
      isLockButtonVisible.toggle();
      if (isLockButtonVisible.value) {
        _lockButtonHideTimer?.cancel();
        _lockButtonHideTimer = Timer(const Duration(seconds: 3), () {
          if (isToolbarsLocked.value) {
            isLockButtonVisible.value = false;
          }
        });
      }
    }
  }

  void toggleLockState() {
    isToolbarsLocked.value = !isToolbarsLocked.value;
    if (!isToolbarsLocked.value) {
      // 如果解锁，显示所有工具栏
      animationController.forward();
      isLockButtonVisible.value = true;
    } else {
      // 如果锁定，隐藏所有工具栏
      animationController.reverse();
      // 启动定时器隐藏锁按钮
      _lockButtonHideTimer?.cancel();
      _lockButtonHideTimer = Timer(const Duration(seconds: 3), () {
        isLockButtonVisible.value = false;
      });
    }
  }

  // 添加启动定时器的方法
  void _startDisplayTimer() {
    _displayUpdateTimer?.cancel();

    // 根据当前状态选择更新频率
    Duration updateInterval = const Duration(milliseconds: 500);
    if (isLongPressing.value ||
        isSlidingBrightnessZone.value ||
        isSlidingVolumeZone.value) {
      // 在长按或滑动期间降低更新频率
      updateInterval = const Duration(milliseconds: 1000);
    }

    _displayUpdateTimer = Timer.periodic(updateInterval, (timer) {
      if (_isDisposed) {
        timer.cancel();
        return;
      }

      if (videoPlayerReady.value &&
          !isWaitingForSeek.value &&
          !_isInteracting.value &&
          !isSeekPreviewVisible.value &&
          !isHorizontalDragging.value) {
        _syncDisplayPosition(currentPosition);
      }

      // 动态调整更新频率
      if (isLongPressing.value ||
          isSlidingBrightnessZone.value ||
          isSlidingVolumeZone.value) {
        if (timer.tick % 2 == 0) {
          // 每隔一次更新
          return;
        }
      }
    });
  }

  void _startHealthSnapshotTimer() {
    _healthSnapshotTimer?.cancel();
    _healthSnapshotTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (_isDisposed || !videoPlayerReady.value) return;
      final pos = currentPosition.inSeconds;
      final total = totalDuration.value.inSeconds;
      final res = currentResolutionTag.value ?? '?';
      final buffering = videoBuffering.value;
      final playing = videoPlaying.value;
      final w = sourceVideoWidth.value;
      final h = sourceVideoHeight.value;
      final state = pageLoadingState.value.name;
      final bufCount = buffers.length;
      final isLocal = isLocalVideoMode;
      LogUtils.d(
        'Health: pos=${pos}s/${total}s res=$res ${w}x$h '
            'playing=$playing buffering=$buffering bufSegs=$bufCount '
            'state=$state local=$isLocal',
        'PlayerHealth',
      );
    });
  }

  void suspendForCoveredRoute() {
    if (_isDisposed || _isRouteCovered) return;
    _isRouteCovered = true;
    _displayUpdateTimer?.cancel();
    _healthSnapshotTimer?.cancel();
    _videoSourceExpirationTimer?.cancel();
    unawaited(_disposePreviewPlayer());
  }

  void resumeFromCoveredRoute() {
    if (_isDisposed || !_isRouteCovered) return;
    _isRouteCovered = false;
    _startDisplayTimer();
    _startHealthSnapshotTimer();
    _setupVideoSourceExpirationTimer();
    _syncPiPAutoEnter();
    // 源到手时页面正被盖着、没预热，回来了补上。
    unawaited(_prewarmDeferredPlayback());
  }

  void _bindSystemVolumeListener() {
    if (!GetPlatform.isAndroid && !GetPlatform.isIOS) return;
    _volumeListenerDisposer = volumeController?.addListener((volume) {
      if (isLongPressing.value ||
          isSlidingVolumeZone.value ||
          isSlidingBrightnessZone.value) {
        return;
      }
      if (!_isAdjustingVolumeByGesture) {
        _configService.setSetting(ConfigKey.VOLUME_KEY, volume, save: true);
      }
    });
  }

  void _scrollListener() {
    if (!scrollController.hasClients) return;

    final offset = scrollController.offset;
    final screenSize = Get.size;
    final paddingTop = rootNavigatorKey.currentContext != null
        ? MediaQuery.paddingOf(rootNavigatorKey.currentContext!).top
        : 0;
    final minVideoHeight = getMinimumVideoHeight(
      screenSize.width,
      screenSize.height,
    );
    final videoHeight = getCurrentVideoHeight(
      screenSize.width,
      screenSize.height,
      paddingTop.toDouble(),
    );

    // 计算滚动比例
    if (offset == 0) {
      scrollRatio.value = 0.0;
    } else {
      final offsetAfterVideo = offset - (videoHeight - minVideoHeight);
      if (offsetAfterVideo > 0) {
        scrollRatio.value =
            (offsetAfterVideo / (minVideoHeight - kToolbarHeight)).clamp(
              0.0,
              1.0,
            );
      } else {
        scrollRatio.value = 0.0;
      }
    }
  }

  double getCurrentVideoHeight(
    double screenWidth,
    double screenHeight,
    double paddingTop,
  ) {
    final minVideoHeight = getMinimumVideoHeight(screenWidth, screenHeight);
    // 根据视频状态确定高度
    if (pageLoadingState.value ==
        VideoDetailPageLoadingState.loadingVideoInfo) {
      return minVideoHeight;
    }

    // 1. 获取应用的宽度，然后通过 aspectRatio 得到高度1
    if (aspectRatio.value <= 0) {
      return minVideoHeight; // Return a safe default
    }
    final double height1 = screenWidth / aspectRatio.value;

    // 2. 接着获取应用的高度, 高度 ✖️ 70%
    final double height3 = screenHeight * 0.7;

    // 3. 然后比对高度 1 和高度 3，但确保不低于最小高度
    // 这样可以防止宽视频在窄屏上高度过低的问题
    return max(min(height1, height3), minVideoHeight);
  }

  double getMinimumVideoHeight(double screenWidth, double screenHeight) {
    return max(min(screenWidth, screenHeight) * 9 / 16, 250);
  }

  /// 是否为竖屏比例视频（高 > 宽）。仅按宽高比判定（`aspectRatio < 1`，正方形不计入），
  /// 与“竖屏全屏渲染”那处逻辑不同——后者是「RENDER_VERTICAL_VIDEO_IN_VERTICAL_SCREEN
  /// 配置开启 && aspectRatio < 1」的组合条件，此处不受该配置门控，只取宽高比部分。
  ///
  /// 窄屏布局下用于：即便处于播放态，也允许上下滑动 tabs 将播放器高度从最大收缩到
  /// [minVideoHeight]，从而为 tabs 让出更多显示空间。收缩过程仍属播放态——由于收缩
  /// 下限恰为 [minVideoHeight]，`scrollRatio` 全程保持为 0，因此不会出现暂停态滑动时
  /// 才需要的顶部工具栏浮层。宽比例视频不适用此逻辑。
  bool get isVerticalVideo => aspectRatio.value > 0 && aspectRatio.value < 1;

  void animateToTop() {
    // 仅当播放器未完全展开时才触发
    if (scrollController.hasClients && scrollController.offset > 0) {
      scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  /// 获取当前视频的播放 URL
  String? getCurrentVideoUrl() {
    if (currentResolutionTag.value == null) return null;

    return CommonUtils.findUrlByResolutionTag(
      videoResolutions,
      currentResolutionTag.value!,
    );
  }

  /// 获取 preview 视频源的 URL
  Future<String?> getPreviewVideoUrl() async {
    if (previewVideoUrl != null) {
      return previewVideoUrl;
    }

    // 从 currentVideoSourceList 中查找 name 为 'preview' 的源
    for (final source in currentVideoSourceList) {
      if (source.name == 'preview' &&
          source.src != null &&
          source.src!.view != null) {
        String? url = CommonUtils.normalizeUrl(source.src!.view);

        // 尝试从本地下载获取 preview 文件
        if (videoId != null) {
          try {
            final downloadService = Get.find<DownloadService>();
            final localPath = await downloadService.getCompletedVideoLocalPath(
              videoId!,
              'preview',
            );

            if (localPath != null) {
              // 使用本地文件路径
              url = 'file://$localPath';
              LogUtils.i(
                '使用本地下载的 preview 文件: videoId=$videoId, path=$localPath',
                'MyVideoStateController',
              );
            }
          } catch (e) {
            LogUtils.w(
              '检查本地 preview 文件失败，使用在线播放: $e',
              'MyVideoStateController',
            );
          }
        }

        previewVideoUrl = url;
        return previewVideoUrl;
      }
    }
    return null;
  }

  void _updateCurrentVideoSources(List<VideoSource> sources) {
    currentVideoSourceList.value = sources;
    previewVideoUrl = null;

    if (previewPlayer != null || _isPreviewPlayerInitializing) {
      unawaited(_disposePreviewPlayer());
    } else {
      isPreviewPlayerReady.value = false;
    }
  }

  /// 初始化预览播放器
  Future<void> _initializePreviewPlayer() async {
    if (_isDisposed || _isRouteCovered) return;
    if (_isPreviewPlayerInitializing) {
      _isPreviewPlayerReinitializeRequested = true;
      return;
    }

    _isPreviewPlayerInitializing = true;
    var generation = _previewGeneration;

    try {
      // 如果预览播放器已存在，先释放
      if (previewPlayer != null) {
        await _disposePreviewPlayer();
      }
      if (_isDisposed || _isRouteCovered) return;
      generation = ++_previewGeneration;

      final previewUrl = await getPreviewVideoUrl();
      if (!_isPreviewGenerationCurrent(generation)) return;
      if (previewUrl == null || previewUrl.isEmpty) {
        LogUtils.d('未找到 preview 视频源，跳过预览播放器初始化', 'MyVideoStateController');
        return;
      }

      LogUtils.d('开始初始化预览播放器: $previewUrl', 'MyVideoStateController');

      // 创建预览播放器
      previewPlayer = LivePlayers.create(
        label: '进度条预览',
        configuration: PlayerConfiguration(
          // 进度条预览只播低码率的 preview 源、来回跳帧，不跟主播放器的
          // 40 MB（2026-11-21 起）走：缓冲大了只占内存，预览用不上。
          bufferSize: 20 * 1024 * 1024,
          title: 'i_iwara Preview Player',
          // 注意：在 macOS 上开启 async: true 可能会导致热重启时崩溃，因此在调试模式下关闭
          async: !kDebugMode,
          // 与主播放器保持一致的协议白名单
          protocolWhitelist: const [
            'file',
            'http',
            'https',
            'tcp',
            'tls',
            'crypto',
            'hls',
            'applehttp',
            'udp',
            'rtp',
            'data',
            'httpproxy',
            'content', // Android content:// URI 支持
            'fd', // 处理某些设备上 content:// 转 fd:// 的场景
          ],
        ),
      );

      // 创建预览视频控制器
      previewVideoController = VideoController(
        previewPlayer!,
        configuration: VideoControllerConfiguration(
          enableHardwareAcceleration:
              _configService[ConfigKey.ENABLE_HARDWARE_ACCELERATION],
          hwdec: _configService[ConfigKey.ENABLE_HARDWARE_ACCELERATION]
              ? _configService[ConfigKey.HARDWARE_DECODING]
              : null,
        ),
      );

      // 预览播放器是对同一个 CDN 的第二条并发连接，同样吃 media_kit 那个
      // 5 秒的 network-timeout，拖动进度条时它的重连会连累主播放器。
      await MpvTuning.apply(previewPlayer!, tag: 'MpvTuning.preview');
      if (!_isPreviewGenerationCurrent(generation)) return;

      // 设置静音
      previewPlayer!.setVolume(0);

      // 打开预览视频（但不自动播放）
      await previewPlayer!.open(Media(previewUrl), play: false);

      if (!_isPreviewGenerationCurrent(generation)) {
        return;
      }

      // 监听预览播放器的状态
      previewDurationSubscription = previewPlayer!.stream.duration.listen((
        duration,
      ) {
        if (!_isPreviewGenerationCurrent(generation)) return;
        _markPreviewReadyIfLoaded(duration, 'duration 事件');
      });

      previewPlayingSubscription = previewPlayer!.stream.playing.listen((
        playing,
      ) {
        if (!_isPreviewGenerationCurrent(generation)) return;
        // 可以在这里处理播放状态变化
      });

      // duration 事件可能在订阅前就已发出（broadcast 流不重放），补查一次当前状态
      _markPreviewReadyIfLoaded(previewPlayer!.state.duration, '状态补查');

      LogUtils.d('预览播放器初始化完成', 'MyVideoStateController');
    } catch (e) {
      if (_isPreviewGenerationCurrent(generation)) {
        LogUtils.e('初始化预览播放器失败: $e', tag: 'MyVideoStateController', error: e);
        await _disposePreviewPlayer();
      }
    } finally {
      _isPreviewPlayerInitializing = false;
      if (_isPreviewPlayerReinitializeRequested &&
          !_isDisposed &&
          !_isRouteCovered) {
        _isPreviewPlayerReinitializeRequested = false;
        unawaited(_initializePreviewPlayer());
      }
    }
  }

  bool _isPreviewGenerationCurrent(int generation) {
    return !_isDisposed && !_isRouteCovered && generation == _previewGeneration;
  }

  /// duration 大于 0 即认为预览播放器就绪；监听回调与初始化后的状态补查共用
  void _markPreviewReadyIfLoaded(Duration duration, String source) {
    if (duration <= Duration.zero || isPreviewPlayerReady.value) {
      return;
    }
    isPreviewPlayerReady.value = true;
    updatePreviewSeek(previewPosition.value);
    LogUtils.d('预览播放器已准备好（$source）', 'MyVideoStateController');
  }

  /// 限流更新预览播放器位置，并在窗口尾沿补发用户最后停留的位置。
  void updatePreviewSeek(Duration position) {
    if (_isDisposed || previewPlayer == null || !isPreviewPlayerReady.value) {
      return;
    }

    _latestPreviewSeekPosition = position;
    if (_previewSeekThrottleTimer != null) return;
    _seekPreviewPlayer();
  }

  void _seekPreviewPlayer() {
    final player = previewPlayer;
    final target = _latestPreviewSeekPosition;
    if (_isDisposed ||
        _isPreviewSeekInFlight ||
        player == null ||
        target == null ||
        !isPreviewPlayerReady.value) {
      return;
    }

    _isPreviewSeekInFlight = true;
    unawaited(_seekAndPausePreview(player, target));
    _previewSeekThrottleTimer = Timer(const Duration(milliseconds: 150), () {
      _previewSeekThrottleTimer = null;
      if (_latestPreviewSeekPosition != target) {
        _seekPreviewPlayer();
      }
    });
  }

  Future<void> _seekAndPausePreview(
    Player targetPlayer,
    Duration target,
  ) async {
    try {
      await targetPlayer.seek(target);
      if (_isDisposed || previewPlayer != targetPlayer) return;
      await targetPlayer.pause();
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.w('预览播放器 seek 失败: $e', 'MyVideoStateController');
      }
    } finally {
      _isPreviewSeekInFlight = false;
      if (_previewSeekThrottleTimer == null &&
          _latestPreviewSeekPosition != target) {
        _seekPreviewPlayer();
      }
    }
  }

  /// 释放预览播放器资源
  Future<void> _disposePreviewPlayer() async {
    final generation = ++_previewGeneration;
    _previewInitDebounceTimer?.cancel();
    _previewInitDebounceTimer = null;

    _previewAutoDisposeTimer?.cancel();
    _previewAutoDisposeTimer = null;

    _previewSeekThrottleTimer?.cancel();
    _previewSeekThrottleTimer = null;
    _latestPreviewSeekPosition = null;

    final durationSub = previewDurationSubscription;
    previewDurationSubscription = null;

    final playingSub = previewPlayingSubscription;
    previewPlayingSubscription = null;

    // 先把字段置空，避免与初始化/销毁并发导致二次 dispose。
    final playerToDispose = previewPlayer;
    previewPlayer = null;
    previewVideoController = null;

    try {
      await durationSub?.cancel();
      await playingSub?.cancel();

      if (playerToDispose != null) {
        try {
          await playerToDispose.pause();
        } catch (e) {
          LogUtils.w('暂停预览播放器失败: $e', 'MyVideoStateController');
        }
        await playerToDispose.dispose();
      }
    } catch (e) {
      LogUtils.w('释放预览播放器失败: $e', 'MyVideoStateController');
    }

    if (generation == _previewGeneration) {
      previewVideoUrl = null;
      _isPreviewSeekInFlight = false;
      _isPreviewPlayerReinitializeRequested = false;
      isPreviewPlayerReady.value = false;
    }

    LogUtils.d('预览播放器资源已释放', 'MyVideoStateController');
  }

  /// 显示投屏对话框
  void showDlnaCastDialog() {
    // 检查平台支持
    if (GetPlatform.isWeb || GetPlatform.isLinux) {
      noticeCenter.reportApp(PlayerNoticeKind.castNotSupported);
      return;
    }

    // NAS 片：本机播放走的是只有本机能连的回环地址，电视够不着，NAS 的鉴权头
    // 投屏协议也带不过去。
    if (isLocalVideoMode && DavPath.isDav(localVideoPath)) {
      noticeCenter.reportApp(PlayerNoticeKind.castUrlUnavailable);
      return;
    }
    final videoUrl = getCurrentVideoUrl();
    if (videoUrl == null || videoUrl.isEmpty) {
      noticeCenter.reportApp(PlayerNoticeKind.castUrlUnavailable);
      return;
    }

    final context = rootNavigatorKey.currentContext;
    if (context == null) return;
    showGlassBottomSheet<void>(
      context: context,
      builder: (_) => CastSheet(
        videoUrl: videoUrl,
        videoTitle: videoInfo.value?.title,
        castService: _castService,
        onCastStarted: pausePlayback,
      ),
    );
  }

  /// 解析「当前正在放的这一份」交给外部播放器时用的地址。
  ///
  /// 离线优先：纯本地视频模式直接用它的路径；在线视频若当前清晰度已经下载完成，
  /// 也交本地文件——本地文件不受直链时效影响，外部播放器放到一半不会断。
  /// 两者都没有才退回当前清晰度的在线直链。
  Future<ExternalPlayerSource?> resolveExternalPlayerSource() async {
    final String? title = videoInfo.value?.title;
    final String? tag = currentResolutionTag.value;

    String? downloadedPath;
    if (!isLocalVideoMode && videoId != null && tag != null) {
      try {
        downloadedPath = await _downloadedPlaybackPath(tag);
      } catch (e) {
        LogUtils.w('查询本地下载文件失败，回退在线直链: $e', 'MyVideoStateController');
      }
    }

    return ExternalPlayerService.chooseSource(
      localVideoPath: isLocalVideoMode ? localVideoPath : null,
      downloadedPath: downloadedPath,
      onlineUrl: isLocalVideoMode ? null : getCurrentVideoUrl(),
      title: title,
      qualityTag: tag,
    );
  }

  /// 显示「用其他应用打开」面板：把当前视频转交给本机其它播放器。
  ///
  /// 起因是 VR 头显（Quest）：本应用是一块 2D 面板，放不了 VR/180/360 片源，
  /// 而头显上的 Skybox、Pigasus 这类播放器可以。同一个入口在手机上能丢给
  /// MX Player / VLC，在桌面端则是「用系统默认播放器打开」。
  Future<void> showExternalPlayerDialog() async {
    final source = await resolveExternalPlayerSource();
    if (source == null) {
      noticeCenter.reportApp(PlayerNoticeKind.externalPlayerUnavailable);
      return;
    }
    await showExternalPlayerSheet(source);
  }

  /// 获取 DLNA 投屏服务
  CastService get castService => _castService;

  /// 更新缓存中的视频点赞信息
  void updateCachedVideoLikeInfo(String videoId, bool liked, int numLikes) {
    _cacheManager.updateVideoInfoFields(videoId, {
      'liked': liked,
      'numLikes': numLikes,
    });
  }

  /// 点赞状态变化后的统一处理，确保当前详情页、缓存和返回列表补丁保持一致。
  int applyVideoLikeState({required String videoId, required bool liked}) {
    final currentVideo = videoInfo.value;
    final baseLikeCount = currentVideo?.numLikes ?? 0;
    final updatedLikeCount = baseLikeCount + (liked ? 1 : -1);
    final normalizedLikeCount = updatedLikeCount < 0 ? 0 : updatedLikeCount;

    if (currentVideo != null && currentVideo.id == videoId) {
      videoInfo.value = currentVideo.copyWith(
        liked: liked,
        numLikes: normalizedLikeCount,
      );
    }

    updateCachedVideoLikeInfo(videoId, liked, normalizedLikeCount);

    try {
      extData?[NaviService.mediaLikePatchLikedKey] = liked;
      extData?[NaviService.mediaLikePatchCountKey] = normalizedLikeCount;
    } catch (_) {}

    return normalizedLikeCount;
  }

  /// 更新缓存中的作者信息（关注/取关后调用）
  void _updateCachedVideoAuthor(User updatedUser) {
    if (videoId == null) return;
    _cacheManager.updateVideoAuthor(videoId!, updatedUser);
  }

  /// 关注状态变化后的统一处理
  void handleAuthorUpdated(User updatedUser) {
    final currentVideo = videoInfo.value;
    if (currentVideo != null) {
      videoInfo.value = currentVideo.copyWith(user: updatedUser);
    }
    _updateCachedVideoAuthor(updatedUser);
  }

  /// 检查视频的收藏和播放列表状态
  Future<void> checkFavoriteAndPlaylistStatus() async {
    if (_isDisposed || videoId == null) return;

    try {
      final userService = Get.find<UserService>();
      final favoriteService = Get.find<FavoriteService>();
      final playListService = Get.find<PlayListService>();

      // ⛔ 收藏夹是**本地库**，不需要登录、未登录也能加——不能跟着登录态一起
      // 短路，否则未登录用户收藏了星标也永远不亮。只有播放列表（站点上的）才
      // 要登录。两路互不依赖，一起发。
      final favoriteFuture = favoriteService.getItemFolders(videoId!);
      final playlistsFuture = userService.isAuthenticated
          ? playListService.getLightPlaylists(videoId: videoId!)
          : null;

      final favoriteFolders = await favoriteFuture;
      if (_isDisposed) return;
      isInAnyFavorite.value = favoriteFolders.isNotEmpty;

      final playlistsResult = await playlistsFuture;
      if (_isDisposed) return;

      // 检查播放列表状态
      if (playlistsResult != null &&
          playlistsResult.isSuccess &&
          playlistsResult.data != null) {
        final playlists = playlistsResult.data!;
        // 检查是否有任何播放列表的 added 字段为 true
        isInAnyPlaylist.value = playlists.any(
          (playlist) => playlist.added == true,
        );
      } else {
        isInAnyPlaylist.value = false;
      }

      LogUtils.d(
        '检查收藏和播放列表状态完成: isInAnyFavorite=${isInAnyFavorite.value}, isInAnyPlaylist=${isInAnyPlaylist.value}',
        'MyVideoStateController',
      );
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.w('检查收藏和播放列表状态失败: $e', 'MyVideoStateController');
        // 出错时重置状态
        isInAnyFavorite.value = false;
        isInAnyPlaylist.value = false;
      }
    }
  }

  /// 检查当前视频是否有下载任务
  Future<void> checkDownloadTaskStatus() async {
    if (_isDisposed || videoId == null) return;

    try {
      final downloadService = Get.find<DownloadService>();
      final hasTask = await downloadService.hasAnyVideoDownloadTask(videoId!);

      if (_isDisposed) return;

      hasAnyDownloadTask.value = hasTask;

      LogUtils.d(
        '检查下载任务状态完成: hasAnyDownloadTask=${hasAnyDownloadTask.value}',
        'MyVideoStateController',
      );
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.w('检查下载任务状态失败: $e', 'MyVideoStateController');
        // 出错时重置状态
        hasAnyDownloadTask.value = false;
      }
    }
  }

  /// 标记当前视频有下载任务
  void markVideoHasDownloadTask() {
    if (_isDisposed) return;
    hasAnyDownloadTask.value = true;
    LogUtils.d('标记视频有下载任务: $videoId', 'MyVideoStateController');
  }

  /// 异步刷新视频的点赞信息（缓存命中时的专用方法）
  Future<void> _refreshVideoLikeInfo(
    String videoId,
    video_model.Video cachedVideoInfo,
  ) async {
    if (_isDisposed) return;

    try {
      LogUtils.d('开始异步刷新视频点赞信息: $videoId', 'MyVideoStateController');

      // 请求最新视频信息
      final res = await _apiService.get(
        '/video/$videoId',
        cancelToken: _cancelToken,
      );

      if (_isDisposed) return;

      final latestVideoInfo = video_model.Video.fromJson(res.data);

      // 只更新点赞相关字段到当前显示的 videoInfo
      if (videoInfo.value != null) {
        videoInfo.value = videoInfo.value!.copyWith(
          liked: latestVideoInfo.liked,
          numLikes: latestVideoInfo.numLikes,
        );
      }

      // 更新缓存中的点赞信息
      _cacheManager.updateVideoInfoFields(videoId, {
        'liked': latestVideoInfo.liked,
        'numLikes': latestVideoInfo.numLikes,
      });

      LogUtils.d('成功刷新视频点赞信息: $videoId', 'MyVideoStateController');
    } catch (e) {
      if (!_isDisposed) {
        LogUtils.w(
          '刷新视频点赞信息失败，使用缓存数据: $videoId, error: $e',
          'MyVideoStateController',
        );

        // 请求失败时，恢复使用缓存中的点赞信息
        if (videoInfo.value != null) {
          videoInfo.value = videoInfo.value!.copyWith(
            liked: cachedVideoInfo.liked,
            numLikes: cachedVideoInfo.numLikes,
          );
        }
      }
    }
  }
}

/// 视频清晰度模型
class VideoResolution {
  final String label;
  final String url;

  VideoResolution({required this.label, required this.url});
}

/// oreno3d 搜索结果候选项 + 它的匹配分数（见 [Oreno3dMatchUtil.candidateScore]）。
class _ScoredOreno3dCandidate {
  const _ScoredOreno3dCandidate(this.video, this.score);

  final Oreno3dVideo video;
  final double score;
}
