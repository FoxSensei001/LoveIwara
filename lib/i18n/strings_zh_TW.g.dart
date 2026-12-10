///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:slang/generated.dart';
import 'strings.g.dart';

// Path: <root>
class TranslationsZhTw extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhTw({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhTw,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-TW>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsZhTw _root = this; // ignore: unused_field

	@override 
	TranslationsZhTw $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhTw(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsPersonalProfileZhTw personalProfile = _TranslationsPersonalProfileZhTw._(_root);
	@override late final _TranslationsTutorialZhTw tutorial = _TranslationsTutorialZhTw._(_root);
	@override late final _TranslationsCommonZhTw common = _TranslationsCommonZhTw._(_root);
	@override late final _TranslationsAuthZhTw auth = _TranslationsAuthZhTw._(_root);
	@override late final _TranslationsErrorsZhTw errors = _TranslationsErrorsZhTw._(_root);
	@override late final _TranslationsFriendsZhTw friends = _TranslationsFriendsZhTw._(_root);
	@override late final _TranslationsAuthorProfileZhTw authorProfile = _TranslationsAuthorProfileZhTw._(_root);
	@override late final _TranslationsFavoritesZhTw favorites = _TranslationsFavoritesZhTw._(_root);
	@override late final _TranslationsGalleryDetailZhTw galleryDetail = _TranslationsGalleryDetailZhTw._(_root);
	@override late final _TranslationsPlayListZhTw playList = _TranslationsPlayListZhTw._(_root);
	@override late final _TranslationsSearchZhTw search = _TranslationsSearchZhTw._(_root);
	@override late final _TranslationsMediaListZhTw mediaList = _TranslationsMediaListZhTw._(_root);
	@override late final _TranslationsSettingsZhTw settings = _TranslationsSettingsZhTw._(_root);
	@override late final _TranslationsFavoriteTagsZhTw favoriteTags = _TranslationsFavoriteTagsZhTw._(_root);
	@override late final _TranslationsOreno3dZhTw oreno3d = _TranslationsOreno3dZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupZhTw firstTimeSetup = _TranslationsFirstTimeSetupZhTw._(_root);
	@override late final _TranslationsProxyHelperZhTw proxyHelper = _TranslationsProxyHelperZhTw._(_root);
	@override late final _TranslationsSignInZhTw signIn = _TranslationsSignInZhTw._(_root);
	@override late final _TranslationsSubscriptionsZhTw subscriptions = _TranslationsSubscriptionsZhTw._(_root);
	@override late final _TranslationsVideoDetailZhTw videoDetail = _TranslationsVideoDetailZhTw._(_root);
	@override late final _TranslationsShareZhTw share = _TranslationsShareZhTw._(_root);
	@override late final _TranslationsMarkdownZhTw markdown = _TranslationsMarkdownZhTw._(_root);
	@override late final _TranslationsForumZhTw forum = _TranslationsForumZhTw._(_root);
	@override late final _TranslationsNotificationsZhTw notifications = _TranslationsNotificationsZhTw._(_root);
	@override late final _TranslationsConversationZhTw conversation = _TranslationsConversationZhTw._(_root);
	@override late final _TranslationsSplashZhTw splash = _TranslationsSplashZhTw._(_root);
	@override late final _TranslationsDownloadZhTw download = _TranslationsDownloadZhTw._(_root);
	@override late final _TranslationsDownloadNotificationsZhTw downloadNotifications = _TranslationsDownloadNotificationsZhTw._(_root);
	@override late final _TranslationsFavoriteZhTw favorite = _TranslationsFavoriteZhTw._(_root);
	@override late final _TranslationsTranslationZhTw translation = _TranslationsTranslationZhTw._(_root);
	@override late final _TranslationsMediaPlayerZhTw mediaPlayer = _TranslationsMediaPlayerZhTw._(_root);
	@override late final _TranslationsDiagnosticsZhTw diagnostics = _TranslationsDiagnosticsZhTw._(_root);
	@override late final _TranslationsLogViewerZhTw logViewer = _TranslationsLogViewerZhTw._(_root);
	@override late final _TranslationsCrashRecoveryDialogZhTw crashRecoveryDialog = _TranslationsCrashRecoveryDialogZhTw._(_root);
	@override late final _TranslationsLinkInputDialogZhTw linkInputDialog = _TranslationsLinkInputDialogZhTw._(_root);
	@override late final _TranslationsLogZhTw log = _TranslationsLogZhTw._(_root);
	@override late final _TranslationsEmojiZhTw emoji = _TranslationsEmojiZhTw._(_root);
	@override late final _TranslationsDisplaySettingsZhTw displaySettings = _TranslationsDisplaySettingsZhTw._(_root);
	@override late final _TranslationsLayoutSettingsZhTw layoutSettings = _TranslationsLayoutSettingsZhTw._(_root);
	@override late final _TranslationsBottomNavZhTw bottomNav = _TranslationsBottomNavZhTw._(_root);
	@override late final _TranslationsNavigationOrderSettingsZhTw navigationOrderSettings = _TranslationsNavigationOrderSettingsZhTw._(_root);
	@override late final _TranslationsNewsZhTw news = _TranslationsNewsZhTw._(_root);
	@override late final _TranslationsSearchFilterZhTw searchFilter = _TranslationsSearchFilterZhTw._(_root);
	@override late final _TranslationsTagSelectorZhTw tagSelector = _TranslationsTagSelectorZhTw._(_root);
	@override late final _TranslationsAnime4kZhTw anime4k = _TranslationsAnime4kZhTw._(_root);
	@override late final _TranslationsSiteModeZhTw siteMode = _TranslationsSiteModeZhTw._(_root);
	@override late final _TranslationsSavedSearchConfigZhTw savedSearchConfig = _TranslationsSavedSearchConfigZhTw._(_root);
	@override late final _TranslationsSavedSearchZhTw savedSearch = _TranslationsSavedSearchZhTw._(_root);
	@override late final _TranslationsDefaultBlacklistReminderZhTw defaultBlacklistReminder = _TranslationsDefaultBlacklistReminderZhTw._(_root);
	@override late final _TranslationsHideSensitiveReminderZhTw hideSensitiveReminder = _TranslationsHideSensitiveReminderZhTw._(_root);
	@override late final _TranslationsColorVisionAssistZhTw colorVisionAssist = _TranslationsColorVisionAssistZhTw._(_root);
	@override late final _TranslationsExternalPlayerZhTw externalPlayer = _TranslationsExternalPlayerZhTw._(_root);
	@override late final _TranslationsWatchLaterZhTw watchLater = _TranslationsWatchLaterZhTw._(_root);
	@override late final _TranslationsMediaMenuZhTw mediaMenu = _TranslationsMediaMenuZhTw._(_root);
	@override late final _TranslationsMediaPreviewZhTw mediaPreview = _TranslationsMediaPreviewZhTw._(_root);
	@override late final _TranslationsPlaybackQueueZhTw playbackQueue = _TranslationsPlaybackQueueZhTw._(_root);
	@override late final _TranslationsVrFormatZhTw vrFormat = _TranslationsVrFormatZhTw._(_root);
	@override late final _TranslationsLocalMediaZhTw localMedia = _TranslationsLocalMediaZhTw._(_root);
	@override late final _TranslationsHistoryPageZhTw historyPage = _TranslationsHistoryPageZhTw._(_root);
	@override late final _TranslationsAiZhTw ai = _TranslationsAiZhTw._(_root);
	@override late final _TranslationsFollowSearchZhTw followSearch = _TranslationsFollowSearchZhTw._(_root);
	@override late final _TranslationsPagedSearchZhTw pagedSearch = _TranslationsPagedSearchZhTw._(_root);
	@override late final _TranslationsPollZhTw poll = _TranslationsPollZhTw._(_root);
	@override late final _TranslationsFrameInterpZhTw frameInterp = _TranslationsFrameInterpZhTw._(_root);
	@override late final _TranslationsTagsPromoZhTw tagsPromo = _TranslationsTagsPromoZhTw._(_root);
	@override late final _TranslationsUserRoleZhTw userRole = _TranslationsUserRoleZhTw._(_root);
	@override late final _TranslationsDonateZhTw donate = _TranslationsDonateZhTw._(_root);
	@override late final _TranslationsTagPickerZhTw tagPicker = _TranslationsTagPickerZhTw._(_root);
}

// Path: personalProfile
class _TranslationsPersonalProfileZhTw extends TranslationsPersonalProfileEn {
	_TranslationsPersonalProfileZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get personalProfile => '個人資料';
	@override String get editPersonalProfile => '編輯個人資料';
	@override String get avatar => '頭像';
	@override String get background => '背景';
	@override String fetchUserProfileFailed({required Object error}) => '取得使用者資訊失敗: ${error}';
	@override String suggestedResolution({required Object resolution, required Object size}) => '建議解析度：${resolution}，檔案大小 < ${size}';
	@override String supportedFormats({required Object formats}) => '支援格式：${formats}';
	@override String premiumBenefit({required Object type, required Object formats}) => '高級使用者可以使用動態${type} (${formats})';
	@override String get homepageBackground => '個人主頁背景';
	@override String get basicInfo => '基本資訊';
	@override String get nickname => '暱稱';
	@override String get username => '使用者名稱';
	@override String get copyUsername => '複製使用者名稱';
	@override String get usernameCopied => '已複製使用者名稱';
	@override String get personalIntroduction => '個人簡介';
	@override String get noPersonalIntroduction => '暫無個人簡介';
	@override String get clickToEdit => '點擊編輯';
	@override String get privacySettings => '隱私設定';
	@override String get hideSensitiveContent => '隱藏敏感內容';
	@override String get hideSensitiveContentDesc => '隱藏任何包含敏感標籤的影片或圖片。';
	@override String get notificationSettings => '通知設定';
	@override String get contentCommentNotification => '內容評論通知';
	@override String get contentCommentNotificationDesc => '有人評論您的內容時通知。';
	@override String get commentReplyNotification => '評論回覆通知';
	@override String get commentReplyNotificationDesc => '有人回覆您的評論時通知。';
	@override String get mentionNotification => '提及通知';
	@override String get mentionNotificationDesc => '有人在內容中提及您時通知。';
	@override String get accountInfo => '帳號資訊';
	@override String get registrationTime => '註冊時間';
	@override String updateSettingsFailed({required Object error}) => '更新設定失敗: ${error}';
	@override String updateNotificationSettingsFailed({required Object error}) => '更新通知設定失敗: ${error}';
	@override String get editNickname => '修改暱稱';
	@override String get nicknameCannotBeEmpty => '暱稱不能為空';
	@override String get changeSuccess => '修改成功';
	@override String get unsupportedFileFormat => '不支援的檔案格式';
	@override String fileTooLarge({required Object size}) => '檔案大小不能超過 ${size}';
	@override String get uploadFailed => '上傳失敗';
	@override String get avatarUpdatedSuccessfully => '頭像更新成功';
	@override String updateAvatarFailed({required Object error}) => '更新頭像失敗: ${error}';
	@override String get backgroundUpdatedSuccessfully => '背景更新成功';
	@override String updateBackgroundFailed({required Object error}) => '更新背景失敗: ${error}';
	@override String get editPersonalIntroduction => '編輯個人簡介';
	@override String get enterPersonalIntroduction => '請輸入個人簡介';
}

// Path: tutorial
class _TranslationsTutorialZhTw extends TranslationsTutorialEn {
	_TranslationsTutorialZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get specialFollowFeature => '特別關注';
	@override String get specialFollowDescription => '把常看的作者設為特別關注，就能從這裡一鍵切過去，只看他的最新內容。';
	@override String get stepsTitle => '三步加入';
	@override String get stepFollowAuthor => '在作者的影片、圖庫或主頁點「關注」。';
	@override String get stepPickSpecial => '再點一下「已關注」，在彈出的選單裡選「特別關注」。';
	@override String get stepSwitchHere => '回到訂閱頁，用上方的頭像選擇器切到這位作者。';
	@override String get specialFollowManagementTip => '特別關注列表可在側邊抽屜 - 關注列表 - 特別關注中管理。';
	@override String get gotIt => '知道了';
}

// Path: common
class _TranslationsCommonZhTw extends TranslationsCommonEn {
	_TranslationsCommonZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get sort => '排序';
	@override String get filter => '篩選';
	@override String get appName => 'Love Iwara';
	@override String get ok => '確定';
	@override String get cancel => '取消';
	@override String get select => '選擇';
	@override String get save => '儲存';
	@override String get delete => '刪除';
	@override String get visit => '訪問';
	@override String get loading => '載入中...';
	@override String get scrollToTop => '滾動到頂部';
	@override String get privacyHint => '隱私模式已開啟，內容不予展示';
	@override String get latest => '最新';
	@override String get likesCount => '按讚數';
	@override String get viewsCount => '觀看次數';
	@override String get popular => '受歡迎的';
	@override String get trending => '趨勢';
	@override String get commentList => '評論列表';
	@override String get sendComment => '發表評論';
	@override String get send => '發表';
	@override String get retry => '重試';
	@override String get premium => '高級會員';
	@override String get follower => '粉絲';
	@override String get friend => '朋友';
	@override String get video => '影片';
	@override String get following => '追蹤中';
	@override String get expand => '展開';
	@override String get collapse => '收起';
	@override String get cancelFriendRequest => '取消申請';
	@override String get cancelSpecialFollow => '取消特別關注';
	@override String get addFriend => '加為朋友';
	@override String get removeFriend => '解除朋友';
	@override String get followed => '已追蹤';
	@override String get follow => '追蹤';
	@override String get unfollow => '取消追蹤';
	@override String get specialFollow => '特別關注';
	@override String get specialFollowed => '已特別關注';
	@override String get gallery => '圖庫';
	@override String get playlist => '播放清單';
	@override String get commentPostedSuccessfully => '評論發表成功';
	@override String get commentPostedFailed => '評論發表失敗';
	@override String get success => '成功';
	@override String get commentDeletedSuccessfully => '評論已刪除';
	@override String get commentUpdatedSuccessfully => '評論已更新';
	@override String totalComments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '評論 ${n} 則',
		other: '評論 ${n} 則',
	);
	@override String get writeYourCommentHere => '請寫下你的評論...';
	@override String get tmpNoReplies => '暫無回覆';
	@override String get loadMore => '載入更多';
	@override String get loadingMore => '正在載入更多...';
	@override String get noMoreDatas => '沒有更多資料了';
	@override String get selectTranslationLanguage => '選擇翻譯語言';
	@override String get translate => '翻譯';
	@override String get translateFailedPleaseTryAgainLater => '翻譯失敗，請稍後再試';
	@override String get translationResult => '翻譯結果';
	@override String get justNow => '剛剛';
	@override String minutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 分鐘前',
		other: '${n} 分鐘前',
	);
	@override String hoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 小時前',
		other: '${n} 小時前',
	);
	@override String daysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 天前',
		other: '${n} 天前',
	);
	@override String editedAt({required Object num}) => '${num} 編輯';
	@override String get editComment => '編輯評論';
	@override String get commentUpdated => '評論已更新';
	@override String get replyComment => '回覆評論';
	@override String get reply => '回覆';
	@override String get edit => '編輯';
	@override String get unknownUser => '未知使用者';
	@override String get me => '我';
	@override String get author => '作者';
	@override String get admin => '管理員';
	@override String viewReplies({required Object num}) => '查看回覆 (${num})';
	@override String get hideReplies => '隱藏回覆';
	@override String get confirmDelete => '確認刪除';
	@override String get areYouSureYouWantToDeleteThisItem => '確定要刪除這筆資料嗎？';
	@override String get tmpNoComments => '暫無評論';
	@override String get refresh => '更新';
	@override String get back => '返回';
	@override String get tips => '提示';
	@override String get linkIsEmpty => '連結地址為空';
	@override String get linkCopiedToClipboard => '連結地址已複製到剪貼簿';
	@override String get imageCopiedToClipboard => '圖片已複製到剪貼簿';
	@override String get copyImageFailed => '複製圖片失敗';
	@override String get mobileSaveImageIsUnderDevelopment => '行動端的儲存圖片功能尚在開發中';
	@override String get imageSavedTo => '圖片已儲存至';
	@override String get saveImageFailed => '儲存圖片失敗';
	@override String get close => '關閉';
	@override String get more => '更多';
	@override String get unknownError => '未知錯誤';
	@override String get moreFeaturesToBeDeveloped => '更多功能待開發';
	@override String get all => '全部';
	@override String selectedRecords({required Object num}) => '已選擇 ${num} 筆資料';
	@override String get cancelSelectAll => '取消全選';
	@override String get selectAll => '全選';
	@override String get invertSelection => '反選';
	@override String get exitEditMode => '退出編輯模式';
	@override String areYouSureYouWantToDeleteSelectedItems({required Object num}) => '確定要刪除選中的 ${num} 筆資料嗎？';
	@override String get searchHistoryRecords => '搜尋歷史紀錄...';
	@override String get settings => '設定';
	@override String get subscriptions => '訂閱';
	@override String videoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 支影片',
		other: '${n} 支影片',
	);
	@override String get share => '分享';
	@override String get areYouSureYouWantToShareThisPlaylist => '要分享這個播放清單嗎？';
	@override String get editTitle => '編輯標題';
	@override String get editMode => '編輯模式';
	@override String get pleaseEnterNewTitle => '請輸入新標題';
	@override String get createPlayList => '建立播放清單';
	@override String get create => '建立';
	@override String get checkNetworkSettings => '檢查網路設定';
	@override String get general => '大眾';
	@override String get r18 => 'R18';
	@override String get sensitive => '敏感';
	@override String get year => '年份';
	@override String get month => '月份';
	@override String get tag => '標籤';
	@override String get private => '私密';
	@override String get noTitle => '無標題';
	@override String get search => '搜尋';
	@override String get noContent => '沒有內容哦';
	@override String get recording => '記錄中';
	@override String get paused => '已暫停';
	@override String get clear => '清除';
	@override String get clearSelection => '清空選擇';
	@override String get selectItemsToContinue => '選擇項目以繼續';
	@override String andMoreItems({required Object num}) => '還有 ${num} 項';
	@override String get batchDelete => '批量刪除';
	@override String get user => '使用者';
	@override String get post => '投稿';
	@override String get seconds => '秒';
	@override String get comingSoon => '敬請期待';
	@override String get confirm => '確認';
	@override String get hour => '小時';
	@override String get minute => '分鐘';
	@override String get clickToRefresh => '點擊更新';
	@override String get history => '歷史紀錄';
	@override String get favorites => '最愛';
	@override String get friends => '朋友';
	@override String get playList => '播放清單';
	@override String get checkLicense => '查看授權';
	@override String get logout => '登出';
	@override String get fensi => '粉絲';
	@override String get accept => '接受';
	@override String get reject => '拒絕';
	@override String get clearAllHistory => '清空所有歷史紀錄';
	@override String get clearAllHistoryConfirm => '確定要清空所有歷史紀錄嗎？';
	@override String get followingList => '追蹤中列表';
	@override String get followersList => '粉絲列表';
	@override String get follows => '追蹤';
	@override String get fans => '粉絲';
	@override String get followsAndFans => '追蹤與粉絲';
	@override String get numViews => '觀看次數';
	@override String get updatedAt => '更新時間';
	@override String get publishedAt => '發布時間';
	@override String get download => '下載';
	@override String get selectQuality => '選擇畫質';
	@override String get videoQualitySource => '原畫';
	@override String get selectImageQuality => '選擇清晰度';
	@override String get imageQualityStandard => '標清';
	@override String get imageQualityOriginal => '原畫';
	@override String get externalVideo => '站外影片';
	@override String get originalText => '原文';
	@override String get translatedTag => '已翻譯';
	@override String get translationText => '譯文';
	@override String get alreadyInTargetLanguage => '已經是目標語言，無需翻譯';
	@override String get translatingShort => '翻譯中';
	@override String get showOriginalText => '顯示原始文字';
	@override String get showProcessedText => '顯示處理後文字';
	@override String get preview => '預覽';
	@override String get rules => '規則';
	@override String get agree => '同意';
	@override String get disagree => '不同意';
	@override String get agreeToRules => '同意規則';
	@override String get tapToReread => '點擊重讀全文';
	@override String get rulesRequiredHint => '發表前需要先閱讀並同意社群規則';
	@override String get readAndAgree => '閱讀並同意';
	@override String get markdownSyntaxHelp => 'Markdown語法幫助';
	@override String get previewContent => '預覽內容';
	@override String characterCount({required Object current, required Object max}) => '${current}/${max}';
	@override String exceedsMaxLengthLimit({required Object max}) => '超過最大長度限制 (${max})';
	@override String get agreeToCommunityRules => '同意社群規則';
	@override String get createPost => '建立投稿';
	@override String get title => '標題';
	@override String get enterTitle => '請輸入標題';
	@override String get content => '內容';
	@override String get enterContent => '請輸入內容';
	@override String get writeYourContentHere => '請輸入內容...';
	@override String get tagBlacklist => '黑名單標籤';
	@override String get noData => '沒有資料';
	@override String get tagLimit => '標籤上限';
	@override String get enableFloatingButtons => '啟用浮動按鈕';
	@override String get disableFloatingButtons => '停用浮動按鈕';
	@override String get enabledFloatingButtons => '已啟用浮動按鈕';
	@override String get disabledFloatingButtons => '已停用浮動按鈕';
	@override String get pendingCommentCount => '待審核評論';
	@override String joined({required Object str}) => '加入於 ${str}';
	@override String lastSeenAt({required Object str}) => '上次在線 ${str}';
	@override String get selectDateRange => '選擇日期範圍';
	@override String get selectDateRangeHint => '選擇日期範圍，預設選擇最近30天';
	@override String get clearDateRange => '清除日期範圍';
	@override String get deleteRecordsInDateRange => '刪除該時間範圍內的紀錄';
	@override String deleteRecordsInDateRangeConfirm({required Object num}) => '確定要刪除該時間範圍內的 ${num} 條歷史紀錄嗎？此操作無法復原。';
	@override String get noHistoryRecordsInRange => '該時間範圍內沒有歷史紀錄';
	@override String get followSuccessClickAgainToSpecialFollow => '已成功關注，再次點擊以特別關注';
	@override String get specialFollowTip => '已加入特別關注，可在訂閱頁右上角的選擇框中切換到TA，快速查看更新';
	@override String get exitConfirmTip => '確定要退出嗎？';
	@override String get error => '錯誤';
	@override String get taskRunning => '任務正在進行中，請稍後再試。';
	@override String get operationCancelled => '操作已取消。';
	@override String get unsavedChanges => '您有未儲存的更改';
	@override String get specialFollowsManagementTip => '拖動手柄可重新排序 • 點右側按鈕可移除';
	@override String get specialFollowsManagement => '特別關注管理';
	@override String get removeSpecialFollow => '移除特別關注';
	@override String removeSpecialFollowConfirm({required Object name}) => '確定要將 ${name} 從特別關注中移除嗎？';
	@override String get noSpecialFollows => '還沒有特別關注的作者';
	@override String get createTimeDesc => '建立時間倒序';
	@override String get createTimeAsc => '建立時間正序';
	@override late final _TranslationsCommonPaginationZhTw pagination = _TranslationsCommonPaginationZhTw._(_root);
	@override String get notice => '通知';
	@override String get detail => '詳情';
	@override String get parseExceptionDestopHint => ' - 桌面端使用者可以在設定中配置代理';
	@override String get iwaraTags => 'Iwara 標籤';
	@override String get tagInfo => '標籤資訊';
	@override String get tagOriginalKey => '原始標籤';
	@override String get tagTranslation => '譯文';
	@override String get copy => '複製';
	@override String get selectCopy => '選擇複製';
	@override String get copiedToClipboard => '已複製到剪貼簿';
	@override String get showOriginalTag => '顯示原始標籤';
	@override String get showTranslatedTag => '顯示譯文';
	@override String get tagTranslationFeedback => '對翻譯有疑問？點此回報';
	@override String get tagLocalizationGuideTitle => '關於標籤本地化';
	@override String get tagLocalizationGuideContent => '應用會把 Iwara 的原始標籤（如 mother）顯示為你目前語言的譯名。\n\n• 搜尋標籤時，輸入譯名或原始標籤都能匹配。\n• 長按 / 右鍵標籤可檢視並複製原始標籤與譯文。\n• 譯名由社群維護，屬盡力翻譯，可能存在錯誤。';
	@override String get likeThisVideo => '喜歡這個影片的人';
	@override String get likeThisGallery => '喜歡這個圖庫的人';
	@override String get operation => '操作';
	@override String get replies => '回覆';
	@override String get externalLinkWarning => '外部連結警告';
	@override String get externalLinkWarningMessage => '您即將開啟一個非 iwara.tv 的外部連結。請注意安全，確認連結可信後再繼續訪問。';
	@override String get continueToExternalLink => '繼續訪問';
	@override String get cancelExternalLink => '取消';
}

// Path: auth
class _TranslationsAuthZhTw extends TranslationsAuthEn {
	_TranslationsAuthZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get login => '登入';
	@override String get logout => '登出';
	@override String get email => '電子郵件';
	@override String get password => '密碼';
	@override String get loginOrRegister => '登入 / 註冊';
	@override String get register => '註冊';
	@override String get pleaseEnterEmail => '請輸入電子郵件';
	@override String get pleaseEnterPassword => '請輸入密碼';
	@override String get passwordMustBeAtLeast6Characters => '密碼至少需要 6 位';
	@override String get pleaseEnterCaptcha => '請輸入驗證碼';
	@override String get captcha => '驗證碼';
	@override String get refreshCaptcha => '更新驗證碼';
	@override String get captchaNotLoaded => '無法載入驗證碼';
	@override String get loginSuccess => '登入成功';
	@override String get loginSuccessProfilePending => '已登入，正在載入資料…';
	@override String get emailVerificationSent => '已發送郵件驗證指令';
	@override String get notLoggedIn => '尚未登入';
	@override String get clickToLogin => '點擊此處登入';
	@override String get logoutConfirmation => '你確定要登出嗎？';
	@override String get logoutSuccess => '登出成功';
	@override String get logoutFailed => '登出失敗';
	@override String get usernameOrEmail => '使用者名稱或電子郵件';
	@override String get pleaseEnterUsernameOrEmail => '請輸入使用者名稱或電子郵件';
	@override String get rememberMe => '記住使用者名稱';
	@override String get registerNoticeTitle => '前往官網註冊帳號';
	@override String get registerNoticeDescription => '應用程式內已不再提供註冊功能。請前往 Iwara 官網建立帳號，完成後回到這裡登入即可。';
	@override String get registerNoticeReturnTip => '註冊完成後，返回此處使用帳號登入。';
	@override String get goToOfficialWebsite => '前往官網註冊';
}

// Path: errors
class _TranslationsErrorsZhTw extends TranslationsErrorsEn {
	_TranslationsErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get error => '錯誤';
	@override String get required => '此項為必填';
	@override String get invalidEmail => '電子郵件格式錯誤';
	@override String get networkError => '網路錯誤，請重試';
	@override String get errorWhileFetching => '取得資料失敗';
	@override String get commentCanNotBeEmpty => '評論內容不能為空';
	@override String get errorWhileFetchingReplies => '取得回覆時出錯，請檢查網路連線';
	@override String get canNotFindCommentController => '無法找到評論控制器';
	@override String get errorWhileLoadingGallery => '載入圖庫時出錯';
	@override String get howCouldThereBeNoDataItCantBePossible => '啊？怎麼會沒有資料呢？出錯了吧 :<';
	@override String unsupportedImageFormat({required Object str}) => '不支援的圖片格式: ${str}';
	@override String get invalidGalleryId => '無效的圖庫ID';
	@override String get translationFailedPleaseTryAgainLater => '翻譯失敗，請稍後再試';
	@override String get errorOccurred => '發生錯誤，請稍後再試。';
	@override String get errorOccurredWhileProcessingRequest => '處理請求時出錯';
	@override String get errorWhileFetchingDatas => '取得資料時出錯，請稍後再試';
	@override String get serviceNotInitialized => '服務未初始化';
	@override String get unknownType => '未知類型';
	@override String errorWhileOpeningLink({required Object link}) => '無法開啟連結: ${link}';
	@override String get invalidUrl => '無效的URL';
	@override String get failedToOperate => '操作失敗';
	@override String get permissionDenied => '權限不足';
	@override String get youDoNotHavePermissionToAccessThisResource => '您沒有權限訪問此資源';
	@override String get loginFailed => '登入失敗';
	@override String get unknownError => '未知錯誤';
	@override String get sessionExpired => '工作階段已過期';
	@override String get failedToFetchCaptcha => '獲取驗證碼失敗';
	@override String get emailAlreadyExists => '電子郵件已存在';
	@override String get invalidCaptcha => '無效的驗證碼';
	@override String get registerFailed => '註冊失敗';
	@override String get failedToFetchComments => '獲取評論失敗';
	@override String get failedToFetchImageDetail => '獲取圖庫詳情失敗';
	@override String get failedToFetchImageList => '獲取圖庫列表失敗';
	@override String get failedToFetchData => '獲取資料失敗';
	@override String get invalidParameter => '無效的參數';
	@override String get pleaseLoginFirst => '請先登入';
	@override String get errorWhileLoadingPost => '載入投稿內容時出錯';
	@override String get errorWhileLoadingPostDetail => '載入投稿詳情時出錯';
	@override String get invalidPostId => '無效的投稿ID';
	@override String get forceUpdateNotPermittedToGoBack => '目前處於強制更新狀態，無法返回';
	@override String get pleaseLoginAgain => '請重新登入';
	@override String get invalidLogin => '登入失敗，請檢查電子郵件和密碼';
	@override String get tooManyRequests => '請求過多，請稍後再試';
	@override String exceedsMaxLength({required Object max}) => '超出最大長度: ${max}';
	@override String get contentCanNotBeEmpty => '內容不能為空';
	@override String get titleCanNotBeEmpty => '標題不能為空';
	@override String get tooManyRequestsPleaseTryAgainLaterText => '請求過多，請稍後再試，剩餘時間';
	@override String remainingHours({required Object num}) => '${num}小時';
	@override String remainingMinutes({required Object num}) => '${num}分';
	@override String remainingSeconds({required Object num}) => '${num}秒';
	@override String tagLimitExceeded({required Object limit}) => '標籤上限超出，上限: ${limit}';
	@override String get failedToRefresh => '更新失敗';
	@override String get noPermission => '權限不足';
	@override String get resourceNotFound => '資源不存在';
	@override String get failedToSaveCredentials => '無法安全儲存登入資訊';
	@override String get failedToLoadSavedCredentials => '載入儲存的登入資訊失敗';
	@override String get notFound => '內容不存在或已被刪除';
	@override late final _TranslationsErrorsNetworkZhTw network = _TranslationsErrorsNetworkZhTw._(_root);
}

// Path: friends
class _TranslationsFriendsZhTw extends TranslationsFriendsEn {
	_TranslationsFriendsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get clickToRestoreFriend => '點擊復原朋友';
	@override String get friendsList => '朋友列表';
	@override String get friendRequests => '朋友請求';
	@override String get friendRequestsList => '朋友請求列表';
	@override String get removingFriend => '正在解除好友關係...';
	@override String get failedToRemoveFriend => '解除好友關係失敗';
	@override String get cancelingRequest => '正在取消好友申請...';
	@override String get failedToCancelRequest => '取消好友申請失敗';
}

// Path: authorProfile
class _TranslationsAuthorProfileZhTw extends TranslationsAuthorProfileEn {
	_TranslationsAuthorProfileZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get noMoreDatas => '沒有更多資料了';
	@override String get userProfile => '使用者資料';
}

// Path: favorites
class _TranslationsFavoritesZhTw extends TranslationsFavoritesEn {
	_TranslationsFavoritesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get clickToRestoreFavorite => '點擊復原最愛';
	@override String get myFavorites => '我的最愛';
	@override String get batchCancelFavorite => '批次取消最愛';
	@override String batchCancelFavoriteConfirm({required Object count}) => '確定要取消選取的 ${count} 項最愛嗎？取消後可以在列表中點擊卡片復原。';
	@override String batchCancelFavoriteSuccess({required Object count}) => '已取消 ${count} 項最愛';
	@override String batchCancelFavoriteResult({required Object success, required Object failed}) => '已取消 ${success} 項，${failed} 項失敗';
}

// Path: galleryDetail
class _TranslationsGalleryDetailZhTw extends TranslationsGalleryDetailEn {
	_TranslationsGalleryDetailZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get browseInSpace => '在空間中瀏覽';
	@override String get galleryDetail => '圖庫詳情';
	@override String get viewGalleryDetail => '查看圖庫詳情';
	@override String get zoomReset => '重置縮放';
	@override String get copyLink => '複製連結地址';
	@override String get copyImage => '複製圖片';
	@override String get saveAs => '另存為';
	@override String get saveToAlbum => '儲存到相簿';
	@override String get publishedAt => '發布時間';
	@override String get viewsCount => '觀看次數';
	@override String get imageLibraryFunctionIntroduction => '圖庫功能介紹';
	@override String get rightClickToSaveSingleImage => '右鍵儲存單張圖片';
	@override String get batchSave => '批次儲存';
	@override String get keyboardLeftAndRightToSwitch => '鍵盤左右控制切換';
	@override String get keyboardUpAndDownToZoom => '鍵盤上下控制縮放';
	@override String get mouseWheelToSwitch => '滑鼠滾輪控制切換';
	@override String get ctrlAndMouseWheelToZoom => 'CTRL + 滑鼠滾輪控制縮放';
	@override String get moreFeaturesToBeDiscovered => '更多功能待發掘...';
	@override String get authorOtherGalleries => '作者的其他圖庫';
	@override String get relatedGalleries => '相關圖庫';
	@override String get authorNoOtherGalleries => '作者暫無其他圖庫';
	@override String get noRelatedGalleries => '暫無相關圖庫';
	@override String get scrollLeft => '向左捲動';
	@override String get scrollRight => '向右捲動';
	@override String get clickLeftAndRightEdgeToSwitchImage => '點擊左右邊緣以切換圖片';
	@override String get rotateToLandscape => '橫螢幕全螢幕';
	@override String get backToPortrait => '回到直螢幕';
}

// Path: playList
class _TranslationsPlayListZhTw extends TranslationsPlayListEn {
	_TranslationsPlayListZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get myPlayList => '我的播放清單';
	@override String get friendlyTips => '友情提示';
	@override String get dearUser => '親愛的使用者';
	@override String get iwaraPlayListSystemIsNotPerfectYet => 'iwara的播放清單系統目前還不太完善';
	@override String get notSupportSetCover => '不支援設定封面';
	@override String get notSupportDeleteList => '無法刪除播放清單';
	@override String get notSupportSetPrivate => '無法設為私密';
	@override String get yesCreateListWillAlwaysExistAndVisibleToEveryone => '沒錯...建立的播放清單會一直存在且對所有人可見';
	@override String get smallSuggestion => '小建議';
	@override String get useLikeToCollectContent => '如果您比較注重隱私，建議使用"按讚"功能來收藏內容';
	@override String get welcomeToDiscussOnGitHub => '如果你有其他建議或想法，歡迎來 GitHub 討論！';
	@override String get iUnderstand => '明白了';
	@override String get searchPlaylists => '搜尋播放清單...';
	@override String get newPlaylistName => '新播放清單名稱';
	@override String get createNewPlaylist => '建立新播放清單';
	@override String get videos => '影片';
}

// Path: search
class _TranslationsSearchZhTw extends TranslationsSearchEn {
	_TranslationsSearchZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get googleSearchScope => '搜尋範圍';
	@override String get searchTags => '搜尋標籤...';
	@override String get contentRating => '內容分級';
	@override String get removeTag => '移除標籤';
	@override String get pleaseEnterSearchContent => '請輸入搜尋內容';
	@override String get exactMatch => '精確匹配';
	@override String get exactMatchOnHint => '正按整個詞精確匹配，並額外搜尋中文與日文標題。點一下改回鬆散搜尋。';
	@override String get exactMatchOffHint => '正在鬆散匹配——iwara 會把詞拆開。點一下改成精確匹配整個詞。';
	@override String get tagExpansion => '依標籤補搜';
	@override String tagExpansionOnHint({required Object tags}) => '同時依標籤「${tags}」及其日文、英文名搜尋——很多作品的標題裡根本沒有你搜的這個詞。';
	@override String tagExpansionOffHint({required Object tags}) => '只搜尋你輸入的原文。開啟後會同時依標籤「${tags}」及其各語言名稱搜尋。';
	@override String get searchHistory => '搜尋歷史';
	@override String get searchSuggestion => '搜尋建議';
	@override String get usedTimes => '使用次數';
	@override String get lastUsed => '最後使用';
	@override String get noSearchHistoryRecords => '沒有搜尋歷史';
	@override String get clearSearchHistoryConfirm => '確定要清除所有搜尋歷史嗎？此操作無法復原。';
	@override String notSupportCurrentSearchType({required Object searchType}) => '目前尚未支援此搜尋類型 ${searchType}，敬請期待';
	@override String get searchResult => '搜尋結果';
	@override String unsupportedSearchType({required Object searchType}) => '不支援的搜尋類型: ${searchType}';
	@override String get googleSearch => 'Google搜尋';
	@override String googleSearchHint({required Object webName}) => '${webName} 的搜尋功能不好用？嘗試Google搜尋！';
	@override String get googleSearchDescription => '借助Google搜尋的 :site 搜尋運算符，您可以透過外部引擎來對站內的內容進行檢索，此功能在搜尋 影片、圖庫、播放清單、使用者 時非常有用。';
	@override String get googleSearchKeywordsHint => '輸入要搜尋的關鍵字';
	@override String get openLinkJump => '打開連結跳轉';
	@override String get googleSearchButton => 'Google搜尋';
	@override String get pleaseEnterSearchKeywords => '請輸入搜尋關鍵字';
	@override String get googleSearchQueryCopied => '搜尋語句已複製到剪貼簿';
	@override String googleSearchBrowserOpenFailed({required Object error}) => '無法打開瀏覽器: ${error}';
	@override String get searchRequestTimeout => '請求逾時，請稍後重試';
	@override String get searchCannotConnectToServer => '無法連接到伺服器，請檢查網路連線';
	@override String get searchNetworkError => '網路連線失敗，請檢查網路設定或稍後重試';
	@override String get searchFailedPleaseRetry => '搜尋失敗，請稍後重試';
}

// Path: mediaList
class _TranslationsMediaListZhTw extends TranslationsMediaListEn {
	_TranslationsMediaListZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get personalIntroduction => '個人簡介';
}

// Path: settings
class _TranslationsSettingsZhTw extends TranslationsSettingsEn {
	_TranslationsSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get listViewMode => '列表顯示模式';
	@override String get previewEffect => '預覽效果';
	@override String get useTraditionalPaginationMode => '使用傳統分頁模式';
	@override String get useTraditionalPaginationModeDesc => '開啟後列表將使用傳統分頁模式，關閉則使用瀑布流模式。重新渲染頁面或重啟應用後生效';
	@override String get showVideoProgressBottomBarWhenToolbarHidden => '顯示底部進度條';
	@override String get showVideoProgressBottomBarWhenToolbarHiddenDesc => '此設定決定是否在工具列隱藏時顯示底部進度條';
	@override String get seekPreviewSize => '進度預覽視窗大小';
	@override String get seekPreviewSizeDesc => '進度條上方那扇預覽視窗的大小。它本來就會跟著播放器大小與影片比例走，這裡只是再調大或調小一些';
	@override String get seekPreviewSizeSmall => '小';
	@override String get seekPreviewSizeStandard => '標準';
	@override String get seekPreviewSizeLarge => '大';
	@override String get seekPreviewSizeStandardDesc => '依播放器與影片自動推算出的大小';
	@override String get showFullscreenUpNextHint => '顯示「接著看」入口';
	@override String get showFullscreenUpNextHintDesc => '在播放器右緣顯示一枚把手，用來開啟影片池抽屜（來源 / 播放清單 / 稍後再看）。關掉之後就沒有其他入口了。';
	@override String get basicSettings => '基礎設定';
	@override String get personalizedSettings => '個性化設定';
	@override String get otherSettings => '其他設定';
	@override String get searchConfig => '搜尋設定';
	@override String get thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain => '此設定將決定您之後播放影片時是否會沿用之前的設定。';
	@override String get playControl => '播放控制';
	@override String get playbackSpeedSettings => '播放與倍速';
	@override String get playbackBehaviorSettings => '播放行為';
	@override String get enhancementSettings => '劇院與畫質增強';
	@override String get fastForwardTime => '快進時間';
	@override String get fastForwardTimeMustBeAPositiveInteger => '快進時間必須是正整數。';
	@override String get rewindTime => '快退時間';
	@override String get rewindTimeMustBeAPositiveInteger => '快退時間必須是正整數。';
	@override String get longPressPlaybackSpeed => '長按播放倍速';
	@override String get longPressPlaybackSpeedMustBeAPositiveNumber => '長按播放倍速必須是正數。';
	@override String get defaultPlaybackSpeed => '預設播放倍速';
	@override String get rememberPlaybackSpeed => '記住播放倍速';
	@override String get rememberPlaybackSpeedDesc => '開啟後，在播放器中調整的倍速會自動儲存為預設倍速，並套用到後續播放的新影片。';
	@override String get repeat => '循環播放';
	@override String get renderVerticalVideoInVerticalScreen => '全螢幕播放時以直向模式呈現直向影片';
	@override String get thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen => '此設定將決定當您在全螢幕播放時，是否以直向模式呈現直向影片。';
	@override String get rememberVolume => '記住音量';
	@override String get thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain => '此設定將決定當您之後播放影片時，是否會保留先前的音量設定。';
	@override String get rememberBrightness => '記住亮度';
	@override String get thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain => '此設定將決定當您之後播放影片時，是否會保留先前的亮度設定。';
	@override String get playControlArea => '播放控制區域';
	@override String get leftAndRightControlAreaWidth => '左右控制區域寬度';
	@override String get thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer => '此設定將決定播放器左右兩側控制區域的寬度。';
	@override String get proxyAddressCannotBeEmpty => '代理伺服器地址不能為空。';
	@override String get invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort => '無效的代理伺服器地址格式，請使用 IP:埠 或 域名:埠 格式。';
	@override String get proxyNormalWork => '代理伺服器正常工作。';
	@override String testProxyFailedWithStatusCode({required Object code}) => '代理請求失敗，狀態碼: ${code}';
	@override String testProxyFailedWithException({required Object exception}) => '代理請求出錯: ${exception}';
	@override String get proxyConfig => '代理設定';
	@override late final _TranslationsSettingsProxyEditorZhTw proxyEditor = _TranslationsSettingsProxyEditorZhTw._(_root);
	@override String get thisIsHttpProxyAddress => '此為 HTTP 代理伺服器地址';
	@override String get checkProxy => '檢查代理';
	@override String get proxyAddress => '代理地址';
	@override String get pleaseEnterTheUrlOfTheProxyServerForExample1270018080 => '請輸入代理伺服器的 URL，例如 127.0.0.1:8080';
	@override String get enableProxy => '啟用代理';
	@override String get left => '左側';
	@override String get middle => '中間';
	@override String get right => '右側';
	@override String get playerSettings => '播放器設定';
	@override String get networkSettings => '網路設定';
	@override String get customizeYourPlaybackExperience => '自訂您的播放體驗';
	@override String get chooseYourFavoriteAppAppearance => '選擇您喜愛的應用程式外觀';
	@override String get configureYourProxyServer => '配置您的代理伺服器';
	@override String get settings => '設定';
	@override String get themeSettings => '主題設定';
	@override String get followSystem => '跟隨系統';
	@override String get lightMode => '淺色模式';
	@override String get darkMode => '深色模式';
	@override String get presetTheme => '預設主題';
	@override String get basicTheme => '基礎主題';
	@override String get needRestartToApply => '需要重啟應用以應用設定';
	@override String get themeNeedRestartDescription => '主題設定需要重啟應用以應用設定';
	@override String get about => '關於';
	@override String get diagnosticsAndFeedback => '診斷與回饋';
	@override String get currentVersion => '目前版本';
	@override String get latestVersion => '最新版本';
	@override String get checkForUpdates => '檢查更新';
	@override String get update => '更新';
	@override String get newVersionAvailable => '發現新版本';
	@override String get projectHome => '開源地址';
	@override String get release => '版本發布';
	@override String get issueReport => '問題回報';
	@override String get openSourceLicense => '開源許可';
	@override String get checkForUpdatesFailed => '檢查更新失敗，請稍後重試';
	@override String get autoCheckUpdate => '自動檢查更新';
	@override String get updateContent => '更新內容';
	@override String get releaseDate => '發布日期';
	@override String get ignoreThisVersion => '忽略此版本';
	@override String get forceUpdateTip => '此版本為強制更新，請盡快更新到最新版本';
	@override String get viewChangelog => '查看更新日誌';
	@override String get alreadyLatestVersion => '已是最新版本';
	@override String get appSettings => '應用設定';
	@override String get configureYourAppSettings => '配置您的應用程式設定';
	@override String get history => '歷史記錄';
	@override String get autoRecordHistory => '自動記錄歷史記錄';
	@override String get autoRecordHistoryDesc => '自動記錄您觀看過的影片和圖庫等資訊';
	@override String get autoDeleteHistory => '自動清理歷史紀錄';
	@override String get autoDeleteHistoryDesc => '啟動時自動刪除超過保留天數的瀏覽紀錄（預設關閉）';
	@override String get autoDeleteHistoryDays => '保留天數';
	@override String autoDeleteHistoryDaysValue({required Object num}) => '保留最近 ${num} 天';
	@override String get autoDeleteHistoryDaysInvalid => '請輸入有效的天數（至少 1 天）';
	@override String get showUnprocessedMarkdownText => '顯示未處理文字';
	@override String get showUnprocessedMarkdownTextDesc => '顯示Markdown的原始文字';
	@override String get markdown => 'Markdown';
	@override String get activeBackgroundPrivacyMode => '隱私模式';
	@override String get activeBackgroundPrivacyModeDesc => '禁止截圖與錄影，並在切到背景時隱藏畫面';
	@override String get activeBackgroundPrivacyModeDescNonAndroid => '切到背景時隱藏畫面（目前平台無法阻止截圖）';
	@override String get activeBackgroundPrivacyModeDescScreenshotOnly => '禁止截圖與錄影';
	@override String get privacy => '隱私';
	@override String get appLock => '應用程式鎖';
	@override String get appLockEnabled => '啟用應用程式鎖';
	@override String get appLockEnabledDesc => '開啟應用程式時需要使用 PIN 或生物辨識，並自動隱藏背景畫面';
	@override String get appLockEnabledSummary => '已開啟 · PIN 保護';
	@override String get appLockDisabledSummary => '未開啟';
	@override String get appLockTimeout => '離開應用程式後鎖定';
	@override String get appLockTimeoutDesc => '應用程式進入背景多久後需要重新驗證';
	@override String get appLockAfterScreenOff => '鎖定螢幕後鎖定';
	@override String get appLockAfterScreenOffDesc => '系統鎖定螢幕後，再次進入應用程式時需要重新驗證';
	@override String get appLockTimeoutDisabled => '停用';
	@override String get appLockImmediately => '立即';
	@override String appLockSeconds({required Object seconds}) => '${seconds} 秒';
	@override String appLockMinutes({required Object minutes}) => '${minutes} 分鐘';
	@override String get appLockUseBiometrics => '使用生物辨識';
	@override String get appLockUseBiometricsDesc => '使用指紋或臉部辨識解鎖';
	@override String get appLockBiometricsUnavailable => '此裝置沒有可用的生物辨識';
	@override String get appLockSetPin => '設定 PIN';
	@override String get appLockEnterPin => '輸入 PIN';
	@override String get appLockConfirmPin => '確認 PIN';
	@override String get appLockCurrentPin => '輸入目前 PIN';
	@override String get appLockNewPin => '輸入新 PIN';
	@override String get appLockPinRequirements => 'PIN 必須為 4–8 位數字';
	@override String get appLockPinsDoNotMatch => '兩次輸入的 PIN 不一致';
	@override String get appLockInvalidPin => 'PIN 錯誤';
	@override String get appLockSetupFailed => '無法安全儲存 PIN';
	@override String get appLockDisable => '輸入 PIN 以關閉應用程式鎖';
	@override String get appLockChangePin => '修改 PIN';
	@override String get appLockNow => '立即鎖定';
	@override String get appLockUnlock => '解鎖';
	@override String get appLockLockedTitle => '已鎖定';
	@override String get appLockLockedDesc => '請驗證身分以繼續使用';
	@override String get appLockAuthenticateReason => '驗證身分以解鎖';
	@override String get appLockEnableBiometricsReason => '驗證身分以啟用生物解鎖';
	@override String get appLockBiometricFailed => '未能完成生物驗證';
	@override String appLockTooManyAttempts({required Object seconds}) => '嘗試次數過多，請在 ${seconds} 秒後重試';
	@override String get appLockCredentialUnavailableTitle => '無法讀取應用鎖憑證';
	@override String get appLockCredentialUnavailableDesc => '系統安全儲存暫時不可用或憑證已損毀。應用保持鎖定狀態。可以先重試；若始終失敗，可以重置應用鎖——重置會關閉應用鎖並清除已儲存的 PIN。';
	@override String get appLockRetry => '重試';
	@override String get appLockReset => '重置應用鎖';
	@override String get appLockResetAction => '重置';
	@override String get appLockResetConfirmTitle => '重置應用鎖？';
	@override String get appLockResetConfirmDesc => '將關閉應用鎖並清除已儲存的 PIN 與生物驗證設定。之後可以重新設定。';
	@override String get appLockRetrySucceeded => '已重新讀取到憑證，請輸入 PIN';
	@override String get appLockRetryFailed => '仍然無法讀取憑證';
	@override String get forum => '論壇';
	@override String get news => '新聞';
	@override String get community => '社群';
	@override String get disableForumReplyQuote => '停用論壇回覆引用';
	@override String get disableForumReplyQuoteDesc => '停用論壇回覆時攜帶被回覆樓層資訊';
	@override String get theaterMode => '劇院模式';
	@override String get theaterModeDesc => '畫面四周的黑邊會透出目前畫面的柔光，隨影片變化';
	@override String get appLinks => '應用連結';
	@override String get defaultBrowser => '預設瀏覽';
	@override String get defaultBrowserDesc => '請在系統設定中打開預設連結配置項，並添加iwara.tv網站連結';
	@override String get themeMode => '主題模式';
	@override String get themeModeDesc => '此配置決定應用的主題模式';
	@override String get glassQuality => '渲染畫質';
	@override String get glassQualityAuto => '自動';
	@override String get glassQualityAutoDesc => '依據影格耗時調整畫質，折射效果可能隨之變化';
	@override String get glassQualityStandard => '流暢';
	@override String get glassQualityPremium => '完整折射';
	@override String get glassPreview => '預覽';
	@override String get glassOpacity => '不透明度';
	@override String get glassBlur => '背景模糊（sigma）';
	@override String get glassTargetNav => '導航';
	@override String get glassTargetMenu => '選單';
	@override String get glassThickness => '透鏡厚度';
	@override String get glassRefractiveIndex => '折射率';
	@override String get glassLightIntensity => '高光強度';
	@override String get glassSaturation => '背景飽和度';
	@override String get glassChromaticAberration => '色散強度';
	@override String get glassShadows => '投影';
	@override String get glassResetParameters => '還原玻璃預設參數';
	@override String get glassEffect => '介面材質';
	@override String get glassEffectDesc => '決定全域介面材質（頂欄膠囊、選單、彈窗按鈕、底部導覽列）';
	@override String get liquidGlassEffect => '液態玻璃';
	@override String get liquidGlassEffectDesc => '可調底色、折射與模糊，保留液態互動效果';
	@override String get plainGlassEffect => 'Material';
	@override String get plainGlassEffectDesc => '標準 Material 3 介面：不透明、無模糊、無陰影，效能與續航最好';
	@override String get glassEffectIntroTitle => '挑一套介面材質';
	@override String get glassEffectIntroContent => '現在頂欄、底欄與選單用的是液態玻璃（真實的模糊與折射）。若在裝置上覺得卡頓或偏好簡潔，可以現在換成 Material（不透明、無模糊、無陰影）。';
	@override String get glassEffectIntroHint => '之後隨時可以在「設定 → 主題設定 → 介面材質」裡修改。';
	@override String get glassEffectIntroDone => '就這樣';
	@override String get dynamicColor => '動態顏色';
	@override String get dynamicColorDesc => '此配置決定應用是否使用動態顏色';
	@override String get useDynamicColor => '使用動態顏色';
	@override String get useDynamicColorDesc => '此配置決定應用是否使用動態顏色';
	@override String get presetColors => '預設顏色';
	@override String get customColors => '自訂顏色';
	@override String get customColorsDisabledByDynamicColor => '已開啟動態顏色，預設/自訂顏色暫不可用，請先關閉動態顏色';
	@override String get pickColor => '選擇顏色';
	@override String get cancel => '取消';
	@override String get confirm => '確認';
	@override String get noCustomColors => '沒有自訂顏色';
	@override String get recordAndRestorePlaybackProgress => '記錄和復原播放進度';
	@override String get autoPlayVideoOnFirstEnter => '首次進入頁面自動播放影片';
	@override String get autoPlayVideoOnFirstEnterDesc => '此設定決定首次進入影片頁面時是否自動開始播放影片。';
	@override String get autoEnterFullscreen => '自動進入全螢幕';
	@override String get autoEnterFullscreenDesc => '播放器在什麼時候自己進入全螢幕。私密／已刪除影片、外站影片以及子母畫面期間始終不會進入';
	@override String get autoEnterFullscreenOff => '關閉';
	@override String get autoEnterFullscreenOffDesc => '不自動進入全螢幕';
	@override String get autoEnterFullscreenOnPlaybackStart => '播放時再進入';
	@override String get autoEnterFullscreenOnPlaybackStartDesc => '播放真正開始的那一刻進入全螢幕';
	@override String get autoEnterFullscreenOnDetailPageEnter => '進入詳情頁便進入';
	@override String get autoEnterFullscreenOnDetailPageEnterDesc => '開啟影片頁面就進入全螢幕，不等播放開始';
	@override String get autoEnterFullscreenKind => '全螢幕類型';
	@override String get autoEnterFullscreenKindDesc => '自動進入哪一種全螢幕。僅桌面端';
	@override String get autoEnterFullscreenKindSystem => '系統全螢幕';
	@override String get autoEnterFullscreenKindSystemDesc => '讓視窗管理員把視窗變成全螢幕';
	@override String get autoEnterFullscreenKindApp => '應用全螢幕';
	@override String get autoEnterFullscreenKindAppDesc => '視窗大小不變，整個應用變成播放器';
	@override String get autoEnterPipOnLeave => '回桌面自動進小窗';
	@override String get autoEnterPipOnLeaveDesc => '在影片詳情頁或全螢幕播放時，回到桌面或切到別的應用會自動縮成小窗。暫停時不會；開著應用鎖或後台隱私模式時也不會';
	@override String get signature => '小尾巴';
	@override String get enableSignature => '小尾巴啟用';
	@override String get enableSignatureDesc => '此配置決定回覆時是否自動添加小尾巴';
	@override String get enterSignature => '輸入小尾巴';
	@override String get editSignature => '編輯小尾巴';
	@override String get signatureContent => '小尾巴內容';
	@override String get signaturePreview => '效果預覽';
	@override String get signatureSampleBody => '這裡是你寫的正文';
	@override String get signatureRegenerate => '換一句';
	@override String get signatureNotSet => '尚未設定';
	@override String get signatureRuleHint => '小尾巴會跟在正文後面，中間自動隔一條分隔線——分隔線由應用程式產生，你只需要寫下面這句話。';
	@override String get signatureInsertVariable => '插入變數';
	@override String get varDate => '日期';
	@override String get varTime => '時間';
	@override String get varDatetime => '日期時間';
	@override String get varWeekday => '星期';
	@override String get varPlatform => '平台';
	@override String get varPick => '隨機一句';
	@override String get varTitle => '標題';
	@override String get varAuthor => '作者';
	@override String get varTags => '標籤';
	@override String get varSection => '所在分區';
	@override String get varReplyTo => '回覆對象';
	@override String get varPlaytime => '播放進度';
	@override String get signatureContextGroup => '上下文變數';
	@override String get signatureContextHint => '值來自你發這條內容時所在的頁面：影片頁給得出標題、作者、標籤和播放進度，論壇給得出分區和樓層。右邊是示範值，填不出的那一段發出去時會自己消失。';
	@override String get signatureContextValue => '看頁面而定';
	@override String get varFloor => '樓層';
	@override String get varDuration => '影片長度';
	@override String get signatureRecipesHint => '不知道寫什麼？點一條直接用，再照著改。下面顯示的就是它發出去的樣子。';
	@override String get recipeWatchingName => '正在看什麼';
	@override String get recipeWatchingTemplate => '正在看《%title%》 · %date%';
	@override String get recipeTimestampName => '看到這裡';
	@override String get recipeTimestampTemplate => '看到 %playtime% / %duration%';
	@override String get recipeHitokotoName => '今日一言';
	@override String get recipeHitokotoTemplate => '今日一言：%hitokoto%';
	@override String get recipeAiName => '讓 AI 現寫';
	@override String get recipeAiTemplate => '%ai_hitokoto%';
	@override String get recipeReplyName => '回覆時報個到';
	@override String get recipeReplyTemplate => '回 %reply_to% · 發自 %platform%';
	@override String get recipeMoodName => '隨機換著說';
	@override String get recipeMoodTemplate => '今天心情：%pick:好|普通|不想說%';
	@override String get signatureRecipesTitle => '範例';
	@override String get signatureRecipesMore => '更多範例';
	@override String get signatureSceneVideo => '在影片頁';
	@override String get signatureSceneForum => '在論壇';
	@override String get signatureSceneAuthor => '在作者頁';
	@override String get signatureSceneNone => '沒有上下文';
	@override String get signatureSceneFromHistory => '示範內容取自你最近看過的那條。真正發送時用的是你當時所在的頁面。';
	@override String get signatureSceneFromDemo => '還沒有瀏覽記錄，先拿一條示範內容頂著。真正發送時用的是你當時所在的頁面。';
	@override String get signatureDemoVideoTitle => '月光下的旋轉';
	@override String get signatureDemoAuthor => 'Hoshino';
	@override String get signatureDemoTags => 'mmd 4k 60fps';
	@override String get signatureDemoThreadTitle => '求一個畫質設定的建議';
	@override String get signatureDemoSection => '綜合討論';
	@override String get signatureDemoQuote => '慢慢來，比較快。';
	@override String get signatureDemoAiQuote => '三分半那個轉身，值回票價。';
	@override String get signatureRecipeGroupWatching => '看影片時';
	@override String get signatureRecipeGroupReplying => '回覆別人時';
	@override String get signatureRecipeGroupForum => '逛論壇時';
	@override String get signatureRecipeGroupDaily => '每天換一句';
	@override String get signatureRecipeGroupAi => '交給 AI 寫';
	@override String get recipeAuthorTagsName => '作者和標籤';
	@override String get recipeAuthorTagsTemplate => '%author% · %tags%';
	@override String get recipeFloorName => '回某一樓';
	@override String get recipeFloorTemplate => '%floor% 樓路過 · 回 %reply_to%';
	@override String get recipeSectionName => '說清在哪個版塊';
	@override String get recipeSectionTemplate => '來自「%section%」';
	@override String get recipeDailyName => '日期加一言';
	@override String get recipeDailyTemplate => '%date% %weekday% · %hitokoto%';
	@override String get signatureSources => '資料來源';
	@override String get signatureAutoTranslate => '翻譯成我的語言';
	@override String get signatureAutoTranslateDesc => '一言這類資料來源目前只有中文。開著的話，取回來的句子會在送出前先翻譯一遍。';
	@override String get signatureWizardTitle => '接一個資料來源';
	@override String get signatureWizardUrlTitle => '介面網址';
	@override String get signatureWizardUrlHint => '填一個打開後會回傳一句話的網址。點下面的按鈕會真的請求一次，看看它回傳什麼。';
	@override String get signatureWizardFetch => '請求一次';
	@override String get signatureWizardSkipTest => '跳過，只改名稱';
	@override String get signatureWizardPickTitle => '挑一段內容';
	@override String get signatureWizardPickHint => '這是剛才那個介面回傳的東西。點中哪一條，小尾巴裡就顯示哪一條。';
	@override String get signatureWizardPickPlainHint => '這個介面直接回傳了一段文字，整段就是要顯示的內容。';
	@override String get signatureWizardWholeBody => '整段內容';
	@override String get signatureWizardNameTitle => '取個名稱';
	@override String get signatureWizardNameHint => '名稱只是方便你自己辨認。下面那個引用名稱，才是小尾巴裡用來指向它的詞。';
	@override String get signatureWizardNext => '下一步';
	@override String get signatureWizardDone => '完成';
	@override String get signatureWizardStripHtml => '去掉 HTML 標籤';
	@override String get signatureWizardAdvanced => '進階：用正規表示式擷取';
	@override String get signatureWizardExtractHint => '正規表示式，取第一個擷取群組';
	@override String get signatureWizardExtractMissed => '這條規則沒有比對到，先按原樣使用';
	@override String get signatureWizardChooseTitle => '挑一個';
	@override String get signatureWizardChooseHint => '點現成的那幾條就用上了。也可以填自己的介面網址。';
	@override String get signatureWizardCustomSource => '自己填介面網址';
	@override String get signatureWizardWithOrigin => '帶上出處';
	@override String get signatureWizardRandomItem => '每次隨機取一條';
	@override String get signatureWizardSuffixTitle => '再接一段';
	@override String get signatureWizardSuffixNone => '不接';
	@override String get signatureOptFlavor => '內容';
	@override String get signatureOptFlavorAny => '不限';
	@override String get signatureOptFlavorOtaku => '二次元';
	@override String get signatureOptFlavorLiterary => '文學詩詞';
	@override String get signatureOptFlavorMeme => '網路流行';
	@override String get signatureOptLength => '長度';
	@override String get signatureOptLengthAny => '不限';
	@override String get signatureOptLengthShort => '只要短句';
	@override String get signatureRestoreDefault => '恢復預設';
	@override String get signatureSourceHitokoto => '一言';
	@override String get signatureAiSourceName => 'AI 一言';
	@override String get signatureEditTextHint => '這是這則留言裡已經寫好的小尾巴——一言、日期這會兒都只是普通文字，隨便改。清空就是不要小尾巴了。';
	@override String signatureResolving({required Object name}) => '正在產生${name}…';
	@override String get signaturePendingValue => '（發送時產生）';
	@override String get signatureAiHint => '由 AI 現寫的一句話，每則留言都是新的，用的是你設定好的 AI 供應商。點開能看到它拿得到哪些資訊，並告訴它要寫什麼。';
	@override String get signatureAiUnavailable => '還沒配 AI 供應商，所以它暫時不會出現在變數面板裡。';
	@override String get signaturePromptReset => '恢復預設';
	@override String get signaturePromptTry => '試一下';
	@override String get signaturePromptEdited => '改過';
	@override String get signatureAiSheetTitle => 'AI 一言怎麼寫';
	@override String get signatureAiSeeTitle => 'AI 看得到什麼';
	@override String get signatureAiFactUnavailable => '這裡給不出';
	@override String get signatureAiFactTapHint => '點一項就把它插進下面的要求裡。';
	@override String get signatureAiReadReply => '讓它讀對方的原文';
	@override String get signatureAiReadReplyDesc => '回覆別人時，把對方那則留言的內容也給它看。預設關閉：那是別人寫的字。';
	@override String signatureAiCannotSee({required Object items}) => '看不到：${items}';
	@override String get signatureAiCannotSeeDraft => '你正在寫的內容';
	@override String get signatureAiCannotSeeReply => '對方的原文';
	@override String get signatureAiCannotSeeAccount => '你的帳號資訊';
	@override String get signatureAiPrivacy => '看得到的這些只會傳給你在 AI 設定裡配置的供應商。';
	@override String get signatureAiWhatTitle => '你想讓它寫什麼';
	@override String get signatureAiWhatHint => '用你自己的話寫一兩句就好。點上面的標籤能插進來，這個場合給不出的會自己消失。';
	@override String signatureAiWhatPreview({required Object scene}) => '代入「${scene}」後';
	@override String get signatureAiDefaultInstruction => '用一句話接著我在看的東西隨口感慨一下，別複述標題。';
	@override String get signatureAiFormatTitle => '格式';
	@override String get signatureAiFormatFixed => '只寫一行 · 不帶引號 · 不帶署名';
	@override String get signatureAiLength => '長短';
	@override String get signatureAiLengthShort => '短 · 約 15 字';
	@override String get signatureAiLengthMedium => '中 · 約 30 字';
	@override String get signatureAiLengthLong => '長 · 約 60 字';
	@override String get signatureAiLanguage => '語言';
	@override String get signatureAiLanguageUi => '跟介面';
	@override String get signatureAiLanguageDraft => '跟內文';
	@override String get signatureAiLanguageDraftHint => '看你這則留言寫的是哪種文字就用哪種。內文本身不會傳給 AI；看不出來時跟介面。';
	@override String get signatureAiAllowEmoji => '允許 emoji';
	@override String get signatureAiRecipesTitle => '玩法';
	@override String get signatureAiRecipesHint => '點一張就換成它的要求，再照著改。下面那句是寫好的示例，想看真的就點「試一下」。';
	@override String get signatureAiExample => '示例';
	@override String get signatureAiRecipeNeedsReply => '要先打開上面的「讓它讀對方的原文」';
	@override String get signatureAiTryTitle => '試一下';
	@override String signatureAiTryEmpty({required Object scene}) => '還沒試過。會按「${scene}」的情境寫一句。';
	@override String get signatureAiTryNeedsProvider => '設定好 AI 供應商之後才能試。';
	@override String get signatureAiWireTitle => '這次 AI 實際收到的';
	@override String get signatureAiWireSystem => '系統提示詞（由上面的格式產生）';
	@override String get signatureAiWireUser => '使用者訊息（看得到的 + 你的要求）';
	@override String get signatureDemoReplyText => '這次的運鏡比上一部順多了，燈光是不是也換過了？';
	@override String get aiRecipeFeelName => '一句看後感';
	@override String get aiRecipeFeelInstruction => '寫一句像剛看完《%title%》隨口冒出來的感慨，別複述標題。';
	@override String get aiRecipeFeelExample => '看完才發現，原來夏天也能拍得這麼安靜。';
	@override String get aiRecipeRoastName => '毒舌吐槽標題';
	@override String get aiRecipeRoastInstruction => '毒舌吐槽一下《%title%》這個標題，損一點但別真的刻薄。';
	@override String get aiRecipeRoastExample => '標題取得比內容本身還大膽。';
	@override String get aiRecipePraiseName => '彩虹屁誇作者';
	@override String get aiRecipePraiseInstruction => '用一句彩虹屁誇誇 %author%，誇得具體一點，別直接喊名字。';
	@override String get aiRecipePraiseExample => '這手速跟審美，看起來都不像地球人。';
	@override String get aiRecipeHaikuName => '五七五俳句';
	@override String get aiRecipeHaikuInstruction => '照著《%title%》寫一句五七五節奏的俳句，三段之間用「/」隔開。';
	@override String get aiRecipeHaikuExample => '風扇轉不停 / 螢幕的光落在臉上 / 夜又深一寸';
	@override String get aiRecipeChuuniName => '中二台詞';
	@override String get aiRecipeChuuniInstruction => '寫一句中二動漫角色會喊出來的台詞，和 %tags% 沾點邊。';
	@override String get aiRecipeChuuniExample => '這份熱度，我全部接下了。';
	@override String get aiRecipeAcrosticName => '標籤藏頭';
	@override String get aiRecipeAcrosticInstruction => '把 %tags% 裡的詞依序藏進句子裡，寫成一句通順的話。';
	@override String get aiRecipeAcrosticExample => '夢裡都是這個調調，4K 也裝不下這份心動。';
	@override String get aiRecipeGreetName => '按時段問候';
	@override String get aiRecipeGreetInstruction => '現在是 %time%，按這個時段打個招呼，再順口感慨一句。';
	@override String get aiRecipeGreetExample => '凌晨兩點還在刷，看來今晚又不打算睡了。';
	@override String get aiRecipeEchoName => '接對方的梗';
	@override String get aiRecipeEchoInstruction => '接住 %reply_to% 剛才說的話，順著往下補一句梗。';
	@override String get aiRecipeEchoExample => '你說得對，但我已經循環第三遍了。';
	@override String get signatureVariablesGroup => '內建變數';
	@override String get signatureNeedsNetwork => '需要連網';
	@override String get signatureBuiltinSource => '內建';
	@override String get signatureSourceIdReserved => '這個名稱被內建變數佔用了';
	@override String get signatureSourcesTitle => '自訂資料來源';
	@override String get signatureSourcesHint => '填一個會回傳一句話的介面網址，就能把它接進小尾巴。';
	@override String get signatureSourcesEmpty => '還沒有資料來源';
	@override String get signatureAddSource => '新增';
	@override String get signatureEditSource => '編輯資料來源';
	@override String get signatureSourceName => '名稱';
	@override String get signatureSourceId => '引用名稱';
	@override String get signatureSourceIdHint => '小尾巴裡用這個名稱引用它';
	@override String get signatureSourceUrl => '介面網址';
	@override String get signatureSourcePath => '取值路徑';
	@override String get signatureSourcePathHint => '留空表示整個回傳內容就是那句話；填 data.text 表示取 JSON 裡的那個欄位。';
	@override String get signatureSourceTest => '測試';
	@override String get signatureSourceTestOk => '取到了';
	@override String get signatureSourceTestFailed => '什麼也沒取到';
	@override String get signatureSourceIdInvalid => '引用名稱只能用小寫字母、數字和底線';
	@override String get signatureSourceIdDuplicate => '這個引用名稱已經被用了';
	@override String get signatureSourceUrlRequired => '請填介面網址';
	@override String get exportConfig => '匯出應用配置';
	@override String get exportConfigDesc => '將設定與歷史紀錄（瀏覽紀錄、播放進度、收藏等）匯出為文件，可用於備份或同步到其他裝置。不包含下載任務。';
	@override String get importConfig => '匯入應用配置';
	@override String get importConfigDesc => '從文件匯入應用配置';
	@override String get exportConfigSuccess => '配置匯出成功！';
	@override String get exportConfigFailed => '配置匯出失敗';
	@override String get importConfigSuccess => '配置匯入成功！';
	@override String get importConfigFailed => '配置匯入失敗';
	@override String get exportIncludeSensitive => '包含敏感資訊';
	@override String get exportIncludeSensitiveDesc => '包含 API 金鑰、工作階段權杖與代理位址。僅在備份到自己的裝置時開啟。';
	@override String get importConfigOverwriteWarning => '匯入會覆蓋目前的設定與歷史紀錄（瀏覽紀錄、播放進度、收藏等），確定要繼續嗎？';
	@override String get importConfigRestartTitle => '匯入成功';
	@override String get importConfigRestartContent => '設定已匯入。請完全關閉並重新開啟應用程式，所有變更才會生效。';
	@override String get historyUpdateLogs => '歷代更新日誌';
	@override String get noUpdateLogs => '未獲取到更新日誌';
	@override String get versionLabel => '版本: {version}';
	@override String get releaseDateLabel => '發布日期: {date}';
	@override String get noChanges => '暫無更新內容';
	@override String get interaction => '互動';
	@override String get enableVibration => '啟用震動';
	@override String get enableVibrationDesc => '啟用應用互動時的震動回饋';
	@override String get defaultKeepVideoToolbarVisible => '保持工具列常駐';
	@override String get defaultKeepVideoToolbarVisibleDesc => '此設定決定首次進入影片頁面時是否保持工具列常駐顯示。';
	@override String get theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt => '行動端開啟劇院模式可能會造成性能問題，可酌情開啟。';
	@override String get fullscreenOrientation => '豎屏進入全螢幕後的螢幕方向';
	@override String get fullscreenOrientationDesc => '此設定決定豎屏進入全螢幕時螢幕的預設方向（僅行動端有效）';
	@override String get fullscreenOrientationLeftLandscape => '左側橫螢幕';
	@override String get fullscreenOrientationRightLandscape => '右側橫螢幕';
	@override String get screenFit => '畫面尺寸';
	@override String get screenFitDesc => '選擇視頻畫面在播放區域內的顯示方式。';
	@override String get rememberScreenFit => '記住畫面尺寸';
	@override String get rememberScreenFitDesc => '開啟後，之後開啟的視頻會沿用目前選擇。';
	@override String get screenFitFit => '適應';
	@override String get screenFitFitDesc => '保持比例完整顯示畫面';
	@override String get screenFitStretch => '拉伸';
	@override String get screenFitStretchDesc => '鋪滿播放區域，畫面可能變形';
	@override String get screenFitCover => '填充';
	@override String get screenFitCoverDesc => '保持比例鋪滿播放區域，超出部分將被裁剪';
	@override String get screenFitRatioDesc => '強制按該比例拉伸顯示，畫面可能變形';
	@override String get jumpLink => '跳轉連結';
	@override String get language => '語言';
	@override String get languageNativeName => '繁體中文';
	@override String get followSystemLanguage => '跟隨系統';
	@override String get languageChangedMessage => '語言切換成功，部分功能需重啟應用生效';
	@override String get languageChanged => '語言設定已更改，請重新啟動應用以生效。';
	@override late final _TranslationsSettingsKeybindingZhTw keybinding = _TranslationsSettingsKeybindingZhTw._(_root);
	@override String get gestureControl => '手勢控制';
	@override String get leftDoubleTapRewind => '左側雙擊後退';
	@override String get rightDoubleTapFastForward => '右側雙擊快進';
	@override String get doubleTapPause => '雙擊暫停';
	@override String get rightVerticalSwipeVolume => '右側上下滑動調整音量（進入新頁面時生效）';
	@override String get leftVerticalSwipeBrightness => '左側上下滑動調整亮度（進入新頁面時生效）';
	@override String get longPressFastForward => '長按快進';
	@override String get enableMouseHoverShowToolbar => '滑鼠懸停時顯示工具列';
	@override String get enableMouseHoverShowToolbarInfo => '開啟後，當滑鼠懸停在播放器上移動時會自動顯示工具列，停止移動3秒後自動隱藏';
	@override String get enableHorizontalDragSeek => '橫向滑動調整進度';
	@override String get enableVideoGestureZoom => '雙指縮放影片畫面';
	@override String get enableVideoGestureZoomInfo => '雙指捏合（桌面端為 Ctrl + 滑鼠滾輪）縮放影片畫面，縮放後可拖動移動畫面。';
	@override String get showCenterPlayPauseButton => '中央播放/暫停按鈕';
	@override String get showCenterPlayPauseButtonDesc => '顯示播放器中央的大號播放/暫停按鈕。';
	@override String get audioVideoConfig => '影音配置';
	@override String get expandBuffer => '擴大緩衝區';
	@override String get expandBufferInfo => '開啟後預先載入更多影片，網路不穩時較少卡頓，但會佔用更多記憶體';
	@override String get videoSyncMode => '影片同步模式';
	@override String get videoSyncModeSubtitle => '影音同步策略';
	@override String get hardwareDecodingMode => '硬解模式';
	@override String get hardwareDecodingModeSubtitle => '硬體解碼設定';
	@override String get enableHardwareAcceleration => '啟用硬體加速';
	@override String get enableHardwareAccelerationInfo => '開啟硬體加速可以提高解碼效能，但某些裝置可能不相容';
	@override String get videoSyncAudio => '音訊同步';
	@override String get videoSyncDisplayResample => '顯示重採樣';
	@override String get videoSyncDisplayResampleVdrop => '顯示重採樣(丟幀)';
	@override String get videoSyncDisplayResampleDesync => '顯示重採樣(去同步)';
	@override String get videoSyncDisplayTempo => '顯示節拍';
	@override String get videoSyncDisplayVdrop => '顯示丟影片幀';
	@override String get videoSyncDisplayAdrop => '顯示丟音訊幀';
	@override String get videoSyncDisplayDesync => '顯示去同步';
	@override String get videoSyncDesync => '去同步';
	@override late final _TranslationsSettingsForumSettingsZhTw forumSettings = _TranslationsSettingsForumSettingsZhTw._(_root);
	@override late final _TranslationsSettingsGallerySettingsZhTw gallerySettings = _TranslationsSettingsGallerySettingsZhTw._(_root);
	@override late final _TranslationsSettingsBlockSettingsZhTw blockSettings = _TranslationsSettingsBlockSettingsZhTw._(_root);
	@override late final _TranslationsSettingsChatSettingsZhTw chatSettings = _TranslationsSettingsChatSettingsZhTw._(_root);
	@override String get hardwareDecodingAuto => '自動';
	@override String get hardwareDecodingAutoCopy => '自動複製';
	@override String get hardwareDecodingAutoSafe => '自動安全';
	@override String get hardwareDecodingNo => '停用';
	@override String get hardwareDecodingYes => '強制啟用';
	@override String get cdnDistributionStrategy => '內容分流策略';
	@override String get cdnDistributionStrategyDesc => '選擇影片來源伺服器的分流方式，可優化載入速度';
	@override String get cdnDistributionStrategyLabel => '分流策略';
	@override String get cdnDistributionStrategyNoChange => '不更動（使用原本的伺服器）';
	@override String get cdnDistributionStrategyAuto => '自動選擇（最快的伺服器）';
	@override String get cdnDistributionStrategySpecial => '指定伺服器';
	@override String get cdnSpecialServer => '指定伺服器';
	@override String get cdnRefreshServerListHint => '請先點選下方按鈕重新整理伺服器清單';
	@override String get cdnRefreshButton => '重新整理';
	@override String get cdnFastRingServers => '快速環伺服器';
	@override String get cdnRefreshServerListTooltip => '重新整理伺服器清單';
	@override String get cdnSpeedTestButton => '測速';
	@override String cdnSpeedTestingButton({required Object count}) => '測速中 (${count})';
	@override String get cdnNoServerDataHint => '查無伺服器資料，請點選重新整理按鈕';
	@override String get cdnTestingStatus => '測速中';
	@override String get cdnUnreachableStatus => '無法連線';
	@override String get cdnNotTestedStatus => '尚未測速';
	@override late final _TranslationsSettingsDownloadSettingsZhTw downloadSettings = _TranslationsSettingsDownloadSettingsZhTw._(_root);
}

// Path: favoriteTags
class _TranslationsFavoriteTagsZhTw extends TranslationsFavoriteTagsEn {
	_TranslationsFavoriteTagsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '收藏標籤';
	@override String get emptyIwara => '還沒有收藏的 Iwara 標籤';
	@override String get emptyOreno3d => '還沒有收藏';
	@override String get addIwaraTag => '新增 Iwara 標籤';
	@override String get quickPickHint => '收藏的項目會出現在搜尋的快速選擇中。';
	@override String get pickerTitle => '選擇 Oreno3D';
	@override String get searchHint => '按名稱或原文搜尋';
	@override String worksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 作品',
		other: '${n} 作品',
	);
	@override String get browseEntry => '瀏覽 原作 / 角色 / 標籤';
	@override String get favoritesSection => '收藏';
	@override String get addFavorite => '新增';
	@override String get iwaraTitle => '收藏的 Iwara 標籤';
	@override String get oreno3dTitle => '收藏的 Oreno3d 標籤';
	@override String get changeTag => '更換標籤';
	@override String get switchToText => '文字搜尋';
}

// Path: oreno3d
class _TranslationsOreno3dZhTw extends TranslationsOreno3dEn {
	_TranslationsOreno3dZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get name => 'Oreno3D';
	@override String get tags => '標籤';
	@override String get characters => '角色';
	@override String get origin => '原作';
	@override String get thirdPartyTagsExplanation => '此處顯示的**標籤**、**角色**和**原作**資訊來自第三方站點 **Oreno3D**，僅供參考。\n\n由於此資訊來源只有日文，目前缺乏國際化適配。\n\n如果你有興趣參與國際化建設，歡迎訪問相關倉庫貢獻你的力量！';
	@override late final _TranslationsOreno3dSortTypesZhTw sortTypes = _TranslationsOreno3dSortTypesZhTw._(_root);
	@override late final _TranslationsOreno3dErrorsZhTw errors = _TranslationsOreno3dErrorsZhTw._(_root);
	@override late final _TranslationsOreno3dLoadingZhTw loading = _TranslationsOreno3dLoadingZhTw._(_root);
	@override late final _TranslationsOreno3dMessagesZhTw messages = _TranslationsOreno3dMessagesZhTw._(_root);
}

// Path: firstTimeSetup
class _TranslationsFirstTimeSetupZhTw extends TranslationsFirstTimeSetupEn {
	_TranslationsFirstTimeSetupZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsFirstTimeSetupWelcomeZhTw welcome = _TranslationsFirstTimeSetupWelcomeZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupBasicZhTw basic = _TranslationsFirstTimeSetupBasicZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupNetworkZhTw network = _TranslationsFirstTimeSetupNetworkZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupThemeZhTw theme = _TranslationsFirstTimeSetupThemeZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupPlayerZhTw player = _TranslationsFirstTimeSetupPlayerZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupSpatialZhTw spatial = _TranslationsFirstTimeSetupSpatialZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupCompletionZhTw completion = _TranslationsFirstTimeSetupCompletionZhTw._(_root);
	@override late final _TranslationsFirstTimeSetupCommonZhTw common = _TranslationsFirstTimeSetupCommonZhTw._(_root);
}

// Path: proxyHelper
class _TranslationsProxyHelperZhTw extends TranslationsProxyHelperEn {
	_TranslationsProxyHelperZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get systemProxyDetected => '檢測到系統代理';
	@override String get copied => '已複製';
	@override String get copy => '複製';
}

// Path: signIn
class _TranslationsSignInZhTw extends TranslationsSignInEn {
	_TranslationsSignInZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pleaseLoginFirst => '請先登入';
	@override String get alreadySignedInToday => '您今天已經簽到過了！';
	@override String get youDidNotStickToTheSignIn => '您未能持續簽到。';
	@override String get signInSuccess => '簽到成功！';
	@override String get signInFailed => '簽到失敗，請稍後再試';
	@override String get consecutiveSignIns => '連續簽到天數';
	@override String get failureReason => '未能持續簽到的原因';
	@override String get selectDateRange => '選擇日期範圍';
	@override String get startDate => '開始日期';
	@override String get endDate => '結束日期';
	@override String get invalidDate => '日期格式錯誤';
	@override String get invalidDateRange => '日期範圍無效';
	@override String get errorFormatText => '日期格式錯誤';
	@override String get errorInvalidText => '日期範圍無效';
	@override String get errorInvalidRangeText => '日期範圍無效';
	@override String get dateRangeCantBeMoreThanOneYear => '日期範圍不能超過1年';
	@override String get signIn => '簽到';
	@override String get signInRecord => '簽到紀錄';
	@override String get totalSignIns => '總簽到次數';
	@override String get pleaseSelectSignInStatus => '請選擇簽到狀態';
}

// Path: subscriptions
class _TranslationsSubscriptionsZhTw extends TranslationsSubscriptionsEn {
	_TranslationsSubscriptionsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pleaseLoginFirstToViewYourSubscriptions => '請登入以查看您的訂閱內容。';
	@override String get selectUser => '選擇使用者';
	@override String get noSubscribedUsers => '尚無已訂閱使用者';
	@override String get showAllSubscribedUsersContent => '顯示所有已訂閱使用者的內容';
}

// Path: videoDetail
class _TranslationsVideoDetailZhTw extends TranslationsVideoDetailEn {
	_TranslationsVideoDetailZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pipMode => '畫中畫模式';
	@override String get pipUnsupported => '裝置不支援畫中畫';
	@override String get pipEnterFailed => '進入畫中畫失敗';
	@override String get pipEnterOnLeaveHint => '系統暫時沒讓小窗彈出，回到桌面即可進入小窗';
	@override String resumeFromLastPosition({required Object position}) => '從上次播放位置繼續播放: ${position}';
	@override String resumedFromHistoryTip({required Object position}) => '已從 ${position} 繼續播放';
	@override String get restartFromBeginning => '從頭播放';
	@override String get dismissResumeTip => '知道了';
	@override late final _TranslationsVideoDetailLocalInfoZhTw localInfo = _TranslationsVideoDetailLocalInfoZhTw._(_root);
	@override String get videoIdIsEmpty => '影片ID為空';
	@override String get videoInfoIsEmpty => '影片資訊為空';
	@override String get thisIsAPrivateVideo => '這是私密影片';
	@override String get getVideoInfoFailed => '取得影片資訊失敗，請稍後再試';
	@override String get noVideoSourceFound => '未找到對應的影片來源';
	@override String get sourceFileMissingOnServer => '影片檔案在 Iwara 伺服器上不存在（HTTP 404），網頁端同樣無法播放。可能是伺服器故障，請稍後再試。';
	@override String qualityFileMissingOnServer({required Object quality}) => '「${quality}」這一檔的影片檔案在伺服器上不存在（HTTP 404），可以在畫質選單裡換一檔。';
	@override String get playbackRetryExhausted => '影片連續多次無法開啟，已停止自動重試。可以稍後點重試。';
	@override String tagCopiedToClipboard({required Object tagId}) => '標籤 "${tagId}" 已複製到剪貼簿';
	@override String get errorLoadingVideo => '載入影片時出錯';
	@override String get play => '播放';
	@override String get pause => '暫停';
	@override String get exitAppFullscreen => '退出應用全螢幕';
	@override String get enterAppFullscreen => '應用全螢幕';
	@override String get exitSystemFullscreen => '退出系統全螢幕';
	@override String get enterSystemFullscreen => '系統全螢幕';
	@override String get seekTo => '跳轉到指定時間';
	@override String get switchResolution => '切換解析度';
	@override String get switchPlaybackSpeed => '切換播放倍速';
	@override String rewindSeconds({required Object num}) => '快退 ${num} 秒';
	@override String fastForwardSeconds({required Object num}) => '快進 ${num} 秒';
	@override String playbackSpeedIng({required Object rate}) => '正在以 ${rate} 倍速播放';
	@override String get brightness => '亮度';
	@override String get brightnessLowest => '亮度已最低';
	@override String get volume => '音量';
	@override String get volumeMuted => '音量已靜音';
	@override String get restoreDefaultZoom => '還原';
	@override late final _TranslationsVideoDetailGestureGuideZhTw gestureGuide = _TranslationsVideoDetailGestureGuideZhTw._(_root);
	@override String get home => '首頁';
	@override String get videoPlayer => '影片播放器';
	@override String get videoPlayerInfo => '播放器資訊';
	@override String get moreSettings => '更多設定';
	@override String get videoPlayerFeatureInfo => '播放器功能介紹';
	@override String get autoRewind => '自動重播';
	@override String get rewindAndFastForward => '左右雙擊快進或快退';
	@override String get volumeAndBrightness => '左右滑動調整音量、亮度';
	@override String get centerAreaDoubleTapPauseOrPlay => '中央區域雙擊暫停或播放';
	@override String get showVerticalVideoInFullScreen => '在全螢幕時顯示直向影片';
	@override String get keepLastVolumeAndBrightness => '保持最後調整的音量、亮度';
	@override String get setProxy => '設定代理';
	@override String get moreFeaturesToBeDiscovered => '更多功能待發掘...';
	@override String get videoPlayerSettings => '播放器設定';
	@override String commentCount({required Object num}) => '評論 ${num} 則';
	@override String get writeYourCommentHere => '請寫下您的評論...';
	@override String get authorOtherVideos => '作者的其他影片';
	@override String get relatedVideos => '相關影片';
	@override String get privateVideo => '這是一個私密影片';
	@override String get externalVideo => '這是一個站外影片';
	@override String get openInBrowser => '在瀏覽器中打開';
	@override String get resourceDeleted => '這個影片好像被刪除了 :/';
	@override String get noDownloadUrl => '沒有下載連結';
	@override String get startDownloading => '開始下載';
	@override String get downloadFailed => '下載失敗，請稍後再試';
	@override String get downloadSuccess => '下載成功';
	@override String get download => '下載';
	@override String get downloadManager => '下載管理';
	@override String get videoLoadError => '影片載入錯誤';
	@override String get resourceNotFound => '資源未找到';
	@override String get authorNoOtherVideos => '作者暫無其他影片';
	@override String get noRelatedVideos => '暫無相關影片';
	@override late final _TranslationsVideoDetailPlayerZhTw player = _TranslationsVideoDetailPlayerZhTw._(_root);
	@override late final _TranslationsVideoDetailSkeletonZhTw skeleton = _TranslationsVideoDetailSkeletonZhTw._(_root);
	@override late final _TranslationsVideoDetailCastZhTw cast = _TranslationsVideoDetailCastZhTw._(_root);
	@override late final _TranslationsVideoDetailLikeAvatarsZhTw likeAvatars = _TranslationsVideoDetailLikeAvatarsZhTw._(_root);
}

// Path: share
class _TranslationsShareZhTw extends TranslationsShareEn {
	_TranslationsShareZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get sharePlayList => '分享播放列表';
	@override String get wowDidYouSeeThis => '哇哦，你看過這個嗎？';
	@override String get nameIs => '名字叫做';
	@override String get clickLinkToView => '點擊連結查看';
	@override String get iReallyLikeThis => '我真的是太喜歡這個了，你也來看看吧！';
	@override String get shareFailed => '分享失敗，請稍後再試';
	@override String get share => '分享';
	@override String get shareAsImage => '分享為圖片';
	@override String get shareAsText => '分享為文字';
	@override String get shareAsImageDesc => '將影片封面分享為圖片';
	@override String get shareAsTextDesc => '將影片詳情分享為文字';
	@override String get shareAsImageFailed => '分享影片封面為圖片失敗，請稍後再試';
	@override String get shareAsTextFailed => '分享影片詳情為文字失敗，請稍後再試';
	@override String get shareVideo => '分享影片';
	@override String get authorIs => '作者是';
	@override String get shareGallery => '分享圖庫';
	@override String get galleryTitleIs => '圖庫名字叫做';
	@override String get galleryAuthorIs => '圖庫作者是';
	@override String get shareUser => '分享使用者';
	@override String get userNameIs => '使用者名稱字叫做';
	@override String get userAuthorIs => '使用者作者是';
	@override String get comments => '評論';
	@override String get shareThread => '分享帖子';
	@override String get views => '瀏覽';
	@override String get sharePost => '分享投稿';
	@override String get postTitleIs => '投稿名字叫做';
	@override String get postAuthorIs => '投稿作者是';
}

// Path: markdown
class _TranslationsMarkdownZhTw extends TranslationsMarkdownEn {
	_TranslationsMarkdownZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get markdownSyntax => 'Markdown 語法';
	@override String get iwaraSpecialMarkdownSyntax => 'Iwara 專用語法';
	@override String get internalLink => '站內連結';
	@override String get supportAutoConvertLinkBelow => '支援自動轉換以下類型的連結：';
	@override String get mentionUser => '提及使用者';
	@override String get mentionUserDescription => '輸入@後跟使用者名稱，將自動轉換為使用者連結';
	@override String get markdownBasicSyntax => 'Markdown 基本語法';
	@override String get paragraphAndLineBreak => '段落與換行';
	@override String get paragraphAndLineBreakDescription => '段落之間空一行，行末加兩個空格實現換行';
	@override String get paragraphAndLineBreakSyntax => '這是第一段文字\n\n這是第二段文字\n這一行後面加兩個空格  \n就能換行了';
	@override String get textStyle => '文字樣式';
	@override String get textStyleDescription => '使用特殊符號包圍文本來改變樣式';
	@override String get textStyleSyntax => '**粗體文字**\n*斜體文字*\n~~刪除線文字~~\n`程式碼文字`';
	@override String get quote => '引用';
	@override String get quoteDescription => '使用 > 符號建立引用，多個 > 建立多級引用';
	@override String get quoteSyntax => '> 這是一級引用\n>> 這是二級引用';
	@override String get list => '列表';
	@override String get listDescription => '使用數字+點號建立有序列表，使用 - 建立無序列表';
	@override String get listSyntax => '1. 第一項\n2. 第二項\n\n- 無序項\n  - 子項\n  - 另一個子項';
	@override String get linkAndImage => '連結與圖片';
	@override String get linkAndImageDescription => '連結格式：[文字](URL)\n圖片格式：![描述](URL)';
	@override String linkAndImageSyntax({required Object link, required Object imgUrl}) => '[連結文字](${link})\n![圖片描述](${imgUrl})';
	@override String get title => '標題';
	@override String get titleDescription => '使用 # 號建立標題，數量表示級別';
	@override String get titleSyntax => '# 一級標題\n## 二級標題\n### 三級標題';
	@override String get separator => '分隔線';
	@override String get separatorDescription => '使用三個或更多 - 號建立分隔線';
	@override String get separatorSyntax => '---';
	@override String get syntax => '語法';
}

// Path: forum
class _TranslationsForumZhTw extends TranslationsForumEn {
	_TranslationsForumZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get attachQuote => '攜帶引用';
	@override String replyToFloor({required Object floor, required Object username}) => '回覆 #${floor} @${username}';
	@override String get removeQuote => '移除引用';
	@override String get recent => '最近';
	@override String get category => '分類';
	@override String get lastReply => '最終回覆';
	@override late final _TranslationsForumSitewideZhTw sitewide = _TranslationsForumSitewideZhTw._(_root);
	@override late final _TranslationsForumErrorsZhTw errors = _TranslationsForumErrorsZhTw._(_root);
	@override String get createPost => '建立帖子';
	@override String get title => '標題';
	@override String get enterTitle => '輸入標題';
	@override String get content => '內容';
	@override String get enterContent => '輸入內容';
	@override String get writeYourContentHere => '在此輸入內容...';
	@override String get posts => '帖子';
	@override String get threads => '主題';
	@override String get forum => '論壇';
	@override String get createThread => '建立主題';
	@override String get selectCategory => '選擇分類';
	@override String cooldownRemaining({required Object minutes, required Object seconds}) => '冷卻剩餘時間 ${minutes} 分 ${seconds} 秒';
	@override late final _TranslationsForumGroupsZhTw groups = _TranslationsForumGroupsZhTw._(_root);
	@override late final _TranslationsForumLeafNamesZhTw leafNames = _TranslationsForumLeafNamesZhTw._(_root);
	@override late final _TranslationsForumLeafDescriptionsZhTw leafDescriptions = _TranslationsForumLeafDescriptionsZhTw._(_root);
	@override String get reply => '回覆';
	@override String get pendingReview => '審核中';
	@override String get floorNotFound => '該樓層不存在或已被刪除';
	@override String get floorNotLoadedYet => '該樓層在更早的位置，繼續向上載入後才能跳轉';
	@override String get editedAt => '編輯時間';
	@override String get copySuccess => '已複製到剪貼簿';
	@override String copySuccessForMessage({required Object str}) => '已複製到剪貼簿: ${str}';
	@override String get editReply => '編輯回覆';
	@override String get editTitle => '編輯標題';
	@override String get submit => '提交';
}

// Path: notifications
class _TranslationsNotificationsZhTw extends TranslationsNotificationsEn {
	_TranslationsNotificationsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsNotificationsErrorsZhTw errors = _TranslationsNotificationsErrorsZhTw._(_root);
	@override String get notifications => '通知';
	@override String get profile => '個人首頁';
	@override String get postedNewComment => '發表了評論';
	@override String get inYour => '在您的';
	@override String get video => '影片';
	@override String get repliedYourVideoComment => '回覆了您的影片評論';
	@override String get copyInfoToClipboard => '複製通知資訊到剪貼簿';
	@override String get copySuccess => '已複製到剪貼簿';
	@override String copySuccessForMessage({required Object str}) => '已複製到剪貼簿: ${str}';
	@override String get markAllAsRead => '全部標記已讀';
	@override String get markAllAsReadSuccess => '所有通知已標記為已讀';
	@override String get markAllAsReadFailed => '全部標記已讀失敗';
	@override String get markSelectedAsRead => '標記已讀';
	@override String get markSelectedAsReadSuccess => '已標記為已讀';
	@override String get markSelectedAsReadFailed => '標記已讀失敗';
	@override String get markAsRead => '標記已讀';
	@override String get markAsReadSuccess => '已標記為已讀';
	@override String get markAsReadFailed => '標記已讀失敗';
	@override String get notificationTypeHelp => '通知類型幫助';
	@override String get dueToLackOfNotificationTypeDetails => '通知類型的詳細資訊不足，目前支援的類型可能沒有覆蓋到您目前收到的消息';
	@override String get helpUsImproveNotificationTypeSupport => '如果您願意幫助我們完善通知類型的支援：';
	@override String get helpUsImproveNotificationTypeSupportLongText => '1. 📋 複製通知資訊\n2. 🐞 前往項目倉庫提交 issue\n\n⚠️ 注意：通知資訊可能包含個人隱私，如果你不想公開，也可以透過郵件發送給項目作者。';
	@override String get goToRepository => '前往項目倉庫';
	@override String get copy => '複製';
	@override String get commentApproved => '評論已透過';
	@override String get repliedYourProfileComment => '回覆了您的個人首頁評論';
	@override String get kReplied => '回覆了您在';
	@override String get kCommented => '評論了您的';
	@override String get kVideo => '影片';
	@override String get kGallery => '圖庫';
	@override String get kProfile => '首頁';
	@override String get kThread => '主題';
	@override String get kPost => '投稿';
	@override String get kCommentSection => '下的評論';
	@override String get kApprovedComment => '評論已透過';
	@override String get kApprovedVideo => '影片已透過';
	@override String get kApprovedGallery => '圖庫已透過';
	@override String get kApprovedThread => '主題已審核';
	@override String get kApprovedPost => '投稿已審核';
	@override String get kApprovedForumPost => '論壇發言審核透過';
	@override String get kRejectedContent => '內容審核被拒絕';
	@override String get kWarning => '收到站點警告';
	@override String get kWarningHint => '站方對你的帳號發出了警告，請留意社群規範。詳情請在網頁端查看。';
	@override String get kUnknownType => '未知通知類型';
}

// Path: conversation
class _TranslationsConversationZhTw extends TranslationsConversationEn {
	_TranslationsConversationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsConversationErrorsZhTw errors = _TranslationsConversationErrorsZhTw._(_root);
	@override String get conversation => '工作階段';
	@override String get startConversation => '發起工作階段';
	@override String get noConversation => '暫無工作階段';
	@override String get selectFromLeftListAndStartConversation => '從左側列表選擇一個工作階段開始聊天';
	@override String get title => '標題';
	@override String get body => '內容';
	@override String get selectAUser => '選擇使用者';
	@override String get searchUsers => '搜尋使用者...';
	@override String get tmpNoConversions => '暫無工作階段';
	@override String get deleteThisMessage => '刪除此消息';
	@override String get deleteThisMessageSubtitle => '此操作不可復原';
	@override String get writeMessageHere => '在此處輸入消息';
	@override String get lastMessageFromMe => '我：';
	@override String get sendMessage => '發送消息';
}

// Path: splash
class _TranslationsSplashZhTw extends TranslationsSplashEn {
	_TranslationsSplashZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsSplashErrorsZhTw errors = _TranslationsSplashErrorsZhTw._(_root);
	@override String get preparing => '準備中...';
	@override String get initializing => '初始化中...';
	@override String get loading => '載入中...';
	@override String get ready => '準備完成';
	@override String get initializingMessageService => '初始化消息服務中...';
}

// Path: download
class _TranslationsDownloadZhTw extends TranslationsDownloadEn {
	_TranslationsDownloadZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsDownloadErrorsZhTw errors = _TranslationsDownloadErrorsZhTw._(_root);
	@override String get downloadList => '下載列表';
	@override String get viewDownloadList => '查看下載列表';
	@override String get download => '下載';
	@override String get selectDownloadTitle => '選擇下載';
	@override String get qualitySectionLabel => '清晰度';
	@override String get categorySectionLabel => '分類';
	@override String get saveToPreviewLabel => '將儲存到';
	@override String saveToPreviewSuggested({required Object name}) => '建議檔名：${name}（可在系統對話框修改）';
	@override String get saveToPreviewChange => '更改…';
	@override String get lastUsedBadge => '上次選擇';
	@override String get pickedBadge => '已選擇';
	@override String get forceDeleteTask => '強制刪除任務';
	@override String get startDownloading => '開始下載...';
	@override String get clearAllFailedTasks => '清除全部失敗任務';
	@override String get clearAllFailedTasksConfirmation => '確定要清除所有失敗的下載任務嗎？\n這些任務的文件也會被刪除。';
	@override String get clearAllFailedTasksSuccess => '已清除所有失敗任務';
	@override String get clearAllFailedTasksError => '清除失敗任務時出錯';
	@override String get downloadStatus => '下載狀態';
	@override String get imageList => '圖片列表';
	@override String get retryDownload => '重試下載';
	@override String get notDownloaded => '未下載';
	@override String get downloaded => '已下載';
	@override String get waitingForDownload => '等待下載...';
	@override String downloadingProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => '下載中 (${downloaded}/${total}張 ${progress}%)';
	@override String downloadingSingleImageProgress({required Object downloaded}) => '下載中 (${downloaded}張)';
	@override String pausedProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => '已暫停 (${downloaded}/${total}張 ${progress}%)';
	@override String pausedSingleImageProgress({required Object downloaded}) => '已暫停 (已下載${downloaded}張)';
	@override String downloadedProgressForImageProgress({required Object total}) => '下載完成 (共${total}張)';
	@override String get viewVideoDetail => '查看影片詳情';
	@override String get viewGalleryDetail => '查看圖庫詳情';
	@override String get moreOptions => '更多操作';
	@override String get openFile => '打開文件';
	@override String get playLocally => '本地播放';
	@override String get pause => '暫停';
	@override String get resume => '繼續';
	@override String get copyDownloadUrl => '複製下載連結';
	@override String get showInFolder => '在資料夾中顯示';
	@override String get deleteTask => '刪除任務';
	@override String get deleteTaskConfirmation => '確定要刪除這個下載任務嗎？\n任務的文件也會被刪除。';
	@override String get forceDeleteTaskConfirmation => '確定要強制刪除這個下載任務嗎？\n任務的文件也會被刪除，即使文件被佔用也會嘗試刪除。';
	@override String downloadingProgressForVideoTask({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下載中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s';
	@override String downloadingOnlyDownloadedAndSpeed({required Object downloaded, required Object speed}) => '下載中 ${downloaded} • ${speed}MB/s';
	@override String pausedForDownloadedAndTotal({required Object downloaded, required Object total, required Object progress}) => '已暫停 • ${downloaded}/${total} (${progress}%)';
	@override String pausedAndDownloaded({required Object downloaded}) => '已暫停 • 已下載 ${downloaded}';
	@override String downloadedWithSize({required Object size}) => '下載完成 • ${size}';
	@override String get copyDownloadUrlSuccess => '已複製下載連結';
	@override String totalImageNums({required Object num}) => '${num}張';
	@override String downloadingDownloadedTotalProgressSpeed({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下載中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s';
	@override String get downloading => '下載中';
	@override String get failed => '失敗';
	@override String get completed => '已完成';
	@override String get downloadDetail => '下載詳情';
	@override String get copy => '複製';
	@override String get copySuccess => '已複製';
	@override String get waiting => '等待中';
	@override String get paused => '暫停中';
	@override String downloadingOnlyDownloaded({required Object downloaded}) => '下載中 ${downloaded}';
	@override String galleryDownloadCompletedWithName({required Object galleryName}) => '圖庫下載完成: ${galleryName}';
	@override String downloadCompletedWithName({required Object fileName}) => '下載完成: ${fileName}';
	@override String get searchTasks => '搜尋下載任務...';
	@override String statusLabel({required Object label}) => '狀態: ${label}';
	@override String get allStatus => '所有狀態';
	@override String typeLabel({required Object label}) => '類型: ${label}';
	@override String get allTypes => '所有類型';
	@override String get taskType => '類型';
	@override String get video => '影片';
	@override String get gallery => '圖庫';
	@override String get other => '其他';
	@override String get clearFilters => '清除篩選';
	@override String get pauseAll => '全部暫停';
	@override String get resumeAll => '全部開始';
	@override String remainingTime({required Object time}) => '剩 ${time}';
	@override late final _TranslationsDownloadTimelineZhTw timeline = _TranslationsDownloadTimelineZhTw._(_root);
	@override late final _TranslationsDownloadErrorTypesZhTw errorTypes = _TranslationsDownloadErrorTypesZhTw._(_root);
	@override String get errorDetailCopied => '已複製錯誤詳情';
	@override String get errorDetailCopyHint => '長按複製錯誤詳情';
	@override late final _TranslationsDownloadRestoredPausedZhTw restoredPaused = _TranslationsDownloadRestoredPausedZhTw._(_root);
	@override late final _TranslationsDownloadActionsZhTw actions = _TranslationsDownloadActionsZhTw._(_root);
	@override late final _TranslationsDownloadNoticeZhTw notice = _TranslationsDownloadNoticeZhTw._(_root);
	@override String get emptyTaskList => '暫無下載任務';
	@override String get noMatchingTasks => '沒有符合的任務';
	@override late final _TranslationsDownloadDeleteByDateZhTw deleteByDate = _TranslationsDownloadDeleteByDateZhTw._(_root);
	@override late final _TranslationsDownloadRelocationZhTw relocation = _TranslationsDownloadRelocationZhTw._(_root);
	@override late final _TranslationsDownloadCategoryZhTw category = _TranslationsDownloadCategoryZhTw._(_root);
	@override late final _TranslationsDownloadLocationZhTw location = _TranslationsDownloadLocationZhTw._(_root);
	@override String get maxConcurrentDownloads => '最大同時下載數';
	@override String get maxConcurrentDownloadsDesc => '同時進行下載的任務數量（1-5）';
	@override String get stillInDevelopment => '開發中';
	@override String get saveToAppDirectory => '儲存到應用程式目錄';
	@override String get alreadyDownloadedWithQuality => '已有相同清晰度的任務，是否繼續下載？';
	@override String alreadyDownloadedWithQualities({required Object qualities}) => '此視頻已有${qualities}清晰度的任務，是否繼續下載？';
	@override String get otherQualities => '其他清晰度';
	@override late final _TranslationsDownloadBatchDownloadZhTw batchDownload = _TranslationsDownloadBatchDownloadZhTw._(_root);
}

// Path: downloadNotifications
class _TranslationsDownloadNotificationsZhTw extends TranslationsDownloadNotificationsEn {
	_TranslationsDownloadNotificationsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get completedTitle => '下載完成';
	@override String get failedTitle => '下載失敗';
	@override String completedBody({required Object name}) => '${name} 下載成功';
	@override String failedBody({required Object name}) => '${name} 下載失敗';
	@override String completedToast({required Object name}) => '${name} 已下載完成';
	@override String failedToast({required Object name}) => '${name} 下載失敗';
	@override String savedToFolder({required Object dir}) => '已儲存到 ${dir}';
	@override String savedAsRenamed({required Object name}) => '已儲存為 ${name}（原位置已有同名檔案）';
	@override String savedToAppFolder({required Object target, required Object reason}) => '已儲存到應用程式資料夾 — 無法寫入 ${target}（${reason}）';
	@override String get viewFolder => '查看資料夾';
	@override String get fixInSettings => '前往設定修復';
	@override String get channelName => '下載狀態';
	@override String get channelDescription => '下載完成與失敗的通知';
	@override String get progressChannelName => '下載進度';
	@override String get progressChannelDescription => '有下載在進行時常駐顯示，確保關閉螢幕或切到其他應用時下載不中斷';
	@override String ongoingTitle({required Object count}) => '正在下載 ${count} 項';
	@override String ongoingQueued({required Object count}) => '${count} 項等待中';
}

// Path: favorite
class _TranslationsFavoriteZhTw extends TranslationsFavoriteEn {
	_TranslationsFavoriteZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsFavoriteErrorsZhTw errors = _TranslationsFavoriteErrorsZhTw._(_root);
	@override String get add => '追加';
	@override String get addSuccess => '追加成功';
	@override String get addFailed => '追加失敗';
	@override String get remove => '刪除';
	@override String get removeSuccess => '刪除成功';
	@override String get removeFailed => '刪除失敗';
	@override String get removeConfirmation => '確定要刪除這個項目嗎？';
	@override String get removeConfirmationSuccess => '項目已從收藏夾中刪除';
	@override String get removeConfirmationFailed => '刪除項目失敗';
	@override String get createFolderSuccess => '資料夾建立成功';
	@override String get createFolderFailed => '建立資料夾失敗';
	@override String get createFolder => '建立資料夾';
	@override String get enterFolderName => '輸入資料夾名稱';
	@override String get enterFolderNameHere => '在此輸入資料夾名稱...';
	@override String get create => '建立';
	@override String get items => '項目';
	@override String get newFolderName => '新資料夾';
	@override String get searchFolders => '搜尋資料夾...';
	@override String get searchItems => '搜尋項目...';
	@override String get createdAt => '建立時間';
	@override String get myFavorites => '我的收藏';
	@override String get deleteFolderTitle => '刪除資料夾';
	@override String deleteFolderConfirmWithTitle({required Object title}) => '確定要刪除 ${title} 資料夾嗎？';
	@override String get removeItemTitle => '刪除項目';
	@override String removeItemConfirmWithTitle({required Object title}) => '確定要刪除 ${title} 項目嗎？';
	@override String get removeItemSuccess => '項目已從收藏夾中刪除';
	@override String get removeItemFailed => '刪除項目失敗';
	@override String get localizeFavorite => '本機收藏';
	@override String get editFolderTitle => '編輯資料夾';
	@override String get editFolderSuccess => '資料夾更新成功';
	@override String get editFolderFailed => '資料夾更新失敗';
	@override String get searchTags => '搜尋標籤';
	@override String get noTagsInFolder => '本收藏夾內的作品還沒有標籤';
	@override String get tagFilterMatchAll => '僅顯示同時包含全部所選標籤的作品';
	@override String get clearSelectedTags => '清除已選標籤';
	@override String selectedTagCount({required Object count}) => '已選 ${count} 個';
	@override String get noMatchingTags => '沒有符合的標籤';
}

// Path: translation
class _TranslationsTranslationZhTw extends TranslationsTranslationEn {
	_TranslationsTranslationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get currentService => '目前服務';
	@override String get testConnection => '測試連接';
	@override String get testConnectionSuccess => '測試連線成功';
	@override String get testConnectionFailed => '測試連線失敗';
	@override String testConnectionFailedWithMessage({required Object message}) => '測試連線失敗: ${message}';
	@override String get translation => '翻譯';
	@override String get needVerification => '需要驗證';
	@override String get needVerificationContent => '請先透過連接測試才能啟用AI翻譯';
	@override String get confirm => '確定';
	@override String get disclaimer => '使用須知';
	@override String get riskWarning => '風險提示';
	@override String get dureToRisk1 => '由於評論等文字為使用者生成，可能包含違反AI服務商內容政策的內容';
	@override String get dureToRisk2 => '不當內容可能導致API金鑰封禁或服務終止';
	@override String get operationSuggestion => '操作建議';
	@override String get operationSuggestion1 => '1. 使用前請嚴格審核待翻譯內容';
	@override String get operationSuggestion2 => '2. 避免翻譯涉及暴力、成人等敏感內容';
	@override String get apiConfig => 'API設定';
	@override String get modifyConfigWillAutoCloseAITranslation => '修改配置將自動關閉AI翻譯，需重新測試後打開';
	@override String get apiAddress => 'API地址';
	@override String get modelName => '模型名稱';
	@override String get modelNameHintText => '例如：gpt-4-turbo';
	@override String get maxTokens => '最大Token數';
	@override String get maxTokensHintText => '例如：32000';
	@override String get temperature => '溫度係數';
	@override String get temperatureHintText => '0.0-2.0';
	@override String get clickTestButtonToVerifyAPIConnection => '點擊測試按鈕驗證API連接有效性';
	@override String get requestPreview => '請求預覽';
	@override String get enableAITranslation => 'AI翻譯';
	@override String get enabled => '已啟用';
	@override String get disabled => '已停用';
	@override String get testing => '測試中...';
	@override String get testNow => '立即測試';
	@override String get connectionStatus => '連接狀態';
	@override String get success => '成功';
	@override String get failed => '失敗';
	@override String get information => '資訊';
	@override String get viewRawResponse => '查看原始響應';
	@override String get pleaseCheckInputParametersFormat => '請檢查輸入參數格式';
	@override String get pleaseFillInAPIAddressModelNameAndKey => '請填寫API地址、模型名稱和金鑰';
	@override String get pleaseFillInValidConfigurationParameters => '請填寫有效的配置參數';
	@override String get pleaseCompleteConnectionTest => '請完成連接測試';
	@override String get notConfigured => '未配置';
	@override String get apiEndpoint => 'API端點';
	@override String get configuredKey => '已配置金鑰';
	@override String get notConfiguredKey => '未配置金鑰';
	@override String get authenticationStatus => '認證狀態';
	@override String get thisFieldCannotBeEmpty => '此欄位不能為空';
	@override String get apiKey => 'API金鑰';
	@override String get apiKeyCannotBeEmpty => 'API金鑰不能為空';
	@override String get range => '範圍';
	@override String get pleaseEnterValidNumber => '請輸入有效數字';
	@override String get mustBeGreaterThan => '必須大於';
	@override String get invalidAPIResponse => '無效的API響應';
	@override String connectionFailedForMessage({required Object message}) => '連線失敗: ${message}';
	@override String get aiTranslationNotEnabledHint => 'AI翻譯未啟用，請在設定中啟用';
	@override String get goToSettings => '前往設定';
	@override String get disableAITranslation => '停用AI翻譯';
	@override String get currentValue => '現在值';
	@override String get configureTranslationStrategy => '配置翻譯策略';
	@override String get advancedSettings => '高級設定';
	@override String get translationPrompt => '翻譯提示詞';
	@override String get promptHint => '請輸入翻譯提示詞,使用[TL]作為目標語言的占位符';
	@override String get promptHelperText => '提示詞必須包含[TL]作為目標語言的占位符';
	@override String get promptMustContainTargetLang => '提示詞必須包含[TL]占位符';
	@override String get aiTranslationWillBeDisabled => 'AI翻譯將被自動關閉';
	@override String get aiTranslationWillBeDisabledDueToConfigChange => '由於修改了基礎配置,AI翻譯將被自動關閉';
	@override String get aiTranslationWillBeDisabledDueToPromptChange => '由於修改了翻譯提示詞,AI翻譯將被自動關閉';
	@override String get aiTranslationWillBeDisabledDueToParamChange => '由於修改了參數配置,AI翻譯將被自動關閉';
	@override String get onlyOpenAIAPISupported => '目前僅支援OpenAI相容的API格式（application/json請求體格式）';
	@override String get streamingTranslation => '流式翻譯';
	@override String get streamingTranslationSupported => '支援流式翻譯';
	@override String get streamingTranslationNotSupported => '不支援流式翻譯';
	@override String get streamingTranslationDescription => '流式翻譯可以在翻譯過程中即時顯示結果，提供更好的使用者體驗';
	@override String get baseUrlInputHelperText => '當以#結尾時，將以輸入的URL作為實際請求地址';
	@override String get usingFullUrlWithHash => '使用完整URL（以#結尾）';
	@override String currentActualUrl({required Object url}) => '目前實際URL: ${url}';
	@override String get urlEndingWithHashTip => 'URL以#結尾時，將以輸入的URL作為實際請求地址';
	@override String get streamingTranslationWarning => '注意：此功能需要API服務支援流式傳輸，部分模型可能不支援';
	@override String get translationService => '翻譯服務';
	@override String get translationServiceDescription => '選擇您偏好的翻譯服務';
	@override String get googleTranslation => 'Google 翻譯';
	@override String get googleTranslationDescription => '免費的線上翻譯服務，支援多種語言';
	@override String get aiTranslation => 'AI 翻譯';
	@override String get aiTranslationDescription => '基於大語言模型的智慧翻譯服務';
	@override String get deeplxTranslation => 'DeepLX 翻譯';
	@override String get deeplxTranslationDescription => 'DeepL 翻譯的開源實現，提供高品質翻譯';
	@override String get googleTranslationFeatures => '特性';
	@override String get freeToUse => '免費使用';
	@override String get freeToUseDescription => '無需配置，開箱即用';
	@override String get fastResponse => '快速響應';
	@override String get fastResponseDescription => '翻譯速度快，延遲低';
	@override String get stableAndReliable => '穩定可靠';
	@override String get stableAndReliableDescription => '基於Google官方API';
	@override String get enabledDefaultService => '已啟用 - 預設翻譯服務';
	@override String get notEnabled => '未啟用';
	@override String get deeplxTranslationService => 'DeepLX 翻譯服務';
	@override String get deeplxDescription => 'DeepLX 是 DeepL 翻譯的開源實現，支援 Free、Pro 和 Official 三種端點模式';
	@override String get serverAddress => '伺服器地址';
	@override String get serverAddressHint => 'https://api.deeplx.org';
	@override String get serverAddressHelperText => 'DeepLX 伺服器的基礎地址';
	@override String get endpointType => '端點類型';
	@override String get freeEndpoint => 'Free - 免費端點，可能有頻率限制';
	@override String get proEndpoint => 'Pro - 需要 dl_session，更穩定';
	@override String get officialEndpoint => 'Official - 官方 API 格式';
	@override String get finalRequestUrl => '最終請求URL';
	@override String get apiKeyOptional => 'API Key (可選)';
	@override String get apiKeyOptionalHint => '用於訪問受保護的 DeepLX 服務';
	@override String get apiKeyOptionalHelperText => '某些 DeepLX 服務需要 API Key 進行身份驗證';
	@override String get dlSession => 'DL Session';
	@override String get dlSessionHint => 'Pro 模式需要的 dl_session 參數';
	@override String get dlSessionHelperText => 'Pro 端點必需的工作階段參數，從 DeepL Pro 帳戶獲取';
	@override String get proModeRequiresDlSession => 'Pro 模式需要填寫 dl_session';
	@override String get clickTestButtonToVerifyDeepLXAPI => '點擊測試按鈕驗證 DeepLX API 連接';
	@override String get enableDeepLXTranslation => '啟用 DeepLX 翻譯';
	@override String get deepLXTranslationWillBeDisabled => 'DeepLX翻譯將因配置更改而被停用';
	@override String get translatedResult => '翻譯結果';
	@override String get testSuccess => '測試成功';
	@override String get pleaseFillInDeepLXServerAddress => '請填寫DeepLX伺服器地址';
	@override String get invalidAPIResponseFormat => '無效的API響應格式';
	@override String get translationServiceReturnedError => '翻譯服務返回錯誤或空結果';
	@override String get connectionFailed => '連線失敗';
	@override String get translationFailed => '翻譯失敗';
	@override String get aiTranslationFailed => 'AI翻譯失敗';
	@override String get deeplxTranslationFailed => 'DeepLX翻譯失敗';
	@override String get aiTranslationTestFailed => 'AI翻譯測試失敗';
	@override String get deeplxTranslationTestFailed => 'DeepLX翻譯測試失敗';
	@override String get streamingTranslationTimeout => '流式翻譯超時，強制關閉資源';
	@override String get translationRequestTimeout => '翻譯請求超時';
	@override String get streamingTranslationDataTimeout => '流式翻譯接收資料超時';
	@override String get dataReceptionTimeout => '接收資料超時';
	@override String get streamDataParseError => '解析流資料時出錯';
	@override String get streamingTranslationFailed => '流式翻譯失敗';
	@override String get fallbackTranslationFailed => '降級到普通翻譯也失敗';
	@override String get translationSettings => '翻譯設定';
	@override String get enableGoogleTranslation => '啟用 Google 翻譯';
	@override String get thinking => '思考中…';
	@override String get thoughtProcess => '思考過程';
	@override String get modelCompatibility => '模型相容性';
	@override String get modelCompatibilityDescription => '為推理模型(o1/o3、DeepSeek-R1、QwQ 等)等當代模型適配請求參數';
	@override String get reasoningModel => '推理模型';
	@override String get reasoningModelDescription => '適用於 o1/o3、DeepSeek-R1、QwQ 等：將提示詞併入使用者訊息、不下發 temperature、改用 max_completion_tokens';
	@override String get useMaxCompletionTokens => '使用 max_completion_tokens';
	@override String get useMaxCompletionTokensDescription => '新版 OpenAI 端點已棄用 max_tokens，需改用 max_completion_tokens';
	@override String get sendTemperature => '下發 temperature';
	@override String get sendTemperatureDescription => '對於拒絕 temperature 參數的模型(多數推理模型)請關閉';
	@override String get showReasoningProcess => '顯示思考過程';
	@override String get showReasoningProcessDescription => '在翻譯彈窗中以可折疊形式展示推理模型的思考過程';
	@override String get provider => '服務商';
	@override String get providerOpenAI => 'OpenAI（及相容端點）';
	@override String get providerAnthropic => 'Anthropic（Claude）';
	@override String get providerGoogle => 'Google（Gemini）';
	@override String get multiProviderHint => '透過 dartantic_ai SDK 支援 OpenAI（及一切 OpenAI 相容端點）、Anthropic 與 Google';
	@override String get baseUrlOptionalHelperText => '可選。留空使用該服務商預設端點；OpenAI 相容端點/中轉請填寫';
	@override String get defaultEndpoint => '預設端點';
	@override String get providerPreset => '服務商預設';
	@override String get selectProviderPreset => '選擇預設';
	@override String get presetCustom => '自訂';
	@override String presetApplied({required Object name}) => '已套用預設：${name}';
	@override late final _TranslationsTranslationPresetNamesZhTw presetNames = _TranslationsTranslationPresetNamesZhTw._(_root);
	@override String get fetchModelList => '取得模型清單';
	@override String get fetchingModels => '取得中…';
	@override String get selectModel => '選擇模型';
	@override String get searchModel => '搜尋模型';
	@override String get noModelsFound => '未找到模型';
}

// Path: mediaPlayer
class _TranslationsMediaPlayerZhTw extends TranslationsMediaPlayerEn {
	_TranslationsMediaPlayerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get videoPlayerError => '影片播放器錯誤';
	@override String get videoLoadFailed => '影片載入失敗';
	@override String get videoCodecNotSupported => '影片編解碼器不支援';
	@override String get networkConnectionIssue => '網路連線問題';
	@override String get insufficientPermission => '權限不足';
	@override String get unsupportedVideoFormat => '不支援的影片格式';
	@override String get retry => '重試';
	@override String get externalPlayer => '外部播放器';
	@override String get detailedErrorInfo => '詳細錯誤資訊';
	@override String get format => '格式';
	@override String get suggestion => '建議';
	@override String get androidWebmCompatibilityIssue => 'Android裝置對WEBM格式支援有限，建議使用外部播放器或下載支援WEBM的播放器應用';
	@override String get currentDeviceCodecNotSupported => '目前裝置不支援此影片格式的編解碼器';
	@override String get checkNetworkConnection => '請檢查網路連線後重試';
	@override String get appMayLackMediaPermission => '應用可能缺少必要的媒體播放權限';
	@override String get tryOtherVideoPlayer => '請嘗試使用其他影片播放器';
	@override String get unrecognizedVideoFormat => '無法識別的影片檔案';
	@override String get unrecognizedVideoFormatSuggestion => '可能是連結已失效，或回傳的根本不是影片。請重試，或用其他應用程式開啟。';
	@override String get accessDenied => '伺服器拒絕了這次存取（403）';
	@override String get accessDeniedSuggestion => '播放連結多半已經過期。點「重試」重新取一次，或用其他應用程式開啟。';
	@override String get mute => '靜音';
	@override String get unmute => '取消靜音';
	@override String get video => '影片';
	@override String get serverSelector => 'CDN 伺服器選擇';
	@override String get serverSelectorDescription => '選擇延遲最低的伺服器以獲得最佳播放體驗';
	@override String get retestSpeed => '重新測速';
	@override String get waitingForSpeedTest => '等待測速';
	@override String get testingSpeed => '測速中...';
	@override String get testFailed => '測速失敗';
	@override String get loadingServerList => '正在加載伺服器列表...';
	@override String get noAvailableServers => '暫無可用伺服器';
	@override String get refreshServerList => '刷新伺服器列表';
	@override String get cannotGetSource => '無法獲取當前播放源';
	@override String switchedToServer({required Object serverName}) => '已切換到伺服器: ${serverName}';
	@override String serverCount({required Object count}) => '共 ${count} 個伺服器';
	@override String statusCode({required Object code}) => '狀態碼: ${code}';
	@override String get connectionFailed => '連接失敗';
	@override String get connectionTimeout => '連接超時';
	@override String get networkError => '網絡錯誤';
	@override String get sslError => 'SSL證書錯誤';
	@override String get testCompleted => '測速完成';
	@override String get local => '本地';
	@override String get unknown => '未知';
	@override String get localVideoPathEmpty => '本地影片路徑為空';
	@override String localVideoFileNotExists({required Object path}) => '本地影片檔案不存在: ${path}';
	@override String unableToPlayLocalVideo({required Object error}) => '無法播放本地影片: ${error}';
	@override String unableToPlayNasVideo({required Object error}) => '無法播放 NAS 上的影片：${error}';
	@override String get dropVideoFileHere => '拖放影片檔案至此處播放';
	@override String get supportedFormats => '支援格式: MP4, MKV, AVI, MOV, WEBM 等';
	@override String get noSupportedVideoFile => '未找到支援的影片檔案';
	@override String get imageLoadFailed => '圖片載入失敗';
	@override String get unsupportedImageFormat => '不支援的圖片格式';
	@override String get tryOtherViewer => '請嘗試使用其他檢視器';
	@override String get retryingOpenVideoLink => '影片連結開啟失敗，重試中';
	@override String decoderOpenFailedWithSuggestion({required Object event}) => '無法載入解碼器: ${event}，可在播放器設定切換為軟解，並重新進入頁面嘗試';
	@override String videoLoadErrorWithDetail({required Object event}) => '影片載入錯誤: ${event}';
	@override String get playbackFailureDiagnosticsHint => '多次播放失敗，建議前往 設定 > 診斷與回饋 匯出日誌回報';
	@override String get openSettingsAction => '查看';
	@override late final _TranslationsMediaPlayerNoticeZhTw notice = _TranslationsMediaPlayerNoticeZhTw._(_root);
}

// Path: diagnostics
class _TranslationsDiagnosticsZhTw extends TranslationsDiagnosticsEn {
	_TranslationsDiagnosticsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get infoSectionTitle => '診斷資訊';
	@override String get appVersionLabel => '應用版本';
	@override String memoryUsage({required Object memMB}) => '記憶體使用量: ${memMB}MB';
	@override String get deviceInfoUnavailable => '無法取得裝置資訊';
	@override String get secureStorageLabel => '安全儲存';
	@override String get secureStorageHealthy => '可用';
	@override String get secureStorageRecovered => '已自癒重置（歷史資料已清除）';
	@override String get secureStorageUnavailable => '不可用（登入狀態使用降級加密保存）';
	@override String get secureStoragePlatformOptOut => '依平台策略使用本機加密（macOS 不使用系統鑰匙圈）';
	@override String get secureStorageDualWrite => '（雙寫保護已啟用）';
	@override String get schemaHealthLabel => '資料庫結構';
	@override String get schemaHealthOk => '正常';
	@override String get schemaHealthRepairedNow => '本次啟動被安全網補建（遷移未生效）';
	@override String get schemaHealthRepairedBefore => '曾被安全網補建';
	@override String get logPolicySectionTitle => '日誌策略';
	@override String get configServiceUnavailable => '設定服務未初始化，無法調整日誌策略';
	@override String get enableLoggingTitle => '啟用日誌記錄';
	@override String get enableLoggingSubtitle => '關閉後將停止新增日誌記錄';
	@override String get enableLogPersistenceTitle => '啟用日誌持久化';
	@override String get enableLogPersistenceSubtitle => '關閉後僅保留記憶體日誌，不再寫入磁碟';
	@override String get minLogLevelTitle => '最小記錄層級';
	@override String get minLogLevelSubtitle => '低於此層級的日誌將被過濾';
	@override String get maxFileSizeTitle => '單檔大小上限';
	@override String get maxFileSizeSubtitle => '達到門檻後執行輪轉';
	@override String get rotatedFileCountTitle => '主日誌輪轉檔案數';
	@override String get rotatedFileCountSubtitle => '包含目前檔案之外的保留份數';
	@override String get hangFileSizeTitle => '卡頓日誌大小上限';
	@override String get hangFileSizeSubtitle => '控制 hang_events 檔案成長';
	@override String get hangRotatedFileCountTitle => '卡頓日誌輪轉檔案數';
	@override String get hangRotatedFileCountSubtitle => '控制 hang_events 歷史保留份數';
	@override String get healthSectionTitle => '日誌健康';
	@override String get refreshMetrics => '重新整理指標';
	@override String get toolsSectionTitle => '工具';
	@override String get privacyNotice => '日誌可能包含帳號、請求參數等敏感資訊。請勿直接公開附加到 Issue，建議檢查後透過郵件傳送。';
	@override String get exportLogsTitle => '匯出日誌';
	@override String get exportLogsSubtitle => '匯出後請先檢查隱私，再傳送給開發者';
	@override String get viewLogsTitle => '查看日誌';
	@override String get viewLogsSubtitle => '即時查看應用執行日誌';
	@override String get copySupportEmailTitle => '複製日誌信箱';
	@override String get reportIssueTitle => '回報問題';
	@override String get reportIssueSubtitle => '在 GitHub 提供重現步驟（請勿附完整日誌）';
	@override String get healthSummaryUnavailable => '暫無日誌健康資料';
	@override String get healthMetricsUnavailable => '尚未採集到健康指標';
	@override String get healthNoRiskIndicators => '目前未發現風險指標';
	@override late final _TranslationsDiagnosticsHealthAlertZhTw healthAlert = _TranslationsDiagnosticsHealthAlertZhTw._(_root);
	@override late final _TranslationsDiagnosticsToastZhTw toast = _TranslationsDiagnosticsToastZhTw._(_root);
	@override String get shareSubject => 'LoveIwara 診斷日誌（含隱私資訊，請謹慎分享）';
}

// Path: logViewer
class _TranslationsLogViewerZhTw extends TranslationsLogViewerEn {
	_TranslationsLogViewerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '日誌檢視器';
	@override String get searchHint => '搜尋日誌...';
	@override String get emptyState => '暫無日誌';
	@override String get copiedToClipboard => '已複製到剪貼簿';
}

// Path: crashRecoveryDialog
class _TranslationsCrashRecoveryDialogZhTw extends TranslationsCrashRecoveryDialogEn {
	_TranslationsCrashRecoveryDialogZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '應用異常退出';
	@override String get description => '我們偵測到應用上次異常退出。請依提示匯出診斷日誌並郵件傳送給開發者，幫助我們修復問題。';
	@override String previousVersion({required Object version}) => '上次版本: ${version}';
	@override String previousStart({required Object time}) => '上次啟動: ${time}';
	@override String lastException({required Object message}) => '最後異常: ${message}';
	@override String get lastHangRecovered => '上次偵測到介面卡頓，已自動恢復';
	@override String lastHangStalled({required Object stalledMs}) => '上次偵測到介面可能假死，持續約 ${stalledMs}ms';
	@override String get exportGuide => '請前往 設定 > 診斷與回饋 > 匯出日誌。';
	@override String get privacyHint => '日誌可能包含隱私資訊，請先檢查後再透過郵件傳送至：';
	@override String get issueWarning => '請勿將完整日誌直接公開附加在 Issue 中';
	@override String get acknowledge => '我知道了';
	@override String get supportEmailCopied => '信箱已複製';
}

// Path: linkInputDialog
class _TranslationsLinkInputDialogZhTw extends TranslationsLinkInputDialogEn {
	_TranslationsLinkInputDialogZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '輸入連結';
	@override String supportedLinksHint({required Object webName}) => '支援智慧識別多個${webName}連結，並快速跳轉到應用內對應頁面(連結與其他文字之間用空格隔開)';
	@override String inputHint({required Object webName}) => '請輸入${webName}連結';
	@override String get validatorEmptyLink => '請輸入連結';
	@override String validatorNoIwaraLink({required Object webName}) => '未檢測到有效的${webName}連結';
	@override String get multipleLinksDetected => '檢測到多個連結，請選擇一個：';
	@override String notIwaraLink({required Object webName}) => '不是有效的${webName}連結';
	@override String linkParseError({required Object error}) => '連結解析出錯: ${error}';
	@override String get unsupportedLinkDialogTitle => '不支援的連結';
	@override String get unsupportedLinkDialogContent => '該連結類型目前應用無法直接打開，需要使用外部瀏覽器訪問。\n\n是否使用瀏覽器打開此連結？';
	@override String get openInBrowser => '用瀏覽器打開';
	@override String get confirmOpenBrowserDialogTitle => '確認打開瀏覽器';
	@override String get confirmOpenBrowserDialogContent => '即將使用外部瀏覽器打開以下連結：';
	@override String get confirmContinueBrowserOpen => '確定要繼續嗎？';
	@override String get browserOpenFailed => '無法打開連結';
	@override String get unsupportedLink => '不支援的連結';
	@override String get cancel => '取消';
	@override String get confirm => '用瀏覽器打開';
}

// Path: log
class _TranslationsLogZhTw extends TranslationsLogEn {
	_TranslationsLogZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get logManagement => '日誌管理';
	@override String get enableLogPersistence => '持久化日誌';
	@override String get enableLogPersistenceDesc => '將日誌儲存到資料庫以便於分析問題';
	@override String get logDatabaseSizeLimit => '日誌資料庫大小上限';
	@override String logDatabaseSizeLimitDesc({required Object size}) => '目前: ${size}';
	@override String get exportCurrentLogs => '匯出目前日誌';
	@override String get exportCurrentLogsDesc => '匯出當天應用日誌以幫助開發者診斷問題';
	@override String get exportHistoryLogs => '匯出歷史日誌';
	@override String get exportHistoryLogsDesc => '匯出指定日期範圍內的日誌';
	@override String get exportMergedLogs => '匯出合併日誌';
	@override String get exportMergedLogsDesc => '匯出指定日期範圍內的合併日誌';
	@override String get showLogStats => '顯示日誌統計資訊';
	@override String get logExportSuccess => '日誌匯出成功';
	@override String logExportFailed({required Object error}) => '日誌匯出失敗: ${error}';
	@override String get showLogStatsDesc => '查看各種類型日誌的統計資料';
	@override String logExtractFailed({required Object error}) => '獲取日誌統計失敗: ${error}';
	@override String get clearAllLogs => '清理所有日誌';
	@override String get clearAllLogsDesc => '清理所有日誌資料';
	@override String get confirmClearAllLogs => '確認清理';
	@override String get confirmClearAllLogsDesc => '確定要清理所有日誌資料嗎？此操作不可復原。';
	@override String get clearAllLogsSuccess => '日誌清理成功';
	@override String clearAllLogsFailed({required Object error}) => '清理日誌失敗: ${error}';
	@override String get unableToGetLogSizeInfo => '無法獲取日誌大小資訊';
	@override String get currentLogSize => '目前日誌大小:';
	@override String get logCount => '日誌數量:';
	@override String get logCountUnit => '條';
	@override String get logSizeLimit => '大小上限:';
	@override String get usageRate => '使用率:';
	@override String get exceedLimit => '超出限制';
	@override String get remaining => '剩餘';
	@override String get currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit => '日誌空間已超出限制，建議立即清理舊日誌或增加空間限制';
	@override String get currentLogSizeAlmostExceededPleaseCleanOldLogs => '日誌空間即將用盡，建議清理舊日誌';
	@override String get cleaningOldLogs => '正在自動清理舊日誌...';
	@override String get logCleaningCompleted => '日誌清理完成';
	@override String get logCleaningProcessMayNotBeCompleted => '日誌清理過程可能未完成';
	@override String get cleanExceededLogs => '清理超出限制的日誌';
	@override String get noLogsToExport => '沒有可匯出的日誌資料';
	@override String get exportingLogs => '正在匯出日誌...';
	@override String get noHistoryLogsToExport => '尚無可匯出的歷史日誌，請先使用應用一段時間再嘗試';
	@override String get selectLogDate => '選擇日誌日期';
	@override String get today => '今天';
	@override String get selectMergeRange => '選擇合併範圍';
	@override String get selectMergeRangeHint => '請選擇要合併的日誌時間範圍';
	@override String selectMergeRangeDays({required Object days}) => '最近 ${days} 天';
	@override String get logStats => '日誌統計資訊';
	@override String todayLogs({required Object count}) => '今日日誌: ${count} 條';
	@override String recent7DaysLogs({required Object count}) => '最近7天: ${count} 條';
	@override String totalLogs({required Object count}) => '總計日誌: ${count} 條';
	@override String get setLogDatabaseSizeLimit => '設定日誌資料庫大小上限';
	@override String currentLogSizeWithSize({required Object size}) => '目前日誌大小: ${size}';
	@override String get warning => '警告';
	@override String newSizeLimit({required Object size}) => '新的大小限制: ${size}';
	@override String get confirmToContinue => '確定要繼續嗎？';
	@override String logSizeLimitSetSuccess({required Object size}) => '日誌大小上限已設定為 ${size}';
}

// Path: emoji
class _TranslationsEmojiZhTw extends TranslationsEmojiEn {
	_TranslationsEmojiZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get recentlyUsed => '最近使用';
	@override String insertedCount({required Object count}) => '已插入 ${count} 個';
	@override String get name => '表情';
	@override String get size => '大小';
	@override String get small => '小';
	@override String get medium => '中';
	@override String get large => '大';
	@override String get extraLarge => '超大';
	@override String get copyEmojiLinkSuccess => '表情包連結已複製';
	@override String get preview => '表情包預覽';
	@override String get library => '表情包庫';
	@override String get noEmojis => '暫無表情包';
	@override String get clickToAddEmojis => '點擊右上角按鈕添加表情包';
	@override String get addEmojis => '添加表情包';
	@override String get imagePreview => '圖片預覽';
	@override String get imageLoadFailed => '圖片載入失敗';
	@override String get loading => '載入中...';
	@override String get delete => '刪除';
	@override String get close => '關閉';
	@override String get deleteImage => '刪除圖片';
	@override String get confirmDeleteImage => '確定要刪除這張圖片嗎？';
	@override String get cancel => '取消';
	@override String get batchDelete => '批次刪除';
	@override String confirmBatchDelete({required Object count}) => '確定要刪除選中的${count}張圖片嗎？此操作不可復原。';
	@override String get deleteSuccess => '成功刪除';
	@override String get addImage => '添加圖片';
	@override String get addImageByUrl => '透過URL添加';
	@override String get addImageUrl => '添加圖片URL';
	@override String get imageUrl => '圖片URL';
	@override String get enterImageUrl => '請輸入圖片URL';
	@override String get add => '添加';
	@override String get batchImport => '批次匯入';
	@override String get enterJsonUrlArray => '請輸入JSON格式的URL陣列:';
	@override String get formatExample => '格式範例:\n["url1", "url2", "url3"]';
	@override String get pasteJsonUrlArray => '請貼上JSON格式的URL陣列';
	@override String get import => '匯入';
	@override String importSuccess({required Object count}) => '成功匯入${count}張圖片';
	@override String get jsonFormatError => 'JSON格式錯誤，請檢查輸入';
	@override String get createGroup => '建立表情包分組';
	@override String get groupName => '分組名稱';
	@override String get enterGroupName => '請輸入分組名稱';
	@override String get create => '建立';
	@override String get editGroupName => '編輯分組名稱';
	@override String get save => '儲存';
	@override String get deleteGroup => '刪除分組';
	@override String get confirmDeleteGroup => '確定要刪除這個表情包分組嗎？分組內的所有圖片也會被刪除。';
	@override String imageCount({required Object count}) => '${count}張圖片';
	@override String get selectEmoji => '選擇表情包';
	@override String get noEmojisInGroup => '該分組暫無表情包';
	@override String get goToSettingsToAddEmojis => '前往設定添加表情包';
	@override String get emojiManagement => '表情包管理';
	@override String get manageEmojiGroupsAndImages => '管理表情包分組和圖片';
	@override String get uploadLocalImages => '上傳本機圖片';
	@override String get uploadingImages => '正在上傳圖片';
	@override String uploadingImagesProgress({required Object count}) => '正在上傳 ${count} 張圖片，請稍候...';
	@override String get doNotCloseDialog => '請不要關閉此對話框';
	@override String uploadSuccess({required Object count}) => '成功上傳 ${count} 張圖片';
	@override String uploadFailed({required Object count}) => '失敗 ${count} 張';
	@override String get uploadFailedMessage => '圖片上傳失敗，請檢查網路連接或檔案格式';
	@override String uploadErrorMessage({required Object error}) => '上傳過程中發生錯誤: ${error}';
}

// Path: displaySettings
class _TranslationsDisplaySettingsZhTw extends TranslationsDisplaySettingsEn {
	_TranslationsDisplaySettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '顯示設定';
	@override String get layoutSettings => '版面配置設定';
	@override String get layoutSettingsDesc => '自訂欄數和斷點配置';
	@override String get gridLayout => '網格版面配置';
	@override String get navigationOrderSettings => '導航排序設定';
	@override String get customNavigationOrder => '自訂導航順序';
	@override String get customNavigationOrderDesc => '調整底部導航欄和側邊欄中頁面的顯示順序';
	@override String get mediaCardSettings => '媒體卡片';
	@override String get followingMarkTitle => '標記已關注的作者';
	@override String get followingMarkDesc => '關注的人頭像右下角帶一枚勾勾，特別關注是星星；訂閱頁只顯示星星，作者頁不標作者本人';
}

// Path: layoutSettings
class _TranslationsLayoutSettingsZhTw extends TranslationsLayoutSettingsEn {
	_TranslationsLayoutSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '版面配置設定';
	@override String get descriptionTitle => '版面配置說明';
	@override String get descriptionContent => '這裡的配置將決定影片、圖庫列表頁面中顯示的欄數。您可以選擇自動模式讓系統根據螢幕寬度自動調整，或選擇手動模式固定欄數。';
	@override String get layoutMode => '版面配置模式';
	@override String get reset => '重設';
	@override String get autoMode => '自動模式';
	@override String get autoModeDesc => '根據螢幕寬度自動調整';
	@override String get manualMode => '手動模式';
	@override String get manualModeDesc => '使用固定欄數';
	@override String get manualSettings => '手動設定';
	@override String get fixedColumns => '固定欄數';
	@override String get columns => '欄';
	@override String get breakpointConfig => '斷點配置';
	@override String get add => '新增';
	@override String get defaultColumns => '預設欄數';
	@override String get defaultColumnsDesc => '大螢幕預設顯示';
	@override String get previewEffect => '預覽效果';
	@override String get screenWidth => '螢幕寬度';
	@override String get addBreakpoint => '新增斷點';
	@override String get editBreakpoint => '編輯斷點';
	@override String get deleteBreakpoint => '刪除斷點';
	@override String get screenWidthLabel => '螢幕寬度';
	@override String get screenWidthHint => '600';
	@override String get columnsLabel => '欄數';
	@override String get columnsHint => '3';
	@override String get enterWidth => '請輸入寬度';
	@override String get enterValidWidth => '請輸入有效寬度';
	@override String get widthCannotExceed9999 => '寬度不能超過9999';
	@override String get breakpointAlreadyExists => '斷點已存在';
	@override String get enterColumns => '請輸入欄數';
	@override String get enterValidColumns => '請輸入有效欄數';
	@override String get columnsCannotExceed12 => '欄數不能超過12';
	@override String get breakpointConflict => '斷點已存在';
	@override String get confirmResetLayoutSettings => '重設版面配置設定';
	@override String get confirmResetLayoutSettingsDesc => '確定要重設所有版面配置設定到預設值嗎？\n\n將復原為：\n• 自動模式\n• 預設斷點配置';
	@override String get resetToDefaults => '重設為預設值';
	@override String get confirmDeleteBreakpoint => '刪除斷點';
	@override String confirmDeleteBreakpointDesc({required Object width}) => '確定要刪除 ${width}px 斷點嗎？';
	@override String get noCustomBreakpoints => '暫無自訂斷點，使用預設欄數';
	@override String get breakpointRange => '斷點區間';
	@override String breakpointRangeDesc({required Object range}) => '${range}px';
	@override String breakpointRangeDescFirst({required Object width}) => '≤${width}px';
	@override String breakpointRangeDescMiddle({required Object start, required Object end}) => '${start}-${end}px';
	@override String get edit => '編輯';
	@override String get delete => '刪除';
	@override String get cancel => '取消';
	@override String get save => '儲存';
}

// Path: bottomNav
class _TranslationsBottomNavZhTw extends TranslationsBottomNavEn {
	_TranslationsBottomNavZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get video => '影片';
	@override String get gallery => '圖庫';
	@override String get subscription => '訂閱';
	@override String get community => '社區';
	@override String get localMedia => '本機';
}

// Path: navigationOrderSettings
class _TranslationsNavigationOrderSettingsZhTw extends TranslationsNavigationOrderSettingsEn {
	_TranslationsNavigationOrderSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '導航排序設定';
	@override String get customNavigationOrder => '自訂導航順序';
	@override String get customNavigationOrderDesc => '拖曳調整底部導航欄和側邊欄中各個頁面的顯示順序';
	@override String get restartRequired => '需重啟應用生效';
	@override String get navigationItemSorting => '導航項目排序';
	@override String get done => '完成';
	@override String get edit => '編輯';
	@override String get reset => '重設';
	@override String get previewEffect => '預覽效果';
	@override String get bottomNavigationPreview => '底部導航欄預覽：';
	@override String get sidebarPreview => '側邊欄預覽：';
	@override String get confirmResetNavigationOrder => '確認重設導航順序';
	@override String get confirmResetNavigationOrderDesc => '確定要將導航順序重設為預設設定嗎？';
	@override String get cancel => '取消';
	@override String get show => '顯示';
	@override String get hide => '隱藏';
	@override String get hidden => '已隱藏';
	@override String get hideHint => '點擊眼睛圖示可顯示或隱藏社區和本機檔案';
	@override String get videoDescription => '瀏覽熱門影片內容';
	@override String get galleryDescription => '瀏覽圖片和畫廊';
	@override String get subscriptionDescription => '查看追蹤使用者的最新內容';
	@override String get forumDescription => '參與社群討論';
	@override String get newsDescription => '瀏覽官方新聞、文章與公告廣播';
	@override String get communityDescription => '論壇討論與官方新聞、文章、公告廣播';
	@override String get localMediaDescription => '瀏覽這台裝置上的影片與圖片';
}

// Path: news
class _TranslationsNewsZhTw extends TranslationsNewsEn {
	_TranslationsNewsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '新聞';
	@override String get newsUpdates => '最新動態';
	@override String get articles => '文章';
	@override String get broadcast => '廣播';
	@override String get openInBrowser => '在瀏覽器中開啟';
}

// Path: searchFilter
class _TranslationsSearchFilterZhTw extends TranslationsSearchFilterEn {
	_TranslationsSearchFilterZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get selectField => '選擇欄位';
	@override String get add => '新增';
	@override String get clear => '清空';
	@override String get clearAll => '清空全部';
	@override String get generatedQuery => '產生的查詢';
	@override String get copyToClipboard => '複製到剪貼簿';
	@override String get copied => '已複製';
	@override String filterCount({required Object count}) => '${count} 個過濾器';
	@override String get filterSettings => '篩選項設定';
	@override String get field => '欄位';
	@override String get operator => '運算子';
	@override String get language => '語言';
	@override String get value => '值';
	@override String get dateRange => '日期範圍';
	@override String get numberRange => '數值範圍';
	@override String get from => '從';
	@override String get to => '到';
	@override String get date => '日期';
	@override String get number => '數值';
	@override String get boolean => '布林值';
	@override String get tags => '標籤';
	@override String get select => '選擇';
	@override String get clickToSelectDate => '點擊選擇日期';
	@override String get pleaseEnterValidNumber => '請輸入有效的數值';
	@override String get pleaseEnterValidDate => '請輸入有效的日期格式 (YYYY-MM-DD)';
	@override String get startValueMustBeLessThanEndValue => '起始值必須小於結束值';
	@override String get startDateMustBeBeforeEndDate => '起始日期必須早於結束日期';
	@override String get pleaseFillStartValue => '請填寫起始值';
	@override String get pleaseFillEndValue => '請填寫結束值';
	@override String get rangeValueFormatError => '範圍值格式錯誤';
	@override String get contains => '包含';
	@override String get equals => '等於';
	@override String get notEquals => '不等於';
	@override String get greaterThan => '>';
	@override String get greaterEqual => '>=';
	@override String get lessThan => '<';
	@override String get lessEqual => '<=';
	@override String get range => '範圍';
	@override String get kIn => '包含任意一項';
	@override String get notIn => '不包含任意一項';
	@override String get username => '使用者名稱';
	@override String get nickname => '暱稱';
	@override String get registrationDate => '註冊日期';
	@override String get description => '描述';
	@override String get title => '標題';
	@override String get body => '內容';
	@override String get author => '作者';
	@override String get publishDate => '發布日期';
	@override String get private => '私密';
	@override String get duration => '時長(秒)';
	@override String get likes => '讚數';
	@override String get views => '觀看數';
	@override String get comments => '評論數';
	@override String get rating => '評級';
	@override String get imageCount => '圖片數量';
	@override String get videoCount => '影片數量';
	@override String get createDate => '建立日期';
	@override String get content => '內容';
	@override String get all => '全部的';
	@override String get adult => '成人的';
	@override String get general => '大眾的';
	@override String get yes => '是';
	@override String get no => '否';
	@override String get users => '使用者';
	@override String get videos => '影片';
	@override String get images => '圖片';
	@override String get posts => '貼文';
	@override String get forumThreads => '論壇主題';
	@override String get forumPosts => '論壇貼文';
	@override String get playlists => '播放清單';
	@override late final _TranslationsSearchFilterSortTypesZhTw sortTypes = _TranslationsSearchFilterSortTypesZhTw._(_root);
	@override String get drawerSubtitle => '變更即時生效';
}

// Path: tagSelector
class _TranslationsTagSelectorZhTw extends TranslationsTagSelectorEn {
	_TranslationsTagSelectorZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get selectTags => '選擇標籤';
	@override String get clickToSelectTags => '點擊選擇標籤';
	@override String get addTag => '新增標籤';
	@override String get removeTag => '移除標籤';
	@override String get deleteTag => '刪除標籤';
	@override String get usageInstructions => '需先新增標籤，然後再從已有的標籤中點擊選中';
	@override String get usageInstructionsTooltip => '使用說明';
	@override String get addTagTooltip => '新增標籤';
	@override String get removeTagTooltip => '刪除標籤';
	@override String get cancelSelection => '取消選擇';
	@override String get selectAll => '全選';
	@override String get cancelSelectAll => '取消全選';
	@override String get delete => '刪除';
}

// Path: anime4k
class _TranslationsAnime4kZhTw extends TranslationsAnime4kEn {
	_TranslationsAnime4kZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get realTimeVideoUpscalingAndDenoising => 'Anime4K 即時影片上採樣和降噪，提升動畫影片品質';
	@override String get settings => 'Anime4K 設定';
	@override String get preset => 'Anime4K 預設';
	@override String get disable => '關閉 Anime4K';
	@override String get disableDescription => '停用影片增強效果';
	@override String get highQualityPresets => '高品質預設';
	@override String get fastPresets => '快速預設';
	@override String get litePresets => '輕量級預設';
	@override String get moreLitePresets => '更多輕量級預設';
	@override String get customPresets => '自訂預設';
	@override late final _TranslationsAnime4kPresetGroupsZhTw presetGroups = _TranslationsAnime4kPresetGroupsZhTw._(_root);
	@override late final _TranslationsAnime4kPresetDescriptionsZhTw presetDescriptions = _TranslationsAnime4kPresetDescriptionsZhTw._(_root);
	@override late final _TranslationsAnime4kPresetNamesZhTw presetNames = _TranslationsAnime4kPresetNamesZhTw._(_root);
	@override String get performanceTip => '💡 提示：根據裝置性能選擇合適的預設，低端裝置建議選擇輕量級預設。';
	@override String get compatibilityTip => '⚠️ 部分行動裝置 GPU（如麒麟 980 / Mali-G76）無法渲染任何自訂著色器。若開啟後出現「有聲音但畫面全黑」，請在此關閉 Anime4K。';
	@override String get autoDisabledOnRenderFailure => '目前裝置 GPU 無法渲染 Anime4K 著色器，已自動關閉。';
}

// Path: siteMode
class _TranslationsSiteModeZhTw extends TranslationsSiteModeEn {
	_TranslationsSiteModeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '站點模式';
	@override String get mainSite => '主站';
	@override String get aiSite => 'AI站';
	@override String drawerSubtitle({required Object currentSite, required Object nextSite}) => '目前 ${currentSite} · 點擊切換到 ${nextSite}';
	@override String get dialogTitle => '切換站點模式';
	@override String get dialogDescription => '切換後會重新整理整個應用，並重設先前已載入的清單與頁面狀態。';
	@override String get chooseLinkTargetTitle => '選擇連結目標站點';
	@override String get chooseLinkTargetDescription => '此連結未包含網域，請選擇要前往主站還是 AI 站。';
	@override String get chooseLinkTargetHint => '進入後，此頁面及其後續詳情請求會沿用你選擇的站點。';
	@override String get alreadyUsing => '目前已是此站點模式。';
	@override String openInSite({required Object site}) => '開啟到 ${site}';
	@override String confirmUsing({required Object site}) => '確認後，後續請求將統一使用 ${site} 模式。';
	@override String switched({required Object site}) => '已切換到 ${site}，應用已重新整理。';
}

// Path: savedSearchConfig
class _TranslationsSavedSearchConfigZhTw extends TranslationsSavedSearchConfigEn {
	_TranslationsSavedSearchConfigZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '已儲存篩選';
	@override String get empty => '還沒有儲存的篩選設定';
	@override String get saveTooltip => '儲存目前篩選';
	@override String get namePromptTitle => '儲存篩選設定';
	@override String get nameLabel => '名稱';
	@override String get nameHint => '請輸入名稱';
	@override String get saveSuccess => '已儲存篩選設定';
	@override String get deleteSuccess => '已刪除篩選設定';
	@override String get addCurrent => '儲存目前篩選';
	@override String get reorderHint => '長按拖曳可調整順序';
	@override String get rename => '重新命名';
	@override String get unnamed => '未命名';
	@override String get noConditions => '全部內容（無篩選）';
	@override String tagsCount({required Object count}) => '${count} 個標籤';
}

// Path: savedSearch
class _TranslationsSavedSearchZhTw extends TranslationsSavedSearchEn {
	_TranslationsSavedSearchZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '已儲存搜尋';
	@override String get empty => '還沒有儲存的搜尋';
	@override String get saveTooltip => '儲存目前搜尋';
	@override String get namePromptTitle => '儲存搜尋';
	@override String get nameLabel => '名稱';
	@override String get nameHint => '請輸入名稱';
	@override String get saveSuccess => '已儲存搜尋';
	@override String get deleteSuccess => '已刪除搜尋';
	@override String get addCurrent => '儲存目前搜尋';
	@override String get reorderHint => '長按拖曳可調整順序';
	@override String get rename => '重新命名';
	@override String get noKeyword => '（無關鍵字）';
	@override String filtersCount({required Object count}) => '${count} 個篩選';
}

// Path: defaultBlacklistReminder
class _TranslationsDefaultBlacklistReminderZhTw extends TranslationsDefaultBlacklistReminderEn {
	_TranslationsDefaultBlacklistReminderZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '偵測到網站預設標籤黑名單';
	@override String get content => '你的帳號目前仍在使用網站為每個新使用者自動設定的預設標籤黑名單。是否前往黑名單管理頁查看並調整？';
	@override String get goManage => '去管理';
	@override String get dismiss => '暫不處理';
}

// Path: hideSensitiveReminder
class _TranslationsHideSensitiveReminderZhTw extends TranslationsHideSensitiveReminderEn {
	_TranslationsHideSensitiveReminderZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get contentFilter => '內容過濾';
	@override String get desc => '開啟後，所有帶敏感標籤的影片和圖片都不會出現在搜尋和列表裡。這和標籤黑名單無關：即使黑名單裡沒有這些標籤，也照樣看不到。與 iwara 網站的帳號設定同步。';
	@override String get blacklistHint => '只隱藏你自己加進去的標籤';
	@override String get turnedOff => '已關閉「隱藏敏感內容」，重新整理列表後生效';
	@override String get turnedOn => '已開啟「隱藏敏感內容」';
	@override String updateFailed({required Object error}) => '更新「隱藏敏感內容」失敗：${error}';
	@override String get reminderTitle => '「隱藏敏感內容」是開著的';
	@override String get reminderContent => '你的 iwara 帳號開著「隱藏敏感內容」，它會把所有帶敏感標籤的影片和圖片從搜尋和列表裡整個藏起來。這和標籤黑名單是兩回事：就算黑名單裡沒有這些標籤，開著它也照樣搜不到、看不到。\n\n只提醒這一次，之後可以在標籤黑名單頁或個人資料頁隨時開關。';
	@override String get keepOn => '保持開啟';
	@override String get goSettings => '前往設定';
	@override String get turnOff => '關閉它';
}

// Path: colorVisionAssist
class _TranslationsColorVisionAssistZhTw extends TranslationsColorVisionAssistEn {
	_TranslationsColorVisionAssistZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '色覺輔助';
	@override String get description => '為色覺障礙使用者矯正影片畫面色彩，可與 Anime4K 同時開啟';
	@override String get galleryDescription => '為色覺障礙使用者矯正圖庫圖片色彩（與播放器開關相互獨立）';
	@override String get galleryDescriptionSpatial => '為色覺障礙使用者矯正圖庫圖片色彩。僅作用於這塊面板裡的 2D 大圖頁——空間幕布上的畫面由原生渲染，不套這個濾鏡';
	@override String get disable => '關閉';
	@override String get disableDescription => '不進行色彩矯正';
	@override String get protanopia => '紅色覺輔助';
	@override String get protanopiaDescription => '適用於紅色覺異常（難以分辨紅色）';
	@override String get deuteranopia => '綠色覺輔助';
	@override String get deuteranopiaDescription => '適用於綠色覺異常（難以分辨綠色）';
	@override String get tritanopia => '藍色覺輔助';
	@override String get tritanopiaDescription => '適用於藍色覺異常（難以分辨藍色與黃色）';
	@override String appliedToast({required Object filterName}) => '已套用${filterName}，畫面即時生效';
	@override String get disabledToast => '已關閉色覺輔助濾鏡';
}

// Path: externalPlayer
class _TranslationsExternalPlayerZhTw extends TranslationsExternalPlayerEn {
	_TranslationsExternalPlayerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '用其他應用程式開啟';
	@override String get description => '把目前影片交給本機的其它播放器，例如 VR 頭顯上的 Skybox、Pigasus，手機上的 MX Player、VLC';
	@override String get openWithOtherApp => '選擇其他應用程式開啟';
	@override String get openWithOtherAppDescription => '彈出系統選擇器，挑一個播放器接手';
	@override String get openWithSystemPlayer => '用系統預設播放器開啟';
	@override String get openWithSystemPlayerDescription => '交給系統關聯的預設影片程式';
	@override String get copyLink => '複製影片連結';
	@override String get copyLinkDescription => '給只能貼上連結的播放器用，例如 Skybox、DeoVR';
	@override String get linkCopied => '影片連結已複製';
	@override String get sourceLocal => '本機檔案';
	@override String get sourceOnline => '線上直連';
	@override String sourceOnlineWithQuality({required Object quality}) => '線上直連 · ${quality}';
	@override String get onlineLinkExpiryHint => '線上直連有時效，外部播放器可能播到一半失效；先下載再轉交最穩';
	@override String get vrPlayerHint => 'VR 播放器沒出現在選擇器裡的話，用「複製影片連結」再到播放器內貼上開啟';
	@override String get noHandler => '找不到能開啟影片的應用程式';
	@override String handoffFailed({required Object message}) => '轉交失敗：${message}';
	@override String get handoffFailedUnknown => '轉交失敗';
	@override String get sourceUnavailable => '拿不到目前影片的位址，請稍後重試';
	@override String get localFileMissing => '本機檔案不存在，可能已被刪除';
	@override String get handedOff => '已交給外部播放器';
	@override String get desktopSectionTitle => '外部播放器';
	@override String get managePlayers => '管理外部播放器';
	@override String get managePlayersDescWindows => 'HereSphere、DeoVR、Whirligig 這類 PCVR 播放器不是系統預設關聯程式，指定它們的 .exe 之後，就能從播放器裡把目前影片直接轉交過去';
	@override String get managePlayersDescMac => '指定 IINA、VLC、mpv 這類播放器的應用程式，之後就能從播放器裡把目前影片直接轉交過去';
	@override String get managePlayersDescLinux => '指定 mpv、VLC、Celluloid 這類播放器的可執行檔，之後就能從播放器裡把目前影片直接轉交過去';
	@override String get pickExecutableHintWindows => '選播放器安裝目錄裡的 .exe 主程式，例如 HereSphere.exe、vlc.exe。桌面捷徑（.lnk）不行';
	@override String get pickExecutableHintMac => '在「應用程式」裡選播放器的 .app，例如 IINA.app；裡面真正的可執行檔會自動定位';
	@override String get pickExecutableHintLinux => '選播放器的可執行檔，例如 /usr/bin/mpv；用 which mpv 就能查到它在哪裡';
	@override String emptyStateGuide({required Object examples}) => '設定好之後，播放頁的「用其他應用程式開啟」裡會直接多出對應的項目。常見的有：${examples}';
	@override String get detectNothingFoundGuide => '沒偵測到已安裝的播放器。裝在自訂目錄、或者是免安裝的綠色版都偵測不到，用「新增播放器」手動指定即可';
	@override String get detectNothingNew => '沒有發現新的播放器，裝了的都已經在清單裡了';
	@override String get detectFailed => '偵測失敗，可以改用「新增播放器」手動指定';
	@override String get advancedOptions => '進階選項';
	@override String get playerNameHint => '留空就用檔名';
	@override String get executablePathRequired => '請先選擇播放器的可執行檔';
	@override String playerCount({required Object count}) => '已設定 ${count} 個';
	@override String get noPlayerConfigured => '還沒有設定任何外部播放器';
	@override String get autoDetect => '自動偵測';
	@override String get detecting => '偵測中…';
	@override String detectFound({required Object count}) => '偵測到 ${count} 個播放器';
	@override String get detectNothingFound => '沒有偵測到新的播放器，可以手動新增';
	@override String get autoDetectedTag => '自動偵測';
	@override String get addPlayer => '新增播放器';
	@override String get editPlayer => '編輯播放器';
	@override String get playerName => '名稱';
	@override String get executablePath => '可執行檔';
	@override String get browse => '瀏覽';
	@override String get argumentTemplate => '啟動參數';
	@override String get argumentTemplateHint => '用 {input} 代表影片路徑或連結；留空就是把它當唯一參數傳給播放器';
	@override String get nameAndPathRequired => '名稱和可執行檔都不能為空';
	@override String get testLaunch => '測試啟動';
	@override String get testLaunched => '播放器已啟動';
	@override String get testFailed => '啟動失敗，請檢查可執行檔路徑';
	@override String get executableMissing => '可執行檔不存在';
	@override String openWithNamed({required Object name}) => '用 ${name} 開啟';
	@override String get managePlayersEntry => '管理外部播放器…';
}

// Path: watchLater
class _TranslationsWatchLaterZhTw extends TranslationsWatchLaterEn {
	_TranslationsWatchLaterZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '稍後再看';
	@override String get addToWatchLater => '稍後再看';
	@override String get removeFromWatchLater => '移出稍後再看';
	@override String get addedToWatchLater => '已加入稍後再看';
	@override String get alreadyInWatchLater => '已經在稍後再看裡了';
	@override String get removedFromWatchLater => '已移出稍後再看';
	@override String removedCount({required Object count}) => '已移出 ${count} 筆';
	@override String get viewWatchLaterList => '檢視清單';
	@override String get addFailed => '加入稍後再看失敗';
	@override String get invalidItem => '已失效';
	@override String get clearWatched => '清除已看完';
	@override String watchedCleared({required Object count}) => '已清除 ${count} 筆看完的內容';
	@override String get noWatchedToClear => '沒有已看完的內容';
	@override String get emptyVideo => '還沒有加入稍後再看的影片';
	@override String get emptyGallery => '還沒有加入稍後再看的圖庫';
	@override String get filterAll => '全部';
	@override String get filterUnwatched => '未看完';
	@override String get sortRecentlyAdded => '最近加入';
	@override String get sortEarliestAdded => '最早加入';
	@override String get watched => '已看完';
	@override String get playlistLoadFailed => '播放清單載入失敗';
	@override String get noPlaylists => '還沒有播放清單';
	@override String get undo => '復原';
	@override String get clearWatchedConfirm => '要清除這個分類下所有已看完的內容嗎？此操作無法復原。';
	@override String get emptyUnwatchedVideo => '沒有未看完的影片';
	@override String get emptyUnwatchedGallery => '沒有未看完的圖庫';
	@override String get queueLoadFailed => '載入失敗，點擊重試';
}

// Path: mediaMenu
class _TranslationsMediaMenuZhTw extends TranslationsMediaMenuEn {
	_TranslationsMediaMenuZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get like => '按讚';
	@override String get unlike => '取消按讚';
	@override String get viewAuthor => '檢視作者主頁';
	@override String inFolders({required Object count}) => '${count} 個收藏夾';
	@override String inPlaylists({required Object count}) => '${count} 個播放清單';
	@override String get downloaded => '已下載';
}

// Path: mediaPreview
class _TranslationsMediaPreviewZhTw extends TranslationsMediaPreviewEn {
	_TranslationsMediaPreviewZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get preview => '預覽';
	@override String get openDetail => '開啟';
	@override String get moreActions => '更多操作';
	@override String get previousImage => '上一張';
	@override String get nextImage => '下一張';
}

// Path: playbackQueue
class _TranslationsPlaybackQueueZhTw extends TranslationsPlaybackQueueEn {
	_TranslationsPlaybackQueueZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String galleryImageCount({required Object count}) => '${count} 張';
	@override String get upNext => '接著看';
	@override String get sourceTab => '來源';
	@override String get emptyQueue => '這個池裡沒有可播的影片';
	@override String get emptyGalleryQueue => '這個池裡沒有可看的圖庫';
	@override String get nowPlaying => '正在播放';
	@override String get myPlaylists => '我的播放清單';
	@override String get authorPlaylists => '作者的播放清單';
	@override String get openQueue => '接著看';
	@override String get continueInQueue => '在目前影片池內續播';
	@override String get continueInQueueSubtitle => '一部播完自動播池裡的下一部；開啟後「播放結束重播」不再生效';
	@override String get repeatDisabledByQueue => '已開啟「池內續播」，重播不再生效';
	@override String get playNext => '下一部';
	@override String get queueEnded => '已經是這個池裡的最後一部了';
	@override String get playNextHint => '點擊播放下一部，長按開啟「接著看」';
	@override String get authorVideos => '作者的影片';
	@override String get authorGalleries => '作者的圖庫';
	@override String get favoriteFolders => '收藏夾';
	@override String get localFiles => '本機檔案';
	@override String get currentFolder => '目前檔案所在資料夾';
	@override String get playThisFolder => '查看本資料夾下的影片池';
	@override String get browseThisFolder => '查看本資料夾下的圖庫池';
	@override String get downloads => '已下載';
	@override String get otherPlaylists => '他人的播放清單';
	@override String get nothingHere => '暫無內容';
}

// Path: vrFormat
class _TranslationsVrFormatZhTw extends TranslationsVrFormatEn {
	_TranslationsVrFormatZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get playInSpace => '在空間播放器中播放';
	@override String get handingOff => '正在交給空間…';
	@override String get title => '播放模式';
	@override String get spatialSectionTitle => '空間播放';
	@override String get spatialSectionDesc => '頭戴裝置上的影片不會畫在這塊面板裡，而是交給空間播放器呈現在幕布上。';
	@override String get spatialPanelEntry => '空間控制面板';
	@override String get spatialPanelEntryDesc => '幕布的遠近、大小、曲率、背景環境，以及倍速、循環、面板自動隱藏，都在空間控制面板裡調。';
	@override String get spatialGuideEntry => '頭戴裝置操作指引';
	@override String get spatialGuideEntryDesc => '控制器按鍵、抓取移動幕布、搖桿快轉與翻頁';
	@override String get spatialFlatOmitted => '觸控手勢、畫質增強與音視訊參數只對 2D 播放器生效；空間播放器用的是另一套引擎，因此不在這裡列出。';
	@override String get spatialGallerySectionTitle => '空間畫廊';
	@override String get spatialGalleryPanelDesc => '幻燈片間隔、短片單條循環、幕布曲率都在空間控制面板裡調。';
	@override String get autoEnterGallery => '點開圖庫圖片自動進入空間畫廊';
	@override String get autoEnterGalleryDesc => '在 Quest 上，點一張圖就把整本圖庫放到空間中的幕布上瀏覽：縮圖膠卷、幻燈片、搖桿翻頁，而不是在這塊面板裡開大圖頁。';
	@override String get panelSettings => '面板與背景';
	@override String get panelSettingsDesc => '這塊應用面板放多遠，背後透出多少真實房間';
	@override String get panelDistance => '面板距離';
	@override String panelDistanceValue({required Object meters}) => '${meters} 公尺';
	@override String get panelResetPlacement => '重設位置';
	@override String get panelResetBackground => '恢復預設';
	@override String get panelBackground => '背景不透明度';
	@override String get panelBackgroundHint => '0%：純黑環境，只剩畫面 · 100%：環境光下的真實房間';
	@override String get panelUnavailable => '面板此刻不在場，稍後再試';
	@override String get desc => '選擇這部影片的畫面要按什麼幾何來放。網站不提供這項資訊，自動辨識只給一個預設檔，最終以你的選擇為準。';
	@override String get sectionFlat => '平面';
	@override String get sectionStereo => '平面立體';
	@override String get sectionPanorama => 'VR 全景';
	@override String get flat => '一般影片';
	@override String get flatDesc => '不做任何處理，按原樣播放';
	@override String get flatSideBySide => '左右 3D';
	@override String get flatSideBySideDesc => '一幀裡左右各一隻眼，只顯示左眼並還原比例';
	@override String get flatTopBottom => '上下 3D';
	@override String get flatTopBottomDesc => '一幀裡上下各一隻眼，只顯示上半幅並還原比例';
	@override String get vr180SideBySide => 'VR180 左右';
	@override String get vr180SideBySideDesc => '半球全景 + 左右雙眼，最常見的 VR 片源';
	@override String get vr180Mono => 'VR180 單目';
	@override String get vr180MonoDesc => '半球全景，整幀只有一隻眼';
	@override String get vr360Mono => 'VR360 單目';
	@override String get vr360MonoDesc => '環繞一圈的全景，整幀只有一隻眼';
	@override String get vr360TopBottom => 'VR360 上下';
	@override String get vr360TopBottomDesc => '環繞一圈的全景 + 上下雙眼';
	@override String get resetView => '重設視角';
	@override String get resetViewDesc => '把環視方向與視野角復位到正前方';
	@override String get resetToAuto => '恢復自動辨識';
	@override String get resetToAutoDesc => '忘掉這部影片的手動選擇，交回給自動判斷';
	@override String get manualBadge => '已手動指定';
	@override String get panoramaHint => '拖曳畫面即可環視，捏合改變視野';
	@override String get gyroControl => '重力感應控制視角';
	@override String get gyroControlDesc => 'VR 全景播放時轉動手機即可環視，拖動畫面仍可微調';
	@override String get gyroPromptTitle => '開啟重力感應？';
	@override String get gyroPromptBody => '是否開啟重力感應，獲得更好的 VR 模擬體驗？此功能可以在設定中關閉。';
	@override String get gyroPromptEnable => '開啟';
	@override String get gyroPromptDecline => '不用了';
	@override String get panoramaGestureNotice => '環視時畫面區的拖曳用於轉頭，快轉請用進度條';
	@override String get shaderUnsupported => '本機不支援即時環視，已退回單眼顯示';
	@override String get handoffTooltip => '換個方式播放';
	@override String get suggestedBadge => '建議';
	@override String suggestedEntryDesc({required Object format}) => '可能是 ${format}，點這裡切過去';
	@override String suggestionTitle({required Object format}) => '這可能是 VR 影片（${format}）';
	@override String get suggestionTitleShort => '這可能是 VR 影片';
	@override String get suggestionAction => '以 VR 播放';
	@override String get suggestionDismiss => '不再提示';
}

// Path: localMedia
class _TranslationsLocalMediaZhTw extends TranslationsLocalMediaEn {
	_TranslationsLocalMediaZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsLocalMediaBrowseZhTw browse = _TranslationsLocalMediaBrowseZhTw._(_root);
	@override String get tabFolders => '檔案目錄';
	@override String get tabFavoriteVideos => '精選影片';
	@override String get tabAllVideos => '所有影片';
	@override String get tabAllImages => '所有圖片';
	@override String get tabDownloadedVideos => '下載完成影片';
	@override String get tabDownloadedGalleries => '下載完成圖庫';
	@override String get title => '本機檔案';
	@override String get sourceOnline => 'Iwara 線上';
	@override String get manageSources => '管理來源';
	@override String get moveToCategory => '移到分類';
	@override String get manageCategories => '管理分類';
	@override String get suggestedFolders => '偵測到含有影片的資料夾';
	@override String get sortRecentlyAdded => '最近加入';
	@override String get sortRecentlyPlayed => '最近播放';
	@override String get sortName => '名稱';
	@override String get sortDuration => '時長';
	@override String get sortSize => '大小';
	@override String get sortFolder => '資料夾';
	@override String get sortRecentlyModified => '最近修改';
	@override String get sortCount => '數量';
	@override String folderCardItemCount({required Object count}) => '${count} 張';
	@override String get downloadsSource => '已下載';
	@override String get builtInSourceHint => '「已下載」由下載模組自動維護';
	@override String get filterByCategory => '依分類篩選';
	@override String get longPressToCategorize => '長按可移到分類';
	@override String get uncategorized => '未分類';
	@override String get setCategoryFailed => '設定分類失敗';
	@override String get categoryUpdated => '已更新分類';
	@override String get addFolder => '新增資料夾';
	@override String get addDeviceVideos => '掃描裝置影片';
	@override String get mediaStoreSourceName => '裝置影片';
	@override String get scanQueued => '排隊等待掃描';
	@override String get itemInfo => '檔案資訊';
	@override String get revealInFolder => '在資料夾中顯示';
	@override String get rescanAll => '全部重新掃描';
	@override String rescanAllStarted({required Object count}) => '開始重新掃描 ${count} 個來源';
	@override String get searchLibrary => '搜尋';
	@override String get searchIncludeSubfolders => '含子資料夾';
	@override String get searchThisFolderOnly => '僅此資料夾';
	@override String searchResultCount({required Object count}) => '找到 ${count} 項';
	@override String get savedServers => '已儲存的 NAS';
	@override String get newServer => '連接新的 NAS';
	@override late final _TranslationsLocalMediaItemInfoLabelsZhTw itemInfoLabels = _TranslationsLocalMediaItemInfoLabelsZhTw._(_root);
	@override String get addSource => '新增來源';
	@override String get addSourceKinds => '資料夾 · NAS';
	@override String get openSettings => '去設定開啟';
	@override String removeSourceLoses({required Object items}) => '以下內容會一起清除，重新新增也找不回來：${items}';
	@override String loseProgress({required Object count}) => '${count} 筆觀看進度';
	@override String loseFavorites({required Object count}) => '${count} 個精選';
	@override String losePinned({required Object count}) => '${count} 個常用目錄';
	@override String loseHidden({required Object count}) => '${count} 個隱藏設定';
	@override String loseCovers({required Object count}) => '${count} 張手選封面';
	@override String get renameSource => '重新命名';
	@override String get renameSourceTitle => '重新命名來源';
	@override String get renameSourceLabel => '名稱';
	@override String get renamed => '已重新命名';
	@override String get nasAggregateHint => 'NAS 上的內容只收錄開啟過的資料夾。沒開啟過的資料夾，裡面的影片和圖片不會出現在這裡。';
	@override String rescanDone({required Object name}) => '「${name}」已更新';
	@override String get unknownSourceHint => '這個來源需要更新版本的應用才能使用';
	@override late final _TranslationsLocalMediaMissingZhTw missing = _TranslationsLocalMediaMissingZhTw._(_root);
	@override late final _TranslationsLocalMediaWebdavZhTw webdav = _TranslationsLocalMediaWebdavZhTw._(_root);
	@override String get mediaStoreUnavailable => '裝置媒體索引僅在 Android 上可用';
	@override String get mediaStorePermissionDenied => '未授予影片存取權限';
	@override String get mediaStorePermissionNeeded => '需要授權才能讀取裝置影片';
	@override String get mediaStoreGrantAction => '授權';
	@override String get rescan => '重新掃描';
	@override String scanning({required Object count}) => '掃描中… 已找到 ${count} 個';
	@override String scanFailed({required Object reason}) => '掃描失敗：${reason}';
	@override String scanTruncated({required Object count}) => '這個資料夾太大了，只收了前 ${count} 個檔案。';
	@override String sourceOverlaps({required Object name}) => '已被資料夾「${name}」涵蓋';
	@override String addedAsPinnedFolder({required Object name, required Object source}) => '「${name}」在「${source}」裡面，已加到常用資料夾';
	@override String alreadyPinnedFolder({required Object name}) => '「${name}」已經在常用資料夾裡了';
	@override String sourceAlreadyAdded({required Object name}) => '已經新增過「${name}」';
	@override String sourceContainsExisting({required Object name}) => '裡面已經有新增過的資料夾「${name}」，暫時不能再新增它的上層資料夾';
	@override String get addSourceFailed => '新增資料夾失敗';
	@override String get fileMissing => '這個檔案已經不在磁碟上了';
	@override String get permissionDenied => '未授予檔案存取權限，新增資料夾前需要先開啟';
	@override String get noVideosFound => '這個資料夾裡沒有影片';
	@override String get emptyTitle => '新增資料夾或連接 NAS，看你已有的影片';
	@override String get emptyPrivacyNote => '只在本機讀取，不上傳任何東西。';
	@override String removeSourceTitle({required Object name}) => '移除「${name}」？';
	@override String get removeSourceBody => '檔案本身一個不動，只是把它從本機媒體庫移出去。';
	@override String get remove => '移除';
	@override String get removeFolder => '移除來源';
	@override String get removeFolderSelectTitle => '選擇要移除的來源';
	@override String get longPressToRemove => '長按可移除這個資料夾';
	@override String get clearProgress => '清除本機觀看記錄';
	@override String clearProgressCount({required Object count}) => '共 ${count} 筆';
	@override String get clearProgressEmpty => '還沒有任何本機觀看記錄';
	@override String get clearProgressTitle => '清除本機觀看記錄？';
	@override String get clearProgressBody => '只刪觀看進度和「已看完」標記，磁碟上的檔案和已加入的資料夾一個不動。';
	@override String clearProgressDone({required Object count}) => '已清除 ${count} 筆本機觀看記錄';
	@override String get clearAction => '清除';
	@override String get iosManualRescanNotice => 'iOS 不會自動發現新檔案，新增或刪除檔案後需要手動重新掃描。';
}

// Path: historyPage
class _TranslationsHistoryPageZhTw extends TranslationsHistoryPageEn {
	_TranslationsHistoryPageZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get removeFromHistory => '從歷史中刪除';
	@override String get removed => '已從歷史中刪除';
	@override String watchedTo({required Object time}) => '看到 ${time}';
	@override String get finished => '已看完';
	@override String clearTabTitle({required Object tab}) => '清空「${tab}」';
	@override String clearTabConfirm({required Object tab}) => '將刪除「${tab}」中的全部歷史記錄，以及對應影片的觀看進度。此操作無法復原。';
	@override String get rangeByLastViewed => '依最後瀏覽時間篩選';
}

// Path: ai
class _TranslationsAiZhTw extends TranslationsAiEn {
	_TranslationsAiZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI';
	@override String get providers => '供應商';
	@override String get providersHint => '新增一個或多個 AI 供應商，再為每項功能指定用哪一個。';
	@override String get addProvider => '新增供應商';
	@override String get noProviders => '還沒有供應商。新增一個之後，翻譯、搜尋和小尾巴才能用上 AI。';
	@override String get pickPreset => '選擇供應商';
	@override String get providerNameLabel => '名稱';
	@override String get apiKey => 'API 金鑰';
	@override String get baseUrl => '端點位址';
	@override String get model => '模型';
	@override String get modelPick => '選擇模型';
	@override String get modelEmpty => '沒抓到模型列表，直接填模型名也可以';
	@override String get advanced => '進階';
	@override String get reasoning => '推理模型';
	@override String get streaming => '串流輸出';
	@override String get structuredOutput => '結構化輸出';
	@override String get structuredOutputHint => 'AI 搜尋要用它。不少中轉端點並不支援，搜尋老是失敗就關掉。';
	@override String get temperature => '溫度';
	@override String get maxTokens => '輸出上限（token）';
	@override String get maxTokensAuto => '自動（模型上限）';
	@override String get test => '測試';
	@override String get testOk => '連線正常';
	@override String get deleteProvider => '刪除供應商';
	@override String get usedBy => '正在用於';
	@override String get taskBindings => '功能分配';
	@override String get taskBindingsHint => '每項功能可以指定不同的供應商。';
	@override String get taskTranslate => '翻譯';
	@override String get taskSearch => 'AI 搜尋';
	@override String get taskSignature => '小尾巴';
	@override String get taskAuto => '自動';
	@override String get usage => '用量';
	@override String get usageCalls => '呼叫';
	@override String get usageTokens => 'token';
	@override String get usageFailures => '失敗';
	@override String get usageReset => '清空統計';
	@override String get usageEmpty => '還沒有呼叫紀錄';
	@override String get openSettings => '前往 AI 設定';
	@override String get notConfigured => '未設定';
	@override String get searchTitle => 'AI 搜尋';
	@override String get searchHint => '用一句話描述你想找什麼，AI 會替你填好搜尋詞和篩選條件。';
	@override String get searchPlaceholder => '例如：播放量破萬的最新 MMD';
	@override String get searchApply => '用這些條件搜尋';
	@override String get searchEmpty => '沒能從這句話裡解析出搜尋條件，換個說法試試';
	@override String get searchFilters => '篩選條件';
	@override String searchSwitchSegment({required Object segment}) => '切換到「${segment}」';
	@override String get searchGenerating => '正在理解…';
	@override String get searchRetrying => '上一次失敗了，正在重試…';
	@override String searchRetryReason({required Object reason}) => '失敗原因：${reason}';
	@override String get searchStageWaiting => '已送出請求，等待回應…';
	@override String get searchStageThinkingNext => '正在繼續思考…';
	@override String get searchStageReasoning => '正在推理…';
	@override String get searchStageTool => '正在試搜…';
	@override String searchStageDrafting({required Object chars}) => '正在寫答案 · 已 ${chars} 字';
	@override String get searchStageParsing => '正在整理結果…';
	@override String get searchThinking => '思考過程';
	@override String get searchKeywordNeedsQuotes => '這個關鍵詞沒加引號，iwara 會把它拆碎了鬆散匹配——按這個排序，第一頁多半與它無關。給它加上英文雙引號，或者改成按相關度排序。';
	@override String searchToolProbing({required Object query}) => '試搜 ${query}';
	@override String searchToolFound({required Object count, required Object titles}) => '約 ${count} 筆 · ${titles}';
	@override String searchToolFailed({required Object reason}) => '試搜失敗：${reason}';
	@override String searchToolFilterCount({required Object count}) => '${count} 個篩選';
	@override String searchToolExpanded({required Object tags}) => '按 ${tags} 補搜';
	@override String searchToolLookupTags({required Object terms}) => '查標籤 ${terms}';
	@override String get searchToolTagMissing => '詞庫裡沒有';
	@override String searchToolFindUser({required Object name}) => '查作者 ${name}';
	@override String searchToolUsersFound({required Object count, required Object users}) => '${count} 位 · ${users}';
	@override String get searchPlanTitle => '搜尋方案';
	@override String searchPlanEstimate({required Object count}) => '約 ${count} 筆';
	@override String searchToolCount({required Object count}) => '查了 ${count} 次';
	@override String get searchWillExpandTags => '會自動按標籤補搜';
	@override String get searchTraceReasoning => '推理';
	@override String searchFiltersDropped({required Object count}) => '已移除 ${count} 條本板塊沒有的篩選。';
	@override String get revealKey => '顯示';
	@override String get hideKey => '隱藏';
	@override String get connection => '連線';
	@override String get providerEnabled => '啟用';
	@override String get providerEnabledHint => '關掉之後設定還在，只是不再用這一家。';
	@override String providerModelCount({required Object count}) => '${count} 個模型';
	@override String get noModels => '沒有模型';
	@override String get noModelsHint => '還沒有模型。從伺服器拉一張清單，或者直接填模型名。';
	@override String get missingApiKey => '缺少金鑰';
	@override String get providerGone => '這家供應商已經不在了。';
	@override String get deleteProviderConfirm => '刪除這家供應商？它底下的模型和功能分配會一起消失。';
	@override String get getApiKey => '去拿一個金鑰';
	@override String get providerDocs => '文件';
	@override String get models => '模型';
	@override String get fetchModels => '從伺服器拉取';
	@override String get fetchModelsHint => '從這個端點真有的模型裡挑，不用猜名字。';
	@override String get addModel => '手填模型名';
	@override String get deleteModel => '移除模型';
	@override String get modelUnknown => '目錄裡沒有這條，能力未知';
	@override String get serverDefaultModel => '伺服器預設模型';
	@override String get resetToDefault => '重設為預設';
	@override String contextWindow({required Object tokens}) => '上下文 ${tokens}';
	@override String get capFunctionCall => '函式呼叫';
	@override String get capReasoning => '推理';
	@override String get capStructuredOutput => 'JSON 輸出';
	@override String get capVision => '看圖';
	@override String get capFileInput => '讀檔案';
	@override String get triOn => '開';
	@override String get triOff => '關';
	@override String get triAutoOn => '自動（開）';
	@override String get triAutoOff => '自動（關）';
	@override String get triAutoUnknown => '自動（未知）';
	@override String endpointPreview({required Object url}) => '實際會請求 ${url}';
	@override String get endpointTrailingSlash => '結尾這個斜線會讓路徑裡多出一個 //。';
	@override String get endpointMissingVersion => '沒有版本段——多數 OpenAI 相容端點要帶 /v1。';
	@override String get modelOverrideHint => '下面每一項都可以不填。不動它就跟著模型自己的能力和內建目錄走。';
	@override String followCatalog({required Object value}) => '跟隨目錄：${value}';
	@override String get userOverride => '你改過了';
	@override String get sendTemperature => '下發 temperature';
	@override String get sendTemperatureHint => '有的端點收到這個參數會直接拒絕請求。';
	@override String maxTokensFromCatalog({required Object tokens}) => '目錄裡寫的是 ${tokens}';
	@override String get contextWindowLabel => '上下文長度';
	@override String get contextWindowUnknown => '目錄裡沒記，照模型文件填';
	@override String get maxTokensHint => '留空＝跟隨目錄。填 0 ＝ 根本不發這個參數，由伺服器用該模型自己的上限。';
	@override String catalogVersion({required Object version}) => '供應商目錄 ${version}';
	@override String get catalogMissing => '供應商目錄還沒就緒。';
	@override String get searchModel => '搜尋模型';
	@override String get searchProvider => '搜尋供應商';
	@override String get customProvider => '自訂（OpenAI 相容端點）';
	@override String get customProviderHint => '清單裡沒有的中轉或自建閘道走這條。';
	@override String get wizardNext => '下一步';
	@override String get wizardApiKeyTitle => '填金鑰';
	@override String get wizardModelsTitle => '選模型';
	@override String get wizardVerifyTitle => '驗證';
	@override String get wizardModelsHint => '這些是端點自己報上來的，挑你想用的。';
	@override String get wizardModelsFallbackHint => '沒拉到清單，這些是這一家常見的模型。';
	@override String get wizardNoModels => '拿不到清單。跳過這一步，回頭手填模型名也行——模型名留空同樣能用，伺服器會挑它的預設模型。';
	@override String get wizardVerifyHint => '真發一次請求。清單裡有的模型不一定能用，而這家端點認不認 JSON schema，也只有發一次才知道。';
	@override String get wizardCheckChat => '發一條測試訊息';
	@override String get wizardCheckSchema => '偵測 JSON 輸出支援';
	@override String get wizardCheckSchemaWarn => '這家端點會忽略 JSON schema。AI 搜尋仍然能用（走提示詞契約那條路），只是慢一點。';
	@override String get unsavedBadge => 'Unsaved changes';
	@override String get unsavedTitle => 'Unsaved changes';
	@override String get unsavedBody => 'This page has changes you haven\'t saved yet. Leaving now discards them.';
	@override String get saveAndLeave => 'Save and leave';
	@override String get discardChanges => 'Discard';
	@override String get savedToast => 'Saved';
}

// Path: followSearch
class _TranslationsFollowSearchZhTw extends TranslationsFollowSearchEn {
	_TranslationsFollowSearchZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get scopeLoaded => '已載入';
	@override String get scopeAll => '整個清單';
	@override String get hint => '搜尋暱稱或 @使用者名稱';
	@override String get loaded => '已載入資料';
	@override String get all => '全量搜尋';
	@override String loadedCount({required Object count, required Object total}) => '已載入 ${count} / ${total}';
	@override String get noLoadedMatches => '已載入資料中沒有符合的結果，可嘗試全量搜尋。';
	@override String get noAllMatches => '完整清單中沒有符合的結果。';
	@override String get noLocalMatches => '沒有符合的特別關注。';
	@override String get probing => '正在探測介面支援的最大分頁大小…';
	@override String complete({required Object count, required Object size, required Object rounds}) => '全量資料已就緒：${count} 位使用者 · 每頁 ${size} 筆 · 共 ${rounds} 次請求';
	@override String get incomplete => '全量資料尚未載入完整，仍可搜尋已載入結果。';
	@override String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 位使用者 · 每頁 ${size} 筆 · 請求 ${done} / 約 ${rounds} 輪 · 預計還需 ${time}';
	@override String get longWait => '清單較大時可能需要等待很久。預估已增加等待餘裕，並會依實際請求速度更新。';
	@override String get failed => '載入未完成，可搜尋已載入結果或重試。';
	@override String get cancelled => '已取消載入，已取得的資料會保留。';
	@override String seconds({required Object value}) => '${value} 秒';
	@override String minutes({required Object value}) => '${value} 分鐘';
	@override String get continueSearch => '繼續載入';
}

// Path: pagedSearch
class _TranslationsPagedSearchZhTw extends TranslationsPagedSearchEn {
	_TranslationsPagedSearchZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get mediaHint => '搜尋標題或作者';
	@override String get authorWorksHint => '搜尋該作者的作品';
	@override String get nameHint => '搜尋名稱';
	@override String get noMatches => '沒有符合的結果。';
	@override String get scopeLoaded => '已載入';
	@override String get scopeAll => '整個清單';
	@override String get all => '全量搜尋';
	@override String loadedCount({required Object count, required Object total}) => '已載入 ${count} / ${total}';
	@override String get noLoadedMatches => '已載入資料中沒有符合的結果，可嘗試全量搜尋。';
	@override String get noAllMatches => '完整清單中沒有符合的結果。';
	@override String get probing => '正在探測介面支援的最大分頁大小…';
	@override String complete({required Object count, required Object size, required Object rounds}) => '全量資料已就緒：${count} 項 · 每頁 ${size} 筆 · 共 ${rounds} 次請求';
	@override String get incomplete => '全量資料尚未載入完整，仍可搜尋已載入結果。';
	@override String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 項 · 每頁 ${size} 筆 · 請求 ${done} / 約 ${rounds} 輪 · 預計還需 ${time}';
	@override String get longWait => '清單較大時可能需要等待很久。預估已增加等待餘裕，並會依實際請求速度更新。';
	@override String get failed => '載入未完成，可搜尋已載入結果或重試。';
	@override String get cancelled => '已取消載入，已取得的資料會保留。';
	@override String seconds({required Object value}) => '${value} 秒';
	@override String minutes({required Object value}) => '${value} 分鐘';
	@override String get continueSearch => '繼續載入';
}

// Path: poll
class _TranslationsPollZhTw extends TranslationsPollEn {
	_TranslationsPollZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '投票';
	@override String get chooseThenVote => '選一個選項，再點「投票」';
	@override String get vote => '投票';
	@override String get voteIrreversible => '投出後無法修改';
	@override String get youVoted => '你已投票';
	@override String totalVotes({required Object count}) => '共 ${count} 票';
	@override String get loginToVote => '登入後投票';
	@override String get notFound => '這個投票已被刪除';
	@override String get loadFailed => '投票載入失敗';
	@override String get alreadyVoted => '你已經投過這個投票了';
	@override String get voteFailed => '投票未能送出';
	@override String get copyLink => '複製投票連結';
	@override String get translateFailed => '投票翻譯失敗';
}

// Path: frameInterp
class _TranslationsFrameInterpZhTw extends TranslationsFrameInterpEn {
	_TranslationsFrameInterpZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '補幀任務';
	@override String get action => '補幀（產生 2 倍幀率版本）';
	@override String get playInterpolated => '播放補幀版本';
	@override String get playOriginal => '播放原影片';
	@override String get deleteInterpolated => '同時刪除補幀版本';
	@override String get deleteInterpolatedDesc => '補幀後的影片檔案和它的任務紀錄一起刪除';
	@override String get deleteInterpolatedOnly => '刪除補幀版本';
	@override String get deleteInterpolatedOnlyTitle => '刪除補幀版本？';
	@override String get deleteInterpolatedOnlyBody => '只刪除補幀後的影片檔案和它的任務紀錄，原影片保留不動。之後還可以重新補幀。';
	@override String get interpolatedDeleted => '已刪除補幀版本';
	@override String get deleteInterpolatedFailed => '補幀版本沒有刪掉，檔案可能正被佔用或沒有權限';
	@override String get viewTasks => '查看補幀任務';
	@override String get badge => '補幀';
	@override String fpsBadge({required Object fps}) => '${fps} 幀';
	@override String specLine({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} fps';
	@override String runningDetail({required Object percent, required Object speed}) => '${percent}% · ${speed} fps';
	@override String get preparing => '準備中…';
	@override String get outputMissing => '補幀檔案已不存在';
	@override String get empty => '還沒有補幀任務';
	@override String get emptyHint => '在「本機檔案」或「下載列表」中對影片選擇「補幀」。';
	@override String get clearFinished => '清除已結束的記錄';
	@override late final _TranslationsFrameInterpStatusZhTw status = _TranslationsFrameInterpStatusZhTw._(_root);
	@override late final _TranslationsFrameInterpActionsZhTw actions = _TranslationsFrameInterpActionsZhTw._(_root);
	@override late final _TranslationsFrameInterpConfirmZhTw confirm = _TranslationsFrameInterpConfirmZhTw._(_root);
	@override late final _TranslationsFrameInterpToastZhTw toast = _TranslationsFrameInterpToastZhTw._(_root);
	@override late final _TranslationsFrameInterpRejectZhTw reject = _TranslationsFrameInterpRejectZhTw._(_root);
	@override late final _TranslationsFrameInterpErrorZhTw error = _TranslationsFrameInterpErrorZhTw._(_root);
	@override late final _TranslationsFrameInterpNotificationZhTw notification = _TranslationsFrameInterpNotificationZhTw._(_root);
	@override late final _TranslationsFrameInterpComponentZhTw component = _TranslationsFrameInterpComponentZhTw._(_root);
	@override late final _TranslationsFrameInterpRemoteZhTw remote = _TranslationsFrameInterpRemoteZhTw._(_root);
}

// Path: tagsPromo
class _TranslationsTagsPromoZhTw extends TranslationsTagsPromoEn {
	_TranslationsTagsPromoZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get line => '標籤太少？管理標籤麻煩？推薦作者試試我們的網頁擴充功能';
	@override String get title => '讓作者更方便地打標籤';
	@override String get tagline => '給創作者的 Iwara 網頁端增強 · 電腦瀏覽器使用';
	@override String get intro => '把它推薦給作者，作者為作品挑標籤、整理標籤都會省事很多。';
	@override String get fTags => '多語言標籤選擇';
	@override String get fPublish => '分步發布';
	@override String get fDrafts => '草稿與範本';
	@override String get fWall => '作品管理牆';
	@override String get open => '查看擴充功能';
}

// Path: userRole
class _TranslationsUserRoleZhTw extends TranslationsUserRoleEn {
	_TranslationsUserRoleZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get user => '一般使用者';
	@override String get current => '目前身分';
	@override String get limitedCan => '可以留言、發論壇文章和回覆，也能上傳作品';
	@override String get limitedReview => '發出的內容要先經版主審核：幾分鐘到幾天不等';
	@override String get limitedPromote => '升級看的是留言和論壇回覆：通過審核的夠多後自動升為一般使用者，不是靠上傳影片或圖庫';
	@override String get limitedBanned => '曾被封鎖的帳號會降到這裡，且不會自動升級';
	@override String get restrictedBasic => '只能使用網站最基礎的功能';
	@override String get restrictedNoInteract => '不能與其他使用者有任何互動';
	@override String get restrictedWho => '用於被封鎖的帳號或特殊情況';
	@override String get admin => '管理員';
	@override String get adminDesc => '可以使用網站的全部功能。';
	@override String get officer => '管理官';
	@override String get officerDesc => '可以管理網站頁面和規則等後台功能，並擁有最高級別的處理權限。';
	@override String get moderator => '版主';
	@override String get moderatorDesc => '負責基礎的社群管理：封鎖使用者、編輯或刪除使用者發布的內容。';
	@override String get janitor => '社群助理';
	@override String get janitorDesc => '可以存取一般人看不到的頁面（如私人影片、管理面板），並能發出警告；同時享有進階會員的全部權益。';
	@override String get limited => '受限使用者';
	@override String get restricted => '限制使用者';
}

// Path: donate
class _TranslationsDonateZhTw extends TranslationsDonateEn {
	_TranslationsDonateZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get button => '打賞';
	@override String title({required Object name}) => '支持 ${name}';
	@override String get lead => 'Iwara 上的打賞使用站內貨幣 Wura 完成，需要到網頁版操作。';
	@override String get step1Title => '準備 Wura';
	@override String get step1 => '在 Iwara 商店購買 Wura 兌換券，兌換碼會寄到信箱';
	@override String get step2Title => '兌換到錢包';
	@override String get step2 => '在網頁版兌換兌換碼，餘額會出現在你的錢包裡';
	@override String get step3Title => '在主頁上打賞';
	@override String step3({required Object name}) => '打開 ${name} 的主頁，點「捐」，填好數量和留言即可';
	@override String get whatIsWura => '什麼是 Wura？';
	@override String get loadFailed => '說明沒有載入，可以先到網頁版看看';
	@override String get openWeb => '前往網頁版打賞';
	@override String whyOnlySome({required Object program}) => '為什麼有的作者有這個按鈕，有的沒有？只有加入 Iwara「${program}」的作者才能收打賞，所以按鈕只會出現在他們的影片、圖庫和主頁上。';
	@override String get programName => '創作者計畫';
}

// Path: tagPicker
class _TranslationsTagPickerZhTw extends TranslationsTagPickerEn {
	_TranslationsTagPickerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '標籤';
	@override String get searchHint => '搜尋標籤';
	@override String get clearSearch => '清除搜尋';
	@override String get translatedShort => '譯';
	@override String get originalShort => '原';
	@override String get showTranslated => '顯示譯名';
	@override String get showOriginal => '顯示原名';
	@override String get browseAll => '瀏覽全部標籤';
	@override String get browseByGroup => '按分組瀏覽';
	@override String get back => '返回';
	@override String get close => '關閉';
	@override String get recommended => '推薦';
	@override String get allGroups => '全部分組';
	@override String get searchTitle => '搜尋';
	@override String get noMatch => '沒有符合的標籤';
	@override String get unknownTag => '未收錄';
	@override String get exclude => '排除';
	@override String get toInclude => '改為包含';
	@override String get toExclude => '改為排除';
	@override String get select => '選取';
	@override String get deselect => '取消選取';
	@override String removeTag({required Object name}) => '移除 ${name}';
	@override String get modeAll => '全部';
	@override String get modeAny => '任一';
	@override String get modeLabel => '多個標籤的比對方式';
	@override String get clear => '清空';
	@override String get cancel => '取消';
	@override String get apply => '套用';
	@override String get done => '完成';
	@override String selectedCount({required Object n}) => '已選 ${n} 個';
	@override String limitUsed({required Object used, required Object limit}) => '已用 ${used} / ${limit}';
	@override String limitReached({required Object limit}) => '最多 ${limit} 個';
	@override String get alreadyListed => '已在名單裡';
	@override String sameAs({required Object name}) => '同 ${name}';
	@override String get otherBlock => '其他';
	@override String drillInto({required Object name, required Object n}) => '${name} 底下的 ${n} 個標籤';
	@override String get toc => '本頁目錄';
	@override String get needCategory => '選一個分類';
	@override late final _TranslationsTagPickerHomeZhTw home = _TranslationsTagPickerHomeZhTw._(_root);
	@override late final _TranslationsTagPickerWorkZhTw work = _TranslationsTagPickerWorkZhTw._(_root);
	@override late final _TranslationsTagPickerDisplayZhTw display = _TranslationsTagPickerDisplayZhTw._(_root);
	@override late final _TranslationsTagPickerManageZhTw manage = _TranslationsTagPickerManageZhTw._(_root);
	@override Map<String, String> get groups => {
		'work': '作品',
		'character': '角色',
		'music': '音樂',
		'genre': '題材',
		'appearance': '外觀',
		'outfit': '服裝',
		'adult': '成人',
		'creator': '作者',
		'format': '規格',
		'category': '分類',
		'other': '其他',
	};
	@override Map<String, String> get subs => {
		'work_game': '遊戲',
		'work_anime_manga': '動漫',
		'work_vtuber': 'VTuber',
		'work_vocal_synth': '虛擬歌手',
		'work_film_tv': '影視',
		'work_other': '其他',
		'character_game': '遊戲',
		'character_anime_manga': '動漫',
		'character_vtuber': 'VTuber',
		'character_vocal_synth': '虛擬歌手',
		'character_film_tv': '影視',
		'character_original': '原創',
		'character_other': '其他',
		'music_song': '歌曲',
		'music_artist': '歌手 · 團體',
		'appearance_hair_eyes': '髮色 · 瞳色',
		'appearance_body': '身材',
		'appearance_species': '種族 · 獸耳',
		'appearance_other': '其他',
		'outfit_swimwear': '泳裝',
		'outfit_underwear': '內衣',
		'outfit_uniform': '制服',
		'outfit_traditional': '傳統服飾',
		'outfit_costume': '角色服',
		'outfit_accessory': '配飾',
		'outfit_exposure': '穿著狀態',
		'outfit_other': '其他',
		'act_sex': '性愛',
		'act_oral': '口',
		'act_anal': '後庭',
		'act_masturbation': '自慰',
		'act_toy': '道具',
		'act_group': '多人',
		'act_position': '體位',
		'act_other': '其他行為',
		'fetish_relationship': '關係',
		'fetish_domination': '支配',
		'fetish_body': '身體',
		'fetish_fluid': '體液',
		'fetish_monster': '異種',
		'fetish_other': '其他癖好',
		'genre_dance': '舞蹈',
		'genre_story': '劇情',
		'genre_music_video': 'MV · 翻跳',
		'genre_animation': '畫風 · 動畫',
		'genre_parody': '惡搞',
		'genre_setting': '場景 · 節日',
		'genre_other': '其他',
		'format_quality': '畫質',
		'format_orientation': '畫幅',
		'format_camera': '鏡頭 · 視角',
		'format_vr': 'VR',
		'format_tool': '工具',
		'format_other': '其他',
	};
}

// Path: common.pagination
class _TranslationsCommonPaginationZhTw extends TranslationsCommonPaginationEn {
	_TranslationsCommonPaginationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String totalItems({required Object num}) => '共 ${num} 項';
	@override String get jumpToPage => '跳轉到指定頁面';
	@override String pleaseEnterPageNumber({required Object max}) => '請輸入頁碼 (1-${max})';
	@override String get pageNumber => '頁碼';
	@override String get jump => '跳轉';
	@override String invalidPageNumber({required Object max}) => '請輸入有效頁碼 (1-${max})';
	@override String get invalidInput => '請輸入有效頁碼';
	@override String get waterfall => '瀑布流';
	@override String get pagination => '分頁';
}

// Path: errors.network
class _TranslationsErrorsNetworkZhTw extends TranslationsErrorsNetworkEn {
	_TranslationsErrorsNetworkZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get basicPrefix => '網路錯誤 - ';
	@override String get failedToConnectToServer => '連接伺服器失敗';
	@override String get serverNotAvailable => '伺服器不可用';
	@override String get requestTimeout => '請求超時';
	@override String get unexpectedError => '意外錯誤';
	@override String get invalidResponse => '無效的回應';
	@override String get invalidRequest => '無效的請求';
	@override String get invalidUrl => '無效的URL';
	@override String get invalidMethod => '無效的方法';
	@override String get invalidHeader => '無效的頭部';
	@override String get invalidBody => '無效的體';
	@override String get invalidStatusCode => '無效的狀態碼';
	@override String get serverError => '伺服器錯誤';
	@override String get requestCanceled => '請求已取消';
	@override String get invalidPort => '無効な埠口';
	@override String get proxyPortError => '代理埠口設定異常';
	@override String get connectionRefused => '連接被拒絕';
	@override String get networkUnreachable => '網路不可達';
	@override String get noRouteToHost => '無法找到主機';
	@override String get connectionFailed => '連線失敗';
	@override String get sslConnectionFailed => 'SSL連線失敗，請檢查網路設定';
}

// Path: settings.proxyEditor
class _TranslationsSettingsProxyEditorZhTw extends TranslationsSettingsProxyEditorEn {
	_TranslationsSettingsProxyEditorZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get description => '填寫代理軟體或伺服器提供的位址和 HTTP 連接埠。';
	@override String get hostLabel => '伺服器位址';
	@override String get portLabel => '連接埠';
	@override String get fieldsHelp => '位址填寫 IP 或網域，連接埠使用代理軟體的 HTTP 或混合連接埠。貼上完整位址會自動拆分，請勿填寫訂閱連結。';
	@override String get hostRequired => '請填寫伺服器位址。';
	@override String get invalidHost => '請填寫 IP 或網域，例如 127.0.0.1 或 proxy.example.com。';
	@override String get portRequired => '請填寫連接埠。';
	@override String get invalidPort => '連接埠應為 1–65535 之間的數字。';
	@override String useSystemProxy({required Object address}) => '使用 ${address}';
	@override String get saved => '已儲存';
	@override String get testConnection => '測試連線';
	@override String get testing => '測試中…';
	@override String get testSuccess => '此代理可以存取 Google。測試不會啟用代理。';
	@override String get testFailure => '無法透過此代理存取 Google。請確認代理軟體正在執行，並檢查位址和 HTTP 連接埠。';
	@override String get enabled => '重新啟動後使用已儲存的代理。';
	@override String get disabled => '使用目前的網路連線。';
}

// Path: settings.keybinding
class _TranslationsSettingsKeybindingZhTw extends TranslationsSettingsKeybindingEn {
	_TranslationsSettingsKeybindingZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '鍵盤快捷鍵';
	@override String get entryLabel => '鍵盤快捷鍵';
	@override String get entryDesc => '自訂應用的鍵盤快捷鍵（主要用於桌面端）';
	@override String get desktopHint => '快捷鍵主要在桌面端鍵盤上生效，行動端通常使用手勢控制。';
	@override String get resetAll => '全部恢復預設';
	@override String get resetAllConfirm => '確定要將所有快捷鍵恢復為預設設定嗎？';
	@override String get resetToDefault => '恢復預設';
	@override String get resetScope => '恢復此區域預設';
	@override String get notSet => '未設定';
	@override String get addShortcut => '新增快捷鍵';
	@override String get removeShortcut => '移除此快捷鍵';
	@override String get pressNewShortcut => '請按下新的快捷鍵…';
	@override String get recordingCancelHint => '按 Esc 取消';
	@override String get mouseHint => '也可綁定滑鼠側鍵（後退 / 前進）或中鍵';
	@override String get mouseNotSupportedInScope => '此區域不處理滑鼠按鍵，請改用鍵盤';
	@override String get capabilityKeyboardOnly => '本區域只接受鍵盤按鍵';
	@override String get capabilityKeyboardAndMouse => '本區域接受鍵盤按鍵，以及滑鼠中鍵 / 側鍵';
	@override String get capabilityKeyboardAndMouseMobile => '本區域接受鍵盤按鍵，以及滑鼠中鍵 / 前進鍵（後退鍵已被系統用作返回，無法綁定）';
	@override String get rejectMultipleButtons => '請一次只按一個滑鼠鍵';
	@override String get rejectPlatformBack => '該按鍵已被系統用作「返回」，綁定後會返回兩次';
	@override String get detectedLabel => '偵測到';
	@override String get reservedKey => '該按鍵為系統保留，無法綁定';
	@override String reservedForGlobalBack({required Object action}) => '該按鍵是「${action}」的快捷鍵，本區域保留給它，否則在這裡就退不出去了';
	@override String get conflictTitle => '快捷鍵衝突';
	@override String conflictMessage({required Object action}) => '該組合已綁定到「${action}」，繼續將解除其原有綁定。';
	@override String get conflictContinue => '仍然綁定';
	@override String get shadowWarningTitle => '全域快捷鍵重疊';
	@override String shadowWarningMessage({required Object action}) => '該組合已全域綁定到「${action}」。在此綁定會在此區域內覆蓋該動作。';
	@override String globalShadowedMessage({required Object scope, required Object action}) => '該組合已在「${scope}」中綁定到「${action}」，進入該區域後此全域快捷鍵會被其覆蓋。';
	@override String get searchHint => '搜尋快捷鍵…';
	@override String get scopeGlobal => '全域';
	@override String get scopeGallery => '圖庫';
	@override String get scopeVideo => '影片';
	@override String get categoryNavigation => '導覽';
	@override String get categoryZoom => '縮放';
	@override String get categoryPlayback => '播放控制';
	@override String get categorySeek => '進度';
	@override String get categoryVolume => '音量';
	@override String get categoryDisplay => '顯示';
	@override String get actionGlobalBack => '返回';
	@override String get actionGalleryNext => '下一張';
	@override String get actionGalleryPrevious => '上一張';
	@override String get actionGalleryZoomIn => '放大';
	@override String get actionGalleryZoomOut => '縮小';
	@override String get actionGalleryResetZoom => '重置縮放';
	@override String get actionGalleryPlayPause => '播放 / 暫停';
	@override String get actionGallerySeekBackward => '快退';
	@override String get actionGallerySeekForward => '快進';
	@override String get actionGalleryToggleMute => '靜音切換';
	@override String get actionPlayPause => '播放 / 暫停';
	@override String get actionSpeedUp => '加快倍速';
	@override String get actionSpeedDown => '減慢倍速';
	@override String get actionSeekForward => '快進';
	@override String get actionSeekBackward => '快退';
	@override String get actionVolumeUp => '增大音量';
	@override String get actionVolumeDown => '減小音量';
	@override String get actionToggleMute => '靜音切換';
	@override String get actionToggleFullscreen => '全螢幕切換';
	@override String get seekLongPressHint => '長按快進 / 快退鍵可觸發長按倍速模式';
	@override String get zoomSectionTitle => '畫面縮放（固定）';
	@override String get zoomFixedNote => '以下快捷鍵為固定，無法修改';
	@override String get zoomScaleLabel => '縮放畫面';
	@override String get zoomScaleHint => 'Ctrl + 滾輪';
	@override String get zoomRotateLabel => '旋轉畫面';
	@override String get zoomRotateHint => 'Shift + 滾輪';
	@override String get zoomPinchGesture => '雙指捏合';
	@override String get zoomTwoFingerRotateGesture => '雙指旋轉';
}

// Path: settings.forumSettings
class _TranslationsSettingsForumSettingsZhTw extends TranslationsSettingsForumSettingsEn {
	_TranslationsSettingsForumSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get name => '論壇';
	@override String get configureYourForumSettings => '配置您的論壇設定';
}

// Path: settings.gallerySettings
class _TranslationsSettingsGallerySettingsZhTw extends TranslationsSettingsGallerySettingsEn {
	_TranslationsSettingsGallerySettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get gallerySettingsTitle => '圖庫設定';
	@override String get gallerySettingsSubtitle => '設定圖庫檢視器偏好';
	@override String get defaultViewerQuality => '預設清晰度';
	@override String get defaultViewerQualityDesc => '開啟圖庫檢視器時預設顯示哪一種清晰度。';
}

// Path: settings.blockSettings
class _TranslationsSettingsBlockSettingsZhTw extends TranslationsSettingsBlockSettingsEn {
	_TranslationsSettingsBlockSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '內容封鎖';
	@override String get subtitle => '當影片或圖庫的標題命中關鍵字或正規、帶有被封鎖的標籤，或來自被封鎖的使用者時，自動隱藏。所有比對都在本機完成，不會上傳。';
	@override String get blocked => '已封鎖';
	@override String get reveal => '顯示';
	@override String get reblock => '重新封鎖';
	@override String get why => '為何被封鎖';
	@override String get manageRules => '管理封鎖規則';
	@override String reasonKeyword({required Object value}) => '標題包含「${value}」';
	@override String reasonRegex({required Object value}) => '標題符合正規「${value}」';
	@override String get reasonUser => '來自已封鎖的使用者';
	@override String reasonTag({required Object value}) => '帶有標籤「${value}」';
	@override String get addRule => '新增規則';
	@override String get editRule => '編輯規則';
	@override String get deleteRule => '刪除規則';
	@override String get ruleType => '規則類型';
	@override String get keyword => '關鍵字';
	@override String get regex => '正規';
	@override String get userId => '使用者';
	@override String get tag => '標籤';
	@override String get value => '要比對的內容';
	@override String get caseSensitive => '區分大小寫';
	@override String get regexHint => '例如 預告|花絮';
	@override String get valueRequired => '請輸入要比對的內容';
	@override String get invalidRegex => '正規表達式格式有誤';
	@override String get noRules => '還沒有規則，點右下角的 + 新增';
	@override String get blockUser => '封鎖';
	@override String get unblockUser => '取消封鎖';
	@override String blockUserConfirm({required Object name}) => '確定封鎖「${name}」嗎？TA 的影片和圖庫會在清單和搜尋中被隱藏。';
	@override String get userBlocked => '已封鎖該使用者';
	@override String get userUnblocked => '已取消封鎖';
	@override String get selectTags => '選擇標籤';
	@override String get tagRequired => '請至少選擇一個標籤';
	@override String get blockTag => '本機封鎖此標籤';
	@override String get unblockTag => '取消封鎖此標籤';
	@override String get tagBlocked => '已封鎖該標籤';
	@override String get tagUnblocked => '已取消封鎖該標籤';
	@override String get exportRules => '匯出';
	@override String get importRules => '匯入';
	@override String get importExport => '匯入 / 匯出';
	@override String get exportSuccess => '規則已匯出';
	@override String get exportFailed => '匯出失敗';
	@override String importSuccess({required Object count}) => '已匯入 ${count} 條規則';
	@override String get importFailed => '匯入失敗';
	@override String get regexHelp => '正規說明';
	@override String get regexHelpTitle => '正規表達式參考';
	@override String get regexHelpIntro => '正規能比關鍵字更靈活地比對標題。下面是幾個常見寫法：';
	@override String get regexHelpTapHint => '點擊範例即可直接填入。';
	@override String get regexEx1Pattern => '預告|花絮|彩蛋';
	@override String get regexEx1Desc => '用「|」比對其中任一個詞（表示「或」）';
	@override String get regexEx2Pattern => '^【.*】';
	@override String get regexEx2Desc => '比對以【…】開頭的標題';
	@override String get regexEx3Pattern => '合集\$';
	@override String get regexEx3Desc => '比對以「合集」結尾的標題';
	@override String get regexEx4Pattern => '第.話';
	@override String get regexEx4Desc => '「.」代表任一個字，可比對「第1話」「第X話」';
	@override String get regexEx5Pattern => '\\d{4}';
	@override String get regexEx5Desc => '「\\d」是數字，{4} 表示連續 4 位，可比對年份等';
	@override String get regexEx1Sample => '新作預告搶先看';
	@override String get regexEx2Sample => '【合集】夏日特輯';
	@override String get regexEx3Sample => '夏日泳裝合集';
	@override String get regexEx4Sample => '番外 第3話 上線';
	@override String get regexEx5Sample => '2024 年度精選';
	@override String get regexHelpSampleLabel => '範例標題';
	@override String get regexHelpMatchedTag => '會被封鎖';
	@override String get regexHelpNoMatch => '未命中';
	@override String get regexEx6Pattern => '[完未]結';
	@override String get regexEx6Desc => '「[完未]」表示「完」或「未」其中一個字，可比對 完結 / 未結';
	@override String get regexEx6Sample => '番劇 完結 合集';
	@override String get regexEx7Pattern => '(預告|宣傳)片';
	@override String get regexEx7Desc => '小括號 () 把多個詞歸為一組，可比對 預告片 或 宣傳片';
	@override String get regexEx7Sample => '首部宣傳片公開';
	@override String get regexEx8Pattern => '預告(片)?';
	@override String get regexEx8Desc => '(片)? 表示「片」可有可無，可比對 預告 或 預告片';
	@override String get regexEx8Sample => '新作預告 上線';
	@override String get regexEx9Pattern => '哈+';
	@override String get regexEx9Desc => '「+」表示前一個字一個或多個，可比對 哈、哈哈、哈哈哈';
	@override String get regexEx9Sample => '搞笑 哈哈哈 合集';
	@override String get regexEx10Pattern => '預告.*版';
	@override String get regexEx10Desc => '「.*」比對中間任意內容，可比對「預告…版」';
	@override String get regexEx10Sample => '預告 完整版 公開';
}

// Path: settings.chatSettings
class _TranslationsSettingsChatSettingsZhTw extends TranslationsSettingsChatSettingsEn {
	_TranslationsSettingsChatSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get name => '聊天';
	@override String get configureYourChatSettings => '配置您的聊天設定';
}

// Path: settings.downloadSettings
class _TranslationsSettingsDownloadSettingsZhTw extends TranslationsSettingsDownloadSettingsEn {
	_TranslationsSettingsDownloadSettingsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get downloadSettings => '下載設定';
	@override String get enableDownloadNotifications => '下載通知';
	@override String get enableDownloadNotificationsDescription => '單個下載完成或失敗時彈出系統通知';
	@override String get notificationPermissionDenied => '通知權限被拒絕。應用內通知仍可用；如需系統通知請在系統設定中開啟。';
	@override String get storagePermissionStatus => '儲存權限狀態';
	@override String get accessPublicDirectoryNeedStoragePermission => '訪問公共目錄需要儲存權限';
	@override String get checkingPermissionStatus => '檢查權限狀態...';
	@override String get storagePermissionGranted => '已授權儲存權限';
	@override String get storagePermissionNotGranted => '需要儲存權限';
	@override String get storagePermissionGrantSuccess => '儲存權限授權成功';
	@override String get storagePermissionGrantFailedButSomeFeaturesMayBeLimited => '儲存權限授權失敗，部分功能可能受限';
	@override String get storagePermissionRationale => '為了把檔案下載到你選擇的位置，應用程式需要儲存權限。\n\nAndroid 11 以上需要授予「所有檔案存取權」才能寫入公共目錄；未授予時，檔案會儲存到應用程式專用目錄。';
	@override String get storagePermissionRationaleLegacy => '為了把檔案下載到你選擇的位置，應用程式需要儲存權限。\n\n未授予時，檔案會儲存到應用程式專用目錄。';
	@override String get grantStoragePermission => '授權儲存權限';
	@override String get customDownloadPath => '自訂下載位置';
	@override String get customDownloadPathDescription => '啟用後可以為下載的檔案選擇自訂儲存位置';
	@override String get customDownloadPathTip => '💡 提示：選擇公共目錄（如下載資料夾）需要授予儲存權限，建議優先使用推薦路徑';
	@override String get androidWarning => 'Android提示：避免選擇公共目錄（如下載資料夾），建議使用應用程式專用目錄以確儲存取權限。';
	@override String get publicDirectoryPermissionTip => '⚠️ 注意：您選擇的是公共目錄，需要儲存權限才能正常下載檔案';
	@override String get permissionRequiredForPublicDirectory => '選擇公共目錄需要儲存權限';
	@override String get currentDownloadPath => '目前下載路徑';
	@override String get actualDownloadPath => '實際下載路徑';
	@override String get defaultAppDirectory => '預設應用程式目錄';
	@override String get permissionGranted => '已授權';
	@override String get permissionRequired => '需要權限';
	@override String get enableCustomDownloadPath => '啟用自訂下載路徑';
	@override String get disableCustomDownloadPath => '關閉時使用應用程式預設路徑';
	@override String get customDownloadPathLabel => '自訂下載路徑';
	@override String get selectDownloadFolder => '選擇下載資料夾';
	@override String get recommendedPath => '推薦路徑';
	@override String get selectFolder => '選擇資料夾';
	@override String get filenameTemplate => '檔案命名範本';
	@override String get filenameTemplateDescription => '自訂下載檔案的命名規則，支援變數取代';
	@override String get videoFilenameTemplate => '影片檔案命名範本';
	@override String get galleryFolderTemplate => '圖庫資料夾範本';
	@override String get imageFilenameTemplate => '單張圖片命名範本';
	@override String get resetToDefault => '重設為預設值';
	@override String get supportedVariables => '支援的變數';
	@override String get supportedVariablesDescription => '在檔案命名範本中可以使用以下變數：';
	@override String get copyVariable => '複製變數';
	@override String get variableCopied => '變數已複製';
	@override String get warningPublicDirectory => '警告：選擇的是公共目錄，可能無法存取。建議選擇應用程式專用目錄。';
	@override String get downloadPathUpdated => '下載路徑已更新';
	@override String get selectPathFailed => '選擇路徑失敗';
	@override String get pickerAlreadyActive => '目錄選擇器已在執行';
	@override String get unsupportedStorageVolume => '不支援的儲存位置，請選擇裝置儲存空間或 SD 卡中的目錄';
	@override String get recommendedPathSet => '已設定為推薦路徑';
	@override String get setRecommendedPathFailed => '設定推薦路徑失敗';
	@override String get templateResetToDefault => '已重設為預設範本';
	@override String get functionalTest => '功能測試';
	@override String get testInProgress => '測試中...';
	@override String get runTest => '執行測試';
	@override String get testDownloadPathAndPermissions => '測試下載路徑和權限配置是否正常運作';
	@override String get testResults => '測試結果';
	@override String get testCompleted => '測試完成';
	@override String get testMultisegmentDomain => '值域檢查（多段 / 超段 / 逃逸形狀）';
	@override String get testMultisegmentPaths => '多段結構渲染（issue #126）';
	@override String get testPassed => '項透過';
	@override String get testFailed => '測試失敗';
	@override String get testStoragePermissionCheck => '儲存權限檢查';
	@override String get testStoragePermissionGranted => '已獲得儲存權限';
	@override String get testStoragePermissionMissing => '缺少儲存權限，部分功能可能受限';
	@override String get testPermissionCheckFailed => '權限檢查失敗';
	@override String get testDownloadPathValidation => '下載路徑驗證';
	@override String get testPathValidationFailed => '路徑驗證失敗';
	@override String get testFilenameTemplateValidation => '檔案命名範本驗證';
	@override String get testAllTemplatesValid => '所有範本都有效';
	@override String get testSomeTemplatesInvalid => '部分範本包含無效字元';
	@override String get testTemplateValidationFailed => '範本驗證失敗';
	@override String get testDirectoryOperationTest => '目錄操作測試';
	@override String get testDirectoryOperationNormal => '目錄建立和檔案寫入正常';
	@override String get testDirectoryOperationFailed => '目錄操作失敗';
	@override String get testVideoTemplate => '影片模板';
	@override String get testGalleryTemplate => '圖庫模板';
	@override String get testImageTemplate => '圖片模板';
	@override String get testValid => '有效';
	@override String get testInvalid => '無效';
	@override String get testSuccess => '成功';
	@override String get testCorrect => '正確';
	@override String get testError => '錯誤';
	@override String get testPath => '測試路徑';
	@override String get testBasePath => '基礎路徑';
	@override String get testDirectoryCreation => '目錄建立';
	@override String get testFileWriting => '檔案寫入';
	@override String get testFileContent => '檔案內容';
	@override String get checkingPathStatus => '檢查路徑狀態...';
	@override String get unableToGetPathStatus => '無法獲取路徑狀態';
	@override String get actualPathDifferentFromSelected => '注意：實際使用路徑與選擇路徑不同';
	@override String get grantPermission => '授權權限';
	@override String get fixIssue => '修復問題';
	@override String get issueFixed => '問題已修復';
	@override String get fixFailed => '修復失敗，請手動處理';
	@override String get lackStoragePermission => '缺少儲存權限';
	@override String get cannotAccessPublicDirectory => '無法訪問公共目錄，需要「所有檔案存取權限」';
	@override String get cannotCreateDirectory => '無法建立目錄';
	@override String get directoryNotWritable => '目錄不可寫入';
	@override String get insufficientSpace => '可用空間不足';
	@override String get pathValid => '路徑有效';
	@override String get validationFailed => '驗證失敗';
	@override String get usingDefaultAppDirectory => '使用預設應用程式目錄';
	@override String get appPrivateDirectory => '應用程式專用目錄';
	@override String get appPrivateDirectoryDesc => '安全可靠，無需額外權限';
	@override String get downloadDirectory => '下載目錄';
	@override String get downloadDirectoryDesc => '系統預設下載位置，便於管理';
	@override String get moviesDirectory => '影片目錄';
	@override String get moviesDirectoryDesc => '系統影片目錄，媒體應用程式可識別';
	@override String get documentsDirectory => '文件目錄';
	@override String get documentsDirectoryDesc => 'iOS應用程式文件目錄';
	@override String get requiresStoragePermission => '需要儲存權限才能存取';
	@override String get recommendedPaths => '推薦路徑';
	@override String get externalAppPrivateDirectory => '外部應用程式專用目錄';
	@override String get externalAppPrivateDirectoryDesc => '外部儲存應用程式專用目錄，使用者可存取，空間較大';
	@override String get internalAppPrivateDirectory => '內部應用程式專用目錄';
	@override String get internalAppPrivateDirectoryDesc => '應用程式內部儲存，無需權限，空間較小';
	@override String get appDocumentsDirectory => '應用程式文件目錄';
	@override String get appDocumentsDirectoryDesc => '應用程式專用文件目錄，安全可靠';
	@override String get downloadsFolder => '下載資料夾';
	@override String get downloadsFolderDesc => '系統預設下載目錄';
	@override String get selectRecommendedDownloadLocation => '選擇一個推薦的下載位置';
	@override String get noRecommendedPaths => '暫無推薦路徑';
	@override String get recommended => '推薦';
	@override String get requiresPermission => '需要權限';
	@override String get authorizeAndSelect => '授權並選擇';
	@override String get select => '選擇';
	@override String get permissionAuthorizationFailed => '權限授權失敗，無法選擇此路徑';
	@override String get pathValidationFailed => '路徑驗證失敗';
	@override String get downloadPathSetTo => '下載路徑已設定為';
	@override String get setPathFailed => '設定路徑失敗';
	@override String get variableTitle => '標題';
	@override String get variableTitletext => '純文字標題（過濾特殊符號，適用於外置儲存）';
	@override String get variableAuthorcache => '作者首見名（作者改名不漂移）';
	@override String get variableAuthor => '作者名稱';
	@override String get variableUsername => '作者使用者名稱';
	@override String get variableQuality => '影片品質';
	@override String get variableFilename => '原始檔案名稱';
	@override String get variableId => '內容ID';
	@override String get variableCount => '圖庫圖片數量';
	@override String get variableDate => '目前日期 (YYYY-MM-DD)';
	@override String get variableTime => '目前時間 (HH-MM-SS)';
	@override String get variableDatetime => '目前日期時間 (YYYY-MM-DD_HH-MM-SS)';
	@override String get downloadSettingsTitle => '下載設定';
	@override String get downloadSettingsSubtitle => '設定下載路徑和檔案命名規則';
	@override String get suchAsTitleQuality => '例如: %title_%quality';
	@override String get suchAsTitleId => '例如: %title_%id';
	@override String get suchAsTitleFilename => '例如: %title_%filename';
	@override String get structureSection => '儲存結構與命名';
	@override String get structureSectionDescription => '下載的檔案會依照下方所選方式自動歸入子資料夾。只影響之後的新下載，已下載的不會動。';
	@override String get structureNoticeTitle => '新功能：可按作者自動歸檔';
	@override String get structureNoticeBody => '在下方選擇即可 · 只影響新下載的檔案，已下載的不會動。';
	@override String get presetFlat => '平鋪';
	@override String get presetFlatDesc => '全部檔案直接放在下載根目錄';
	@override String get presetAuthor => '按作者';
	@override String get presetAuthorBadge => '推薦';
	@override String get presetAuthorDesc => '每位作者一個資料夾 · 改名不漂移';
	@override String get presetDate => '按日期';
	@override String get presetDateDesc => '按下載日期歸檔';
	@override String get presetCustomActive => '目前生效';
	@override String get structurePreviewLabel => '效果預覽';
	@override String get structurePreviewNote => '彩色段＝組織層級，隨所選方式即時變化。';
	@override String get pathTooLongWarning => '相對路徑超過 200 字元，部分裝置可能無法儲存';
	@override String get pathTemplateEditorEntry => '自訂路徑範本';
	@override String get pathTemplateEditorEntryDesc => '自己決定資料夾怎麼分';
	@override late final _TranslationsSettingsDownloadSettingsPathTemplateEditorZhTw pathTemplateEditor = _TranslationsSettingsDownloadSettingsPathTemplateEditorZhTw._(_root);
}

// Path: oreno3d.sortTypes
class _TranslationsOreno3dSortTypesZhTw extends TranslationsOreno3dSortTypesEn {
	_TranslationsOreno3dSortTypesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get hot => '熱門';
	@override String get favorites => '高評價';
	@override String get latest => '最新';
	@override String get popularity => '人氣';
}

// Path: oreno3d.errors
class _TranslationsOreno3dErrorsZhTw extends TranslationsOreno3dErrorsEn {
	_TranslationsOreno3dErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get requestFailed => '請求失敗，狀態碼';
	@override String get connectionTimeout => '連接超時，請檢查網路連接';
	@override String get sendTimeout => '發送請求超時';
	@override String get receiveTimeout => '接收響應超時';
	@override String get badCertificate => '證書驗證失敗';
	@override String get resourceNotFound => '請求的資源不存在';
	@override String get accessDenied => '訪問被拒絕，可能需要驗證或權限';
	@override String get serverError => '伺服器內部錯誤';
	@override String get serviceUnavailable => '服務暫時不可用';
	@override String get requestCancelled => '請求已取消';
	@override String get connectionError => '網路連接錯誤，請檢查網路設定';
	@override String get networkRequestFailed => '網路請求失敗';
	@override String get searchVideoError => '搜尋影片時發生未知錯誤';
	@override String get getPopularVideoError => '獲取熱門影片時發生未知錯誤';
	@override String get getVideoDetailError => '獲取影片詳情時發生未知錯誤';
	@override String get parseVideoDetailError => '獲取並解析影片詳情時發生未知錯誤';
	@override String get downloadFileError => '下載文件時發生未知錯誤';
}

// Path: oreno3d.loading
class _TranslationsOreno3dLoadingZhTw extends TranslationsOreno3dLoadingEn {
	_TranslationsOreno3dLoadingZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get gettingVideoInfo => '正在獲取影片資訊...';
	@override String get cancel => '取消';
}

// Path: oreno3d.messages
class _TranslationsOreno3dMessagesZhTw extends TranslationsOreno3dMessagesEn {
	_TranslationsOreno3dMessagesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get videoNotFoundOrDeleted => '影片不存在或已被刪除';
	@override String get unableToGetVideoPlayLink => '無法獲取影片播放連結';
	@override String get getVideoDetailFailed => '獲取影片詳情失敗';
}

// Path: firstTimeSetup.welcome
class _TranslationsFirstTimeSetupWelcomeZhTw extends TranslationsFirstTimeSetupWelcomeEn {
	_TranslationsFirstTimeSetupWelcomeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '歡迎使用';
	@override String get subtitle => '讓我們開始您的個人化設定之旅';
	@override String get description => '只需幾步，即可為您量身打造最佳使用體驗';
}

// Path: firstTimeSetup.basic
class _TranslationsFirstTimeSetupBasicZhTw extends TranslationsFirstTimeSetupBasicEn {
	_TranslationsFirstTimeSetupBasicZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '基礎設定';
	@override String get subtitle => '個人化您的使用體驗';
	@override String get description => '選擇適合您的功能偏好';
}

// Path: firstTimeSetup.network
class _TranslationsFirstTimeSetupNetworkZhTw extends TranslationsFirstTimeSetupNetworkEn {
	_TranslationsFirstTimeSetupNetworkZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '網路設定';
	@override String get subtitle => '配置網路連線選項';
	@override String get description => '根據您的網路環境進行相應配置';
	@override String get tip => '設定成功後需重啟應用才會生效';
}

// Path: firstTimeSetup.theme
class _TranslationsFirstTimeSetupThemeZhTw extends TranslationsFirstTimeSetupThemeEn {
	_TranslationsFirstTimeSetupThemeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '主題設定';
	@override String get subtitle => '選擇您喜歡的介面主題';
	@override String get description => '個人化您的視覺體驗';
}

// Path: firstTimeSetup.player
class _TranslationsFirstTimeSetupPlayerZhTw extends TranslationsFirstTimeSetupPlayerEn {
	_TranslationsFirstTimeSetupPlayerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '播放器設定';
	@override String get subtitle => '配置播放控制偏好';
	@override String get description => '您可以在此快速設定常用的播放體驗';
}

// Path: firstTimeSetup.spatial
class _TranslationsFirstTimeSetupSpatialZhTw extends TranslationsFirstTimeSetupSpatialEn {
	_TranslationsFirstTimeSetupSpatialZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '空間播放';
	@override String get subtitle => '頭戴裝置上的播放與瀏覽';
	@override String get description => '在頭戴裝置上，影片與圖庫都會放到空間中呈現，而不是畫在這塊懸浮面板上';
}

// Path: firstTimeSetup.completion
class _TranslationsFirstTimeSetupCompletionZhTw extends TranslationsFirstTimeSetupCompletionEn {
	_TranslationsFirstTimeSetupCompletionZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '完成設定';
	@override String get subtitle => '即將開始您的精彩旅程';
	@override String get description => '請閱讀並同意相關協議';
	@override String get agreementTitle => '使用者協議與社群規則';
	@override String get agreementDesc => '在使用本應用前，請您仔細閱讀並同意我們的使用者協議與社群規則。這些條款有助於維護良好的使用環境。';
	@override String get checkboxTitle => '我已閱讀並同意使用者協議與社群規則';
	@override String get checkboxSubtitle => '不同意將無法使用本應用';
}

// Path: firstTimeSetup.common
class _TranslationsFirstTimeSetupCommonZhTw extends TranslationsFirstTimeSetupCommonEn {
	_TranslationsFirstTimeSetupCommonZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get settingsChangeableTip => '這些設定可在應用設定中隨時修改';
	@override String get previousStep => '上一步';
	@override String get nextStep => '下一步';
	@override String get finishSetup => '完成設定';
	@override String get agreeAgreementSnackbar => '請先同意使用者協議與社群規則';
}

// Path: videoDetail.localInfo
class _TranslationsVideoDetailLocalInfoZhTw extends TranslationsVideoDetailLocalInfoEn {
	_TranslationsVideoDetailLocalInfoZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get videoInfo => '影片資訊';
	@override String get currentQuality => '目前清晰度';
	@override String get duration => '時長';
	@override String get resolution => '解析度';
	@override String get frameRate => '影格率';
	@override String frameRateValue({required Object fps}) => '${fps} 幀/秒';
	@override String frameRateInterpolated({required Object fps, required Object from}) => '${fps} 幀/秒（補幀版，原片 ${from} 幀/秒）';
	@override String frameRateHasInterpolated({required Object fps, required Object to}) => '${fps} 幀/秒（原片，已有 ${to} 幀/秒補幀版）';
	@override String get fileInfo => '檔案資訊';
	@override String get fileName => '檔案名稱';
	@override String get fileSize => '檔案大小';
	@override String get filePath => '檔案路徑';
	@override String get copyPath => '複製路徑';
	@override String get openFolder => '開啟資料夾';
	@override String get pathCopiedToClipboard => '路徑已複製到剪貼簿';
	@override String get openFolderFailed => '開啟資料夾失敗';
}

// Path: videoDetail.gestureGuide
class _TranslationsVideoDetailGestureGuideZhTw extends TranslationsVideoDetailGestureGuideEn {
	_TranslationsVideoDetailGestureGuideZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get sampleVideo => '範例影片';
	@override String get title => '手勢與互動指引';
	@override String get viewGuide => '檢視手勢與互動指引';
	@override String get firstTimeIntro => '花幾秒了解播放器手勢，之後可隨時在播放器設定裡再次檢視。';
	@override String get startWatching => '知道了，開始觀看';
	@override String get basicTitle => '基礎操作';
	@override String get zoomTitle => '縮放 / 旋轉 / 平移';
	@override String get restoreTip => '點擊右下角「還原」按鈕可復位縮放、旋轉與位置。';
	@override String get mTap => '單擊：顯示 / 隱藏控制列';
	@override String get mDoubleTap => '雙擊：左側後退 / 中央暫停 / 右側快進';
	@override String get mHorizontalDrag => '橫向滑動：調整進度';
	@override String get mVerticalDrag => '垂直滑動：左側亮度 / 右側音量';
	@override String get mLongPress => '長按：臨時倍速播放';
	@override String get mPinch => '雙指捏合：縮放畫面';
	@override String get mRotate => '雙指旋轉：旋轉畫面';
	@override String get dTap => '單擊：顯示 / 隱藏控制列';
	@override String get dDoubleTap => '雙擊：左側後退 / 中央暫停 / 右側快進';
	@override String get dKeys => '快退 / 快進鍵：單擊瞬間跳轉，長按進入倍速播放；調速鍵：常速播放時逐檔調整倍速；空白鍵：播放 / 暫停';
	@override String get dTrackpadPinch => '觸控板捏合：縮放畫面';
	@override String get dTrackpadRotate => '觸控板旋轉：旋轉畫面';
	@override String get dCtrlWheel => 'Ctrl + 滾輪：以游標為中心縮放';
	@override String get dShiftWheel => 'Shift + 滾輪：以游標為中心旋轉';
	@override late final _TranslationsVideoDetailGestureGuideQuestZhTw quest = _TranslationsVideoDetailGestureGuideQuestZhTw._(_root);
}

// Path: videoDetail.player
class _TranslationsVideoDetailPlayerZhTw extends TranslationsVideoDetailPlayerEn {
	_TranslationsVideoDetailPlayerZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get errorWhileLoadingVideoSource => '在載入影片來源時出現了錯誤';
	@override String get errorWhileSettingUpListeners => '在設定監聽器時出現了錯誤';
	@override String get serverFaultDetectedAutoSwitched => '檢測到伺服器故障，已自動切換線路並重試';
}

// Path: videoDetail.skeleton
class _TranslationsVideoDetailSkeletonZhTw extends TranslationsVideoDetailSkeletonEn {
	_TranslationsVideoDetailSkeletonZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get fetchingVideoInfo => '取得影片資訊中...';
	@override String get fetchingVideoSources => '取得影片來源中...';
	@override String get loadingVideo => '正在載入影片...';
	@override String get applyingSolution => '正在應用此解析度...';
	@override String get addingListeners => '正在連接影片伺服器...';
	@override String get successFecthVideoDurationInfo => '成功獲取影片資源，開始載入影片...';
	@override String get successFecthVideoHeightInfo => '載入完成';
}

// Path: videoDetail.cast
class _TranslationsVideoDetailCastZhTw extends TranslationsVideoDetailCastEn {
	_TranslationsVideoDetailCastZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get dlnaCast => '投影';
	@override String unableToStartCastingSearch({required Object error}) => '啟動投影搜尋失敗: ${error}';
	@override String startCastingTo({required Object deviceName}) => '開始投影到 ${deviceName}';
	@override String castFailed({required Object error}) => '投影失敗: ${error}\n請嘗試重新搜尋裝置或切換網路';
	@override String get castStopped => '已停止投影';
	@override late final _TranslationsVideoDetailCastDeviceTypesZhTw deviceTypes = _TranslationsVideoDetailCastDeviceTypesZhTw._(_root);
	@override String get currentPlatformNotSupported => '目前平台不支援投影功能';
	@override String get unableToGetVideoUrl => '無法獲取影片網址，請稍後重試';
	@override String get stopCasting => '停止投影';
	@override late final _TranslationsVideoDetailCastDlnaCastSheetZhTw dlnaCastSheet = _TranslationsVideoDetailCastDlnaCastSheetZhTw._(_root);
}

// Path: videoDetail.likeAvatars
class _TranslationsVideoDetailLikeAvatarsZhTw extends TranslationsVideoDetailLikeAvatarsEn {
	_TranslationsVideoDetailLikeAvatarsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get dialogTitle => '誰悄悄地喜歡';
	@override String get dialogDescription => '好奇他們是誰？來翻翻這本「按讚相簿」吧～';
	@override String get closeTooltip => '關閉';
	@override String get retry => '重試';
	@override String get noLikesYet => '還沒有人出現在這裡，來當第一個吧！';
	@override String pageInfo({required Object page, required Object totalPages, required Object totalCount}) => '第 ${page} / ${totalPages} 頁 · 共 ${totalCount} 人';
	@override String get prevPage => '上一頁';
	@override String get nextPage => '下一頁';
}

// Path: forum.sitewide
class _TranslationsForumSitewideZhTw extends TranslationsForumSitewideEn {
	_TranslationsForumSitewideZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get badge => '全站';
	@override String get title => '全站公告';
	@override String get readMore => '查看全文';
}

// Path: forum.errors
class _TranslationsForumErrorsZhTw extends TranslationsForumErrorsEn {
	_TranslationsForumErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pleaseSelectCategory => '請選擇分類';
	@override String get threadLocked => '該主題已鎖定，無法回覆';
}

// Path: forum.groups
class _TranslationsForumGroupsZhTw extends TranslationsForumGroupsEn {
	_TranslationsForumGroupsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get administration => '管理';
	@override String get global => '全球';
	@override String get chinese => '中文';
	@override String get japanese => '日語';
	@override String get korean => '韓語';
	@override String get other => '其他';
}

// Path: forum.leafNames
class _TranslationsForumLeafNamesZhTw extends TranslationsForumLeafNamesEn {
	_TranslationsForumLeafNamesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get announcements => '公告';
	@override String get feedback => '回饋';
	@override String get support => '幫助';
	@override String get general => '一般';
	@override String get guides => '指南';
	@override String get questions => '問題';
	@override String get requests => '請求';
	@override String get sharing => '分享';
	@override String get general_zh => '一般';
	@override String get questions_zh => '問題';
	@override String get requests_zh => '請求';
	@override String get support_zh => '幫助';
	@override String get general_ja => '一般';
	@override String get questions_ja => '問題';
	@override String get requests_ja => '請求';
	@override String get support_ja => '幫助';
	@override String get korean => '韓語';
	@override String get other => '其他';
}

// Path: forum.leafDescriptions
class _TranslationsForumLeafDescriptionsZhTw extends TranslationsForumLeafDescriptionsEn {
	_TranslationsForumLeafDescriptionsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get announcements => '官方重要通知和公告';
	@override String get feedback => '對網站功能和服務的回饋';
	@override String get support => '幫助解決網站相關問題';
	@override String get general => '討論任何話題';
	@override String get guides => '分享你的經驗和教學';
	@override String get questions => '提出你的疑問';
	@override String get requests => '發布你的請求';
	@override String get sharing => '分享有趣的內容';
	@override String get general_zh => '討論任何話題';
	@override String get questions_zh => '提出你的疑問';
	@override String get requests_zh => '發布你的請求';
	@override String get support_zh => '幫助解決網站相關問題';
	@override String get general_ja => '討論任何話題';
	@override String get questions_ja => '提出你的疑問';
	@override String get requests_ja => '發布你的請求';
	@override String get support_ja => '幫助解決網站相關問題';
	@override String get korean => '韓語相關討論';
	@override String get other => '其他未分類的內容';
}

// Path: notifications.errors
class _TranslationsNotificationsErrorsZhTw extends TranslationsNotificationsErrorsEn {
	_TranslationsNotificationsErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get unsupportedNotificationType => '暫不支援的通知類型';
	@override String get unknownUser => '未知使用者';
	@override String unsupportedNotificationTypeWithType({required Object type}) => '暫不支援的通知類型: ${type}';
	@override String get unknownNotificationType => '未知通知類型';
}

// Path: conversation.errors
class _TranslationsConversationErrorsZhTw extends TranslationsConversationErrorsEn {
	_TranslationsConversationErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pleaseSelectAUser => '請選擇一個使用者';
	@override String get pleaseEnterATitle => '請輸入標題';
	@override String get clickToSelectAUser => '點擊選擇使用者';
	@override String get loadFailedClickToRetry => '載入失敗,點擊重試';
	@override String get loadFailed => '載入失敗';
	@override String get clickToRetry => '點擊重試';
	@override String get noMoreConversations => '沒有更多消息了';
}

// Path: splash.errors
class _TranslationsSplashErrorsZhTw extends TranslationsSplashErrorsEn {
	_TranslationsSplashErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get initializationFailed => '初始化失敗，請重啟應用';
}

// Path: download.errors
class _TranslationsDownloadErrorsZhTw extends TranslationsDownloadErrorsEn {
	_TranslationsDownloadErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get imageModelNotFound => '圖庫資訊不存在';
	@override String get downloadFailed => '下載失敗';
	@override String get videoInfoNotFound => '影片資訊不存在';
	@override String get unknown => '未知';
	@override String get downloadTaskAlreadyExists => '下載任務已存在';
	@override String get downloadTaskSavePathConflict => '該儲存路徑已被其他任務佔用';
	@override String get videoAlreadyDownloaded => '該影片已下載';
	@override String downloadFailedForMessage({required Object errorInfo}) => '添加下載任務失敗: ${errorInfo}';
	@override String get userPausedDownload => '使用者暫停下載';
	@override String fileSystemError({required Object errorInfo}) => '文件系統錯誤: ${errorInfo}';
	@override String unknownError({required Object errorInfo}) => '未知錯誤: ${errorInfo}';
	@override String writeFileFailedForMessage({required Object errorInfo}) => '寫入檔案失敗: ${errorInfo}';
	@override String get connectionTimeout => '連接超時';
	@override String get sendTimeout => '發送超時';
	@override String get receiveTimeout => '接收超時';
	@override String serverError({required Object errorInfo}) => '伺服器錯誤: ${errorInfo}';
	@override String get unknownNetworkError => '未知網路錯誤';
	@override String get sslHandshakeFailed => 'SSL握手失敗，請檢查網路環境';
	@override String get connectionFailed => '連接失敗，請檢查網路';
	@override String get serviceIsClosing => '下載服務正在關閉';
	@override String get partialDownloadFailed => '部分內容下載失敗';
	@override String get noDownloadTask => '暫無下載任務';
	@override String get taskNotFoundOrDataError => '任務不存在或資料錯誤';
	@override String get copyDownloadUrlFailed => '複製下載連結失敗';
	@override String get fileNotFound => '文件不存在';
	@override String get openFolderFailed => '打開資料夾失敗';
	@override String openFolderFailedWithMessage({required Object message}) => '打開資料夾失敗: ${message}';
	@override String get directoryNotFound => '目錄不存在';
	@override String get copyFailed => '複製失敗';
	@override String get openFileFailed => '打開文件失敗';
	@override String openFileFailedWithMessage({required Object message}) => '打開文件失敗: ${message}';
	@override String get playLocallyFailed => '本地播放失敗';
	@override String playLocallyFailedWithMessage({required Object message}) => '本地播放失敗: ${message}';
	@override String get noDownloadSource => '沒有下載源';
	@override String get noDownloadSourceNowPleaseWaitInfoLoaded => '暫無下載源，請等待資訊載入完成後重試';
	@override String get noActiveDownloadTask => '暫無正在下載的任務';
	@override String get noFailedDownloadTask => '暫無失敗的任務';
	@override String get noCompletedDownloadTask => '暫無已完成的任務';
	@override String get taskAlreadyCompletedDoNotAdd => '任務已完成，請勿重複添加';
	@override String get linkExpiredTryAgain => '連結已過期，正在重新獲取下載連結';
	@override String get linkExpiredTryAgainSuccess => '連結已過期，正在重新獲取下載連結成功';
	@override String get linkExpiredTryAgainFailed => '連結已過期，正在重新獲取下載連結失敗';
	@override String get taskDeleted => '任務已刪除';
	@override String unsupportedImageFormat({required Object format}) => '不支援的圖片格式: ${format}';
	@override String get deleteFileError => '文件刪除失敗，可能是因為文件被占用';
	@override String get deleteTaskError => '任務刪除失敗';
	@override String get taskNotFound => '任務未找到';
	@override String get canNotRefreshVideoTask => '無法重新整理影片任務';
	@override String get videoRemovedCanNotRefresh => '影片已被刪除或不存在，無法重新取得下載連結';
	@override String get videoInaccessibleCanNotRefresh => '影片無法存取，可能已設為私密或需要重新登入';
	@override String get videoQualityGone => '該畫質已不再提供，請重新加入下載';
	@override String get refreshLinkNetworkFailed => '網路異常，暫時無法重新取得下載連結，請稍後再試';
	@override String get taskAlreadyProcessing => '任務已處理中';
	@override String get failedToLoadTasks => '載入任務失敗';
	@override String partialDownloadFailedWithMessage({required Object message}) => '部分下載失敗: ${message}';
	@override String get pleaseTryOtherViewer => '請嘗試使用其他查看器打開';
	@override String unsupportedImageFormatWithMessage({required Object extension}) => '不支援的圖片格式: ${extension}, 可以嘗試下載到裝置上查看';
	@override String get imageLoadFailed => '圖片載入失敗';
}

// Path: download.timeline
class _TranslationsDownloadTimelineZhTw extends TranslationsDownloadTimelineEn {
	_TranslationsDownloadTimelineZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get today => '今天';
	@override String get yesterday => '昨天';
	@override String get thisWeek => '本週';
	@override String get thisMonth => '本月';
}

// Path: download.errorTypes
class _TranslationsDownloadErrorTypesZhTw extends TranslationsDownloadErrorTypesEn {
	_TranslationsDownloadErrorTypesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get network => '網路異常，可重試';
	@override String get serverRejected => '伺服器拒絕，可能需要重新登入';
	@override String get notFound => '資源已失效或被刪除';
	@override String get diskFull => '儲存空間不足';
	@override String get fileInUse => '檔案被其他程式佔用';
	@override String get permission => '沒有寫入權限';
	@override String get cancelled => '已取消';
	@override String get unknown => '未知錯誤';
}

// Path: download.restoredPaused
class _TranslationsDownloadRestoredPausedZhTw extends TranslationsDownloadRestoredPausedEn {
	_TranslationsDownloadRestoredPausedZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String banner({required Object num}) => '上次離開時有 ${num} 個任務未完成，已暫停';
	@override String get resume => '全部繼續';
	@override String get dismiss => '忽略';
}

// Path: download.actions
class _TranslationsDownloadActionsZhTw extends TranslationsDownloadActionsEn {
	_TranslationsDownloadActionsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get open => '開啟';
	@override String get play => '播放';
	@override String get openWith => '用其他應用程式開啟';
	@override String get redownload => '重新下載';
	@override String get relocate => '移動檔案到…';
	@override String get categorize => '歸類到…';
	@override String get viewOnline => '查看線上頁面';
	@override String get delete => '刪除…';
	@override String redownloadStarted({required Object count}) => '已開始重新下載 ${count} 項';
	@override String get redownloadNone => '沒有可重新下載的項目';
	@override String deleteTitle({required Object count}) => '刪除 ${count} 項下載？';
	@override String deleteSummary({required Object count, required Object size}) => '共 ${count} 項 · ${size}';
	@override String deleteSummaryNoSize({required Object count}) => '共 ${count} 項';
	@override String deleteGalleryNote({required Object count}) => '其中 ${count} 個圖庫的大小未計入';
	@override String get deleteFiles => '同時刪除磁碟檔案';
	@override String get deleteFilesDesc => '關閉後只移除列表記錄，檔案留在原處';
	@override String get deleteFilesAllMissing => '檔案已經不在了，只會移除記錄';
	@override String deleteDone({required Object count}) => '已刪除 ${count} 項';
	@override String deletePartial({required Object failed}) => '${failed} 項的檔案刪不掉（可能正被佔用），記錄已保留';
	@override String get removeRecordAnyway => '仍移除記錄';
	@override String get fileMissing => '檔案已不在';
	@override String get filePending => '暫時找不到檔案，可能還能找回';
	@override String get statusActive => '進行中';
	@override String get statusCompleted => '已完成';
	@override String get needsAttention => '需處理';
	@override String needsAttentionCount({required Object count}) => '需處理 · ${count}';
	@override String get organize => '整理';
	@override String get checkIntegrity => '檢查檔案完整性…';
	@override String get migrateToCurrent => '遷移到目前下載目錄…';
	@override String get migrateNone => '所有已下載內容都在目前下載目錄裡';
}

// Path: download.notice
class _TranslationsDownloadNoticeZhTw extends TranslationsDownloadNoticeEn {
	_TranslationsDownloadNoticeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String failed({required Object count}) => '${count} 個任務下載失敗';
	@override String get retryAll => '全部重試';
	@override String get view => '查看';
	@override String missing({required Object count}) => '${count} 項已下載內容的檔案不見了';
	@override String get handle => '處理…';
	@override String outside({required Object count}) => '舊下載目錄裡還有 ${count} 項';
	@override String get migrate => '遷移';
	@override String get dismiss => '忽略';
}

// Path: download.deleteByDate
class _TranslationsDownloadDeleteByDateZhTw extends TranslationsDownloadDeleteByDateEn {
	_TranslationsDownloadDeleteByDateZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get menuTitle => '依日期刪除';
	@override String get dialogTitle => '依日期刪除';
	@override String get description => '依建立日期批次刪除下載任務。被佔用的檔案會略過；檔案已不存在的任務會一併清理。';
	@override String get modeRange => '日期區間';
	@override String get modeDays => '多少天以前';
	@override String get startDate => '開始日期';
	@override String get endDate => '結束日期';
	@override String get notSet => '未設定';
	@override String get daysUnit => '天';
	@override String olderThanDaysHint({required Object days}) => '刪除 ${days} 天以前建立的任務';
	@override String get noMatch => '沒有符合條件的任務';
	@override String get invalidRange => '開始日期不能晚於結束日期';
	@override String get confirmTitle => '確認刪除';
	@override String confirmContent({required Object count}) => '確定刪除這 ${count} 個下載任務及其檔案嗎？此操作無法復原。';
	@override String deleting({required Object done, required Object total}) => '正在刪除 ${done}/${total}…';
	@override String resultSuccess({required Object count}) => '已刪除 ${count} 個任務';
	@override String resultPartial({required Object deleted, required Object skipped}) => '已刪除 ${deleted} 個任務，略過 ${skipped} 個（被佔用）';
}

// Path: download.relocation
class _TranslationsDownloadRelocationZhTw extends TranslationsDownloadRelocationEn {
	_TranslationsDownloadRelocationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get moveFiles => '移動檔案';
	@override String get moveFilesEllipsis => '移動檔案…';
	@override String get chooseDestination => '把檔案移動到';
	@override String get currentDownloadDir => '目前下載目錄';
	@override String get otherFolder => '選擇其他資料夾…';
	@override String get pickerUnsupported => '此裝置無法選擇資料夾，下載內容只能留在應用程式自己的目錄中。';
	@override String get planning => '正在檢查檔案…';
	@override String get confirmTitle => '移動檔案？';
	@override String get confirmNote => '會實際在磁碟上移動檔案，觀看進度、VR 設定和收藏會一起跟過去。';
	@override String get nothingToMove => '所選內容都無法移動，每一項的原因見下方。';
	@override String get move => '移動';
	@override String moving({required Object done, required Object total}) => '正在移動 ${done}/${total}';
	@override String get stop => '停止';
	@override String get stopping => '目前這一項完成後停止…';
	@override String get resultTitle => '移動完成';
	@override String resultMoved({required Object count}) => '已移動 ${count} 項';
	@override String get cancelled => '已停止。已移動的項目都是完整的。';
	@override String get alreadyRunning => '已有一個移動工作在進行';
	@override String get destination => '目標位置';
	@override String get statMove => '將移動';
	@override String get statSkip => '略過';
	@override String get statRenamed => '改名';
	@override String get statMoved => '已移動';
	@override String get statFailed => '未移動';
	@override String get statLeftover => '殘留';
	@override String get sectionMove => '將移動';
	@override String get sectionSkip => '將略過';
	@override String get sectionMoved => '已移動';
	@override String get sectionFailed => '未移動（仍在原處）';
	@override String get sectionLeftover => '沒刪乾淨的舊資料夾';
	@override String get leftoverHint => '新位置的那份是完整的，這些殘留可以放心刪除。';
	@override String get from => '從';
	@override String get to => '到';
	@override String renamedBadge({required Object name}) => '目標處已有同名項目，將另存為「${name}」';
	@override String get showPaths => '顯示路徑';
	@override String get hidePaths => '收起路徑';
	@override String get revealInFolder => '在資料夾中顯示';
	@override String get copyPath => '複製路徑';
	@override String get pathCopied => '已複製路徑';
	@override String stateDownloading({required Object percent}) => '下載中 ${percent}%';
	@override String get statePending => '等待下載';
	@override String statePaused({required Object percent}) => '已暫停於 ${percent}%';
	@override String get stateFailed => '下載失敗';
	@override String get skipAlreadyThere => '已經在這個資料夾中';
	@override String get skipInsideSource => '目標資料夾就在這個圖庫自己的資料夾裡面';
	@override String get reasonBusy => '正在進行其他操作（刪除或移動）';
	@override String get reasonSourceLocked => '檔案正被占用（如正在播放），舊位置刪不掉，本項已撤回，什麼都沒改。';
	@override String get reasonNoSpace => '目標位置空間不足，其餘的已全部停止。';
	@override String get reasonVerifyFailed => '複製出的檔案與原檔大小不一致，複製件已丟棄。';
	@override String get reasonIoError => '讀寫檔案出錯，什麼都沒改。';
	@override String systemMessage({required Object message}) => '系統訊息：${message}';
	@override String outsideTitle({required Object count}) => '有 ${count} 項已下載內容不在這個目錄中';
	@override String get outsideSubtitle => '它們在原位置照樣能播放。移到這裡可以把內容集中在一處。';
	@override String get moveHere => '移到這裡';
	@override String get missingTitle => '找不到檔案';
	@override String get recordedLocation => '記錄的位置';
	@override String get legendExists => '仍然存在';
	@override String get legendMissing => '已不存在';
	@override String diagVolume({required Object volume}) => '儲存空間「${volume}」目前無法使用，記憶卡或外接硬碟可能沒有連接。';
	@override String diagVolumeShort({required Object volume}) => '儲存空間「${volume}」未連接';
	@override String get diagContainer => '應用程式更新後，系統移動了應用程式的儲存位置。檔案還在這裡：';
	@override String get diagContainerShort => '應用程式更新後儲存位置變了';
	@override String get diagNoAccess => '應用程式沒有讀取這個位置的權限。授予「所有檔案存取權」後再檢查一次。';
	@override String get diagNoAccessShort => '沒有讀取該位置的權限';
	@override String diagFolder({required Object folder}) => '資料夾「${folder}」已經不存在了。';
	@override String diagFolderShort({required Object folder}) => '資料夾「${folder}」已不存在';
	@override String diagFile({required Object name}) => '資料夾還在，但裡面沒有「${name}」。';
	@override String get diagFileShort => '原資料夾裡沒有它';
	@override String get diagCandidates => '在那個資料夾裡找到了像是它的（可能被改了名）：';
	@override String get diagNoCandidates => '那個資料夾裡沒有大小相同的檔案。';
	@override String get useThis => '就是它';
	@override String get fixPath => '修復路徑';
	@override String get checkAgain => '再檢查一次';
	@override String get grantPermission => '授予權限';
	@override String get locate => '去其他資料夾找…';
	@override String get deleteRecord => '刪除記錄';
	@override String get locateNotFound => '那個資料夾裡沒有這項下載的檔案';
	@override String get located => '已找到，記錄已指向新位置';
	@override String get stillMissing => '仍然找不到';
	@override String downloadedOn({required Object date}) => '下載於 ${date}';
	@override String galleryImages({required Object count}) => '${count} 張圖';
	@override String unfinishedDownloading({required Object percent}) => '下載中 ${percent}%：先暫停，已下的部分一起搬，搬完自動繼續';
	@override String get unfinishedPending => '等待下載：搬完重新排隊';
	@override String unfinishedPaused({required Object percent}) => '已暫停於 ${percent}%：已下的部分一起搬，搬完仍保持暫停';
	@override String get unfinishedFailed => '下載失敗：已下的部分一起搬';
	@override String get noDataYet => '還沒有下載任何內容，只改儲存位置';
	@override String missingGroup({required Object count}) => '找不到檔案的 ${count} 項';
	@override String get missingSkip => '不處理';
	@override String get missingRedownload => '重新下載到目標位置';
	@override String get missingRemove => '移除記錄';
	@override String missingRemoveVolumeNote({required Object count}) => '其中 ${count} 項所在的儲存空間未連接，不會被移除';
	@override String failedGroup({required Object count}) => '下載失敗的 ${count} 項';
	@override String get failedMoveOnly => '只移動';
	@override String get failedMoveAndRetry => '移動後重新下載';
	@override String get failedRemove => '移除任務';
	@override String get failedRemoveNote => '會一併刪除已下載的半截檔案';
	@override String get execute => '執行';
	@override String get actionWillRedownload => '將重新下載到目標位置';
	@override String get actionWillRemove => '將移除這條記錄';
	@override String get actionWillKeep => '儲存空間未連接，保留不移除';
	@override String get actionWillRetry => '移動後重新下載';
	@override String get actionWillRemoveTask => '將移除任務';
	@override String get statRedownload => '重新下載';
	@override String get statRemoved => '已移除';
	@override String get sectionRedownloaded => '已開始重新下載';
	@override String get sectionRedownloadFailed => '沒能開始重新下載';
	@override String get redownloadFailedHint => '多半是下載連結已失效（作品被刪除或設為私密），可以稍後在下載列表中重試。';
	@override String get sectionRemoved => '已移除';
	@override String get sectionKept => '保留（儲存空間未連接）';
	@override String get redownload => '重新下載';
	@override String get redownloadStarted => '已開始重新下載';
	@override String get redownloadNotStarted => '沒能開始重新下載';
	@override String get diagFileShortWithCandidates => '原資料夾裡有大小相同的檔案，可能被改了名';
	@override String get cleanupMenu => '清理失效記錄…';
	@override String cleanupScanning({required Object done, required Object total}) => '正在檢查 ${done}/${total}';
	@override String get cleanupTitle => '清理失效記錄';
	@override String cleanupNone({required Object count}) => '檢查了 ${count} 項已完成的下載，檔案都在。';
	@override String get statChecked => '已檢查';
	@override String get statMissing => '找不到';
	@override String get statKeep => '建議保留';
	@override String get cleanupGroupGone => '檔案已不在';
	@override String get cleanupGroupRecoverable => '可能還能找回';
	@override String get cleanupRecoverableHint => '儲存空間未連接、沒有權限、或可能被改了名，預設不選。點開單項可查看詳情並找回。';
	@override String get selectAll => '全選';
	@override String get selectNone => '全不選';
	@override String removeSelected({required Object count}) => '移除所選（${count}）';
	@override String redownloadSelected({required Object count}) => '重新下載所選（${count}）';
	@override String processing({required Object done, required Object total}) => '正在處理 ${done}/${total}';
	@override String cleanupRemoved({required Object count}) => '已移除 ${count} 條記錄';
	@override String cleanupRedownloaded({required Object count}) => '已開始重新下載 ${count} 項';
	@override String get tapForDetail => '查看詳情';
	@override String get deleteRecordFailed => '刪除記錄失敗，請稍後再試';
	@override String get sectionNotAttempted => '未處理（已停止，原樣未動）';
	@override String unexpectedError({required Object message}) => '中途出錯停止：${message}。已移動的項目都是完整的。';
}

// Path: download.category
class _TranslationsDownloadCategoryZhTw extends TranslationsDownloadCategoryEn {
	_TranslationsDownloadCategoryZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get manageTitle => '管理分類';
	@override String get label => '分類';
	@override String get uncategorized => '未分類';
	@override String get manage => '管理';
	@override String get createShortcut => '新建';
	@override String get newCategoryHint => '新分類名稱';
	@override String get createSuccess => '分類已建立';
	@override String get createFailed => '建立分類失敗';
	@override String get nameEmpty => '分類名稱不能為空';
	@override String get emptyHint => '還沒有分類，新建一個來整理你的下載。';
	@override String get moveTo => '移至分類';
	@override String moveToWithCount({required Object count}) => '移動 ${count} 項到…';
	@override String moveSuccess({required Object title}) => '已移至「${title}」';
	@override String get moveToUncategorizedSuccess => '已移至「未分類」';
	@override String get moveFailed => '移動失敗';
	@override String get renameTitle => '重新命名分類';
	@override String get renameHint => '輸入分類名稱';
	@override String get renameSuccess => '已重新命名';
	@override String get renameFailed => '重新命名失敗';
	@override String get deleteTitle => '刪除分類';
	@override String deleteConfirm({required Object title, required Object count}) => '刪除分類「${title}」？該分類下的 ${count} 項內容將移到「未分類」，檔案不會被刪除。';
	@override String get deleteSuccess => '分類已刪除';
	@override String get deleteFailed => '刪除分類失敗';
}

// Path: download.location
class _TranslationsDownloadLocationZhTw extends TranslationsDownloadLocationEn {
	_TranslationsDownloadLocationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => '儲存位置';
	@override String get behaviorSection => '下載行為';
	@override String get namingSection => '檔案命名';
	@override String get advancedSection => '進階';
	@override String get advancedSubtitle => '寫入診斷等工具';
	@override String get volumeInternal => '內部儲存空間';
	@override String get volumeSdCard => 'SD 卡';
	@override String get volumeExternalDrive => '外接磁碟';
	@override String get appSpace => '應用程式專屬空間';
	@override String get downloadsFolder => '下載';
	@override String get askEveryTime => '每次詢問';
	@override String askEveryTimeDesc({required Object location}) => '每次下載時選擇儲存位置；批次下載存到 ${location}';
	@override String firstDownloadNotice({required Object location}) => '已開始下載，檔案存到「${location}」，可在下載設定中更改';
	@override String freeSpace({required Object size}) => '剩餘 ${size}';
	@override String get statusWritable => '可寫入';
	@override String get statusNeedsPermission => '需要授權';
	@override String get statusFallback => '已暫時改存';
	@override String get statusLowSpace => '空間不足';
	@override String get statusChecking => '檢查中';
	@override String get grant => '授權';
	@override String get fix => '修復';
	@override String get changeLocation => '變更位置';
	@override String get openInFileManager => '在檔案管理器中開啟';
	@override String get moreActions => '更多';
	@override String get copyPath => '複製路徑';
	@override String get pathCopied => '已複製路徑';
	@override String get manualInput => '手動輸入路徑（進階）';
	@override String get restoreDefault => '還原預設';
	@override String get runDiagnostics => '執行診斷';
	@override String get restoredDefault => '已還原預設位置';
	@override String get sheetTitle => '選擇下載位置';
	@override String get chooseOtherFolder => '選擇其他資料夾…';
	@override String get chooseOtherFolderDesc => '用系統檔案選擇器挑一個';
	@override String get optionRecommendedDesc => '推薦 · 無需授權';
	@override String get optionRecommendedLegacyDesc => '推薦 · 需要儲存權限';
	@override String get optionAppPrivateDesc => '解除安裝時刪除 · 相簿看不到';
	@override String get optionRemovableDesc => '需要「所有檔案存取權」';
	@override String get optionDesktopDownloadsDesc => '推薦 · 系統的下載資料夾';
	@override String get optionAskEveryTimeDesc => '每次下載時挑一個資料夾';
	@override String get current => '目前';
	@override String get fallbackBanner => '上次下載暫時存到了應用程式空間，因為選定的資料夾暫時無法使用。';
	@override String get fallbackReasonPermission => '缺少儲存權限';
	@override String get fallbackReasonVolumeMissing => '儲存裝置沒有連接';
	@override String get fallbackReasonCannotCreate => '無法建立資料夾';
	@override String get fallbackReasonNotWritable => '資料夾無法寫入';
	@override String fallbackDetail({required Object reason}) => '已暫時改存：${reason}';
	@override String get errorUnresolvable => '這個位置來自雲端硬碟或其他 App，無法直接寫入。請選擇手機儲存空間或 SD 卡裡的資料夾。';
	@override String get errorNotWritable => '這個資料夾無法寫入（唯讀、受系統保護或已中斷連線），位置沒有變更。';
	@override String get errorVolumeMissing => '找不到這個儲存裝置（已移除或沒有連接），位置沒有變更。';
	@override String get permissionTitle => '需要授權';
	@override String get permissionAllFiles => '要寫到這個資料夾需開啟「所有檔案存取權」，不想開可改用「下載 › LoveIwara」。';
	@override String get permissionLegacy => '要寫到這個資料夾需要儲存權限，不想開可改用應用程式專屬空間。';
	@override String get useDownloadsInstead => '改用 下載 › LoveIwara';
	@override String get useAppSpaceInstead => '改用應用程式專屬空間';
	@override String get goToSettings => '去授權';
	@override String get permissionDenied => '沒有取得權限，位置沒有變更。';
	@override String get checking => '正在檢查這個位置…';
	@override String get confirmTitle => '改用這個位置？';
	@override String confirmFree({required Object size}) => '剩餘空間 ${size}';
	@override String confirmOutside({required Object count}) => '有 ${count} 項已下載內容還在舊位置';
	@override String get confirmOutsideDesc => '之後的下載會存到新位置。已經下載的內容要怎麼處理？';
	@override String get moveThem => '搬過去';
	@override String get keepThem => '保留在原處';
	@override String get decideLater => '之後再說';
	@override String get useThisLocation => '使用這個位置';
	@override String get locationChanged => '下載位置已變更';
	@override String get manualTitle => '手動輸入路徑';
	@override String get manualLabel => '資料夾路徑';
	@override String get manualHint => '例如 /storage/emulated/0/Download/LoveIwara';
	@override String get manualSubmit => '檢查並使用';
	@override String get manualEmpty => '請輸入路徑';
	@override String get manualNotAbsolute => '請輸入完整的絕對路徑';
	@override String get fixStillFailing => '這個位置仍然無法使用，請換一個。';
	@override String get fixed => '位置已恢復正常';
}

// Path: download.batchDownload
class _TranslationsDownloadBatchDownloadZhTw extends TranslationsDownloadBatchDownloadEn {
	_TranslationsDownloadBatchDownloadZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '批量下載';
	@override String get downloadTaskAlreadyRunning => '任務正在運行中，請稍候';
	@override String get userCancelled => '用戶取消';
	@override String get failedToGetVideoInfo => '無法獲取影片資訊';
	@override String get failedToGetVideoSource => '無法獲取影片源';
	@override String get failedToGetGalleryInfo => '無法獲取圖庫資訊';
	@override String get galleryNoImages => '圖庫中沒有圖片';
	@override String get failedToGetSavePath => '無法獲取保存路徑';
	@override String batchDownloadFailedWithException({required Object exception}) => '批量下載失敗: ${exception}';
	@override String get selectQuality => '選擇清晰度';
	@override String get downloading => '下載中';
	@override String get downloadResult => '下載結果';
	@override String selectedVideosCount({required Object count}) => '已選擇 ${count} 個影片';
	@override String selectedGalleriesCount({required Object count}) => '已選擇 ${count} 個圖庫';
	@override String get qualityNote => '如果所選清晰度不可用，將使用最佳可用清晰度';
	@override String progress({required Object current, required Object total}) => '處理中 ${current}/${total}';
	@override String get queued => '已入隊';
	@override String get success => '成功';
	@override String get skipped => '跳過';
	@override String get failed => '失敗';
	@override String get failureDetails => '失敗詳情';
	@override String get reasonPrivateVideo => '私人影片';
	@override String get reasonAlreadyExists => '任務已存在';
	@override String get reasonNoSource => '無下載源';
	@override String get reasonNoSavePath => '無法取得儲存路徑';
	@override String get reasonOther => '其他錯誤';
	@override String get startDownload => '開始下載';
}

// Path: favorite.errors
class _TranslationsFavoriteErrorsZhTw extends TranslationsFavoriteErrorsEn {
	_TranslationsFavoriteErrorsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get addFailed => '追加失敗';
	@override String get addSuccess => '追加成功';
	@override String get deleteFolderFailed => '刪除資料夾失敗';
	@override String get deleteFolderSuccess => '刪除資料夾成功';
	@override String get folderNameCannotBeEmpty => '資料夾名稱不能為空';
}

// Path: translation.presetNames
class _TranslationsTranslationPresetNamesZhTw extends TranslationsTranslationPresetNamesEn {
	_TranslationsTranslationPresetNamesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get openai => 'OpenAI (GPT-4o / GPT-4.1)';
	@override String get openaiReasoning => 'OpenAI 推理 (o1 / o3 / o4)';
	@override String get anthropic => 'Anthropic Claude';
	@override String get anthropicReasoning => 'Anthropic Claude 推理 (extended thinking)';
	@override String get gemini => 'Google Gemini (原生)';
	@override String get geminiReasoning => 'Google Gemini 推理 (thinking)';
	@override String get deepseek => 'DeepSeek (deepseek-chat)';
	@override String get deepseekReasoner => 'DeepSeek 推理 (deepseek-reasoner / R1)';
	@override String get siliconflow => 'SiliconFlow 矽基流動';
	@override String get zhipu => '智譜 GLM';
}

// Path: mediaPlayer.notice
class _TranslationsMediaPlayerNoticeZhTw extends TranslationsMediaPlayerNoticeEn {
	_TranslationsMediaPlayerNoticeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String semanticsPrefix({required Object message}) => '播放提示：${message}';
	@override String get networkUnstable => '請檢查網路，播放可能卡頓';
	@override String get audioTrackUnavailable => '無法播放聲音，畫面繼續播放';
	@override String get hardwareDecodeFellBack => '已切換為軟體解碼，可能更耗電';
	@override String get videoDecodeProblem => '可嘗試切換畫質，畫面可能破圖';
	@override String get repeatedPlaybackProblems => '匯出日誌回報：播放多次出錯';
	@override String get issuesSheetTitle => '播放問題';
	@override String issueOccurrences({required Object count}) => '出現 ${count} 次';
	@override String issueAtPosition({required Object position}) => '位於 ${position}';
	@override String get noIssuesRecorded => '暫無問題記錄';
	@override String get exportLogsAction => '匯出日誌';
}

// Path: diagnostics.healthAlert
class _TranslationsDiagnosticsHealthAlertZhTw extends TranslationsDiagnosticsHealthAlertEn {
	_TranslationsDiagnosticsHealthAlertZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get flushFailureTitle => '寫入失敗';
	@override String get sinkDegradedTitle => '日誌寫入已降級';
	@override String get sinkDegradedDetail => '檔案 sink 處於 degraded 狀態';
	@override String get queueBacklogTitle => '寫入佇列積壓';
	@override String queueBacklogDetail({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (門檻=${threshold}, 可能增加記憶體占用)';
	@override String get highFlushLatencyTitle => '落盤延遲偏高';
	@override String get droppedTooManyTitle => '日誌丟棄較多';
	@override String droppedTooManyDetail({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (門檻=${threshold})';
	@override String get rateLimitedTitle => '觸發限流';
	@override String get exportFailedTitle => '日誌匯出失敗';
	@override String get fileNearLimitTitle => '日誌檔案接近上限';
	@override String fileNearLimitDetail({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (IO 輪轉壓力增加)';
}

// Path: diagnostics.toast
class _TranslationsDiagnosticsToastZhTw extends TranslationsDiagnosticsToastEn {
	_TranslationsDiagnosticsToastZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get logServiceNotInitialized => '日誌服務未初始化';
	@override String get exportSuccess => '日誌已匯出，請檢查隱私後再透過郵件傳送';
	@override String exportFailed({required Object error}) => '匯出失敗: ${error}';
	@override String get supportEmailCopied => '信箱已複製，請貼到郵件客戶端並附上日誌';
}

// Path: searchFilter.sortTypes
class _TranslationsSearchFilterSortTypesZhTw extends TranslationsSearchFilterSortTypesEn {
	_TranslationsSearchFilterSortTypesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get relevance => '相關性';
	@override String get latest => '最新';
	@override String get views => '觀看次數';
	@override String get likes => '按讚數';
}

// Path: anime4k.presetGroups
class _TranslationsAnime4kPresetGroupsZhTw extends TranslationsAnime4kPresetGroupsEn {
	_TranslationsAnime4kPresetGroupsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get highQuality => '高品質';
	@override String get fast => '快速';
	@override String get lite => '輕量級';
	@override String get moreLite => '更多輕量級';
	@override String get custom => '自訂';
}

// Path: anime4k.presetDescriptions
class _TranslationsAnime4kPresetDescriptionsZhTw extends TranslationsAnime4kPresetDescriptionsEn {
	_TranslationsAnime4kPresetDescriptionsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get mode_a_hq => '適用於大多數1080p動漫，特別是處理模糊、重採樣和壓縮瑕疵。提供最高的感知品質。';
	@override String get mode_b_hq => '適用於輕微模糊或因縮放產生的振鈴效應的動漫。可以有效減少振鈴和鋸齒。';
	@override String get mode_c_hq => '適用於幾乎沒有瑕疵的高品質片源（如原生1080p的動畫電影或桌布）。降噪並提供最高的PSNR。';
	@override String get mode_a_a_hq => 'Mode A的強化版，提供極致的感知品質，能重建幾乎所有退化的線條。可能產生過度銳化或振鈴。';
	@override String get mode_b_b_hq => 'Mode B的強化版，提供更高的感知品質，進一步最佳化線條和減少瑕疵。';
	@override String get mode_c_a_hq => 'Mode C的感知品質增強版，在保持高PSNR的同時嘗試重建一些線條細節。';
	@override String get mode_a_fast => 'Mode A的快速版本，平衡了品質與性能，適用於大多數1080p動漫。';
	@override String get mode_b_fast => 'Mode B的快速版本，用於處理輕微瑕疵和振鈴，性能開銷較低。';
	@override String get mode_c_fast => 'Mode C的快速版本，適用於高品質片源的快速降噪和放大。';
	@override String get mode_a_a_fast => 'Mode A+A的快速版本，在性能有限的裝置上追求更高的感知品質。';
	@override String get mode_b_b_fast => 'Mode B+B的快速版本，為性能有限的裝置提供增強的線條修復和瑕疵處理。';
	@override String get mode_c_a_fast => 'Mode C+A的快速版本，在快速處理高品質片源的同時，進行輕度的線條修復。';
	@override String get upscale_only_s => '僅使用最快的CNN模型進行x2放大，無修復和降噪，性能開銷最低。';
	@override String get upscale_deblur_fast => '使用快速的非CNN演算法進行放大和去模糊，效果優於傳統演算法，性能開銷很低。';
	@override String get restore_s_only => '僅使用最快的CNN模型修復畫面瑕疵，不進行放大。適用於原生解析度播放，但希望改善畫質的情況。';
	@override String get denoise_bilateral_fast => '使用傳統的雙邊濾波器進行降噪，速度極快，適用於處理輕微噪點。';
	@override String get upscale_non_cnn => '使用快速的傳統演算法進行放大，性能開銷極低，效果優於播放器內建演算法。';
	@override String get mode_a_fast_darken => 'Mode A (Fast) + 線條加深，在快速模式A的基礎上增加線條加深效果，使線條更突出，風格化處理。';
	@override String get mode_a_hq_thin => 'Mode A (HQ) + 線條細化，在高品質模式A的基礎上增加線條細化效果，讓畫面看起來更精緻。';
}

// Path: anime4k.presetNames
class _TranslationsAnime4kPresetNamesZhTw extends TranslationsAnime4kPresetNamesEn {
	_TranslationsAnime4kPresetNamesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get mode_a_hq => 'Mode A (HQ)';
	@override String get mode_b_hq => 'Mode B (HQ)';
	@override String get mode_c_hq => 'Mode C (HQ)';
	@override String get mode_a_a_hq => 'Mode A+A (HQ)';
	@override String get mode_b_b_hq => 'Mode B+B (HQ)';
	@override String get mode_c_a_hq => 'Mode C+A (HQ)';
	@override String get mode_a_fast => 'Mode A (Fast)';
	@override String get mode_b_fast => 'Mode B (Fast)';
	@override String get mode_c_fast => 'Mode C (Fast)';
	@override String get mode_a_a_fast => 'Mode A+A (Fast)';
	@override String get mode_b_b_fast => 'Mode B+B (Fast)';
	@override String get mode_c_a_fast => 'Mode C+A (Fast)';
	@override String get upscale_only_s => 'CNN放大 (超快)';
	@override String get upscale_deblur_fast => '放大 & 去模糊 (快速)';
	@override String get restore_s_only => '修復 (超快)';
	@override String get denoise_bilateral_fast => '雙邊降噪 (極快)';
	@override String get upscale_non_cnn => '非CNN放大 (極快)';
	@override String get mode_a_fast_darken => 'Mode A (Fast) + 線條加深';
	@override String get mode_a_hq_thin => 'Mode A (HQ) + 線條細化';
}

// Path: localMedia.browse
class _TranslationsLocalMediaBrowseZhTw extends TranslationsLocalMediaBrowseEn {
	_TranslationsLocalMediaBrowseZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pinnedSection => '常用目錄';
	@override String get sourcesSection => '資料夾';
	@override String get pin => '設為常用';
	@override String get unpin => '取消常用';
	@override String get pinned => '已設為常用目錄';
	@override String get unpinned => '已取消常用';
	@override String folderCount({required Object count}) => '${count} 個資料夾';
	@override String videoCount({required Object count}) => '${count} 部影片';
	@override String imageCount({required Object count}) => '${count} 張圖片';
	@override String get emptyFolder => '這個資料夾是空的';
	@override String get videosSection => '影片';
	@override String get imagesSection => '圖片';
	@override String get galleriesSection => '圖庫';
	@override String get filterAll => '全部';
	@override String get searchInFolder => '在這個資料夾裡搜尋';
	@override String get searchHint => '依名稱搜尋';
	@override String get clearSearch => '清除搜尋';
	@override String searchNoResult({required Object query}) => '沒有符合「${query}」的內容';
	@override String viewAllFolders({required Object count}) => '查看全部 ${count} 個資料夾';
	@override String viewAllVideos({required Object count}) => '查看全部 ${count} 個影片';
	@override String viewAllImages({required Object count}) => '查看全部 ${count} 張圖片';
	@override String viewAllGalleries({required Object count}) => '查看全部 ${count} 個圖庫';
	@override String get location => '位置';
	@override String get sourceMissing => '這個來源已經不在了';
	@override String get notScannedYet => '還沒掃描過這個資料夾';
	@override String get scanning => '正在讀取這個資料夾…';
	@override String get deleteFileTitle => '刪除這個檔案？';
	@override String deleteFileBody({required Object name}) => '「${name}」會從這台裝置上真的被刪除，無法復原。';
	@override String get hideFolder => '隱藏此資料夾';
	@override String get unhideFolder => '取消隱藏';
	@override String get showHiddenFolders => '顯示隱藏的資料夾';
	@override String get includeDotFolders => '掃描 . 開頭的資料夾';
	@override String get dotFoldersIncluded => '開始掃描 . 開頭的資料夾';
	@override String get dotFoldersExcluded => '不再掃描 . 開頭的資料夾';
	@override String get showDotFolders => '顯示 . 開頭的資料夾';
	@override String dotFoldersSkipped({required Object count}) => '這裡還有 ${count} 個以 . 開頭的資料夾沒有掃描';
	@override String get scanDotFoldersAction => '為此來源開啟';
	@override String get otherAppsPrivateNotice => 'Android 11 起，系統不允許任何應用程式讀取其他應用程式在 Android/data、Android/obb 裡的檔案，本應用程式也無法繞過。請在原應用程式裡把影片下載或匯出到 Download 等公共目錄，再把那個資料夾加進來。邊看邊快取的資料通常是分片，即使讀到也無法播放。';
	@override String get folderHidden => '已隱藏，掃描也會跳過它';
	@override String get folderUnhidden => '已取消隱藏';
	@override String get hiddenFolderBadge => '已隱藏';
	@override String get deleteFolder => '刪除資料夾';
	@override String get deleteFolderTitle => '刪除這個資料夾？';
	@override String deleteFolderBody({required Object name}) => '「${name}」連同裡面的所有內容都會從這台裝置上真的被刪除，無法復原。';
	@override String get deleteFolderIncludesOthers => '裡面的其它檔案也會一併刪除';
	@override String get folderDeleted => '已刪除資料夾';
	@override String get deleteFolderFailed => '刪除失敗，可能沒有權限，或裡面的檔案正被占用';
	@override String get deleteGalleryTitle => '刪除這個圖庫？';
	@override String deleteGalleryBody({required Object name}) => '「${name}」的下載記錄和本地圖片文件都會被刪除，無法復原。';
	@override String get galleryResourceMissing => '本地資源已不存在，已清理該記錄';
	@override String get viewDownloadDetail => '查看下載詳情';
	@override String get viewOnlineGallery => '在網頁中查看';
	@override String get pickFolderTitle => '選擇資料夾';
	@override String get useThisFolder => '使用這個資料夾';
	@override String get noSubfolders => '這裡沒有子資料夾';
	@override String get storageRoot => '裝置儲存空間';
	@override String get homeFolder => '個人資料夾';
	@override String get filesystemRoot => '根目錄';
	@override String get folderUnreadable => '這個資料夾讀不動';
	@override String get setCover => '設定封面';
	@override String get setAsFolderCover => '設為資料夾封面';
	@override String get folderCoverSet => '已設為資料夾封面';
	@override String get setFolderCoverPick => '設為封面…';
	@override String get restoreAutoCover => '恢復自動封面';
	@override String get autoCoverRestored => '已恢復自動封面';
	@override String get rescanFolder => '重新掃描此目錄';
	@override String get coverPickerTitle => '挑一幀做封面';
	@override String get folderCoverPickerTitle => '選擇封面';
	@override String get coverPickerEmpty => '這個目錄裡還沒有可用的圖片。影片的縮圖可能還在背景產生，稍後再來看看。';
	@override String get coverSaved => '封面已更新';
	@override String get coverSaveFailed => '封面儲存失敗';
	@override String get coverUnavailable => '這個檔案讀不出畫面';
	@override String get deleted => '已刪除';
	@override String get deleteFailed => '刪除失敗，檔案可能正被占用或沒有權限';
	@override String get openFolder => '開啟';
	@override String get favorite => '精選';
	@override String get unfavorite => '取消精選';
	@override String get favorited => '已加入精選';
	@override String get unfavorited => '已取消精選';
	@override String get sortBy => '排序方式';
	@override String get sortAscending => '升序';
	@override String get sortDescending => '降序';
	@override String get sortFieldName => '檔名';
	@override String get sortFieldModified => '修改日期';
	@override String get sortFieldDuration => '時長';
	@override String get sortFieldSize => '檔案大小';
	@override String get sortFieldResolution => '解析度';
	@override String get sortFieldFileType => '檔案類型';
	@override String get sortFieldFps => '幀率';
	@override String get sortFieldFavorited => '精選時間';
	@override String get emptyAllVideos => '還沒有掃描到影片。到「檔案目錄」裡新增一個資料夾試試。';
	@override String get emptyAllImages => '還沒有掃描到圖片。到「檔案目錄」裡新增一個資料夾試試。';
	@override String get emptyFavorites => '還沒有精選。在影片的「⋮」選單裡可以把它加進來。';
	@override String get emptyPinned => '還沒有常用資料夾。在「檔案目錄」裡長按一個資料夾，選「設為常用」。';
	@override String get emptyDownloadedVideos => '還沒有下載完成的影片。';
	@override String get emptyDownloadedGalleries => '還沒有下載完成的圖庫。';
	@override String get folderInfo => '資料夾資訊';
	@override String get folderInfoName => '名稱';
	@override String get folderInfoPath => '路徑';
	@override String get folderInfoSource => '所屬來源';
	@override String get folderInfoContents => '內容';
	@override String get folderInfoSize => '佔用空間';
	@override String get folderInfoScannedAt => '最近掃描';
	@override String get folderInfoNeverScanned => '還沒掃描過';
	@override String get folderInfoNoPath => '這個來源沒有可開啟的目錄';
	@override String get copyPath => '複製路徑';
	@override String get pathCopied => '路徑已複製';
}

// Path: localMedia.itemInfoLabels
class _TranslationsLocalMediaItemInfoLabelsZhTw extends TranslationsLocalMediaItemInfoLabelsEn {
	_TranslationsLocalMediaItemInfoLabelsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get size => '大小';
	@override String get resolution => '解析度';
	@override String get duration => '時長';
	@override String get modified => '修改時間';
	@override String get lastPlayed => '上次播放';
	@override String get neverPlayed => '還沒看過';
	@override String get completed => '已看完';
}

// Path: localMedia.missing
class _TranslationsLocalMediaMissingZhTw extends TranslationsLocalMediaMissingEn {
	_TranslationsLocalMediaMissingZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '找不到這個檔案';
	@override String get rescanFolder => '重新掃描資料夾';
	@override String get relistNas => '重新列出這個資料夾';
	@override String get removeFromList => '從列表移除';
	@override String get removed => '已從列表移除，磁碟上的檔案沒有變動';
	@override String get found => '找到了';
	@override String nasGone({required Object name}) => 'NAS 上已經找不到「${name}」：可能被刪除、移動或改了名。重新列一遍這個資料夾，就能看到它現在的樣子。';
}

// Path: localMedia.webdav
class _TranslationsLocalMediaWebdavZhTw extends TranslationsLocalMediaWebdavEn {
	_TranslationsLocalMediaWebdavZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get addNas => '連接 NAS（WebDAV）';
	@override String get connectTitle => '連接 NAS';
	@override String get editTitle => '重新登入 NAS';
	@override String get hint => '在 NAS 管理頁開啟 WebDAV 服務後，填入它的位址和帳號。';
	@override String get address => '位址';
	@override String get addressHint => '例如 192.168.1.10:5005';
	@override String get username => '使用者名稱';
	@override String get password => '密碼';
	@override String get displayName => '名稱（可選）';
	@override String get connect => '連接';
	@override String get invalidAddress => '位址格式不對';
	@override String get errorAuth => '使用者名稱或密碼不對';
	@override String get errorUnreachable => '連不上伺服器：檢查位址和連接埠，以及裝置和 NAS 是否在同一網路';
	@override String get errorNotWebdav => '這個位址不是 WebDAV 服務';
	@override String errorGeneric({required Object code}) => '連接失敗（${code}）';
	@override String get errorCredUnreadable => '讀取已儲存的密碼失敗，請稍後重試';
	@override String get certTitle => '信任這個伺服器？';
	@override String get certBody => '伺服器的憑證不受系統信任（NAS 自簽憑證常見這種情況）。請確認下面的指紋與 NAS 管理頁顯示的一致：';
	@override String get certChangedBody => '這個伺服器的憑證和上次信任的不一樣。如果你沒有更換過 NAS 的憑證，可能有人在冒充它，請不要繼續。';
	@override String get trust => '信任';
	@override String get pickRootTitle => '選擇要加入的資料夾';
	@override String get serverRoot => '根目錄';
	@override String get alreadyAdded => '這個 NAS 資料夾已經加入過了';
	@override String get relogin => '重新登入';
	@override String get stateAuthFailed => '需要重新登入';
	@override String get stateCertUntrusted => '伺服器憑證已變更';
	@override String get stateUnreachable => '連不上 NAS';
	@override String get stateCredUnreadable => '讀取密碼失敗';
	@override String get connected => '已連接';
	@override String get errorForbidden => '這個帳號沒有 WebDAV 存取權限：請在 NAS 的 WebDAV 設定裡為它開啟權限';
	@override String get errorTls => '安全連線失敗：檢查位址開頭的 http:// 或 https:// 是否與 NAS 設定一致';
	@override String get errorTryHttps => '如果 NAS 只開了 HTTPS，請在位址前加上 https://';
	@override String get previousStep => '上一步';
	@override String get bannerUnreachable => '連不上 NAS，下面是上次看到的內容';
	@override String get bannerAuthFailed => '登入已失效，重新登入後才能看到最新內容';
	@override String get bannerCertUntrusted => 'NAS 的憑證變了，確認之後才能繼續';
	@override String get bannerCredUnreadable => '讀取儲存的密碼失敗，重新登入一次即可';
}

// Path: frameInterp.status
class _TranslationsFrameInterpStatusZhTw extends TranslationsFrameInterpStatusEn {
	_TranslationsFrameInterpStatusZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pending => '排隊中';
	@override String get running => '處理中';
	@override String get completed => '已完成';
	@override String get failed => '失敗';
	@override String get cancelled => '已取消';
}

// Path: frameInterp.actions
class _TranslationsFrameInterpActionsZhTw extends TranslationsFrameInterpActionsEn {
	_TranslationsFrameInterpActionsZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get play => '播放';
	@override String get cancel => '取消';
	@override String get retry => '重試';
	@override String get delete => '刪除記錄';
	@override String get revealInFolder => '在資料夾中顯示';
}

// Path: frameInterp.confirm
class _TranslationsFrameInterpConfirmZhTw extends TranslationsFrameInterpConfirmEn {
	_TranslationsFrameInterpConfirmZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get cancelTitle => '取消這個任務？';
	@override String get cancelContent => '已處理的進度會遺失，之後可以從頭重試。';
	@override String get deleteTitle => '刪除這筆記錄？';
	@override String get deleteContent => '原始影片不會受到影響。';
	@override String get deleteOutput => '同時刪除補幀檔案';
	@override String get clearTitle => '清除已結束的記錄？';
	@override String get clearContent => '補幀檔案會保留在磁碟上，只會移除記錄。';
	@override String get enqueueTitle => '加入補幀？';
	@override String get enqueueAction => '開始補幀';
	@override String get fpsUnit => '幀/秒';
	@override String get saveNote => '另存為新檔案，原影片保留不動';
	@override String get resetTitle => '暫不支援斷點續傳，以下情況會從頭開始：';
	@override String get resetBackground => '切到其他 App 或鎖定螢幕';
	@override String get resetClosed => '關閉 App，或 App 被系統清理';
}

// Path: frameInterp.toast
class _TranslationsFrameInterpToastZhTw extends TranslationsFrameInterpToastEn {
	_TranslationsFrameInterpToastZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get queued => '已加入補幀佇列';
	@override String completed({required Object title}) => '補幀完成：${title}';
	@override String failed({required Object title}) => '補幀失敗：${title}';
}

// Path: frameInterp.reject
class _TranslationsFrameInterpRejectZhTw extends TranslationsFrameInterpRejectEn {
	_TranslationsFrameInterpRejectZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get sourceMissing => '影片檔案已不存在';
	@override String get alreadyInterpolated => '這已經是補幀後的影片';
	@override String get alreadyQueued => '此影片已在補幀佇列中';
	@override String get alreadyDone => '此影片已有補幀版本';
	@override String get hdr => '目前不支援 HDR 影片';
	@override String get resolutionTooLarge => '解析度過高，無法補幀';
	@override String get unreadable => '無法讀取此影片';
	@override String get noGpu => '找不到可用的顯示卡（需要支援 Vulkan）';
}

// Path: frameInterp.error
class _TranslationsFrameInterpErrorZhTw extends TranslationsFrameInterpErrorEn {
	_TranslationsFrameInterpErrorZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get unknown => '發生了一點問題';
	@override String get openInput => '無法開啟影片';
	@override String get noVideo => '檔案中沒有影片軌';
	@override String get decoder => '影片解碼失敗';
	@override String get hdrUnsupported => '目前不支援 HDR 影片';
	@override String get noGpu => '找不到可用的顯示卡';
	@override String get model => '補幀模型載入失敗，可嘗試重新安裝元件';
	@override String get encoder => '沒有可用的影片編碼器';
	@override String get openOutput => '無法建立輸出檔案';
	@override String get write => '寫入失敗，可能是磁碟空間不足';
	@override String get interpolate => '處理失敗，可能是顯示記憶體不足';
	@override String get componentUnavailable => '補幀元件無法使用';
	@override String get interrupted => '應用程式關閉導致任務中斷';
	@override String get finalizeFailed => '成品檔案儲存失敗';
	@override String get sourceMissing => '影片檔案已不存在';
	@override String get backgrounded => '應用程式切到了背景，回到前景後會自動重新開始';
	@override String get remoteUnreachable => '連不上處理補幀的電腦';
	@override String get remoteUnauthorized => '電腦已撤銷配對，請重新配對';
	@override String get remoteRejected => '電腦沒能處理這部影片';
	@override String get remoteCancelled => '在電腦上被取消了';
}

// Path: frameInterp.notification
class _TranslationsFrameInterpNotificationZhTw extends TranslationsFrameInterpNotificationEn {
	_TranslationsFrameInterpNotificationZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '正在補幀';
	@override String titleWithQueue({required Object count}) => '正在補幀 · ${count} 個排隊';
	@override String get waiting => '等待開始';
}

// Path: frameInterp.component
class _TranslationsFrameInterpComponentZhTw extends TranslationsFrameInterpComponentEn {
	_TranslationsFrameInterpComponentZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get unsupported => '此裝置暫不支援補幀';
}

// Path: frameInterp.remote
class _TranslationsFrameInterpRemoteZhTw extends TranslationsFrameInterpRemoteEn {
	_TranslationsFrameInterpRemoteZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get entry => '交給電腦補幀';
	@override String get title => '區域網路補幀';
	@override String get preferRemote => '補幀交給電腦';
	@override String get unpair => '取消配對';
	@override String unpairConfirm({required Object name}) => '取消與「${name}」的配對？之後的補幀會在本機處理。';
	@override String get myComputer => '我的電腦';
	@override String get address => '位址';
	@override String get nearby => '附近的電腦';
	@override String get manualAdd => '手動輸入位址';
	@override String get addressHint => '例如 192.168.1.5:47821';
	@override String get addressInvalid => '位址格式不對';
	@override String get probeFailed => '這個位址上沒有找到補幀服務';
	@override String get pairTooMany => '嘗試次數太多，請稍等片刻，用電腦上新的配對碼再試';
	@override String get pairUnreachable => '連不上這台電腦';
	@override String get pairError => '配對失敗';
	@override String get hostTitle => '區域網路補幀服務';
	@override String hostStartFailed({required Object error}) => '服務沒能啟動：${error}';
	@override String get pairingCode => '配對碼';
	@override String get firewallHint => '手機搜不到這台電腦時，檢查系統防火牆是否放行了本應用，或在手機上手動輸入上面的位址。';
	@override String get pairedDevices => '已配對的手機';
	@override String get revoke => '撤銷';
	@override String revokeConfirm({required Object name}) => '撤銷後「${name}」不能再把補幀交給這台電腦，需要重新配對。';
	@override String get thisDevice => '本機';
	@override String get online => '線上';
	@override String get offline => '連不上';
	@override String get troubleshoot => '搜不到電腦？';
	@override String get checkSameWifi => '手機和電腦連同一個 Wi-Fi';
	@override String get checkVpn => '關掉手機上的 VPN 或代理';
	@override String get checkFirewall => '電腦防火牆放行本應用';
	@override String get checkRouter => '路由器沒開 AP 隔離，不是訪客網路';
	@override String pairedAt({required Object time}) => '配對於 ${time}';
	@override String get copyAddress => '複製位址';
	@override String get firstUseHostTitle => '讓手機也能用這台電腦補幀？';
	@override String get firstUseHostBody => '開啟「區域網路補幀服務」後，同一 Wi-Fi 下的手機可以把補幀交給這台電腦來算，比在手機上快得多。之後可以在「設定 › 區域網路補幀」裡隨時關閉。';
	@override String get firstUseHostAction => '開啟服務';
	@override String get firstUseNotNow => '暫不';
	@override String get firstUseClientTitle => '交給電腦補幀？';
	@override String get firstUseClientBody => '在手機上補幀很慢，一段影片可能要算很久。如果同一 Wi-Fi 下有一台裝了本應用的電腦，可以讓它來算。';
	@override String get firstUseClientLocal => '在手機上補幀';
	@override String get firstUseClientConnect => '連接電腦';
	@override String get checkDesktopService => '在電腦上開啟本應用，進入「設定 › 區域網路補幀」，開啟「區域網路補幀服務」';
	@override String get hostHelpTitle => '這個頁面是做什麼的？';
	@override String get hostHelpWhat => '讓同一個 Wi-Fi 下的手機把補幀任務交給這台電腦：電腦算得快，手機不發燙也不耗電。';
	@override String get hostHelpStep1 => '在這裡開啟「區域網路補幀服務」';
	@override String get hostHelpStep2 => '在手機上進入「設定 › 區域網路補幀」，點這台電腦，輸入這裡顯示的配對碼';
	@override String get hostHelpStep3 => '之後手機發起的補幀會在這台電腦上執行，完成後手機自動取回成品';
	@override String get hostHelpKeepOpen => '處理期間讓本應用保持執行；手機和電腦要連同一個 Wi-Fi';
	@override String fromDevice({required Object name}) => '來自 ${name}';
	@override String uploading({required Object percent}) => '正在傳到電腦 · ${percent}%';
	@override String queued({required Object count}) => '在電腦上排隊 · 前面還有 ${count} 個';
	@override String get remotePreparing => '電腦準備中…';
	@override String processing({required Object percent, required Object speed}) => '電腦處理中 · ${percent}% · ${speed} 幀/秒';
	@override String downloading({required Object percent}) => '正在取回 · ${percent}%';
}

// Path: tagPicker.home
class _TranslationsTagPickerHomeZhTw extends TranslationsTagPickerHomeEn {
	_TranslationsTagPickerHomeZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get pool => '常用';
	@override String get recent => '最近';
	@override String get used => '用過';
	@override String get sens => '敏感';
	@override String get folderTop => '夾內標籤';
	@override String get hot => '熱門';
	@override String get mine => '我的常用';
}

// Path: tagPicker.work
class _TranslationsTagPickerWorkZhTw extends TranslationsTagPickerWorkEn {
	_TranslationsTagPickerWorkZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get characters => '角色';
	@override String get sequels => '分部 · 續作';
	@override String get others => '其他';
}

// Path: tagPicker.display
class _TranslationsTagPickerDisplayZhTw extends TranslationsTagPickerDisplayEn {
	_TranslationsTagPickerDisplayZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get actions => '標籤操作';
	@override String get watch => '看影片';
	@override String get favorite => '常用';
	@override String get block => '封鎖';
	@override String get copy => '複製';
	@override String watchTag({required Object name}) => '看「${name}」的影片';
	@override String get addFavorite => '加入常用';
	@override String get removeFavorite => '移出常用';
	@override String get blockTag => '封鎖這個標籤';
	@override String get copyId => '複製原名';
	@override String copied({required Object id}) => '已複製 ${id}';
}

// Path: tagPicker.manage
class _TranslationsTagPickerManageZhTw extends TranslationsTagPickerManageEn {
	_TranslationsTagPickerManageZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get blockTitle => '封鎖標籤';
	@override String get add => '加入';
	@override String get replaceTitle => '換一個標籤';
	@override String get replace => '替換';
	@override String get details => '詳情';
	@override String get unblockTag => '取消封鎖這個標籤';
}

// Path: settings.downloadSettings.pathTemplateEditor
class _TranslationsSettingsDownloadSettingsPathTemplateEditorZhTw extends TranslationsSettingsDownloadSettingsPathTemplateEditorEn {
	_TranslationsSettingsDownloadSettingsPathTemplateEditorZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '路徑範本';
	@override String get subtitle => '給下載的檔案自動分資料夾';
	@override String get tabVideo => '影片';
	@override String get tabGallery => '圖庫';
	@override String get tabImage => '單張圖片';
	@override String get previewLabel => '預覽 · 清洗後的真實落盤結果';
	@override String get galleryPreviewLabel => '預覽 · 圖庫範本＝資料夾名（內部圖片按 ID 命名）';
	@override String get addFolder => '新增一層資料夾';
	@override String get folderCapReached => '已達資料夾層數上限';
	@override String get folderSegmentHint => '%authorcache、變數或固定文字';
	@override String get fileSegmentHint => '如 %title_%quality';
	@override String videoCapNote({required Object max}) => '副檔名（.mp4）會自動加上 · 段內輸入 / 自動拆為兩層 · 最多 ${max} 層資料夾';
	@override String imageCapNote({required Object max}) => '原副檔名會自動加上 · 段內輸入 / 自動拆為兩層 · 最多 ${max} 層資料夾';
	@override String galleryCapNote({required Object max}) => '圖庫範本全部為資料夾段，最多 ${max} 層 · 內部圖片沿用 圖片ID.副檔名';
	@override String get trayHint => '點按插入到目前焦點段 · 長按查看說明';
	@override String get emptySegment => '空段';
	@override String get emptySegmentSaveBlocked => '無法儲存：存在空段，請刪除或填入內容';
	@override String get tooManySegmentsSaveBlocked => '無法儲存：路徑段數超過上限（最多 4 段），請合併或刪減';
	@override String get templateInvalidSaveBlocked => '無法儲存：範本含非法字元或格式無效';
	@override String get variableInserted => '變數已插入';
	@override String get savedToast => '已儲存 · 只影響之後的新下載';
	@override String get trayCategoryContent => '內容';
	@override String get trayCategoryAuthor => '作者';
	@override String get trayCategoryTime => '時間';
	@override String get chipTitletext => '純文字標題';
	@override String get chipAuthorcache => '作者名·固定';
	@override String get chipDate => '日期';
	@override String get chipTime => '時間';
	@override String get chipDatetime => '日期時間';
	@override String get chipCount => '序號';
}

// Path: videoDetail.gestureGuide.quest
class _TranslationsVideoDetailGestureGuideQuestZhTw extends TranslationsVideoDetailGestureGuideQuestEn {
	_TranslationsVideoDetailGestureGuideQuestZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '熟悉你的 Quest 操作';
	@override String get intro => '看看控制器上的哪個鍵會做什麼，再回到你的空間裡試一試。';
	@override String get videoTab => '空間影片';
	@override String get galleryTab => '空間圖庫';
	@override String get scopeNote => '適用於 Quest 空間中的幕布與視窗。可隨時從播放器設定重新開啟。';
	@override String get catalog => '選擇一個操作';
	@override String lessonCount({required Object current, required Object total}) => '${current} / ${total}';
	@override String get previous => '上一個';
	@override String get next => '下一個操作';
	@override String get replay => '重播示範';
	@override String get pauseDemo => '暫停示範';
	@override String get resumeDemo => '繼續示範';
	@override String get looping => '操作示範';
	@override String get still => '靜態示意';
	@override String get done => '知道了，繼續';
	@override String get leftController => '左手';
	@override String get rightController => '右手';
	@override String get trigger => '食指扳機';
	@override String get grip => '側握鍵';
	@override String get bothGrips => '雙手側握鍵';
	@override String get stick => '搖桿';
	@override String get handTracking => '手勢追蹤';
	@override String get ready => '準備';
	@override String get press => '按下';
	@override String get hold => '保持';
	@override String get release => '放開';
	@override String get result => '查看效果';
	@override String get pinch => '捏合';
	@override String get selectTitle => '用射線點選';
	@override String get selectBody => '將射線對準按鈕，輕扣並放開食指扳機即可選擇。控制面板上的播放、設定和滑桿都可以這樣操作。';
	@override String get selectHint => '食指扳機在圓盤背面；控制器內側的側握鍵用於抓取視窗。';
	@override String get panelTitle => '喚出或收起面板';
	@override String get panelBody => '將射線移到控制面板外，輕扣並放開食指扳機，切換面板的顯示狀態。用手時，在面板外輕捏一下也可以。';
	@override String get panelHint => '短按後放開即可。按住拖動是在操作畫面或視窗，不會切換面板。';
	@override String get playTitle => '播放與暫停';
	@override String get playBody => '射線離開控制面板後，按右手 A 或左手 X，切換影片播放與暫停。也可以直接點控制面板上的播放按鈕。';
	@override String get playHint => '這是預設快捷鍵，可在空間播放器設定中關閉。射線停在面板上時，按鍵優先操作面板。';
	@override String get seekTitle => '用搖桿調整進度';
	@override String get seekBody => '任一搖桿向左或向右輕撥一次，後退或快進 5 秒。持續推住會逐漸加速，預覽目標時間，放開搖桿後才跳轉。';
	@override String get seekHint => '操作這隻搖桿時，讓它的射線離開控制面板；指向面板時搖桿會捲動面板。';
	@override String get browseTitle => '用搖桿翻閱圖庫';
	@override String get browseBody => '任一搖桿向左或向右撥動，查看上一項或下一項，按住可連續翻閱。也可以用射線點選膠片列中的縮圖。';
	@override String get browseHint => '圖庫中的影片也按「項」翻閱。射線指向控制面板時，搖桿用於捲動面板。';
	@override String get swipeTitle => '按住畫面，橫拖翻頁';
	@override String get swipeBody => '對準大圖，按住食指扳機向左拖動，出現翻頁提示後放開，進入下一項；向右拖則返回上一項。捏合拖動也可以。';
	@override String get swipeHint => '圖片在 1× 時才能橫拖翻頁，圖庫裡的影片也支援。拖動時舞台保持原位，放開才換圖。';
	@override String get zoomTitle => '放大圖片細節';
	@override String get zoomBody => '對準圖片中想看的位置，按住食指扳機，再向上推搖桿放大，向下推縮小。縮放以射線按下的位置為中心。';
	@override String get zoomHint => '只放大圖片內容，視窗大小不變。未按住圖片時，搖桿上下調整的是觀看距離。';
	@override String get panTitle => '移動細節與還原';
	@override String get panBody => '圖片放大後，按住食指扳機拖動可查看其他部分。連按兩下圖片可在 2.5× 放大和還原之間切換，手勢追蹤下也可快速捏合兩次。';
	@override String get panHint => '放大狀態下，拖動用於平移；還原到 1× 後，橫拖才會翻頁。';
	@override String get slideshowTitle => '自動播放圖庫';
	@override String get slideshowBody => '看圖片時，按 A / X 開始或暫停幻燈片；在控制面板中選擇 3、5、10 或 20 秒的間隔，也可切換標準畫質或原圖。';
	@override String get slideshowHint => '遇到圖庫中的影片時，A / X 控制這段影片的播放與暫停。快捷鍵需在設定中保持開啟。';
	@override String get moveTitle => '抓起並移動幕布';
	@override String get moveBody => '按住控制器內側的側握鍵，移動控制器，把幕布放到舒服的位置，再放開。觀看時不必瞄準幕布即可抓起它。';
	@override String get moveHint => '瞄準應用視窗或控制面板時，會優先抓取那塊視窗。全景影片用抓握調整朝向。';
	@override String get scaleTitle => '雙手改變幕布大小';
	@override String get scaleBody => '同時按住兩隻控制器的側握鍵，雙手拉開放大，靠攏縮小。手勢追蹤時，也可雙手同時捏住後拉開或靠攏。';
	@override String get scaleHint => '適用於平面或弧形幕布，圖庫舞台也支援。讓射線離開控制面板；這會改變整塊幕布的大小。';
	@override String get distanceTitle => '調整觀看距離';
	@override String get distanceBody => '搖桿向上推遠，向下拉近。抓著某塊視窗時，搖桿上下會調整那塊視窗的距離。音量請在控制面板中調整。';
	@override String get distanceHint => '射線要離開控制面板。圖庫中按住圖片再推搖桿會改為縮放細節；全景影片調整的是觀看視野。';
	@override String get resizeTitle => '拖動窗邊與窗角';
	@override String get resizeBody => '射線靠近窗邊時會亮起邊框。對準邊緣，按住扳機或捏合可移動視窗；對準角落，按住拖動可改變大小。';
	@override String get resizeHint => '應用視窗、控制面板和幕布使用同一套操作。應用視窗可調整寬高，幕布保持畫面比例。';
	@override String get navigationTitle => '返回與空間設定';
	@override String get navigationBody => 'B / Y 每次返回一層：先關閉浮層或返回面板首頁，再收起面板，最後回到應用。左手 Menu 鍵可直接喚出空間設定。';
	@override String get navigationHint => '右手 Meta 鍵由系統處理。使用系統重新置中可把視線前方設為中心，保留幕布大小和距離。';
	@override String get handsTitle => '放下控制器，用手操作';
	@override String get handsBody => '開啟手勢追蹤後，用系統射線瞄準按鈕，食指與拇指捏合並放開即可選擇。播放、進度和圖庫翻頁都可透過控制面板操作。';
	@override String get handsHint => '輕捏面板外可切換面板顯隱；捏住窗邊可移動，捏住窗角可縮放，雙手捏住拉開可放大幕布。';
}

// Path: videoDetail.cast.deviceTypes
class _TranslationsVideoDetailCastDeviceTypesZhTw extends TranslationsVideoDetailCastDeviceTypesEn {
	_TranslationsVideoDetailCastDeviceTypesZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get mediaRenderer => '媒體播放器';
	@override String get mediaServer => '媒體伺服器';
	@override String get internetGatewayDevice => '路由器';
	@override String get basicDevice => '基礎裝置';
	@override String get dimmableLight => '智慧燈';
	@override String get wlanAccessPoint => '無線接入點';
	@override String get wlanConnectionDevice => '無線連接裝置';
	@override String get printer => '印表機';
	@override String get scanner => '掃描器';
	@override String get digitalSecurityCamera => '攝影機';
	@override String get unknownDevice => '未知裝置';
}

// Path: videoDetail.cast.dlnaCastSheet
class _TranslationsVideoDetailCastDlnaCastSheetZhTw extends TranslationsVideoDetailCastDlnaCastSheetEn {
	_TranslationsVideoDetailCastDlnaCastSheetZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get title => '遠端投影';
	@override String get close => '關閉';
	@override String get searchingDevices => '正在搜尋裝置...';
	@override String get searchPrompt => '點擊搜尋按鈕重新搜尋投影裝置';
	@override String get searching => '搜尋中';
	@override String get searchAgain => '重新搜尋';
	@override String get noDevicesFound => '未發現投影裝置\n請確保裝置在同一網路下';
	@override String get searchingDevicesPrompt => '正在搜尋裝置，請稍候...';
	@override String get cast => '投影';
	@override String connectedTo({required Object deviceName}) => '已連接到: ${deviceName}';
	@override String get notConnected => '未連接裝置';
	@override String get stopCasting => '停止投影';
	@override String searchFinished({required Object count}) => '搜尋完成，找到 ${count} 台裝置';
	@override String get protocolDlna => 'DLNA';
	@override String get protocolGoogleCast => 'Google Cast';
	@override String get addByIp => '手動新增';
	@override String get addByIpTitle => '手動新增裝置';
	@override String get addByIpDesc => '輸入電視或機上盒的 IP 位址。通常可在電視的「設定 → 網路 → 網路狀態」中找到。';
	@override String get addByIpHint => '例如 192.168.1.20';
	@override String get addByIpAction => '尋找';
	@override String get addByIpInvalid => '位址格式不正確，請輸入類似 192.168.1.20 的 IPv4 位址';
	@override String addByIpNotFound({required Object host}) => '在 ${host} 上找不到投放裝置';
	@override String get troubleshootTitle => '找不到你的裝置？';
	@override String get troubleshoot => '· 手機（電腦）和電視要連同一個 Wi-Fi；訪客網路、路由器開啟「AP 隔離」都會搜不到\n· 開著 VPN／代理軟體時可能搜不到，請先關閉再試\n· 支援 DLNA 和 Google Cast（Chromecast）；不支援 Apple TV（AirPlay）與部分品牌的私有投放協定，電視需開啟 DLNA／多螢幕互動功能\n· 仍然沒有？點「手動新增」輸入電視的 IP';
	@override late final _TranslationsVideoDetailCastDlnaCastSheetFailureZhTw failure = _TranslationsVideoDetailCastDlnaCastSheetFailureZhTw._(_root);
}

// Path: videoDetail.cast.dlnaCastSheet.failure
class _TranslationsVideoDetailCastDlnaCastSheetFailureZhTw extends TranslationsVideoDetailCastDlnaCastSheetFailureEn {
	_TranslationsVideoDetailCastDlnaCastSheetFailureZhTw._(TranslationsZhTw root) : this._root = root, super.internal(root);

	final TranslationsZhTw _root; // ignore: unused_field

	// Translations
	@override String get unreachable => '連不上裝置，請確認在同一個 Wi-Fi，並暫時關閉 VPN';
	@override String get timeout => '裝置沒有回應';
	@override String get mediaRejected => '裝置無法播放這部影片（格式不支援或網址無法開啟）';
	@override String get deviceRejected => '裝置拒絕了投放指令';
}

/// The flat map containing all translations for locale <zh-TW>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhTw {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'personalProfile.personalProfile' => '個人資料',
			'personalProfile.editPersonalProfile' => '編輯個人資料',
			'personalProfile.avatar' => '頭像',
			'personalProfile.background' => '背景',
			'personalProfile.fetchUserProfileFailed' => ({required Object error}) => '取得使用者資訊失敗: ${error}',
			'personalProfile.suggestedResolution' => ({required Object resolution, required Object size}) => '建議解析度：${resolution}，檔案大小 < ${size}',
			'personalProfile.supportedFormats' => ({required Object formats}) => '支援格式：${formats}',
			'personalProfile.premiumBenefit' => ({required Object type, required Object formats}) => '高級使用者可以使用動態${type} (${formats})',
			'personalProfile.homepageBackground' => '個人主頁背景',
			'personalProfile.basicInfo' => '基本資訊',
			'personalProfile.nickname' => '暱稱',
			'personalProfile.username' => '使用者名稱',
			'personalProfile.copyUsername' => '複製使用者名稱',
			'personalProfile.usernameCopied' => '已複製使用者名稱',
			'personalProfile.personalIntroduction' => '個人簡介',
			'personalProfile.noPersonalIntroduction' => '暫無個人簡介',
			'personalProfile.clickToEdit' => '點擊編輯',
			'personalProfile.privacySettings' => '隱私設定',
			'personalProfile.hideSensitiveContent' => '隱藏敏感內容',
			'personalProfile.hideSensitiveContentDesc' => '隱藏任何包含敏感標籤的影片或圖片。',
			'personalProfile.notificationSettings' => '通知設定',
			'personalProfile.contentCommentNotification' => '內容評論通知',
			'personalProfile.contentCommentNotificationDesc' => '有人評論您的內容時通知。',
			'personalProfile.commentReplyNotification' => '評論回覆通知',
			'personalProfile.commentReplyNotificationDesc' => '有人回覆您的評論時通知。',
			'personalProfile.mentionNotification' => '提及通知',
			'personalProfile.mentionNotificationDesc' => '有人在內容中提及您時通知。',
			'personalProfile.accountInfo' => '帳號資訊',
			'personalProfile.registrationTime' => '註冊時間',
			'personalProfile.updateSettingsFailed' => ({required Object error}) => '更新設定失敗: ${error}',
			'personalProfile.updateNotificationSettingsFailed' => ({required Object error}) => '更新通知設定失敗: ${error}',
			'personalProfile.editNickname' => '修改暱稱',
			'personalProfile.nicknameCannotBeEmpty' => '暱稱不能為空',
			'personalProfile.changeSuccess' => '修改成功',
			'personalProfile.unsupportedFileFormat' => '不支援的檔案格式',
			'personalProfile.fileTooLarge' => ({required Object size}) => '檔案大小不能超過 ${size}',
			'personalProfile.uploadFailed' => '上傳失敗',
			'personalProfile.avatarUpdatedSuccessfully' => '頭像更新成功',
			'personalProfile.updateAvatarFailed' => ({required Object error}) => '更新頭像失敗: ${error}',
			'personalProfile.backgroundUpdatedSuccessfully' => '背景更新成功',
			'personalProfile.updateBackgroundFailed' => ({required Object error}) => '更新背景失敗: ${error}',
			'personalProfile.editPersonalIntroduction' => '編輯個人簡介',
			'personalProfile.enterPersonalIntroduction' => '請輸入個人簡介',
			'tutorial.specialFollowFeature' => '特別關注',
			'tutorial.specialFollowDescription' => '把常看的作者設為特別關注，就能從這裡一鍵切過去，只看他的最新內容。',
			'tutorial.stepsTitle' => '三步加入',
			'tutorial.stepFollowAuthor' => '在作者的影片、圖庫或主頁點「關注」。',
			'tutorial.stepPickSpecial' => '再點一下「已關注」，在彈出的選單裡選「特別關注」。',
			'tutorial.stepSwitchHere' => '回到訂閱頁，用上方的頭像選擇器切到這位作者。',
			'tutorial.specialFollowManagementTip' => '特別關注列表可在側邊抽屜 - 關注列表 - 特別關注中管理。',
			'tutorial.gotIt' => '知道了',
			'common.sort' => '排序',
			'common.filter' => '篩選',
			'common.appName' => 'Love Iwara',
			'common.ok' => '確定',
			'common.cancel' => '取消',
			'common.select' => '選擇',
			'common.save' => '儲存',
			'common.delete' => '刪除',
			'common.visit' => '訪問',
			'common.loading' => '載入中...',
			'common.scrollToTop' => '滾動到頂部',
			'common.privacyHint' => '隱私模式已開啟，內容不予展示',
			'common.latest' => '最新',
			'common.likesCount' => '按讚數',
			'common.viewsCount' => '觀看次數',
			'common.popular' => '受歡迎的',
			'common.trending' => '趨勢',
			'common.commentList' => '評論列表',
			'common.sendComment' => '發表評論',
			'common.send' => '發表',
			'common.retry' => '重試',
			'common.premium' => '高級會員',
			'common.follower' => '粉絲',
			'common.friend' => '朋友',
			'common.video' => '影片',
			'common.following' => '追蹤中',
			'common.expand' => '展開',
			'common.collapse' => '收起',
			'common.cancelFriendRequest' => '取消申請',
			'common.cancelSpecialFollow' => '取消特別關注',
			'common.addFriend' => '加為朋友',
			'common.removeFriend' => '解除朋友',
			'common.followed' => '已追蹤',
			'common.follow' => '追蹤',
			'common.unfollow' => '取消追蹤',
			'common.specialFollow' => '特別關注',
			'common.specialFollowed' => '已特別關注',
			'common.gallery' => '圖庫',
			'common.playlist' => '播放清單',
			'common.commentPostedSuccessfully' => '評論發表成功',
			'common.commentPostedFailed' => '評論發表失敗',
			'common.success' => '成功',
			'common.commentDeletedSuccessfully' => '評論已刪除',
			'common.commentUpdatedSuccessfully' => '評論已更新',
			'common.totalComments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '評論 ${n} 則', other: '評論 ${n} 則', ), 
			'common.writeYourCommentHere' => '請寫下你的評論...',
			'common.tmpNoReplies' => '暫無回覆',
			'common.loadMore' => '載入更多',
			'common.loadingMore' => '正在載入更多...',
			'common.noMoreDatas' => '沒有更多資料了',
			'common.selectTranslationLanguage' => '選擇翻譯語言',
			'common.translate' => '翻譯',
			'common.translateFailedPleaseTryAgainLater' => '翻譯失敗，請稍後再試',
			'common.translationResult' => '翻譯結果',
			'common.justNow' => '剛剛',
			'common.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 分鐘前', other: '${n} 分鐘前', ), 
			'common.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 小時前', other: '${n} 小時前', ), 
			'common.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 天前', other: '${n} 天前', ), 
			'common.editedAt' => ({required Object num}) => '${num} 編輯',
			'common.editComment' => '編輯評論',
			'common.commentUpdated' => '評論已更新',
			'common.replyComment' => '回覆評論',
			'common.reply' => '回覆',
			'common.edit' => '編輯',
			'common.unknownUser' => '未知使用者',
			'common.me' => '我',
			'common.author' => '作者',
			'common.admin' => '管理員',
			'common.viewReplies' => ({required Object num}) => '查看回覆 (${num})',
			'common.hideReplies' => '隱藏回覆',
			'common.confirmDelete' => '確認刪除',
			'common.areYouSureYouWantToDeleteThisItem' => '確定要刪除這筆資料嗎？',
			'common.tmpNoComments' => '暫無評論',
			'common.refresh' => '更新',
			'common.back' => '返回',
			'common.tips' => '提示',
			'common.linkIsEmpty' => '連結地址為空',
			'common.linkCopiedToClipboard' => '連結地址已複製到剪貼簿',
			'common.imageCopiedToClipboard' => '圖片已複製到剪貼簿',
			'common.copyImageFailed' => '複製圖片失敗',
			'common.mobileSaveImageIsUnderDevelopment' => '行動端的儲存圖片功能尚在開發中',
			'common.imageSavedTo' => '圖片已儲存至',
			'common.saveImageFailed' => '儲存圖片失敗',
			'common.close' => '關閉',
			'common.more' => '更多',
			'common.unknownError' => '未知錯誤',
			'common.moreFeaturesToBeDeveloped' => '更多功能待開發',
			'common.all' => '全部',
			'common.selectedRecords' => ({required Object num}) => '已選擇 ${num} 筆資料',
			'common.cancelSelectAll' => '取消全選',
			'common.selectAll' => '全選',
			'common.invertSelection' => '反選',
			'common.exitEditMode' => '退出編輯模式',
			'common.areYouSureYouWantToDeleteSelectedItems' => ({required Object num}) => '確定要刪除選中的 ${num} 筆資料嗎？',
			'common.searchHistoryRecords' => '搜尋歷史紀錄...',
			'common.settings' => '設定',
			'common.subscriptions' => '訂閱',
			'common.videoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 支影片', other: '${n} 支影片', ), 
			'common.share' => '分享',
			'common.areYouSureYouWantToShareThisPlaylist' => '要分享這個播放清單嗎？',
			'common.editTitle' => '編輯標題',
			'common.editMode' => '編輯模式',
			'common.pleaseEnterNewTitle' => '請輸入新標題',
			'common.createPlayList' => '建立播放清單',
			'common.create' => '建立',
			'common.checkNetworkSettings' => '檢查網路設定',
			'common.general' => '大眾',
			'common.r18' => 'R18',
			'common.sensitive' => '敏感',
			'common.year' => '年份',
			'common.month' => '月份',
			'common.tag' => '標籤',
			'common.private' => '私密',
			'common.noTitle' => '無標題',
			'common.search' => '搜尋',
			'common.noContent' => '沒有內容哦',
			'common.recording' => '記錄中',
			'common.paused' => '已暫停',
			'common.clear' => '清除',
			'common.clearSelection' => '清空選擇',
			'common.selectItemsToContinue' => '選擇項目以繼續',
			'common.andMoreItems' => ({required Object num}) => '還有 ${num} 項',
			'common.batchDelete' => '批量刪除',
			'common.user' => '使用者',
			'common.post' => '投稿',
			'common.seconds' => '秒',
			'common.comingSoon' => '敬請期待',
			'common.confirm' => '確認',
			'common.hour' => '小時',
			'common.minute' => '分鐘',
			'common.clickToRefresh' => '點擊更新',
			'common.history' => '歷史紀錄',
			'common.favorites' => '最愛',
			'common.friends' => '朋友',
			'common.playList' => '播放清單',
			'common.checkLicense' => '查看授權',
			'common.logout' => '登出',
			'common.fensi' => '粉絲',
			'common.accept' => '接受',
			'common.reject' => '拒絕',
			'common.clearAllHistory' => '清空所有歷史紀錄',
			'common.clearAllHistoryConfirm' => '確定要清空所有歷史紀錄嗎？',
			'common.followingList' => '追蹤中列表',
			'common.followersList' => '粉絲列表',
			'common.follows' => '追蹤',
			'common.fans' => '粉絲',
			'common.followsAndFans' => '追蹤與粉絲',
			'common.numViews' => '觀看次數',
			'common.updatedAt' => '更新時間',
			'common.publishedAt' => '發布時間',
			'common.download' => '下載',
			'common.selectQuality' => '選擇畫質',
			'common.videoQualitySource' => '原畫',
			'common.selectImageQuality' => '選擇清晰度',
			'common.imageQualityStandard' => '標清',
			'common.imageQualityOriginal' => '原畫',
			'common.externalVideo' => '站外影片',
			'common.originalText' => '原文',
			'common.translatedTag' => '已翻譯',
			'common.translationText' => '譯文',
			'common.alreadyInTargetLanguage' => '已經是目標語言，無需翻譯',
			'common.translatingShort' => '翻譯中',
			'common.showOriginalText' => '顯示原始文字',
			'common.showProcessedText' => '顯示處理後文字',
			'common.preview' => '預覽',
			'common.rules' => '規則',
			'common.agree' => '同意',
			'common.disagree' => '不同意',
			'common.agreeToRules' => '同意規則',
			'common.tapToReread' => '點擊重讀全文',
			'common.rulesRequiredHint' => '發表前需要先閱讀並同意社群規則',
			'common.readAndAgree' => '閱讀並同意',
			'common.markdownSyntaxHelp' => 'Markdown語法幫助',
			'common.previewContent' => '預覽內容',
			'common.characterCount' => ({required Object current, required Object max}) => '${current}/${max}',
			'common.exceedsMaxLengthLimit' => ({required Object max}) => '超過最大長度限制 (${max})',
			'common.agreeToCommunityRules' => '同意社群規則',
			'common.createPost' => '建立投稿',
			'common.title' => '標題',
			'common.enterTitle' => '請輸入標題',
			'common.content' => '內容',
			'common.enterContent' => '請輸入內容',
			'common.writeYourContentHere' => '請輸入內容...',
			'common.tagBlacklist' => '黑名單標籤',
			'common.noData' => '沒有資料',
			'common.tagLimit' => '標籤上限',
			'common.enableFloatingButtons' => '啟用浮動按鈕',
			'common.disableFloatingButtons' => '停用浮動按鈕',
			'common.enabledFloatingButtons' => '已啟用浮動按鈕',
			'common.disabledFloatingButtons' => '已停用浮動按鈕',
			'common.pendingCommentCount' => '待審核評論',
			'common.joined' => ({required Object str}) => '加入於 ${str}',
			'common.lastSeenAt' => ({required Object str}) => '上次在線 ${str}',
			'common.selectDateRange' => '選擇日期範圍',
			'common.selectDateRangeHint' => '選擇日期範圍，預設選擇最近30天',
			'common.clearDateRange' => '清除日期範圍',
			'common.deleteRecordsInDateRange' => '刪除該時間範圍內的紀錄',
			'common.deleteRecordsInDateRangeConfirm' => ({required Object num}) => '確定要刪除該時間範圍內的 ${num} 條歷史紀錄嗎？此操作無法復原。',
			'common.noHistoryRecordsInRange' => '該時間範圍內沒有歷史紀錄',
			'common.followSuccessClickAgainToSpecialFollow' => '已成功關注，再次點擊以特別關注',
			'common.specialFollowTip' => '已加入特別關注，可在訂閱頁右上角的選擇框中切換到TA，快速查看更新',
			'common.exitConfirmTip' => '確定要退出嗎？',
			'common.error' => '錯誤',
			'common.taskRunning' => '任務正在進行中，請稍後再試。',
			'common.operationCancelled' => '操作已取消。',
			'common.unsavedChanges' => '您有未儲存的更改',
			'common.specialFollowsManagementTip' => '拖動手柄可重新排序 • 點右側按鈕可移除',
			'common.specialFollowsManagement' => '特別關注管理',
			'common.removeSpecialFollow' => '移除特別關注',
			'common.removeSpecialFollowConfirm' => ({required Object name}) => '確定要將 ${name} 從特別關注中移除嗎？',
			'common.noSpecialFollows' => '還沒有特別關注的作者',
			'common.createTimeDesc' => '建立時間倒序',
			'common.createTimeAsc' => '建立時間正序',
			'common.pagination.totalItems' => ({required Object num}) => '共 ${num} 項',
			'common.pagination.jumpToPage' => '跳轉到指定頁面',
			'common.pagination.pleaseEnterPageNumber' => ({required Object max}) => '請輸入頁碼 (1-${max})',
			'common.pagination.pageNumber' => '頁碼',
			'common.pagination.jump' => '跳轉',
			'common.pagination.invalidPageNumber' => ({required Object max}) => '請輸入有效頁碼 (1-${max})',
			'common.pagination.invalidInput' => '請輸入有效頁碼',
			'common.pagination.waterfall' => '瀑布流',
			'common.pagination.pagination' => '分頁',
			'common.notice' => '通知',
			'common.detail' => '詳情',
			'common.parseExceptionDestopHint' => ' - 桌面端使用者可以在設定中配置代理',
			'common.iwaraTags' => 'Iwara 標籤',
			'common.tagInfo' => '標籤資訊',
			'common.tagOriginalKey' => '原始標籤',
			'common.tagTranslation' => '譯文',
			'common.copy' => '複製',
			'common.selectCopy' => '選擇複製',
			'common.copiedToClipboard' => '已複製到剪貼簿',
			'common.showOriginalTag' => '顯示原始標籤',
			'common.showTranslatedTag' => '顯示譯文',
			'common.tagTranslationFeedback' => '對翻譯有疑問？點此回報',
			'common.tagLocalizationGuideTitle' => '關於標籤本地化',
			'common.tagLocalizationGuideContent' => '應用會把 Iwara 的原始標籤（如 mother）顯示為你目前語言的譯名。\n\n• 搜尋標籤時，輸入譯名或原始標籤都能匹配。\n• 長按 / 右鍵標籤可檢視並複製原始標籤與譯文。\n• 譯名由社群維護，屬盡力翻譯，可能存在錯誤。',
			'common.likeThisVideo' => '喜歡這個影片的人',
			'common.likeThisGallery' => '喜歡這個圖庫的人',
			'common.operation' => '操作',
			'common.replies' => '回覆',
			'common.externalLinkWarning' => '外部連結警告',
			'common.externalLinkWarningMessage' => '您即將開啟一個非 iwara.tv 的外部連結。請注意安全，確認連結可信後再繼續訪問。',
			'common.continueToExternalLink' => '繼續訪問',
			'common.cancelExternalLink' => '取消',
			'auth.login' => '登入',
			'auth.logout' => '登出',
			'auth.email' => '電子郵件',
			'auth.password' => '密碼',
			'auth.loginOrRegister' => '登入 / 註冊',
			'auth.register' => '註冊',
			'auth.pleaseEnterEmail' => '請輸入電子郵件',
			'auth.pleaseEnterPassword' => '請輸入密碼',
			'auth.passwordMustBeAtLeast6Characters' => '密碼至少需要 6 位',
			'auth.pleaseEnterCaptcha' => '請輸入驗證碼',
			'auth.captcha' => '驗證碼',
			'auth.refreshCaptcha' => '更新驗證碼',
			'auth.captchaNotLoaded' => '無法載入驗證碼',
			'auth.loginSuccess' => '登入成功',
			'auth.loginSuccessProfilePending' => '已登入，正在載入資料…',
			'auth.emailVerificationSent' => '已發送郵件驗證指令',
			'auth.notLoggedIn' => '尚未登入',
			'auth.clickToLogin' => '點擊此處登入',
			'auth.logoutConfirmation' => '你確定要登出嗎？',
			'auth.logoutSuccess' => '登出成功',
			'auth.logoutFailed' => '登出失敗',
			'auth.usernameOrEmail' => '使用者名稱或電子郵件',
			'auth.pleaseEnterUsernameOrEmail' => '請輸入使用者名稱或電子郵件',
			'auth.rememberMe' => '記住使用者名稱',
			'auth.registerNoticeTitle' => '前往官網註冊帳號',
			'auth.registerNoticeDescription' => '應用程式內已不再提供註冊功能。請前往 Iwara 官網建立帳號，完成後回到這裡登入即可。',
			'auth.registerNoticeReturnTip' => '註冊完成後，返回此處使用帳號登入。',
			'auth.goToOfficialWebsite' => '前往官網註冊',
			'errors.error' => '錯誤',
			'errors.required' => '此項為必填',
			'errors.invalidEmail' => '電子郵件格式錯誤',
			'errors.networkError' => '網路錯誤，請重試',
			'errors.errorWhileFetching' => '取得資料失敗',
			'errors.commentCanNotBeEmpty' => '評論內容不能為空',
			'errors.errorWhileFetchingReplies' => '取得回覆時出錯，請檢查網路連線',
			'errors.canNotFindCommentController' => '無法找到評論控制器',
			'errors.errorWhileLoadingGallery' => '載入圖庫時出錯',
			'errors.howCouldThereBeNoDataItCantBePossible' => '啊？怎麼會沒有資料呢？出錯了吧 :<',
			'errors.unsupportedImageFormat' => ({required Object str}) => '不支援的圖片格式: ${str}',
			'errors.invalidGalleryId' => '無效的圖庫ID',
			'errors.translationFailedPleaseTryAgainLater' => '翻譯失敗，請稍後再試',
			'errors.errorOccurred' => '發生錯誤，請稍後再試。',
			'errors.errorOccurredWhileProcessingRequest' => '處理請求時出錯',
			'errors.errorWhileFetchingDatas' => '取得資料時出錯，請稍後再試',
			'errors.serviceNotInitialized' => '服務未初始化',
			'errors.unknownType' => '未知類型',
			'errors.errorWhileOpeningLink' => ({required Object link}) => '無法開啟連結: ${link}',
			'errors.invalidUrl' => '無效的URL',
			'errors.failedToOperate' => '操作失敗',
			'errors.permissionDenied' => '權限不足',
			'errors.youDoNotHavePermissionToAccessThisResource' => '您沒有權限訪問此資源',
			'errors.loginFailed' => '登入失敗',
			'errors.unknownError' => '未知錯誤',
			'errors.sessionExpired' => '工作階段已過期',
			'errors.failedToFetchCaptcha' => '獲取驗證碼失敗',
			'errors.emailAlreadyExists' => '電子郵件已存在',
			'errors.invalidCaptcha' => '無效的驗證碼',
			'errors.registerFailed' => '註冊失敗',
			'errors.failedToFetchComments' => '獲取評論失敗',
			'errors.failedToFetchImageDetail' => '獲取圖庫詳情失敗',
			'errors.failedToFetchImageList' => '獲取圖庫列表失敗',
			'errors.failedToFetchData' => '獲取資料失敗',
			'errors.invalidParameter' => '無效的參數',
			'errors.pleaseLoginFirst' => '請先登入',
			'errors.errorWhileLoadingPost' => '載入投稿內容時出錯',
			'errors.errorWhileLoadingPostDetail' => '載入投稿詳情時出錯',
			'errors.invalidPostId' => '無效的投稿ID',
			'errors.forceUpdateNotPermittedToGoBack' => '目前處於強制更新狀態，無法返回',
			'errors.pleaseLoginAgain' => '請重新登入',
			'errors.invalidLogin' => '登入失敗，請檢查電子郵件和密碼',
			'errors.tooManyRequests' => '請求過多，請稍後再試',
			'errors.exceedsMaxLength' => ({required Object max}) => '超出最大長度: ${max}',
			'errors.contentCanNotBeEmpty' => '內容不能為空',
			'errors.titleCanNotBeEmpty' => '標題不能為空',
			'errors.tooManyRequestsPleaseTryAgainLaterText' => '請求過多，請稍後再試，剩餘時間',
			'errors.remainingHours' => ({required Object num}) => '${num}小時',
			'errors.remainingMinutes' => ({required Object num}) => '${num}分',
			'errors.remainingSeconds' => ({required Object num}) => '${num}秒',
			'errors.tagLimitExceeded' => ({required Object limit}) => '標籤上限超出，上限: ${limit}',
			'errors.failedToRefresh' => '更新失敗',
			'errors.noPermission' => '權限不足',
			'errors.resourceNotFound' => '資源不存在',
			'errors.failedToSaveCredentials' => '無法安全儲存登入資訊',
			'errors.failedToLoadSavedCredentials' => '載入儲存的登入資訊失敗',
			'errors.notFound' => '內容不存在或已被刪除',
			'errors.network.basicPrefix' => '網路錯誤 - ',
			'errors.network.failedToConnectToServer' => '連接伺服器失敗',
			'errors.network.serverNotAvailable' => '伺服器不可用',
			'errors.network.requestTimeout' => '請求超時',
			'errors.network.unexpectedError' => '意外錯誤',
			'errors.network.invalidResponse' => '無效的回應',
			'errors.network.invalidRequest' => '無效的請求',
			'errors.network.invalidUrl' => '無效的URL',
			'errors.network.invalidMethod' => '無效的方法',
			'errors.network.invalidHeader' => '無效的頭部',
			'errors.network.invalidBody' => '無效的體',
			'errors.network.invalidStatusCode' => '無效的狀態碼',
			'errors.network.serverError' => '伺服器錯誤',
			'errors.network.requestCanceled' => '請求已取消',
			'errors.network.invalidPort' => '無効な埠口',
			'errors.network.proxyPortError' => '代理埠口設定異常',
			'errors.network.connectionRefused' => '連接被拒絕',
			'errors.network.networkUnreachable' => '網路不可達',
			'errors.network.noRouteToHost' => '無法找到主機',
			'errors.network.connectionFailed' => '連線失敗',
			'errors.network.sslConnectionFailed' => 'SSL連線失敗，請檢查網路設定',
			'friends.clickToRestoreFriend' => '點擊復原朋友',
			'friends.friendsList' => '朋友列表',
			'friends.friendRequests' => '朋友請求',
			'friends.friendRequestsList' => '朋友請求列表',
			'friends.removingFriend' => '正在解除好友關係...',
			'friends.failedToRemoveFriend' => '解除好友關係失敗',
			'friends.cancelingRequest' => '正在取消好友申請...',
			'friends.failedToCancelRequest' => '取消好友申請失敗',
			'authorProfile.noMoreDatas' => '沒有更多資料了',
			'authorProfile.userProfile' => '使用者資料',
			'favorites.clickToRestoreFavorite' => '點擊復原最愛',
			'favorites.myFavorites' => '我的最愛',
			'favorites.batchCancelFavorite' => '批次取消最愛',
			'favorites.batchCancelFavoriteConfirm' => ({required Object count}) => '確定要取消選取的 ${count} 項最愛嗎？取消後可以在列表中點擊卡片復原。',
			'favorites.batchCancelFavoriteSuccess' => ({required Object count}) => '已取消 ${count} 項最愛',
			'favorites.batchCancelFavoriteResult' => ({required Object success, required Object failed}) => '已取消 ${success} 項，${failed} 項失敗',
			'galleryDetail.browseInSpace' => '在空間中瀏覽',
			'galleryDetail.galleryDetail' => '圖庫詳情',
			'galleryDetail.viewGalleryDetail' => '查看圖庫詳情',
			'galleryDetail.zoomReset' => '重置縮放',
			'galleryDetail.copyLink' => '複製連結地址',
			'galleryDetail.copyImage' => '複製圖片',
			'galleryDetail.saveAs' => '另存為',
			'galleryDetail.saveToAlbum' => '儲存到相簿',
			'galleryDetail.publishedAt' => '發布時間',
			'galleryDetail.viewsCount' => '觀看次數',
			'galleryDetail.imageLibraryFunctionIntroduction' => '圖庫功能介紹',
			'galleryDetail.rightClickToSaveSingleImage' => '右鍵儲存單張圖片',
			'galleryDetail.batchSave' => '批次儲存',
			'galleryDetail.keyboardLeftAndRightToSwitch' => '鍵盤左右控制切換',
			'galleryDetail.keyboardUpAndDownToZoom' => '鍵盤上下控制縮放',
			'galleryDetail.mouseWheelToSwitch' => '滑鼠滾輪控制切換',
			'galleryDetail.ctrlAndMouseWheelToZoom' => 'CTRL + 滑鼠滾輪控制縮放',
			'galleryDetail.moreFeaturesToBeDiscovered' => '更多功能待發掘...',
			'galleryDetail.authorOtherGalleries' => '作者的其他圖庫',
			'galleryDetail.relatedGalleries' => '相關圖庫',
			'galleryDetail.authorNoOtherGalleries' => '作者暫無其他圖庫',
			'galleryDetail.noRelatedGalleries' => '暫無相關圖庫',
			'galleryDetail.scrollLeft' => '向左捲動',
			'galleryDetail.scrollRight' => '向右捲動',
			'galleryDetail.clickLeftAndRightEdgeToSwitchImage' => '點擊左右邊緣以切換圖片',
			'galleryDetail.rotateToLandscape' => '橫螢幕全螢幕',
			'galleryDetail.backToPortrait' => '回到直螢幕',
			'playList.myPlayList' => '我的播放清單',
			'playList.friendlyTips' => '友情提示',
			'playList.dearUser' => '親愛的使用者',
			'playList.iwaraPlayListSystemIsNotPerfectYet' => 'iwara的播放清單系統目前還不太完善',
			'playList.notSupportSetCover' => '不支援設定封面',
			'playList.notSupportDeleteList' => '無法刪除播放清單',
			'playList.notSupportSetPrivate' => '無法設為私密',
			'playList.yesCreateListWillAlwaysExistAndVisibleToEveryone' => '沒錯...建立的播放清單會一直存在且對所有人可見',
			'playList.smallSuggestion' => '小建議',
			'playList.useLikeToCollectContent' => '如果您比較注重隱私，建議使用"按讚"功能來收藏內容',
			'playList.welcomeToDiscussOnGitHub' => '如果你有其他建議或想法，歡迎來 GitHub 討論！',
			'playList.iUnderstand' => '明白了',
			'playList.searchPlaylists' => '搜尋播放清單...',
			'playList.newPlaylistName' => '新播放清單名稱',
			'playList.createNewPlaylist' => '建立新播放清單',
			'playList.videos' => '影片',
			'search.googleSearchScope' => '搜尋範圍',
			'search.searchTags' => '搜尋標籤...',
			'search.contentRating' => '內容分級',
			'search.removeTag' => '移除標籤',
			'search.pleaseEnterSearchContent' => '請輸入搜尋內容',
			'search.exactMatch' => '精確匹配',
			'search.exactMatchOnHint' => '正按整個詞精確匹配，並額外搜尋中文與日文標題。點一下改回鬆散搜尋。',
			'search.exactMatchOffHint' => '正在鬆散匹配——iwara 會把詞拆開。點一下改成精確匹配整個詞。',
			'search.tagExpansion' => '依標籤補搜',
			'search.tagExpansionOnHint' => ({required Object tags}) => '同時依標籤「${tags}」及其日文、英文名搜尋——很多作品的標題裡根本沒有你搜的這個詞。',
			'search.tagExpansionOffHint' => ({required Object tags}) => '只搜尋你輸入的原文。開啟後會同時依標籤「${tags}」及其各語言名稱搜尋。',
			'search.searchHistory' => '搜尋歷史',
			'search.searchSuggestion' => '搜尋建議',
			'search.usedTimes' => '使用次數',
			'search.lastUsed' => '最後使用',
			'search.noSearchHistoryRecords' => '沒有搜尋歷史',
			'search.clearSearchHistoryConfirm' => '確定要清除所有搜尋歷史嗎？此操作無法復原。',
			'search.notSupportCurrentSearchType' => ({required Object searchType}) => '目前尚未支援此搜尋類型 ${searchType}，敬請期待',
			'search.searchResult' => '搜尋結果',
			'search.unsupportedSearchType' => ({required Object searchType}) => '不支援的搜尋類型: ${searchType}',
			'search.googleSearch' => 'Google搜尋',
			'search.googleSearchHint' => ({required Object webName}) => '${webName} 的搜尋功能不好用？嘗試Google搜尋！',
			'search.googleSearchDescription' => '借助Google搜尋的 :site 搜尋運算符，您可以透過外部引擎來對站內的內容進行檢索，此功能在搜尋 影片、圖庫、播放清單、使用者 時非常有用。',
			'search.googleSearchKeywordsHint' => '輸入要搜尋的關鍵字',
			'search.openLinkJump' => '打開連結跳轉',
			'search.googleSearchButton' => 'Google搜尋',
			'search.pleaseEnterSearchKeywords' => '請輸入搜尋關鍵字',
			'search.googleSearchQueryCopied' => '搜尋語句已複製到剪貼簿',
			'search.googleSearchBrowserOpenFailed' => ({required Object error}) => '無法打開瀏覽器: ${error}',
			'search.searchRequestTimeout' => '請求逾時，請稍後重試',
			'search.searchCannotConnectToServer' => '無法連接到伺服器，請檢查網路連線',
			'search.searchNetworkError' => '網路連線失敗，請檢查網路設定或稍後重試',
			'search.searchFailedPleaseRetry' => '搜尋失敗，請稍後重試',
			'mediaList.personalIntroduction' => '個人簡介',
			'settings.listViewMode' => '列表顯示模式',
			'settings.previewEffect' => '預覽效果',
			'settings.useTraditionalPaginationMode' => '使用傳統分頁模式',
			'settings.useTraditionalPaginationModeDesc' => '開啟後列表將使用傳統分頁模式，關閉則使用瀑布流模式。重新渲染頁面或重啟應用後生效',
			'settings.showVideoProgressBottomBarWhenToolbarHidden' => '顯示底部進度條',
			'settings.showVideoProgressBottomBarWhenToolbarHiddenDesc' => '此設定決定是否在工具列隱藏時顯示底部進度條',
			'settings.seekPreviewSize' => '進度預覽視窗大小',
			'settings.seekPreviewSizeDesc' => '進度條上方那扇預覽視窗的大小。它本來就會跟著播放器大小與影片比例走，這裡只是再調大或調小一些',
			'settings.seekPreviewSizeSmall' => '小',
			'settings.seekPreviewSizeStandard' => '標準',
			'settings.seekPreviewSizeLarge' => '大',
			'settings.seekPreviewSizeStandardDesc' => '依播放器與影片自動推算出的大小',
			'settings.showFullscreenUpNextHint' => '顯示「接著看」入口',
			'settings.showFullscreenUpNextHintDesc' => '在播放器右緣顯示一枚把手，用來開啟影片池抽屜（來源 / 播放清單 / 稍後再看）。關掉之後就沒有其他入口了。',
			'settings.basicSettings' => '基礎設定',
			'settings.personalizedSettings' => '個性化設定',
			'settings.otherSettings' => '其他設定',
			_ => null,
		} ?? switch (path) {
			'settings.searchConfig' => '搜尋設定',
			'settings.thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain' => '此設定將決定您之後播放影片時是否會沿用之前的設定。',
			'settings.playControl' => '播放控制',
			'settings.playbackSpeedSettings' => '播放與倍速',
			'settings.playbackBehaviorSettings' => '播放行為',
			'settings.enhancementSettings' => '劇院與畫質增強',
			'settings.fastForwardTime' => '快進時間',
			'settings.fastForwardTimeMustBeAPositiveInteger' => '快進時間必須是正整數。',
			'settings.rewindTime' => '快退時間',
			'settings.rewindTimeMustBeAPositiveInteger' => '快退時間必須是正整數。',
			'settings.longPressPlaybackSpeed' => '長按播放倍速',
			'settings.longPressPlaybackSpeedMustBeAPositiveNumber' => '長按播放倍速必須是正數。',
			'settings.defaultPlaybackSpeed' => '預設播放倍速',
			'settings.rememberPlaybackSpeed' => '記住播放倍速',
			'settings.rememberPlaybackSpeedDesc' => '開啟後，在播放器中調整的倍速會自動儲存為預設倍速，並套用到後續播放的新影片。',
			'settings.repeat' => '循環播放',
			'settings.renderVerticalVideoInVerticalScreen' => '全螢幕播放時以直向模式呈現直向影片',
			'settings.thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen' => '此設定將決定當您在全螢幕播放時，是否以直向模式呈現直向影片。',
			'settings.rememberVolume' => '記住音量',
			'settings.thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain' => '此設定將決定當您之後播放影片時，是否會保留先前的音量設定。',
			'settings.rememberBrightness' => '記住亮度',
			'settings.thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain' => '此設定將決定當您之後播放影片時，是否會保留先前的亮度設定。',
			'settings.playControlArea' => '播放控制區域',
			'settings.leftAndRightControlAreaWidth' => '左右控制區域寬度',
			'settings.thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer' => '此設定將決定播放器左右兩側控制區域的寬度。',
			'settings.proxyAddressCannotBeEmpty' => '代理伺服器地址不能為空。',
			'settings.invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort' => '無效的代理伺服器地址格式，請使用 IP:埠 或 域名:埠 格式。',
			'settings.proxyNormalWork' => '代理伺服器正常工作。',
			'settings.testProxyFailedWithStatusCode' => ({required Object code}) => '代理請求失敗，狀態碼: ${code}',
			'settings.testProxyFailedWithException' => ({required Object exception}) => '代理請求出錯: ${exception}',
			'settings.proxyConfig' => '代理設定',
			'settings.proxyEditor.description' => '填寫代理軟體或伺服器提供的位址和 HTTP 連接埠。',
			'settings.proxyEditor.hostLabel' => '伺服器位址',
			'settings.proxyEditor.portLabel' => '連接埠',
			'settings.proxyEditor.fieldsHelp' => '位址填寫 IP 或網域，連接埠使用代理軟體的 HTTP 或混合連接埠。貼上完整位址會自動拆分，請勿填寫訂閱連結。',
			'settings.proxyEditor.hostRequired' => '請填寫伺服器位址。',
			'settings.proxyEditor.invalidHost' => '請填寫 IP 或網域，例如 127.0.0.1 或 proxy.example.com。',
			'settings.proxyEditor.portRequired' => '請填寫連接埠。',
			'settings.proxyEditor.invalidPort' => '連接埠應為 1–65535 之間的數字。',
			'settings.proxyEditor.useSystemProxy' => ({required Object address}) => '使用 ${address}',
			'settings.proxyEditor.saved' => '已儲存',
			'settings.proxyEditor.testConnection' => '測試連線',
			'settings.proxyEditor.testing' => '測試中…',
			'settings.proxyEditor.testSuccess' => '此代理可以存取 Google。測試不會啟用代理。',
			'settings.proxyEditor.testFailure' => '無法透過此代理存取 Google。請確認代理軟體正在執行，並檢查位址和 HTTP 連接埠。',
			'settings.proxyEditor.enabled' => '重新啟動後使用已儲存的代理。',
			'settings.proxyEditor.disabled' => '使用目前的網路連線。',
			'settings.thisIsHttpProxyAddress' => '此為 HTTP 代理伺服器地址',
			'settings.checkProxy' => '檢查代理',
			'settings.proxyAddress' => '代理地址',
			'settings.pleaseEnterTheUrlOfTheProxyServerForExample1270018080' => '請輸入代理伺服器的 URL，例如 127.0.0.1:8080',
			'settings.enableProxy' => '啟用代理',
			'settings.left' => '左側',
			'settings.middle' => '中間',
			'settings.right' => '右側',
			'settings.playerSettings' => '播放器設定',
			'settings.networkSettings' => '網路設定',
			'settings.customizeYourPlaybackExperience' => '自訂您的播放體驗',
			'settings.chooseYourFavoriteAppAppearance' => '選擇您喜愛的應用程式外觀',
			'settings.configureYourProxyServer' => '配置您的代理伺服器',
			'settings.settings' => '設定',
			'settings.themeSettings' => '主題設定',
			'settings.followSystem' => '跟隨系統',
			'settings.lightMode' => '淺色模式',
			'settings.darkMode' => '深色模式',
			'settings.presetTheme' => '預設主題',
			'settings.basicTheme' => '基礎主題',
			'settings.needRestartToApply' => '需要重啟應用以應用設定',
			'settings.themeNeedRestartDescription' => '主題設定需要重啟應用以應用設定',
			'settings.about' => '關於',
			'settings.diagnosticsAndFeedback' => '診斷與回饋',
			'settings.currentVersion' => '目前版本',
			'settings.latestVersion' => '最新版本',
			'settings.checkForUpdates' => '檢查更新',
			'settings.update' => '更新',
			'settings.newVersionAvailable' => '發現新版本',
			'settings.projectHome' => '開源地址',
			'settings.release' => '版本發布',
			'settings.issueReport' => '問題回報',
			'settings.openSourceLicense' => '開源許可',
			'settings.checkForUpdatesFailed' => '檢查更新失敗，請稍後重試',
			'settings.autoCheckUpdate' => '自動檢查更新',
			'settings.updateContent' => '更新內容',
			'settings.releaseDate' => '發布日期',
			'settings.ignoreThisVersion' => '忽略此版本',
			'settings.forceUpdateTip' => '此版本為強制更新，請盡快更新到最新版本',
			'settings.viewChangelog' => '查看更新日誌',
			'settings.alreadyLatestVersion' => '已是最新版本',
			'settings.appSettings' => '應用設定',
			'settings.configureYourAppSettings' => '配置您的應用程式設定',
			'settings.history' => '歷史記錄',
			'settings.autoRecordHistory' => '自動記錄歷史記錄',
			'settings.autoRecordHistoryDesc' => '自動記錄您觀看過的影片和圖庫等資訊',
			'settings.autoDeleteHistory' => '自動清理歷史紀錄',
			'settings.autoDeleteHistoryDesc' => '啟動時自動刪除超過保留天數的瀏覽紀錄（預設關閉）',
			'settings.autoDeleteHistoryDays' => '保留天數',
			'settings.autoDeleteHistoryDaysValue' => ({required Object num}) => '保留最近 ${num} 天',
			'settings.autoDeleteHistoryDaysInvalid' => '請輸入有效的天數（至少 1 天）',
			'settings.showUnprocessedMarkdownText' => '顯示未處理文字',
			'settings.showUnprocessedMarkdownTextDesc' => '顯示Markdown的原始文字',
			'settings.markdown' => 'Markdown',
			'settings.activeBackgroundPrivacyMode' => '隱私模式',
			'settings.activeBackgroundPrivacyModeDesc' => '禁止截圖與錄影，並在切到背景時隱藏畫面',
			'settings.activeBackgroundPrivacyModeDescNonAndroid' => '切到背景時隱藏畫面（目前平台無法阻止截圖）',
			'settings.activeBackgroundPrivacyModeDescScreenshotOnly' => '禁止截圖與錄影',
			'settings.privacy' => '隱私',
			'settings.appLock' => '應用程式鎖',
			'settings.appLockEnabled' => '啟用應用程式鎖',
			'settings.appLockEnabledDesc' => '開啟應用程式時需要使用 PIN 或生物辨識，並自動隱藏背景畫面',
			'settings.appLockEnabledSummary' => '已開啟 · PIN 保護',
			'settings.appLockDisabledSummary' => '未開啟',
			'settings.appLockTimeout' => '離開應用程式後鎖定',
			'settings.appLockTimeoutDesc' => '應用程式進入背景多久後需要重新驗證',
			'settings.appLockAfterScreenOff' => '鎖定螢幕後鎖定',
			'settings.appLockAfterScreenOffDesc' => '系統鎖定螢幕後，再次進入應用程式時需要重新驗證',
			'settings.appLockTimeoutDisabled' => '停用',
			'settings.appLockImmediately' => '立即',
			'settings.appLockSeconds' => ({required Object seconds}) => '${seconds} 秒',
			'settings.appLockMinutes' => ({required Object minutes}) => '${minutes} 分鐘',
			'settings.appLockUseBiometrics' => '使用生物辨識',
			'settings.appLockUseBiometricsDesc' => '使用指紋或臉部辨識解鎖',
			'settings.appLockBiometricsUnavailable' => '此裝置沒有可用的生物辨識',
			'settings.appLockSetPin' => '設定 PIN',
			'settings.appLockEnterPin' => '輸入 PIN',
			'settings.appLockConfirmPin' => '確認 PIN',
			'settings.appLockCurrentPin' => '輸入目前 PIN',
			'settings.appLockNewPin' => '輸入新 PIN',
			'settings.appLockPinRequirements' => 'PIN 必須為 4–8 位數字',
			'settings.appLockPinsDoNotMatch' => '兩次輸入的 PIN 不一致',
			'settings.appLockInvalidPin' => 'PIN 錯誤',
			'settings.appLockSetupFailed' => '無法安全儲存 PIN',
			'settings.appLockDisable' => '輸入 PIN 以關閉應用程式鎖',
			'settings.appLockChangePin' => '修改 PIN',
			'settings.appLockNow' => '立即鎖定',
			'settings.appLockUnlock' => '解鎖',
			'settings.appLockLockedTitle' => '已鎖定',
			'settings.appLockLockedDesc' => '請驗證身分以繼續使用',
			'settings.appLockAuthenticateReason' => '驗證身分以解鎖',
			'settings.appLockEnableBiometricsReason' => '驗證身分以啟用生物解鎖',
			'settings.appLockBiometricFailed' => '未能完成生物驗證',
			'settings.appLockTooManyAttempts' => ({required Object seconds}) => '嘗試次數過多，請在 ${seconds} 秒後重試',
			'settings.appLockCredentialUnavailableTitle' => '無法讀取應用鎖憑證',
			'settings.appLockCredentialUnavailableDesc' => '系統安全儲存暫時不可用或憑證已損毀。應用保持鎖定狀態。可以先重試；若始終失敗，可以重置應用鎖——重置會關閉應用鎖並清除已儲存的 PIN。',
			'settings.appLockRetry' => '重試',
			'settings.appLockReset' => '重置應用鎖',
			'settings.appLockResetAction' => '重置',
			'settings.appLockResetConfirmTitle' => '重置應用鎖？',
			'settings.appLockResetConfirmDesc' => '將關閉應用鎖並清除已儲存的 PIN 與生物驗證設定。之後可以重新設定。',
			'settings.appLockRetrySucceeded' => '已重新讀取到憑證，請輸入 PIN',
			'settings.appLockRetryFailed' => '仍然無法讀取憑證',
			'settings.forum' => '論壇',
			'settings.news' => '新聞',
			'settings.community' => '社群',
			'settings.disableForumReplyQuote' => '停用論壇回覆引用',
			'settings.disableForumReplyQuoteDesc' => '停用論壇回覆時攜帶被回覆樓層資訊',
			'settings.theaterMode' => '劇院模式',
			'settings.theaterModeDesc' => '畫面四周的黑邊會透出目前畫面的柔光，隨影片變化',
			'settings.appLinks' => '應用連結',
			'settings.defaultBrowser' => '預設瀏覽',
			'settings.defaultBrowserDesc' => '請在系統設定中打開預設連結配置項，並添加iwara.tv網站連結',
			'settings.themeMode' => '主題模式',
			'settings.themeModeDesc' => '此配置決定應用的主題模式',
			'settings.glassQuality' => '渲染畫質',
			'settings.glassQualityAuto' => '自動',
			'settings.glassQualityAutoDesc' => '依據影格耗時調整畫質，折射效果可能隨之變化',
			'settings.glassQualityStandard' => '流暢',
			'settings.glassQualityPremium' => '完整折射',
			'settings.glassPreview' => '預覽',
			'settings.glassOpacity' => '不透明度',
			'settings.glassBlur' => '背景模糊（sigma）',
			'settings.glassTargetNav' => '導航',
			'settings.glassTargetMenu' => '選單',
			'settings.glassThickness' => '透鏡厚度',
			'settings.glassRefractiveIndex' => '折射率',
			'settings.glassLightIntensity' => '高光強度',
			'settings.glassSaturation' => '背景飽和度',
			'settings.glassChromaticAberration' => '色散強度',
			'settings.glassShadows' => '投影',
			'settings.glassResetParameters' => '還原玻璃預設參數',
			'settings.glassEffect' => '介面材質',
			'settings.glassEffectDesc' => '決定全域介面材質（頂欄膠囊、選單、彈窗按鈕、底部導覽列）',
			'settings.liquidGlassEffect' => '液態玻璃',
			'settings.liquidGlassEffectDesc' => '可調底色、折射與模糊，保留液態互動效果',
			'settings.plainGlassEffect' => 'Material',
			'settings.plainGlassEffectDesc' => '標準 Material 3 介面：不透明、無模糊、無陰影，效能與續航最好',
			'settings.glassEffectIntroTitle' => '挑一套介面材質',
			'settings.glassEffectIntroContent' => '現在頂欄、底欄與選單用的是液態玻璃（真實的模糊與折射）。若在裝置上覺得卡頓或偏好簡潔，可以現在換成 Material（不透明、無模糊、無陰影）。',
			'settings.glassEffectIntroHint' => '之後隨時可以在「設定 → 主題設定 → 介面材質」裡修改。',
			'settings.glassEffectIntroDone' => '就這樣',
			'settings.dynamicColor' => '動態顏色',
			'settings.dynamicColorDesc' => '此配置決定應用是否使用動態顏色',
			'settings.useDynamicColor' => '使用動態顏色',
			'settings.useDynamicColorDesc' => '此配置決定應用是否使用動態顏色',
			'settings.presetColors' => '預設顏色',
			'settings.customColors' => '自訂顏色',
			'settings.customColorsDisabledByDynamicColor' => '已開啟動態顏色，預設/自訂顏色暫不可用，請先關閉動態顏色',
			'settings.pickColor' => '選擇顏色',
			'settings.cancel' => '取消',
			'settings.confirm' => '確認',
			'settings.noCustomColors' => '沒有自訂顏色',
			'settings.recordAndRestorePlaybackProgress' => '記錄和復原播放進度',
			'settings.autoPlayVideoOnFirstEnter' => '首次進入頁面自動播放影片',
			'settings.autoPlayVideoOnFirstEnterDesc' => '此設定決定首次進入影片頁面時是否自動開始播放影片。',
			'settings.autoEnterFullscreen' => '自動進入全螢幕',
			'settings.autoEnterFullscreenDesc' => '播放器在什麼時候自己進入全螢幕。私密／已刪除影片、外站影片以及子母畫面期間始終不會進入',
			'settings.autoEnterFullscreenOff' => '關閉',
			'settings.autoEnterFullscreenOffDesc' => '不自動進入全螢幕',
			'settings.autoEnterFullscreenOnPlaybackStart' => '播放時再進入',
			'settings.autoEnterFullscreenOnPlaybackStartDesc' => '播放真正開始的那一刻進入全螢幕',
			'settings.autoEnterFullscreenOnDetailPageEnter' => '進入詳情頁便進入',
			'settings.autoEnterFullscreenOnDetailPageEnterDesc' => '開啟影片頁面就進入全螢幕，不等播放開始',
			'settings.autoEnterFullscreenKind' => '全螢幕類型',
			'settings.autoEnterFullscreenKindDesc' => '自動進入哪一種全螢幕。僅桌面端',
			'settings.autoEnterFullscreenKindSystem' => '系統全螢幕',
			'settings.autoEnterFullscreenKindSystemDesc' => '讓視窗管理員把視窗變成全螢幕',
			'settings.autoEnterFullscreenKindApp' => '應用全螢幕',
			'settings.autoEnterFullscreenKindAppDesc' => '視窗大小不變，整個應用變成播放器',
			'settings.autoEnterPipOnLeave' => '回桌面自動進小窗',
			'settings.autoEnterPipOnLeaveDesc' => '在影片詳情頁或全螢幕播放時，回到桌面或切到別的應用會自動縮成小窗。暫停時不會；開著應用鎖或後台隱私模式時也不會',
			'settings.signature' => '小尾巴',
			'settings.enableSignature' => '小尾巴啟用',
			'settings.enableSignatureDesc' => '此配置決定回覆時是否自動添加小尾巴',
			'settings.enterSignature' => '輸入小尾巴',
			'settings.editSignature' => '編輯小尾巴',
			'settings.signatureContent' => '小尾巴內容',
			'settings.signaturePreview' => '效果預覽',
			'settings.signatureSampleBody' => '這裡是你寫的正文',
			'settings.signatureRegenerate' => '換一句',
			'settings.signatureNotSet' => '尚未設定',
			'settings.signatureRuleHint' => '小尾巴會跟在正文後面，中間自動隔一條分隔線——分隔線由應用程式產生，你只需要寫下面這句話。',
			'settings.signatureInsertVariable' => '插入變數',
			'settings.varDate' => '日期',
			'settings.varTime' => '時間',
			'settings.varDatetime' => '日期時間',
			'settings.varWeekday' => '星期',
			'settings.varPlatform' => '平台',
			'settings.varPick' => '隨機一句',
			'settings.varTitle' => '標題',
			'settings.varAuthor' => '作者',
			'settings.varTags' => '標籤',
			'settings.varSection' => '所在分區',
			'settings.varReplyTo' => '回覆對象',
			'settings.varPlaytime' => '播放進度',
			'settings.signatureContextGroup' => '上下文變數',
			'settings.signatureContextHint' => '值來自你發這條內容時所在的頁面：影片頁給得出標題、作者、標籤和播放進度，論壇給得出分區和樓層。右邊是示範值，填不出的那一段發出去時會自己消失。',
			'settings.signatureContextValue' => '看頁面而定',
			'settings.varFloor' => '樓層',
			'settings.varDuration' => '影片長度',
			'settings.signatureRecipesHint' => '不知道寫什麼？點一條直接用，再照著改。下面顯示的就是它發出去的樣子。',
			'settings.recipeWatchingName' => '正在看什麼',
			'settings.recipeWatchingTemplate' => '正在看《%title%》 · %date%',
			'settings.recipeTimestampName' => '看到這裡',
			'settings.recipeTimestampTemplate' => '看到 %playtime% / %duration%',
			'settings.recipeHitokotoName' => '今日一言',
			'settings.recipeHitokotoTemplate' => '今日一言：%hitokoto%',
			'settings.recipeAiName' => '讓 AI 現寫',
			'settings.recipeAiTemplate' => '%ai_hitokoto%',
			'settings.recipeReplyName' => '回覆時報個到',
			'settings.recipeReplyTemplate' => '回 %reply_to% · 發自 %platform%',
			'settings.recipeMoodName' => '隨機換著說',
			'settings.recipeMoodTemplate' => '今天心情：%pick:好|普通|不想說%',
			'settings.signatureRecipesTitle' => '範例',
			'settings.signatureRecipesMore' => '更多範例',
			'settings.signatureSceneVideo' => '在影片頁',
			'settings.signatureSceneForum' => '在論壇',
			'settings.signatureSceneAuthor' => '在作者頁',
			'settings.signatureSceneNone' => '沒有上下文',
			'settings.signatureSceneFromHistory' => '示範內容取自你最近看過的那條。真正發送時用的是你當時所在的頁面。',
			'settings.signatureSceneFromDemo' => '還沒有瀏覽記錄，先拿一條示範內容頂著。真正發送時用的是你當時所在的頁面。',
			'settings.signatureDemoVideoTitle' => '月光下的旋轉',
			'settings.signatureDemoAuthor' => 'Hoshino',
			'settings.signatureDemoTags' => 'mmd 4k 60fps',
			'settings.signatureDemoThreadTitle' => '求一個畫質設定的建議',
			'settings.signatureDemoSection' => '綜合討論',
			'settings.signatureDemoQuote' => '慢慢來，比較快。',
			'settings.signatureDemoAiQuote' => '三分半那個轉身，值回票價。',
			'settings.signatureRecipeGroupWatching' => '看影片時',
			'settings.signatureRecipeGroupReplying' => '回覆別人時',
			'settings.signatureRecipeGroupForum' => '逛論壇時',
			'settings.signatureRecipeGroupDaily' => '每天換一句',
			'settings.signatureRecipeGroupAi' => '交給 AI 寫',
			'settings.recipeAuthorTagsName' => '作者和標籤',
			'settings.recipeAuthorTagsTemplate' => '%author% · %tags%',
			'settings.recipeFloorName' => '回某一樓',
			'settings.recipeFloorTemplate' => '%floor% 樓路過 · 回 %reply_to%',
			'settings.recipeSectionName' => '說清在哪個版塊',
			'settings.recipeSectionTemplate' => '來自「%section%」',
			'settings.recipeDailyName' => '日期加一言',
			'settings.recipeDailyTemplate' => '%date% %weekday% · %hitokoto%',
			'settings.signatureSources' => '資料來源',
			'settings.signatureAutoTranslate' => '翻譯成我的語言',
			'settings.signatureAutoTranslateDesc' => '一言這類資料來源目前只有中文。開著的話，取回來的句子會在送出前先翻譯一遍。',
			'settings.signatureWizardTitle' => '接一個資料來源',
			'settings.signatureWizardUrlTitle' => '介面網址',
			'settings.signatureWizardUrlHint' => '填一個打開後會回傳一句話的網址。點下面的按鈕會真的請求一次，看看它回傳什麼。',
			'settings.signatureWizardFetch' => '請求一次',
			'settings.signatureWizardSkipTest' => '跳過，只改名稱',
			'settings.signatureWizardPickTitle' => '挑一段內容',
			'settings.signatureWizardPickHint' => '這是剛才那個介面回傳的東西。點中哪一條，小尾巴裡就顯示哪一條。',
			'settings.signatureWizardPickPlainHint' => '這個介面直接回傳了一段文字，整段就是要顯示的內容。',
			'settings.signatureWizardWholeBody' => '整段內容',
			'settings.signatureWizardNameTitle' => '取個名稱',
			'settings.signatureWizardNameHint' => '名稱只是方便你自己辨認。下面那個引用名稱，才是小尾巴裡用來指向它的詞。',
			'settings.signatureWizardNext' => '下一步',
			'settings.signatureWizardDone' => '完成',
			'settings.signatureWizardStripHtml' => '去掉 HTML 標籤',
			'settings.signatureWizardAdvanced' => '進階：用正規表示式擷取',
			'settings.signatureWizardExtractHint' => '正規表示式，取第一個擷取群組',
			'settings.signatureWizardExtractMissed' => '這條規則沒有比對到，先按原樣使用',
			'settings.signatureWizardChooseTitle' => '挑一個',
			'settings.signatureWizardChooseHint' => '點現成的那幾條就用上了。也可以填自己的介面網址。',
			'settings.signatureWizardCustomSource' => '自己填介面網址',
			'settings.signatureWizardWithOrigin' => '帶上出處',
			'settings.signatureWizardRandomItem' => '每次隨機取一條',
			'settings.signatureWizardSuffixTitle' => '再接一段',
			'settings.signatureWizardSuffixNone' => '不接',
			'settings.signatureOptFlavor' => '內容',
			'settings.signatureOptFlavorAny' => '不限',
			'settings.signatureOptFlavorOtaku' => '二次元',
			'settings.signatureOptFlavorLiterary' => '文學詩詞',
			'settings.signatureOptFlavorMeme' => '網路流行',
			'settings.signatureOptLength' => '長度',
			'settings.signatureOptLengthAny' => '不限',
			'settings.signatureOptLengthShort' => '只要短句',
			'settings.signatureRestoreDefault' => '恢復預設',
			'settings.signatureSourceHitokoto' => '一言',
			'settings.signatureAiSourceName' => 'AI 一言',
			'settings.signatureEditTextHint' => '這是這則留言裡已經寫好的小尾巴——一言、日期這會兒都只是普通文字，隨便改。清空就是不要小尾巴了。',
			'settings.signatureResolving' => ({required Object name}) => '正在產生${name}…',
			'settings.signaturePendingValue' => '（發送時產生）',
			'settings.signatureAiHint' => '由 AI 現寫的一句話，每則留言都是新的，用的是你設定好的 AI 供應商。點開能看到它拿得到哪些資訊，並告訴它要寫什麼。',
			'settings.signatureAiUnavailable' => '還沒配 AI 供應商，所以它暫時不會出現在變數面板裡。',
			'settings.signaturePromptReset' => '恢復預設',
			'settings.signaturePromptTry' => '試一下',
			'settings.signaturePromptEdited' => '改過',
			'settings.signatureAiSheetTitle' => 'AI 一言怎麼寫',
			'settings.signatureAiSeeTitle' => 'AI 看得到什麼',
			'settings.signatureAiFactUnavailable' => '這裡給不出',
			'settings.signatureAiFactTapHint' => '點一項就把它插進下面的要求裡。',
			'settings.signatureAiReadReply' => '讓它讀對方的原文',
			'settings.signatureAiReadReplyDesc' => '回覆別人時，把對方那則留言的內容也給它看。預設關閉：那是別人寫的字。',
			'settings.signatureAiCannotSee' => ({required Object items}) => '看不到：${items}',
			'settings.signatureAiCannotSeeDraft' => '你正在寫的內容',
			'settings.signatureAiCannotSeeReply' => '對方的原文',
			'settings.signatureAiCannotSeeAccount' => '你的帳號資訊',
			'settings.signatureAiPrivacy' => '看得到的這些只會傳給你在 AI 設定裡配置的供應商。',
			'settings.signatureAiWhatTitle' => '你想讓它寫什麼',
			'settings.signatureAiWhatHint' => '用你自己的話寫一兩句就好。點上面的標籤能插進來，這個場合給不出的會自己消失。',
			'settings.signatureAiWhatPreview' => ({required Object scene}) => '代入「${scene}」後',
			'settings.signatureAiDefaultInstruction' => '用一句話接著我在看的東西隨口感慨一下，別複述標題。',
			'settings.signatureAiFormatTitle' => '格式',
			'settings.signatureAiFormatFixed' => '只寫一行 · 不帶引號 · 不帶署名',
			'settings.signatureAiLength' => '長短',
			'settings.signatureAiLengthShort' => '短 · 約 15 字',
			'settings.signatureAiLengthMedium' => '中 · 約 30 字',
			'settings.signatureAiLengthLong' => '長 · 約 60 字',
			'settings.signatureAiLanguage' => '語言',
			'settings.signatureAiLanguageUi' => '跟介面',
			'settings.signatureAiLanguageDraft' => '跟內文',
			'settings.signatureAiLanguageDraftHint' => '看你這則留言寫的是哪種文字就用哪種。內文本身不會傳給 AI；看不出來時跟介面。',
			'settings.signatureAiAllowEmoji' => '允許 emoji',
			'settings.signatureAiRecipesTitle' => '玩法',
			'settings.signatureAiRecipesHint' => '點一張就換成它的要求，再照著改。下面那句是寫好的示例，想看真的就點「試一下」。',
			'settings.signatureAiExample' => '示例',
			'settings.signatureAiRecipeNeedsReply' => '要先打開上面的「讓它讀對方的原文」',
			'settings.signatureAiTryTitle' => '試一下',
			'settings.signatureAiTryEmpty' => ({required Object scene}) => '還沒試過。會按「${scene}」的情境寫一句。',
			'settings.signatureAiTryNeedsProvider' => '設定好 AI 供應商之後才能試。',
			'settings.signatureAiWireTitle' => '這次 AI 實際收到的',
			'settings.signatureAiWireSystem' => '系統提示詞（由上面的格式產生）',
			'settings.signatureAiWireUser' => '使用者訊息（看得到的 + 你的要求）',
			'settings.signatureDemoReplyText' => '這次的運鏡比上一部順多了，燈光是不是也換過了？',
			'settings.aiRecipeFeelName' => '一句看後感',
			'settings.aiRecipeFeelInstruction' => '寫一句像剛看完《%title%》隨口冒出來的感慨，別複述標題。',
			'settings.aiRecipeFeelExample' => '看完才發現，原來夏天也能拍得這麼安靜。',
			'settings.aiRecipeRoastName' => '毒舌吐槽標題',
			'settings.aiRecipeRoastInstruction' => '毒舌吐槽一下《%title%》這個標題，損一點但別真的刻薄。',
			'settings.aiRecipeRoastExample' => '標題取得比內容本身還大膽。',
			'settings.aiRecipePraiseName' => '彩虹屁誇作者',
			'settings.aiRecipePraiseInstruction' => '用一句彩虹屁誇誇 %author%，誇得具體一點，別直接喊名字。',
			'settings.aiRecipePraiseExample' => '這手速跟審美，看起來都不像地球人。',
			'settings.aiRecipeHaikuName' => '五七五俳句',
			'settings.aiRecipeHaikuInstruction' => '照著《%title%》寫一句五七五節奏的俳句，三段之間用「/」隔開。',
			'settings.aiRecipeHaikuExample' => '風扇轉不停 / 螢幕的光落在臉上 / 夜又深一寸',
			'settings.aiRecipeChuuniName' => '中二台詞',
			'settings.aiRecipeChuuniInstruction' => '寫一句中二動漫角色會喊出來的台詞，和 %tags% 沾點邊。',
			'settings.aiRecipeChuuniExample' => '這份熱度，我全部接下了。',
			'settings.aiRecipeAcrosticName' => '標籤藏頭',
			'settings.aiRecipeAcrosticInstruction' => '把 %tags% 裡的詞依序藏進句子裡，寫成一句通順的話。',
			'settings.aiRecipeAcrosticExample' => '夢裡都是這個調調，4K 也裝不下這份心動。',
			'settings.aiRecipeGreetName' => '按時段問候',
			'settings.aiRecipeGreetInstruction' => '現在是 %time%，按這個時段打個招呼，再順口感慨一句。',
			'settings.aiRecipeGreetExample' => '凌晨兩點還在刷，看來今晚又不打算睡了。',
			'settings.aiRecipeEchoName' => '接對方的梗',
			'settings.aiRecipeEchoInstruction' => '接住 %reply_to% 剛才說的話，順著往下補一句梗。',
			'settings.aiRecipeEchoExample' => '你說得對，但我已經循環第三遍了。',
			'settings.signatureVariablesGroup' => '內建變數',
			'settings.signatureNeedsNetwork' => '需要連網',
			'settings.signatureBuiltinSource' => '內建',
			'settings.signatureSourceIdReserved' => '這個名稱被內建變數佔用了',
			'settings.signatureSourcesTitle' => '自訂資料來源',
			'settings.signatureSourcesHint' => '填一個會回傳一句話的介面網址，就能把它接進小尾巴。',
			'settings.signatureSourcesEmpty' => '還沒有資料來源',
			'settings.signatureAddSource' => '新增',
			'settings.signatureEditSource' => '編輯資料來源',
			'settings.signatureSourceName' => '名稱',
			'settings.signatureSourceId' => '引用名稱',
			'settings.signatureSourceIdHint' => '小尾巴裡用這個名稱引用它',
			'settings.signatureSourceUrl' => '介面網址',
			'settings.signatureSourcePath' => '取值路徑',
			'settings.signatureSourcePathHint' => '留空表示整個回傳內容就是那句話；填 data.text 表示取 JSON 裡的那個欄位。',
			'settings.signatureSourceTest' => '測試',
			'settings.signatureSourceTestOk' => '取到了',
			'settings.signatureSourceTestFailed' => '什麼也沒取到',
			'settings.signatureSourceIdInvalid' => '引用名稱只能用小寫字母、數字和底線',
			'settings.signatureSourceIdDuplicate' => '這個引用名稱已經被用了',
			'settings.signatureSourceUrlRequired' => '請填介面網址',
			'settings.exportConfig' => '匯出應用配置',
			'settings.exportConfigDesc' => '將設定與歷史紀錄（瀏覽紀錄、播放進度、收藏等）匯出為文件，可用於備份或同步到其他裝置。不包含下載任務。',
			'settings.importConfig' => '匯入應用配置',
			'settings.importConfigDesc' => '從文件匯入應用配置',
			'settings.exportConfigSuccess' => '配置匯出成功！',
			'settings.exportConfigFailed' => '配置匯出失敗',
			'settings.importConfigSuccess' => '配置匯入成功！',
			'settings.importConfigFailed' => '配置匯入失敗',
			'settings.exportIncludeSensitive' => '包含敏感資訊',
			'settings.exportIncludeSensitiveDesc' => '包含 API 金鑰、工作階段權杖與代理位址。僅在備份到自己的裝置時開啟。',
			'settings.importConfigOverwriteWarning' => '匯入會覆蓋目前的設定與歷史紀錄（瀏覽紀錄、播放進度、收藏等），確定要繼續嗎？',
			'settings.importConfigRestartTitle' => '匯入成功',
			'settings.importConfigRestartContent' => '設定已匯入。請完全關閉並重新開啟應用程式，所有變更才會生效。',
			'settings.historyUpdateLogs' => '歷代更新日誌',
			'settings.noUpdateLogs' => '未獲取到更新日誌',
			'settings.versionLabel' => '版本: {version}',
			'settings.releaseDateLabel' => '發布日期: {date}',
			'settings.noChanges' => '暫無更新內容',
			'settings.interaction' => '互動',
			'settings.enableVibration' => '啟用震動',
			'settings.enableVibrationDesc' => '啟用應用互動時的震動回饋',
			'settings.defaultKeepVideoToolbarVisible' => '保持工具列常駐',
			'settings.defaultKeepVideoToolbarVisibleDesc' => '此設定決定首次進入影片頁面時是否保持工具列常駐顯示。',
			'settings.theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt' => '行動端開啟劇院模式可能會造成性能問題，可酌情開啟。',
			'settings.fullscreenOrientation' => '豎屏進入全螢幕後的螢幕方向',
			'settings.fullscreenOrientationDesc' => '此設定決定豎屏進入全螢幕時螢幕的預設方向（僅行動端有效）',
			'settings.fullscreenOrientationLeftLandscape' => '左側橫螢幕',
			'settings.fullscreenOrientationRightLandscape' => '右側橫螢幕',
			'settings.screenFit' => '畫面尺寸',
			'settings.screenFitDesc' => '選擇視頻畫面在播放區域內的顯示方式。',
			'settings.rememberScreenFit' => '記住畫面尺寸',
			'settings.rememberScreenFitDesc' => '開啟後，之後開啟的視頻會沿用目前選擇。',
			'settings.screenFitFit' => '適應',
			'settings.screenFitFitDesc' => '保持比例完整顯示畫面',
			'settings.screenFitStretch' => '拉伸',
			'settings.screenFitStretchDesc' => '鋪滿播放區域，畫面可能變形',
			'settings.screenFitCover' => '填充',
			'settings.screenFitCoverDesc' => '保持比例鋪滿播放區域，超出部分將被裁剪',
			'settings.screenFitRatioDesc' => '強制按該比例拉伸顯示，畫面可能變形',
			'settings.jumpLink' => '跳轉連結',
			'settings.language' => '語言',
			'settings.languageNativeName' => '繁體中文',
			'settings.followSystemLanguage' => '跟隨系統',
			'settings.languageChangedMessage' => '語言切換成功，部分功能需重啟應用生效',
			'settings.languageChanged' => '語言設定已更改，請重新啟動應用以生效。',
			'settings.keybinding.title' => '鍵盤快捷鍵',
			'settings.keybinding.entryLabel' => '鍵盤快捷鍵',
			'settings.keybinding.entryDesc' => '自訂應用的鍵盤快捷鍵（主要用於桌面端）',
			'settings.keybinding.desktopHint' => '快捷鍵主要在桌面端鍵盤上生效，行動端通常使用手勢控制。',
			'settings.keybinding.resetAll' => '全部恢復預設',
			'settings.keybinding.resetAllConfirm' => '確定要將所有快捷鍵恢復為預設設定嗎？',
			'settings.keybinding.resetToDefault' => '恢復預設',
			'settings.keybinding.resetScope' => '恢復此區域預設',
			'settings.keybinding.notSet' => '未設定',
			'settings.keybinding.addShortcut' => '新增快捷鍵',
			'settings.keybinding.removeShortcut' => '移除此快捷鍵',
			'settings.keybinding.pressNewShortcut' => '請按下新的快捷鍵…',
			'settings.keybinding.recordingCancelHint' => '按 Esc 取消',
			'settings.keybinding.mouseHint' => '也可綁定滑鼠側鍵（後退 / 前進）或中鍵',
			'settings.keybinding.mouseNotSupportedInScope' => '此區域不處理滑鼠按鍵，請改用鍵盤',
			'settings.keybinding.capabilityKeyboardOnly' => '本區域只接受鍵盤按鍵',
			'settings.keybinding.capabilityKeyboardAndMouse' => '本區域接受鍵盤按鍵，以及滑鼠中鍵 / 側鍵',
			'settings.keybinding.capabilityKeyboardAndMouseMobile' => '本區域接受鍵盤按鍵，以及滑鼠中鍵 / 前進鍵（後退鍵已被系統用作返回，無法綁定）',
			'settings.keybinding.rejectMultipleButtons' => '請一次只按一個滑鼠鍵',
			'settings.keybinding.rejectPlatformBack' => '該按鍵已被系統用作「返回」，綁定後會返回兩次',
			'settings.keybinding.detectedLabel' => '偵測到',
			'settings.keybinding.reservedKey' => '該按鍵為系統保留，無法綁定',
			'settings.keybinding.reservedForGlobalBack' => ({required Object action}) => '該按鍵是「${action}」的快捷鍵，本區域保留給它，否則在這裡就退不出去了',
			'settings.keybinding.conflictTitle' => '快捷鍵衝突',
			'settings.keybinding.conflictMessage' => ({required Object action}) => '該組合已綁定到「${action}」，繼續將解除其原有綁定。',
			'settings.keybinding.conflictContinue' => '仍然綁定',
			'settings.keybinding.shadowWarningTitle' => '全域快捷鍵重疊',
			'settings.keybinding.shadowWarningMessage' => ({required Object action}) => '該組合已全域綁定到「${action}」。在此綁定會在此區域內覆蓋該動作。',
			'settings.keybinding.globalShadowedMessage' => ({required Object scope, required Object action}) => '該組合已在「${scope}」中綁定到「${action}」，進入該區域後此全域快捷鍵會被其覆蓋。',
			'settings.keybinding.searchHint' => '搜尋快捷鍵…',
			'settings.keybinding.scopeGlobal' => '全域',
			'settings.keybinding.scopeGallery' => '圖庫',
			'settings.keybinding.scopeVideo' => '影片',
			'settings.keybinding.categoryNavigation' => '導覽',
			'settings.keybinding.categoryZoom' => '縮放',
			'settings.keybinding.categoryPlayback' => '播放控制',
			'settings.keybinding.categorySeek' => '進度',
			'settings.keybinding.categoryVolume' => '音量',
			'settings.keybinding.categoryDisplay' => '顯示',
			'settings.keybinding.actionGlobalBack' => '返回',
			'settings.keybinding.actionGalleryNext' => '下一張',
			'settings.keybinding.actionGalleryPrevious' => '上一張',
			'settings.keybinding.actionGalleryZoomIn' => '放大',
			'settings.keybinding.actionGalleryZoomOut' => '縮小',
			'settings.keybinding.actionGalleryResetZoom' => '重置縮放',
			'settings.keybinding.actionGalleryPlayPause' => '播放 / 暫停',
			'settings.keybinding.actionGallerySeekBackward' => '快退',
			'settings.keybinding.actionGallerySeekForward' => '快進',
			'settings.keybinding.actionGalleryToggleMute' => '靜音切換',
			'settings.keybinding.actionPlayPause' => '播放 / 暫停',
			_ => null,
		} ?? switch (path) {
			'settings.keybinding.actionSpeedUp' => '加快倍速',
			'settings.keybinding.actionSpeedDown' => '減慢倍速',
			'settings.keybinding.actionSeekForward' => '快進',
			'settings.keybinding.actionSeekBackward' => '快退',
			'settings.keybinding.actionVolumeUp' => '增大音量',
			'settings.keybinding.actionVolumeDown' => '減小音量',
			'settings.keybinding.actionToggleMute' => '靜音切換',
			'settings.keybinding.actionToggleFullscreen' => '全螢幕切換',
			'settings.keybinding.seekLongPressHint' => '長按快進 / 快退鍵可觸發長按倍速模式',
			'settings.keybinding.zoomSectionTitle' => '畫面縮放（固定）',
			'settings.keybinding.zoomFixedNote' => '以下快捷鍵為固定，無法修改',
			'settings.keybinding.zoomScaleLabel' => '縮放畫面',
			'settings.keybinding.zoomScaleHint' => 'Ctrl + 滾輪',
			'settings.keybinding.zoomRotateLabel' => '旋轉畫面',
			'settings.keybinding.zoomRotateHint' => 'Shift + 滾輪',
			'settings.keybinding.zoomPinchGesture' => '雙指捏合',
			'settings.keybinding.zoomTwoFingerRotateGesture' => '雙指旋轉',
			'settings.gestureControl' => '手勢控制',
			'settings.leftDoubleTapRewind' => '左側雙擊後退',
			'settings.rightDoubleTapFastForward' => '右側雙擊快進',
			'settings.doubleTapPause' => '雙擊暫停',
			'settings.rightVerticalSwipeVolume' => '右側上下滑動調整音量（進入新頁面時生效）',
			'settings.leftVerticalSwipeBrightness' => '左側上下滑動調整亮度（進入新頁面時生效）',
			'settings.longPressFastForward' => '長按快進',
			'settings.enableMouseHoverShowToolbar' => '滑鼠懸停時顯示工具列',
			'settings.enableMouseHoverShowToolbarInfo' => '開啟後，當滑鼠懸停在播放器上移動時會自動顯示工具列，停止移動3秒後自動隱藏',
			'settings.enableHorizontalDragSeek' => '橫向滑動調整進度',
			'settings.enableVideoGestureZoom' => '雙指縮放影片畫面',
			'settings.enableVideoGestureZoomInfo' => '雙指捏合（桌面端為 Ctrl + 滑鼠滾輪）縮放影片畫面，縮放後可拖動移動畫面。',
			'settings.showCenterPlayPauseButton' => '中央播放/暫停按鈕',
			'settings.showCenterPlayPauseButtonDesc' => '顯示播放器中央的大號播放/暫停按鈕。',
			'settings.audioVideoConfig' => '影音配置',
			'settings.expandBuffer' => '擴大緩衝區',
			'settings.expandBufferInfo' => '開啟後預先載入更多影片，網路不穩時較少卡頓，但會佔用更多記憶體',
			'settings.videoSyncMode' => '影片同步模式',
			'settings.videoSyncModeSubtitle' => '影音同步策略',
			'settings.hardwareDecodingMode' => '硬解模式',
			'settings.hardwareDecodingModeSubtitle' => '硬體解碼設定',
			'settings.enableHardwareAcceleration' => '啟用硬體加速',
			'settings.enableHardwareAccelerationInfo' => '開啟硬體加速可以提高解碼效能，但某些裝置可能不相容',
			'settings.videoSyncAudio' => '音訊同步',
			'settings.videoSyncDisplayResample' => '顯示重採樣',
			'settings.videoSyncDisplayResampleVdrop' => '顯示重採樣(丟幀)',
			'settings.videoSyncDisplayResampleDesync' => '顯示重採樣(去同步)',
			'settings.videoSyncDisplayTempo' => '顯示節拍',
			'settings.videoSyncDisplayVdrop' => '顯示丟影片幀',
			'settings.videoSyncDisplayAdrop' => '顯示丟音訊幀',
			'settings.videoSyncDisplayDesync' => '顯示去同步',
			'settings.videoSyncDesync' => '去同步',
			'settings.forumSettings.name' => '論壇',
			'settings.forumSettings.configureYourForumSettings' => '配置您的論壇設定',
			'settings.gallerySettings.gallerySettingsTitle' => '圖庫設定',
			'settings.gallerySettings.gallerySettingsSubtitle' => '設定圖庫檢視器偏好',
			'settings.gallerySettings.defaultViewerQuality' => '預設清晰度',
			'settings.gallerySettings.defaultViewerQualityDesc' => '開啟圖庫檢視器時預設顯示哪一種清晰度。',
			'settings.blockSettings.title' => '內容封鎖',
			'settings.blockSettings.subtitle' => '當影片或圖庫的標題命中關鍵字或正規、帶有被封鎖的標籤，或來自被封鎖的使用者時，自動隱藏。所有比對都在本機完成，不會上傳。',
			'settings.blockSettings.blocked' => '已封鎖',
			'settings.blockSettings.reveal' => '顯示',
			'settings.blockSettings.reblock' => '重新封鎖',
			'settings.blockSettings.why' => '為何被封鎖',
			'settings.blockSettings.manageRules' => '管理封鎖規則',
			'settings.blockSettings.reasonKeyword' => ({required Object value}) => '標題包含「${value}」',
			'settings.blockSettings.reasonRegex' => ({required Object value}) => '標題符合正規「${value}」',
			'settings.blockSettings.reasonUser' => '來自已封鎖的使用者',
			'settings.blockSettings.reasonTag' => ({required Object value}) => '帶有標籤「${value}」',
			'settings.blockSettings.addRule' => '新增規則',
			'settings.blockSettings.editRule' => '編輯規則',
			'settings.blockSettings.deleteRule' => '刪除規則',
			'settings.blockSettings.ruleType' => '規則類型',
			'settings.blockSettings.keyword' => '關鍵字',
			'settings.blockSettings.regex' => '正規',
			'settings.blockSettings.userId' => '使用者',
			'settings.blockSettings.tag' => '標籤',
			'settings.blockSettings.value' => '要比對的內容',
			'settings.blockSettings.caseSensitive' => '區分大小寫',
			'settings.blockSettings.regexHint' => '例如 預告|花絮',
			'settings.blockSettings.valueRequired' => '請輸入要比對的內容',
			'settings.blockSettings.invalidRegex' => '正規表達式格式有誤',
			'settings.blockSettings.noRules' => '還沒有規則，點右下角的 + 新增',
			'settings.blockSettings.blockUser' => '封鎖',
			'settings.blockSettings.unblockUser' => '取消封鎖',
			'settings.blockSettings.blockUserConfirm' => ({required Object name}) => '確定封鎖「${name}」嗎？TA 的影片和圖庫會在清單和搜尋中被隱藏。',
			'settings.blockSettings.userBlocked' => '已封鎖該使用者',
			'settings.blockSettings.userUnblocked' => '已取消封鎖',
			'settings.blockSettings.selectTags' => '選擇標籤',
			'settings.blockSettings.tagRequired' => '請至少選擇一個標籤',
			'settings.blockSettings.blockTag' => '本機封鎖此標籤',
			'settings.blockSettings.unblockTag' => '取消封鎖此標籤',
			'settings.blockSettings.tagBlocked' => '已封鎖該標籤',
			'settings.blockSettings.tagUnblocked' => '已取消封鎖該標籤',
			'settings.blockSettings.exportRules' => '匯出',
			'settings.blockSettings.importRules' => '匯入',
			'settings.blockSettings.importExport' => '匯入 / 匯出',
			'settings.blockSettings.exportSuccess' => '規則已匯出',
			'settings.blockSettings.exportFailed' => '匯出失敗',
			'settings.blockSettings.importSuccess' => ({required Object count}) => '已匯入 ${count} 條規則',
			'settings.blockSettings.importFailed' => '匯入失敗',
			'settings.blockSettings.regexHelp' => '正規說明',
			'settings.blockSettings.regexHelpTitle' => '正規表達式參考',
			'settings.blockSettings.regexHelpIntro' => '正規能比關鍵字更靈活地比對標題。下面是幾個常見寫法：',
			'settings.blockSettings.regexHelpTapHint' => '點擊範例即可直接填入。',
			'settings.blockSettings.regexEx1Pattern' => '預告|花絮|彩蛋',
			'settings.blockSettings.regexEx1Desc' => '用「|」比對其中任一個詞（表示「或」）',
			'settings.blockSettings.regexEx2Pattern' => '^【.*】',
			'settings.blockSettings.regexEx2Desc' => '比對以【…】開頭的標題',
			'settings.blockSettings.regexEx3Pattern' => '合集\$',
			'settings.blockSettings.regexEx3Desc' => '比對以「合集」結尾的標題',
			'settings.blockSettings.regexEx4Pattern' => '第.話',
			'settings.blockSettings.regexEx4Desc' => '「.」代表任一個字，可比對「第1話」「第X話」',
			'settings.blockSettings.regexEx5Pattern' => '\\d{4}',
			'settings.blockSettings.regexEx5Desc' => '「\\d」是數字，{4} 表示連續 4 位，可比對年份等',
			'settings.blockSettings.regexEx1Sample' => '新作預告搶先看',
			'settings.blockSettings.regexEx2Sample' => '【合集】夏日特輯',
			'settings.blockSettings.regexEx3Sample' => '夏日泳裝合集',
			'settings.blockSettings.regexEx4Sample' => '番外 第3話 上線',
			'settings.blockSettings.regexEx5Sample' => '2024 年度精選',
			'settings.blockSettings.regexHelpSampleLabel' => '範例標題',
			'settings.blockSettings.regexHelpMatchedTag' => '會被封鎖',
			'settings.blockSettings.regexHelpNoMatch' => '未命中',
			'settings.blockSettings.regexEx6Pattern' => '[完未]結',
			'settings.blockSettings.regexEx6Desc' => '「[完未]」表示「完」或「未」其中一個字，可比對 完結 / 未結',
			'settings.blockSettings.regexEx6Sample' => '番劇 完結 合集',
			'settings.blockSettings.regexEx7Pattern' => '(預告|宣傳)片',
			'settings.blockSettings.regexEx7Desc' => '小括號 () 把多個詞歸為一組，可比對 預告片 或 宣傳片',
			'settings.blockSettings.regexEx7Sample' => '首部宣傳片公開',
			'settings.blockSettings.regexEx8Pattern' => '預告(片)?',
			'settings.blockSettings.regexEx8Desc' => '(片)? 表示「片」可有可無，可比對 預告 或 預告片',
			'settings.blockSettings.regexEx8Sample' => '新作預告 上線',
			'settings.blockSettings.regexEx9Pattern' => '哈+',
			'settings.blockSettings.regexEx9Desc' => '「+」表示前一個字一個或多個，可比對 哈、哈哈、哈哈哈',
			'settings.blockSettings.regexEx9Sample' => '搞笑 哈哈哈 合集',
			'settings.blockSettings.regexEx10Pattern' => '預告.*版',
			'settings.blockSettings.regexEx10Desc' => '「.*」比對中間任意內容，可比對「預告…版」',
			'settings.blockSettings.regexEx10Sample' => '預告 完整版 公開',
			'settings.chatSettings.name' => '聊天',
			'settings.chatSettings.configureYourChatSettings' => '配置您的聊天設定',
			'settings.hardwareDecodingAuto' => '自動',
			'settings.hardwareDecodingAutoCopy' => '自動複製',
			'settings.hardwareDecodingAutoSafe' => '自動安全',
			'settings.hardwareDecodingNo' => '停用',
			'settings.hardwareDecodingYes' => '強制啟用',
			'settings.cdnDistributionStrategy' => '內容分流策略',
			'settings.cdnDistributionStrategyDesc' => '選擇影片來源伺服器的分流方式，可優化載入速度',
			'settings.cdnDistributionStrategyLabel' => '分流策略',
			'settings.cdnDistributionStrategyNoChange' => '不更動（使用原本的伺服器）',
			'settings.cdnDistributionStrategyAuto' => '自動選擇（最快的伺服器）',
			'settings.cdnDistributionStrategySpecial' => '指定伺服器',
			'settings.cdnSpecialServer' => '指定伺服器',
			'settings.cdnRefreshServerListHint' => '請先點選下方按鈕重新整理伺服器清單',
			'settings.cdnRefreshButton' => '重新整理',
			'settings.cdnFastRingServers' => '快速環伺服器',
			'settings.cdnRefreshServerListTooltip' => '重新整理伺服器清單',
			'settings.cdnSpeedTestButton' => '測速',
			'settings.cdnSpeedTestingButton' => ({required Object count}) => '測速中 (${count})',
			'settings.cdnNoServerDataHint' => '查無伺服器資料，請點選重新整理按鈕',
			'settings.cdnTestingStatus' => '測速中',
			'settings.cdnUnreachableStatus' => '無法連線',
			'settings.cdnNotTestedStatus' => '尚未測速',
			'settings.downloadSettings.downloadSettings' => '下載設定',
			'settings.downloadSettings.enableDownloadNotifications' => '下載通知',
			'settings.downloadSettings.enableDownloadNotificationsDescription' => '單個下載完成或失敗時彈出系統通知',
			'settings.downloadSettings.notificationPermissionDenied' => '通知權限被拒絕。應用內通知仍可用；如需系統通知請在系統設定中開啟。',
			'settings.downloadSettings.storagePermissionStatus' => '儲存權限狀態',
			'settings.downloadSettings.accessPublicDirectoryNeedStoragePermission' => '訪問公共目錄需要儲存權限',
			'settings.downloadSettings.checkingPermissionStatus' => '檢查權限狀態...',
			'settings.downloadSettings.storagePermissionGranted' => '已授權儲存權限',
			'settings.downloadSettings.storagePermissionNotGranted' => '需要儲存權限',
			'settings.downloadSettings.storagePermissionGrantSuccess' => '儲存權限授權成功',
			'settings.downloadSettings.storagePermissionGrantFailedButSomeFeaturesMayBeLimited' => '儲存權限授權失敗，部分功能可能受限',
			'settings.downloadSettings.storagePermissionRationale' => '為了把檔案下載到你選擇的位置，應用程式需要儲存權限。\n\nAndroid 11 以上需要授予「所有檔案存取權」才能寫入公共目錄；未授予時，檔案會儲存到應用程式專用目錄。',
			'settings.downloadSettings.storagePermissionRationaleLegacy' => '為了把檔案下載到你選擇的位置，應用程式需要儲存權限。\n\n未授予時，檔案會儲存到應用程式專用目錄。',
			'settings.downloadSettings.grantStoragePermission' => '授權儲存權限',
			'settings.downloadSettings.customDownloadPath' => '自訂下載位置',
			'settings.downloadSettings.customDownloadPathDescription' => '啟用後可以為下載的檔案選擇自訂儲存位置',
			'settings.downloadSettings.customDownloadPathTip' => '💡 提示：選擇公共目錄（如下載資料夾）需要授予儲存權限，建議優先使用推薦路徑',
			'settings.downloadSettings.androidWarning' => 'Android提示：避免選擇公共目錄（如下載資料夾），建議使用應用程式專用目錄以確儲存取權限。',
			'settings.downloadSettings.publicDirectoryPermissionTip' => '⚠️ 注意：您選擇的是公共目錄，需要儲存權限才能正常下載檔案',
			'settings.downloadSettings.permissionRequiredForPublicDirectory' => '選擇公共目錄需要儲存權限',
			'settings.downloadSettings.currentDownloadPath' => '目前下載路徑',
			'settings.downloadSettings.actualDownloadPath' => '實際下載路徑',
			'settings.downloadSettings.defaultAppDirectory' => '預設應用程式目錄',
			'settings.downloadSettings.permissionGranted' => '已授權',
			'settings.downloadSettings.permissionRequired' => '需要權限',
			'settings.downloadSettings.enableCustomDownloadPath' => '啟用自訂下載路徑',
			'settings.downloadSettings.disableCustomDownloadPath' => '關閉時使用應用程式預設路徑',
			'settings.downloadSettings.customDownloadPathLabel' => '自訂下載路徑',
			'settings.downloadSettings.selectDownloadFolder' => '選擇下載資料夾',
			'settings.downloadSettings.recommendedPath' => '推薦路徑',
			'settings.downloadSettings.selectFolder' => '選擇資料夾',
			'settings.downloadSettings.filenameTemplate' => '檔案命名範本',
			'settings.downloadSettings.filenameTemplateDescription' => '自訂下載檔案的命名規則，支援變數取代',
			'settings.downloadSettings.videoFilenameTemplate' => '影片檔案命名範本',
			'settings.downloadSettings.galleryFolderTemplate' => '圖庫資料夾範本',
			'settings.downloadSettings.imageFilenameTemplate' => '單張圖片命名範本',
			'settings.downloadSettings.resetToDefault' => '重設為預設值',
			'settings.downloadSettings.supportedVariables' => '支援的變數',
			'settings.downloadSettings.supportedVariablesDescription' => '在檔案命名範本中可以使用以下變數：',
			'settings.downloadSettings.copyVariable' => '複製變數',
			'settings.downloadSettings.variableCopied' => '變數已複製',
			'settings.downloadSettings.warningPublicDirectory' => '警告：選擇的是公共目錄，可能無法存取。建議選擇應用程式專用目錄。',
			'settings.downloadSettings.downloadPathUpdated' => '下載路徑已更新',
			'settings.downloadSettings.selectPathFailed' => '選擇路徑失敗',
			'settings.downloadSettings.pickerAlreadyActive' => '目錄選擇器已在執行',
			'settings.downloadSettings.unsupportedStorageVolume' => '不支援的儲存位置，請選擇裝置儲存空間或 SD 卡中的目錄',
			'settings.downloadSettings.recommendedPathSet' => '已設定為推薦路徑',
			'settings.downloadSettings.setRecommendedPathFailed' => '設定推薦路徑失敗',
			'settings.downloadSettings.templateResetToDefault' => '已重設為預設範本',
			'settings.downloadSettings.functionalTest' => '功能測試',
			'settings.downloadSettings.testInProgress' => '測試中...',
			'settings.downloadSettings.runTest' => '執行測試',
			'settings.downloadSettings.testDownloadPathAndPermissions' => '測試下載路徑和權限配置是否正常運作',
			'settings.downloadSettings.testResults' => '測試結果',
			'settings.downloadSettings.testCompleted' => '測試完成',
			'settings.downloadSettings.testMultisegmentDomain' => '值域檢查（多段 / 超段 / 逃逸形狀）',
			'settings.downloadSettings.testMultisegmentPaths' => '多段結構渲染（issue #126）',
			'settings.downloadSettings.testPassed' => '項透過',
			'settings.downloadSettings.testFailed' => '測試失敗',
			'settings.downloadSettings.testStoragePermissionCheck' => '儲存權限檢查',
			'settings.downloadSettings.testStoragePermissionGranted' => '已獲得儲存權限',
			'settings.downloadSettings.testStoragePermissionMissing' => '缺少儲存權限，部分功能可能受限',
			'settings.downloadSettings.testPermissionCheckFailed' => '權限檢查失敗',
			'settings.downloadSettings.testDownloadPathValidation' => '下載路徑驗證',
			'settings.downloadSettings.testPathValidationFailed' => '路徑驗證失敗',
			'settings.downloadSettings.testFilenameTemplateValidation' => '檔案命名範本驗證',
			'settings.downloadSettings.testAllTemplatesValid' => '所有範本都有效',
			'settings.downloadSettings.testSomeTemplatesInvalid' => '部分範本包含無效字元',
			'settings.downloadSettings.testTemplateValidationFailed' => '範本驗證失敗',
			'settings.downloadSettings.testDirectoryOperationTest' => '目錄操作測試',
			'settings.downloadSettings.testDirectoryOperationNormal' => '目錄建立和檔案寫入正常',
			'settings.downloadSettings.testDirectoryOperationFailed' => '目錄操作失敗',
			'settings.downloadSettings.testVideoTemplate' => '影片模板',
			'settings.downloadSettings.testGalleryTemplate' => '圖庫模板',
			'settings.downloadSettings.testImageTemplate' => '圖片模板',
			'settings.downloadSettings.testValid' => '有效',
			'settings.downloadSettings.testInvalid' => '無效',
			'settings.downloadSettings.testSuccess' => '成功',
			'settings.downloadSettings.testCorrect' => '正確',
			'settings.downloadSettings.testError' => '錯誤',
			'settings.downloadSettings.testPath' => '測試路徑',
			'settings.downloadSettings.testBasePath' => '基礎路徑',
			'settings.downloadSettings.testDirectoryCreation' => '目錄建立',
			'settings.downloadSettings.testFileWriting' => '檔案寫入',
			'settings.downloadSettings.testFileContent' => '檔案內容',
			'settings.downloadSettings.checkingPathStatus' => '檢查路徑狀態...',
			'settings.downloadSettings.unableToGetPathStatus' => '無法獲取路徑狀態',
			'settings.downloadSettings.actualPathDifferentFromSelected' => '注意：實際使用路徑與選擇路徑不同',
			'settings.downloadSettings.grantPermission' => '授權權限',
			'settings.downloadSettings.fixIssue' => '修復問題',
			'settings.downloadSettings.issueFixed' => '問題已修復',
			'settings.downloadSettings.fixFailed' => '修復失敗，請手動處理',
			'settings.downloadSettings.lackStoragePermission' => '缺少儲存權限',
			'settings.downloadSettings.cannotAccessPublicDirectory' => '無法訪問公共目錄，需要「所有檔案存取權限」',
			'settings.downloadSettings.cannotCreateDirectory' => '無法建立目錄',
			'settings.downloadSettings.directoryNotWritable' => '目錄不可寫入',
			'settings.downloadSettings.insufficientSpace' => '可用空間不足',
			'settings.downloadSettings.pathValid' => '路徑有效',
			'settings.downloadSettings.validationFailed' => '驗證失敗',
			'settings.downloadSettings.usingDefaultAppDirectory' => '使用預設應用程式目錄',
			'settings.downloadSettings.appPrivateDirectory' => '應用程式專用目錄',
			'settings.downloadSettings.appPrivateDirectoryDesc' => '安全可靠，無需額外權限',
			'settings.downloadSettings.downloadDirectory' => '下載目錄',
			'settings.downloadSettings.downloadDirectoryDesc' => '系統預設下載位置，便於管理',
			'settings.downloadSettings.moviesDirectory' => '影片目錄',
			'settings.downloadSettings.moviesDirectoryDesc' => '系統影片目錄，媒體應用程式可識別',
			'settings.downloadSettings.documentsDirectory' => '文件目錄',
			'settings.downloadSettings.documentsDirectoryDesc' => 'iOS應用程式文件目錄',
			'settings.downloadSettings.requiresStoragePermission' => '需要儲存權限才能存取',
			'settings.downloadSettings.recommendedPaths' => '推薦路徑',
			'settings.downloadSettings.externalAppPrivateDirectory' => '外部應用程式專用目錄',
			'settings.downloadSettings.externalAppPrivateDirectoryDesc' => '外部儲存應用程式專用目錄，使用者可存取，空間較大',
			'settings.downloadSettings.internalAppPrivateDirectory' => '內部應用程式專用目錄',
			'settings.downloadSettings.internalAppPrivateDirectoryDesc' => '應用程式內部儲存，無需權限，空間較小',
			'settings.downloadSettings.appDocumentsDirectory' => '應用程式文件目錄',
			'settings.downloadSettings.appDocumentsDirectoryDesc' => '應用程式專用文件目錄，安全可靠',
			'settings.downloadSettings.downloadsFolder' => '下載資料夾',
			'settings.downloadSettings.downloadsFolderDesc' => '系統預設下載目錄',
			'settings.downloadSettings.selectRecommendedDownloadLocation' => '選擇一個推薦的下載位置',
			'settings.downloadSettings.noRecommendedPaths' => '暫無推薦路徑',
			'settings.downloadSettings.recommended' => '推薦',
			'settings.downloadSettings.requiresPermission' => '需要權限',
			'settings.downloadSettings.authorizeAndSelect' => '授權並選擇',
			'settings.downloadSettings.select' => '選擇',
			'settings.downloadSettings.permissionAuthorizationFailed' => '權限授權失敗，無法選擇此路徑',
			'settings.downloadSettings.pathValidationFailed' => '路徑驗證失敗',
			'settings.downloadSettings.downloadPathSetTo' => '下載路徑已設定為',
			'settings.downloadSettings.setPathFailed' => '設定路徑失敗',
			'settings.downloadSettings.variableTitle' => '標題',
			'settings.downloadSettings.variableTitletext' => '純文字標題（過濾特殊符號，適用於外置儲存）',
			'settings.downloadSettings.variableAuthorcache' => '作者首見名（作者改名不漂移）',
			'settings.downloadSettings.variableAuthor' => '作者名稱',
			'settings.downloadSettings.variableUsername' => '作者使用者名稱',
			'settings.downloadSettings.variableQuality' => '影片品質',
			'settings.downloadSettings.variableFilename' => '原始檔案名稱',
			'settings.downloadSettings.variableId' => '內容ID',
			'settings.downloadSettings.variableCount' => '圖庫圖片數量',
			'settings.downloadSettings.variableDate' => '目前日期 (YYYY-MM-DD)',
			'settings.downloadSettings.variableTime' => '目前時間 (HH-MM-SS)',
			'settings.downloadSettings.variableDatetime' => '目前日期時間 (YYYY-MM-DD_HH-MM-SS)',
			'settings.downloadSettings.downloadSettingsTitle' => '下載設定',
			'settings.downloadSettings.downloadSettingsSubtitle' => '設定下載路徑和檔案命名規則',
			'settings.downloadSettings.suchAsTitleQuality' => '例如: %title_%quality',
			'settings.downloadSettings.suchAsTitleId' => '例如: %title_%id',
			'settings.downloadSettings.suchAsTitleFilename' => '例如: %title_%filename',
			'settings.downloadSettings.structureSection' => '儲存結構與命名',
			'settings.downloadSettings.structureSectionDescription' => '下載的檔案會依照下方所選方式自動歸入子資料夾。只影響之後的新下載，已下載的不會動。',
			'settings.downloadSettings.structureNoticeTitle' => '新功能：可按作者自動歸檔',
			'settings.downloadSettings.structureNoticeBody' => '在下方選擇即可 · 只影響新下載的檔案，已下載的不會動。',
			'settings.downloadSettings.presetFlat' => '平鋪',
			'settings.downloadSettings.presetFlatDesc' => '全部檔案直接放在下載根目錄',
			'settings.downloadSettings.presetAuthor' => '按作者',
			'settings.downloadSettings.presetAuthorBadge' => '推薦',
			'settings.downloadSettings.presetAuthorDesc' => '每位作者一個資料夾 · 改名不漂移',
			'settings.downloadSettings.presetDate' => '按日期',
			'settings.downloadSettings.presetDateDesc' => '按下載日期歸檔',
			'settings.downloadSettings.presetCustomActive' => '目前生效',
			'settings.downloadSettings.structurePreviewLabel' => '效果預覽',
			'settings.downloadSettings.structurePreviewNote' => '彩色段＝組織層級，隨所選方式即時變化。',
			'settings.downloadSettings.pathTooLongWarning' => '相對路徑超過 200 字元，部分裝置可能無法儲存',
			'settings.downloadSettings.pathTemplateEditorEntry' => '自訂路徑範本',
			'settings.downloadSettings.pathTemplateEditorEntryDesc' => '自己決定資料夾怎麼分',
			'settings.downloadSettings.pathTemplateEditor.title' => '路徑範本',
			'settings.downloadSettings.pathTemplateEditor.subtitle' => '給下載的檔案自動分資料夾',
			'settings.downloadSettings.pathTemplateEditor.tabVideo' => '影片',
			'settings.downloadSettings.pathTemplateEditor.tabGallery' => '圖庫',
			'settings.downloadSettings.pathTemplateEditor.tabImage' => '單張圖片',
			'settings.downloadSettings.pathTemplateEditor.previewLabel' => '預覽 · 清洗後的真實落盤結果',
			'settings.downloadSettings.pathTemplateEditor.galleryPreviewLabel' => '預覽 · 圖庫範本＝資料夾名（內部圖片按 ID 命名）',
			'settings.downloadSettings.pathTemplateEditor.addFolder' => '新增一層資料夾',
			'settings.downloadSettings.pathTemplateEditor.folderCapReached' => '已達資料夾層數上限',
			'settings.downloadSettings.pathTemplateEditor.folderSegmentHint' => '%authorcache、變數或固定文字',
			'settings.downloadSettings.pathTemplateEditor.fileSegmentHint' => '如 %title_%quality',
			'settings.downloadSettings.pathTemplateEditor.videoCapNote' => ({required Object max}) => '副檔名（.mp4）會自動加上 · 段內輸入 / 自動拆為兩層 · 最多 ${max} 層資料夾',
			'settings.downloadSettings.pathTemplateEditor.imageCapNote' => ({required Object max}) => '原副檔名會自動加上 · 段內輸入 / 自動拆為兩層 · 最多 ${max} 層資料夾',
			'settings.downloadSettings.pathTemplateEditor.galleryCapNote' => ({required Object max}) => '圖庫範本全部為資料夾段，最多 ${max} 層 · 內部圖片沿用 圖片ID.副檔名',
			'settings.downloadSettings.pathTemplateEditor.trayHint' => '點按插入到目前焦點段 · 長按查看說明',
			'settings.downloadSettings.pathTemplateEditor.emptySegment' => '空段',
			'settings.downloadSettings.pathTemplateEditor.emptySegmentSaveBlocked' => '無法儲存：存在空段，請刪除或填入內容',
			'settings.downloadSettings.pathTemplateEditor.tooManySegmentsSaveBlocked' => '無法儲存：路徑段數超過上限（最多 4 段），請合併或刪減',
			'settings.downloadSettings.pathTemplateEditor.templateInvalidSaveBlocked' => '無法儲存：範本含非法字元或格式無效',
			'settings.downloadSettings.pathTemplateEditor.variableInserted' => '變數已插入',
			'settings.downloadSettings.pathTemplateEditor.savedToast' => '已儲存 · 只影響之後的新下載',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryContent' => '內容',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryAuthor' => '作者',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryTime' => '時間',
			'settings.downloadSettings.pathTemplateEditor.chipTitletext' => '純文字標題',
			'settings.downloadSettings.pathTemplateEditor.chipAuthorcache' => '作者名·固定',
			'settings.downloadSettings.pathTemplateEditor.chipDate' => '日期',
			'settings.downloadSettings.pathTemplateEditor.chipTime' => '時間',
			'settings.downloadSettings.pathTemplateEditor.chipDatetime' => '日期時間',
			'settings.downloadSettings.pathTemplateEditor.chipCount' => '序號',
			'favoriteTags.title' => '收藏標籤',
			'favoriteTags.emptyIwara' => '還沒有收藏的 Iwara 標籤',
			'favoriteTags.emptyOreno3d' => '還沒有收藏',
			'favoriteTags.addIwaraTag' => '新增 Iwara 標籤',
			'favoriteTags.quickPickHint' => '收藏的項目會出現在搜尋的快速選擇中。',
			'favoriteTags.pickerTitle' => '選擇 Oreno3D',
			'favoriteTags.searchHint' => '按名稱或原文搜尋',
			'favoriteTags.worksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 作品', other: '${n} 作品', ), 
			'favoriteTags.browseEntry' => '瀏覽 原作 / 角色 / 標籤',
			'favoriteTags.favoritesSection' => '收藏',
			'favoriteTags.addFavorite' => '新增',
			'favoriteTags.iwaraTitle' => '收藏的 Iwara 標籤',
			'favoriteTags.oreno3dTitle' => '收藏的 Oreno3d 標籤',
			'favoriteTags.changeTag' => '更換標籤',
			'favoriteTags.switchToText' => '文字搜尋',
			'oreno3d.name' => 'Oreno3D',
			'oreno3d.tags' => '標籤',
			'oreno3d.characters' => '角色',
			'oreno3d.origin' => '原作',
			'oreno3d.thirdPartyTagsExplanation' => '此處顯示的**標籤**、**角色**和**原作**資訊來自第三方站點 **Oreno3D**，僅供參考。\n\n由於此資訊來源只有日文，目前缺乏國際化適配。\n\n如果你有興趣參與國際化建設，歡迎訪問相關倉庫貢獻你的力量！',
			'oreno3d.sortTypes.hot' => '熱門',
			'oreno3d.sortTypes.favorites' => '高評價',
			'oreno3d.sortTypes.latest' => '最新',
			'oreno3d.sortTypes.popularity' => '人氣',
			'oreno3d.errors.requestFailed' => '請求失敗，狀態碼',
			'oreno3d.errors.connectionTimeout' => '連接超時，請檢查網路連接',
			'oreno3d.errors.sendTimeout' => '發送請求超時',
			'oreno3d.errors.receiveTimeout' => '接收響應超時',
			'oreno3d.errors.badCertificate' => '證書驗證失敗',
			'oreno3d.errors.resourceNotFound' => '請求的資源不存在',
			'oreno3d.errors.accessDenied' => '訪問被拒絕，可能需要驗證或權限',
			'oreno3d.errors.serverError' => '伺服器內部錯誤',
			'oreno3d.errors.serviceUnavailable' => '服務暫時不可用',
			'oreno3d.errors.requestCancelled' => '請求已取消',
			'oreno3d.errors.connectionError' => '網路連接錯誤，請檢查網路設定',
			'oreno3d.errors.networkRequestFailed' => '網路請求失敗',
			'oreno3d.errors.searchVideoError' => '搜尋影片時發生未知錯誤',
			'oreno3d.errors.getPopularVideoError' => '獲取熱門影片時發生未知錯誤',
			'oreno3d.errors.getVideoDetailError' => '獲取影片詳情時發生未知錯誤',
			'oreno3d.errors.parseVideoDetailError' => '獲取並解析影片詳情時發生未知錯誤',
			'oreno3d.errors.downloadFileError' => '下載文件時發生未知錯誤',
			'oreno3d.loading.gettingVideoInfo' => '正在獲取影片資訊...',
			'oreno3d.loading.cancel' => '取消',
			'oreno3d.messages.videoNotFoundOrDeleted' => '影片不存在或已被刪除',
			'oreno3d.messages.unableToGetVideoPlayLink' => '無法獲取影片播放連結',
			'oreno3d.messages.getVideoDetailFailed' => '獲取影片詳情失敗',
			'firstTimeSetup.welcome.title' => '歡迎使用',
			'firstTimeSetup.welcome.subtitle' => '讓我們開始您的個人化設定之旅',
			'firstTimeSetup.welcome.description' => '只需幾步，即可為您量身打造最佳使用體驗',
			'firstTimeSetup.basic.title' => '基礎設定',
			'firstTimeSetup.basic.subtitle' => '個人化您的使用體驗',
			'firstTimeSetup.basic.description' => '選擇適合您的功能偏好',
			'firstTimeSetup.network.title' => '網路設定',
			'firstTimeSetup.network.subtitle' => '配置網路連線選項',
			'firstTimeSetup.network.description' => '根據您的網路環境進行相應配置',
			'firstTimeSetup.network.tip' => '設定成功後需重啟應用才會生效',
			'firstTimeSetup.theme.title' => '主題設定',
			'firstTimeSetup.theme.subtitle' => '選擇您喜歡的介面主題',
			'firstTimeSetup.theme.description' => '個人化您的視覺體驗',
			'firstTimeSetup.player.title' => '播放器設定',
			'firstTimeSetup.player.subtitle' => '配置播放控制偏好',
			'firstTimeSetup.player.description' => '您可以在此快速設定常用的播放體驗',
			'firstTimeSetup.spatial.title' => '空間播放',
			'firstTimeSetup.spatial.subtitle' => '頭戴裝置上的播放與瀏覽',
			'firstTimeSetup.spatial.description' => '在頭戴裝置上，影片與圖庫都會放到空間中呈現，而不是畫在這塊懸浮面板上',
			'firstTimeSetup.completion.title' => '完成設定',
			'firstTimeSetup.completion.subtitle' => '即將開始您的精彩旅程',
			'firstTimeSetup.completion.description' => '請閱讀並同意相關協議',
			'firstTimeSetup.completion.agreementTitle' => '使用者協議與社群規則',
			'firstTimeSetup.completion.agreementDesc' => '在使用本應用前，請您仔細閱讀並同意我們的使用者協議與社群規則。這些條款有助於維護良好的使用環境。',
			'firstTimeSetup.completion.checkboxTitle' => '我已閱讀並同意使用者協議與社群規則',
			'firstTimeSetup.completion.checkboxSubtitle' => '不同意將無法使用本應用',
			'firstTimeSetup.common.settingsChangeableTip' => '這些設定可在應用設定中隨時修改',
			'firstTimeSetup.common.previousStep' => '上一步',
			'firstTimeSetup.common.nextStep' => '下一步',
			'firstTimeSetup.common.finishSetup' => '完成設定',
			'firstTimeSetup.common.agreeAgreementSnackbar' => '請先同意使用者協議與社群規則',
			'proxyHelper.systemProxyDetected' => '檢測到系統代理',
			'proxyHelper.copied' => '已複製',
			'proxyHelper.copy' => '複製',
			'signIn.pleaseLoginFirst' => '請先登入',
			'signIn.alreadySignedInToday' => '您今天已經簽到過了！',
			'signIn.youDidNotStickToTheSignIn' => '您未能持續簽到。',
			'signIn.signInSuccess' => '簽到成功！',
			'signIn.signInFailed' => '簽到失敗，請稍後再試',
			'signIn.consecutiveSignIns' => '連續簽到天數',
			'signIn.failureReason' => '未能持續簽到的原因',
			'signIn.selectDateRange' => '選擇日期範圍',
			'signIn.startDate' => '開始日期',
			'signIn.endDate' => '結束日期',
			'signIn.invalidDate' => '日期格式錯誤',
			'signIn.invalidDateRange' => '日期範圍無效',
			'signIn.errorFormatText' => '日期格式錯誤',
			'signIn.errorInvalidText' => '日期範圍無效',
			'signIn.errorInvalidRangeText' => '日期範圍無效',
			'signIn.dateRangeCantBeMoreThanOneYear' => '日期範圍不能超過1年',
			'signIn.signIn' => '簽到',
			'signIn.signInRecord' => '簽到紀錄',
			'signIn.totalSignIns' => '總簽到次數',
			'signIn.pleaseSelectSignInStatus' => '請選擇簽到狀態',
			'subscriptions.pleaseLoginFirstToViewYourSubscriptions' => '請登入以查看您的訂閱內容。',
			'subscriptions.selectUser' => '選擇使用者',
			'subscriptions.noSubscribedUsers' => '尚無已訂閱使用者',
			'subscriptions.showAllSubscribedUsersContent' => '顯示所有已訂閱使用者的內容',
			'videoDetail.pipMode' => '畫中畫模式',
			'videoDetail.pipUnsupported' => '裝置不支援畫中畫',
			'videoDetail.pipEnterFailed' => '進入畫中畫失敗',
			'videoDetail.pipEnterOnLeaveHint' => '系統暫時沒讓小窗彈出，回到桌面即可進入小窗',
			'videoDetail.resumeFromLastPosition' => ({required Object position}) => '從上次播放位置繼續播放: ${position}',
			'videoDetail.resumedFromHistoryTip' => ({required Object position}) => '已從 ${position} 繼續播放',
			'videoDetail.restartFromBeginning' => '從頭播放',
			'videoDetail.dismissResumeTip' => '知道了',
			'videoDetail.localInfo.videoInfo' => '影片資訊',
			'videoDetail.localInfo.currentQuality' => '目前清晰度',
			'videoDetail.localInfo.duration' => '時長',
			'videoDetail.localInfo.resolution' => '解析度',
			'videoDetail.localInfo.frameRate' => '影格率',
			'videoDetail.localInfo.frameRateValue' => ({required Object fps}) => '${fps} 幀/秒',
			'videoDetail.localInfo.frameRateInterpolated' => ({required Object fps, required Object from}) => '${fps} 幀/秒（補幀版，原片 ${from} 幀/秒）',
			'videoDetail.localInfo.frameRateHasInterpolated' => ({required Object fps, required Object to}) => '${fps} 幀/秒（原片，已有 ${to} 幀/秒補幀版）',
			'videoDetail.localInfo.fileInfo' => '檔案資訊',
			'videoDetail.localInfo.fileName' => '檔案名稱',
			'videoDetail.localInfo.fileSize' => '檔案大小',
			'videoDetail.localInfo.filePath' => '檔案路徑',
			'videoDetail.localInfo.copyPath' => '複製路徑',
			'videoDetail.localInfo.openFolder' => '開啟資料夾',
			'videoDetail.localInfo.pathCopiedToClipboard' => '路徑已複製到剪貼簿',
			'videoDetail.localInfo.openFolderFailed' => '開啟資料夾失敗',
			'videoDetail.videoIdIsEmpty' => '影片ID為空',
			'videoDetail.videoInfoIsEmpty' => '影片資訊為空',
			'videoDetail.thisIsAPrivateVideo' => '這是私密影片',
			'videoDetail.getVideoInfoFailed' => '取得影片資訊失敗，請稍後再試',
			'videoDetail.noVideoSourceFound' => '未找到對應的影片來源',
			'videoDetail.sourceFileMissingOnServer' => '影片檔案在 Iwara 伺服器上不存在（HTTP 404），網頁端同樣無法播放。可能是伺服器故障，請稍後再試。',
			'videoDetail.qualityFileMissingOnServer' => ({required Object quality}) => '「${quality}」這一檔的影片檔案在伺服器上不存在（HTTP 404），可以在畫質選單裡換一檔。',
			'videoDetail.playbackRetryExhausted' => '影片連續多次無法開啟，已停止自動重試。可以稍後點重試。',
			'videoDetail.tagCopiedToClipboard' => ({required Object tagId}) => '標籤 "${tagId}" 已複製到剪貼簿',
			'videoDetail.errorLoadingVideo' => '載入影片時出錯',
			'videoDetail.play' => '播放',
			'videoDetail.pause' => '暫停',
			'videoDetail.exitAppFullscreen' => '退出應用全螢幕',
			'videoDetail.enterAppFullscreen' => '應用全螢幕',
			'videoDetail.exitSystemFullscreen' => '退出系統全螢幕',
			'videoDetail.enterSystemFullscreen' => '系統全螢幕',
			'videoDetail.seekTo' => '跳轉到指定時間',
			'videoDetail.switchResolution' => '切換解析度',
			'videoDetail.switchPlaybackSpeed' => '切換播放倍速',
			'videoDetail.rewindSeconds' => ({required Object num}) => '快退 ${num} 秒',
			'videoDetail.fastForwardSeconds' => ({required Object num}) => '快進 ${num} 秒',
			'videoDetail.playbackSpeedIng' => ({required Object rate}) => '正在以 ${rate} 倍速播放',
			'videoDetail.brightness' => '亮度',
			'videoDetail.brightnessLowest' => '亮度已最低',
			'videoDetail.volume' => '音量',
			'videoDetail.volumeMuted' => '音量已靜音',
			'videoDetail.restoreDefaultZoom' => '還原',
			'videoDetail.gestureGuide.sampleVideo' => '範例影片',
			'videoDetail.gestureGuide.title' => '手勢與互動指引',
			'videoDetail.gestureGuide.viewGuide' => '檢視手勢與互動指引',
			'videoDetail.gestureGuide.firstTimeIntro' => '花幾秒了解播放器手勢，之後可隨時在播放器設定裡再次檢視。',
			'videoDetail.gestureGuide.startWatching' => '知道了，開始觀看',
			'videoDetail.gestureGuide.basicTitle' => '基礎操作',
			_ => null,
		} ?? switch (path) {
			'videoDetail.gestureGuide.zoomTitle' => '縮放 / 旋轉 / 平移',
			'videoDetail.gestureGuide.restoreTip' => '點擊右下角「還原」按鈕可復位縮放、旋轉與位置。',
			'videoDetail.gestureGuide.mTap' => '單擊：顯示 / 隱藏控制列',
			'videoDetail.gestureGuide.mDoubleTap' => '雙擊：左側後退 / 中央暫停 / 右側快進',
			'videoDetail.gestureGuide.mHorizontalDrag' => '橫向滑動：調整進度',
			'videoDetail.gestureGuide.mVerticalDrag' => '垂直滑動：左側亮度 / 右側音量',
			'videoDetail.gestureGuide.mLongPress' => '長按：臨時倍速播放',
			'videoDetail.gestureGuide.mPinch' => '雙指捏合：縮放畫面',
			'videoDetail.gestureGuide.mRotate' => '雙指旋轉：旋轉畫面',
			'videoDetail.gestureGuide.dTap' => '單擊：顯示 / 隱藏控制列',
			'videoDetail.gestureGuide.dDoubleTap' => '雙擊：左側後退 / 中央暫停 / 右側快進',
			'videoDetail.gestureGuide.dKeys' => '快退 / 快進鍵：單擊瞬間跳轉，長按進入倍速播放；調速鍵：常速播放時逐檔調整倍速；空白鍵：播放 / 暫停',
			'videoDetail.gestureGuide.dTrackpadPinch' => '觸控板捏合：縮放畫面',
			'videoDetail.gestureGuide.dTrackpadRotate' => '觸控板旋轉：旋轉畫面',
			'videoDetail.gestureGuide.dCtrlWheel' => 'Ctrl + 滾輪：以游標為中心縮放',
			'videoDetail.gestureGuide.dShiftWheel' => 'Shift + 滾輪：以游標為中心旋轉',
			'videoDetail.gestureGuide.quest.title' => '熟悉你的 Quest 操作',
			'videoDetail.gestureGuide.quest.intro' => '看看控制器上的哪個鍵會做什麼，再回到你的空間裡試一試。',
			'videoDetail.gestureGuide.quest.videoTab' => '空間影片',
			'videoDetail.gestureGuide.quest.galleryTab' => '空間圖庫',
			'videoDetail.gestureGuide.quest.scopeNote' => '適用於 Quest 空間中的幕布與視窗。可隨時從播放器設定重新開啟。',
			'videoDetail.gestureGuide.quest.catalog' => '選擇一個操作',
			'videoDetail.gestureGuide.quest.lessonCount' => ({required Object current, required Object total}) => '${current} / ${total}',
			'videoDetail.gestureGuide.quest.previous' => '上一個',
			'videoDetail.gestureGuide.quest.next' => '下一個操作',
			'videoDetail.gestureGuide.quest.replay' => '重播示範',
			'videoDetail.gestureGuide.quest.pauseDemo' => '暫停示範',
			'videoDetail.gestureGuide.quest.resumeDemo' => '繼續示範',
			'videoDetail.gestureGuide.quest.looping' => '操作示範',
			'videoDetail.gestureGuide.quest.still' => '靜態示意',
			'videoDetail.gestureGuide.quest.done' => '知道了，繼續',
			'videoDetail.gestureGuide.quest.leftController' => '左手',
			'videoDetail.gestureGuide.quest.rightController' => '右手',
			'videoDetail.gestureGuide.quest.trigger' => '食指扳機',
			'videoDetail.gestureGuide.quest.grip' => '側握鍵',
			'videoDetail.gestureGuide.quest.bothGrips' => '雙手側握鍵',
			'videoDetail.gestureGuide.quest.stick' => '搖桿',
			'videoDetail.gestureGuide.quest.handTracking' => '手勢追蹤',
			'videoDetail.gestureGuide.quest.ready' => '準備',
			'videoDetail.gestureGuide.quest.press' => '按下',
			'videoDetail.gestureGuide.quest.hold' => '保持',
			'videoDetail.gestureGuide.quest.release' => '放開',
			'videoDetail.gestureGuide.quest.result' => '查看效果',
			'videoDetail.gestureGuide.quest.pinch' => '捏合',
			'videoDetail.gestureGuide.quest.selectTitle' => '用射線點選',
			'videoDetail.gestureGuide.quest.selectBody' => '將射線對準按鈕，輕扣並放開食指扳機即可選擇。控制面板上的播放、設定和滑桿都可以這樣操作。',
			'videoDetail.gestureGuide.quest.selectHint' => '食指扳機在圓盤背面；控制器內側的側握鍵用於抓取視窗。',
			'videoDetail.gestureGuide.quest.panelTitle' => '喚出或收起面板',
			'videoDetail.gestureGuide.quest.panelBody' => '將射線移到控制面板外，輕扣並放開食指扳機，切換面板的顯示狀態。用手時，在面板外輕捏一下也可以。',
			'videoDetail.gestureGuide.quest.panelHint' => '短按後放開即可。按住拖動是在操作畫面或視窗，不會切換面板。',
			'videoDetail.gestureGuide.quest.playTitle' => '播放與暫停',
			'videoDetail.gestureGuide.quest.playBody' => '射線離開控制面板後，按右手 A 或左手 X，切換影片播放與暫停。也可以直接點控制面板上的播放按鈕。',
			'videoDetail.gestureGuide.quest.playHint' => '這是預設快捷鍵，可在空間播放器設定中關閉。射線停在面板上時，按鍵優先操作面板。',
			'videoDetail.gestureGuide.quest.seekTitle' => '用搖桿調整進度',
			'videoDetail.gestureGuide.quest.seekBody' => '任一搖桿向左或向右輕撥一次，後退或快進 5 秒。持續推住會逐漸加速，預覽目標時間，放開搖桿後才跳轉。',
			'videoDetail.gestureGuide.quest.seekHint' => '操作這隻搖桿時，讓它的射線離開控制面板；指向面板時搖桿會捲動面板。',
			'videoDetail.gestureGuide.quest.browseTitle' => '用搖桿翻閱圖庫',
			'videoDetail.gestureGuide.quest.browseBody' => '任一搖桿向左或向右撥動，查看上一項或下一項，按住可連續翻閱。也可以用射線點選膠片列中的縮圖。',
			'videoDetail.gestureGuide.quest.browseHint' => '圖庫中的影片也按「項」翻閱。射線指向控制面板時，搖桿用於捲動面板。',
			'videoDetail.gestureGuide.quest.swipeTitle' => '按住畫面，橫拖翻頁',
			'videoDetail.gestureGuide.quest.swipeBody' => '對準大圖，按住食指扳機向左拖動，出現翻頁提示後放開，進入下一項；向右拖則返回上一項。捏合拖動也可以。',
			'videoDetail.gestureGuide.quest.swipeHint' => '圖片在 1× 時才能橫拖翻頁，圖庫裡的影片也支援。拖動時舞台保持原位，放開才換圖。',
			'videoDetail.gestureGuide.quest.zoomTitle' => '放大圖片細節',
			'videoDetail.gestureGuide.quest.zoomBody' => '對準圖片中想看的位置，按住食指扳機，再向上推搖桿放大，向下推縮小。縮放以射線按下的位置為中心。',
			'videoDetail.gestureGuide.quest.zoomHint' => '只放大圖片內容，視窗大小不變。未按住圖片時，搖桿上下調整的是觀看距離。',
			'videoDetail.gestureGuide.quest.panTitle' => '移動細節與還原',
			'videoDetail.gestureGuide.quest.panBody' => '圖片放大後，按住食指扳機拖動可查看其他部分。連按兩下圖片可在 2.5× 放大和還原之間切換，手勢追蹤下也可快速捏合兩次。',
			'videoDetail.gestureGuide.quest.panHint' => '放大狀態下，拖動用於平移；還原到 1× 後，橫拖才會翻頁。',
			'videoDetail.gestureGuide.quest.slideshowTitle' => '自動播放圖庫',
			'videoDetail.gestureGuide.quest.slideshowBody' => '看圖片時，按 A / X 開始或暫停幻燈片；在控制面板中選擇 3、5、10 或 20 秒的間隔，也可切換標準畫質或原圖。',
			'videoDetail.gestureGuide.quest.slideshowHint' => '遇到圖庫中的影片時，A / X 控制這段影片的播放與暫停。快捷鍵需在設定中保持開啟。',
			'videoDetail.gestureGuide.quest.moveTitle' => '抓起並移動幕布',
			'videoDetail.gestureGuide.quest.moveBody' => '按住控制器內側的側握鍵，移動控制器，把幕布放到舒服的位置，再放開。觀看時不必瞄準幕布即可抓起它。',
			'videoDetail.gestureGuide.quest.moveHint' => '瞄準應用視窗或控制面板時，會優先抓取那塊視窗。全景影片用抓握調整朝向。',
			'videoDetail.gestureGuide.quest.scaleTitle' => '雙手改變幕布大小',
			'videoDetail.gestureGuide.quest.scaleBody' => '同時按住兩隻控制器的側握鍵，雙手拉開放大，靠攏縮小。手勢追蹤時，也可雙手同時捏住後拉開或靠攏。',
			'videoDetail.gestureGuide.quest.scaleHint' => '適用於平面或弧形幕布，圖庫舞台也支援。讓射線離開控制面板；這會改變整塊幕布的大小。',
			'videoDetail.gestureGuide.quest.distanceTitle' => '調整觀看距離',
			'videoDetail.gestureGuide.quest.distanceBody' => '搖桿向上推遠，向下拉近。抓著某塊視窗時，搖桿上下會調整那塊視窗的距離。音量請在控制面板中調整。',
			'videoDetail.gestureGuide.quest.distanceHint' => '射線要離開控制面板。圖庫中按住圖片再推搖桿會改為縮放細節；全景影片調整的是觀看視野。',
			'videoDetail.gestureGuide.quest.resizeTitle' => '拖動窗邊與窗角',
			'videoDetail.gestureGuide.quest.resizeBody' => '射線靠近窗邊時會亮起邊框。對準邊緣，按住扳機或捏合可移動視窗；對準角落，按住拖動可改變大小。',
			'videoDetail.gestureGuide.quest.resizeHint' => '應用視窗、控制面板和幕布使用同一套操作。應用視窗可調整寬高，幕布保持畫面比例。',
			'videoDetail.gestureGuide.quest.navigationTitle' => '返回與空間設定',
			'videoDetail.gestureGuide.quest.navigationBody' => 'B / Y 每次返回一層：先關閉浮層或返回面板首頁，再收起面板，最後回到應用。左手 Menu 鍵可直接喚出空間設定。',
			'videoDetail.gestureGuide.quest.navigationHint' => '右手 Meta 鍵由系統處理。使用系統重新置中可把視線前方設為中心，保留幕布大小和距離。',
			'videoDetail.gestureGuide.quest.handsTitle' => '放下控制器，用手操作',
			'videoDetail.gestureGuide.quest.handsBody' => '開啟手勢追蹤後，用系統射線瞄準按鈕，食指與拇指捏合並放開即可選擇。播放、進度和圖庫翻頁都可透過控制面板操作。',
			'videoDetail.gestureGuide.quest.handsHint' => '輕捏面板外可切換面板顯隱；捏住窗邊可移動，捏住窗角可縮放，雙手捏住拉開可放大幕布。',
			'videoDetail.home' => '首頁',
			'videoDetail.videoPlayer' => '影片播放器',
			'videoDetail.videoPlayerInfo' => '播放器資訊',
			'videoDetail.moreSettings' => '更多設定',
			'videoDetail.videoPlayerFeatureInfo' => '播放器功能介紹',
			'videoDetail.autoRewind' => '自動重播',
			'videoDetail.rewindAndFastForward' => '左右雙擊快進或快退',
			'videoDetail.volumeAndBrightness' => '左右滑動調整音量、亮度',
			'videoDetail.centerAreaDoubleTapPauseOrPlay' => '中央區域雙擊暫停或播放',
			'videoDetail.showVerticalVideoInFullScreen' => '在全螢幕時顯示直向影片',
			'videoDetail.keepLastVolumeAndBrightness' => '保持最後調整的音量、亮度',
			'videoDetail.setProxy' => '設定代理',
			'videoDetail.moreFeaturesToBeDiscovered' => '更多功能待發掘...',
			'videoDetail.videoPlayerSettings' => '播放器設定',
			'videoDetail.commentCount' => ({required Object num}) => '評論 ${num} 則',
			'videoDetail.writeYourCommentHere' => '請寫下您的評論...',
			'videoDetail.authorOtherVideos' => '作者的其他影片',
			'videoDetail.relatedVideos' => '相關影片',
			'videoDetail.privateVideo' => '這是一個私密影片',
			'videoDetail.externalVideo' => '這是一個站外影片',
			'videoDetail.openInBrowser' => '在瀏覽器中打開',
			'videoDetail.resourceDeleted' => '這個影片好像被刪除了 :/',
			'videoDetail.noDownloadUrl' => '沒有下載連結',
			'videoDetail.startDownloading' => '開始下載',
			'videoDetail.downloadFailed' => '下載失敗，請稍後再試',
			'videoDetail.downloadSuccess' => '下載成功',
			'videoDetail.download' => '下載',
			'videoDetail.downloadManager' => '下載管理',
			'videoDetail.videoLoadError' => '影片載入錯誤',
			'videoDetail.resourceNotFound' => '資源未找到',
			'videoDetail.authorNoOtherVideos' => '作者暫無其他影片',
			'videoDetail.noRelatedVideos' => '暫無相關影片',
			'videoDetail.player.errorWhileLoadingVideoSource' => '在載入影片來源時出現了錯誤',
			'videoDetail.player.errorWhileSettingUpListeners' => '在設定監聽器時出現了錯誤',
			'videoDetail.player.serverFaultDetectedAutoSwitched' => '檢測到伺服器故障，已自動切換線路並重試',
			'videoDetail.skeleton.fetchingVideoInfo' => '取得影片資訊中...',
			'videoDetail.skeleton.fetchingVideoSources' => '取得影片來源中...',
			'videoDetail.skeleton.loadingVideo' => '正在載入影片...',
			'videoDetail.skeleton.applyingSolution' => '正在應用此解析度...',
			'videoDetail.skeleton.addingListeners' => '正在連接影片伺服器...',
			'videoDetail.skeleton.successFecthVideoDurationInfo' => '成功獲取影片資源，開始載入影片...',
			'videoDetail.skeleton.successFecthVideoHeightInfo' => '載入完成',
			'videoDetail.cast.dlnaCast' => '投影',
			'videoDetail.cast.unableToStartCastingSearch' => ({required Object error}) => '啟動投影搜尋失敗: ${error}',
			'videoDetail.cast.startCastingTo' => ({required Object deviceName}) => '開始投影到 ${deviceName}',
			'videoDetail.cast.castFailed' => ({required Object error}) => '投影失敗: ${error}\n請嘗試重新搜尋裝置或切換網路',
			'videoDetail.cast.castStopped' => '已停止投影',
			'videoDetail.cast.deviceTypes.mediaRenderer' => '媒體播放器',
			'videoDetail.cast.deviceTypes.mediaServer' => '媒體伺服器',
			'videoDetail.cast.deviceTypes.internetGatewayDevice' => '路由器',
			'videoDetail.cast.deviceTypes.basicDevice' => '基礎裝置',
			'videoDetail.cast.deviceTypes.dimmableLight' => '智慧燈',
			'videoDetail.cast.deviceTypes.wlanAccessPoint' => '無線接入點',
			'videoDetail.cast.deviceTypes.wlanConnectionDevice' => '無線連接裝置',
			'videoDetail.cast.deviceTypes.printer' => '印表機',
			'videoDetail.cast.deviceTypes.scanner' => '掃描器',
			'videoDetail.cast.deviceTypes.digitalSecurityCamera' => '攝影機',
			'videoDetail.cast.deviceTypes.unknownDevice' => '未知裝置',
			'videoDetail.cast.currentPlatformNotSupported' => '目前平台不支援投影功能',
			'videoDetail.cast.unableToGetVideoUrl' => '無法獲取影片網址，請稍後重試',
			'videoDetail.cast.stopCasting' => '停止投影',
			'videoDetail.cast.dlnaCastSheet.title' => '遠端投影',
			'videoDetail.cast.dlnaCastSheet.close' => '關閉',
			'videoDetail.cast.dlnaCastSheet.searchingDevices' => '正在搜尋裝置...',
			'videoDetail.cast.dlnaCastSheet.searchPrompt' => '點擊搜尋按鈕重新搜尋投影裝置',
			'videoDetail.cast.dlnaCastSheet.searching' => '搜尋中',
			'videoDetail.cast.dlnaCastSheet.searchAgain' => '重新搜尋',
			'videoDetail.cast.dlnaCastSheet.noDevicesFound' => '未發現投影裝置\n請確保裝置在同一網路下',
			'videoDetail.cast.dlnaCastSheet.searchingDevicesPrompt' => '正在搜尋裝置，請稍候...',
			'videoDetail.cast.dlnaCastSheet.cast' => '投影',
			'videoDetail.cast.dlnaCastSheet.connectedTo' => ({required Object deviceName}) => '已連接到: ${deviceName}',
			'videoDetail.cast.dlnaCastSheet.notConnected' => '未連接裝置',
			'videoDetail.cast.dlnaCastSheet.stopCasting' => '停止投影',
			'videoDetail.cast.dlnaCastSheet.searchFinished' => ({required Object count}) => '搜尋完成，找到 ${count} 台裝置',
			'videoDetail.cast.dlnaCastSheet.protocolDlna' => 'DLNA',
			'videoDetail.cast.dlnaCastSheet.protocolGoogleCast' => 'Google Cast',
			'videoDetail.cast.dlnaCastSheet.addByIp' => '手動新增',
			'videoDetail.cast.dlnaCastSheet.addByIpTitle' => '手動新增裝置',
			'videoDetail.cast.dlnaCastSheet.addByIpDesc' => '輸入電視或機上盒的 IP 位址。通常可在電視的「設定 → 網路 → 網路狀態」中找到。',
			'videoDetail.cast.dlnaCastSheet.addByIpHint' => '例如 192.168.1.20',
			'videoDetail.cast.dlnaCastSheet.addByIpAction' => '尋找',
			'videoDetail.cast.dlnaCastSheet.addByIpInvalid' => '位址格式不正確，請輸入類似 192.168.1.20 的 IPv4 位址',
			'videoDetail.cast.dlnaCastSheet.addByIpNotFound' => ({required Object host}) => '在 ${host} 上找不到投放裝置',
			'videoDetail.cast.dlnaCastSheet.troubleshootTitle' => '找不到你的裝置？',
			'videoDetail.cast.dlnaCastSheet.troubleshoot' => '· 手機（電腦）和電視要連同一個 Wi-Fi；訪客網路、路由器開啟「AP 隔離」都會搜不到\n· 開著 VPN／代理軟體時可能搜不到，請先關閉再試\n· 支援 DLNA 和 Google Cast（Chromecast）；不支援 Apple TV（AirPlay）與部分品牌的私有投放協定，電視需開啟 DLNA／多螢幕互動功能\n· 仍然沒有？點「手動新增」輸入電視的 IP',
			'videoDetail.cast.dlnaCastSheet.failure.unreachable' => '連不上裝置，請確認在同一個 Wi-Fi，並暫時關閉 VPN',
			'videoDetail.cast.dlnaCastSheet.failure.timeout' => '裝置沒有回應',
			'videoDetail.cast.dlnaCastSheet.failure.mediaRejected' => '裝置無法播放這部影片（格式不支援或網址無法開啟）',
			'videoDetail.cast.dlnaCastSheet.failure.deviceRejected' => '裝置拒絕了投放指令',
			'videoDetail.likeAvatars.dialogTitle' => '誰悄悄地喜歡',
			'videoDetail.likeAvatars.dialogDescription' => '好奇他們是誰？來翻翻這本「按讚相簿」吧～',
			'videoDetail.likeAvatars.closeTooltip' => '關閉',
			'videoDetail.likeAvatars.retry' => '重試',
			'videoDetail.likeAvatars.noLikesYet' => '還沒有人出現在這裡，來當第一個吧！',
			'videoDetail.likeAvatars.pageInfo' => ({required Object page, required Object totalPages, required Object totalCount}) => '第 ${page} / ${totalPages} 頁 · 共 ${totalCount} 人',
			'videoDetail.likeAvatars.prevPage' => '上一頁',
			'videoDetail.likeAvatars.nextPage' => '下一頁',
			'share.sharePlayList' => '分享播放列表',
			'share.wowDidYouSeeThis' => '哇哦，你看過這個嗎？',
			'share.nameIs' => '名字叫做',
			'share.clickLinkToView' => '點擊連結查看',
			'share.iReallyLikeThis' => '我真的是太喜歡這個了，你也來看看吧！',
			'share.shareFailed' => '分享失敗，請稍後再試',
			'share.share' => '分享',
			'share.shareAsImage' => '分享為圖片',
			'share.shareAsText' => '分享為文字',
			'share.shareAsImageDesc' => '將影片封面分享為圖片',
			'share.shareAsTextDesc' => '將影片詳情分享為文字',
			'share.shareAsImageFailed' => '分享影片封面為圖片失敗，請稍後再試',
			'share.shareAsTextFailed' => '分享影片詳情為文字失敗，請稍後再試',
			'share.shareVideo' => '分享影片',
			'share.authorIs' => '作者是',
			'share.shareGallery' => '分享圖庫',
			'share.galleryTitleIs' => '圖庫名字叫做',
			'share.galleryAuthorIs' => '圖庫作者是',
			'share.shareUser' => '分享使用者',
			'share.userNameIs' => '使用者名稱字叫做',
			'share.userAuthorIs' => '使用者作者是',
			'share.comments' => '評論',
			'share.shareThread' => '分享帖子',
			'share.views' => '瀏覽',
			'share.sharePost' => '分享投稿',
			'share.postTitleIs' => '投稿名字叫做',
			'share.postAuthorIs' => '投稿作者是',
			'markdown.markdownSyntax' => 'Markdown 語法',
			'markdown.iwaraSpecialMarkdownSyntax' => 'Iwara 專用語法',
			'markdown.internalLink' => '站內連結',
			'markdown.supportAutoConvertLinkBelow' => '支援自動轉換以下類型的連結：',
			'markdown.mentionUser' => '提及使用者',
			'markdown.mentionUserDescription' => '輸入@後跟使用者名稱，將自動轉換為使用者連結',
			'markdown.markdownBasicSyntax' => 'Markdown 基本語法',
			'markdown.paragraphAndLineBreak' => '段落與換行',
			'markdown.paragraphAndLineBreakDescription' => '段落之間空一行，行末加兩個空格實現換行',
			'markdown.paragraphAndLineBreakSyntax' => '這是第一段文字\n\n這是第二段文字\n這一行後面加兩個空格  \n就能換行了',
			'markdown.textStyle' => '文字樣式',
			'markdown.textStyleDescription' => '使用特殊符號包圍文本來改變樣式',
			'markdown.textStyleSyntax' => '**粗體文字**\n*斜體文字*\n~~刪除線文字~~\n`程式碼文字`',
			'markdown.quote' => '引用',
			'markdown.quoteDescription' => '使用 > 符號建立引用，多個 > 建立多級引用',
			'markdown.quoteSyntax' => '> 這是一級引用\n>> 這是二級引用',
			'markdown.list' => '列表',
			'markdown.listDescription' => '使用數字+點號建立有序列表，使用 - 建立無序列表',
			'markdown.listSyntax' => '1. 第一項\n2. 第二項\n\n- 無序項\n  - 子項\n  - 另一個子項',
			'markdown.linkAndImage' => '連結與圖片',
			'markdown.linkAndImageDescription' => '連結格式：[文字](URL)\n圖片格式：![描述](URL)',
			'markdown.linkAndImageSyntax' => ({required Object link, required Object imgUrl}) => '[連結文字](${link})\n![圖片描述](${imgUrl})',
			'markdown.title' => '標題',
			'markdown.titleDescription' => '使用 # 號建立標題，數量表示級別',
			'markdown.titleSyntax' => '# 一級標題\n## 二級標題\n### 三級標題',
			'markdown.separator' => '分隔線',
			'markdown.separatorDescription' => '使用三個或更多 - 號建立分隔線',
			'markdown.separatorSyntax' => '---',
			'markdown.syntax' => '語法',
			'forum.attachQuote' => '攜帶引用',
			'forum.replyToFloor' => ({required Object floor, required Object username}) => '回覆 #${floor} @${username}',
			'forum.removeQuote' => '移除引用',
			'forum.recent' => '最近',
			'forum.category' => '分類',
			'forum.lastReply' => '最終回覆',
			'forum.sitewide.badge' => '全站',
			'forum.sitewide.title' => '全站公告',
			'forum.sitewide.readMore' => '查看全文',
			'forum.errors.pleaseSelectCategory' => '請選擇分類',
			'forum.errors.threadLocked' => '該主題已鎖定，無法回覆',
			'forum.createPost' => '建立帖子',
			'forum.title' => '標題',
			'forum.enterTitle' => '輸入標題',
			'forum.content' => '內容',
			'forum.enterContent' => '輸入內容',
			'forum.writeYourContentHere' => '在此輸入內容...',
			'forum.posts' => '帖子',
			'forum.threads' => '主題',
			'forum.forum' => '論壇',
			'forum.createThread' => '建立主題',
			'forum.selectCategory' => '選擇分類',
			'forum.cooldownRemaining' => ({required Object minutes, required Object seconds}) => '冷卻剩餘時間 ${minutes} 分 ${seconds} 秒',
			'forum.groups.administration' => '管理',
			'forum.groups.global' => '全球',
			'forum.groups.chinese' => '中文',
			'forum.groups.japanese' => '日語',
			'forum.groups.korean' => '韓語',
			'forum.groups.other' => '其他',
			'forum.leafNames.announcements' => '公告',
			'forum.leafNames.feedback' => '回饋',
			'forum.leafNames.support' => '幫助',
			'forum.leafNames.general' => '一般',
			'forum.leafNames.guides' => '指南',
			'forum.leafNames.questions' => '問題',
			'forum.leafNames.requests' => '請求',
			'forum.leafNames.sharing' => '分享',
			'forum.leafNames.general_zh' => '一般',
			'forum.leafNames.questions_zh' => '問題',
			'forum.leafNames.requests_zh' => '請求',
			'forum.leafNames.support_zh' => '幫助',
			'forum.leafNames.general_ja' => '一般',
			'forum.leafNames.questions_ja' => '問題',
			'forum.leafNames.requests_ja' => '請求',
			'forum.leafNames.support_ja' => '幫助',
			'forum.leafNames.korean' => '韓語',
			'forum.leafNames.other' => '其他',
			'forum.leafDescriptions.announcements' => '官方重要通知和公告',
			'forum.leafDescriptions.feedback' => '對網站功能和服務的回饋',
			'forum.leafDescriptions.support' => '幫助解決網站相關問題',
			'forum.leafDescriptions.general' => '討論任何話題',
			'forum.leafDescriptions.guides' => '分享你的經驗和教學',
			'forum.leafDescriptions.questions' => '提出你的疑問',
			'forum.leafDescriptions.requests' => '發布你的請求',
			'forum.leafDescriptions.sharing' => '分享有趣的內容',
			'forum.leafDescriptions.general_zh' => '討論任何話題',
			'forum.leafDescriptions.questions_zh' => '提出你的疑問',
			'forum.leafDescriptions.requests_zh' => '發布你的請求',
			'forum.leafDescriptions.support_zh' => '幫助解決網站相關問題',
			'forum.leafDescriptions.general_ja' => '討論任何話題',
			'forum.leafDescriptions.questions_ja' => '提出你的疑問',
			'forum.leafDescriptions.requests_ja' => '發布你的請求',
			'forum.leafDescriptions.support_ja' => '幫助解決網站相關問題',
			'forum.leafDescriptions.korean' => '韓語相關討論',
			'forum.leafDescriptions.other' => '其他未分類的內容',
			'forum.reply' => '回覆',
			'forum.pendingReview' => '審核中',
			'forum.floorNotFound' => '該樓層不存在或已被刪除',
			'forum.floorNotLoadedYet' => '該樓層在更早的位置，繼續向上載入後才能跳轉',
			'forum.editedAt' => '編輯時間',
			'forum.copySuccess' => '已複製到剪貼簿',
			'forum.copySuccessForMessage' => ({required Object str}) => '已複製到剪貼簿: ${str}',
			'forum.editReply' => '編輯回覆',
			'forum.editTitle' => '編輯標題',
			'forum.submit' => '提交',
			'notifications.errors.unsupportedNotificationType' => '暫不支援的通知類型',
			'notifications.errors.unknownUser' => '未知使用者',
			'notifications.errors.unsupportedNotificationTypeWithType' => ({required Object type}) => '暫不支援的通知類型: ${type}',
			'notifications.errors.unknownNotificationType' => '未知通知類型',
			'notifications.notifications' => '通知',
			'notifications.profile' => '個人首頁',
			'notifications.postedNewComment' => '發表了評論',
			'notifications.inYour' => '在您的',
			'notifications.video' => '影片',
			'notifications.repliedYourVideoComment' => '回覆了您的影片評論',
			'notifications.copyInfoToClipboard' => '複製通知資訊到剪貼簿',
			'notifications.copySuccess' => '已複製到剪貼簿',
			'notifications.copySuccessForMessage' => ({required Object str}) => '已複製到剪貼簿: ${str}',
			'notifications.markAllAsRead' => '全部標記已讀',
			'notifications.markAllAsReadSuccess' => '所有通知已標記為已讀',
			'notifications.markAllAsReadFailed' => '全部標記已讀失敗',
			'notifications.markSelectedAsRead' => '標記已讀',
			'notifications.markSelectedAsReadSuccess' => '已標記為已讀',
			'notifications.markSelectedAsReadFailed' => '標記已讀失敗',
			'notifications.markAsRead' => '標記已讀',
			'notifications.markAsReadSuccess' => '已標記為已讀',
			'notifications.markAsReadFailed' => '標記已讀失敗',
			'notifications.notificationTypeHelp' => '通知類型幫助',
			'notifications.dueToLackOfNotificationTypeDetails' => '通知類型的詳細資訊不足，目前支援的類型可能沒有覆蓋到您目前收到的消息',
			'notifications.helpUsImproveNotificationTypeSupport' => '如果您願意幫助我們完善通知類型的支援：',
			'notifications.helpUsImproveNotificationTypeSupportLongText' => '1. 📋 複製通知資訊\n2. 🐞 前往項目倉庫提交 issue\n\n⚠️ 注意：通知資訊可能包含個人隱私，如果你不想公開，也可以透過郵件發送給項目作者。',
			'notifications.goToRepository' => '前往項目倉庫',
			'notifications.copy' => '複製',
			'notifications.commentApproved' => '評論已透過',
			'notifications.repliedYourProfileComment' => '回覆了您的個人首頁評論',
			'notifications.kReplied' => '回覆了您在',
			'notifications.kCommented' => '評論了您的',
			'notifications.kVideo' => '影片',
			'notifications.kGallery' => '圖庫',
			'notifications.kProfile' => '首頁',
			'notifications.kThread' => '主題',
			'notifications.kPost' => '投稿',
			'notifications.kCommentSection' => '下的評論',
			'notifications.kApprovedComment' => '評論已透過',
			'notifications.kApprovedVideo' => '影片已透過',
			'notifications.kApprovedGallery' => '圖庫已透過',
			'notifications.kApprovedThread' => '主題已審核',
			'notifications.kApprovedPost' => '投稿已審核',
			'notifications.kApprovedForumPost' => '論壇發言審核透過',
			'notifications.kRejectedContent' => '內容審核被拒絕',
			'notifications.kWarning' => '收到站點警告',
			'notifications.kWarningHint' => '站方對你的帳號發出了警告，請留意社群規範。詳情請在網頁端查看。',
			'notifications.kUnknownType' => '未知通知類型',
			'conversation.errors.pleaseSelectAUser' => '請選擇一個使用者',
			'conversation.errors.pleaseEnterATitle' => '請輸入標題',
			'conversation.errors.clickToSelectAUser' => '點擊選擇使用者',
			'conversation.errors.loadFailedClickToRetry' => '載入失敗,點擊重試',
			'conversation.errors.loadFailed' => '載入失敗',
			'conversation.errors.clickToRetry' => '點擊重試',
			'conversation.errors.noMoreConversations' => '沒有更多消息了',
			'conversation.conversation' => '工作階段',
			'conversation.startConversation' => '發起工作階段',
			'conversation.noConversation' => '暫無工作階段',
			'conversation.selectFromLeftListAndStartConversation' => '從左側列表選擇一個工作階段開始聊天',
			'conversation.title' => '標題',
			'conversation.body' => '內容',
			'conversation.selectAUser' => '選擇使用者',
			'conversation.searchUsers' => '搜尋使用者...',
			'conversation.tmpNoConversions' => '暫無工作階段',
			'conversation.deleteThisMessage' => '刪除此消息',
			'conversation.deleteThisMessageSubtitle' => '此操作不可復原',
			'conversation.writeMessageHere' => '在此處輸入消息',
			'conversation.lastMessageFromMe' => '我：',
			'conversation.sendMessage' => '發送消息',
			'splash.errors.initializationFailed' => '初始化失敗，請重啟應用',
			'splash.preparing' => '準備中...',
			'splash.initializing' => '初始化中...',
			'splash.loading' => '載入中...',
			'splash.ready' => '準備完成',
			'splash.initializingMessageService' => '初始化消息服務中...',
			'download.errors.imageModelNotFound' => '圖庫資訊不存在',
			'download.errors.downloadFailed' => '下載失敗',
			'download.errors.videoInfoNotFound' => '影片資訊不存在',
			'download.errors.unknown' => '未知',
			'download.errors.downloadTaskAlreadyExists' => '下載任務已存在',
			'download.errors.downloadTaskSavePathConflict' => '該儲存路徑已被其他任務佔用',
			'download.errors.videoAlreadyDownloaded' => '該影片已下載',
			'download.errors.downloadFailedForMessage' => ({required Object errorInfo}) => '添加下載任務失敗: ${errorInfo}',
			'download.errors.userPausedDownload' => '使用者暫停下載',
			'download.errors.fileSystemError' => ({required Object errorInfo}) => '文件系統錯誤: ${errorInfo}',
			'download.errors.unknownError' => ({required Object errorInfo}) => '未知錯誤: ${errorInfo}',
			'download.errors.writeFileFailedForMessage' => ({required Object errorInfo}) => '寫入檔案失敗: ${errorInfo}',
			'download.errors.connectionTimeout' => '連接超時',
			'download.errors.sendTimeout' => '發送超時',
			'download.errors.receiveTimeout' => '接收超時',
			'download.errors.serverError' => ({required Object errorInfo}) => '伺服器錯誤: ${errorInfo}',
			'download.errors.unknownNetworkError' => '未知網路錯誤',
			'download.errors.sslHandshakeFailed' => 'SSL握手失敗，請檢查網路環境',
			'download.errors.connectionFailed' => '連接失敗，請檢查網路',
			'download.errors.serviceIsClosing' => '下載服務正在關閉',
			'download.errors.partialDownloadFailed' => '部分內容下載失敗',
			'download.errors.noDownloadTask' => '暫無下載任務',
			'download.errors.taskNotFoundOrDataError' => '任務不存在或資料錯誤',
			'download.errors.copyDownloadUrlFailed' => '複製下載連結失敗',
			'download.errors.fileNotFound' => '文件不存在',
			'download.errors.openFolderFailed' => '打開資料夾失敗',
			'download.errors.openFolderFailedWithMessage' => ({required Object message}) => '打開資料夾失敗: ${message}',
			'download.errors.directoryNotFound' => '目錄不存在',
			'download.errors.copyFailed' => '複製失敗',
			'download.errors.openFileFailed' => '打開文件失敗',
			'download.errors.openFileFailedWithMessage' => ({required Object message}) => '打開文件失敗: ${message}',
			'download.errors.playLocallyFailed' => '本地播放失敗',
			'download.errors.playLocallyFailedWithMessage' => ({required Object message}) => '本地播放失敗: ${message}',
			'download.errors.noDownloadSource' => '沒有下載源',
			'download.errors.noDownloadSourceNowPleaseWaitInfoLoaded' => '暫無下載源，請等待資訊載入完成後重試',
			'download.errors.noActiveDownloadTask' => '暫無正在下載的任務',
			'download.errors.noFailedDownloadTask' => '暫無失敗的任務',
			'download.errors.noCompletedDownloadTask' => '暫無已完成的任務',
			'download.errors.taskAlreadyCompletedDoNotAdd' => '任務已完成，請勿重複添加',
			'download.errors.linkExpiredTryAgain' => '連結已過期，正在重新獲取下載連結',
			'download.errors.linkExpiredTryAgainSuccess' => '連結已過期，正在重新獲取下載連結成功',
			'download.errors.linkExpiredTryAgainFailed' => '連結已過期，正在重新獲取下載連結失敗',
			'download.errors.taskDeleted' => '任務已刪除',
			'download.errors.unsupportedImageFormat' => ({required Object format}) => '不支援的圖片格式: ${format}',
			'download.errors.deleteFileError' => '文件刪除失敗，可能是因為文件被占用',
			'download.errors.deleteTaskError' => '任務刪除失敗',
			'download.errors.taskNotFound' => '任務未找到',
			'download.errors.canNotRefreshVideoTask' => '無法重新整理影片任務',
			'download.errors.videoRemovedCanNotRefresh' => '影片已被刪除或不存在，無法重新取得下載連結',
			'download.errors.videoInaccessibleCanNotRefresh' => '影片無法存取，可能已設為私密或需要重新登入',
			'download.errors.videoQualityGone' => '該畫質已不再提供，請重新加入下載',
			'download.errors.refreshLinkNetworkFailed' => '網路異常，暫時無法重新取得下載連結，請稍後再試',
			'download.errors.taskAlreadyProcessing' => '任務已處理中',
			'download.errors.failedToLoadTasks' => '載入任務失敗',
			'download.errors.partialDownloadFailedWithMessage' => ({required Object message}) => '部分下載失敗: ${message}',
			'download.errors.pleaseTryOtherViewer' => '請嘗試使用其他查看器打開',
			'download.errors.unsupportedImageFormatWithMessage' => ({required Object extension}) => '不支援的圖片格式: ${extension}, 可以嘗試下載到裝置上查看',
			'download.errors.imageLoadFailed' => '圖片載入失敗',
			'download.downloadList' => '下載列表',
			'download.viewDownloadList' => '查看下載列表',
			'download.download' => '下載',
			'download.selectDownloadTitle' => '選擇下載',
			'download.qualitySectionLabel' => '清晰度',
			'download.categorySectionLabel' => '分類',
			'download.saveToPreviewLabel' => '將儲存到',
			'download.saveToPreviewSuggested' => ({required Object name}) => '建議檔名：${name}（可在系統對話框修改）',
			'download.saveToPreviewChange' => '更改…',
			'download.lastUsedBadge' => '上次選擇',
			'download.pickedBadge' => '已選擇',
			'download.forceDeleteTask' => '強制刪除任務',
			'download.startDownloading' => '開始下載...',
			'download.clearAllFailedTasks' => '清除全部失敗任務',
			'download.clearAllFailedTasksConfirmation' => '確定要清除所有失敗的下載任務嗎？\n這些任務的文件也會被刪除。',
			'download.clearAllFailedTasksSuccess' => '已清除所有失敗任務',
			'download.clearAllFailedTasksError' => '清除失敗任務時出錯',
			'download.downloadStatus' => '下載狀態',
			'download.imageList' => '圖片列表',
			'download.retryDownload' => '重試下載',
			'download.notDownloaded' => '未下載',
			'download.downloaded' => '已下載',
			'download.waitingForDownload' => '等待下載...',
			'download.downloadingProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => '下載中 (${downloaded}/${total}張 ${progress}%)',
			'download.downloadingSingleImageProgress' => ({required Object downloaded}) => '下載中 (${downloaded}張)',
			'download.pausedProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => '已暫停 (${downloaded}/${total}張 ${progress}%)',
			'download.pausedSingleImageProgress' => ({required Object downloaded}) => '已暫停 (已下載${downloaded}張)',
			'download.downloadedProgressForImageProgress' => ({required Object total}) => '下載完成 (共${total}張)',
			'download.viewVideoDetail' => '查看影片詳情',
			'download.viewGalleryDetail' => '查看圖庫詳情',
			'download.moreOptions' => '更多操作',
			'download.openFile' => '打開文件',
			'download.playLocally' => '本地播放',
			'download.pause' => '暫停',
			'download.resume' => '繼續',
			'download.copyDownloadUrl' => '複製下載連結',
			'download.showInFolder' => '在資料夾中顯示',
			'download.deleteTask' => '刪除任務',
			'download.deleteTaskConfirmation' => '確定要刪除這個下載任務嗎？\n任務的文件也會被刪除。',
			'download.forceDeleteTaskConfirmation' => '確定要強制刪除這個下載任務嗎？\n任務的文件也會被刪除，即使文件被佔用也會嘗試刪除。',
			'download.downloadingProgressForVideoTask' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下載中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloadingOnlyDownloadedAndSpeed' => ({required Object downloaded, required Object speed}) => '下載中 ${downloaded} • ${speed}MB/s',
			'download.pausedForDownloadedAndTotal' => ({required Object downloaded, required Object total, required Object progress}) => '已暫停 • ${downloaded}/${total} (${progress}%)',
			'download.pausedAndDownloaded' => ({required Object downloaded}) => '已暫停 • 已下載 ${downloaded}',
			'download.downloadedWithSize' => ({required Object size}) => '下載完成 • ${size}',
			'download.copyDownloadUrlSuccess' => '已複製下載連結',
			'download.totalImageNums' => ({required Object num}) => '${num}張',
			'download.downloadingDownloadedTotalProgressSpeed' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下載中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloading' => '下載中',
			'download.failed' => '失敗',
			'download.completed' => '已完成',
			'download.downloadDetail' => '下載詳情',
			'download.copy' => '複製',
			'download.copySuccess' => '已複製',
			'download.waiting' => '等待中',
			'download.paused' => '暫停中',
			'download.downloadingOnlyDownloaded' => ({required Object downloaded}) => '下載中 ${downloaded}',
			'download.galleryDownloadCompletedWithName' => ({required Object galleryName}) => '圖庫下載完成: ${galleryName}',
			'download.downloadCompletedWithName' => ({required Object fileName}) => '下載完成: ${fileName}',
			'download.searchTasks' => '搜尋下載任務...',
			'download.statusLabel' => ({required Object label}) => '狀態: ${label}',
			'download.allStatus' => '所有狀態',
			_ => null,
		} ?? switch (path) {
			'download.typeLabel' => ({required Object label}) => '類型: ${label}',
			'download.allTypes' => '所有類型',
			'download.taskType' => '類型',
			'download.video' => '影片',
			'download.gallery' => '圖庫',
			'download.other' => '其他',
			'download.clearFilters' => '清除篩選',
			'download.pauseAll' => '全部暫停',
			'download.resumeAll' => '全部開始',
			'download.remainingTime' => ({required Object time}) => '剩 ${time}',
			'download.timeline.today' => '今天',
			'download.timeline.yesterday' => '昨天',
			'download.timeline.thisWeek' => '本週',
			'download.timeline.thisMonth' => '本月',
			'download.errorTypes.network' => '網路異常，可重試',
			'download.errorTypes.serverRejected' => '伺服器拒絕，可能需要重新登入',
			'download.errorTypes.notFound' => '資源已失效或被刪除',
			'download.errorTypes.diskFull' => '儲存空間不足',
			'download.errorTypes.fileInUse' => '檔案被其他程式佔用',
			'download.errorTypes.permission' => '沒有寫入權限',
			'download.errorTypes.cancelled' => '已取消',
			'download.errorTypes.unknown' => '未知錯誤',
			'download.errorDetailCopied' => '已複製錯誤詳情',
			'download.errorDetailCopyHint' => '長按複製錯誤詳情',
			'download.restoredPaused.banner' => ({required Object num}) => '上次離開時有 ${num} 個任務未完成，已暫停',
			'download.restoredPaused.resume' => '全部繼續',
			'download.restoredPaused.dismiss' => '忽略',
			'download.actions.open' => '開啟',
			'download.actions.play' => '播放',
			'download.actions.openWith' => '用其他應用程式開啟',
			'download.actions.redownload' => '重新下載',
			'download.actions.relocate' => '移動檔案到…',
			'download.actions.categorize' => '歸類到…',
			'download.actions.viewOnline' => '查看線上頁面',
			'download.actions.delete' => '刪除…',
			'download.actions.redownloadStarted' => ({required Object count}) => '已開始重新下載 ${count} 項',
			'download.actions.redownloadNone' => '沒有可重新下載的項目',
			'download.actions.deleteTitle' => ({required Object count}) => '刪除 ${count} 項下載？',
			'download.actions.deleteSummary' => ({required Object count, required Object size}) => '共 ${count} 項 · ${size}',
			'download.actions.deleteSummaryNoSize' => ({required Object count}) => '共 ${count} 項',
			'download.actions.deleteGalleryNote' => ({required Object count}) => '其中 ${count} 個圖庫的大小未計入',
			'download.actions.deleteFiles' => '同時刪除磁碟檔案',
			'download.actions.deleteFilesDesc' => '關閉後只移除列表記錄，檔案留在原處',
			'download.actions.deleteFilesAllMissing' => '檔案已經不在了，只會移除記錄',
			'download.actions.deleteDone' => ({required Object count}) => '已刪除 ${count} 項',
			'download.actions.deletePartial' => ({required Object failed}) => '${failed} 項的檔案刪不掉（可能正被佔用），記錄已保留',
			'download.actions.removeRecordAnyway' => '仍移除記錄',
			'download.actions.fileMissing' => '檔案已不在',
			'download.actions.filePending' => '暫時找不到檔案，可能還能找回',
			'download.actions.statusActive' => '進行中',
			'download.actions.statusCompleted' => '已完成',
			'download.actions.needsAttention' => '需處理',
			'download.actions.needsAttentionCount' => ({required Object count}) => '需處理 · ${count}',
			'download.actions.organize' => '整理',
			'download.actions.checkIntegrity' => '檢查檔案完整性…',
			'download.actions.migrateToCurrent' => '遷移到目前下載目錄…',
			'download.actions.migrateNone' => '所有已下載內容都在目前下載目錄裡',
			'download.notice.failed' => ({required Object count}) => '${count} 個任務下載失敗',
			'download.notice.retryAll' => '全部重試',
			'download.notice.view' => '查看',
			'download.notice.missing' => ({required Object count}) => '${count} 項已下載內容的檔案不見了',
			'download.notice.handle' => '處理…',
			'download.notice.outside' => ({required Object count}) => '舊下載目錄裡還有 ${count} 項',
			'download.notice.migrate' => '遷移',
			'download.notice.dismiss' => '忽略',
			'download.emptyTaskList' => '暫無下載任務',
			'download.noMatchingTasks' => '沒有符合的任務',
			'download.deleteByDate.menuTitle' => '依日期刪除',
			'download.deleteByDate.dialogTitle' => '依日期刪除',
			'download.deleteByDate.description' => '依建立日期批次刪除下載任務。被佔用的檔案會略過；檔案已不存在的任務會一併清理。',
			'download.deleteByDate.modeRange' => '日期區間',
			'download.deleteByDate.modeDays' => '多少天以前',
			'download.deleteByDate.startDate' => '開始日期',
			'download.deleteByDate.endDate' => '結束日期',
			'download.deleteByDate.notSet' => '未設定',
			'download.deleteByDate.daysUnit' => '天',
			'download.deleteByDate.olderThanDaysHint' => ({required Object days}) => '刪除 ${days} 天以前建立的任務',
			'download.deleteByDate.noMatch' => '沒有符合條件的任務',
			'download.deleteByDate.invalidRange' => '開始日期不能晚於結束日期',
			'download.deleteByDate.confirmTitle' => '確認刪除',
			'download.deleteByDate.confirmContent' => ({required Object count}) => '確定刪除這 ${count} 個下載任務及其檔案嗎？此操作無法復原。',
			'download.deleteByDate.deleting' => ({required Object done, required Object total}) => '正在刪除 ${done}/${total}…',
			'download.deleteByDate.resultSuccess' => ({required Object count}) => '已刪除 ${count} 個任務',
			'download.deleteByDate.resultPartial' => ({required Object deleted, required Object skipped}) => '已刪除 ${deleted} 個任務，略過 ${skipped} 個（被佔用）',
			'download.relocation.moveFiles' => '移動檔案',
			'download.relocation.moveFilesEllipsis' => '移動檔案…',
			'download.relocation.chooseDestination' => '把檔案移動到',
			'download.relocation.currentDownloadDir' => '目前下載目錄',
			'download.relocation.otherFolder' => '選擇其他資料夾…',
			'download.relocation.pickerUnsupported' => '此裝置無法選擇資料夾，下載內容只能留在應用程式自己的目錄中。',
			'download.relocation.planning' => '正在檢查檔案…',
			'download.relocation.confirmTitle' => '移動檔案？',
			'download.relocation.confirmNote' => '會實際在磁碟上移動檔案，觀看進度、VR 設定和收藏會一起跟過去。',
			'download.relocation.nothingToMove' => '所選內容都無法移動，每一項的原因見下方。',
			'download.relocation.move' => '移動',
			'download.relocation.moving' => ({required Object done, required Object total}) => '正在移動 ${done}/${total}',
			'download.relocation.stop' => '停止',
			'download.relocation.stopping' => '目前這一項完成後停止…',
			'download.relocation.resultTitle' => '移動完成',
			'download.relocation.resultMoved' => ({required Object count}) => '已移動 ${count} 項',
			'download.relocation.cancelled' => '已停止。已移動的項目都是完整的。',
			'download.relocation.alreadyRunning' => '已有一個移動工作在進行',
			'download.relocation.destination' => '目標位置',
			'download.relocation.statMove' => '將移動',
			'download.relocation.statSkip' => '略過',
			'download.relocation.statRenamed' => '改名',
			'download.relocation.statMoved' => '已移動',
			'download.relocation.statFailed' => '未移動',
			'download.relocation.statLeftover' => '殘留',
			'download.relocation.sectionMove' => '將移動',
			'download.relocation.sectionSkip' => '將略過',
			'download.relocation.sectionMoved' => '已移動',
			'download.relocation.sectionFailed' => '未移動（仍在原處）',
			'download.relocation.sectionLeftover' => '沒刪乾淨的舊資料夾',
			'download.relocation.leftoverHint' => '新位置的那份是完整的，這些殘留可以放心刪除。',
			'download.relocation.from' => '從',
			'download.relocation.to' => '到',
			'download.relocation.renamedBadge' => ({required Object name}) => '目標處已有同名項目，將另存為「${name}」',
			'download.relocation.showPaths' => '顯示路徑',
			'download.relocation.hidePaths' => '收起路徑',
			'download.relocation.revealInFolder' => '在資料夾中顯示',
			'download.relocation.copyPath' => '複製路徑',
			'download.relocation.pathCopied' => '已複製路徑',
			'download.relocation.stateDownloading' => ({required Object percent}) => '下載中 ${percent}%',
			'download.relocation.statePending' => '等待下載',
			'download.relocation.statePaused' => ({required Object percent}) => '已暫停於 ${percent}%',
			'download.relocation.stateFailed' => '下載失敗',
			'download.relocation.skipAlreadyThere' => '已經在這個資料夾中',
			'download.relocation.skipInsideSource' => '目標資料夾就在這個圖庫自己的資料夾裡面',
			'download.relocation.reasonBusy' => '正在進行其他操作（刪除或移動）',
			'download.relocation.reasonSourceLocked' => '檔案正被占用（如正在播放），舊位置刪不掉，本項已撤回，什麼都沒改。',
			'download.relocation.reasonNoSpace' => '目標位置空間不足，其餘的已全部停止。',
			'download.relocation.reasonVerifyFailed' => '複製出的檔案與原檔大小不一致，複製件已丟棄。',
			'download.relocation.reasonIoError' => '讀寫檔案出錯，什麼都沒改。',
			'download.relocation.systemMessage' => ({required Object message}) => '系統訊息：${message}',
			'download.relocation.outsideTitle' => ({required Object count}) => '有 ${count} 項已下載內容不在這個目錄中',
			'download.relocation.outsideSubtitle' => '它們在原位置照樣能播放。移到這裡可以把內容集中在一處。',
			'download.relocation.moveHere' => '移到這裡',
			'download.relocation.missingTitle' => '找不到檔案',
			'download.relocation.recordedLocation' => '記錄的位置',
			'download.relocation.legendExists' => '仍然存在',
			'download.relocation.legendMissing' => '已不存在',
			'download.relocation.diagVolume' => ({required Object volume}) => '儲存空間「${volume}」目前無法使用，記憶卡或外接硬碟可能沒有連接。',
			'download.relocation.diagVolumeShort' => ({required Object volume}) => '儲存空間「${volume}」未連接',
			'download.relocation.diagContainer' => '應用程式更新後，系統移動了應用程式的儲存位置。檔案還在這裡：',
			'download.relocation.diagContainerShort' => '應用程式更新後儲存位置變了',
			'download.relocation.diagNoAccess' => '應用程式沒有讀取這個位置的權限。授予「所有檔案存取權」後再檢查一次。',
			'download.relocation.diagNoAccessShort' => '沒有讀取該位置的權限',
			'download.relocation.diagFolder' => ({required Object folder}) => '資料夾「${folder}」已經不存在了。',
			'download.relocation.diagFolderShort' => ({required Object folder}) => '資料夾「${folder}」已不存在',
			'download.relocation.diagFile' => ({required Object name}) => '資料夾還在，但裡面沒有「${name}」。',
			'download.relocation.diagFileShort' => '原資料夾裡沒有它',
			'download.relocation.diagCandidates' => '在那個資料夾裡找到了像是它的（可能被改了名）：',
			'download.relocation.diagNoCandidates' => '那個資料夾裡沒有大小相同的檔案。',
			'download.relocation.useThis' => '就是它',
			'download.relocation.fixPath' => '修復路徑',
			'download.relocation.checkAgain' => '再檢查一次',
			'download.relocation.grantPermission' => '授予權限',
			'download.relocation.locate' => '去其他資料夾找…',
			'download.relocation.deleteRecord' => '刪除記錄',
			'download.relocation.locateNotFound' => '那個資料夾裡沒有這項下載的檔案',
			'download.relocation.located' => '已找到，記錄已指向新位置',
			'download.relocation.stillMissing' => '仍然找不到',
			'download.relocation.downloadedOn' => ({required Object date}) => '下載於 ${date}',
			'download.relocation.galleryImages' => ({required Object count}) => '${count} 張圖',
			'download.relocation.unfinishedDownloading' => ({required Object percent}) => '下載中 ${percent}%：先暫停，已下的部分一起搬，搬完自動繼續',
			'download.relocation.unfinishedPending' => '等待下載：搬完重新排隊',
			'download.relocation.unfinishedPaused' => ({required Object percent}) => '已暫停於 ${percent}%：已下的部分一起搬，搬完仍保持暫停',
			'download.relocation.unfinishedFailed' => '下載失敗：已下的部分一起搬',
			'download.relocation.noDataYet' => '還沒有下載任何內容，只改儲存位置',
			'download.relocation.missingGroup' => ({required Object count}) => '找不到檔案的 ${count} 項',
			'download.relocation.missingSkip' => '不處理',
			'download.relocation.missingRedownload' => '重新下載到目標位置',
			'download.relocation.missingRemove' => '移除記錄',
			'download.relocation.missingRemoveVolumeNote' => ({required Object count}) => '其中 ${count} 項所在的儲存空間未連接，不會被移除',
			'download.relocation.failedGroup' => ({required Object count}) => '下載失敗的 ${count} 項',
			'download.relocation.failedMoveOnly' => '只移動',
			'download.relocation.failedMoveAndRetry' => '移動後重新下載',
			'download.relocation.failedRemove' => '移除任務',
			'download.relocation.failedRemoveNote' => '會一併刪除已下載的半截檔案',
			'download.relocation.execute' => '執行',
			'download.relocation.actionWillRedownload' => '將重新下載到目標位置',
			'download.relocation.actionWillRemove' => '將移除這條記錄',
			'download.relocation.actionWillKeep' => '儲存空間未連接，保留不移除',
			'download.relocation.actionWillRetry' => '移動後重新下載',
			'download.relocation.actionWillRemoveTask' => '將移除任務',
			'download.relocation.statRedownload' => '重新下載',
			'download.relocation.statRemoved' => '已移除',
			'download.relocation.sectionRedownloaded' => '已開始重新下載',
			'download.relocation.sectionRedownloadFailed' => '沒能開始重新下載',
			'download.relocation.redownloadFailedHint' => '多半是下載連結已失效（作品被刪除或設為私密），可以稍後在下載列表中重試。',
			'download.relocation.sectionRemoved' => '已移除',
			'download.relocation.sectionKept' => '保留（儲存空間未連接）',
			'download.relocation.redownload' => '重新下載',
			'download.relocation.redownloadStarted' => '已開始重新下載',
			'download.relocation.redownloadNotStarted' => '沒能開始重新下載',
			'download.relocation.diagFileShortWithCandidates' => '原資料夾裡有大小相同的檔案，可能被改了名',
			'download.relocation.cleanupMenu' => '清理失效記錄…',
			'download.relocation.cleanupScanning' => ({required Object done, required Object total}) => '正在檢查 ${done}/${total}',
			'download.relocation.cleanupTitle' => '清理失效記錄',
			'download.relocation.cleanupNone' => ({required Object count}) => '檢查了 ${count} 項已完成的下載，檔案都在。',
			'download.relocation.statChecked' => '已檢查',
			'download.relocation.statMissing' => '找不到',
			'download.relocation.statKeep' => '建議保留',
			'download.relocation.cleanupGroupGone' => '檔案已不在',
			'download.relocation.cleanupGroupRecoverable' => '可能還能找回',
			'download.relocation.cleanupRecoverableHint' => '儲存空間未連接、沒有權限、或可能被改了名，預設不選。點開單項可查看詳情並找回。',
			'download.relocation.selectAll' => '全選',
			'download.relocation.selectNone' => '全不選',
			'download.relocation.removeSelected' => ({required Object count}) => '移除所選（${count}）',
			'download.relocation.redownloadSelected' => ({required Object count}) => '重新下載所選（${count}）',
			'download.relocation.processing' => ({required Object done, required Object total}) => '正在處理 ${done}/${total}',
			'download.relocation.cleanupRemoved' => ({required Object count}) => '已移除 ${count} 條記錄',
			'download.relocation.cleanupRedownloaded' => ({required Object count}) => '已開始重新下載 ${count} 項',
			'download.relocation.tapForDetail' => '查看詳情',
			'download.relocation.deleteRecordFailed' => '刪除記錄失敗，請稍後再試',
			'download.relocation.sectionNotAttempted' => '未處理（已停止，原樣未動）',
			'download.relocation.unexpectedError' => ({required Object message}) => '中途出錯停止：${message}。已移動的項目都是完整的。',
			'download.category.manageTitle' => '管理分類',
			'download.category.label' => '分類',
			'download.category.uncategorized' => '未分類',
			'download.category.manage' => '管理',
			'download.category.createShortcut' => '新建',
			'download.category.newCategoryHint' => '新分類名稱',
			'download.category.createSuccess' => '分類已建立',
			'download.category.createFailed' => '建立分類失敗',
			'download.category.nameEmpty' => '分類名稱不能為空',
			'download.category.emptyHint' => '還沒有分類，新建一個來整理你的下載。',
			'download.category.moveTo' => '移至分類',
			'download.category.moveToWithCount' => ({required Object count}) => '移動 ${count} 項到…',
			'download.category.moveSuccess' => ({required Object title}) => '已移至「${title}」',
			'download.category.moveToUncategorizedSuccess' => '已移至「未分類」',
			'download.category.moveFailed' => '移動失敗',
			'download.category.renameTitle' => '重新命名分類',
			'download.category.renameHint' => '輸入分類名稱',
			'download.category.renameSuccess' => '已重新命名',
			'download.category.renameFailed' => '重新命名失敗',
			'download.category.deleteTitle' => '刪除分類',
			'download.category.deleteConfirm' => ({required Object title, required Object count}) => '刪除分類「${title}」？該分類下的 ${count} 項內容將移到「未分類」，檔案不會被刪除。',
			'download.category.deleteSuccess' => '分類已刪除',
			'download.category.deleteFailed' => '刪除分類失敗',
			'download.location.sectionTitle' => '儲存位置',
			'download.location.behaviorSection' => '下載行為',
			'download.location.namingSection' => '檔案命名',
			'download.location.advancedSection' => '進階',
			'download.location.advancedSubtitle' => '寫入診斷等工具',
			'download.location.volumeInternal' => '內部儲存空間',
			'download.location.volumeSdCard' => 'SD 卡',
			'download.location.volumeExternalDrive' => '外接磁碟',
			'download.location.appSpace' => '應用程式專屬空間',
			'download.location.downloadsFolder' => '下載',
			'download.location.askEveryTime' => '每次詢問',
			'download.location.askEveryTimeDesc' => ({required Object location}) => '每次下載時選擇儲存位置；批次下載存到 ${location}',
			'download.location.firstDownloadNotice' => ({required Object location}) => '已開始下載，檔案存到「${location}」，可在下載設定中更改',
			'download.location.freeSpace' => ({required Object size}) => '剩餘 ${size}',
			'download.location.statusWritable' => '可寫入',
			'download.location.statusNeedsPermission' => '需要授權',
			'download.location.statusFallback' => '已暫時改存',
			'download.location.statusLowSpace' => '空間不足',
			'download.location.statusChecking' => '檢查中',
			'download.location.grant' => '授權',
			'download.location.fix' => '修復',
			'download.location.changeLocation' => '變更位置',
			'download.location.openInFileManager' => '在檔案管理器中開啟',
			'download.location.moreActions' => '更多',
			'download.location.copyPath' => '複製路徑',
			'download.location.pathCopied' => '已複製路徑',
			'download.location.manualInput' => '手動輸入路徑（進階）',
			'download.location.restoreDefault' => '還原預設',
			'download.location.runDiagnostics' => '執行診斷',
			'download.location.restoredDefault' => '已還原預設位置',
			'download.location.sheetTitle' => '選擇下載位置',
			'download.location.chooseOtherFolder' => '選擇其他資料夾…',
			'download.location.chooseOtherFolderDesc' => '用系統檔案選擇器挑一個',
			'download.location.optionRecommendedDesc' => '推薦 · 無需授權',
			'download.location.optionRecommendedLegacyDesc' => '推薦 · 需要儲存權限',
			'download.location.optionAppPrivateDesc' => '解除安裝時刪除 · 相簿看不到',
			'download.location.optionRemovableDesc' => '需要「所有檔案存取權」',
			'download.location.optionDesktopDownloadsDesc' => '推薦 · 系統的下載資料夾',
			'download.location.optionAskEveryTimeDesc' => '每次下載時挑一個資料夾',
			'download.location.current' => '目前',
			'download.location.fallbackBanner' => '上次下載暫時存到了應用程式空間，因為選定的資料夾暫時無法使用。',
			'download.location.fallbackReasonPermission' => '缺少儲存權限',
			'download.location.fallbackReasonVolumeMissing' => '儲存裝置沒有連接',
			'download.location.fallbackReasonCannotCreate' => '無法建立資料夾',
			'download.location.fallbackReasonNotWritable' => '資料夾無法寫入',
			'download.location.fallbackDetail' => ({required Object reason}) => '已暫時改存：${reason}',
			'download.location.errorUnresolvable' => '這個位置來自雲端硬碟或其他 App，無法直接寫入。請選擇手機儲存空間或 SD 卡裡的資料夾。',
			'download.location.errorNotWritable' => '這個資料夾無法寫入（唯讀、受系統保護或已中斷連線），位置沒有變更。',
			'download.location.errorVolumeMissing' => '找不到這個儲存裝置（已移除或沒有連接），位置沒有變更。',
			'download.location.permissionTitle' => '需要授權',
			'download.location.permissionAllFiles' => '要寫到這個資料夾需開啟「所有檔案存取權」，不想開可改用「下載 › LoveIwara」。',
			'download.location.permissionLegacy' => '要寫到這個資料夾需要儲存權限，不想開可改用應用程式專屬空間。',
			'download.location.useDownloadsInstead' => '改用 下載 › LoveIwara',
			'download.location.useAppSpaceInstead' => '改用應用程式專屬空間',
			'download.location.goToSettings' => '去授權',
			'download.location.permissionDenied' => '沒有取得權限，位置沒有變更。',
			'download.location.checking' => '正在檢查這個位置…',
			'download.location.confirmTitle' => '改用這個位置？',
			'download.location.confirmFree' => ({required Object size}) => '剩餘空間 ${size}',
			'download.location.confirmOutside' => ({required Object count}) => '有 ${count} 項已下載內容還在舊位置',
			'download.location.confirmOutsideDesc' => '之後的下載會存到新位置。已經下載的內容要怎麼處理？',
			'download.location.moveThem' => '搬過去',
			'download.location.keepThem' => '保留在原處',
			'download.location.decideLater' => '之後再說',
			'download.location.useThisLocation' => '使用這個位置',
			'download.location.locationChanged' => '下載位置已變更',
			'download.location.manualTitle' => '手動輸入路徑',
			'download.location.manualLabel' => '資料夾路徑',
			'download.location.manualHint' => '例如 /storage/emulated/0/Download/LoveIwara',
			'download.location.manualSubmit' => '檢查並使用',
			'download.location.manualEmpty' => '請輸入路徑',
			'download.location.manualNotAbsolute' => '請輸入完整的絕對路徑',
			'download.location.fixStillFailing' => '這個位置仍然無法使用，請換一個。',
			'download.location.fixed' => '位置已恢復正常',
			'download.maxConcurrentDownloads' => '最大同時下載數',
			'download.maxConcurrentDownloadsDesc' => '同時進行下載的任務數量（1-5）',
			'download.stillInDevelopment' => '開發中',
			'download.saveToAppDirectory' => '儲存到應用程式目錄',
			'download.alreadyDownloadedWithQuality' => '已有相同清晰度的任務，是否繼續下載？',
			'download.alreadyDownloadedWithQualities' => ({required Object qualities}) => '此視頻已有${qualities}清晰度的任務，是否繼續下載？',
			'download.otherQualities' => '其他清晰度',
			'download.batchDownload.title' => '批量下載',
			'download.batchDownload.downloadTaskAlreadyRunning' => '任務正在運行中，請稍候',
			'download.batchDownload.userCancelled' => '用戶取消',
			'download.batchDownload.failedToGetVideoInfo' => '無法獲取影片資訊',
			'download.batchDownload.failedToGetVideoSource' => '無法獲取影片源',
			'download.batchDownload.failedToGetGalleryInfo' => '無法獲取圖庫資訊',
			'download.batchDownload.galleryNoImages' => '圖庫中沒有圖片',
			'download.batchDownload.failedToGetSavePath' => '無法獲取保存路徑',
			'download.batchDownload.batchDownloadFailedWithException' => ({required Object exception}) => '批量下載失敗: ${exception}',
			'download.batchDownload.selectQuality' => '選擇清晰度',
			'download.batchDownload.downloading' => '下載中',
			'download.batchDownload.downloadResult' => '下載結果',
			'download.batchDownload.selectedVideosCount' => ({required Object count}) => '已選擇 ${count} 個影片',
			'download.batchDownload.selectedGalleriesCount' => ({required Object count}) => '已選擇 ${count} 個圖庫',
			'download.batchDownload.qualityNote' => '如果所選清晰度不可用，將使用最佳可用清晰度',
			'download.batchDownload.progress' => ({required Object current, required Object total}) => '處理中 ${current}/${total}',
			'download.batchDownload.queued' => '已入隊',
			'download.batchDownload.success' => '成功',
			'download.batchDownload.skipped' => '跳過',
			'download.batchDownload.failed' => '失敗',
			'download.batchDownload.failureDetails' => '失敗詳情',
			'download.batchDownload.reasonPrivateVideo' => '私人影片',
			'download.batchDownload.reasonAlreadyExists' => '任務已存在',
			'download.batchDownload.reasonNoSource' => '無下載源',
			'download.batchDownload.reasonNoSavePath' => '無法取得儲存路徑',
			'download.batchDownload.reasonOther' => '其他錯誤',
			'download.batchDownload.startDownload' => '開始下載',
			'downloadNotifications.completedTitle' => '下載完成',
			'downloadNotifications.failedTitle' => '下載失敗',
			'downloadNotifications.completedBody' => ({required Object name}) => '${name} 下載成功',
			'downloadNotifications.failedBody' => ({required Object name}) => '${name} 下載失敗',
			'downloadNotifications.completedToast' => ({required Object name}) => '${name} 已下載完成',
			'downloadNotifications.failedToast' => ({required Object name}) => '${name} 下載失敗',
			'downloadNotifications.savedToFolder' => ({required Object dir}) => '已儲存到 ${dir}',
			'downloadNotifications.savedAsRenamed' => ({required Object name}) => '已儲存為 ${name}（原位置已有同名檔案）',
			'downloadNotifications.savedToAppFolder' => ({required Object target, required Object reason}) => '已儲存到應用程式資料夾 — 無法寫入 ${target}（${reason}）',
			'downloadNotifications.viewFolder' => '查看資料夾',
			'downloadNotifications.fixInSettings' => '前往設定修復',
			'downloadNotifications.channelName' => '下載狀態',
			'downloadNotifications.channelDescription' => '下載完成與失敗的通知',
			'downloadNotifications.progressChannelName' => '下載進度',
			'downloadNotifications.progressChannelDescription' => '有下載在進行時常駐顯示，確保關閉螢幕或切到其他應用時下載不中斷',
			'downloadNotifications.ongoingTitle' => ({required Object count}) => '正在下載 ${count} 項',
			'downloadNotifications.ongoingQueued' => ({required Object count}) => '${count} 項等待中',
			'favorite.errors.addFailed' => '追加失敗',
			'favorite.errors.addSuccess' => '追加成功',
			'favorite.errors.deleteFolderFailed' => '刪除資料夾失敗',
			'favorite.errors.deleteFolderSuccess' => '刪除資料夾成功',
			'favorite.errors.folderNameCannotBeEmpty' => '資料夾名稱不能為空',
			'favorite.add' => '追加',
			'favorite.addSuccess' => '追加成功',
			'favorite.addFailed' => '追加失敗',
			'favorite.remove' => '刪除',
			'favorite.removeSuccess' => '刪除成功',
			'favorite.removeFailed' => '刪除失敗',
			'favorite.removeConfirmation' => '確定要刪除這個項目嗎？',
			'favorite.removeConfirmationSuccess' => '項目已從收藏夾中刪除',
			'favorite.removeConfirmationFailed' => '刪除項目失敗',
			'favorite.createFolderSuccess' => '資料夾建立成功',
			'favorite.createFolderFailed' => '建立資料夾失敗',
			'favorite.createFolder' => '建立資料夾',
			'favorite.enterFolderName' => '輸入資料夾名稱',
			'favorite.enterFolderNameHere' => '在此輸入資料夾名稱...',
			'favorite.create' => '建立',
			'favorite.items' => '項目',
			'favorite.newFolderName' => '新資料夾',
			'favorite.searchFolders' => '搜尋資料夾...',
			'favorite.searchItems' => '搜尋項目...',
			'favorite.createdAt' => '建立時間',
			'favorite.myFavorites' => '我的收藏',
			'favorite.deleteFolderTitle' => '刪除資料夾',
			'favorite.deleteFolderConfirmWithTitle' => ({required Object title}) => '確定要刪除 ${title} 資料夾嗎？',
			'favorite.removeItemTitle' => '刪除項目',
			'favorite.removeItemConfirmWithTitle' => ({required Object title}) => '確定要刪除 ${title} 項目嗎？',
			'favorite.removeItemSuccess' => '項目已從收藏夾中刪除',
			'favorite.removeItemFailed' => '刪除項目失敗',
			'favorite.localizeFavorite' => '本機收藏',
			'favorite.editFolderTitle' => '編輯資料夾',
			'favorite.editFolderSuccess' => '資料夾更新成功',
			'favorite.editFolderFailed' => '資料夾更新失敗',
			'favorite.searchTags' => '搜尋標籤',
			'favorite.noTagsInFolder' => '本收藏夾內的作品還沒有標籤',
			'favorite.tagFilterMatchAll' => '僅顯示同時包含全部所選標籤的作品',
			'favorite.clearSelectedTags' => '清除已選標籤',
			'favorite.selectedTagCount' => ({required Object count}) => '已選 ${count} 個',
			'favorite.noMatchingTags' => '沒有符合的標籤',
			'translation.currentService' => '目前服務',
			'translation.testConnection' => '測試連接',
			'translation.testConnectionSuccess' => '測試連線成功',
			'translation.testConnectionFailed' => '測試連線失敗',
			'translation.testConnectionFailedWithMessage' => ({required Object message}) => '測試連線失敗: ${message}',
			'translation.translation' => '翻譯',
			'translation.needVerification' => '需要驗證',
			'translation.needVerificationContent' => '請先透過連接測試才能啟用AI翻譯',
			'translation.confirm' => '確定',
			'translation.disclaimer' => '使用須知',
			'translation.riskWarning' => '風險提示',
			'translation.dureToRisk1' => '由於評論等文字為使用者生成，可能包含違反AI服務商內容政策的內容',
			'translation.dureToRisk2' => '不當內容可能導致API金鑰封禁或服務終止',
			'translation.operationSuggestion' => '操作建議',
			'translation.operationSuggestion1' => '1. 使用前請嚴格審核待翻譯內容',
			'translation.operationSuggestion2' => '2. 避免翻譯涉及暴力、成人等敏感內容',
			'translation.apiConfig' => 'API設定',
			'translation.modifyConfigWillAutoCloseAITranslation' => '修改配置將自動關閉AI翻譯，需重新測試後打開',
			'translation.apiAddress' => 'API地址',
			'translation.modelName' => '模型名稱',
			'translation.modelNameHintText' => '例如：gpt-4-turbo',
			'translation.maxTokens' => '最大Token數',
			'translation.maxTokensHintText' => '例如：32000',
			'translation.temperature' => '溫度係數',
			'translation.temperatureHintText' => '0.0-2.0',
			'translation.clickTestButtonToVerifyAPIConnection' => '點擊測試按鈕驗證API連接有效性',
			'translation.requestPreview' => '請求預覽',
			'translation.enableAITranslation' => 'AI翻譯',
			'translation.enabled' => '已啟用',
			'translation.disabled' => '已停用',
			'translation.testing' => '測試中...',
			'translation.testNow' => '立即測試',
			'translation.connectionStatus' => '連接狀態',
			'translation.success' => '成功',
			'translation.failed' => '失敗',
			'translation.information' => '資訊',
			'translation.viewRawResponse' => '查看原始響應',
			'translation.pleaseCheckInputParametersFormat' => '請檢查輸入參數格式',
			'translation.pleaseFillInAPIAddressModelNameAndKey' => '請填寫API地址、模型名稱和金鑰',
			'translation.pleaseFillInValidConfigurationParameters' => '請填寫有效的配置參數',
			'translation.pleaseCompleteConnectionTest' => '請完成連接測試',
			'translation.notConfigured' => '未配置',
			'translation.apiEndpoint' => 'API端點',
			'translation.configuredKey' => '已配置金鑰',
			'translation.notConfiguredKey' => '未配置金鑰',
			'translation.authenticationStatus' => '認證狀態',
			'translation.thisFieldCannotBeEmpty' => '此欄位不能為空',
			'translation.apiKey' => 'API金鑰',
			'translation.apiKeyCannotBeEmpty' => 'API金鑰不能為空',
			'translation.range' => '範圍',
			'translation.pleaseEnterValidNumber' => '請輸入有效數字',
			'translation.mustBeGreaterThan' => '必須大於',
			'translation.invalidAPIResponse' => '無效的API響應',
			'translation.connectionFailedForMessage' => ({required Object message}) => '連線失敗: ${message}',
			'translation.aiTranslationNotEnabledHint' => 'AI翻譯未啟用，請在設定中啟用',
			'translation.goToSettings' => '前往設定',
			'translation.disableAITranslation' => '停用AI翻譯',
			'translation.currentValue' => '現在值',
			'translation.configureTranslationStrategy' => '配置翻譯策略',
			'translation.advancedSettings' => '高級設定',
			'translation.translationPrompt' => '翻譯提示詞',
			'translation.promptHint' => '請輸入翻譯提示詞,使用[TL]作為目標語言的占位符',
			'translation.promptHelperText' => '提示詞必須包含[TL]作為目標語言的占位符',
			'translation.promptMustContainTargetLang' => '提示詞必須包含[TL]占位符',
			'translation.aiTranslationWillBeDisabled' => 'AI翻譯將被自動關閉',
			'translation.aiTranslationWillBeDisabledDueToConfigChange' => '由於修改了基礎配置,AI翻譯將被自動關閉',
			'translation.aiTranslationWillBeDisabledDueToPromptChange' => '由於修改了翻譯提示詞,AI翻譯將被自動關閉',
			'translation.aiTranslationWillBeDisabledDueToParamChange' => '由於修改了參數配置,AI翻譯將被自動關閉',
			'translation.onlyOpenAIAPISupported' => '目前僅支援OpenAI相容的API格式（application/json請求體格式）',
			'translation.streamingTranslation' => '流式翻譯',
			'translation.streamingTranslationSupported' => '支援流式翻譯',
			'translation.streamingTranslationNotSupported' => '不支援流式翻譯',
			'translation.streamingTranslationDescription' => '流式翻譯可以在翻譯過程中即時顯示結果，提供更好的使用者體驗',
			'translation.baseUrlInputHelperText' => '當以#結尾時，將以輸入的URL作為實際請求地址',
			'translation.usingFullUrlWithHash' => '使用完整URL（以#結尾）',
			'translation.currentActualUrl' => ({required Object url}) => '目前實際URL: ${url}',
			'translation.urlEndingWithHashTip' => 'URL以#結尾時，將以輸入的URL作為實際請求地址',
			'translation.streamingTranslationWarning' => '注意：此功能需要API服務支援流式傳輸，部分模型可能不支援',
			'translation.translationService' => '翻譯服務',
			'translation.translationServiceDescription' => '選擇您偏好的翻譯服務',
			'translation.googleTranslation' => 'Google 翻譯',
			'translation.googleTranslationDescription' => '免費的線上翻譯服務，支援多種語言',
			'translation.aiTranslation' => 'AI 翻譯',
			'translation.aiTranslationDescription' => '基於大語言模型的智慧翻譯服務',
			'translation.deeplxTranslation' => 'DeepLX 翻譯',
			'translation.deeplxTranslationDescription' => 'DeepL 翻譯的開源實現，提供高品質翻譯',
			'translation.googleTranslationFeatures' => '特性',
			'translation.freeToUse' => '免費使用',
			'translation.freeToUseDescription' => '無需配置，開箱即用',
			'translation.fastResponse' => '快速響應',
			'translation.fastResponseDescription' => '翻譯速度快，延遲低',
			'translation.stableAndReliable' => '穩定可靠',
			'translation.stableAndReliableDescription' => '基於Google官方API',
			'translation.enabledDefaultService' => '已啟用 - 預設翻譯服務',
			'translation.notEnabled' => '未啟用',
			'translation.deeplxTranslationService' => 'DeepLX 翻譯服務',
			'translation.deeplxDescription' => 'DeepLX 是 DeepL 翻譯的開源實現，支援 Free、Pro 和 Official 三種端點模式',
			'translation.serverAddress' => '伺服器地址',
			'translation.serverAddressHint' => 'https://api.deeplx.org',
			'translation.serverAddressHelperText' => 'DeepLX 伺服器的基礎地址',
			'translation.endpointType' => '端點類型',
			'translation.freeEndpoint' => 'Free - 免費端點，可能有頻率限制',
			'translation.proEndpoint' => 'Pro - 需要 dl_session，更穩定',
			'translation.officialEndpoint' => 'Official - 官方 API 格式',
			_ => null,
		} ?? switch (path) {
			'translation.finalRequestUrl' => '最終請求URL',
			'translation.apiKeyOptional' => 'API Key (可選)',
			'translation.apiKeyOptionalHint' => '用於訪問受保護的 DeepLX 服務',
			'translation.apiKeyOptionalHelperText' => '某些 DeepLX 服務需要 API Key 進行身份驗證',
			'translation.dlSession' => 'DL Session',
			'translation.dlSessionHint' => 'Pro 模式需要的 dl_session 參數',
			'translation.dlSessionHelperText' => 'Pro 端點必需的工作階段參數，從 DeepL Pro 帳戶獲取',
			'translation.proModeRequiresDlSession' => 'Pro 模式需要填寫 dl_session',
			'translation.clickTestButtonToVerifyDeepLXAPI' => '點擊測試按鈕驗證 DeepLX API 連接',
			'translation.enableDeepLXTranslation' => '啟用 DeepLX 翻譯',
			'translation.deepLXTranslationWillBeDisabled' => 'DeepLX翻譯將因配置更改而被停用',
			'translation.translatedResult' => '翻譯結果',
			'translation.testSuccess' => '測試成功',
			'translation.pleaseFillInDeepLXServerAddress' => '請填寫DeepLX伺服器地址',
			'translation.invalidAPIResponseFormat' => '無效的API響應格式',
			'translation.translationServiceReturnedError' => '翻譯服務返回錯誤或空結果',
			'translation.connectionFailed' => '連線失敗',
			'translation.translationFailed' => '翻譯失敗',
			'translation.aiTranslationFailed' => 'AI翻譯失敗',
			'translation.deeplxTranslationFailed' => 'DeepLX翻譯失敗',
			'translation.aiTranslationTestFailed' => 'AI翻譯測試失敗',
			'translation.deeplxTranslationTestFailed' => 'DeepLX翻譯測試失敗',
			'translation.streamingTranslationTimeout' => '流式翻譯超時，強制關閉資源',
			'translation.translationRequestTimeout' => '翻譯請求超時',
			'translation.streamingTranslationDataTimeout' => '流式翻譯接收資料超時',
			'translation.dataReceptionTimeout' => '接收資料超時',
			'translation.streamDataParseError' => '解析流資料時出錯',
			'translation.streamingTranslationFailed' => '流式翻譯失敗',
			'translation.fallbackTranslationFailed' => '降級到普通翻譯也失敗',
			'translation.translationSettings' => '翻譯設定',
			'translation.enableGoogleTranslation' => '啟用 Google 翻譯',
			'translation.thinking' => '思考中…',
			'translation.thoughtProcess' => '思考過程',
			'translation.modelCompatibility' => '模型相容性',
			'translation.modelCompatibilityDescription' => '為推理模型(o1/o3、DeepSeek-R1、QwQ 等)等當代模型適配請求參數',
			'translation.reasoningModel' => '推理模型',
			'translation.reasoningModelDescription' => '適用於 o1/o3、DeepSeek-R1、QwQ 等：將提示詞併入使用者訊息、不下發 temperature、改用 max_completion_tokens',
			'translation.useMaxCompletionTokens' => '使用 max_completion_tokens',
			'translation.useMaxCompletionTokensDescription' => '新版 OpenAI 端點已棄用 max_tokens，需改用 max_completion_tokens',
			'translation.sendTemperature' => '下發 temperature',
			'translation.sendTemperatureDescription' => '對於拒絕 temperature 參數的模型(多數推理模型)請關閉',
			'translation.showReasoningProcess' => '顯示思考過程',
			'translation.showReasoningProcessDescription' => '在翻譯彈窗中以可折疊形式展示推理模型的思考過程',
			'translation.provider' => '服務商',
			'translation.providerOpenAI' => 'OpenAI（及相容端點）',
			'translation.providerAnthropic' => 'Anthropic（Claude）',
			'translation.providerGoogle' => 'Google（Gemini）',
			'translation.multiProviderHint' => '透過 dartantic_ai SDK 支援 OpenAI（及一切 OpenAI 相容端點）、Anthropic 與 Google',
			'translation.baseUrlOptionalHelperText' => '可選。留空使用該服務商預設端點；OpenAI 相容端點/中轉請填寫',
			'translation.defaultEndpoint' => '預設端點',
			'translation.providerPreset' => '服務商預設',
			'translation.selectProviderPreset' => '選擇預設',
			'translation.presetCustom' => '自訂',
			'translation.presetApplied' => ({required Object name}) => '已套用預設：${name}',
			'translation.presetNames.openai' => 'OpenAI (GPT-4o / GPT-4.1)',
			'translation.presetNames.openaiReasoning' => 'OpenAI 推理 (o1 / o3 / o4)',
			'translation.presetNames.anthropic' => 'Anthropic Claude',
			'translation.presetNames.anthropicReasoning' => 'Anthropic Claude 推理 (extended thinking)',
			'translation.presetNames.gemini' => 'Google Gemini (原生)',
			'translation.presetNames.geminiReasoning' => 'Google Gemini 推理 (thinking)',
			'translation.presetNames.deepseek' => 'DeepSeek (deepseek-chat)',
			'translation.presetNames.deepseekReasoner' => 'DeepSeek 推理 (deepseek-reasoner / R1)',
			'translation.presetNames.siliconflow' => 'SiliconFlow 矽基流動',
			'translation.presetNames.zhipu' => '智譜 GLM',
			'translation.fetchModelList' => '取得模型清單',
			'translation.fetchingModels' => '取得中…',
			'translation.selectModel' => '選擇模型',
			'translation.searchModel' => '搜尋模型',
			'translation.noModelsFound' => '未找到模型',
			'mediaPlayer.videoPlayerError' => '影片播放器錯誤',
			'mediaPlayer.videoLoadFailed' => '影片載入失敗',
			'mediaPlayer.videoCodecNotSupported' => '影片編解碼器不支援',
			'mediaPlayer.networkConnectionIssue' => '網路連線問題',
			'mediaPlayer.insufficientPermission' => '權限不足',
			'mediaPlayer.unsupportedVideoFormat' => '不支援的影片格式',
			'mediaPlayer.retry' => '重試',
			'mediaPlayer.externalPlayer' => '外部播放器',
			'mediaPlayer.detailedErrorInfo' => '詳細錯誤資訊',
			'mediaPlayer.format' => '格式',
			'mediaPlayer.suggestion' => '建議',
			'mediaPlayer.androidWebmCompatibilityIssue' => 'Android裝置對WEBM格式支援有限，建議使用外部播放器或下載支援WEBM的播放器應用',
			'mediaPlayer.currentDeviceCodecNotSupported' => '目前裝置不支援此影片格式的編解碼器',
			'mediaPlayer.checkNetworkConnection' => '請檢查網路連線後重試',
			'mediaPlayer.appMayLackMediaPermission' => '應用可能缺少必要的媒體播放權限',
			'mediaPlayer.tryOtherVideoPlayer' => '請嘗試使用其他影片播放器',
			'mediaPlayer.unrecognizedVideoFormat' => '無法識別的影片檔案',
			'mediaPlayer.unrecognizedVideoFormatSuggestion' => '可能是連結已失效，或回傳的根本不是影片。請重試，或用其他應用程式開啟。',
			'mediaPlayer.accessDenied' => '伺服器拒絕了這次存取（403）',
			'mediaPlayer.accessDeniedSuggestion' => '播放連結多半已經過期。點「重試」重新取一次，或用其他應用程式開啟。',
			'mediaPlayer.mute' => '靜音',
			'mediaPlayer.unmute' => '取消靜音',
			'mediaPlayer.video' => '影片',
			'mediaPlayer.serverSelector' => 'CDN 伺服器選擇',
			'mediaPlayer.serverSelectorDescription' => '選擇延遲最低的伺服器以獲得最佳播放體驗',
			'mediaPlayer.retestSpeed' => '重新測速',
			'mediaPlayer.waitingForSpeedTest' => '等待測速',
			'mediaPlayer.testingSpeed' => '測速中...',
			'mediaPlayer.testFailed' => '測速失敗',
			'mediaPlayer.loadingServerList' => '正在加載伺服器列表...',
			'mediaPlayer.noAvailableServers' => '暫無可用伺服器',
			'mediaPlayer.refreshServerList' => '刷新伺服器列表',
			'mediaPlayer.cannotGetSource' => '無法獲取當前播放源',
			'mediaPlayer.switchedToServer' => ({required Object serverName}) => '已切換到伺服器: ${serverName}',
			'mediaPlayer.serverCount' => ({required Object count}) => '共 ${count} 個伺服器',
			'mediaPlayer.statusCode' => ({required Object code}) => '狀態碼: ${code}',
			'mediaPlayer.connectionFailed' => '連接失敗',
			'mediaPlayer.connectionTimeout' => '連接超時',
			'mediaPlayer.networkError' => '網絡錯誤',
			'mediaPlayer.sslError' => 'SSL證書錯誤',
			'mediaPlayer.testCompleted' => '測速完成',
			'mediaPlayer.local' => '本地',
			'mediaPlayer.unknown' => '未知',
			'mediaPlayer.localVideoPathEmpty' => '本地影片路徑為空',
			'mediaPlayer.localVideoFileNotExists' => ({required Object path}) => '本地影片檔案不存在: ${path}',
			'mediaPlayer.unableToPlayLocalVideo' => ({required Object error}) => '無法播放本地影片: ${error}',
			'mediaPlayer.unableToPlayNasVideo' => ({required Object error}) => '無法播放 NAS 上的影片：${error}',
			'mediaPlayer.dropVideoFileHere' => '拖放影片檔案至此處播放',
			'mediaPlayer.supportedFormats' => '支援格式: MP4, MKV, AVI, MOV, WEBM 等',
			'mediaPlayer.noSupportedVideoFile' => '未找到支援的影片檔案',
			'mediaPlayer.imageLoadFailed' => '圖片載入失敗',
			'mediaPlayer.unsupportedImageFormat' => '不支援的圖片格式',
			'mediaPlayer.tryOtherViewer' => '請嘗試使用其他檢視器',
			'mediaPlayer.retryingOpenVideoLink' => '影片連結開啟失敗，重試中',
			'mediaPlayer.decoderOpenFailedWithSuggestion' => ({required Object event}) => '無法載入解碼器: ${event}，可在播放器設定切換為軟解，並重新進入頁面嘗試',
			'mediaPlayer.videoLoadErrorWithDetail' => ({required Object event}) => '影片載入錯誤: ${event}',
			'mediaPlayer.playbackFailureDiagnosticsHint' => '多次播放失敗，建議前往 設定 > 診斷與回饋 匯出日誌回報',
			'mediaPlayer.openSettingsAction' => '查看',
			'mediaPlayer.notice.semanticsPrefix' => ({required Object message}) => '播放提示：${message}',
			'mediaPlayer.notice.networkUnstable' => '請檢查網路，播放可能卡頓',
			'mediaPlayer.notice.audioTrackUnavailable' => '無法播放聲音，畫面繼續播放',
			'mediaPlayer.notice.hardwareDecodeFellBack' => '已切換為軟體解碼，可能更耗電',
			'mediaPlayer.notice.videoDecodeProblem' => '可嘗試切換畫質，畫面可能破圖',
			'mediaPlayer.notice.repeatedPlaybackProblems' => '匯出日誌回報：播放多次出錯',
			'mediaPlayer.notice.issuesSheetTitle' => '播放問題',
			'mediaPlayer.notice.issueOccurrences' => ({required Object count}) => '出現 ${count} 次',
			'mediaPlayer.notice.issueAtPosition' => ({required Object position}) => '位於 ${position}',
			'mediaPlayer.notice.noIssuesRecorded' => '暫無問題記錄',
			'mediaPlayer.notice.exportLogsAction' => '匯出日誌',
			'diagnostics.infoSectionTitle' => '診斷資訊',
			'diagnostics.appVersionLabel' => '應用版本',
			'diagnostics.memoryUsage' => ({required Object memMB}) => '記憶體使用量: ${memMB}MB',
			'diagnostics.deviceInfoUnavailable' => '無法取得裝置資訊',
			'diagnostics.secureStorageLabel' => '安全儲存',
			'diagnostics.secureStorageHealthy' => '可用',
			'diagnostics.secureStorageRecovered' => '已自癒重置（歷史資料已清除）',
			'diagnostics.secureStorageUnavailable' => '不可用（登入狀態使用降級加密保存）',
			'diagnostics.secureStoragePlatformOptOut' => '依平台策略使用本機加密（macOS 不使用系統鑰匙圈）',
			'diagnostics.secureStorageDualWrite' => '（雙寫保護已啟用）',
			'diagnostics.schemaHealthLabel' => '資料庫結構',
			'diagnostics.schemaHealthOk' => '正常',
			'diagnostics.schemaHealthRepairedNow' => '本次啟動被安全網補建（遷移未生效）',
			'diagnostics.schemaHealthRepairedBefore' => '曾被安全網補建',
			'diagnostics.logPolicySectionTitle' => '日誌策略',
			'diagnostics.configServiceUnavailable' => '設定服務未初始化，無法調整日誌策略',
			'diagnostics.enableLoggingTitle' => '啟用日誌記錄',
			'diagnostics.enableLoggingSubtitle' => '關閉後將停止新增日誌記錄',
			'diagnostics.enableLogPersistenceTitle' => '啟用日誌持久化',
			'diagnostics.enableLogPersistenceSubtitle' => '關閉後僅保留記憶體日誌，不再寫入磁碟',
			'diagnostics.minLogLevelTitle' => '最小記錄層級',
			'diagnostics.minLogLevelSubtitle' => '低於此層級的日誌將被過濾',
			'diagnostics.maxFileSizeTitle' => '單檔大小上限',
			'diagnostics.maxFileSizeSubtitle' => '達到門檻後執行輪轉',
			'diagnostics.rotatedFileCountTitle' => '主日誌輪轉檔案數',
			'diagnostics.rotatedFileCountSubtitle' => '包含目前檔案之外的保留份數',
			'diagnostics.hangFileSizeTitle' => '卡頓日誌大小上限',
			'diagnostics.hangFileSizeSubtitle' => '控制 hang_events 檔案成長',
			'diagnostics.hangRotatedFileCountTitle' => '卡頓日誌輪轉檔案數',
			'diagnostics.hangRotatedFileCountSubtitle' => '控制 hang_events 歷史保留份數',
			'diagnostics.healthSectionTitle' => '日誌健康',
			'diagnostics.refreshMetrics' => '重新整理指標',
			'diagnostics.toolsSectionTitle' => '工具',
			'diagnostics.privacyNotice' => '日誌可能包含帳號、請求參數等敏感資訊。請勿直接公開附加到 Issue，建議檢查後透過郵件傳送。',
			'diagnostics.exportLogsTitle' => '匯出日誌',
			'diagnostics.exportLogsSubtitle' => '匯出後請先檢查隱私，再傳送給開發者',
			'diagnostics.viewLogsTitle' => '查看日誌',
			'diagnostics.viewLogsSubtitle' => '即時查看應用執行日誌',
			'diagnostics.copySupportEmailTitle' => '複製日誌信箱',
			'diagnostics.reportIssueTitle' => '回報問題',
			'diagnostics.reportIssueSubtitle' => '在 GitHub 提供重現步驟（請勿附完整日誌）',
			'diagnostics.healthSummaryUnavailable' => '暫無日誌健康資料',
			'diagnostics.healthMetricsUnavailable' => '尚未採集到健康指標',
			'diagnostics.healthNoRiskIndicators' => '目前未發現風險指標',
			'diagnostics.healthAlert.flushFailureTitle' => '寫入失敗',
			'diagnostics.healthAlert.sinkDegradedTitle' => '日誌寫入已降級',
			'diagnostics.healthAlert.sinkDegradedDetail' => '檔案 sink 處於 degraded 狀態',
			'diagnostics.healthAlert.queueBacklogTitle' => '寫入佇列積壓',
			'diagnostics.healthAlert.queueBacklogDetail' => ({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (門檻=${threshold}, 可能增加記憶體占用)',
			'diagnostics.healthAlert.highFlushLatencyTitle' => '落盤延遲偏高',
			'diagnostics.healthAlert.droppedTooManyTitle' => '日誌丟棄較多',
			'diagnostics.healthAlert.droppedTooManyDetail' => ({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (門檻=${threshold})',
			'diagnostics.healthAlert.rateLimitedTitle' => '觸發限流',
			'diagnostics.healthAlert.exportFailedTitle' => '日誌匯出失敗',
			'diagnostics.healthAlert.fileNearLimitTitle' => '日誌檔案接近上限',
			'diagnostics.healthAlert.fileNearLimitDetail' => ({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (IO 輪轉壓力增加)',
			'diagnostics.toast.logServiceNotInitialized' => '日誌服務未初始化',
			'diagnostics.toast.exportSuccess' => '日誌已匯出，請檢查隱私後再透過郵件傳送',
			'diagnostics.toast.exportFailed' => ({required Object error}) => '匯出失敗: ${error}',
			'diagnostics.toast.supportEmailCopied' => '信箱已複製，請貼到郵件客戶端並附上日誌',
			'diagnostics.shareSubject' => 'LoveIwara 診斷日誌（含隱私資訊，請謹慎分享）',
			'logViewer.title' => '日誌檢視器',
			'logViewer.searchHint' => '搜尋日誌...',
			'logViewer.emptyState' => '暫無日誌',
			'logViewer.copiedToClipboard' => '已複製到剪貼簿',
			'crashRecoveryDialog.title' => '應用異常退出',
			'crashRecoveryDialog.description' => '我們偵測到應用上次異常退出。請依提示匯出診斷日誌並郵件傳送給開發者，幫助我們修復問題。',
			'crashRecoveryDialog.previousVersion' => ({required Object version}) => '上次版本: ${version}',
			'crashRecoveryDialog.previousStart' => ({required Object time}) => '上次啟動: ${time}',
			'crashRecoveryDialog.lastException' => ({required Object message}) => '最後異常: ${message}',
			'crashRecoveryDialog.lastHangRecovered' => '上次偵測到介面卡頓，已自動恢復',
			'crashRecoveryDialog.lastHangStalled' => ({required Object stalledMs}) => '上次偵測到介面可能假死，持續約 ${stalledMs}ms',
			'crashRecoveryDialog.exportGuide' => '請前往 設定 > 診斷與回饋 > 匯出日誌。',
			'crashRecoveryDialog.privacyHint' => '日誌可能包含隱私資訊，請先檢查後再透過郵件傳送至：',
			'crashRecoveryDialog.issueWarning' => '請勿將完整日誌直接公開附加在 Issue 中',
			'crashRecoveryDialog.acknowledge' => '我知道了',
			'crashRecoveryDialog.supportEmailCopied' => '信箱已複製',
			'linkInputDialog.title' => '輸入連結',
			'linkInputDialog.supportedLinksHint' => ({required Object webName}) => '支援智慧識別多個${webName}連結，並快速跳轉到應用內對應頁面(連結與其他文字之間用空格隔開)',
			'linkInputDialog.inputHint' => ({required Object webName}) => '請輸入${webName}連結',
			'linkInputDialog.validatorEmptyLink' => '請輸入連結',
			'linkInputDialog.validatorNoIwaraLink' => ({required Object webName}) => '未檢測到有效的${webName}連結',
			'linkInputDialog.multipleLinksDetected' => '檢測到多個連結，請選擇一個：',
			'linkInputDialog.notIwaraLink' => ({required Object webName}) => '不是有效的${webName}連結',
			'linkInputDialog.linkParseError' => ({required Object error}) => '連結解析出錯: ${error}',
			'linkInputDialog.unsupportedLinkDialogTitle' => '不支援的連結',
			'linkInputDialog.unsupportedLinkDialogContent' => '該連結類型目前應用無法直接打開，需要使用外部瀏覽器訪問。\n\n是否使用瀏覽器打開此連結？',
			'linkInputDialog.openInBrowser' => '用瀏覽器打開',
			'linkInputDialog.confirmOpenBrowserDialogTitle' => '確認打開瀏覽器',
			'linkInputDialog.confirmOpenBrowserDialogContent' => '即將使用外部瀏覽器打開以下連結：',
			'linkInputDialog.confirmContinueBrowserOpen' => '確定要繼續嗎？',
			'linkInputDialog.browserOpenFailed' => '無法打開連結',
			'linkInputDialog.unsupportedLink' => '不支援的連結',
			'linkInputDialog.cancel' => '取消',
			'linkInputDialog.confirm' => '用瀏覽器打開',
			'log.logManagement' => '日誌管理',
			'log.enableLogPersistence' => '持久化日誌',
			'log.enableLogPersistenceDesc' => '將日誌儲存到資料庫以便於分析問題',
			'log.logDatabaseSizeLimit' => '日誌資料庫大小上限',
			'log.logDatabaseSizeLimitDesc' => ({required Object size}) => '目前: ${size}',
			'log.exportCurrentLogs' => '匯出目前日誌',
			'log.exportCurrentLogsDesc' => '匯出當天應用日誌以幫助開發者診斷問題',
			'log.exportHistoryLogs' => '匯出歷史日誌',
			'log.exportHistoryLogsDesc' => '匯出指定日期範圍內的日誌',
			'log.exportMergedLogs' => '匯出合併日誌',
			'log.exportMergedLogsDesc' => '匯出指定日期範圍內的合併日誌',
			'log.showLogStats' => '顯示日誌統計資訊',
			'log.logExportSuccess' => '日誌匯出成功',
			'log.logExportFailed' => ({required Object error}) => '日誌匯出失敗: ${error}',
			'log.showLogStatsDesc' => '查看各種類型日誌的統計資料',
			'log.logExtractFailed' => ({required Object error}) => '獲取日誌統計失敗: ${error}',
			'log.clearAllLogs' => '清理所有日誌',
			'log.clearAllLogsDesc' => '清理所有日誌資料',
			'log.confirmClearAllLogs' => '確認清理',
			'log.confirmClearAllLogsDesc' => '確定要清理所有日誌資料嗎？此操作不可復原。',
			'log.clearAllLogsSuccess' => '日誌清理成功',
			'log.clearAllLogsFailed' => ({required Object error}) => '清理日誌失敗: ${error}',
			'log.unableToGetLogSizeInfo' => '無法獲取日誌大小資訊',
			'log.currentLogSize' => '目前日誌大小:',
			'log.logCount' => '日誌數量:',
			'log.logCountUnit' => '條',
			'log.logSizeLimit' => '大小上限:',
			'log.usageRate' => '使用率:',
			'log.exceedLimit' => '超出限制',
			'log.remaining' => '剩餘',
			'log.currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit' => '日誌空間已超出限制，建議立即清理舊日誌或增加空間限制',
			'log.currentLogSizeAlmostExceededPleaseCleanOldLogs' => '日誌空間即將用盡，建議清理舊日誌',
			'log.cleaningOldLogs' => '正在自動清理舊日誌...',
			'log.logCleaningCompleted' => '日誌清理完成',
			'log.logCleaningProcessMayNotBeCompleted' => '日誌清理過程可能未完成',
			'log.cleanExceededLogs' => '清理超出限制的日誌',
			'log.noLogsToExport' => '沒有可匯出的日誌資料',
			'log.exportingLogs' => '正在匯出日誌...',
			'log.noHistoryLogsToExport' => '尚無可匯出的歷史日誌，請先使用應用一段時間再嘗試',
			'log.selectLogDate' => '選擇日誌日期',
			'log.today' => '今天',
			'log.selectMergeRange' => '選擇合併範圍',
			'log.selectMergeRangeHint' => '請選擇要合併的日誌時間範圍',
			'log.selectMergeRangeDays' => ({required Object days}) => '最近 ${days} 天',
			'log.logStats' => '日誌統計資訊',
			'log.todayLogs' => ({required Object count}) => '今日日誌: ${count} 條',
			'log.recent7DaysLogs' => ({required Object count}) => '最近7天: ${count} 條',
			'log.totalLogs' => ({required Object count}) => '總計日誌: ${count} 條',
			'log.setLogDatabaseSizeLimit' => '設定日誌資料庫大小上限',
			'log.currentLogSizeWithSize' => ({required Object size}) => '目前日誌大小: ${size}',
			'log.warning' => '警告',
			'log.newSizeLimit' => ({required Object size}) => '新的大小限制: ${size}',
			'log.confirmToContinue' => '確定要繼續嗎？',
			'log.logSizeLimitSetSuccess' => ({required Object size}) => '日誌大小上限已設定為 ${size}',
			'emoji.recentlyUsed' => '最近使用',
			'emoji.insertedCount' => ({required Object count}) => '已插入 ${count} 個',
			'emoji.name' => '表情',
			'emoji.size' => '大小',
			'emoji.small' => '小',
			'emoji.medium' => '中',
			'emoji.large' => '大',
			'emoji.extraLarge' => '超大',
			'emoji.copyEmojiLinkSuccess' => '表情包連結已複製',
			'emoji.preview' => '表情包預覽',
			'emoji.library' => '表情包庫',
			'emoji.noEmojis' => '暫無表情包',
			'emoji.clickToAddEmojis' => '點擊右上角按鈕添加表情包',
			'emoji.addEmojis' => '添加表情包',
			'emoji.imagePreview' => '圖片預覽',
			'emoji.imageLoadFailed' => '圖片載入失敗',
			'emoji.loading' => '載入中...',
			'emoji.delete' => '刪除',
			'emoji.close' => '關閉',
			'emoji.deleteImage' => '刪除圖片',
			'emoji.confirmDeleteImage' => '確定要刪除這張圖片嗎？',
			'emoji.cancel' => '取消',
			'emoji.batchDelete' => '批次刪除',
			'emoji.confirmBatchDelete' => ({required Object count}) => '確定要刪除選中的${count}張圖片嗎？此操作不可復原。',
			'emoji.deleteSuccess' => '成功刪除',
			'emoji.addImage' => '添加圖片',
			'emoji.addImageByUrl' => '透過URL添加',
			'emoji.addImageUrl' => '添加圖片URL',
			'emoji.imageUrl' => '圖片URL',
			'emoji.enterImageUrl' => '請輸入圖片URL',
			'emoji.add' => '添加',
			'emoji.batchImport' => '批次匯入',
			'emoji.enterJsonUrlArray' => '請輸入JSON格式的URL陣列:',
			'emoji.formatExample' => '格式範例:\n["url1", "url2", "url3"]',
			'emoji.pasteJsonUrlArray' => '請貼上JSON格式的URL陣列',
			'emoji.import' => '匯入',
			'emoji.importSuccess' => ({required Object count}) => '成功匯入${count}張圖片',
			'emoji.jsonFormatError' => 'JSON格式錯誤，請檢查輸入',
			'emoji.createGroup' => '建立表情包分組',
			'emoji.groupName' => '分組名稱',
			'emoji.enterGroupName' => '請輸入分組名稱',
			'emoji.create' => '建立',
			'emoji.editGroupName' => '編輯分組名稱',
			'emoji.save' => '儲存',
			'emoji.deleteGroup' => '刪除分組',
			'emoji.confirmDeleteGroup' => '確定要刪除這個表情包分組嗎？分組內的所有圖片也會被刪除。',
			'emoji.imageCount' => ({required Object count}) => '${count}張圖片',
			'emoji.selectEmoji' => '選擇表情包',
			'emoji.noEmojisInGroup' => '該分組暫無表情包',
			'emoji.goToSettingsToAddEmojis' => '前往設定添加表情包',
			'emoji.emojiManagement' => '表情包管理',
			'emoji.manageEmojiGroupsAndImages' => '管理表情包分組和圖片',
			'emoji.uploadLocalImages' => '上傳本機圖片',
			'emoji.uploadingImages' => '正在上傳圖片',
			'emoji.uploadingImagesProgress' => ({required Object count}) => '正在上傳 ${count} 張圖片，請稍候...',
			'emoji.doNotCloseDialog' => '請不要關閉此對話框',
			'emoji.uploadSuccess' => ({required Object count}) => '成功上傳 ${count} 張圖片',
			'emoji.uploadFailed' => ({required Object count}) => '失敗 ${count} 張',
			'emoji.uploadFailedMessage' => '圖片上傳失敗，請檢查網路連接或檔案格式',
			'emoji.uploadErrorMessage' => ({required Object error}) => '上傳過程中發生錯誤: ${error}',
			'displaySettings.title' => '顯示設定',
			'displaySettings.layoutSettings' => '版面配置設定',
			'displaySettings.layoutSettingsDesc' => '自訂欄數和斷點配置',
			'displaySettings.gridLayout' => '網格版面配置',
			'displaySettings.navigationOrderSettings' => '導航排序設定',
			'displaySettings.customNavigationOrder' => '自訂導航順序',
			'displaySettings.customNavigationOrderDesc' => '調整底部導航欄和側邊欄中頁面的顯示順序',
			'displaySettings.mediaCardSettings' => '媒體卡片',
			'displaySettings.followingMarkTitle' => '標記已關注的作者',
			'displaySettings.followingMarkDesc' => '關注的人頭像右下角帶一枚勾勾，特別關注是星星；訂閱頁只顯示星星，作者頁不標作者本人',
			'layoutSettings.title' => '版面配置設定',
			'layoutSettings.descriptionTitle' => '版面配置說明',
			'layoutSettings.descriptionContent' => '這裡的配置將決定影片、圖庫列表頁面中顯示的欄數。您可以選擇自動模式讓系統根據螢幕寬度自動調整，或選擇手動模式固定欄數。',
			'layoutSettings.layoutMode' => '版面配置模式',
			'layoutSettings.reset' => '重設',
			'layoutSettings.autoMode' => '自動模式',
			'layoutSettings.autoModeDesc' => '根據螢幕寬度自動調整',
			'layoutSettings.manualMode' => '手動模式',
			'layoutSettings.manualModeDesc' => '使用固定欄數',
			'layoutSettings.manualSettings' => '手動設定',
			'layoutSettings.fixedColumns' => '固定欄數',
			'layoutSettings.columns' => '欄',
			'layoutSettings.breakpointConfig' => '斷點配置',
			'layoutSettings.add' => '新增',
			'layoutSettings.defaultColumns' => '預設欄數',
			'layoutSettings.defaultColumnsDesc' => '大螢幕預設顯示',
			'layoutSettings.previewEffect' => '預覽效果',
			'layoutSettings.screenWidth' => '螢幕寬度',
			'layoutSettings.addBreakpoint' => '新增斷點',
			'layoutSettings.editBreakpoint' => '編輯斷點',
			'layoutSettings.deleteBreakpoint' => '刪除斷點',
			'layoutSettings.screenWidthLabel' => '螢幕寬度',
			'layoutSettings.screenWidthHint' => '600',
			'layoutSettings.columnsLabel' => '欄數',
			'layoutSettings.columnsHint' => '3',
			'layoutSettings.enterWidth' => '請輸入寬度',
			'layoutSettings.enterValidWidth' => '請輸入有效寬度',
			'layoutSettings.widthCannotExceed9999' => '寬度不能超過9999',
			'layoutSettings.breakpointAlreadyExists' => '斷點已存在',
			'layoutSettings.enterColumns' => '請輸入欄數',
			'layoutSettings.enterValidColumns' => '請輸入有效欄數',
			'layoutSettings.columnsCannotExceed12' => '欄數不能超過12',
			'layoutSettings.breakpointConflict' => '斷點已存在',
			'layoutSettings.confirmResetLayoutSettings' => '重設版面配置設定',
			'layoutSettings.confirmResetLayoutSettingsDesc' => '確定要重設所有版面配置設定到預設值嗎？\n\n將復原為：\n• 自動模式\n• 預設斷點配置',
			'layoutSettings.resetToDefaults' => '重設為預設值',
			'layoutSettings.confirmDeleteBreakpoint' => '刪除斷點',
			'layoutSettings.confirmDeleteBreakpointDesc' => ({required Object width}) => '確定要刪除 ${width}px 斷點嗎？',
			'layoutSettings.noCustomBreakpoints' => '暫無自訂斷點，使用預設欄數',
			'layoutSettings.breakpointRange' => '斷點區間',
			'layoutSettings.breakpointRangeDesc' => ({required Object range}) => '${range}px',
			'layoutSettings.breakpointRangeDescFirst' => ({required Object width}) => '≤${width}px',
			'layoutSettings.breakpointRangeDescMiddle' => ({required Object start, required Object end}) => '${start}-${end}px',
			'layoutSettings.edit' => '編輯',
			'layoutSettings.delete' => '刪除',
			'layoutSettings.cancel' => '取消',
			'layoutSettings.save' => '儲存',
			'bottomNav.video' => '影片',
			'bottomNav.gallery' => '圖庫',
			'bottomNav.subscription' => '訂閱',
			'bottomNav.community' => '社區',
			'bottomNav.localMedia' => '本機',
			'navigationOrderSettings.title' => '導航排序設定',
			'navigationOrderSettings.customNavigationOrder' => '自訂導航順序',
			'navigationOrderSettings.customNavigationOrderDesc' => '拖曳調整底部導航欄和側邊欄中各個頁面的顯示順序',
			'navigationOrderSettings.restartRequired' => '需重啟應用生效',
			'navigationOrderSettings.navigationItemSorting' => '導航項目排序',
			'navigationOrderSettings.done' => '完成',
			'navigationOrderSettings.edit' => '編輯',
			'navigationOrderSettings.reset' => '重設',
			'navigationOrderSettings.previewEffect' => '預覽效果',
			'navigationOrderSettings.bottomNavigationPreview' => '底部導航欄預覽：',
			'navigationOrderSettings.sidebarPreview' => '側邊欄預覽：',
			'navigationOrderSettings.confirmResetNavigationOrder' => '確認重設導航順序',
			'navigationOrderSettings.confirmResetNavigationOrderDesc' => '確定要將導航順序重設為預設設定嗎？',
			'navigationOrderSettings.cancel' => '取消',
			'navigationOrderSettings.show' => '顯示',
			'navigationOrderSettings.hide' => '隱藏',
			'navigationOrderSettings.hidden' => '已隱藏',
			'navigationOrderSettings.hideHint' => '點擊眼睛圖示可顯示或隱藏社區和本機檔案',
			'navigationOrderSettings.videoDescription' => '瀏覽熱門影片內容',
			'navigationOrderSettings.galleryDescription' => '瀏覽圖片和畫廊',
			'navigationOrderSettings.subscriptionDescription' => '查看追蹤使用者的最新內容',
			'navigationOrderSettings.forumDescription' => '參與社群討論',
			'navigationOrderSettings.newsDescription' => '瀏覽官方新聞、文章與公告廣播',
			'navigationOrderSettings.communityDescription' => '論壇討論與官方新聞、文章、公告廣播',
			'navigationOrderSettings.localMediaDescription' => '瀏覽這台裝置上的影片與圖片',
			'news.title' => '新聞',
			'news.newsUpdates' => '最新動態',
			'news.articles' => '文章',
			'news.broadcast' => '廣播',
			'news.openInBrowser' => '在瀏覽器中開啟',
			'searchFilter.selectField' => '選擇欄位',
			'searchFilter.add' => '新增',
			'searchFilter.clear' => '清空',
			'searchFilter.clearAll' => '清空全部',
			'searchFilter.generatedQuery' => '產生的查詢',
			'searchFilter.copyToClipboard' => '複製到剪貼簿',
			'searchFilter.copied' => '已複製',
			'searchFilter.filterCount' => ({required Object count}) => '${count} 個過濾器',
			'searchFilter.filterSettings' => '篩選項設定',
			'searchFilter.field' => '欄位',
			'searchFilter.operator' => '運算子',
			'searchFilter.language' => '語言',
			'searchFilter.value' => '值',
			'searchFilter.dateRange' => '日期範圍',
			'searchFilter.numberRange' => '數值範圍',
			'searchFilter.from' => '從',
			'searchFilter.to' => '到',
			'searchFilter.date' => '日期',
			'searchFilter.number' => '數值',
			'searchFilter.boolean' => '布林值',
			'searchFilter.tags' => '標籤',
			'searchFilter.select' => '選擇',
			'searchFilter.clickToSelectDate' => '點擊選擇日期',
			'searchFilter.pleaseEnterValidNumber' => '請輸入有效的數值',
			'searchFilter.pleaseEnterValidDate' => '請輸入有效的日期格式 (YYYY-MM-DD)',
			'searchFilter.startValueMustBeLessThanEndValue' => '起始值必須小於結束值',
			'searchFilter.startDateMustBeBeforeEndDate' => '起始日期必須早於結束日期',
			'searchFilter.pleaseFillStartValue' => '請填寫起始值',
			'searchFilter.pleaseFillEndValue' => '請填寫結束值',
			'searchFilter.rangeValueFormatError' => '範圍值格式錯誤',
			'searchFilter.contains' => '包含',
			'searchFilter.equals' => '等於',
			'searchFilter.notEquals' => '不等於',
			'searchFilter.greaterThan' => '>',
			'searchFilter.greaterEqual' => '>=',
			'searchFilter.lessThan' => '<',
			'searchFilter.lessEqual' => '<=',
			'searchFilter.range' => '範圍',
			'searchFilter.kIn' => '包含任意一項',
			'searchFilter.notIn' => '不包含任意一項',
			'searchFilter.username' => '使用者名稱',
			'searchFilter.nickname' => '暱稱',
			'searchFilter.registrationDate' => '註冊日期',
			'searchFilter.description' => '描述',
			'searchFilter.title' => '標題',
			'searchFilter.body' => '內容',
			'searchFilter.author' => '作者',
			'searchFilter.publishDate' => '發布日期',
			'searchFilter.private' => '私密',
			'searchFilter.duration' => '時長(秒)',
			'searchFilter.likes' => '讚數',
			'searchFilter.views' => '觀看數',
			'searchFilter.comments' => '評論數',
			'searchFilter.rating' => '評級',
			'searchFilter.imageCount' => '圖片數量',
			'searchFilter.videoCount' => '影片數量',
			'searchFilter.createDate' => '建立日期',
			'searchFilter.content' => '內容',
			'searchFilter.all' => '全部的',
			'searchFilter.adult' => '成人的',
			'searchFilter.general' => '大眾的',
			'searchFilter.yes' => '是',
			'searchFilter.no' => '否',
			'searchFilter.users' => '使用者',
			'searchFilter.videos' => '影片',
			'searchFilter.images' => '圖片',
			'searchFilter.posts' => '貼文',
			'searchFilter.forumThreads' => '論壇主題',
			'searchFilter.forumPosts' => '論壇貼文',
			'searchFilter.playlists' => '播放清單',
			'searchFilter.sortTypes.relevance' => '相關性',
			'searchFilter.sortTypes.latest' => '最新',
			'searchFilter.sortTypes.views' => '觀看次數',
			_ => null,
		} ?? switch (path) {
			'searchFilter.sortTypes.likes' => '按讚數',
			'searchFilter.drawerSubtitle' => '變更即時生效',
			'tagSelector.selectTags' => '選擇標籤',
			'tagSelector.clickToSelectTags' => '點擊選擇標籤',
			'tagSelector.addTag' => '新增標籤',
			'tagSelector.removeTag' => '移除標籤',
			'tagSelector.deleteTag' => '刪除標籤',
			'tagSelector.usageInstructions' => '需先新增標籤，然後再從已有的標籤中點擊選中',
			'tagSelector.usageInstructionsTooltip' => '使用說明',
			'tagSelector.addTagTooltip' => '新增標籤',
			'tagSelector.removeTagTooltip' => '刪除標籤',
			'tagSelector.cancelSelection' => '取消選擇',
			'tagSelector.selectAll' => '全選',
			'tagSelector.cancelSelectAll' => '取消全選',
			'tagSelector.delete' => '刪除',
			'anime4k.realTimeVideoUpscalingAndDenoising' => 'Anime4K 即時影片上採樣和降噪，提升動畫影片品質',
			'anime4k.settings' => 'Anime4K 設定',
			'anime4k.preset' => 'Anime4K 預設',
			'anime4k.disable' => '關閉 Anime4K',
			'anime4k.disableDescription' => '停用影片增強效果',
			'anime4k.highQualityPresets' => '高品質預設',
			'anime4k.fastPresets' => '快速預設',
			'anime4k.litePresets' => '輕量級預設',
			'anime4k.moreLitePresets' => '更多輕量級預設',
			'anime4k.customPresets' => '自訂預設',
			'anime4k.presetGroups.highQuality' => '高品質',
			'anime4k.presetGroups.fast' => '快速',
			'anime4k.presetGroups.lite' => '輕量級',
			'anime4k.presetGroups.moreLite' => '更多輕量級',
			'anime4k.presetGroups.custom' => '自訂',
			'anime4k.presetDescriptions.mode_a_hq' => '適用於大多數1080p動漫，特別是處理模糊、重採樣和壓縮瑕疵。提供最高的感知品質。',
			'anime4k.presetDescriptions.mode_b_hq' => '適用於輕微模糊或因縮放產生的振鈴效應的動漫。可以有效減少振鈴和鋸齒。',
			'anime4k.presetDescriptions.mode_c_hq' => '適用於幾乎沒有瑕疵的高品質片源（如原生1080p的動畫電影或桌布）。降噪並提供最高的PSNR。',
			'anime4k.presetDescriptions.mode_a_a_hq' => 'Mode A的強化版，提供極致的感知品質，能重建幾乎所有退化的線條。可能產生過度銳化或振鈴。',
			'anime4k.presetDescriptions.mode_b_b_hq' => 'Mode B的強化版，提供更高的感知品質，進一步最佳化線條和減少瑕疵。',
			'anime4k.presetDescriptions.mode_c_a_hq' => 'Mode C的感知品質增強版，在保持高PSNR的同時嘗試重建一些線條細節。',
			'anime4k.presetDescriptions.mode_a_fast' => 'Mode A的快速版本，平衡了品質與性能，適用於大多數1080p動漫。',
			'anime4k.presetDescriptions.mode_b_fast' => 'Mode B的快速版本，用於處理輕微瑕疵和振鈴，性能開銷較低。',
			'anime4k.presetDescriptions.mode_c_fast' => 'Mode C的快速版本，適用於高品質片源的快速降噪和放大。',
			'anime4k.presetDescriptions.mode_a_a_fast' => 'Mode A+A的快速版本，在性能有限的裝置上追求更高的感知品質。',
			'anime4k.presetDescriptions.mode_b_b_fast' => 'Mode B+B的快速版本，為性能有限的裝置提供增強的線條修復和瑕疵處理。',
			'anime4k.presetDescriptions.mode_c_a_fast' => 'Mode C+A的快速版本，在快速處理高品質片源的同時，進行輕度的線條修復。',
			'anime4k.presetDescriptions.upscale_only_s' => '僅使用最快的CNN模型進行x2放大，無修復和降噪，性能開銷最低。',
			'anime4k.presetDescriptions.upscale_deblur_fast' => '使用快速的非CNN演算法進行放大和去模糊，效果優於傳統演算法，性能開銷很低。',
			'anime4k.presetDescriptions.restore_s_only' => '僅使用最快的CNN模型修復畫面瑕疵，不進行放大。適用於原生解析度播放，但希望改善畫質的情況。',
			'anime4k.presetDescriptions.denoise_bilateral_fast' => '使用傳統的雙邊濾波器進行降噪，速度極快，適用於處理輕微噪點。',
			'anime4k.presetDescriptions.upscale_non_cnn' => '使用快速的傳統演算法進行放大，性能開銷極低，效果優於播放器內建演算法。',
			'anime4k.presetDescriptions.mode_a_fast_darken' => 'Mode A (Fast) + 線條加深，在快速模式A的基礎上增加線條加深效果，使線條更突出，風格化處理。',
			'anime4k.presetDescriptions.mode_a_hq_thin' => 'Mode A (HQ) + 線條細化，在高品質模式A的基礎上增加線條細化效果，讓畫面看起來更精緻。',
			'anime4k.presetNames.mode_a_hq' => 'Mode A (HQ)',
			'anime4k.presetNames.mode_b_hq' => 'Mode B (HQ)',
			'anime4k.presetNames.mode_c_hq' => 'Mode C (HQ)',
			'anime4k.presetNames.mode_a_a_hq' => 'Mode A+A (HQ)',
			'anime4k.presetNames.mode_b_b_hq' => 'Mode B+B (HQ)',
			'anime4k.presetNames.mode_c_a_hq' => 'Mode C+A (HQ)',
			'anime4k.presetNames.mode_a_fast' => 'Mode A (Fast)',
			'anime4k.presetNames.mode_b_fast' => 'Mode B (Fast)',
			'anime4k.presetNames.mode_c_fast' => 'Mode C (Fast)',
			'anime4k.presetNames.mode_a_a_fast' => 'Mode A+A (Fast)',
			'anime4k.presetNames.mode_b_b_fast' => 'Mode B+B (Fast)',
			'anime4k.presetNames.mode_c_a_fast' => 'Mode C+A (Fast)',
			'anime4k.presetNames.upscale_only_s' => 'CNN放大 (超快)',
			'anime4k.presetNames.upscale_deblur_fast' => '放大 & 去模糊 (快速)',
			'anime4k.presetNames.restore_s_only' => '修復 (超快)',
			'anime4k.presetNames.denoise_bilateral_fast' => '雙邊降噪 (極快)',
			'anime4k.presetNames.upscale_non_cnn' => '非CNN放大 (極快)',
			'anime4k.presetNames.mode_a_fast_darken' => 'Mode A (Fast) + 線條加深',
			'anime4k.presetNames.mode_a_hq_thin' => 'Mode A (HQ) + 線條細化',
			'anime4k.performanceTip' => '💡 提示：根據裝置性能選擇合適的預設，低端裝置建議選擇輕量級預設。',
			'anime4k.compatibilityTip' => '⚠️ 部分行動裝置 GPU（如麒麟 980 / Mali-G76）無法渲染任何自訂著色器。若開啟後出現「有聲音但畫面全黑」，請在此關閉 Anime4K。',
			'anime4k.autoDisabledOnRenderFailure' => '目前裝置 GPU 無法渲染 Anime4K 著色器，已自動關閉。',
			'siteMode.title' => '站點模式',
			'siteMode.mainSite' => '主站',
			'siteMode.aiSite' => 'AI站',
			'siteMode.drawerSubtitle' => ({required Object currentSite, required Object nextSite}) => '目前 ${currentSite} · 點擊切換到 ${nextSite}',
			'siteMode.dialogTitle' => '切換站點模式',
			'siteMode.dialogDescription' => '切換後會重新整理整個應用，並重設先前已載入的清單與頁面狀態。',
			'siteMode.chooseLinkTargetTitle' => '選擇連結目標站點',
			'siteMode.chooseLinkTargetDescription' => '此連結未包含網域，請選擇要前往主站還是 AI 站。',
			'siteMode.chooseLinkTargetHint' => '進入後，此頁面及其後續詳情請求會沿用你選擇的站點。',
			'siteMode.alreadyUsing' => '目前已是此站點模式。',
			'siteMode.openInSite' => ({required Object site}) => '開啟到 ${site}',
			'siteMode.confirmUsing' => ({required Object site}) => '確認後，後續請求將統一使用 ${site} 模式。',
			'siteMode.switched' => ({required Object site}) => '已切換到 ${site}，應用已重新整理。',
			'savedSearchConfig.title' => '已儲存篩選',
			'savedSearchConfig.empty' => '還沒有儲存的篩選設定',
			'savedSearchConfig.saveTooltip' => '儲存目前篩選',
			'savedSearchConfig.namePromptTitle' => '儲存篩選設定',
			'savedSearchConfig.nameLabel' => '名稱',
			'savedSearchConfig.nameHint' => '請輸入名稱',
			'savedSearchConfig.saveSuccess' => '已儲存篩選設定',
			'savedSearchConfig.deleteSuccess' => '已刪除篩選設定',
			'savedSearchConfig.addCurrent' => '儲存目前篩選',
			'savedSearchConfig.reorderHint' => '長按拖曳可調整順序',
			'savedSearchConfig.rename' => '重新命名',
			'savedSearchConfig.unnamed' => '未命名',
			'savedSearchConfig.noConditions' => '全部內容（無篩選）',
			'savedSearchConfig.tagsCount' => ({required Object count}) => '${count} 個標籤',
			'savedSearch.title' => '已儲存搜尋',
			'savedSearch.empty' => '還沒有儲存的搜尋',
			'savedSearch.saveTooltip' => '儲存目前搜尋',
			'savedSearch.namePromptTitle' => '儲存搜尋',
			'savedSearch.nameLabel' => '名稱',
			'savedSearch.nameHint' => '請輸入名稱',
			'savedSearch.saveSuccess' => '已儲存搜尋',
			'savedSearch.deleteSuccess' => '已刪除搜尋',
			'savedSearch.addCurrent' => '儲存目前搜尋',
			'savedSearch.reorderHint' => '長按拖曳可調整順序',
			'savedSearch.rename' => '重新命名',
			'savedSearch.noKeyword' => '（無關鍵字）',
			'savedSearch.filtersCount' => ({required Object count}) => '${count} 個篩選',
			'defaultBlacklistReminder.title' => '偵測到網站預設標籤黑名單',
			'defaultBlacklistReminder.content' => '你的帳號目前仍在使用網站為每個新使用者自動設定的預設標籤黑名單。是否前往黑名單管理頁查看並調整？',
			'defaultBlacklistReminder.goManage' => '去管理',
			'defaultBlacklistReminder.dismiss' => '暫不處理',
			'hideSensitiveReminder.contentFilter' => '內容過濾',
			'hideSensitiveReminder.desc' => '開啟後，所有帶敏感標籤的影片和圖片都不會出現在搜尋和列表裡。這和標籤黑名單無關：即使黑名單裡沒有這些標籤，也照樣看不到。與 iwara 網站的帳號設定同步。',
			'hideSensitiveReminder.blacklistHint' => '只隱藏你自己加進去的標籤',
			'hideSensitiveReminder.turnedOff' => '已關閉「隱藏敏感內容」，重新整理列表後生效',
			'hideSensitiveReminder.turnedOn' => '已開啟「隱藏敏感內容」',
			'hideSensitiveReminder.updateFailed' => ({required Object error}) => '更新「隱藏敏感內容」失敗：${error}',
			'hideSensitiveReminder.reminderTitle' => '「隱藏敏感內容」是開著的',
			'hideSensitiveReminder.reminderContent' => '你的 iwara 帳號開著「隱藏敏感內容」，它會把所有帶敏感標籤的影片和圖片從搜尋和列表裡整個藏起來。這和標籤黑名單是兩回事：就算黑名單裡沒有這些標籤，開著它也照樣搜不到、看不到。\n\n只提醒這一次，之後可以在標籤黑名單頁或個人資料頁隨時開關。',
			'hideSensitiveReminder.keepOn' => '保持開啟',
			'hideSensitiveReminder.goSettings' => '前往設定',
			'hideSensitiveReminder.turnOff' => '關閉它',
			'colorVisionAssist.title' => '色覺輔助',
			'colorVisionAssist.description' => '為色覺障礙使用者矯正影片畫面色彩，可與 Anime4K 同時開啟',
			'colorVisionAssist.galleryDescription' => '為色覺障礙使用者矯正圖庫圖片色彩（與播放器開關相互獨立）',
			'colorVisionAssist.galleryDescriptionSpatial' => '為色覺障礙使用者矯正圖庫圖片色彩。僅作用於這塊面板裡的 2D 大圖頁——空間幕布上的畫面由原生渲染，不套這個濾鏡',
			'colorVisionAssist.disable' => '關閉',
			'colorVisionAssist.disableDescription' => '不進行色彩矯正',
			'colorVisionAssist.protanopia' => '紅色覺輔助',
			'colorVisionAssist.protanopiaDescription' => '適用於紅色覺異常（難以分辨紅色）',
			'colorVisionAssist.deuteranopia' => '綠色覺輔助',
			'colorVisionAssist.deuteranopiaDescription' => '適用於綠色覺異常（難以分辨綠色）',
			'colorVisionAssist.tritanopia' => '藍色覺輔助',
			'colorVisionAssist.tritanopiaDescription' => '適用於藍色覺異常（難以分辨藍色與黃色）',
			'colorVisionAssist.appliedToast' => ({required Object filterName}) => '已套用${filterName}，畫面即時生效',
			'colorVisionAssist.disabledToast' => '已關閉色覺輔助濾鏡',
			'externalPlayer.title' => '用其他應用程式開啟',
			'externalPlayer.description' => '把目前影片交給本機的其它播放器，例如 VR 頭顯上的 Skybox、Pigasus，手機上的 MX Player、VLC',
			'externalPlayer.openWithOtherApp' => '選擇其他應用程式開啟',
			'externalPlayer.openWithOtherAppDescription' => '彈出系統選擇器，挑一個播放器接手',
			'externalPlayer.openWithSystemPlayer' => '用系統預設播放器開啟',
			'externalPlayer.openWithSystemPlayerDescription' => '交給系統關聯的預設影片程式',
			'externalPlayer.copyLink' => '複製影片連結',
			'externalPlayer.copyLinkDescription' => '給只能貼上連結的播放器用，例如 Skybox、DeoVR',
			'externalPlayer.linkCopied' => '影片連結已複製',
			'externalPlayer.sourceLocal' => '本機檔案',
			'externalPlayer.sourceOnline' => '線上直連',
			'externalPlayer.sourceOnlineWithQuality' => ({required Object quality}) => '線上直連 · ${quality}',
			'externalPlayer.onlineLinkExpiryHint' => '線上直連有時效，外部播放器可能播到一半失效；先下載再轉交最穩',
			'externalPlayer.vrPlayerHint' => 'VR 播放器沒出現在選擇器裡的話，用「複製影片連結」再到播放器內貼上開啟',
			'externalPlayer.noHandler' => '找不到能開啟影片的應用程式',
			'externalPlayer.handoffFailed' => ({required Object message}) => '轉交失敗：${message}',
			'externalPlayer.handoffFailedUnknown' => '轉交失敗',
			'externalPlayer.sourceUnavailable' => '拿不到目前影片的位址，請稍後重試',
			'externalPlayer.localFileMissing' => '本機檔案不存在，可能已被刪除',
			'externalPlayer.handedOff' => '已交給外部播放器',
			'externalPlayer.desktopSectionTitle' => '外部播放器',
			'externalPlayer.managePlayers' => '管理外部播放器',
			'externalPlayer.managePlayersDescWindows' => 'HereSphere、DeoVR、Whirligig 這類 PCVR 播放器不是系統預設關聯程式，指定它們的 .exe 之後，就能從播放器裡把目前影片直接轉交過去',
			'externalPlayer.managePlayersDescMac' => '指定 IINA、VLC、mpv 這類播放器的應用程式，之後就能從播放器裡把目前影片直接轉交過去',
			'externalPlayer.managePlayersDescLinux' => '指定 mpv、VLC、Celluloid 這類播放器的可執行檔，之後就能從播放器裡把目前影片直接轉交過去',
			'externalPlayer.pickExecutableHintWindows' => '選播放器安裝目錄裡的 .exe 主程式，例如 HereSphere.exe、vlc.exe。桌面捷徑（.lnk）不行',
			'externalPlayer.pickExecutableHintMac' => '在「應用程式」裡選播放器的 .app，例如 IINA.app；裡面真正的可執行檔會自動定位',
			'externalPlayer.pickExecutableHintLinux' => '選播放器的可執行檔，例如 /usr/bin/mpv；用 which mpv 就能查到它在哪裡',
			'externalPlayer.emptyStateGuide' => ({required Object examples}) => '設定好之後，播放頁的「用其他應用程式開啟」裡會直接多出對應的項目。常見的有：${examples}',
			'externalPlayer.detectNothingFoundGuide' => '沒偵測到已安裝的播放器。裝在自訂目錄、或者是免安裝的綠色版都偵測不到，用「新增播放器」手動指定即可',
			'externalPlayer.detectNothingNew' => '沒有發現新的播放器，裝了的都已經在清單裡了',
			'externalPlayer.detectFailed' => '偵測失敗，可以改用「新增播放器」手動指定',
			'externalPlayer.advancedOptions' => '進階選項',
			'externalPlayer.playerNameHint' => '留空就用檔名',
			'externalPlayer.executablePathRequired' => '請先選擇播放器的可執行檔',
			'externalPlayer.playerCount' => ({required Object count}) => '已設定 ${count} 個',
			'externalPlayer.noPlayerConfigured' => '還沒有設定任何外部播放器',
			'externalPlayer.autoDetect' => '自動偵測',
			'externalPlayer.detecting' => '偵測中…',
			'externalPlayer.detectFound' => ({required Object count}) => '偵測到 ${count} 個播放器',
			'externalPlayer.detectNothingFound' => '沒有偵測到新的播放器，可以手動新增',
			'externalPlayer.autoDetectedTag' => '自動偵測',
			'externalPlayer.addPlayer' => '新增播放器',
			'externalPlayer.editPlayer' => '編輯播放器',
			'externalPlayer.playerName' => '名稱',
			'externalPlayer.executablePath' => '可執行檔',
			'externalPlayer.browse' => '瀏覽',
			'externalPlayer.argumentTemplate' => '啟動參數',
			'externalPlayer.argumentTemplateHint' => '用 {input} 代表影片路徑或連結；留空就是把它當唯一參數傳給播放器',
			'externalPlayer.nameAndPathRequired' => '名稱和可執行檔都不能為空',
			'externalPlayer.testLaunch' => '測試啟動',
			'externalPlayer.testLaunched' => '播放器已啟動',
			'externalPlayer.testFailed' => '啟動失敗，請檢查可執行檔路徑',
			'externalPlayer.executableMissing' => '可執行檔不存在',
			'externalPlayer.openWithNamed' => ({required Object name}) => '用 ${name} 開啟',
			'externalPlayer.managePlayersEntry' => '管理外部播放器…',
			'watchLater.title' => '稍後再看',
			'watchLater.addToWatchLater' => '稍後再看',
			'watchLater.removeFromWatchLater' => '移出稍後再看',
			'watchLater.addedToWatchLater' => '已加入稍後再看',
			'watchLater.alreadyInWatchLater' => '已經在稍後再看裡了',
			'watchLater.removedFromWatchLater' => '已移出稍後再看',
			'watchLater.removedCount' => ({required Object count}) => '已移出 ${count} 筆',
			'watchLater.viewWatchLaterList' => '檢視清單',
			'watchLater.addFailed' => '加入稍後再看失敗',
			'watchLater.invalidItem' => '已失效',
			'watchLater.clearWatched' => '清除已看完',
			'watchLater.watchedCleared' => ({required Object count}) => '已清除 ${count} 筆看完的內容',
			'watchLater.noWatchedToClear' => '沒有已看完的內容',
			'watchLater.emptyVideo' => '還沒有加入稍後再看的影片',
			'watchLater.emptyGallery' => '還沒有加入稍後再看的圖庫',
			'watchLater.filterAll' => '全部',
			'watchLater.filterUnwatched' => '未看完',
			'watchLater.sortRecentlyAdded' => '最近加入',
			'watchLater.sortEarliestAdded' => '最早加入',
			'watchLater.watched' => '已看完',
			'watchLater.playlistLoadFailed' => '播放清單載入失敗',
			'watchLater.noPlaylists' => '還沒有播放清單',
			'watchLater.undo' => '復原',
			'watchLater.clearWatchedConfirm' => '要清除這個分類下所有已看完的內容嗎？此操作無法復原。',
			'watchLater.emptyUnwatchedVideo' => '沒有未看完的影片',
			'watchLater.emptyUnwatchedGallery' => '沒有未看完的圖庫',
			'watchLater.queueLoadFailed' => '載入失敗，點擊重試',
			'mediaMenu.like' => '按讚',
			'mediaMenu.unlike' => '取消按讚',
			'mediaMenu.viewAuthor' => '檢視作者主頁',
			'mediaMenu.inFolders' => ({required Object count}) => '${count} 個收藏夾',
			'mediaMenu.inPlaylists' => ({required Object count}) => '${count} 個播放清單',
			'mediaMenu.downloaded' => '已下載',
			'mediaPreview.preview' => '預覽',
			'mediaPreview.openDetail' => '開啟',
			'mediaPreview.moreActions' => '更多操作',
			'mediaPreview.previousImage' => '上一張',
			'mediaPreview.nextImage' => '下一張',
			'playbackQueue.galleryImageCount' => ({required Object count}) => '${count} 張',
			'playbackQueue.upNext' => '接著看',
			'playbackQueue.sourceTab' => '來源',
			'playbackQueue.emptyQueue' => '這個池裡沒有可播的影片',
			'playbackQueue.emptyGalleryQueue' => '這個池裡沒有可看的圖庫',
			'playbackQueue.nowPlaying' => '正在播放',
			'playbackQueue.myPlaylists' => '我的播放清單',
			'playbackQueue.authorPlaylists' => '作者的播放清單',
			'playbackQueue.openQueue' => '接著看',
			'playbackQueue.continueInQueue' => '在目前影片池內續播',
			'playbackQueue.continueInQueueSubtitle' => '一部播完自動播池裡的下一部；開啟後「播放結束重播」不再生效',
			'playbackQueue.repeatDisabledByQueue' => '已開啟「池內續播」，重播不再生效',
			'playbackQueue.playNext' => '下一部',
			'playbackQueue.queueEnded' => '已經是這個池裡的最後一部了',
			'playbackQueue.playNextHint' => '點擊播放下一部，長按開啟「接著看」',
			'playbackQueue.authorVideos' => '作者的影片',
			'playbackQueue.authorGalleries' => '作者的圖庫',
			'playbackQueue.favoriteFolders' => '收藏夾',
			'playbackQueue.localFiles' => '本機檔案',
			'playbackQueue.currentFolder' => '目前檔案所在資料夾',
			'playbackQueue.playThisFolder' => '查看本資料夾下的影片池',
			'playbackQueue.browseThisFolder' => '查看本資料夾下的圖庫池',
			'playbackQueue.downloads' => '已下載',
			'playbackQueue.otherPlaylists' => '他人的播放清單',
			'playbackQueue.nothingHere' => '暫無內容',
			'vrFormat.playInSpace' => '在空間播放器中播放',
			'vrFormat.handingOff' => '正在交給空間…',
			'vrFormat.title' => '播放模式',
			'vrFormat.spatialSectionTitle' => '空間播放',
			'vrFormat.spatialSectionDesc' => '頭戴裝置上的影片不會畫在這塊面板裡，而是交給空間播放器呈現在幕布上。',
			'vrFormat.spatialPanelEntry' => '空間控制面板',
			'vrFormat.spatialPanelEntryDesc' => '幕布的遠近、大小、曲率、背景環境，以及倍速、循環、面板自動隱藏，都在空間控制面板裡調。',
			'vrFormat.spatialGuideEntry' => '頭戴裝置操作指引',
			'vrFormat.spatialGuideEntryDesc' => '控制器按鍵、抓取移動幕布、搖桿快轉與翻頁',
			'vrFormat.spatialFlatOmitted' => '觸控手勢、畫質增強與音視訊參數只對 2D 播放器生效；空間播放器用的是另一套引擎，因此不在這裡列出。',
			'vrFormat.spatialGallerySectionTitle' => '空間畫廊',
			'vrFormat.spatialGalleryPanelDesc' => '幻燈片間隔、短片單條循環、幕布曲率都在空間控制面板裡調。',
			'vrFormat.autoEnterGallery' => '點開圖庫圖片自動進入空間畫廊',
			'vrFormat.autoEnterGalleryDesc' => '在 Quest 上，點一張圖就把整本圖庫放到空間中的幕布上瀏覽：縮圖膠卷、幻燈片、搖桿翻頁，而不是在這塊面板裡開大圖頁。',
			'vrFormat.panelSettings' => '面板與背景',
			'vrFormat.panelSettingsDesc' => '這塊應用面板放多遠，背後透出多少真實房間',
			'vrFormat.panelDistance' => '面板距離',
			'vrFormat.panelDistanceValue' => ({required Object meters}) => '${meters} 公尺',
			'vrFormat.panelResetPlacement' => '重設位置',
			'vrFormat.panelResetBackground' => '恢復預設',
			'vrFormat.panelBackground' => '背景不透明度',
			'vrFormat.panelBackgroundHint' => '0%：純黑環境，只剩畫面 · 100%：環境光下的真實房間',
			'vrFormat.panelUnavailable' => '面板此刻不在場，稍後再試',
			'vrFormat.desc' => '選擇這部影片的畫面要按什麼幾何來放。網站不提供這項資訊，自動辨識只給一個預設檔，最終以你的選擇為準。',
			'vrFormat.sectionFlat' => '平面',
			'vrFormat.sectionStereo' => '平面立體',
			'vrFormat.sectionPanorama' => 'VR 全景',
			'vrFormat.flat' => '一般影片',
			'vrFormat.flatDesc' => '不做任何處理，按原樣播放',
			'vrFormat.flatSideBySide' => '左右 3D',
			'vrFormat.flatSideBySideDesc' => '一幀裡左右各一隻眼，只顯示左眼並還原比例',
			'vrFormat.flatTopBottom' => '上下 3D',
			'vrFormat.flatTopBottomDesc' => '一幀裡上下各一隻眼，只顯示上半幅並還原比例',
			'vrFormat.vr180SideBySide' => 'VR180 左右',
			'vrFormat.vr180SideBySideDesc' => '半球全景 + 左右雙眼，最常見的 VR 片源',
			'vrFormat.vr180Mono' => 'VR180 單目',
			'vrFormat.vr180MonoDesc' => '半球全景，整幀只有一隻眼',
			'vrFormat.vr360Mono' => 'VR360 單目',
			'vrFormat.vr360MonoDesc' => '環繞一圈的全景，整幀只有一隻眼',
			'vrFormat.vr360TopBottom' => 'VR360 上下',
			'vrFormat.vr360TopBottomDesc' => '環繞一圈的全景 + 上下雙眼',
			'vrFormat.resetView' => '重設視角',
			'vrFormat.resetViewDesc' => '把環視方向與視野角復位到正前方',
			'vrFormat.resetToAuto' => '恢復自動辨識',
			'vrFormat.resetToAutoDesc' => '忘掉這部影片的手動選擇，交回給自動判斷',
			'vrFormat.manualBadge' => '已手動指定',
			'vrFormat.panoramaHint' => '拖曳畫面即可環視，捏合改變視野',
			'vrFormat.gyroControl' => '重力感應控制視角',
			'vrFormat.gyroControlDesc' => 'VR 全景播放時轉動手機即可環視，拖動畫面仍可微調',
			'vrFormat.gyroPromptTitle' => '開啟重力感應？',
			'vrFormat.gyroPromptBody' => '是否開啟重力感應，獲得更好的 VR 模擬體驗？此功能可以在設定中關閉。',
			'vrFormat.gyroPromptEnable' => '開啟',
			'vrFormat.gyroPromptDecline' => '不用了',
			'vrFormat.panoramaGestureNotice' => '環視時畫面區的拖曳用於轉頭，快轉請用進度條',
			'vrFormat.shaderUnsupported' => '本機不支援即時環視，已退回單眼顯示',
			'vrFormat.handoffTooltip' => '換個方式播放',
			'vrFormat.suggestedBadge' => '建議',
			'vrFormat.suggestedEntryDesc' => ({required Object format}) => '可能是 ${format}，點這裡切過去',
			'vrFormat.suggestionTitle' => ({required Object format}) => '這可能是 VR 影片（${format}）',
			'vrFormat.suggestionTitleShort' => '這可能是 VR 影片',
			'vrFormat.suggestionAction' => '以 VR 播放',
			'vrFormat.suggestionDismiss' => '不再提示',
			'localMedia.browse.pinnedSection' => '常用目錄',
			'localMedia.browse.sourcesSection' => '資料夾',
			'localMedia.browse.pin' => '設為常用',
			'localMedia.browse.unpin' => '取消常用',
			'localMedia.browse.pinned' => '已設為常用目錄',
			'localMedia.browse.unpinned' => '已取消常用',
			'localMedia.browse.folderCount' => ({required Object count}) => '${count} 個資料夾',
			'localMedia.browse.videoCount' => ({required Object count}) => '${count} 部影片',
			'localMedia.browse.imageCount' => ({required Object count}) => '${count} 張圖片',
			'localMedia.browse.emptyFolder' => '這個資料夾是空的',
			'localMedia.browse.videosSection' => '影片',
			'localMedia.browse.imagesSection' => '圖片',
			'localMedia.browse.galleriesSection' => '圖庫',
			'localMedia.browse.filterAll' => '全部',
			'localMedia.browse.searchInFolder' => '在這個資料夾裡搜尋',
			'localMedia.browse.searchHint' => '依名稱搜尋',
			'localMedia.browse.clearSearch' => '清除搜尋',
			'localMedia.browse.searchNoResult' => ({required Object query}) => '沒有符合「${query}」的內容',
			'localMedia.browse.viewAllFolders' => ({required Object count}) => '查看全部 ${count} 個資料夾',
			'localMedia.browse.viewAllVideos' => ({required Object count}) => '查看全部 ${count} 個影片',
			'localMedia.browse.viewAllImages' => ({required Object count}) => '查看全部 ${count} 張圖片',
			'localMedia.browse.viewAllGalleries' => ({required Object count}) => '查看全部 ${count} 個圖庫',
			'localMedia.browse.location' => '位置',
			'localMedia.browse.sourceMissing' => '這個來源已經不在了',
			'localMedia.browse.notScannedYet' => '還沒掃描過這個資料夾',
			'localMedia.browse.scanning' => '正在讀取這個資料夾…',
			'localMedia.browse.deleteFileTitle' => '刪除這個檔案？',
			'localMedia.browse.deleteFileBody' => ({required Object name}) => '「${name}」會從這台裝置上真的被刪除，無法復原。',
			'localMedia.browse.hideFolder' => '隱藏此資料夾',
			'localMedia.browse.unhideFolder' => '取消隱藏',
			'localMedia.browse.showHiddenFolders' => '顯示隱藏的資料夾',
			'localMedia.browse.includeDotFolders' => '掃描 . 開頭的資料夾',
			'localMedia.browse.dotFoldersIncluded' => '開始掃描 . 開頭的資料夾',
			'localMedia.browse.dotFoldersExcluded' => '不再掃描 . 開頭的資料夾',
			'localMedia.browse.showDotFolders' => '顯示 . 開頭的資料夾',
			'localMedia.browse.dotFoldersSkipped' => ({required Object count}) => '這裡還有 ${count} 個以 . 開頭的資料夾沒有掃描',
			'localMedia.browse.scanDotFoldersAction' => '為此來源開啟',
			'localMedia.browse.otherAppsPrivateNotice' => 'Android 11 起，系統不允許任何應用程式讀取其他應用程式在 Android/data、Android/obb 裡的檔案，本應用程式也無法繞過。請在原應用程式裡把影片下載或匯出到 Download 等公共目錄，再把那個資料夾加進來。邊看邊快取的資料通常是分片，即使讀到也無法播放。',
			'localMedia.browse.folderHidden' => '已隱藏，掃描也會跳過它',
			'localMedia.browse.folderUnhidden' => '已取消隱藏',
			'localMedia.browse.hiddenFolderBadge' => '已隱藏',
			'localMedia.browse.deleteFolder' => '刪除資料夾',
			'localMedia.browse.deleteFolderTitle' => '刪除這個資料夾？',
			'localMedia.browse.deleteFolderBody' => ({required Object name}) => '「${name}」連同裡面的所有內容都會從這台裝置上真的被刪除，無法復原。',
			'localMedia.browse.deleteFolderIncludesOthers' => '裡面的其它檔案也會一併刪除',
			'localMedia.browse.folderDeleted' => '已刪除資料夾',
			'localMedia.browse.deleteFolderFailed' => '刪除失敗，可能沒有權限，或裡面的檔案正被占用',
			'localMedia.browse.deleteGalleryTitle' => '刪除這個圖庫？',
			'localMedia.browse.deleteGalleryBody' => ({required Object name}) => '「${name}」的下載記錄和本地圖片文件都會被刪除，無法復原。',
			'localMedia.browse.galleryResourceMissing' => '本地資源已不存在，已清理該記錄',
			'localMedia.browse.viewDownloadDetail' => '查看下載詳情',
			'localMedia.browse.viewOnlineGallery' => '在網頁中查看',
			'localMedia.browse.pickFolderTitle' => '選擇資料夾',
			'localMedia.browse.useThisFolder' => '使用這個資料夾',
			'localMedia.browse.noSubfolders' => '這裡沒有子資料夾',
			'localMedia.browse.storageRoot' => '裝置儲存空間',
			'localMedia.browse.homeFolder' => '個人資料夾',
			'localMedia.browse.filesystemRoot' => '根目錄',
			'localMedia.browse.folderUnreadable' => '這個資料夾讀不動',
			'localMedia.browse.setCover' => '設定封面',
			'localMedia.browse.setAsFolderCover' => '設為資料夾封面',
			'localMedia.browse.folderCoverSet' => '已設為資料夾封面',
			'localMedia.browse.setFolderCoverPick' => '設為封面…',
			'localMedia.browse.restoreAutoCover' => '恢復自動封面',
			'localMedia.browse.autoCoverRestored' => '已恢復自動封面',
			'localMedia.browse.rescanFolder' => '重新掃描此目錄',
			'localMedia.browse.coverPickerTitle' => '挑一幀做封面',
			'localMedia.browse.folderCoverPickerTitle' => '選擇封面',
			'localMedia.browse.coverPickerEmpty' => '這個目錄裡還沒有可用的圖片。影片的縮圖可能還在背景產生，稍後再來看看。',
			'localMedia.browse.coverSaved' => '封面已更新',
			'localMedia.browse.coverSaveFailed' => '封面儲存失敗',
			'localMedia.browse.coverUnavailable' => '這個檔案讀不出畫面',
			'localMedia.browse.deleted' => '已刪除',
			'localMedia.browse.deleteFailed' => '刪除失敗，檔案可能正被占用或沒有權限',
			'localMedia.browse.openFolder' => '開啟',
			'localMedia.browse.favorite' => '精選',
			'localMedia.browse.unfavorite' => '取消精選',
			'localMedia.browse.favorited' => '已加入精選',
			'localMedia.browse.unfavorited' => '已取消精選',
			'localMedia.browse.sortBy' => '排序方式',
			'localMedia.browse.sortAscending' => '升序',
			'localMedia.browse.sortDescending' => '降序',
			'localMedia.browse.sortFieldName' => '檔名',
			'localMedia.browse.sortFieldModified' => '修改日期',
			'localMedia.browse.sortFieldDuration' => '時長',
			'localMedia.browse.sortFieldSize' => '檔案大小',
			'localMedia.browse.sortFieldResolution' => '解析度',
			'localMedia.browse.sortFieldFileType' => '檔案類型',
			'localMedia.browse.sortFieldFps' => '幀率',
			'localMedia.browse.sortFieldFavorited' => '精選時間',
			'localMedia.browse.emptyAllVideos' => '還沒有掃描到影片。到「檔案目錄」裡新增一個資料夾試試。',
			'localMedia.browse.emptyAllImages' => '還沒有掃描到圖片。到「檔案目錄」裡新增一個資料夾試試。',
			'localMedia.browse.emptyFavorites' => '還沒有精選。在影片的「⋮」選單裡可以把它加進來。',
			'localMedia.browse.emptyPinned' => '還沒有常用資料夾。在「檔案目錄」裡長按一個資料夾，選「設為常用」。',
			'localMedia.browse.emptyDownloadedVideos' => '還沒有下載完成的影片。',
			'localMedia.browse.emptyDownloadedGalleries' => '還沒有下載完成的圖庫。',
			'localMedia.browse.folderInfo' => '資料夾資訊',
			'localMedia.browse.folderInfoName' => '名稱',
			'localMedia.browse.folderInfoPath' => '路徑',
			'localMedia.browse.folderInfoSource' => '所屬來源',
			'localMedia.browse.folderInfoContents' => '內容',
			'localMedia.browse.folderInfoSize' => '佔用空間',
			'localMedia.browse.folderInfoScannedAt' => '最近掃描',
			'localMedia.browse.folderInfoNeverScanned' => '還沒掃描過',
			'localMedia.browse.folderInfoNoPath' => '這個來源沒有可開啟的目錄',
			'localMedia.browse.copyPath' => '複製路徑',
			'localMedia.browse.pathCopied' => '路徑已複製',
			'localMedia.tabFolders' => '檔案目錄',
			'localMedia.tabFavoriteVideos' => '精選影片',
			'localMedia.tabAllVideos' => '所有影片',
			'localMedia.tabAllImages' => '所有圖片',
			'localMedia.tabDownloadedVideos' => '下載完成影片',
			'localMedia.tabDownloadedGalleries' => '下載完成圖庫',
			'localMedia.title' => '本機檔案',
			'localMedia.sourceOnline' => 'Iwara 線上',
			'localMedia.manageSources' => '管理來源',
			'localMedia.moveToCategory' => '移到分類',
			'localMedia.manageCategories' => '管理分類',
			'localMedia.suggestedFolders' => '偵測到含有影片的資料夾',
			'localMedia.sortRecentlyAdded' => '最近加入',
			'localMedia.sortRecentlyPlayed' => '最近播放',
			'localMedia.sortName' => '名稱',
			'localMedia.sortDuration' => '時長',
			'localMedia.sortSize' => '大小',
			'localMedia.sortFolder' => '資料夾',
			'localMedia.sortRecentlyModified' => '最近修改',
			'localMedia.sortCount' => '數量',
			'localMedia.folderCardItemCount' => ({required Object count}) => '${count} 張',
			'localMedia.downloadsSource' => '已下載',
			'localMedia.builtInSourceHint' => '「已下載」由下載模組自動維護',
			'localMedia.filterByCategory' => '依分類篩選',
			'localMedia.longPressToCategorize' => '長按可移到分類',
			'localMedia.uncategorized' => '未分類',
			'localMedia.setCategoryFailed' => '設定分類失敗',
			'localMedia.categoryUpdated' => '已更新分類',
			'localMedia.addFolder' => '新增資料夾',
			'localMedia.addDeviceVideos' => '掃描裝置影片',
			'localMedia.mediaStoreSourceName' => '裝置影片',
			'localMedia.scanQueued' => '排隊等待掃描',
			'localMedia.itemInfo' => '檔案資訊',
			'localMedia.revealInFolder' => '在資料夾中顯示',
			'localMedia.rescanAll' => '全部重新掃描',
			'localMedia.rescanAllStarted' => ({required Object count}) => '開始重新掃描 ${count} 個來源',
			'localMedia.searchLibrary' => '搜尋',
			'localMedia.searchIncludeSubfolders' => '含子資料夾',
			'localMedia.searchThisFolderOnly' => '僅此資料夾',
			'localMedia.searchResultCount' => ({required Object count}) => '找到 ${count} 項',
			'localMedia.savedServers' => '已儲存的 NAS',
			'localMedia.newServer' => '連接新的 NAS',
			'localMedia.itemInfoLabels.size' => '大小',
			'localMedia.itemInfoLabels.resolution' => '解析度',
			'localMedia.itemInfoLabels.duration' => '時長',
			'localMedia.itemInfoLabels.modified' => '修改時間',
			'localMedia.itemInfoLabels.lastPlayed' => '上次播放',
			'localMedia.itemInfoLabels.neverPlayed' => '還沒看過',
			'localMedia.itemInfoLabels.completed' => '已看完',
			'localMedia.addSource' => '新增來源',
			'localMedia.addSourceKinds' => '資料夾 · NAS',
			'localMedia.openSettings' => '去設定開啟',
			'localMedia.removeSourceLoses' => ({required Object items}) => '以下內容會一起清除，重新新增也找不回來：${items}',
			'localMedia.loseProgress' => ({required Object count}) => '${count} 筆觀看進度',
			'localMedia.loseFavorites' => ({required Object count}) => '${count} 個精選',
			'localMedia.losePinned' => ({required Object count}) => '${count} 個常用目錄',
			'localMedia.loseHidden' => ({required Object count}) => '${count} 個隱藏設定',
			'localMedia.loseCovers' => ({required Object count}) => '${count} 張手選封面',
			'localMedia.renameSource' => '重新命名',
			'localMedia.renameSourceTitle' => '重新命名來源',
			'localMedia.renameSourceLabel' => '名稱',
			'localMedia.renamed' => '已重新命名',
			'localMedia.nasAggregateHint' => 'NAS 上的內容只收錄開啟過的資料夾。沒開啟過的資料夾，裡面的影片和圖片不會出現在這裡。',
			'localMedia.rescanDone' => ({required Object name}) => '「${name}」已更新',
			'localMedia.unknownSourceHint' => '這個來源需要更新版本的應用才能使用',
			'localMedia.missing.title' => '找不到這個檔案',
			'localMedia.missing.rescanFolder' => '重新掃描資料夾',
			'localMedia.missing.relistNas' => '重新列出這個資料夾',
			'localMedia.missing.removeFromList' => '從列表移除',
			'localMedia.missing.removed' => '已從列表移除，磁碟上的檔案沒有變動',
			'localMedia.missing.found' => '找到了',
			'localMedia.missing.nasGone' => ({required Object name}) => 'NAS 上已經找不到「${name}」：可能被刪除、移動或改了名。重新列一遍這個資料夾，就能看到它現在的樣子。',
			'localMedia.webdav.addNas' => '連接 NAS（WebDAV）',
			'localMedia.webdav.connectTitle' => '連接 NAS',
			'localMedia.webdav.editTitle' => '重新登入 NAS',
			'localMedia.webdav.hint' => '在 NAS 管理頁開啟 WebDAV 服務後，填入它的位址和帳號。',
			'localMedia.webdav.address' => '位址',
			'localMedia.webdav.addressHint' => '例如 192.168.1.10:5005',
			'localMedia.webdav.username' => '使用者名稱',
			'localMedia.webdav.password' => '密碼',
			'localMedia.webdav.displayName' => '名稱（可選）',
			'localMedia.webdav.connect' => '連接',
			'localMedia.webdav.invalidAddress' => '位址格式不對',
			'localMedia.webdav.errorAuth' => '使用者名稱或密碼不對',
			_ => null,
		} ?? switch (path) {
			'localMedia.webdav.errorUnreachable' => '連不上伺服器：檢查位址和連接埠，以及裝置和 NAS 是否在同一網路',
			'localMedia.webdav.errorNotWebdav' => '這個位址不是 WebDAV 服務',
			'localMedia.webdav.errorGeneric' => ({required Object code}) => '連接失敗（${code}）',
			'localMedia.webdav.errorCredUnreadable' => '讀取已儲存的密碼失敗，請稍後重試',
			'localMedia.webdav.certTitle' => '信任這個伺服器？',
			'localMedia.webdav.certBody' => '伺服器的憑證不受系統信任（NAS 自簽憑證常見這種情況）。請確認下面的指紋與 NAS 管理頁顯示的一致：',
			'localMedia.webdav.certChangedBody' => '這個伺服器的憑證和上次信任的不一樣。如果你沒有更換過 NAS 的憑證，可能有人在冒充它，請不要繼續。',
			'localMedia.webdav.trust' => '信任',
			'localMedia.webdav.pickRootTitle' => '選擇要加入的資料夾',
			'localMedia.webdav.serverRoot' => '根目錄',
			'localMedia.webdav.alreadyAdded' => '這個 NAS 資料夾已經加入過了',
			'localMedia.webdav.relogin' => '重新登入',
			'localMedia.webdav.stateAuthFailed' => '需要重新登入',
			'localMedia.webdav.stateCertUntrusted' => '伺服器憑證已變更',
			'localMedia.webdav.stateUnreachable' => '連不上 NAS',
			'localMedia.webdav.stateCredUnreadable' => '讀取密碼失敗',
			'localMedia.webdav.connected' => '已連接',
			'localMedia.webdav.errorForbidden' => '這個帳號沒有 WebDAV 存取權限：請在 NAS 的 WebDAV 設定裡為它開啟權限',
			'localMedia.webdav.errorTls' => '安全連線失敗：檢查位址開頭的 http:// 或 https:// 是否與 NAS 設定一致',
			'localMedia.webdav.errorTryHttps' => '如果 NAS 只開了 HTTPS，請在位址前加上 https://',
			'localMedia.webdav.previousStep' => '上一步',
			'localMedia.webdav.bannerUnreachable' => '連不上 NAS，下面是上次看到的內容',
			'localMedia.webdav.bannerAuthFailed' => '登入已失效，重新登入後才能看到最新內容',
			'localMedia.webdav.bannerCertUntrusted' => 'NAS 的憑證變了，確認之後才能繼續',
			'localMedia.webdav.bannerCredUnreadable' => '讀取儲存的密碼失敗，重新登入一次即可',
			'localMedia.mediaStoreUnavailable' => '裝置媒體索引僅在 Android 上可用',
			'localMedia.mediaStorePermissionDenied' => '未授予影片存取權限',
			'localMedia.mediaStorePermissionNeeded' => '需要授權才能讀取裝置影片',
			'localMedia.mediaStoreGrantAction' => '授權',
			'localMedia.rescan' => '重新掃描',
			'localMedia.scanning' => ({required Object count}) => '掃描中… 已找到 ${count} 個',
			'localMedia.scanFailed' => ({required Object reason}) => '掃描失敗：${reason}',
			'localMedia.scanTruncated' => ({required Object count}) => '這個資料夾太大了，只收了前 ${count} 個檔案。',
			'localMedia.sourceOverlaps' => ({required Object name}) => '已被資料夾「${name}」涵蓋',
			'localMedia.addedAsPinnedFolder' => ({required Object name, required Object source}) => '「${name}」在「${source}」裡面，已加到常用資料夾',
			'localMedia.alreadyPinnedFolder' => ({required Object name}) => '「${name}」已經在常用資料夾裡了',
			'localMedia.sourceAlreadyAdded' => ({required Object name}) => '已經新增過「${name}」',
			'localMedia.sourceContainsExisting' => ({required Object name}) => '裡面已經有新增過的資料夾「${name}」，暫時不能再新增它的上層資料夾',
			'localMedia.addSourceFailed' => '新增資料夾失敗',
			'localMedia.fileMissing' => '這個檔案已經不在磁碟上了',
			'localMedia.permissionDenied' => '未授予檔案存取權限，新增資料夾前需要先開啟',
			'localMedia.noVideosFound' => '這個資料夾裡沒有影片',
			'localMedia.emptyTitle' => '新增資料夾或連接 NAS，看你已有的影片',
			'localMedia.emptyPrivacyNote' => '只在本機讀取，不上傳任何東西。',
			'localMedia.removeSourceTitle' => ({required Object name}) => '移除「${name}」？',
			'localMedia.removeSourceBody' => '檔案本身一個不動，只是把它從本機媒體庫移出去。',
			'localMedia.remove' => '移除',
			'localMedia.removeFolder' => '移除來源',
			'localMedia.removeFolderSelectTitle' => '選擇要移除的來源',
			'localMedia.longPressToRemove' => '長按可移除這個資料夾',
			'localMedia.clearProgress' => '清除本機觀看記錄',
			'localMedia.clearProgressCount' => ({required Object count}) => '共 ${count} 筆',
			'localMedia.clearProgressEmpty' => '還沒有任何本機觀看記錄',
			'localMedia.clearProgressTitle' => '清除本機觀看記錄？',
			'localMedia.clearProgressBody' => '只刪觀看進度和「已看完」標記，磁碟上的檔案和已加入的資料夾一個不動。',
			'localMedia.clearProgressDone' => ({required Object count}) => '已清除 ${count} 筆本機觀看記錄',
			'localMedia.clearAction' => '清除',
			'localMedia.iosManualRescanNotice' => 'iOS 不會自動發現新檔案，新增或刪除檔案後需要手動重新掃描。',
			'historyPage.removeFromHistory' => '從歷史中刪除',
			'historyPage.removed' => '已從歷史中刪除',
			'historyPage.watchedTo' => ({required Object time}) => '看到 ${time}',
			'historyPage.finished' => '已看完',
			'historyPage.clearTabTitle' => ({required Object tab}) => '清空「${tab}」',
			'historyPage.clearTabConfirm' => ({required Object tab}) => '將刪除「${tab}」中的全部歷史記錄，以及對應影片的觀看進度。此操作無法復原。',
			'historyPage.rangeByLastViewed' => '依最後瀏覽時間篩選',
			'ai.title' => 'AI',
			'ai.providers' => '供應商',
			'ai.providersHint' => '新增一個或多個 AI 供應商，再為每項功能指定用哪一個。',
			'ai.addProvider' => '新增供應商',
			'ai.noProviders' => '還沒有供應商。新增一個之後，翻譯、搜尋和小尾巴才能用上 AI。',
			'ai.pickPreset' => '選擇供應商',
			'ai.providerNameLabel' => '名稱',
			'ai.apiKey' => 'API 金鑰',
			'ai.baseUrl' => '端點位址',
			'ai.model' => '模型',
			'ai.modelPick' => '選擇模型',
			'ai.modelEmpty' => '沒抓到模型列表，直接填模型名也可以',
			'ai.advanced' => '進階',
			'ai.reasoning' => '推理模型',
			'ai.streaming' => '串流輸出',
			'ai.structuredOutput' => '結構化輸出',
			'ai.structuredOutputHint' => 'AI 搜尋要用它。不少中轉端點並不支援，搜尋老是失敗就關掉。',
			'ai.temperature' => '溫度',
			'ai.maxTokens' => '輸出上限（token）',
			'ai.maxTokensAuto' => '自動（模型上限）',
			'ai.test' => '測試',
			'ai.testOk' => '連線正常',
			'ai.deleteProvider' => '刪除供應商',
			'ai.usedBy' => '正在用於',
			'ai.taskBindings' => '功能分配',
			'ai.taskBindingsHint' => '每項功能可以指定不同的供應商。',
			'ai.taskTranslate' => '翻譯',
			'ai.taskSearch' => 'AI 搜尋',
			'ai.taskSignature' => '小尾巴',
			'ai.taskAuto' => '自動',
			'ai.usage' => '用量',
			'ai.usageCalls' => '呼叫',
			'ai.usageTokens' => 'token',
			'ai.usageFailures' => '失敗',
			'ai.usageReset' => '清空統計',
			'ai.usageEmpty' => '還沒有呼叫紀錄',
			'ai.openSettings' => '前往 AI 設定',
			'ai.notConfigured' => '未設定',
			'ai.searchTitle' => 'AI 搜尋',
			'ai.searchHint' => '用一句話描述你想找什麼，AI 會替你填好搜尋詞和篩選條件。',
			'ai.searchPlaceholder' => '例如：播放量破萬的最新 MMD',
			'ai.searchApply' => '用這些條件搜尋',
			'ai.searchEmpty' => '沒能從這句話裡解析出搜尋條件，換個說法試試',
			'ai.searchFilters' => '篩選條件',
			'ai.searchSwitchSegment' => ({required Object segment}) => '切換到「${segment}」',
			'ai.searchGenerating' => '正在理解…',
			'ai.searchRetrying' => '上一次失敗了，正在重試…',
			'ai.searchRetryReason' => ({required Object reason}) => '失敗原因：${reason}',
			'ai.searchStageWaiting' => '已送出請求，等待回應…',
			'ai.searchStageThinkingNext' => '正在繼續思考…',
			'ai.searchStageReasoning' => '正在推理…',
			'ai.searchStageTool' => '正在試搜…',
			'ai.searchStageDrafting' => ({required Object chars}) => '正在寫答案 · 已 ${chars} 字',
			'ai.searchStageParsing' => '正在整理結果…',
			'ai.searchThinking' => '思考過程',
			'ai.searchKeywordNeedsQuotes' => '這個關鍵詞沒加引號，iwara 會把它拆碎了鬆散匹配——按這個排序，第一頁多半與它無關。給它加上英文雙引號，或者改成按相關度排序。',
			'ai.searchToolProbing' => ({required Object query}) => '試搜 ${query}',
			'ai.searchToolFound' => ({required Object count, required Object titles}) => '約 ${count} 筆 · ${titles}',
			'ai.searchToolFailed' => ({required Object reason}) => '試搜失敗：${reason}',
			'ai.searchToolFilterCount' => ({required Object count}) => '${count} 個篩選',
			'ai.searchToolExpanded' => ({required Object tags}) => '按 ${tags} 補搜',
			'ai.searchToolLookupTags' => ({required Object terms}) => '查標籤 ${terms}',
			'ai.searchToolTagMissing' => '詞庫裡沒有',
			'ai.searchToolFindUser' => ({required Object name}) => '查作者 ${name}',
			'ai.searchToolUsersFound' => ({required Object count, required Object users}) => '${count} 位 · ${users}',
			'ai.searchPlanTitle' => '搜尋方案',
			'ai.searchPlanEstimate' => ({required Object count}) => '約 ${count} 筆',
			'ai.searchToolCount' => ({required Object count}) => '查了 ${count} 次',
			'ai.searchWillExpandTags' => '會自動按標籤補搜',
			'ai.searchTraceReasoning' => '推理',
			'ai.searchFiltersDropped' => ({required Object count}) => '已移除 ${count} 條本板塊沒有的篩選。',
			'ai.revealKey' => '顯示',
			'ai.hideKey' => '隱藏',
			'ai.connection' => '連線',
			'ai.providerEnabled' => '啟用',
			'ai.providerEnabledHint' => '關掉之後設定還在，只是不再用這一家。',
			'ai.providerModelCount' => ({required Object count}) => '${count} 個模型',
			'ai.noModels' => '沒有模型',
			'ai.noModelsHint' => '還沒有模型。從伺服器拉一張清單，或者直接填模型名。',
			'ai.missingApiKey' => '缺少金鑰',
			'ai.providerGone' => '這家供應商已經不在了。',
			'ai.deleteProviderConfirm' => '刪除這家供應商？它底下的模型和功能分配會一起消失。',
			'ai.getApiKey' => '去拿一個金鑰',
			'ai.providerDocs' => '文件',
			'ai.models' => '模型',
			'ai.fetchModels' => '從伺服器拉取',
			'ai.fetchModelsHint' => '從這個端點真有的模型裡挑，不用猜名字。',
			'ai.addModel' => '手填模型名',
			'ai.deleteModel' => '移除模型',
			'ai.modelUnknown' => '目錄裡沒有這條，能力未知',
			'ai.serverDefaultModel' => '伺服器預設模型',
			'ai.resetToDefault' => '重設為預設',
			'ai.contextWindow' => ({required Object tokens}) => '上下文 ${tokens}',
			'ai.capFunctionCall' => '函式呼叫',
			'ai.capReasoning' => '推理',
			'ai.capStructuredOutput' => 'JSON 輸出',
			'ai.capVision' => '看圖',
			'ai.capFileInput' => '讀檔案',
			'ai.triOn' => '開',
			'ai.triOff' => '關',
			'ai.triAutoOn' => '自動（開）',
			'ai.triAutoOff' => '自動（關）',
			'ai.triAutoUnknown' => '自動（未知）',
			'ai.endpointPreview' => ({required Object url}) => '實際會請求 ${url}',
			'ai.endpointTrailingSlash' => '結尾這個斜線會讓路徑裡多出一個 //。',
			'ai.endpointMissingVersion' => '沒有版本段——多數 OpenAI 相容端點要帶 /v1。',
			'ai.modelOverrideHint' => '下面每一項都可以不填。不動它就跟著模型自己的能力和內建目錄走。',
			'ai.followCatalog' => ({required Object value}) => '跟隨目錄：${value}',
			'ai.userOverride' => '你改過了',
			'ai.sendTemperature' => '下發 temperature',
			'ai.sendTemperatureHint' => '有的端點收到這個參數會直接拒絕請求。',
			'ai.maxTokensFromCatalog' => ({required Object tokens}) => '目錄裡寫的是 ${tokens}',
			'ai.contextWindowLabel' => '上下文長度',
			'ai.contextWindowUnknown' => '目錄裡沒記，照模型文件填',
			'ai.maxTokensHint' => '留空＝跟隨目錄。填 0 ＝ 根本不發這個參數，由伺服器用該模型自己的上限。',
			'ai.catalogVersion' => ({required Object version}) => '供應商目錄 ${version}',
			'ai.catalogMissing' => '供應商目錄還沒就緒。',
			'ai.searchModel' => '搜尋模型',
			'ai.searchProvider' => '搜尋供應商',
			'ai.customProvider' => '自訂（OpenAI 相容端點）',
			'ai.customProviderHint' => '清單裡沒有的中轉或自建閘道走這條。',
			'ai.wizardNext' => '下一步',
			'ai.wizardApiKeyTitle' => '填金鑰',
			'ai.wizardModelsTitle' => '選模型',
			'ai.wizardVerifyTitle' => '驗證',
			'ai.wizardModelsHint' => '這些是端點自己報上來的，挑你想用的。',
			'ai.wizardModelsFallbackHint' => '沒拉到清單，這些是這一家常見的模型。',
			'ai.wizardNoModels' => '拿不到清單。跳過這一步，回頭手填模型名也行——模型名留空同樣能用，伺服器會挑它的預設模型。',
			'ai.wizardVerifyHint' => '真發一次請求。清單裡有的模型不一定能用，而這家端點認不認 JSON schema，也只有發一次才知道。',
			'ai.wizardCheckChat' => '發一條測試訊息',
			'ai.wizardCheckSchema' => '偵測 JSON 輸出支援',
			'ai.wizardCheckSchemaWarn' => '這家端點會忽略 JSON schema。AI 搜尋仍然能用（走提示詞契約那條路），只是慢一點。',
			'ai.unsavedBadge' => 'Unsaved changes',
			'ai.unsavedTitle' => 'Unsaved changes',
			'ai.unsavedBody' => 'This page has changes you haven\'t saved yet. Leaving now discards them.',
			'ai.saveAndLeave' => 'Save and leave',
			'ai.discardChanges' => 'Discard',
			'ai.savedToast' => 'Saved',
			'followSearch.scopeLoaded' => '已載入',
			'followSearch.scopeAll' => '整個清單',
			'followSearch.hint' => '搜尋暱稱或 @使用者名稱',
			'followSearch.loaded' => '已載入資料',
			'followSearch.all' => '全量搜尋',
			'followSearch.loadedCount' => ({required Object count, required Object total}) => '已載入 ${count} / ${total}',
			'followSearch.noLoadedMatches' => '已載入資料中沒有符合的結果，可嘗試全量搜尋。',
			'followSearch.noAllMatches' => '完整清單中沒有符合的結果。',
			'followSearch.noLocalMatches' => '沒有符合的特別關注。',
			'followSearch.probing' => '正在探測介面支援的最大分頁大小…',
			'followSearch.complete' => ({required Object count, required Object size, required Object rounds}) => '全量資料已就緒：${count} 位使用者 · 每頁 ${size} 筆 · 共 ${rounds} 次請求',
			'followSearch.incomplete' => '全量資料尚未載入完整，仍可搜尋已載入結果。',
			'followSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 位使用者 · 每頁 ${size} 筆 · 請求 ${done} / 約 ${rounds} 輪 · 預計還需 ${time}',
			'followSearch.longWait' => '清單較大時可能需要等待很久。預估已增加等待餘裕，並會依實際請求速度更新。',
			'followSearch.failed' => '載入未完成，可搜尋已載入結果或重試。',
			'followSearch.cancelled' => '已取消載入，已取得的資料會保留。',
			'followSearch.seconds' => ({required Object value}) => '${value} 秒',
			'followSearch.minutes' => ({required Object value}) => '${value} 分鐘',
			'followSearch.continueSearch' => '繼續載入',
			'pagedSearch.mediaHint' => '搜尋標題或作者',
			'pagedSearch.authorWorksHint' => '搜尋該作者的作品',
			'pagedSearch.nameHint' => '搜尋名稱',
			'pagedSearch.noMatches' => '沒有符合的結果。',
			'pagedSearch.scopeLoaded' => '已載入',
			'pagedSearch.scopeAll' => '整個清單',
			'pagedSearch.all' => '全量搜尋',
			'pagedSearch.loadedCount' => ({required Object count, required Object total}) => '已載入 ${count} / ${total}',
			'pagedSearch.noLoadedMatches' => '已載入資料中沒有符合的結果，可嘗試全量搜尋。',
			'pagedSearch.noAllMatches' => '完整清單中沒有符合的結果。',
			'pagedSearch.probing' => '正在探測介面支援的最大分頁大小…',
			'pagedSearch.complete' => ({required Object count, required Object size, required Object rounds}) => '全量資料已就緒：${count} 項 · 每頁 ${size} 筆 · 共 ${rounds} 次請求',
			'pagedSearch.incomplete' => '全量資料尚未載入完整，仍可搜尋已載入結果。',
			'pagedSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 項 · 每頁 ${size} 筆 · 請求 ${done} / 約 ${rounds} 輪 · 預計還需 ${time}',
			'pagedSearch.longWait' => '清單較大時可能需要等待很久。預估已增加等待餘裕，並會依實際請求速度更新。',
			'pagedSearch.failed' => '載入未完成，可搜尋已載入結果或重試。',
			'pagedSearch.cancelled' => '已取消載入，已取得的資料會保留。',
			'pagedSearch.seconds' => ({required Object value}) => '${value} 秒',
			'pagedSearch.minutes' => ({required Object value}) => '${value} 分鐘',
			'pagedSearch.continueSearch' => '繼續載入',
			'poll.title' => '投票',
			'poll.chooseThenVote' => '選一個選項，再點「投票」',
			'poll.vote' => '投票',
			'poll.voteIrreversible' => '投出後無法修改',
			'poll.youVoted' => '你已投票',
			'poll.totalVotes' => ({required Object count}) => '共 ${count} 票',
			'poll.loginToVote' => '登入後投票',
			'poll.notFound' => '這個投票已被刪除',
			'poll.loadFailed' => '投票載入失敗',
			'poll.alreadyVoted' => '你已經投過這個投票了',
			'poll.voteFailed' => '投票未能送出',
			'poll.copyLink' => '複製投票連結',
			'poll.translateFailed' => '投票翻譯失敗',
			'frameInterp.title' => '補幀任務',
			'frameInterp.action' => '補幀（產生 2 倍幀率版本）',
			'frameInterp.playInterpolated' => '播放補幀版本',
			'frameInterp.playOriginal' => '播放原影片',
			'frameInterp.deleteInterpolated' => '同時刪除補幀版本',
			'frameInterp.deleteInterpolatedDesc' => '補幀後的影片檔案和它的任務紀錄一起刪除',
			'frameInterp.deleteInterpolatedOnly' => '刪除補幀版本',
			'frameInterp.deleteInterpolatedOnlyTitle' => '刪除補幀版本？',
			'frameInterp.deleteInterpolatedOnlyBody' => '只刪除補幀後的影片檔案和它的任務紀錄，原影片保留不動。之後還可以重新補幀。',
			'frameInterp.interpolatedDeleted' => '已刪除補幀版本',
			'frameInterp.deleteInterpolatedFailed' => '補幀版本沒有刪掉，檔案可能正被佔用或沒有權限',
			'frameInterp.viewTasks' => '查看補幀任務',
			'frameInterp.badge' => '補幀',
			'frameInterp.fpsBadge' => ({required Object fps}) => '${fps} 幀',
			'frameInterp.specLine' => ({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} fps',
			'frameInterp.runningDetail' => ({required Object percent, required Object speed}) => '${percent}% · ${speed} fps',
			'frameInterp.preparing' => '準備中…',
			'frameInterp.outputMissing' => '補幀檔案已不存在',
			'frameInterp.empty' => '還沒有補幀任務',
			'frameInterp.emptyHint' => '在「本機檔案」或「下載列表」中對影片選擇「補幀」。',
			'frameInterp.clearFinished' => '清除已結束的記錄',
			'frameInterp.status.pending' => '排隊中',
			'frameInterp.status.running' => '處理中',
			'frameInterp.status.completed' => '已完成',
			'frameInterp.status.failed' => '失敗',
			'frameInterp.status.cancelled' => '已取消',
			'frameInterp.actions.play' => '播放',
			'frameInterp.actions.cancel' => '取消',
			'frameInterp.actions.retry' => '重試',
			'frameInterp.actions.delete' => '刪除記錄',
			'frameInterp.actions.revealInFolder' => '在資料夾中顯示',
			'frameInterp.confirm.cancelTitle' => '取消這個任務？',
			'frameInterp.confirm.cancelContent' => '已處理的進度會遺失，之後可以從頭重試。',
			'frameInterp.confirm.deleteTitle' => '刪除這筆記錄？',
			'frameInterp.confirm.deleteContent' => '原始影片不會受到影響。',
			'frameInterp.confirm.deleteOutput' => '同時刪除補幀檔案',
			'frameInterp.confirm.clearTitle' => '清除已結束的記錄？',
			'frameInterp.confirm.clearContent' => '補幀檔案會保留在磁碟上，只會移除記錄。',
			'frameInterp.confirm.enqueueTitle' => '加入補幀？',
			'frameInterp.confirm.enqueueAction' => '開始補幀',
			'frameInterp.confirm.fpsUnit' => '幀/秒',
			'frameInterp.confirm.saveNote' => '另存為新檔案，原影片保留不動',
			'frameInterp.confirm.resetTitle' => '暫不支援斷點續傳，以下情況會從頭開始：',
			'frameInterp.confirm.resetBackground' => '切到其他 App 或鎖定螢幕',
			'frameInterp.confirm.resetClosed' => '關閉 App，或 App 被系統清理',
			'frameInterp.toast.queued' => '已加入補幀佇列',
			'frameInterp.toast.completed' => ({required Object title}) => '補幀完成：${title}',
			'frameInterp.toast.failed' => ({required Object title}) => '補幀失敗：${title}',
			'frameInterp.reject.sourceMissing' => '影片檔案已不存在',
			'frameInterp.reject.alreadyInterpolated' => '這已經是補幀後的影片',
			'frameInterp.reject.alreadyQueued' => '此影片已在補幀佇列中',
			'frameInterp.reject.alreadyDone' => '此影片已有補幀版本',
			'frameInterp.reject.hdr' => '目前不支援 HDR 影片',
			'frameInterp.reject.resolutionTooLarge' => '解析度過高，無法補幀',
			'frameInterp.reject.unreadable' => '無法讀取此影片',
			'frameInterp.reject.noGpu' => '找不到可用的顯示卡（需要支援 Vulkan）',
			'frameInterp.error.unknown' => '發生了一點問題',
			'frameInterp.error.openInput' => '無法開啟影片',
			'frameInterp.error.noVideo' => '檔案中沒有影片軌',
			'frameInterp.error.decoder' => '影片解碼失敗',
			'frameInterp.error.hdrUnsupported' => '目前不支援 HDR 影片',
			'frameInterp.error.noGpu' => '找不到可用的顯示卡',
			'frameInterp.error.model' => '補幀模型載入失敗，可嘗試重新安裝元件',
			'frameInterp.error.encoder' => '沒有可用的影片編碼器',
			'frameInterp.error.openOutput' => '無法建立輸出檔案',
			'frameInterp.error.write' => '寫入失敗，可能是磁碟空間不足',
			'frameInterp.error.interpolate' => '處理失敗，可能是顯示記憶體不足',
			'frameInterp.error.componentUnavailable' => '補幀元件無法使用',
			'frameInterp.error.interrupted' => '應用程式關閉導致任務中斷',
			'frameInterp.error.finalizeFailed' => '成品檔案儲存失敗',
			'frameInterp.error.sourceMissing' => '影片檔案已不存在',
			'frameInterp.error.backgrounded' => '應用程式切到了背景，回到前景後會自動重新開始',
			'frameInterp.error.remoteUnreachable' => '連不上處理補幀的電腦',
			'frameInterp.error.remoteUnauthorized' => '電腦已撤銷配對，請重新配對',
			'frameInterp.error.remoteRejected' => '電腦沒能處理這部影片',
			'frameInterp.error.remoteCancelled' => '在電腦上被取消了',
			'frameInterp.notification.title' => '正在補幀',
			'frameInterp.notification.titleWithQueue' => ({required Object count}) => '正在補幀 · ${count} 個排隊',
			'frameInterp.notification.waiting' => '等待開始',
			'frameInterp.component.unsupported' => '此裝置暫不支援補幀',
			'frameInterp.remote.entry' => '交給電腦補幀',
			'frameInterp.remote.title' => '區域網路補幀',
			'frameInterp.remote.preferRemote' => '補幀交給電腦',
			'frameInterp.remote.unpair' => '取消配對',
			'frameInterp.remote.unpairConfirm' => ({required Object name}) => '取消與「${name}」的配對？之後的補幀會在本機處理。',
			'frameInterp.remote.myComputer' => '我的電腦',
			'frameInterp.remote.address' => '位址',
			'frameInterp.remote.nearby' => '附近的電腦',
			'frameInterp.remote.manualAdd' => '手動輸入位址',
			'frameInterp.remote.addressHint' => '例如 192.168.1.5:47821',
			'frameInterp.remote.addressInvalid' => '位址格式不對',
			'frameInterp.remote.probeFailed' => '這個位址上沒有找到補幀服務',
			'frameInterp.remote.pairTooMany' => '嘗試次數太多，請稍等片刻，用電腦上新的配對碼再試',
			'frameInterp.remote.pairUnreachable' => '連不上這台電腦',
			'frameInterp.remote.pairError' => '配對失敗',
			'frameInterp.remote.hostTitle' => '區域網路補幀服務',
			'frameInterp.remote.hostStartFailed' => ({required Object error}) => '服務沒能啟動：${error}',
			'frameInterp.remote.pairingCode' => '配對碼',
			'frameInterp.remote.firewallHint' => '手機搜不到這台電腦時，檢查系統防火牆是否放行了本應用，或在手機上手動輸入上面的位址。',
			'frameInterp.remote.pairedDevices' => '已配對的手機',
			'frameInterp.remote.revoke' => '撤銷',
			'frameInterp.remote.revokeConfirm' => ({required Object name}) => '撤銷後「${name}」不能再把補幀交給這台電腦，需要重新配對。',
			'frameInterp.remote.thisDevice' => '本機',
			'frameInterp.remote.online' => '線上',
			'frameInterp.remote.offline' => '連不上',
			'frameInterp.remote.troubleshoot' => '搜不到電腦？',
			'frameInterp.remote.checkSameWifi' => '手機和電腦連同一個 Wi-Fi',
			'frameInterp.remote.checkVpn' => '關掉手機上的 VPN 或代理',
			'frameInterp.remote.checkFirewall' => '電腦防火牆放行本應用',
			'frameInterp.remote.checkRouter' => '路由器沒開 AP 隔離，不是訪客網路',
			'frameInterp.remote.pairedAt' => ({required Object time}) => '配對於 ${time}',
			'frameInterp.remote.copyAddress' => '複製位址',
			'frameInterp.remote.firstUseHostTitle' => '讓手機也能用這台電腦補幀？',
			'frameInterp.remote.firstUseHostBody' => '開啟「區域網路補幀服務」後，同一 Wi-Fi 下的手機可以把補幀交給這台電腦來算，比在手機上快得多。之後可以在「設定 › 區域網路補幀」裡隨時關閉。',
			'frameInterp.remote.firstUseHostAction' => '開啟服務',
			'frameInterp.remote.firstUseNotNow' => '暫不',
			'frameInterp.remote.firstUseClientTitle' => '交給電腦補幀？',
			'frameInterp.remote.firstUseClientBody' => '在手機上補幀很慢，一段影片可能要算很久。如果同一 Wi-Fi 下有一台裝了本應用的電腦，可以讓它來算。',
			'frameInterp.remote.firstUseClientLocal' => '在手機上補幀',
			'frameInterp.remote.firstUseClientConnect' => '連接電腦',
			'frameInterp.remote.checkDesktopService' => '在電腦上開啟本應用，進入「設定 › 區域網路補幀」，開啟「區域網路補幀服務」',
			'frameInterp.remote.hostHelpTitle' => '這個頁面是做什麼的？',
			'frameInterp.remote.hostHelpWhat' => '讓同一個 Wi-Fi 下的手機把補幀任務交給這台電腦：電腦算得快，手機不發燙也不耗電。',
			'frameInterp.remote.hostHelpStep1' => '在這裡開啟「區域網路補幀服務」',
			'frameInterp.remote.hostHelpStep2' => '在手機上進入「設定 › 區域網路補幀」，點這台電腦，輸入這裡顯示的配對碼',
			'frameInterp.remote.hostHelpStep3' => '之後手機發起的補幀會在這台電腦上執行，完成後手機自動取回成品',
			'frameInterp.remote.hostHelpKeepOpen' => '處理期間讓本應用保持執行；手機和電腦要連同一個 Wi-Fi',
			'frameInterp.remote.fromDevice' => ({required Object name}) => '來自 ${name}',
			'frameInterp.remote.uploading' => ({required Object percent}) => '正在傳到電腦 · ${percent}%',
			'frameInterp.remote.queued' => ({required Object count}) => '在電腦上排隊 · 前面還有 ${count} 個',
			'frameInterp.remote.remotePreparing' => '電腦準備中…',
			'frameInterp.remote.processing' => ({required Object percent, required Object speed}) => '電腦處理中 · ${percent}% · ${speed} 幀/秒',
			'frameInterp.remote.downloading' => ({required Object percent}) => '正在取回 · ${percent}%',
			'tagsPromo.line' => '標籤太少？管理標籤麻煩？推薦作者試試我們的網頁擴充功能',
			'tagsPromo.title' => '讓作者更方便地打標籤',
			'tagsPromo.tagline' => '給創作者的 Iwara 網頁端增強 · 電腦瀏覽器使用',
			'tagsPromo.intro' => '把它推薦給作者，作者為作品挑標籤、整理標籤都會省事很多。',
			'tagsPromo.fTags' => '多語言標籤選擇',
			'tagsPromo.fPublish' => '分步發布',
			'tagsPromo.fDrafts' => '草稿與範本',
			'tagsPromo.fWall' => '作品管理牆',
			'tagsPromo.open' => '查看擴充功能',
			'userRole.user' => '一般使用者',
			'userRole.current' => '目前身分',
			'userRole.limitedCan' => '可以留言、發論壇文章和回覆，也能上傳作品',
			'userRole.limitedReview' => '發出的內容要先經版主審核：幾分鐘到幾天不等',
			'userRole.limitedPromote' => '升級看的是留言和論壇回覆：通過審核的夠多後自動升為一般使用者，不是靠上傳影片或圖庫',
			'userRole.limitedBanned' => '曾被封鎖的帳號會降到這裡，且不會自動升級',
			'userRole.restrictedBasic' => '只能使用網站最基礎的功能',
			'userRole.restrictedNoInteract' => '不能與其他使用者有任何互動',
			'userRole.restrictedWho' => '用於被封鎖的帳號或特殊情況',
			'userRole.admin' => '管理員',
			'userRole.adminDesc' => '可以使用網站的全部功能。',
			'userRole.officer' => '管理官',
			'userRole.officerDesc' => '可以管理網站頁面和規則等後台功能，並擁有最高級別的處理權限。',
			'userRole.moderator' => '版主',
			'userRole.moderatorDesc' => '負責基礎的社群管理：封鎖使用者、編輯或刪除使用者發布的內容。',
			'userRole.janitor' => '社群助理',
			'userRole.janitorDesc' => '可以存取一般人看不到的頁面（如私人影片、管理面板），並能發出警告；同時享有進階會員的全部權益。',
			'userRole.limited' => '受限使用者',
			'userRole.restricted' => '限制使用者',
			'donate.button' => '打賞',
			'donate.title' => ({required Object name}) => '支持 ${name}',
			'donate.lead' => 'Iwara 上的打賞使用站內貨幣 Wura 完成，需要到網頁版操作。',
			'donate.step1Title' => '準備 Wura',
			'donate.step1' => '在 Iwara 商店購買 Wura 兌換券，兌換碼會寄到信箱',
			'donate.step2Title' => '兌換到錢包',
			'donate.step2' => '在網頁版兌換兌換碼，餘額會出現在你的錢包裡',
			'donate.step3Title' => '在主頁上打賞',
			'donate.step3' => ({required Object name}) => '打開 ${name} 的主頁，點「捐」，填好數量和留言即可',
			'donate.whatIsWura' => '什麼是 Wura？',
			'donate.loadFailed' => '說明沒有載入，可以先到網頁版看看',
			'donate.openWeb' => '前往網頁版打賞',
			'donate.whyOnlySome' => ({required Object program}) => '為什麼有的作者有這個按鈕，有的沒有？只有加入 Iwara「${program}」的作者才能收打賞，所以按鈕只會出現在他們的影片、圖庫和主頁上。',
			'donate.programName' => '創作者計畫',
			'tagPicker.title' => '標籤',
			'tagPicker.searchHint' => '搜尋標籤',
			'tagPicker.clearSearch' => '清除搜尋',
			'tagPicker.translatedShort' => '譯',
			'tagPicker.originalShort' => '原',
			'tagPicker.showTranslated' => '顯示譯名',
			'tagPicker.showOriginal' => '顯示原名',
			'tagPicker.browseAll' => '瀏覽全部標籤',
			'tagPicker.browseByGroup' => '按分組瀏覽',
			'tagPicker.back' => '返回',
			'tagPicker.close' => '關閉',
			'tagPicker.recommended' => '推薦',
			'tagPicker.allGroups' => '全部分組',
			'tagPicker.searchTitle' => '搜尋',
			'tagPicker.noMatch' => '沒有符合的標籤',
			'tagPicker.unknownTag' => '未收錄',
			'tagPicker.exclude' => '排除',
			'tagPicker.toInclude' => '改為包含',
			'tagPicker.toExclude' => '改為排除',
			'tagPicker.select' => '選取',
			'tagPicker.deselect' => '取消選取',
			'tagPicker.removeTag' => ({required Object name}) => '移除 ${name}',
			'tagPicker.modeAll' => '全部',
			'tagPicker.modeAny' => '任一',
			'tagPicker.modeLabel' => '多個標籤的比對方式',
			'tagPicker.clear' => '清空',
			'tagPicker.cancel' => '取消',
			'tagPicker.apply' => '套用',
			'tagPicker.done' => '完成',
			'tagPicker.selectedCount' => ({required Object n}) => '已選 ${n} 個',
			'tagPicker.limitUsed' => ({required Object used, required Object limit}) => '已用 ${used} / ${limit}',
			'tagPicker.limitReached' => ({required Object limit}) => '最多 ${limit} 個',
			'tagPicker.alreadyListed' => '已在名單裡',
			'tagPicker.sameAs' => ({required Object name}) => '同 ${name}',
			'tagPicker.otherBlock' => '其他',
			'tagPicker.drillInto' => ({required Object name, required Object n}) => '${name} 底下的 ${n} 個標籤',
			'tagPicker.toc' => '本頁目錄',
			'tagPicker.needCategory' => '選一個分類',
			'tagPicker.home.pool' => '常用',
			'tagPicker.home.recent' => '最近',
			'tagPicker.home.used' => '用過',
			'tagPicker.home.sens' => '敏感',
			'tagPicker.home.folderTop' => '夾內標籤',
			'tagPicker.home.hot' => '熱門',
			'tagPicker.home.mine' => '我的常用',
			'tagPicker.work.characters' => '角色',
			'tagPicker.work.sequels' => '分部 · 續作',
			'tagPicker.work.others' => '其他',
			'tagPicker.display.actions' => '標籤操作',
			'tagPicker.display.watch' => '看影片',
			'tagPicker.display.favorite' => '常用',
			'tagPicker.display.block' => '封鎖',
			'tagPicker.display.copy' => '複製',
			'tagPicker.display.watchTag' => ({required Object name}) => '看「${name}」的影片',
			'tagPicker.display.addFavorite' => '加入常用',
			'tagPicker.display.removeFavorite' => '移出常用',
			'tagPicker.display.blockTag' => '封鎖這個標籤',
			'tagPicker.display.copyId' => '複製原名',
			'tagPicker.display.copied' => ({required Object id}) => '已複製 ${id}',
			'tagPicker.manage.blockTitle' => '封鎖標籤',
			'tagPicker.manage.add' => '加入',
			'tagPicker.manage.replaceTitle' => '換一個標籤',
			'tagPicker.manage.replace' => '替換',
			'tagPicker.manage.details' => '詳情',
			'tagPicker.manage.unblockTag' => '取消封鎖這個標籤',
			'tagPicker.groups.work' => '作品',
			'tagPicker.groups.character' => '角色',
			'tagPicker.groups.music' => '音樂',
			'tagPicker.groups.genre' => '題材',
			'tagPicker.groups.appearance' => '外觀',
			'tagPicker.groups.outfit' => '服裝',
			'tagPicker.groups.adult' => '成人',
			'tagPicker.groups.creator' => '作者',
			'tagPicker.groups.format' => '規格',
			'tagPicker.groups.category' => '分類',
			'tagPicker.groups.other' => '其他',
			'tagPicker.subs.work_game' => '遊戲',
			'tagPicker.subs.work_anime_manga' => '動漫',
			'tagPicker.subs.work_vtuber' => 'VTuber',
			'tagPicker.subs.work_vocal_synth' => '虛擬歌手',
			'tagPicker.subs.work_film_tv' => '影視',
			'tagPicker.subs.work_other' => '其他',
			_ => null,
		} ?? switch (path) {
			'tagPicker.subs.character_game' => '遊戲',
			'tagPicker.subs.character_anime_manga' => '動漫',
			'tagPicker.subs.character_vtuber' => 'VTuber',
			'tagPicker.subs.character_vocal_synth' => '虛擬歌手',
			'tagPicker.subs.character_film_tv' => '影視',
			'tagPicker.subs.character_original' => '原創',
			'tagPicker.subs.character_other' => '其他',
			'tagPicker.subs.music_song' => '歌曲',
			'tagPicker.subs.music_artist' => '歌手 · 團體',
			'tagPicker.subs.appearance_hair_eyes' => '髮色 · 瞳色',
			'tagPicker.subs.appearance_body' => '身材',
			'tagPicker.subs.appearance_species' => '種族 · 獸耳',
			'tagPicker.subs.appearance_other' => '其他',
			'tagPicker.subs.outfit_swimwear' => '泳裝',
			'tagPicker.subs.outfit_underwear' => '內衣',
			'tagPicker.subs.outfit_uniform' => '制服',
			'tagPicker.subs.outfit_traditional' => '傳統服飾',
			'tagPicker.subs.outfit_costume' => '角色服',
			'tagPicker.subs.outfit_accessory' => '配飾',
			'tagPicker.subs.outfit_exposure' => '穿著狀態',
			'tagPicker.subs.outfit_other' => '其他',
			'tagPicker.subs.act_sex' => '性愛',
			'tagPicker.subs.act_oral' => '口',
			'tagPicker.subs.act_anal' => '後庭',
			'tagPicker.subs.act_masturbation' => '自慰',
			'tagPicker.subs.act_toy' => '道具',
			'tagPicker.subs.act_group' => '多人',
			'tagPicker.subs.act_position' => '體位',
			'tagPicker.subs.act_other' => '其他行為',
			'tagPicker.subs.fetish_relationship' => '關係',
			'tagPicker.subs.fetish_domination' => '支配',
			'tagPicker.subs.fetish_body' => '身體',
			'tagPicker.subs.fetish_fluid' => '體液',
			'tagPicker.subs.fetish_monster' => '異種',
			'tagPicker.subs.fetish_other' => '其他癖好',
			'tagPicker.subs.genre_dance' => '舞蹈',
			'tagPicker.subs.genre_story' => '劇情',
			'tagPicker.subs.genre_music_video' => 'MV · 翻跳',
			'tagPicker.subs.genre_animation' => '畫風 · 動畫',
			'tagPicker.subs.genre_parody' => '惡搞',
			'tagPicker.subs.genre_setting' => '場景 · 節日',
			'tagPicker.subs.genre_other' => '其他',
			'tagPicker.subs.format_quality' => '畫質',
			'tagPicker.subs.format_orientation' => '畫幅',
			'tagPicker.subs.format_camera' => '鏡頭 · 視角',
			'tagPicker.subs.format_vr' => 'VR',
			'tagPicker.subs.format_tool' => '工具',
			'tagPicker.subs.format_other' => '其他',
			_ => null,
		};
	}
}
