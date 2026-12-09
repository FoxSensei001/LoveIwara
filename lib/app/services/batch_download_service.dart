import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/models/download/download_task_ext_data.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/models/image.model.dart';
import 'package:i_iwara/app/models/video_source.model.dart';
import 'package:i_iwara/app/repositories/download_task_repository.dart';
import 'package:i_iwara/app/services/api_service.dart';
import 'package:i_iwara/app/services/download_path_service.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/app/services/video_service.dart';
import 'package:i_iwara/app/services/gallery_service.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 批量下载失败原因
enum BatchDownloadFailureReason {
  privateVideo, // 私人视频
  alreadyExists, // 已存在相同任务
  noSource, // 无可用下载源
  noSavePath, // 无法获取保存路径
  other, // 其他错误
}

/// 批量下载失败记录
class BatchDownloadFailure {
  final String videoId;
  final String title;
  final BatchDownloadFailureReason reason;
  final String? message;

  BatchDownloadFailure({
    required this.videoId,
    required this.title,
    required this.reason,
    this.message,
  });
}

/// 批量下载结果
class BatchDownloadResult {
  final int total;
  final int queued;
  final int failed;
  final int skipped;
  final List<BatchDownloadFailure> failures;

  /// 兼容旧调用方。这里的“成功”仅表示成功创建下载任务，不代表文件已完成下载。
  @Deprecated('Use queued instead. Batch download only enqueues tasks.')
  int get success => queued;

  BatchDownloadResult({
    required this.total,
    required this.queued,
    required this.failed,
    required this.skipped,
    required this.failures,
  });
}

/// 私人视频异常
class PrivateVideoException implements Exception {
  final String message;
  PrivateVideoException([this.message = 'Private video']);
  @override
  String toString() => message;
}

/// 重复任务异常
class DuplicateTaskException implements Exception {
  final String message;
  DuplicateTaskException([this.message = 'Duplicate task']);
  @override
  String toString() => message;
}

/// 无法获取保存路径异常
class NoSavePathException implements Exception {
  final String message;
  NoSavePathException([this.message = 'No save path']);
  @override
  String toString() => message;
}

/// 批量下载服务
class BatchDownloadService extends GetxService {
  static BatchDownloadService get to => Get.find<BatchDownloadService>();

  final VideoService _videoService = Get.find<VideoService>();
  final GalleryService _galleryService = Get.find<GalleryService>();
  final DownloadService _downloadService = Get.find<DownloadService>();
  final DownloadPathService _downloadPathService =
      Get.find<DownloadPathService>();
  final ApiService _apiService = Get.find<ApiService>();

  // 批量下载进度状态
  final RxInt totalCount = 0.obs;
  final RxInt processedCount = 0.obs;
  final RxInt queuedCount = 0.obs;
  final RxInt failedCount = 0.obs;
  final RxInt skippedCount = 0.obs;
  final RxBool isProcessing = false.obs;
  final RxString currentProcessingTitle = ''.obs;

  /// 兼容旧调用方。批量下载这里只统计已成功入队的任务。
  @Deprecated('Use queuedCount instead. Batch download only enqueues tasks.')
  RxInt get successCount => queuedCount;

  // 失败列表
  final RxList<BatchDownloadFailure> failures = <BatchDownloadFailure>[].obs;

  // 取消令牌
  CancelToken? _cancelToken;

  /// 批量下载视频入口
  /// [videos] 要下载的视频列表
  /// [quality] 目标清晰度
  /// [onProgress] 进度回调
  /// [onComplete] 完成回调
  Future<BatchDownloadResult> batchDownloadVideos({
    required List<Video> videos,
    required String quality,
    String? categoryId,
    Function(int current, int total, String title)? onProgress,
    Function(BatchDownloadResult result)? onComplete,
  }) async {
    if (isProcessing.value) {
      throw Exception(
        slang.t.download.batchDownload.downloadTaskAlreadyRunning,
      );
    }

    _cancelToken = CancelToken();
    isProcessing.value = true;
    totalCount.value = videos.length;
    processedCount.value = 0;
    queuedCount.value = 0;
    failedCount.value = 0;
    skippedCount.value = 0;
    failures.clear();

    try {
      for (int i = 0; i < videos.length; i++) {
        // 检查是否取消
        if (_cancelToken?.isCancelled ?? false) {
          LogUtils.i('批量下载已取消', 'BatchDownloadService');
          break;
        }

        final video = videos[i];
        currentProcessingTitle.value = video.title ?? '';
        onProgress?.call(
          processedCount.value,
          videos.length,
          video.title ?? '',
        );

        try {
          await _downloadSingleVideo(video, quality, categoryId);
          queuedCount.value++;
        } on PrivateVideoException {
          skippedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: video.id,
              title: video.title ?? '',
              reason: BatchDownloadFailureReason.privateVideo,
            ),
          );
        } on DuplicateTaskException {
          skippedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: video.id,
              title: video.title ?? '',
              reason: BatchDownloadFailureReason.alreadyExists,
            ),
          );
        } on NoSavePathException {
          skippedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: video.id,
              title: video.title ?? '',
              reason: BatchDownloadFailureReason.noSavePath,
            ),
          );
        } catch (e) {
          // 用户取消打断的这一条不算失败。
          if (_cancelToken?.isCancelled ?? false) {
            LogUtils.i('批量下载已取消', 'BatchDownloadService');
            break;
          }
          failedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: video.id,
              title: video.title ?? '',
              reason: BatchDownloadFailureReason.other,
              message: e.toString(),
            ),
          );
          LogUtils.e(
            '批量下载单个视频失败: ${video.id}',
            tag: 'BatchDownloadService',
            error: e,
          );
        }

        // 更新已完成数量（成功 + 失败 + 跳过）
        processedCount.value =
            queuedCount.value + failedCount.value + skippedCount.value;
      }

      final result = BatchDownloadResult(
        total: totalCount.value,
        queued: queuedCount.value,
        failed: failedCount.value,
        skipped: skippedCount.value,
        failures: List.from(failures),
      );

      onComplete?.call(result);
      return result;
    } finally {
      isProcessing.value = false;
      currentProcessingTitle.value = '';
      _cancelToken = null;
    }
  }

  /// 取消批量下载
  void cancelBatchDownload() {
    _cancelToken?.cancel(slang.t.download.batchDownload.userCancelled);
  }

  /// 下载单个视频
  Future<void> _downloadSingleVideo(
    Video video,
    String quality,
    String? categoryId,
  ) async {
    // 1. 获取视频详情（检查是否私人视频）
    Video? videoInfo;
    try {
      final response = await _apiService.get(
        '/video/${video.id}',
        cancelToken: _cancelToken,
      );
      videoInfo = Video.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 403) {
        final data = e.response?.data;
        if (data != null && data['message'] == 'errors.privateVideo') {
          throw PrivateVideoException();
        }
      }
      rethrow;
    }

    if (videoInfo.fileUrl == null) {
      throw Exception(slang.t.download.batchDownload.failedToGetVideoInfo);
    }

    // 2. 检查重复任务（视频：检查持久化数据库，使用 id + 清晰度）
    final duplicateCheck = await _downloadService.checkVideoTaskDuplicate(
      video.id,
      quality,
    );

    if (duplicateCheck.hasSameVideoSameQuality) {
      throw DuplicateTaskException();
    }

    // 3. 获取视频源
    final sources = await _videoService.getVideoSourcesBy(videoInfo.fileUrl);
    if (sources.isEmpty) {
      throw Exception(slang.t.download.batchDownload.failedToGetVideoSource);
    }

    // 4. 查找目标清晰度，如果不存在则选择最佳可用清晰度
    VideoSource? targetSource = sources.firstWhereOrNull(
      (s) => s.name?.toLowerCase() == quality.toLowerCase(),
    );
    targetSource ??= _selectBestAvailableQuality(sources, quality);

    if (targetSource == null || targetSource.download == null) {
      throw Exception(slang.t.download.batchDownload.reasonNoSource);
    }

    // ⛔ 查重要按**实际要下的那一档**再查一次。上面第 2 步查的是用户选的清晰度；
    // 这条视频没有那一档、降到了别的档时，降到的那一档可能早就下过——不再查的话
    // 会一路走到写库才被拒，被记成「其他错误」而不是「已存在」。
    final actualQuality = targetSource.name ?? quality;
    if (actualQuality.toLowerCase() != quality.toLowerCase()) {
      final actualCheck = await _downloadService.checkVideoTaskDuplicate(
        video.id,
        actualQuality,
      );
      if (actualCheck.hasSameVideoSameQuality) {
        throw DuplicateTaskException();
      }
    }
    _throwIfCancelled();

    // 5. 获取保存路径（批量下载专用，不弹对话框）
    final savePath = await _downloadPathService.getVideoDownloadPathForBatch(
      video: videoInfo,
      quality: targetSource.name ?? quality,
      downloadUrl: targetSource.download!,
    );

    if (savePath == null) {
      // 抛异常交由外层统一计数；不能在这里手动 skippedCount++ 后 return，
      // 否则外层 try 正常返回又会 queuedCount++，同一条被重复计数。
      throw NoSavePathException();
    }

    // 6. 创建下载任务
    final videoExtData = VideoDownloadExtData(
      id: videoInfo.id,
      title: videoInfo.title,
      thumbnail: videoInfo.thumbnailUrl,
      authorName: videoInfo.user?.name,
      authorUsername: videoInfo.user?.username,
      authorAvatar: videoInfo.user?.avatar?.avatarUrl,
      duration: videoInfo.file?.duration,
      quality: targetSource.name,
    );

    final task = DownloadTask(
      url: targetSource.download!,
      savePath: savePath,
      fileName: '${videoInfo.title ?? 'video'}_${targetSource.name}.mp4',
      supportsRange: true,
      extData: DownloadTaskExtData(
        type: DownloadTaskExtDataType.video,
        data: videoExtData.toJson(),
      ),
      mediaType: 'video',
      mediaId: videoInfo.id,
      quality: targetSource.name,
    );
    task.categoryId = categoryId;

    await _addTask(task);
    LogUtils.d('批量下载：添加任务成功 - ${videoInfo.title}', 'BatchDownloadService');
  }

  /// 选择最佳可用清晰度
  VideoSource? _selectBestAvailableQuality(
    List<VideoSource> sources,
    String preferredQuality,
  ) {
    // 清晰度从高到低。preview 是站点给的最低档，必须在表里：不在的话选了它
    // 却没有这一档时，会掉到下面「从最高档挑」那条路上去。
    const priorityList = ['source', '1080', '720', '540', '360', 'preview'];

    VideoSource? sourceAt(int index) {
      final source = sources.firstWhereOrNull(
        (s) => s.name?.toLowerCase() == priorityList[index],
      );
      return (source != null && source.download != null) ? source : null;
    }

    // 找到首选清晰度在优先级列表中的位置
    final preferredIndex = priorityList.indexOf(
      preferredQuality.toLowerCase(),
    );

    if (preferredIndex != -1) {
      // 先往低找（选低档的人要的是省空间），低的都没有再往高找**最近**的一档。
      // ⛔ 此前低档找不到就从最高档重新挑：选 360 而没有 360 时，下回来的是
      // 最大的 Source。
      for (int i = preferredIndex; i < priorityList.length; i++) {
        final source = sourceAt(i);
        if (source != null) return source;
      }
      for (int i = preferredIndex - 1; i >= 0; i--) {
        final source = sourceAt(i);
        if (source != null) return source;
      }
    } else {
      // 认不出的清晰度名：从最高档开始挑
      for (int i = 0; i < priorityList.length; i++) {
        final source = sourceAt(i);
        if (source != null) return source;
      }
    }

    // 最后返回第一个有下载链接的源
    return sources.firstWhereOrNull((s) => s.download != null);
  }

  /// 批量下载图库入口
  /// [galleries] 要下载的图库列表
  /// [onProgress] 进度回调
  /// [onComplete] 完成回调
  Future<BatchDownloadResult> batchDownloadGalleries({
    required List<ImageModel> galleries,
    String? categoryId,
    Function(int current, int total, String title)? onProgress,
    Function(BatchDownloadResult result)? onComplete,
  }) async {
    if (isProcessing.value) {
      throw Exception(
        slang.t.download.batchDownload.downloadTaskAlreadyRunning,
      );
    }

    _cancelToken = CancelToken();
    isProcessing.value = true;
    totalCount.value = galleries.length;
    processedCount.value = 0;
    queuedCount.value = 0;
    failedCount.value = 0;
    skippedCount.value = 0;
    failures.clear();

    try {
      for (int i = 0; i < galleries.length; i++) {
        // 检查是否取消
        if (_cancelToken?.isCancelled ?? false) {
          LogUtils.i('批量下载已取消', 'BatchDownloadService');
          break;
        }

        final gallery = galleries[i];
        currentProcessingTitle.value = gallery.title;
        onProgress?.call(processedCount.value, galleries.length, gallery.title);

        try {
          await _downloadSingleGallery(gallery, categoryId);
          queuedCount.value++;
        } on PrivateVideoException {
          skippedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: gallery.id,
              title: gallery.title,
              reason: BatchDownloadFailureReason.privateVideo,
            ),
          );
        } on DuplicateTaskException {
          skippedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: gallery.id,
              title: gallery.title,
              reason: BatchDownloadFailureReason.alreadyExists,
            ),
          );
        } catch (e) {
          // 用户取消打断的这一条不算失败。
          if (_cancelToken?.isCancelled ?? false) {
            LogUtils.i('批量下载已取消', 'BatchDownloadService');
            break;
          }
          failedCount.value++;
          failures.add(
            BatchDownloadFailure(
              videoId: gallery.id,
              title: gallery.title,
              reason: BatchDownloadFailureReason.other,
              message: e.toString(),
            ),
          );
          LogUtils.e(
            '批量下载单个图库失败: ${gallery.id}',
            tag: 'BatchDownloadService',
            error: e,
          );
        }

        // 更新已完成数量（成功 + 失败 + 跳过）
        processedCount.value =
            queuedCount.value + failedCount.value + skippedCount.value;
      }

      final result = BatchDownloadResult(
        total: totalCount.value,
        queued: queuedCount.value,
        failed: failedCount.value,
        skipped: skippedCount.value,
        failures: List.from(failures),
      );

      onComplete?.call(result);
      return result;
    } finally {
      isProcessing.value = false;
      currentProcessingTitle.value = '';
      _cancelToken = null;
    }
  }

  /// 下载单个图库
  Future<void> _downloadSingleGallery(
    ImageModel gallery,
    String? categoryId,
  ) async {
    // 1. 获取图库详情
    final result = await _galleryService.fetchGalleryDetail(gallery.id);
    if (!result.isSuccess || result.data == null) {
      throw Exception(slang.t.download.batchDownload.failedToGetGalleryInfo);
    }

    final galleryInfo = result.data!;

    // 2. 检查图库是否有图片
    if (galleryInfo.files.isEmpty) {
      throw Exception(slang.t.download.batchDownload.galleryNoImages);
    }

    // 3. 检查重复任务（图库：检查持久化数据库）
    final hasExistingTask = await _downloadService.hasAnyGalleryDownloadTask(
      gallery.id,
    );
    if (hasExistingTask) {
      throw DuplicateTaskException();
    }

    // 4. 获取保存路径（批量从不弹框：桌面「每次询问」模式也全量按模板落盘）
    final savePath = await _downloadPathService.getGalleryDownloadPathForBatch(
      gallery: galleryInfo,
    );

    if (savePath == null) {
      throw Exception(slang.t.download.batchDownload.failedToGetSavePath);
    }

    // 4. 准备图片列表和预览图
    final imageList = <String, String>{};
    for (var file in galleryInfo.files) {
      imageList[file.id] = file.getOriginalImageUrl();
    }

    // 预览图存**静图海报**地址：图库里混着的视频，大图档给的就是这张静图，而
    // `getLargeImageUrl()` 对视频会回落到原文件（13MB webm），拿去当封面画不出来。
    final previewUrls = galleryInfo.files
        .take(3)
        .map((f) => f.getPosterUrl())
        .toList();

    // 6. 创建下载任务
    final galleryExtData = GalleryDownloadExtData(
      id: galleryInfo.id,
      title: galleryInfo.title,
      previewUrls: previewUrls,
      authorName: galleryInfo.user?.name,
      authorUsername: galleryInfo.user?.username,
      authorAvatar: galleryInfo.user?.avatar?.avatarUrl,
      totalImages: galleryInfo.files.length,
      imageList: imageList,
      localPaths: {},
    );

    final task = DownloadTask(
      url: galleryInfo.files.first.getOriginalImageUrl(), // 使用第一张图片的原图URL
      downloadedBytes: 0, // 已下载图片数量
      totalBytes: galleryInfo.files.length, // 总图片数量
      savePath: savePath,
      fileName: '${galleryInfo.title}_${galleryInfo.id}',
      extData: DownloadTaskExtData(
        type: DownloadTaskExtDataType.gallery,
        data: galleryExtData.toJson(),
      ),
      mediaType: 'gallery',
      mediaId: galleryInfo.id,
    );
    task.categoryId = categoryId;

    _throwIfCancelled();
    await _addTask(task);
    LogUtils.d('批量下载：添加图库任务成功 - ${galleryInfo.title}', 'BatchDownloadService');
  }

  void _throwIfCancelled() {
    if (_cancelToken?.isCancelled ?? false) throw const _BatchCancelled();
  }

  /// 入队。不让下载服务逐条弹提示（批量有自己的结果汇总），并把「已存在」
  /// 归到跳过那一类。
  Future<void> _addTask(DownloadTask task) async {
    try {
      await _downloadService.addTask(task, silent: true);
    } on DuplicateDownloadTaskException catch (e) {
      if (e.type == DownloadTaskConflictType.media) {
        throw DuplicateTaskException();
      }
      rethrow;
    }
  }

  /// 重置状态
  void reset() {
    totalCount.value = 0;
    processedCount.value = 0;
    queuedCount.value = 0;
    failedCount.value = 0;
    skippedCount.value = 0;
    isProcessing.value = false;
    currentProcessingTitle.value = '';
    failures.clear();
  }
}

/// 用户取消时用来打断当前这一条的内部信号；外层循环见到已取消就直接收工。
class _BatchCancelled implements Exception {
  const _BatchCancelled();
}
