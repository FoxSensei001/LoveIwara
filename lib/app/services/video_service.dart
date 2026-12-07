import 'package:dio/dio.dart' show CancelToken, DioException;
import 'package:get/get.dart';
import 'package:i_iwara/app/models/api_result.model.dart';
import 'package:i_iwara/app/models/api_request_access.model.dart';
import 'package:i_iwara/app/models/page_data.model.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/models/iwara_site.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/models/favorite/favorite_item.model.dart';
import 'package:i_iwara/app/services/favorite_service.dart';
import 'package:i_iwara/app/services/media_state_overrides.dart';
import 'package:i_iwara/app/models/video_source.model.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:i_iwara/utils/common_utils.dart';

import '../../common/constants.dart';
import 'api_service.dart';
import 'x_version_salt_service.dart';

class VideoService extends GetxService {
  final ApiService _apiService = Get.find<ApiService>();

  static VideoService get to => Get.find<VideoService>();

  /// 根据提供的查询参数获取视频列表。
  ///
  /// 此方法向 `/videos` 端点发送带有给定查询参数的 GET 请求，并返回包含视频列表的 `ApiResult`。
  ///
  /// [params] 一个用于过滤视频的查询参数映射。
  /// - `sort` 排序方式。
  /// - `tags` 标签。
  /// - `date` 日期。
  /// - `rating` 内容评级。 general, ecchi
  /// - `user` 用户ID。
  /// - `exclude` 排除的视频ID。
  /// - `subscribed` 是否订阅。
  /// [page] 当前页码。
  /// [limit] 每页数据量。
  ///
  /// 返回一个包含 `Video` 对象列表、消息和状态码的 `ApiResult`。
  Future<ApiResult<PageData<Video>>> fetchVideosByParams({
    Map<String, dynamic> params = const {},
    int page = 0,
    int limit = 20,
    String? url,
    ApiRequestAccess? requestAccess,
    CancelToken? cancelToken,
  }) async {
    try {
      // [HACK_IMPLEMENT] 如果params里有的值为空字符串，则去掉key
      // 我靠，iwara站的搜索居然连空字符串都用于搜索了，哎
      params = Map<String, dynamic>.from(params)
        ..removeWhere((key, value) => value == '');
      final effectiveAccess =
          requestAccess ??
          (params['subscribed'] == true
              ? ApiRequestAccess.authRequired
              : ApiRequestAccess.optionalAuthShortWait);
      url ??= ApiConstants.videos();
      final response = await _apiService.get(
        url,
        queryParameters: {...params, 'page': page, 'limit': limit},
        requestAccess: effectiveAccess,
        cancelToken: cancelToken,
      );

      final List<Video> results = (response.data['results'] as List)
          .map((video) => Video.fromJson(video))
          .toList();

      final pageDataMap = response.data as Map<String, dynamic>;
      final int safePage = (pageDataMap['page'] as num?)?.toInt() ?? page;
      final int safeLimit = (pageDataMap['limit'] as num?)?.toInt() ?? limit;
      final int safeCount = (pageDataMap['count'] as num?)?.toInt() ?? 0;

      final PageData<Video> pageData = PageData(
        page: safePage,
        limit: safeLimit,
        count: safeCount,
        results: results,
      );

      return ApiResult.success(data: pageData);
    } catch (e) {
      LogUtils.e('获取视频列表失败', tag: 'VideoService', error: e);
      // 使用CommonUtils.parseExceptionMessage来获取具体的错误信息
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 根据视频ID获取相关视频列表。
  Future<ApiResult<PageData<Video>>> fetchRelatedVideosByVideoId(
    String mediaId, {
    int page = 0,
    int limit = 20,
  }) async {
    try {
      return await fetchVideosByParams(
        page: page,
        limit: limit,
        url: ApiConstants.relatedVideos(mediaId),
      );
    } catch (e) {
      LogUtils.e('获取相关视频列表失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 作者的适配
  Future<ApiResult<PageData<Video>>> fetchAuthorVideos(
    String userId, {
    required String excludeVideoId,
    int page = 0,
    int limit = 6,
  }) async {
    try {
      return await fetchVideosByParams(
        params: {'user': userId, 'exclude': excludeVideoId},
        page: page,
        limit: limit,
      );
    } catch (e) {
      LogUtils.e('获取作者视频列表失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 获取给这个视频点赞的用户列表
  Future<ApiResult<PageData<User>>> fetchLikeVideoUsers(
    String videoId, {
    int page = 0,
    int limit = 6,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.videoLikes(videoId),
        queryParameters: {'page': page, 'limit': limit},
      );

      final List<User> results = (response.data['results'] as List)
          .map((userJson) => User.fromJson(userJson['user']))
          .toList();

      final pageDataMap = response.data as Map<String, dynamic>;
      final int safePage = (pageDataMap['page'] as num?)?.toInt() ?? page;
      final int safeLimit = (pageDataMap['limit'] as num?)?.toInt() ?? limit;
      final int safeCount = (pageDataMap['count'] as num?)?.toInt() ?? 0;

      final PageData<User> pageData = PageData(
        page: safePage,
        limit: safeLimit,
        count: safeCount,
        results: results,
      );

      return ApiResult.success(data: pageData);
    } catch (e) {
      LogUtils.e('获取视频点赞用户列表失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 获取最爱
  Future<ApiResult<PageData<Video>>> fetchFavoriteVideos({
    int page = 0,
    int limit = 20,
    CancelToken? cancelToken,
    bool rethrowErrors = false,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.favoriteVideos(),
        queryParameters: {'page': page, 'limit': limit},
        cancelToken: cancelToken,
      );

      final List<Video> results = (response.data['results'] as List)
          .map((item) => Video.fromJson(item['video']))
          .toList();

      final pageDataMap = response.data as Map<String, dynamic>;
      final int safePage = (pageDataMap['page'] as num?)?.toInt() ?? page;
      final int safeLimit = (pageDataMap['limit'] as num?)?.toInt() ?? limit;
      final int safeCount = (pageDataMap['count'] as num?)?.toInt() ?? 0;

      final PageData<Video> pageData = PageData(
        page: safePage,
        limit: safeLimit,
        count: safeCount,
        results: results,
      );

      return ApiResult.success(data: pageData);
    } catch (e) {
      if (rethrowErrors || (e is DioException && CancelToken.isCancel(e))) {
        rethrow;
      }
      LogUtils.e('获取最爱视频列表失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 取消最爱
  Future<ApiResult<void>> cancelFavoriteVideo(String mediaId) async {
    try {
      await _apiService.delete(ApiConstants.likeVideo(mediaId));
      _syncFavoriteLike(mediaId, false);
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('取消最爱视频失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 设为最爱
  Future<ApiResult<void>> setFavoriteVideo(String mediaId) async {
    try {
      await _apiService.post(ApiConstants.likeVideo(mediaId));
      _syncFavoriteLike(mediaId, true);
      return ApiResult.success();
    } catch (e) {
      LogUtils.e('设为最爱视频失败', tag: 'VideoService', error: e);
      final errorMessage = CommonUtils.parseExceptionMessage(e);
      return ApiResult.fail(errorMessage, exception: e);
    }
  }

  /// 点赞视频
  Future<ApiResult<void>> likeVideo(String mediaId) async {
    await _apiService.post(ApiConstants.likeVideo(mediaId));
    _syncFavoriteLike(mediaId, true);
    return ApiResult.success();
  }

  /// 取消点赞视频
  Future<ApiResult<void>> unlikeVideo(String mediaId) async {
    await _apiService.delete(ApiConstants.likeVideo(mediaId));
    _syncFavoriteLike(mediaId, false);
    return ApiResult.success();
  }

  /// 全应用的视频点赞（含「我的最爱」页的设为 / 取消最爱，同一个接口）都经过这里，本地收藏的快照和全局覆盖表在这一处跟上。
  void _syncFavoriteLike(String mediaId, bool liked) {
    // 列表卡片、浏览历史按它显示（见 MediaStateOverrides）。
    MediaStateOverrides.instance.setLiked(MediaStateKind.video, mediaId, liked);
    if (!Get.isRegistered<FavoriteService>()) return;
    FavoriteService.to.syncLikeState(
      type: FavoriteItemType.video,
      itemId: mediaId,
      liked: liked,
    );
  }

  /// 获取视频详情
  Future<Video?> getVideoInfoByVideoId(String? videoId) async {
    if (videoId == null) {
      return null;
    }
    try {
      // 双态公开读：登录带 token 拿 liked 等增强，刷新中短等后匿名拿公开内容(#6)。
      final response = await _apiService.get(
        ApiConstants.video(videoId),
        requestAccess: ApiRequestAccess.optionalAuthShortWait,
      );
      return Video.fromJson(response.data);
    } catch (e) {
      LogUtils.e('获取视频详情失败', tag: 'VideoService', error: e);
      return null;
    }
  }

  /// [site] 非空时这一次请求钉在那个站上（不改全局站点模式），给跨站资源的就地重试用。
  Future<ApiResult<Video>> fetchVideoInfoResult(
    String? videoId, {
    IwaraSite? site,
  }) async {
    if (videoId == null || videoId.trim().isEmpty) {
      return ApiResult.fail('videoId is empty');
    }

    try {
      final response = await _apiService.get(
        ApiConstants.video(videoId.trim()),
        requestAccess: ApiRequestAccess.optionalAuthShortWait,
        site: site,
      );
      return ApiResult.success(data: Video.fromJson(response.data));
    } catch (e) {
      LogUtils.e('获取视频详情失败', tag: 'VideoService', error: e);
      return ApiResult.fail(CommonUtils.parseExceptionMessage(e), exception: e);
    }
  }

  /// 获取视频源，失败时带回原因。
  ///
  /// 与 [getVideoSourcesBy] 的分工：那个把任何失败都压成空列表，调用方无从分辨
  /// 「视频被删了」和「网断了」；下载重试要据此决定是显示真实死因还是继续重试，
  /// 所以需要这一份保留异常的版本。
  ///
  /// [keepFirstOnRetryFailure] / [checkSiteTimeout] 见
  /// [XVersionSaltService.requestVideoSources]：默认是下载刷新要的「保留异常、
  /// 不限时」；播放路径（如 Quest 沉浸态换片）要传播放器那一套。
  Future<ApiResult<List<VideoSource>>> fetchVideoSourcesResult(
    String? fileUrl, {
    IwaraSite? site,
    bool keepFirstOnRetryFailure = false,
    Duration? checkSiteTimeout,
  }) async {
    if (fileUrl == null || fileUrl.trim().isEmpty) {
      return ApiResult.fail('fileUrl is empty');
    }
    try {
      // 默认不开 keepFirstOnRetryFailure：重签失败要作为异常带回去，否则下载
      // 刷新会把「网断了」当成「这档清晰度没了」。
      final response = await XVersionSaltService.instance.requestVideoSources(
        fileUrl,
        (headers) => _apiService.get(
          fileUrl,
          headers: headers,
          // 视频源清单：公开资源，避免登录刷新窗口阻塞播放(#6)。
          requestAccess: ApiRequestAccess.optionalAuthShortWait,
          site: site,
        ),
        keepFirstOnRetryFailure: keepFirstOnRetryFailure,
        checkSiteTimeout: checkSiteTimeout,
      );
      return ApiResult.success(
        data: (response.data as List)
            .map((item) => VideoSource.fromJson(item))
            .toList(),
      );
    } catch (e) {
      LogUtils.e('获取视频源失败', tag: 'VideoService', error: e);
      return ApiResult.fail(CommonUtils.parseExceptionMessage(e), exception: e);
    }
  }

  /// 获取视频源
  Future<List<VideoSource>> getVideoSourcesBy(
    String? fileUrl, {
    IwaraSite? site,
    bool keepFirstOnRetryFailure = false,
    Duration? checkSiteTimeout,
  }) async {
    final result = await fetchVideoSourcesResult(
      fileUrl,
      site: site,
      keepFirstOnRetryFailure: keepFirstOnRetryFailure,
      checkSiteTimeout: checkSiteTimeout,
    );
    return result.isSuccess ? (result.data ?? []) : [];
  }

  Future<String?> getVideoDownloadUrlByIdAndQuality(
    String id,
    String quality,
  ) async {
    if (id.isEmpty) {
      return null;
    }
    try {
      Video? videoInfo = await getVideoInfoByVideoId(id);
      if (videoInfo == null) {
        return null;
      }
      List<VideoSource> sources = await getVideoSourcesBy(videoInfo.fileUrl);
      VideoSource? source = sources.firstWhereOrNull(
        (source) => source.name == quality,
      );
      if (source == null) {
        return null;
      }
      return source.download;
    } catch (e) {
      LogUtils.e('获取视频下载链接失败', tag: 'VideoService', error: e);
      return null;
    }
  }
}
