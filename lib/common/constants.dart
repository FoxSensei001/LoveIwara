// ignore_for_file: constant_identifier_names

import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/models/sort.model.dart';
import 'package:i_iwara/i18n/strings.g.dart';

class CommonConstants {
  CommonConstants._internal();

  // 应用版本（semver 部分，不含 build 号）
  //
  // ⛔ 版本号在这个仓库里有三份真相：pubspec.yaml 的 `version:`、这里、以及
  //    update_logs.yaml 的 currentVersion，全靠手改。漏改这里的后果是**静默**的
  //    ——更新检测拿的就是它，要么永远提示有更新，要么永远不提示。
  //    test/app/services/version_metadata_test.dart 是挡住这件事的闸门。
  static const String VERSION = '0.6.1';

  /// 构建号，对应 pubspec.yaml `version: x.y.z+N` 里的 `N`。
  ///
  /// 存在的理由：同一个 semver 重新打包（热修）只有 build 号变。少了它，
  /// `0.5.1+3 → 0.5.1+4` 这种发布**在更新检测里是隐形的**。
  /// 参与比较的规则见 [AppVersion]（lib/utils/app_version.dart）。
  static const int BUILD_NUMBER = 5;

  /// 完整版本号 `x.y.z+N`，只用于版本比较；展示给用户的仍然是 [VERSION]。
  static const String FULL_VERSION = '$VERSION+$BUILD_NUMBER';

  /// 打这个包的提交（完整 SHA）与 CI run id，由 CI 用 `--dart-define` 注入
  /// （.github/workflows/build.yml 的 BUILD_DEFINES）；本地构建为空串。
  ///
  /// 存在的理由：同一个 [FULL_VERSION] 会有很多次 CI 包，报障日志里只有版本号时
  /// 分不清用户装的是哪一个——2026-10-29 一份闪退日志就因此误判了用户的构建。
  static const String BUILD_COMMIT = String.fromEnvironment('BUILD_COMMIT');
  static const String BUILD_RUN_ID = String.fromEnvironment('BUILD_RUN_ID');

  /// 一眼可读的构建标识，如 `456b9564 · run 40538694493`；本地构建为 `local`。
  static String get buildTag {
    if (BUILD_COMMIT.isEmpty) return 'local';
    final commit = BUILD_COMMIT.length > 8
        ? BUILD_COMMIT.substring(0, 8)
        : BUILD_COMMIT;
    return BUILD_RUN_ID.isEmpty ? commit : '$commit · run $BUILD_RUN_ID';
  }

  // 应用名称
  static String? applicationName = 'i_iwara';

  // 应用昵称
  static String applicationNickname = 'Love Iwara';
  // 应用包名
  static String packageName = 'm.c.g.a.i_iwara';

  // 原生文件处理 MethodChannel 名（须与 MainActivity.kt 的 FILE_HANDLER_CHANNEL 一致）
  static const String fileHandlerChannelName =
      'com.example.i_iwara/file_handler';

  // Android MediaStore 查询与变更通知 MethodChannel。
  static const String androidMediaStoreChannelName =
      'com.example.i_iwara/media_store';

  static String webName = 'iwara';

  // 应用图标路径
  static String launcherIconPath = 'assets/icon/launcher_icon_v2.png';

  // 网站基础URL
  static const String iwaraBaseUrl = 'https://www.iwara.tv';

  /// 我们给创作者做的浏览器插件（下载与安装页）
  static const String iwaraEnhancedUrl =
      'https://foxsensei001.github.io/iwara-enhanced/';

  // 网站domain
  static const String iwaraDomain = 'iwara.tv';

  // 站点 host（用于 `x-site` Header）
  static const String iwaraSiteHost = 'www.iwara.tv';

  // AI 站基础URL
  static const String iwaraAiBaseUrl = 'https://www.iwara.ai';

  // AI 站 domain
  static const String iwaraAiDomain = 'iwara.ai';

  // AI 站 host（用于 `x-site` Header）
  static const String iwaraAiSiteHost = 'www.iwara.ai';

  // 新闻站基础URL
  static const String iwaraNewsBaseUrl = 'https://news.iwara.tv';

  static const String iwaraNewsHost = 'news.iwara.tv';

  // api基础URL
  static const String iwaraApiBaseUrl = 'https://apiq.iwara.tv';

  // 图片资源基础URL
  static const String iwaraImageBaseUrl = 'https://i.iwara.tv';

  /// 文件资源基础 URL。
  ///
  /// 与 [iwaraImageBaseUrl] 是同一套存储（同一个 id/name 取回来的字节一模一样），
  /// 区别只在 WAF：`i.iwara.tv` 对**路径以视频扩展名结尾**的请求一律回 Cloudflare
  /// 的「Just a moment...」挑战页，理由与实测数据写在 `MediaFile.baseUrl` 上。
  static const String iwaraFileBaseUrl = 'https://files.iwara.tv';

  // Iwara 标签本地化映射 —— 打包内的兜底资源（离线可用）
  static const String iwaraTagsLocalizationAsset =
      'assets/data/iwara_tags.min.json';

  // Iwara 标签本地化映射 —— jsDelivr CDN（指向本仓库 tool/data 下的快照，便于热更新词库）
  static const String iwaraTagsLocalizationCdnUrl =
      'https://cdn.jsdelivr.net/gh/FoxSensei001/LoveIwara@master/tool/data/iwara_tags/iwara_tags.min.json';

  // Oreno3d 元数据（原作/角色/标签）本地化映射 —— 打包内兜底资源（离线可用）
  static const String oreno3dTagsLocalizationAsset =
      'assets/data/oreno3d_tags.min.json';

  // Oreno3d 元数据本地化映射 —— jsDelivr CDN（指向本仓库 tool/data 下的快照，便于热更新词库）
  static const String oreno3dTagsLocalizationCdnUrl =
      'https://cdn.jsdelivr.net/gh/FoxSensei001/LoveIwara@master/tool/data/oreno3d_tags/oreno3d_tags.min.json';

  // AI 供应商与模型目录 —— 打包内兜底资源（离线可用）
  // 生成脚本与出处见 tool/data/ai_catalog/（上游是 Cherry Studio 的 provider-registry，MIT）
  static const String aiCatalogAsset = 'assets/data/ai_catalog.min.json';

  // AI 目录 —— jsDelivr CDN。⭐ 走它之后「某家换了地址」「出了新模型」推到 master
  // 就到位，不用发版；与上面两份词库共用 TagDictionaryFetcher 那套拉取/缓存。
  static const String aiCatalogCdnUrl =
      'https://cdn.jsdelivr.net/gh/FoxSensei001/LoveIwara@master/tool/data/ai_catalog/ai_catalog.min.json';

  // 是否设置过亮度
  static bool isSetBrightness = false;

  // 默认用户头像URL
  static const String defaultAvatarUrl =
      '$iwaraBaseUrl/images/default-avatar.jpg';

  // 默认用户背景URL
  static const String defaultProfileHeaderUrl =
      '$iwaraBaseUrl/images/default-background.jpg';

  static List<Sort> mediaSorts = [
    Sort(
      id: SortId.trending,
      label: t.common.trending,
      icon: const Icon(Icons.trending_up),
    ),
    Sort(
      id: SortId.date,
      label: t.common.latest,
      icon: const Icon(Icons.new_releases),
    ),
    Sort(
      id: SortId.popularity,
      label: t.common.popular,
      icon: const Icon(Icons.star),
    ),
    Sort(
      id: SortId.likes,
      label: t.common.likesCount,
      icon: const Icon(Icons.thumb_up),
    ),
    Sort(
      id: SortId.views,
      label: t.common.viewsCount,
      icon: const Icon(Icons.remove_red_eye),
    ),
  ];

  static const List<Sort> translationSorts = [
    // 中文
    Sort(id: SortId.zhCN, label: '简体中文', extData: 'zh-CN'),
    Sort(id: SortId.zhTW, label: '繁體中文', extData: 'zh-TW'),

    // 英语
    Sort(id: SortId.enUS, label: 'English', extData: 'en-US'),

    // 东亚语言
    Sort(id: SortId.ja, label: '日本語', extData: 'ja'),
    Sort(id: SortId.ko, label: '한국어', extData: 'ko'),
    Sort(id: SortId.vi, label: 'Tiếng Việt', extData: 'vi'),

    // 东南亚语言
    Sort(id: SortId.th, label: 'ภาษาไทย', extData: 'th'),
    Sort(id: SortId.id, label: 'Bahasa Indonesia', extData: 'id'),
    Sort(id: SortId.ms, label: 'Bahasa Melayu', extData: 'ms'),

    // 欧洲语言
    Sort(id: SortId.fr, label: 'Français', extData: 'fr'),
    Sort(id: SortId.de, label: 'Deutsch', extData: 'de'),
    Sort(id: SortId.es, label: 'Español', extData: 'es'),
    Sort(id: SortId.it, label: 'Italiano', extData: 'it'),
    Sort(id: SortId.pt, label: 'Português', extData: 'pt'),
    Sort(id: SortId.ru, label: 'Русский', extData: 'ru'),
  ];

  /// 语言代码 -> 标准语言名称（英文名 + 本地自称），供 AI 翻译提示词使用。
  ///
  /// 直接把 `zh-CN`、`ja` 这种简写丢给模型，模型有时会拿不准要译成什么；
  /// 这里给出明确、规范的语言名称以消除歧义。
  static const Map<String, String> translationLanguageNames = {
    'zh-CN': 'Simplified Chinese (简体中文)',
    'zh-TW': 'Traditional Chinese (繁體中文)',
    'en-US': 'English',
    'ja': 'Japanese (日本語)',
    'ko': 'Korean (한국어)',
    'vi': 'Vietnamese (Tiếng Việt)',
    'th': 'Thai (ภาษาไทย)',
    'id': 'Indonesian (Bahasa Indonesia)',
    'ms': 'Malay (Bahasa Melayu)',
    'fr': 'French (Français)',
    'de': 'German (Deutsch)',
    'es': 'Spanish (Español)',
    'it': 'Italian (Italiano)',
    'pt': 'Portuguese (Português)',
    'ru': 'Russian (Русский)',
  };

  /// 取语言代码对应的标准名称；未知代码回退为代码本身。
  static String translationLanguageName(String code) =>
      translationLanguageNames[code] ?? code;

  static String defaultThumbnailUrl =
      '$iwaraBaseUrl/images/default-thumbnail.jpg';

  /// ============================== 功能开关Start ==============================
  // 开启震动
  static bool enableVibration = true;
  // 是否启用R18内容
  static bool enableR18 = true;

  // 是否记录历史记录
  static bool enableHistory = true;

  // 是否在论坛页展示“全站公告”区域（apiq `/page/sitewide-announcement`）
  // TODO 临时开关
  static const bool enableForumSitewideAnnouncement = true;

  // 视频播放器边缘手势阈值(像素)
  // 用于检测从屏幕边缘开始的滑动手势,避免与系统手势冲突
  static const double videoPlayerEdgeGestureThreshold = 50.0;

  static String defaultPlaylistThumbnailUrl =
      '$iwaraBaseUrl/images/default-thumbnail.jpg';

  static int themeMode = 0; // 0: system(动态主题), 1: light, 2: dark
  static bool useDynamicColor = true; // 使用动态颜色
  static bool usePresetColor = true; // 使用预设颜色
  static int currentPresetIndex = 0; // 预设颜色索引
  static String currentCustomHex = ''; // 自定义颜色
  static List<String> customThemeColors = []; // 自定义颜色列表

  static ColorScheme? dynamicLightColorScheme;
  static ColorScheme? dynamicDarkColorScheme;

  // 是否启用分页模式
  static bool isPaginated = false;

  // 用户头像原图
  static String avatarOriginalUrl(String id, String name) =>
      '$iwaraImageBaseUrl/image/original/$id/$name';

  // 用户头像URL
  static String avatarUrl(String id, String name) =>
      '$iwaraImageBaseUrl/image/avatar/$id/$name.jpg';

  /// ============================== 功能开关End ==============================

  // 获取用户背景URL
  static String userProfileHeaderUrl(String? headerId) {
    if (headerId == null) {
      return defaultProfileHeaderUrl;
    }
    return '$iwaraImageBaseUrl/image/profileHeader/$headerId/$headerId.jpg';
  }
}

class KeyConstants {
  // Auth Token
  static const String authToken = 'auth_token';

  // Access Token
  static const String accessToken = 'access_token';

  static const String cfClearance = 'cfClearance';

  static const String userAgent = 'userAgent';

  // 账号绑定的用户资料缓存（与 token 同属安全存储，登出时一并清理）
  static const String cachedUserData = 'cached_user_data';
  static const String cachedUserDataTimestamp = 'cached_user_data_timestamp';
  static const String cachedUserDataSubject = 'cached_user_data_subject';

  // 会话作废代次（登出墓碑）：登出/过期时递增并持久化；保存 token 时盖上当前代次。
  // 启动加载 token 时校验代次，使「删除失败而残留的旧 token」无法复活(HIGH#3)。
  static const String authRevocationCounter = 'auth_revocation_counter';
  static const String authTokenStamp = 'auth_token_stamp';
}

class ApiConstants {
  // 规则
  static String rules = '/rules';

  // 用户
  static String user = '/user';

  // 用户消息 count
  static String userCounts = '/user/counts';

  // 用户消息全部已读
  static String userNotificationAllRead = '/notifications/all/read';

  // 查找用户
  static String autocompleteUsers = '/autocomplete/users';

  // 用户WithId
  static String userWithId(String userId) => '/user/$userId';

  // 视频列表
  static String videos() => '/videos';

  // 图片
  static String images() => '/images';

  // 作者详情
  static String profilePrefix() => '/profile';

  // 图库详情
  static String galleryDetail() => '/image';

  // 视频详情
  static String videoDetail() => '/video';

  // 用户详情
  static String userProfile(String userName) => '/profile/$userName';

  // 用户粉丝
  static String userFollowers(String userId) => '/user/$userId/followers';

  // 用户关注
  static String userFollowing(String userId) => '/user/$userId/following';

  // 朋友申请状态
  static String userRelationshipStatus(String userId) =>
      '/user/$userId/friends/status';

  // 加或取消朋友
  static String userAddOrRemoveFriend(String userId) => '/user/$userId/friends';

  // 关注或取消关注
  static String userFollowOrUnfollow(String userId) =>
      '/user/$userId/followers';

  // 评论 [params]: [type, id]
  static String comments(String type, String id) => '/$type/$id/comments';

  // 标签
  static String tags() => '/tags';

  // 图片详情
  static String imageDetail(String imageModelId) => '/image/$imageModelId';

  // 相关视频
  static String relatedVideos(String id) => '/video/$id/related';

  // 相关图片
  static String relatedImages(String mediaId) => '/image/$mediaId/related';

  // 视频点赞
  static String videoLikes(String videoId) => '/video/$videoId/likes';

  // 图片点赞
  static String imageLikes(String imageId) => '/image/$imageId/likes';

  // 轻量视频
  static String lightVideo(String videoId) => '/light/video/$videoId';

  // 轻量图库
  static String lightForum(String forumId) => '/light/forum/$forumId';

  // 轻量图片
  static String lightImage(String imageId) => '/light/image/$imageId';

  // 轻量用户
  static String lightProfile(String userId) => '/light/profile/$userId';

  // 轻量播放列表
  static String lightPlaylist(String playlistId) =>
      '/light/playlist/$playlistId';

  // 搜索
  static String search() => '/search';

  // 最爱视频
  static String favoriteVideos() => '/favorites/videos';

  // 最爱图库
  static String favoriteImages() => '/favorites/images';

  // 设为最爱图片
  static String likeImage(String mediaId) => '/image/$mediaId/like';

  // 设为最爱视频
  static String likeVideo(String mediaId) => '/video/$mediaId/like';

  // 用户朋友
  static String userFriends(String userId) => '/user/$userId/friends';

  // 用户请求
  static String userFriendsRequests(String userId) =>
      '/user/$userId/friends/requests';

  // 评论
  static String comment(String id) => '/comment/$id';

  // 帖子列表
  static String posts() => '/posts';

  // 帖子详情
  static String post(String id) => '/post/$id';

  // 用户发帖子冷却时间
  static String userPostCooldown() => '/user/post/cooldown';

  // 投票详情（未登录可读；登录后多一个本人所投选项的 `vote`）
  static String poll(String id) => '/poll/$id';

  // 投票（成功 201、返回体为空）
  static String pollVote(String pollId, int optionId) =>
      '/poll/$pollId/vote/$optionId';

  // 论坛帖子冷却时间
  static String forumThreadCooldown() => '/user/forumThread/cooldown';

  // 论坛总表
  static String forum() => '/forum';

  // 论坛帖子
  static String forumThread(String forumCategoryId) =>
      '/forum/$forumCategoryId';

  // 论坛帖子回复
  static String forumThreadReply(String threadId) => '/forum/$threadId/reply';

  // 论坛帖子列表
  static String forumThreadsWithCategoryId(String categoryId) =>
      '/forum/$categoryId';

  // 论坛帖子列表
  static String forumThreads() => '/forum/threads';

  // 论坛帖子回复
  static String forumPosts(String postId) => '/forum/post/$postId';

  // 论坛帖子详情
  static String forumThreadDetail(String categoryId, String threadId) =>
      '/forum/$categoryId/$threadId';

  // 用户通知
  static String userNotifications(String userId) =>
      '/user/$userId/notifications';

  // 标记消息已读
  static String userNotificationWithId(String notificationId) =>
      '/notifications/$notificationId/read';

  // 用户会话列表
  static String userConversations(String userId) =>
      '/user/$userId/conversations';

  // 会话消息
  static String conversationMessages(String conversationId) =>
      '/conversation/$conversationId/messages';

  // 消息
  static String messageWithId(String messageId) => '/message/$messageId';

  // 视频详情
  static String video(String videoId) => '/video/$videoId';

  // 规则
  static String lightRule(String ruleId) => '/light/rule/$ruleId';
}

// API 消息枚举
enum ApiMessage {
  // 注册相关
  registerEmailInstructionsSent('register.emailInstructionsSent'),

  // 其他消息可以在这里添加
  unknown('unknown');

  const ApiMessage(this.value);
  final String value;

  static ApiMessage fromString(String value) {
    return ApiMessage.values.firstWhere(
      (message) => message.value == value,
      orElse: () => ApiMessage.unknown,
    );
  }
}

// 视频接口的排序方式
enum SortId {
  trending,
  date,
  popularity,
  likes,
  views,
  // 中文
  zhCN,
  zhTW,
  zhHK,
  // 英语变体
  enUS,
  enGB,
  // 东亚语言
  ja,
  ko,
  vi,
  // 东南亚语言
  th,
  id,
  ms,
  // 欧洲语言
  fr,
  de,
  es,
  it,
  pt,
  ru,
  // 本机文件列表专用 tab 身份，不会发送给线上接口。
  localAdded,
  localPlayed,
  localName,
  localDuration,
  localSize,
  localFolder,
  localCount,
}
