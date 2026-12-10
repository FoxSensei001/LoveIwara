// ignore_for_file: constant_identifier_names

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:i_iwara/app/models/sort.model.dart';
import 'package:i_iwara/app/models/glass_appearance_settings.dart';
import 'package:i_iwara/common/constants.dart';
import 'package:i_iwara/common/gallery_image_quality.dart';
import 'package:i_iwara/db/database_service.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:sqlite3/common.dart';
import 'dart:convert';
import 'dart:ui' as ui;

class ConfigService extends GetxService {
  static const screenshotChannel = MethodChannel('i_iwara/screenshot');

  // 修改初始化方式
  final settings = <ConfigKey, Rx<dynamic>>{};

  late final CommonDatabase _db;

  /// 最近任务缩略图是否已由系统层面遮住（安卓 13+ 的
  /// `setRecentsScreenshotEnabled(false)`，或隐私模式开着时的 `FLAG_SECURE`）。
  ///
  /// 为真时安卓上的后台遮罩就不必抢在 `inactive` 挂出来——`inactive` 在安卓上
  /// 并不等于离开前台：下拉通知栏、小窗/分屏失焦、画中画都会触发，抢在那里挂
  /// 遮罩就是 #123「什么都看不了」。见 `my_app.dart` 的 didChangeAppLifecycleState。
  bool get recentsThumbnailProtectedNatively =>
      _recentsHiddenNatively ||
      (GetPlatform.isAndroid &&
          settings[ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE]!.value == true);
  bool _recentsHiddenNatively = false;

  /// 隐私模式或应用锁任一开着，就让系统别给最近任务拍真实画面。
  Future<void> _syncRecentsPrivacy() async {
    if (!GetPlatform.isAndroid) return;
    final protect =
        settings[ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE]!.value == true ||
        settings[ConfigKey.APP_LOCK_ENABLED]!.value == true;
    try {
      final handled = await screenshotChannel.invokeMethod<bool>(
        'setRecentsPrivacy',
        {'enabled': protect},
      );
      _recentsHiddenNatively = protect && handled == true;
    } catch (e) {
      _recentsHiddenNatively = false;
      LogUtils.w('同步最近任务缩略图隐私失败: $e', 'ConfigService');
    }
  }

  final Rx<Sort> _currentTranslationSort =
      CommonConstants.translationSorts.first.obs;
  Sort get currentTranslationSort => _currentTranslationSort.value;
  String get currentTranslationLanguage => currentTranslationSort.extData;

  // 新增目标语言相关字段
  late final Rx<Sort> _currentTargetLanguageSort; // 当前翻译目标语言
  Sort get currentTargetLanguageSort => _currentTargetLanguageSort.value;
  String get currentTargetLanguage => currentTargetLanguageSort.extData;

  Future<ConfigService> init() async {
    // 初始化 settings Map
    for (final key in ConfigKey.values) {
      settings[key] = Rx<dynamic>(key.defaultValue);
    }

    _db = DatabaseService().database;
    await _loadSettings();

    // 检查隐私模式（仅在安卓下执行）
    if (settings[ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE]!.value == true &&
        GetPlatform.isAndroid) {
      await screenshotChannel.invokeMethod('preventScreenshot');
    }
    await _syncRecentsPrivacy();

    // 初始化翻译语言
    String savedLanguage = settings[ConfigKey.DEFAULT_LANGUAGE_KEY]!.value;
    _currentTranslationSort.value = CommonConstants.translationSorts.firstWhere(
      (sort) => sort.extData == savedLanguage,
      orElse: () => CommonConstants.translationSorts.first,
    );

    // 如果 _currentTranslationSort 的 extData 和 savedLanguage 不一致，则更新 savedLanguage
    if (_currentTranslationSort.value.extData != savedLanguage) {
      savedLanguage = _currentTranslationSort.value.extData;
      await saveSetting(ConfigKey.DEFAULT_LANGUAGE_KEY, savedLanguage);
    }

    // 初始化目标翻译语言（处理方式与源语言相同）
    String savedTargetLanguage =
        settings[ConfigKey.USER_TARGET_LANGUAGE_KEY]!.value;
    _currentTargetLanguageSort = Rx<Sort>(
      CommonConstants.translationSorts.firstWhere(
        (sort) => sort.extData == savedTargetLanguage,
        orElse: () => CommonConstants.translationSorts.firstWhere(
          (sort) =>
              sort.extData == ConfigKey.USER_TARGET_LANGUAGE_KEY.defaultValue,
        ),
      ),
    );

    // 同步目标语言设置到数据库（如果不一致）
    if (_currentTargetLanguageSort.value.extData != savedTargetLanguage) {
      savedTargetLanguage = _currentTargetLanguageSort.value.extData;
      await saveSetting(
        ConfigKey.USER_TARGET_LANGUAGE_KEY,
        savedTargetLanguage,
      );
    }

    // 初始化其他配置
    CommonConstants.themeMode = settings[ConfigKey.THEME_MODE_KEY]!.value;
    CommonConstants.useDynamicColor =
        settings[ConfigKey.USE_DYNAMIC_COLOR_KEY]!.value;
    CommonConstants.customThemeColors = List<String>.from(
      settings[ConfigKey.CUSTOM_THEME_COLORS_KEY]!.value,
    );
    CommonConstants.usePresetColor =
        settings[ConfigKey.USE_PRESET_COLOR_KEY]!.value;
    CommonConstants.currentPresetIndex =
        settings[ConfigKey.CURRENT_PRESET_INDEX_KEY]!.value;
    CommonConstants.currentCustomHex =
        settings[ConfigKey.CURRENT_CUSTOM_HEX_KEY]!.value;
    // ⛔ 是 AUTO_RECORD_HISTORY_KEY，不是 RECORD_AND_RESTORE_VIDEO_PROGRESS：
    // 读错键时关掉「播放进度」会连带让浏览历史停记（见迁移 v47）。
    CommonConstants.enableHistory =
        settings[ConfigKey.AUTO_RECORD_HISTORY_KEY]!.value;
    CommonConstants.enableVibration =
        settings[ConfigKey.ENABLE_VIBRATION]!.value;
    CommonConstants.isPaginated =
        settings[ConfigKey.DEFAULT_PAGINATION_MODE]!.value;

    return this;
  }

  // 从数据库加载配置，若不存在则写入默认值
  //
  // **每个键各自隔离**：单条记录解析失败只回退该键的默认值并留下日志，
  // 既不会静默清空（用户的自定义配置整批消失却毫无线索），也不会连累其它键。
  // 之前这里有两个不同的坑，成因相同：
  // - Map 分支 `catch (e) { parsedValue = defaultVal; }` **不打日志**，
  //   于是「全部自定义快捷键忽然没了」这类故障没有任何可追查的痕迹；
  // - List 分支的 `jsonDecode` **根本没有 try**，一条脏数据会把异常抛出
  //   `_loadSettings`，而 `init()` 没有兜底 —— 整份配置就此加载失败。
  Future<void> _loadSettings() async {
    // 整张表一次读完。原来是每个键各发一条 SELECT（一百七十多条），而这段跑在
    // runApp 之前，白屏期里每一条都是纯延迟。表里不在枚举里的行（旧版本留下的
    // 键）只是不去看它，和逐键查时一样。
    final stored = <String, Object?>{
      for (final row in _db.select('SELECT key, value FROM app_config'))
        if (row['key'] case final String name) name: row['value'],
    };
    for (final key in ConfigKey.values) {
      if (!stored.containsKey(key.key)) {
        await saveSetting(key, key.defaultValue);
        settings[key]!.value = key.defaultValue;
        continue;
      }
      final storedValue = stored[key.key] as String;
      settings[key]!.value = _parseStoredSettingOrDefault(key, storedValue);
    }
  }

  /// 解析一条已存储的配置值；失败时记录日志并回退默认值。
  dynamic _parseStoredSettingOrDefault(ConfigKey key, String storedValue) {
    try {
      return parseStoredSetting(key.defaultValue, storedValue);
    } catch (e) {
      // 静默回退是此前最难查的一类故障：配置消失且无迹可寻。宁可日志吵一点。
      LogUtils.e(
        '配置项 ${key.key} 解析失败，已回退默认值；原始值: '
        '${_previewForLog(storedValue)}',
        tag: 'ConfigService',
        error: e,
      );
      return key.defaultValue;
    }
  }

  /// 日志里只留一小段原始值：配置里可能有 token 之类的敏感内容，也可能极长。
  static String _previewForLog(String raw) =>
      raw.length <= 120 ? raw : '${raw.substring(0, 120)}…(${raw.length} 字符)';

  /// 把数据库里的字符串按默认值的类型还原为配置值。
  ///
  /// 纯函数，不读写任何状态，便于直接对「脏数据怎么办」写测试。
  /// 解析不出来时**抛异常**而不是自行回退，好让调用方决定如何记录与降级。
  @visibleForTesting
  static dynamic parseStoredSetting(dynamic defaultVal, String storedValue) {
    if (defaultVal is bool) {
      return storedValue.toLowerCase() == 'true';
    }
    if (defaultVal is int) {
      return int.tryParse(storedValue) ?? defaultVal;
    }
    if (defaultVal is double) {
      return double.tryParse(storedValue) ?? defaultVal;
    }
    if (defaultVal is List) {
      final decoded = jsonDecode(storedValue);
      // 类型不符也算损坏：让调用方走统一的「记日志 + 回退」通道。
      if (decoded is! List) {
        throw FormatException('期望 List，实际是 ${decoded.runtimeType}');
      }
      return decoded;
    }
    if (defaultVal is Map) {
      final decoded = jsonDecode(storedValue);
      if (decoded is! Map) {
        throw FormatException('期望 Map，实际是 ${decoded.runtimeType}');
      }
      // 根据默认值的类型进行类型转换
      if (defaultVal is Map<String, int>) {
        return Map<String, int>.from(
          decoded.map(
            (key, value) => MapEntry(
              key.toString(),
              value is int ? value : int.tryParse(value.toString()) ?? 0,
            ),
          ),
        );
      }
      if (defaultVal is Map<String, String>) {
        return Map<String, String>.from(
          decoded.map(
            (key, value) => MapEntry(key.toString(), value.toString()),
          ),
        );
      }
      return Map<String, dynamic>.from(decoded);
    }
    return storedValue;
  }

  Future<void> saveSetting(ConfigKey key, dynamic value) async {
    String valueStr;
    if (value is List || value is Map) {
      valueStr = jsonEncode(value);
    } else {
      valueStr = value.toString();
    }
    _db.execute(
      '''
      INSERT OR REPLACE INTO app_config (key, value)
      VALUES (?, ?)
    ''',
      [key.key, valueStr],
    );
  }

  // 通过 setSetting 同步更新内存和数据库，同时处理隐私模式变更
  Future<void> setSetting(
    ConfigKey key,
    dynamic value, {
    bool save = true,
  }) async {
    settings[key]!.value = value;
    // 镜像只在这一处同步，所有写入口（设置页、首启引导）都不必各自记着改它。
    // 放在落库之前：落库抛异常时开关显示的值与实际行为仍一致。
    if (key == ConfigKey.AUTO_RECORD_HISTORY_KEY) {
      CommonConstants.enableHistory = value as bool;
    }
    if (save) {
      await saveSetting(key, value);
    }
    if (GetPlatform.isAndroid &&
        key == ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE) {
      if (value == true) {
        await screenshotChannel.invokeMethod('preventScreenshot');
      } else {
        await screenshotChannel.invokeMethod('allowScreenshot');
      }
    }
    if (key == ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE ||
        key == ConfigKey.APP_LOCK_ENABLED) {
      await _syncRecentsPrivacy();
    }

    // 处理翻译方式互斥逻辑
    if (value == true) {
      if (key == ConfigKey.USE_AI_TRANSLATION) {
        // 启用AI翻译时，禁用DeepLX翻译
        if (settings[ConfigKey.USE_DEEPLX_TRANSLATION]!.value == true) {
          settings[ConfigKey.USE_DEEPLX_TRANSLATION]!.value = false;
          if (save) {
            await saveSetting(ConfigKey.USE_DEEPLX_TRANSLATION, false);
          }
        }
      } else if (key == ConfigKey.USE_DEEPLX_TRANSLATION) {
        // 启用DeepLX翻译时，禁用AI翻译
        if (settings[ConfigKey.USE_AI_TRANSLATION]!.value == true) {
          settings[ConfigKey.USE_AI_TRANSLATION]!.value = false;
          if (save) {
            await saveSetting(ConfigKey.USE_AI_TRANSLATION, false);
          }
        }
      }
    }
  }

  dynamic operator [](ConfigKey key) => settings[key]!.value;
  void operator []=(ConfigKey key, dynamic value) {
    setSetting(key, value, save: true);
  }

  void updateApplicationLocale(String localeStr) {
    setSetting(ConfigKey.APPLICATION_LOCALE, localeStr);
  }

  void updateTranslationLanguage(Sort sort) {
    _currentTranslationSort.value = sort;
    setSetting(ConfigKey.DEFAULT_LANGUAGE_KEY, sort.extData);
  }

  // 新增目标语言更新方法
  void updateTargetLanguage(Sort sort) {
    _currentTargetLanguageSort.value = sort;
    setSetting(ConfigKey.USER_TARGET_LANGUAGE_KEY, sort.extData);
  }

  // 更新内存中的设置值，不立即保存到数据库
  void updateSetting(ConfigKey key, dynamic value) {
    settings[key]!.value = value;
  }

  // 将指定键的设置保存到持久化存储
  Future<void> saveSettingToStorage(ConfigKey key, dynamic value) async {
    await saveSetting(key, value);
  }
}

enum ConfigKey {
  AUTO_PLAY_KEY,
  DEFAULT_BRIGHTNESS_KEY,
  LONG_PRESS_PLAYBACK_SPEED_KEY,
  DEFAULT_PLAYBACK_SPEED_KEY, // 默认播放倍速（新视频自动应用）
  REMEMBER_PLAYBACK_SPEED_KEY, // 是否记住在播放器中调整的倍速作为默认倍速
  DEFAULT_SCREEN_FIT_MODE_KEY, // 新播放器默认使用的画面尺寸模式
  REMEMBER_SCREEN_FIT_MODE_KEY, // 是否让新播放器沿用当前画面尺寸模式
  VR_GYRO_CONTROL_KEY, // VR 全景环视时用陀螺仪转视角（仅有陀螺仪的手机/平板）
  VR_GYRO_PROMPT_SHOWN_KEY, // 第一次进 VR 全景时是否已问过要不要开陀螺仪
  // ⛔ 这里曾经有一枚 XR_AUTO_ENTER_IMMERSIVE_KEY（「打开视频自动交给空间播放器」）。
  // 它是半残的：Quest 上详情页的播放器区域被整只换成封面（video_detail_page_v2 的
  // `_immersiveAvailable` 判据里没有它），关掉它并不会退回 2D 播放器，只会让片源开了
  // 却无人接管——一张不动的封面。视频在头显上只有空间播放器一条路，所以这枚开关
  // 连同它的配置项一起删了，别再加回来。
  XR_GALLERY_AUTO_ENTER_KEY, // Quest 上点开图库里的图片自动进空间画廊（默认开）
  SEEK_PREVIEW_SIZE_KEY, // 进度条预览窗口（Seek Preview）的尺寸档位
  AUTO_ENTER_FULLSCREEN_MODE_KEY, // 自动进入全屏的时机（见 AutoFullscreenMode，默认关）
  AUTO_ENTER_FULLSCREEN_KIND_KEY, // 自动进入哪种全屏（见 AutoFullscreenKind，仅桌面端有区别）
  AUTO_ENTER_PIP_ON_LEAVE_KEY, // 安卓：在视频详情页（含全屏）播放时回桌面自动进小窗（默认关）
  FAST_FORWARD_SECONDS_KEY,
  REWIND_SECONDS_KEY,
  DEFAULT_QUALITY_KEY,
  GALLERY_VIEWER_DEFAULT_IMAGE_QUALITY,
  REPEAT_KEY,

  /// 在当前视频池内续播：一条播完自动播池里的下一条。
  /// 开启后 [REPEAT_KEY]（播放结束重播）不再生效——两者是互斥的收尾方式。
  CONTINUE_IN_QUEUE_KEY,

  /// 稍后再看的排序（'recentlyAdded' | 'earliestAdded'）。
  /// 列表页与播放器抽屉共享同一份——两处显示同一批内容却排序不同会很怪。
  WATCH_LATER_SORT_KEY,

  /// 「本机文件」上次停在哪个栏目（下标，见 `local_home_page.dart` 的 `_tabFolders`
  /// 那组常量）。用户要的是"下次进来还是我上次看的那一栏"。
  ///
  /// ⛔ 读的时候必须夹进 `[0, _tabCount)`：栏目数量改过、或者库里被写脏，
  /// `TabController(initialIndex:)` 越界会当场断言崩在首帧。
  LOCAL_MEDIA_LAST_TAB_KEY,

  /// 「本机文件」各栏目的排序（`Map<String, String>`，键是栏目 id，
  /// 值是 `<字段名>:<asc|desc>`）。四个卡片墙栏目各记各的。
  LOCAL_MEDIA_TAB_SORTS_KEY,

  /// 目录浏览页的排序（[LocalMediaSort] 的 name）。它是**跨目录共享**的一档：
  /// 用户设了"按大小"就是宣布自己此刻在找大文件，进下一层还得再设一遍很荒谬。
  LOCAL_MEDIA_BROWSE_SORT_KEY,

  /// 「显示隐藏的文件夹」。用户在 ⋮ 菜单里切，跨重启记住（用户 2026-09-16 选的
  /// 这一档，另一档是"每次重开自动关掉"）。
  ///
  /// ⛔ 它只影响**目录树里看不看得见**，不影响「所有视频」那几面聚合墙——隐藏的
  /// 口径就是"目录树 + 扫描"两件事，别在别处偷偷扩大它。
  LOCAL_MEDIA_SHOW_HIDDEN_FOLDERS_KEY,

  /// 「文件目录」顶上那条「建议添加的文件夹」被用户关掉了。
  LOCAL_MEDIA_SUGGESTIONS_DISMISSED_KEY,

  /// 头显上已经替用户自动接入过一次「设备视频」。只接一次：用户之后移除了它，
  /// 就是不想要，不能每次进页面又塞回来。
  LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY,
  VIDEO_LEFT_AND_RIGHT_CONTROL_AREA_RATIO,
  BRIGHTNESS_KEY,
  KEEP_LAST_BRIGHTNESS_KEY,
  VOLUME_KEY,
  KEEP_LAST_VOLUME_KEY,
  USE_PROXY,
  PROXY_URL,
  RENDER_VERTICAL_VIDEO_IN_VERTICAL_SCREEN,
  ACTIVE_BACKGROUND_PRIVACY_MODE,
  APP_LOCK_ENABLED,
  APP_LOCK_TIMEOUT_SECONDS,
  APP_LOCK_AFTER_SCREEN_OFF,
  APP_LOCK_BIOMETRICS_ENABLED,
  APP_LOCK_FAILED_ATTEMPTS,
  APP_LOCK_BLOCKED_UNTIL_MS,
  DEFAULT_LANGUAGE_KEY,
  APP_SITE_MODE, // 应用站点模式：main / ai
  USER_TARGET_LANGUAGE_KEY,
  THEATER_MODE_KEY,
  REMOTE_REPO_RELEASE_URL,
  REMOTE_REPO_URL,
  SETTINGS_SELECTED_INDEX_KEY,
  REMOTE_REPO_UPDATE_LOGS_YAML_URL,
  IGNORED_VERSION,
  LAST_CHECK_UPDATE_TIME,
  AUTO_CHECK_UPDATE,
  RULES_AGREEMENT_KEY,
  AUTO_RECORD_HISTORY_KEY,
  AUTO_DELETE_HISTORY_ENABLED, // 是否启用「自动清理超期历史记录」（默认关）
  AUTO_DELETE_HISTORY_DAYS, // 历史记录保留天数，超过则在启动时清理
  SHOW_UNPROCESSED_MARKDOWN_TEXT_KEY,
  DISABLE_FORUM_REPLY_QUOTE_KEY,
  THEME_MODE_KEY,
  USE_DYNAMIC_COLOR_KEY,
  USE_PRESET_COLOR_KEY,
  CURRENT_PRESET_INDEX_KEY,
  CURRENT_CUSTOM_HEX_KEY,
  CUSTOM_THEME_COLORS_KEY,
  ENABLE_LIQUID_GLASS_KEY, // 界面材质：true=真液态玻璃（模糊/折射），false=Material
  LIQUID_GLASS_SETTINGS_KEY, // 玻璃画质和材质参数
  GLASS_MATERIAL_INTRO_SHOWN, // 玻璃质感的一次性提醒是否已经露过面（引导页问过也算）
  RECORD_AND_RESTORE_VIDEO_PROGRESS,
  USE_AI_TRANSLATION,
  AI_TRANSLATION_BASE_URL,
  AI_TRANSLATION_MODEL,
  AI_TRANSLATION_API_KEY,
  AI_TRANSLATION_MAX_TOKENS,
  AI_TRANSLATION_TEMPERATURE,
  REMEMBER_ME_KEY,
  AI_TRANSLATION_SUPPORTS_STREAMING,
  // 现代 AI 适配相关配置
  AI_TRANSLATION_PROVIDER, // 服务商：openai / anthropic / google
  AI_TRANSLATION_REASONING_MODEL, // 是否为推理模型(o1/o3、DeepSeek-R1、QwQ 等)
  AI_TRANSLATION_SEND_TEMPERATURE, // 是否下发 temperature 参数
  AI_TRANSLATION_SHOW_REASONING, // 是否展示推理模型的思考过程
  // AI 用量：`{用途: {calls, promptTokens, responseTokens, failures}}` 的 JSON。
  // AI 不再只服务翻译之后，用户得看得见钱花在哪儿。
  AI_USAGE_STATS_KEY,
  // DeepLX 翻译相关配置
  USE_DEEPLX_TRANSLATION,
  DEEPLX_BASE_URL,
  DEEPLX_API_KEY,
  DEEPLX_ENDPOINT_TYPE, // Free, Pro, Official
  DEEPLX_DL_SESSION, // Pro 模式需要的 dl_session
  RECENT_EMOJIS_KEY, // 最近用过的表情（JSON 字符串数组）
  ENABLE_SIGNATURE_KEY, // 是否启用小尾巴
  SIGNATURE_CONTENT_KEY, // 小尾巴内容（可以带 {变量}，发送那一刻求值）
  SIGNATURE_CUSTOM_SOURCES_KEY, // 小尾巴的自定义数据源列表（JSON）
  SIGNATURE_VALUE_CACHE_KEY, // 小尾巴网络变量上一次成功取到的值（JSON）
  SIGNATURE_AUTO_TRANSLATE_KEY, // 小尾巴取回的话是否自动翻译成界面语言
  SIGNATURE_AI_SETTINGS_KEY, // AI 一言的设置（写什么 + 格式开关，JSON）
  ENABLE_VIBRATION, // 是否开启震动
  SHOW_VIDEO_PROGRESS_BOTTOM_BAR_WHEN_TOOLBAR_HIDDEN, // 是否在工具栏隐藏时显示进度条
  SHOW_FULLSCREEN_UP_NEXT_HINT, // 是否显示播放器右缘那枚「接着看」把手（**不限全屏**；它是视频池抽屉的唯一入口）
  SHOW_FOLLOW_TIP_COUNT, // 告诉用户关注功能的次数，默认两次
  DEFAULT_KEEP_VIDEO_TOOLBAR_VISABLE, // 默认是否保持刚进入视频页时工具栏常驻
  AUTO_PLAY_VIDEO_ON_FIRST_ENTER, // 首次进入视频详情页时自动播放
  DEFAULT_PAGINATION_MODE, // 默认分页模式
  WINDOW_WIDTH, // 窗口宽度
  WINDOW_HEIGHT, // 窗口高度
  WINDOW_X, // 窗口X坐标
  WINDOW_Y, // 窗口Y坐标
  APPLICATION_LOCALE, // 应用语言
  // 播放器手势控制开关
  ENABLE_LEFT_DOUBLE_TAP_REWIND, // 左侧双击后退
  ENABLE_RIGHT_DOUBLE_TAP_FAST_FORWARD, // 右侧双击快进
  ENABLE_DOUBLE_TAP_PAUSE, // 双击暂停
  ENABLE_LEFT_VERTICAL_SWIPE_BRIGHTNESS, // 左侧上下滑动调整亮度
  ENABLE_RIGHT_VERTICAL_SWIPE_VOLUME, // 右侧上下滑动调整音量
  ENABLE_LONG_PRESS_FAST_FORWARD, // 长按快进
  ENABLE_MOUSE_HOVER_SHOW_TOOLBAR, // 鼠标悬浮显示工具栏
  ENABLE_HORIZONTAL_DRAG_SEEK, // 横向滑动调整进度
  ENABLE_VIDEO_GESTURE_ZOOM, // 双指/Ctrl+滚轮缩放与拖动画面
  SHOW_CENTER_PLAY_PAUSE_BUTTON, // 是否显示屏幕中央的播放/暂停按钮
  // 下载设置
  CUSTOM_DOWNLOAD_PATH, // 自定义下载路径
  ENABLE_CUSTOM_DOWNLOAD_PATH, // 启用自定义下载路径
  // 桌面端「每次询问保存位置」（默认关 = 存进 下载/LoveIwara）。只在桌面且没开
  // 自定义路径时生效，见 DownloadPathService.asksEveryTime。
  DOWNLOAD_ASK_EVERY_TIME,
  DOWNLOAD_LOCATION_NOTICE_SHOWN, // 桌面端首次下载时「文件存到了哪」的一次性提示是否已出过
  DOWNLOAD_OUTSIDE_QUIET_PENDING, // 迁移 v48 写的一次性标记：从「每次询问」切过来的老安装，待对默认目录记「不搬」
  DOWNLOADS_OUTSIDE_DISMISSED_DIR, // 「旧目录里还有 N 项」对哪个目标目录已选过不搬
  DOWNLOAD_STRUCTURE_NOTICE_DISMISSED, // 「可按作者自动归档」一次性提示卡是否已消失（选中任意预设即消失）
  VIDEO_FILENAME_TEMPLATE, // 视频保存结构与命名模板（允许 / 分隔的 1~4 段）
  GALLERY_FILENAME_TEMPLATE, // 图库文件夹命名模板（允许 / 分隔的 1~2 段）
  IMAGE_FILENAME_TEMPLATE, // 单张图片命名模板（允许 / 分隔的 1~4 段）
  // 音视频配置
  EXPAND_BUFFER, // 扩大缓冲区
  VIDEO_SYNC, // 视频同步
  HARDWARE_DECODING, // 硬解模式
  ENABLE_HARDWARE_ACCELERATION, // 启用硬件加速
  DEFAULT_EMOJI_SIZE, // 默认表情包大小
  COMMENT_SORT_ORDER, // 评论排序方式，true为倒序，false为正序
  // 布局相关配置
  LAYOUT_MODE, // 布局模式：auto(自动), manual(手动)
  MANUAL_COLUMNS_COUNT, // 手动设置的列数
  LAYOUT_BREAKPOINTS, // 布局断点配置
  // 导航相关配置
  NAVIGATION_ORDER, // 导航项排序
  NAVIGATION_HIDDEN, // 隐藏的导航项（目前仅「社区」可隐藏）
  COMMUNITY_LAST_DESTINATION, // 社区栏目上次停留的目的地（论坛 / 新闻的某个分类）
  // 全屏方向配置
  FULLSCREEN_ORIENTATION, // 进入全屏后的屏幕方向
  // 首次设置相关
  FIRST_TIME_SETUP_COMPLETED, // 首次设置是否已完成
  INSTALL_MARKER_ISSUED, // 本次安装是否已经写过「安装标记」文件（见 RestoredInstallGuard）
  VIDEO_GESTURE_GUIDE_SHOWN, // 视频手势指引页是否已展示（首次进入视频详情前显示一次）
  QUEST_GESTURE_GUIDE_SHOWN_V1, // Quest 视频 / 图库共用的新指引，不继承旧触屏指引记录
  // 桌面端「用其他应用打开」的外部播放器列表（JSON 数组字符串）。
  // PCVR 播放器（HereSphere / DeoVR / Whirligig 等）基本都不是系统默认关联程序，
  // 所以桌面端不能只靠「系统默认播放器」，得让用户自己指定可执行文件。
  EXTERNAL_PLAYERS_JSON,
  // Anime4K 预设配置
  ANIME4K_PRESET_ID, // 当前选中的 Anime4K 预设 ID，空字符串表示禁用
  // 色觉辅助滤镜配置
  COLOR_VISION_FILTER_ID, // 播放器色觉辅助滤镜 ID，空字符串表示关闭
  GALLERY_COLOR_VISION_FILTER_ID, // 图库色觉辅助滤镜 ID（与播放器独立），空字符串表示关闭
  // 教程指导相关配置
  SHOW_SUBSCRIPTION_TUTORIAL, // 是否显示订阅页面教程指导
  SHOW_FOLLOWING_MARK, // 媒体卡片上标记已关注的作者（issue #141）
  // 下载相关配置
  LAST_DOWNLOAD_QUALITY, // 上次下载的视频清晰度
  LAST_DOWNLOAD_CATEGORY_ID, // 上次下载选择的分类 ID（空字符串表示未分类）
  MAX_CONCURRENT_DOWNLOADS, // 最大同时下载任务数
  DOWNLOAD_NOTIFICATIONS_ENABLED, // 下载完成/失败通知（系统通知+应用内通知）总开关
  // 日志系统配置
  LOGGING_ENABLED, // 日志总开关
  LOG_PERSISTENCE_ENABLED, // 日志持久化开关
  LOG_MIN_LEVEL, // 日志最小级别
  LOG_MAX_FILE_MB, // 单日志文件大小上限（MB）
  LOG_MAX_ROTATED_FILES, // 日志轮转文件数量
  LOG_MAX_LOGS_PER_SECOND, // 每秒日志限流
  LOG_HANG_MAX_FILE_MB, // 卡顿日志文件大小上限（MB）
  LOG_HANG_MAX_ROTATED_FILES, // 卡顿日志轮转文件数量
  // 内容屏蔽（关键词/正则/用户ID），存为规则 JSON 列表
  CONTENT_BLOCK_RULES,
  // 播放器自定义快捷键（差量覆盖），存为 JSON：{actionId: ["chord", ...]}
  PLAYER_KEYBINDINGS,
  // 热门视频/图库的已保存快速筛选配置，存为 JSON：{segment: [config, ...]}
  POPULAR_SAVED_SEARCH_CONFIGS,
  // 搜索结果页的已保存搜索，存为 JSON：[savedSearch, ...]
  SEARCH_SAVED_QUERIES,
  // 搜索结果页「精确匹配」胶囊的开关（CJK 关键词自动补引号 + 跨语言补路）
  SEARCH_EXACT_MATCH,
  // 搜索时把认出的标签名换成标签筛选 / 日英中文名补搜（标签胶囊的开关）
  SEARCH_TAG_EXPANSION,
  // 已提醒过"处于网站默认标签黑名单"的用户名列表，存为 JSON：[username, ...]
  DEFAULT_BLACKLIST_REMINDER_SEEN_USERS,
  // 已提醒过"账号开着「隐藏敏感内容」"的用户名列表，存为 JSON：[username, ...]
  HIDE_SENSITIVE_REMINDER_SEEN_USERS,
  // AI 供应商多档案存储与用途绑定（P1 数据层）
  AI_PROVIDER_PROFILES,
  AI_PROVIDER_KEYS,
  AI_TASK_BINDINGS,
  // 从官网前端自动提取的视频源签名盐值记录（JSON：salt / script / builtin，
  // 空 Map＝用内置值），见 XVersionSaltService
  X_VERSION_SALT_CACHE,
  // 投屏「手动添加」记住的设备地址（IPv4 字符串列表，新的在前，最多 8 个），
  // 每次搜索都会顺带探测一遍，见 CastService
  CAST_MANUAL_HOSTS,
}

extension ConfigKeyExtension on ConfigKey {
  String get key {
    switch (this) {
      case ConfigKey.AUTO_PLAY_KEY:
        return 'auto_play';
      case ConfigKey.DEFAULT_BRIGHTNESS_KEY:
        return 'default_brightness';
      case ConfigKey.LONG_PRESS_PLAYBACK_SPEED_KEY:
        return 'long_press_playback_speed';
      case ConfigKey.DEFAULT_PLAYBACK_SPEED_KEY:
        return 'default_playback_speed';
      case ConfigKey.REMEMBER_PLAYBACK_SPEED_KEY:
        return 'remember_playback_speed';
      case ConfigKey.DEFAULT_SCREEN_FIT_MODE_KEY:
        return 'default_screen_fit_mode';
      case ConfigKey.REMEMBER_SCREEN_FIT_MODE_KEY:
        return 'remember_screen_fit_mode';
      case ConfigKey.VR_GYRO_CONTROL_KEY:
        return 'vr_gyro_control';
      case ConfigKey.VR_GYRO_PROMPT_SHOWN_KEY:
        return 'vr_gyro_prompt_shown';
      case ConfigKey.XR_GALLERY_AUTO_ENTER_KEY:
        return 'xr_gallery_auto_enter';
      case ConfigKey.SEEK_PREVIEW_SIZE_KEY:
        return 'seek_preview_size';
      case ConfigKey.AUTO_ENTER_FULLSCREEN_MODE_KEY:
        return 'auto_enter_fullscreen_mode';
      case ConfigKey.AUTO_ENTER_FULLSCREEN_KIND_KEY:
        return 'auto_enter_fullscreen_kind';
      case ConfigKey.AUTO_ENTER_PIP_ON_LEAVE_KEY:
        return 'auto_enter_pip_on_leave';
      case ConfigKey.FAST_FORWARD_SECONDS_KEY:
        return 'fast_forward_seconds';
      case ConfigKey.REWIND_SECONDS_KEY:
        return 'rewind_seconds';
      case ConfigKey.DEFAULT_QUALITY_KEY:
        return 'default_quality';
      case ConfigKey.GALLERY_VIEWER_DEFAULT_IMAGE_QUALITY:
        return 'gallery_viewer_default_image_quality';
      case ConfigKey.REPEAT_KEY:
        return 'repeat';
      case ConfigKey.CONTINUE_IN_QUEUE_KEY:
        return 'continue_in_queue';
      case ConfigKey.WATCH_LATER_SORT_KEY:
        return 'watch_later_sort';
      case ConfigKey.LOCAL_MEDIA_LAST_TAB_KEY:
        return 'local_media_last_tab';
      case ConfigKey.LOCAL_MEDIA_TAB_SORTS_KEY:
        return 'local_media_tab_sorts';
      case ConfigKey.LOCAL_MEDIA_BROWSE_SORT_KEY:
        return 'local_media_browse_sort';
      case ConfigKey.LOCAL_MEDIA_SHOW_HIDDEN_FOLDERS_KEY:
        return 'local_media_show_hidden_folders';
      case ConfigKey.LOCAL_MEDIA_SUGGESTIONS_DISMISSED_KEY:
        return 'local_media_suggestions_dismissed';
      case ConfigKey.LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY:
        return 'local_media_device_videos_auto_added';
      case ConfigKey.VIDEO_LEFT_AND_RIGHT_CONTROL_AREA_RATIO:
        return 'video_left_and_right_control_area_ratio';
      case ConfigKey.BRIGHTNESS_KEY:
        return 'brightness';
      case ConfigKey.KEEP_LAST_BRIGHTNESS_KEY:
        return 'keep_last_brightness';
      case ConfigKey.VOLUME_KEY:
        return 'volume';
      case ConfigKey.KEEP_LAST_VOLUME_KEY:
        return 'keep_last_volume';
      case ConfigKey.USE_PROXY:
        return 'use_proxy';
      case ConfigKey.PROXY_URL:
        return 'proxy_url';
      case ConfigKey.RENDER_VERTICAL_VIDEO_IN_VERTICAL_SCREEN:
        return 'render_vertical_video_in_vertical_screen';
      case ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE:
        return 'active_background_privacy_mode';
      case ConfigKey.APP_LOCK_ENABLED:
        return 'app_lock_enabled';
      case ConfigKey.APP_LOCK_TIMEOUT_SECONDS:
        return 'app_lock_timeout_seconds';
      case ConfigKey.APP_LOCK_AFTER_SCREEN_OFF:
        return 'app_lock_after_screen_off';
      case ConfigKey.APP_LOCK_BIOMETRICS_ENABLED:
        return 'app_lock_biometrics_enabled';
      case ConfigKey.APP_LOCK_FAILED_ATTEMPTS:
        return 'app_lock_failed_attempts';
      case ConfigKey.APP_LOCK_BLOCKED_UNTIL_MS:
        return 'app_lock_blocked_until_ms';
      case ConfigKey.DEFAULT_LANGUAGE_KEY:
        return 'default_language';
      case ConfigKey.APP_SITE_MODE:
        return 'app_site_mode';
      case ConfigKey.THEATER_MODE_KEY:
        return 'theater_mode';
      case ConfigKey.REMOTE_REPO_RELEASE_URL:
        return 'remote_repo_release_url';
      case ConfigKey.REMOTE_REPO_URL:
        return 'remote_repo_url';
      case ConfigKey.SETTINGS_SELECTED_INDEX_KEY:
        return 'settings_selected_index';
      case ConfigKey.REMOTE_REPO_UPDATE_LOGS_YAML_URL:
        return 'remote_repo_update_logs_yaml_url';
      case ConfigKey.IGNORED_VERSION:
        return 'ignored_version';
      case ConfigKey.LAST_CHECK_UPDATE_TIME:
        return 'last_check_update_time';
      case ConfigKey.AUTO_CHECK_UPDATE:
        return 'auto_check_update';
      case ConfigKey.RULES_AGREEMENT_KEY:
        return 'rules_agreement';
      case ConfigKey.AUTO_RECORD_HISTORY_KEY:
        return 'auto_record_history';
      case ConfigKey.AUTO_DELETE_HISTORY_ENABLED:
        return 'auto_delete_history_enabled';
      case ConfigKey.AUTO_DELETE_HISTORY_DAYS:
        return 'auto_delete_history_days';
      case ConfigKey.SHOW_UNPROCESSED_MARKDOWN_TEXT_KEY:
        return 'show_unprocessed_markdown_text';
      case ConfigKey.DISABLE_FORUM_REPLY_QUOTE_KEY:
        return 'disable_forum_reply_quote';
      case ConfigKey.THEME_MODE_KEY:
        return 'current_theme_mode';
      case ConfigKey.USE_DYNAMIC_COLOR_KEY:
        return 'use_dynamic_color';
      case ConfigKey.USE_PRESET_COLOR_KEY:
        return 'use_preset_color';
      case ConfigKey.CURRENT_PRESET_INDEX_KEY:
        return 'current_preset_index';
      case ConfigKey.CURRENT_CUSTOM_HEX_KEY:
        return 'current_custom_hex';
      case ConfigKey.CUSTOM_THEME_COLORS_KEY:
        return 'custom_theme_colors';
      case ConfigKey.ENABLE_LIQUID_GLASS_KEY:
        return 'enable_liquid_glass';
      case ConfigKey.LIQUID_GLASS_SETTINGS_KEY:
        return 'liquid_glass_settings';
      case ConfigKey.GLASS_MATERIAL_INTRO_SHOWN:
        return 'glass_material_intro_shown';
      case ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS:
        return 'record_and_restore_video_progress';
      case ConfigKey.USE_AI_TRANSLATION:
        return 'use_ai_translation';
      case ConfigKey.AI_TRANSLATION_BASE_URL:
        return 'ai_translation_base_url';
      case ConfigKey.AI_TRANSLATION_MODEL:
        return 'ai_translation_model';
      case ConfigKey.AI_TRANSLATION_API_KEY:
        return 'ai_translation_api_key';
      case ConfigKey.AI_TRANSLATION_MAX_TOKENS:
        return 'ai_translation_max_tokens';
      case ConfigKey.AI_TRANSLATION_TEMPERATURE:
        return 'ai_translation_temperature';
      case ConfigKey.REMEMBER_ME_KEY:
        return 'remember_me';
      case ConfigKey.AI_TRANSLATION_SUPPORTS_STREAMING:
        return 'ai_translation_supports_streaming';
      case ConfigKey.AI_TRANSLATION_PROVIDER:
        return 'ai_translation_provider';
      case ConfigKey.AI_TRANSLATION_REASONING_MODEL:
        return 'ai_translation_reasoning_model';
      case ConfigKey.AI_TRANSLATION_SEND_TEMPERATURE:
        return 'ai_translation_send_temperature';
      case ConfigKey.AI_TRANSLATION_SHOW_REASONING:
        return 'ai_translation_show_reasoning';
      case ConfigKey.AI_USAGE_STATS_KEY:
        return 'ai_usage_stats';
      case ConfigKey.USE_DEEPLX_TRANSLATION:
        return 'use_deeplx_translation';
      case ConfigKey.DEEPLX_BASE_URL:
        return 'deeplx_base_url';
      case ConfigKey.DEEPLX_API_KEY:
        return 'deeplx_api_key';
      case ConfigKey.DEEPLX_ENDPOINT_TYPE:
        return 'deeplx_endpoint_type';
      case ConfigKey.DEEPLX_DL_SESSION:
        return 'deeplx_dl_session';
      case ConfigKey.USER_TARGET_LANGUAGE_KEY:
        return 'user_target_language';
      case ConfigKey.RECENT_EMOJIS_KEY:
        return 'recent_emojis';
      case ConfigKey.ENABLE_SIGNATURE_KEY:
        return 'enable_signature';
      case ConfigKey.SIGNATURE_CONTENT_KEY:
        return 'signature_content';
      case ConfigKey.SIGNATURE_CUSTOM_SOURCES_KEY:
        return 'signature_custom_sources';
      case ConfigKey.SIGNATURE_VALUE_CACHE_KEY:
        return 'signature_value_cache';
      case ConfigKey.SIGNATURE_AUTO_TRANSLATE_KEY:
        return 'signature_auto_translate';
      case ConfigKey.SIGNATURE_AI_SETTINGS_KEY:
        return 'signature_ai_settings';
      case ConfigKey.ENABLE_VIBRATION:
        return 'enable_vibration';
      case ConfigKey.SHOW_VIDEO_PROGRESS_BOTTOM_BAR_WHEN_TOOLBAR_HIDDEN:
        return 'show_video_progress_bottom_bar_when_toolbar_hidden';
      case ConfigKey.SHOW_FULLSCREEN_UP_NEXT_HINT:
        return 'show_fullscreen_up_next_hint';
      case ConfigKey.SHOW_FOLLOW_TIP_COUNT:
        return 'show_follow_tip_count';
      case ConfigKey.DEFAULT_KEEP_VIDEO_TOOLBAR_VISABLE:
        return 'default_keep_video_toolbar_visable';
      case ConfigKey.AUTO_PLAY_VIDEO_ON_FIRST_ENTER:
        return 'auto_play_video_on_first_enter';
      case ConfigKey.DEFAULT_PAGINATION_MODE:
        return 'default_pagination_mode';
      case ConfigKey.WINDOW_WIDTH:
        return 'window_width';
      case ConfigKey.WINDOW_HEIGHT:
        return 'window_height';
      case ConfigKey.WINDOW_X:
        return 'window_x';
      case ConfigKey.WINDOW_Y:
        return 'window_y';
      case ConfigKey.APPLICATION_LOCALE:
        return 'application_locale';
      case ConfigKey.ENABLE_LEFT_DOUBLE_TAP_REWIND:
        return 'enable_left_double_tap_rewind';
      case ConfigKey.ENABLE_RIGHT_DOUBLE_TAP_FAST_FORWARD:
        return 'enable_right_double_tap_fast_forward';
      case ConfigKey.ENABLE_DOUBLE_TAP_PAUSE:
        return 'enable_double_tap_pause';
      case ConfigKey.ENABLE_LEFT_VERTICAL_SWIPE_BRIGHTNESS:
        return 'enable_left_vertical_swipe_brightness';
      case ConfigKey.ENABLE_RIGHT_VERTICAL_SWIPE_VOLUME:
        return 'enable_right_vertical_swipe_volume';
      case ConfigKey.ENABLE_LONG_PRESS_FAST_FORWARD:
        return 'enable_long_press_fast_forward';
      case ConfigKey.ENABLE_MOUSE_HOVER_SHOW_TOOLBAR:
        return 'enable_mouse_hover_show_toolbar';
      case ConfigKey.ENABLE_HORIZONTAL_DRAG_SEEK:
        return 'enable_horizontal_drag_seek';
      case ConfigKey.ENABLE_VIDEO_GESTURE_ZOOM:
        return 'enable_video_gesture_zoom';
      case ConfigKey.SHOW_CENTER_PLAY_PAUSE_BUTTON:
        return 'show_center_play_pause_button';
      case ConfigKey.CUSTOM_DOWNLOAD_PATH:
        return 'custom_download_path';
      case ConfigKey.ENABLE_CUSTOM_DOWNLOAD_PATH:
        return 'enable_custom_download_path';
      case ConfigKey.DOWNLOAD_ASK_EVERY_TIME:
        return 'download_ask_every_time';
      case ConfigKey.DOWNLOAD_LOCATION_NOTICE_SHOWN:
        return 'download_location_notice_shown';
      case ConfigKey.DOWNLOAD_OUTSIDE_QUIET_PENDING:
        return 'download_outside_quiet_pending';
      case ConfigKey.DOWNLOADS_OUTSIDE_DISMISSED_DIR:
        return 'downloads_outside_dismissed_dir';
      case ConfigKey.DOWNLOAD_STRUCTURE_NOTICE_DISMISSED:
        return 'download_structure_notice_dismissed';
      case ConfigKey.VIDEO_FILENAME_TEMPLATE:
        return 'video_filename_template';
      case ConfigKey.GALLERY_FILENAME_TEMPLATE:
        return 'gallery_filename_template';
      case ConfigKey.IMAGE_FILENAME_TEMPLATE:
        return 'image_filename_template';
      case ConfigKey.EXPAND_BUFFER:
        return 'expand_buffer';
      case ConfigKey.VIDEO_SYNC:
        return 'video_sync';
      case ConfigKey.HARDWARE_DECODING:
        return 'hardware_decoding';
      case ConfigKey.ENABLE_HARDWARE_ACCELERATION:
        return 'enable_hardware_acceleration';
      case ConfigKey.DEFAULT_EMOJI_SIZE:
        return 'default_emoji_size';
      case ConfigKey.COMMENT_SORT_ORDER:
        return 'comment_sort_order';
      case ConfigKey.LAYOUT_MODE:
        return 'layout_mode';
      case ConfigKey.MANUAL_COLUMNS_COUNT:
        return 'manual_columns_count';
      case ConfigKey.LAYOUT_BREAKPOINTS:
        return 'layout_breakpoints';
      case ConfigKey.NAVIGATION_ORDER:
        return 'navigation_order';
      case ConfigKey.NAVIGATION_HIDDEN:
        return 'navigation_hidden';
      case ConfigKey.COMMUNITY_LAST_DESTINATION:
        return 'community_last_destination';
      case ConfigKey.FULLSCREEN_ORIENTATION:
        return 'fullscreen_orientation';
      case ConfigKey.FIRST_TIME_SETUP_COMPLETED:
        return 'first_time_setup_completed';
      case ConfigKey.INSTALL_MARKER_ISSUED:
        return 'install_marker_issued';
      case ConfigKey.VIDEO_GESTURE_GUIDE_SHOWN:
        return 'video_gesture_guide_shown';
      case ConfigKey.QUEST_GESTURE_GUIDE_SHOWN_V1:
        return 'quest_gesture_guide_shown_v1';
      case ConfigKey.EXTERNAL_PLAYERS_JSON:
        return 'external_players_json';
      case ConfigKey.ANIME4K_PRESET_ID:
        return 'anime4k_preset_id';
      case ConfigKey.COLOR_VISION_FILTER_ID:
        return 'color_vision_filter_id';
      case ConfigKey.GALLERY_COLOR_VISION_FILTER_ID:
        return 'gallery_color_vision_filter_id';
      case ConfigKey.SHOW_SUBSCRIPTION_TUTORIAL:
        return 'show_subscription_tutorial';
      case ConfigKey.SHOW_FOLLOWING_MARK:
        return 'show_following_mark';
      case ConfigKey.LAST_DOWNLOAD_QUALITY:
        return 'last_download_quality';
      case ConfigKey.LAST_DOWNLOAD_CATEGORY_ID:
        return 'last_download_category_id';
      case ConfigKey.MAX_CONCURRENT_DOWNLOADS:
        return 'max_concurrent_downloads';
      case ConfigKey.DOWNLOAD_NOTIFICATIONS_ENABLED:
        return 'download_notifications_enabled';
      case ConfigKey.LOGGING_ENABLED:
        return 'logging_enabled';
      case ConfigKey.LOG_PERSISTENCE_ENABLED:
        return 'log_persistence_enabled';
      case ConfigKey.LOG_MIN_LEVEL:
        return 'log_min_level';
      case ConfigKey.LOG_MAX_FILE_MB:
        return 'log_max_file_mb';
      case ConfigKey.LOG_MAX_ROTATED_FILES:
        return 'log_max_rotated_files';
      case ConfigKey.LOG_MAX_LOGS_PER_SECOND:
        return 'log_max_logs_per_second';
      case ConfigKey.LOG_HANG_MAX_FILE_MB:
        return 'log_hang_max_file_mb';
      case ConfigKey.LOG_HANG_MAX_ROTATED_FILES:
        return 'log_hang_max_rotated_files';
      case ConfigKey.CONTENT_BLOCK_RULES:
        return 'content_block_rules';
      case ConfigKey.PLAYER_KEYBINDINGS:
        return 'player_keybindings';
      case ConfigKey.POPULAR_SAVED_SEARCH_CONFIGS:
        return 'popular_saved_search_configs';
      case ConfigKey.SEARCH_SAVED_QUERIES:
        return 'search_saved_queries';
      case ConfigKey.SEARCH_EXACT_MATCH:
        return 'search_exact_match';
      case ConfigKey.SEARCH_TAG_EXPANSION:
        return 'search_tag_expansion';
      case ConfigKey.DEFAULT_BLACKLIST_REMINDER_SEEN_USERS:
        return 'default_blacklist_reminder_seen_users';
      case ConfigKey.HIDE_SENSITIVE_REMINDER_SEEN_USERS:
        return 'hide_sensitive_reminder_seen_users';
      case ConfigKey.AI_PROVIDER_PROFILES:
        return 'ai_provider_profiles';
      case ConfigKey.AI_PROVIDER_KEYS:
        return 'ai_provider_keys';
      case ConfigKey.AI_TASK_BINDINGS:
        return 'ai_task_bindings';
      case ConfigKey.X_VERSION_SALT_CACHE:
        return 'x_version_salt_cache';
      case ConfigKey.CAST_MANUAL_HOSTS:
        return 'cast_manual_hosts';
    }
  }

  /// 设备语言是不是中文（简繁都算）。见 SIGNATURE_AUTO_TRANSLATE_KEY 的默认值。

  static bool get _deviceSpeaksChinese =>
      ui.PlatformDispatcher.instance.locale.languageCode.toLowerCase() == 'zh';

  dynamic get defaultValue {
    switch (this) {
      case ConfigKey.AUTO_PLAY_KEY:
        return false;
      case ConfigKey.DEFAULT_BRIGHTNESS_KEY:
        return 0.5;
      case ConfigKey.LONG_PRESS_PLAYBACK_SPEED_KEY:
        return 1.75;
      case ConfigKey.DEFAULT_PLAYBACK_SPEED_KEY:
        return 1.0;
      case ConfigKey.REMEMBER_PLAYBACK_SPEED_KEY:
        return true;
      case ConfigKey.DEFAULT_SCREEN_FIT_MODE_KEY:
        return 'fit';
      case ConfigKey.REMEMBER_SCREEN_FIT_MODE_KEY:
        return false;
      case ConfigKey.VR_GYRO_CONTROL_KEY:
        return false; // 默认关：第一次进 VR 全景时问一次
      case ConfigKey.VR_GYRO_PROMPT_SHOWN_KEY:
        return false;
      case ConfigKey.XR_GALLERY_AUTO_ENTER_KEY:
        return true;
      case ConfigKey.SEEK_PREVIEW_SIZE_KEY:
        return 'standard';
      case ConfigKey.AUTO_ENTER_FULLSCREEN_MODE_KEY:
        return 'off'; // 默认关闭：只是多一项能力，不改变任何现有用户的行为
      case ConfigKey.AUTO_ENTER_FULLSCREEN_KIND_KEY:
        return 'systemFullscreen'; // 与手动点全屏钮的默认行为一致
      case ConfigKey.AUTO_ENTER_PIP_ON_LEAVE_KEY:
        return false; // 默认关闭（用户定的）：回桌面不改变现有行为
      case ConfigKey.FAST_FORWARD_SECONDS_KEY:
        return 10;
      case ConfigKey.REWIND_SECONDS_KEY:
        return 10;
      case ConfigKey.DEFAULT_QUALITY_KEY:
        return '540';
      case ConfigKey.GALLERY_VIEWER_DEFAULT_IMAGE_QUALITY:
        return galleryImageQualityStandard;
      case ConfigKey.REPEAT_KEY:
        // 播完自动重播（用户 2026-09-06 定的默认档）。
        // ⚠️ 只对**全新安装**生效：`_loadSettings` 第一次跑就把每个键的默认值写进库了，
        // 老用户库里那条 false 会原样留着，改这里动不了他们。
        return true;
      case ConfigKey.CONTINUE_IN_QUEUE_KEY:
        return false;
      case ConfigKey.WATCH_LATER_SORT_KEY:
        return 'recentlyAdded';
      case ConfigKey.LOCAL_MEDIA_LAST_TAB_KEY:
        return 0;
      case ConfigKey.LOCAL_MEDIA_TAB_SORTS_KEY:
        // ⛔ 默认值的**静态类型**决定了怎么解析（见 [parseStoredSetting]）：
        // 写成 `{}` 会被推成 `Map<String, dynamic>`，取出来的值就是 dynamic，
        // 调用点的 `as String` 会在真机上炸。必须显式标成 Map<String, String>。
        return <String, String>{};
      case ConfigKey.LOCAL_MEDIA_BROWSE_SORT_KEY:
        return 'nameAsc';
      case ConfigKey.LOCAL_MEDIA_SHOW_HIDDEN_FOLDERS_KEY:
        return false;
      case ConfigKey.LOCAL_MEDIA_SUGGESTIONS_DISMISSED_KEY:
        return false;
      case ConfigKey.LOCAL_MEDIA_DEVICE_VIDEOS_AUTO_ADDED_KEY:
        return false;
      case ConfigKey.VIDEO_LEFT_AND_RIGHT_CONTROL_AREA_RATIO:
        return 0.2;
      case ConfigKey.BRIGHTNESS_KEY:
        return 0.5;
      case ConfigKey.KEEP_LAST_BRIGHTNESS_KEY:
        return true;
      case ConfigKey.VOLUME_KEY:
        return 0.4;
      case ConfigKey.KEEP_LAST_VOLUME_KEY:
        // PC 端默认开启「记住音量」，移动端默认关闭
        return GetPlatform.isDesktop;
      case ConfigKey.USE_PROXY:
        return false;
      case ConfigKey.PROXY_URL:
        return '';
      case ConfigKey.RENDER_VERTICAL_VIDEO_IN_VERTICAL_SCREEN:
        return true;
      case ConfigKey.ACTIVE_BACKGROUND_PRIVACY_MODE:
        return false;
      case ConfigKey.APP_LOCK_ENABLED:
        return false;
      case ConfigKey.APP_LOCK_TIMEOUT_SECONDS:
        return -1;
      case ConfigKey.APP_LOCK_AFTER_SCREEN_OFF:
        return false;
      case ConfigKey.APP_LOCK_BIOMETRICS_ENABLED:
        return false;
      case ConfigKey.APP_LOCK_FAILED_ATTEMPTS:
        return 0;
      case ConfigKey.APP_LOCK_BLOCKED_UNTIL_MS:
        return 0;
      case ConfigKey.DEFAULT_LANGUAGE_KEY:
        return 'zh-CN';
      case ConfigKey.APP_SITE_MODE:
        return 'main';
      case ConfigKey.USER_TARGET_LANGUAGE_KEY:
        return 'en-US';
      case ConfigKey.THEATER_MODE_KEY:
        return true;
      case ConfigKey.REMOTE_REPO_RELEASE_URL:
        return 'https://github.com/FoxSensei001/i_iwara/releases';
      case ConfigKey.REMOTE_REPO_URL:
        return 'https://github.com/FoxSensei001/i_iwara';
      case ConfigKey.SETTINGS_SELECTED_INDEX_KEY:
        return 0;
      case ConfigKey.REMOTE_REPO_UPDATE_LOGS_YAML_URL:
        return 'https://raw.githubusercontent.com/FoxSensei001/i_iwara/master/update_logs.yaml';
      case ConfigKey.IGNORED_VERSION:
        return '';
      case ConfigKey.LAST_CHECK_UPDATE_TIME:
        return 0;
      case ConfigKey.AUTO_CHECK_UPDATE:
        return true;
      case ConfigKey.RULES_AGREEMENT_KEY:
        return false;
      case ConfigKey.AUTO_RECORD_HISTORY_KEY:
        return true;
      case ConfigKey.AUTO_DELETE_HISTORY_ENABLED:
        return false;
      case ConfigKey.AUTO_DELETE_HISTORY_DAYS:
        return 30;
      case ConfigKey.SHOW_UNPROCESSED_MARKDOWN_TEXT_KEY:
        return false;
      case ConfigKey.DISABLE_FORUM_REPLY_QUOTE_KEY:
        return false;
      case ConfigKey.THEME_MODE_KEY:
        return 0;
      case ConfigKey.USE_DYNAMIC_COLOR_KEY:
        return true;
      case ConfigKey.USE_PRESET_COLOR_KEY:
        return true;
      case ConfigKey.CURRENT_PRESET_INDEX_KEY:
        return 0;
      case ConfigKey.CURRENT_CUSTOM_HEX_KEY:
        return '';
      case ConfigKey.CUSTOM_THEME_COLORS_KEY:
        return <String>[];
      case ConfigKey.ENABLE_LIQUID_GLASS_KEY:
        return false;
      case ConfigKey.LIQUID_GLASS_SETTINGS_KEY:
        return GlassAppearanceSettings.defaults.toMap();
      case ConfigKey.GLASS_MATERIAL_INTRO_SHOWN:
        return false;
      case ConfigKey.RECORD_AND_RESTORE_VIDEO_PROGRESS:
        return true;
      case ConfigKey.USE_AI_TRANSLATION:
        return false;
      case ConfigKey.AI_TRANSLATION_BASE_URL:
        return '';
      case ConfigKey.AI_TRANSLATION_MODEL:
        return '';
      case ConfigKey.AI_TRANSLATION_API_KEY:
        return '';
      case ConfigKey.AI_TRANSLATION_MAX_TOKENS:
        return 32000;
      case ConfigKey.AI_TRANSLATION_TEMPERATURE:
        return 0.3;
      case ConfigKey.REMEMBER_ME_KEY:
        return false;
      case ConfigKey.AI_TRANSLATION_SUPPORTS_STREAMING:
        return true;
      case ConfigKey.AI_TRANSLATION_PROVIDER:
        return 'openai';
      case ConfigKey.AI_TRANSLATION_REASONING_MODEL:
        return false;
      case ConfigKey.AI_TRANSLATION_SEND_TEMPERATURE:
        return true;
      case ConfigKey.AI_TRANSLATION_SHOW_REASONING:
        return true;
      case ConfigKey.AI_USAGE_STATS_KEY:
        return '';
      case ConfigKey.USE_DEEPLX_TRANSLATION:
        return false;
      case ConfigKey.DEEPLX_BASE_URL:
        return '';
      case ConfigKey.DEEPLX_API_KEY:
        return '';
      case ConfigKey.DEEPLX_ENDPOINT_TYPE:
        return 'Free'; // Free, Pro, Official
      case ConfigKey.DEEPLX_DL_SESSION:
        return '';
      case ConfigKey.RECENT_EMOJIS_KEY:
        // 最近用过的表情 URL，新的在前，存成 JSON 数组字符串。
        // 斗图是这个站的核心玩法，翻组找上一次刚用过的那张是最常见的动作。
        return '[]';
      case ConfigKey.ENABLE_SIGNATURE_KEY:
        return false;
      case ConfigKey.SIGNATURE_CONTENT_KEY:
        // 只存「那句话」本身。分隔线与前面的空行由 CommentMarkup.compose 统一
        // 补——让它跟在用户能编辑的内容里，正是旧版语法被改坏的入口。
        // 老用户配置里带 '\n\n---' 的值照常能用，compose 与编辑器都会剥掉。
        // 出厂值不写应用名：默认就带官方署名等于替用户给应用打广告。
        return '{date}';
      case ConfigKey.SIGNATURE_AI_SETTINGS_KEY:
        // 空串＝没配过，全用出厂值（见 SignatureAiSettings）。老用户改过的那份
        // 英文提示词还躺在 SIGNATURE_CUSTOM_SOURCES_KEY 里，读的时候迁过来。
        return '';
      case ConfigKey.SIGNATURE_CUSTOM_SOURCES_KEY:
        // `[{"id":"weather","name":"天气","url":"...","path":"data.text"}]`
        return '[]';
      case ConfigKey.SIGNATURE_VALUE_CACHE_KEY:
        // 网络变量上一次成功取到的值。存它只为一件事：冷启动后第一条评论正好
        // 断网时，小尾巴还有句话可发，而不是凭空缺一块。
        return '{}';
      case ConfigKey.SIGNATURE_AUTO_TRANSLATE_KEY:
        // ⭐ 默认值看**设备语言**：一言这类数据源目前只有中文，对中文之外的
        // 用户来说，不翻译等于小尾巴上挂一句看不懂的话，所以默认就开着。
        //
        // ⛔ 这个默认只在**第一次启动**那一刻生效：`_loadSettings` 发现库里
        // 没有这一行就把默认值写进去，之后读的一直是库里那份。所以用户后来
        // 换界面语言不会把他手动关掉的开关又翻回来。
        //
        // 读设备语言而不是界面语言：本方法在 `ConfigService.init` 里就被调到，
        // 那时 slang 还没按配置切过语言（界面语言本身就存在这份配置里）。
        return !_deviceSpeaksChinese;
      case ConfigKey.ENABLE_VIBRATION:
        return true;
      case ConfigKey.SHOW_VIDEO_PROGRESS_BOTTOM_BAR_WHEN_TOOLBAR_HIDDEN:
        return true;
      case ConfigKey.SHOW_FULLSCREEN_UP_NEXT_HINT:
        return true;
      case ConfigKey.SHOW_FOLLOW_TIP_COUNT:
        return 2;
      case ConfigKey.DEFAULT_KEEP_VIDEO_TOOLBAR_VISABLE:
        return true;
      case ConfigKey.AUTO_PLAY_VIDEO_ON_FIRST_ENTER:
        return true;
      case ConfigKey.DEFAULT_PAGINATION_MODE:
        return false;
      case ConfigKey.WINDOW_WIDTH:
        return 800.0;
      case ConfigKey.WINDOW_HEIGHT:
        return 600.0;
      case ConfigKey.WINDOW_X:
        return -1.0;
      case ConfigKey.WINDOW_Y:
        return -1.0;
      case ConfigKey.APPLICATION_LOCALE:
        return 'system';
      case ConfigKey.ENABLE_LEFT_DOUBLE_TAP_REWIND:
        return true;
      case ConfigKey.ENABLE_RIGHT_DOUBLE_TAP_FAST_FORWARD:
        return true;
      case ConfigKey.ENABLE_DOUBLE_TAP_PAUSE:
        return true;
      case ConfigKey.ENABLE_LEFT_VERTICAL_SWIPE_BRIGHTNESS:
        return true;
      case ConfigKey.ENABLE_RIGHT_VERTICAL_SWIPE_VOLUME:
        return true;
      case ConfigKey.ENABLE_LONG_PRESS_FAST_FORWARD:
        return true;
      case ConfigKey.ENABLE_MOUSE_HOVER_SHOW_TOOLBAR:
        return false;
      case ConfigKey.ENABLE_HORIZONTAL_DRAG_SEEK:
        return true; // 默认开启横向滑动调整进度
      case ConfigKey.ENABLE_VIDEO_GESTURE_ZOOM:
        return true; // 默认开启画面缩放与拖动
      case ConfigKey.SHOW_CENTER_PLAY_PAUSE_BUTTON:
        return true; // 默认显示屏幕中央播放/暂停按钮
      case ConfigKey.CUSTOM_DOWNLOAD_PATH:
        return '';
      case ConfigKey.DOWNLOADS_OUTSIDE_DISMISSED_DIR:
        return '';
      // 提示卡的显隐另有「三模板是否仍等于旧平铺默认」的门，见下载设置页：
      // 新装用户出厂即按作者归档，永远看不到这张卡。
      case ConfigKey.DOWNLOAD_STRUCTURE_NOTICE_DISMISSED:
        return false;
      case ConfigKey.ENABLE_CUSTOM_DOWNLOAD_PATH:
        return false;
      // 默认不弹系统「另存为」：Flutter 3.47 的 Windows 上那个对话框跑在 Dart
      // 所在的线程上，一卡整个应用就「未响应」（见迁移 v48）。
      case ConfigKey.DOWNLOAD_ASK_EVERY_TIME:
        return false;
      case ConfigKey.DOWNLOAD_LOCATION_NOTICE_SHOWN:
        return false;
      case ConfigKey.DOWNLOAD_OUTSIDE_QUIET_PENDING:
        return false;
      // 出厂默认 = 「按作者」预设（issue #126）：新装用户零配置即按作者归档。
      // ⚠️ 只对全新安装生效——_loadSettings 首跑就把默认值写进库了，存量用户
      // 库里那条平铺旧值会原样留着（清数据/重装视为新装，是已接受的边界例外）。
      case ConfigKey.VIDEO_FILENAME_TEMPLATE:
        return '%authorcache/%title_%quality';
      case ConfigKey.GALLERY_FILENAME_TEMPLATE:
        return '%authorcache/%title_%id';
      case ConfigKey.IMAGE_FILENAME_TEMPLATE:
        return '%authorcache/%title/%filename';
      case ConfigKey.EXPAND_BUFFER:
        return false;
      case ConfigKey.VIDEO_SYNC:
        return 'display-resample';
      case ConfigKey.HARDWARE_DECODING:
        return 'auto-safe';
      case ConfigKey.ENABLE_HARDWARE_ACCELERATION:
        return true;
      case ConfigKey.DEFAULT_EMOJI_SIZE:
        return 'mid-i'; // 默认使用中等大小
      case ConfigKey.COMMENT_SORT_ORDER:
        return true; // 默认倒序
      case ConfigKey.LAYOUT_MODE:
        return 'auto'; // 默认自动模式
      case ConfigKey.MANUAL_COLUMNS_COUNT:
        return 3; // 默认3列
      case ConfigKey.LAYOUT_BREAKPOINTS:
        return <String, int>{
          '600': 2,
          '900': 3,
          '1200': 4,
          '1500': 5,
          '9999': 6,
        }; // 默认断点配置
      case ConfigKey.NAVIGATION_ORDER:
        return <String>[
          'video',
          'gallery',
          'subscription',
          'community',
        ]; // 默认导航顺序（论坛+新闻已合并为「社区」）
      case ConfigKey.NAVIGATION_HIDDEN:
        return <String>[]; // 默认不隐藏任何导航项
      case ConfigKey.COMMUNITY_LAST_DESTINATION:
        return 'forum'; // 社区栏目默认落在论坛
      case ConfigKey.FULLSCREEN_ORIENTATION:
        return 'landscape_left'; // 默认左侧横屏
      case ConfigKey.FIRST_TIME_SETUP_COMPLETED:
        return false;
      case ConfigKey.INSTALL_MARKER_ISSUED:
        return false; // 出厂未写过标记；写成功后置 true，此后标记消失即判定为还原安装
      case ConfigKey.VIDEO_GESTURE_GUIDE_SHOWN:
        return false; // 默认未展示，首次进入视频详情前显示一次
      case ConfigKey.QUEST_GESTURE_GUIDE_SHOWN_V1:
        return false; // 老 Quest 用户也能看到空间操作；视频与图库只展示一次
      case ConfigKey.EXTERNAL_PLAYERS_JSON:
        return ''; // 默认没有配置任何外部播放器（空字符串 = 空列表）
      case ConfigKey.ANIME4K_PRESET_ID:
        return ''; // 默认禁用 Anime4K（空字符串表示禁用）
      case ConfigKey.COLOR_VISION_FILTER_ID:
        return ''; // 默认关闭播放器色觉辅助滤镜（空字符串表示关闭）
      case ConfigKey.GALLERY_COLOR_VISION_FILTER_ID:
        return ''; // 默认关闭图库色觉辅助滤镜（空字符串表示关闭）
      case ConfigKey.SHOW_SUBSCRIPTION_TUTORIAL:
        return true; // 默认显示订阅页面教程指导
      case ConfigKey.SHOW_FOLLOWING_MARK:
        return true;
      case ConfigKey.LAST_DOWNLOAD_QUALITY:
        return 'source'; // 默认清晰度为 source
      case ConfigKey.LAST_DOWNLOAD_CATEGORY_ID:
        return ''; // 默认未分类（空字符串表示无分类）
      case ConfigKey.MAX_CONCURRENT_DOWNLOADS:
        return 3; // 默认最多同时下载 3 个任务
      case ConfigKey.DOWNLOAD_NOTIFICATIONS_ENABLED:
        return true; // 默认开启下载完成/失败通知（系统通知仍受系统权限控制）
      case ConfigKey.LOGGING_ENABLED:
        return false;
      case ConfigKey.LOG_PERSISTENCE_ENABLED:
        return true;
      case ConfigKey.LOG_MIN_LEVEL:
        return 'INFO';
      case ConfigKey.LOG_MAX_FILE_MB:
        return 5;
      case ConfigKey.LOG_MAX_ROTATED_FILES:
        return 3;
      case ConfigKey.LOG_MAX_LOGS_PER_SECOND:
        return 100;
      case ConfigKey.LOG_HANG_MAX_FILE_MB:
        return 2;
      case ConfigKey.LOG_HANG_MAX_ROTATED_FILES:
        return 2;
      case ConfigKey.CONTENT_BLOCK_RULES:
        return <dynamic>[];
      case ConfigKey.PLAYER_KEYBINDINGS:
        return <String, dynamic>{};
      case ConfigKey.POPULAR_SAVED_SEARCH_CONFIGS:
        return <String, dynamic>{};
      case ConfigKey.SEARCH_SAVED_QUERIES:
        return <dynamic>[];
      case ConfigKey.SEARCH_EXACT_MATCH:
        return false;
      case ConfigKey.SEARCH_TAG_EXPANSION:
        return true;
      case ConfigKey.DEFAULT_BLACKLIST_REMINDER_SEEN_USERS:
        return <String>[];
      case ConfigKey.HIDE_SENSITIVE_REMINDER_SEEN_USERS:
        return <String>[];
      case ConfigKey.AI_PROVIDER_PROFILES:
        return '';
      case ConfigKey.AI_PROVIDER_KEYS:
        return '';
      case ConfigKey.AI_TASK_BINDINGS:
        return '';
      case ConfigKey.X_VERSION_SALT_CACHE:
        return <String, dynamic>{};
      case ConfigKey.CAST_MANUAL_HOSTS:
        return <String>[];
    }
  }
}
