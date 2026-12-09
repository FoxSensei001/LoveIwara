import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:media_kit/media_kit.dart' show PlayerState;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/models/download/download_task_ext_data.model.dart';
import 'package:i_iwara/app/models/frame_interp/frame_interp_task.model.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/services/frame_interp/frame_interp_service.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/ui/pages/frame_interp/frame_interp_launcher.dart'
    show formatFrameRate;
import 'package:i_iwara/app/ui/pages/video_detail/controllers/my_video_state_controller.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:open_file/open_file.dart';
import 'package:path/path.dart' as path;
import 'package:i_iwara/utils/common_utils.dart';

/// 本地视频信息展示组件
/// 显示视频元数据（来自下载任务）或文件信息（纯本地文件）
class LocalVideoInfoWidget extends StatefulWidget {
  final MyVideoStateController controller;
  final DownloadTask? task;
  final List<DownloadTask> allQualityTasks;
  final String localPath;
  final String? localLibraryItemId;

  const LocalVideoInfoWidget({
    super.key,
    required this.controller,
    required this.task,
    required this.allQualityTasks,
    required this.localPath,
    this.localLibraryItemId,
  });

  @override
  State<LocalVideoInfoWidget> createState() => _LocalVideoInfoWidgetState();
}

class _LocalVideoInfoWidgetState extends State<LocalVideoInfoWidget> {
  LocalMediaItem? _localItem;

  MyVideoStateController get controller => widget.controller;
  DownloadTask? get task => widget.task;
  List<DownloadTask> get allQualityTasks => widget.allQualityTasks;
  String get localPath => widget.localPath;

  String? get _remoteCover {
    final ext = task?.extData;
    if (ext == null || ext.type != DownloadTaskExtDataType.video) return null;
    try {
      final cover = VideoDownloadExtData.fromJson(ext.data).thumbnail?.trim();
      return cover == null || cover.isEmpty ? null : cover;
    } catch (_) {
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadLocalItem();
  }

  @override
  void didUpdateWidget(covariant LocalVideoInfoWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.localLibraryItemId != widget.localLibraryItemId ||
        oldWidget.localPath != widget.localPath) {
      _localItem = null;
      _loadLocalItem();
    }
  }

  @override
  void dispose() {
    _playerMetaTimer?.cancel();
    super.dispose();
  }

  void _loadLocalItem() {
    final itemId = widget.localLibraryItemId;
    if (itemId == null || itemId.isEmpty) return;
    try {
      final item = LocalMediaRepository().getItem(itemId);
      if (!mounted) return;
      setState(() => _localItem = item);
      if (item != null) {
        _ensureDerived(item);
        _startPlayerMetaWriteBack(item);
      }
    } catch (_) {
      // The player remains usable even if a stale route points at a removed row.
    }
  }

  // ── 时长 / 宽高：直接拿主播放器已经读到的 ─────────────────────────────────
  //
  // ⛔ 派生队列在本页打开期间是暂停的（`MyVideoStateController.onInit` 里
  // `pauseBackground`），[_ensureDerived] 要等离开本页之后才会跑，那时结果已经
  // 没人接了。而主播放器此刻已经把时长、宽高读出来了——不必再开第二只 mpv，
  // 照着写回库就行。封面仍交给 [_ensureDerived]（离开后由派生队列补）。

  Timer? _playerMetaTimer;
  int _playerMetaTicks = 0;

  /// 主播放器起播可能要好几秒（网络盘、大文件），最多等这么多次。
  static const int _maxPlayerMetaTicks = 60;

  static bool _lacksPlayerMeta(LocalMediaItem item) =>
      item.durationMs == null || item.width == null || item.height == null;

  void _startPlayerMetaWriteBack(LocalMediaItem item) {
    _playerMetaTimer?.cancel();
    _playerMetaTimer = null;
    // NAS 条目主播放器播的是网关地址，对不上路径；这里只管本机文件。
    if (DavPath.isDav(item.path) || !_lacksPlayerMeta(item)) return;
    _playerMetaTicks = 0;
    _playerMetaTimer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _writeBackPlayerMeta(),
    );
  }

  void _stopPlayerMetaWriteBack() {
    _playerMetaTimer?.cancel();
    _playerMetaTimer = null;
  }

  void _writeBackPlayerMeta() {
    final item = _localItem;
    if (!mounted ||
        item == null ||
        !_lacksPlayerMeta(item) ||
        ++_playerMetaTicks > _maxPlayerMetaTicks) {
      _stopPlayerMetaWriteBack();
      return;
    }
    final PlayerState state;
    try {
      // `player` 是 late 字段，起播前读会抛；换清晰度时会换成新的一只，所以每次现读。
      state = controller.player.state;
    } catch (_) {
      return;
    }
    // ⛔ 只认「正在播的就是这个文件」：从下载进来默认播的可能是补帧成品，
    // 它的时长 / 宽高不该记到原片头上。
    if (!_isPlayingFile(state, item.path)) return;

    final duration = state.duration > Duration.zero
        ? state.duration.inMilliseconds
        : null;
    final width = state.width;
    final height = state.height;
    final hasSize = width != null && width > 0 && height != null && height > 0;
    final writeDuration = item.durationMs == null ? duration : null;
    // 宽高成对写，只写库里还空着的。
    final writeSize = (item.width == null || item.height == null) && hasSize;
    if (writeDuration == null && !writeSize) return;

    try {
      final repository = LocalMediaRepository();
      final written = repository.updateDerivedFields(
        itemId: item.id,
        expectedSizeBytes: item.sizeBytes,
        expectedModifiedAt: item.modifiedAt,
        durationMs: writeDuration,
        width: writeSize ? width : null,
        height: writeSize ? height : null,
      );
      // 指纹对不上（文件被换过 / 库里没有指纹）：再等也写不进去。
      if (!written) {
        _stopPlayerMetaWriteBack();
        return;
      }
      final latest = repository.getItem(item.id);
      if (!mounted ||
          latest == null ||
          latest.id != widget.localLibraryItemId) {
        return;
      }
      setState(() => _localItem = latest);
    } catch (_) {
      _stopPlayerMetaWriteBack();
    }
  }

  static bool _isPlayingFile(PlayerState state, String filePath) {
    final medias = state.playlist.medias;
    final index = state.playlist.index;
    if (index < 0 || index >= medias.length) return false;
    var uri = medias[index].uri;
    if (uri.startsWith('file://')) {
      try {
        uri = Uri.parse(uri).toFilePath();
      } catch (_) {
        return false;
      }
    }
    return path.equals(uri, filePath);
  }

  /// 详情页要封面、时长和分辨率，缺什么补什么。抓不抓帧由服务按最新的库状态判。
  ///
  /// 本页打开期间派生队列是暂停的，这一条实际在离开本页后才跑（主要是补封面），
  /// 时长 / 宽高见 [_startPlayerMetaWriteBack]。
  Future<void> _ensureDerived(LocalMediaItem item) async {
    if (!Get.isRegistered<LocalMediaDerivationService>()) return;
    final updated = await LocalMediaDerivationService.to.ensureDerived(
      item,
      generateThumbnail: true,
    );
    if (!mounted ||
        updated == null ||
        updated.id != widget.localLibraryItemId) {
      return;
    }
    setState(() => _localItem = updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.scaffoldBackgroundColor,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 视频信息卡片
          _buildVideoInfoCard(context),
          const SizedBox(height: 16),

          // 文件信息卡片
          _buildFileInfoCard(context),
        ],
      ),
    );
  }

  Widget _buildVideoInfoCard(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.info_outline,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  t.videoDetail.localInfo.videoInfo,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            if (_localItem != null || _remoteCover != null) ...[
              _buildCover(context),
              const SizedBox(height: 16),
            ],

            // 标题
            Obx(() {
              final videoInfo = controller.videoInfo.value;
              final title =
                  videoInfo?.title ??
                  _localItem?.name ??
                  _getFileNameFromPath(localPath);
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.subtitles_outlined,
                    size: 20,
                    color: theme.hintColor,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '标题',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.hintColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        SelectableText(
                          title,
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
            const SizedBox(height: 12),

            // 当前清晰度
            Obx(() {
              final quality = CommonUtils.getQualityDisplayLabel(
                t,
                controller.currentResolutionTag.value,
              );
              return _buildInfoRow(
                context,
                t.videoDetail.localInfo.currentQuality,
                quality,
                Icons.high_quality,
              );
            }),

            // 时长
            Obx(() {
              // ⛔ 这一读必须**无条件排在最前**，不能放在 `??` 后面。
              // GetX 的 Obx 是靠"本次 build 读过哪些 Rx"来订阅的：一旦
              // `_localItem?.durationMs` 有值，右边就被短路掉，这个 Obx 一个
              // observable 都没读到，GetX 当场抛「improper use of a GetX」，
              // 整块面板变成红色报错。
              // ⚠️ 这条以前**碰巧**不成立：派生服务当时一件事都做不成
              // （media_kit 默认 `vid=no`，见 LocalMediaDerivationService），
              // 库里 duration 恒为 null，永远走的是右边那一支。把派生修好之后
              // 它立刻炸了——真机实证 2026-09-10。
              final playbackDuration = controller.totalDuration.value;
              final storedDuration = _localItem?.durationMs;
              final duration = storedDuration != null
                  ? Duration(milliseconds: storedDuration)
                  : playbackDuration;
              if (duration.inSeconds > 0) {
                return _buildInfoRow(
                  context,
                  t.videoDetail.localInfo.duration,
                  _formatDuration(duration.inSeconds),
                  Icons.timer_outlined,
                );
              }
              return const SizedBox.shrink();
            }),

            // 分辨率
            Obx(() {
              // ⛔ 同上：两个 Rx 都要先无条件读出来，再决定用哪一份。
              final playbackWidth = controller.sourceVideoWidth.value;
              final playbackHeight = controller.sourceVideoHeight.value;
              final width = _localItem?.width ?? playbackWidth;
              final height = _localItem?.height ?? playbackHeight;
              if (width > 0 && height > 0) {
                return _buildInfoRow(
                  context,
                  t.videoDetail.localInfo.resolution,
                  '${width}x$height',
                  Icons.aspect_ratio,
                );
              }
              return const SizedBox.shrink();
            }),

            // 帧率：顺带标明这份是补帧版还是原片
            _buildFrameRateRow(context),
          ],
        ),
      ),
    );
  }

  /// 帧率一行。补帧成品标「补帧版」并给出原片帧率；原片若已有补帧成品，
  /// 也注明一句，免得用户分不清手上播的是哪一份。
  ///
  /// 补帧任务会在后台完成 / 被删，所以服务在时套 Obx 跟着刷新。
  Widget _buildFrameRateRow(BuildContext context) {
    final interp = FrameInterpService.maybe;
    if (interp == null) return _frameRateRow(context, null, null);
    return Obx(() {
      // ⛔ 无条件先读，理由同上面的时长一行。
      interp.revision.value;
      return _frameRateRow(
        context,
        interp.taskForOutput(localPath),
        interp.taskForSource(localPath),
      );
    });
  }

  Widget _frameRateRow(
    BuildContext context,
    FrameInterpTask? asOutput,
    FrameInterpTask? asSource,
  ) {
    final info = t.videoDetail.localInfo;
    final String value;
    if (asOutput != null && asOutput.sourceFps > 0) {
      value = info.frameRateInterpolated(
        fps: formatFrameRate(asOutput.outputFps),
        from: formatFrameRate(asOutput.sourceFps),
      );
    } else {
      final fps = _localItem?.fps ?? asSource?.sourceFps;
      if (fps == null || fps <= 0) return const SizedBox.shrink();
      final hasOutput =
          asSource != null &&
          FrameInterpService.maybe?.completedOutputFor(localPath) != null;
      value = hasOutput
          ? info.frameRateHasInterpolated(
              fps: formatFrameRate(fps),
              to: formatFrameRate(asSource.outputFps),
            )
          : info.frameRateValue(fps: formatFrameRate(fps));
    }
    return _buildInfoRow(
      context,
      info.frameRate,
      value,
      Icons.slow_motion_video_outlined,
    );
  }

  Widget _buildCover(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final item = _localItem;
    // NAS 条目的同名图是远端引用，封面只认拉进缓存的 thumbPath。
    final rawSidecar = item?.sidecarImagePath;
    final sidecar = DavPath.isDav(rawSidecar) ? null : rawSidecar;
    final thumbnail = item?.thumbPath;

    Widget placeholder() => ColoredBox(
      color: scheme.surfaceContainerHighest,
      child: Center(
        child: Icon(Icons.movie_outlined, color: scheme.onSurfaceVariant),
      ),
    );

    Widget remoteOrPlaceholder() {
      final cover = _remoteCover;
      if (cover == null) return placeholder();
      return CachedNetworkImage(
        imageUrl: cover,
        fit: BoxFit.cover,
        memCacheWidth: 960,
        errorWidget: (_, _, _) => placeholder(),
      );
    }

    Widget fromFile(String filePath, {Widget? fallback}) => Image.file(
      File(filePath),
      fit: BoxFit.cover,
      cacheWidth: 960,
      errorBuilder: (_, _, _) => fallback ?? remoteOrPlaceholder(),
    );

    final thumbnailFallback = thumbnail != null && thumbnail.isNotEmpty
        ? fromFile(thumbnail)
        : null;
    final child = sidecar != null && sidecar.isNotEmpty
        ? fromFile(
            sidecar,
            fallback: thumbnailFallback ?? remoteOrPlaceholder(),
          )
        : thumbnail != null && thumbnail.isNotEmpty
        ? thumbnailFallback!
        : remoteOrPlaceholder();

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(aspectRatio: 16 / 9, child: child),
    );
  }

  Widget _buildFileInfoCard(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.folder_outlined,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  t.videoDetail.localInfo.fileInfo,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1),
            const SizedBox(height: 12),

            // 文件名（支持换行）
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.insert_drive_file_outlined,
                  size: 20,
                  color: theme.hintColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.videoDetail.localInfo.fileName,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SelectableText(
                        _getFileNameFromPath(localPath),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 文件大小
            if (_localItem?.sizeBytes != null)
              _buildInfoRow(
                context,
                t.videoDetail.localInfo.fileSize,
                _formatFileSize(_localItem!.sizeBytes!),
                Icons.storage_outlined,
              )
            else
              FutureBuilder<int>(
                future: _getFileSize(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return _buildInfoRow(
                      context,
                      t.videoDetail.localInfo.fileSize,
                      _formatFileSize(snapshot.data!),
                      Icons.storage_outlined,
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            const SizedBox(height: 12),

            // 文件路径（直接显示，支持换行）
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.folder_open_outlined,
                  size: 20,
                  color: theme.hintColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.videoDetail.localInfo.filePath,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.hintColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SelectableText(
                        localPath,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontFamily: 'monospace',
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 操作按钮
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 4,
              children: [
                TextButton.icon(
                  onPressed: () => _copyPath(context),
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(t.videoDetail.localInfo.copyPath),
                ),
                // NAS 片不在本机，没有「所在文件夹」可开。
                if (!DavPath.isDav(localPath))
                  TextButton.icon(
                    onPressed: () => _openFolder(context),
                    icon: const Icon(Icons.folder_open, size: 18),
                    label: Text(t.videoDetail.localInfo.openFolder),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon,
  ) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.hintColor),
          const SizedBox(width: 12),
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getFileNameFromPath(String path) {
    return path.split('/').last.split('\\').last;
  }

  Future<int> _getFileSize() async {
    try {
      final file = File(localPath);
      if (await file.exists()) {
        return await file.length();
      }
    } catch (_) {}
    return 0;
  }

  String _formatFileSize(int bytes) {
    if (bytes <= 0) return '0 B';
    const suffixes = ['B', 'KB', 'MB', 'GB', 'TB'];
    var i = 0;
    double size = bytes.toDouble();
    while (size >= 1024 && i < suffixes.length - 1) {
      size /= 1024;
      i++;
    }
    return '${size.toStringAsFixed(2)} ${suffixes[i]}';
  }

  String _formatDuration(int seconds) {
    final hours = seconds ~/ 3600;
    final minutes = (seconds % 3600) ~/ 60;
    final secs = seconds % 60;
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
    }
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  /// 复制路径到剪贴板
  void _copyPath(BuildContext context) {
    Clipboard.setData(ClipboardData(text: localPath));
    showAppToast(
      t.videoDetail.localInfo.pathCopiedToClipboard,
      type: AppToastType.success,
    );
  }

  /// 打开文件所在文件夹
  Future<void> _openFolder(BuildContext context) async {
    try {
      final dir = path.dirname(localPath);
      final result = await OpenFile.open(dir);
      if (result.type != ResultType.done) {
        if (context.mounted) {
          showAppToast(
            '${t.videoDetail.localInfo.openFolderFailed}: ${result.message}',
            type: AppToastType.error,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        showAppToast(
          '${t.videoDetail.localInfo.openFolderFailed}: $e',
          type: AppToastType.error,
        );
      }
    }
  }
}
