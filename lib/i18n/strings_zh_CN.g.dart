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
class TranslationsZhCn extends Translations with BaseTranslations<AppLocale, Translations> {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	TranslationsZhCn({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.zhCn,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ),
		  super(cardinalResolver: cardinalResolver, ordinalResolver: ordinalResolver) {
		super.$meta.setFlatMapFunction($meta.getTranslation); // copy base translations to super.$meta
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh-CN>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key) ?? super.$meta.getTranslation(key);

	late final TranslationsZhCn _root = this; // ignore: unused_field

	@override 
	TranslationsZhCn $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => TranslationsZhCn(meta: meta ?? this.$meta);

	// Translations
	@override late final _TranslationsPersonalProfileZhCn personalProfile = _TranslationsPersonalProfileZhCn._(_root);
	@override late final _TranslationsTutorialZhCn tutorial = _TranslationsTutorialZhCn._(_root);
	@override late final _TranslationsCommonZhCn common = _TranslationsCommonZhCn._(_root);
	@override late final _TranslationsAuthZhCn auth = _TranslationsAuthZhCn._(_root);
	@override late final _TranslationsErrorsZhCn errors = _TranslationsErrorsZhCn._(_root);
	@override late final _TranslationsFriendsZhCn friends = _TranslationsFriendsZhCn._(_root);
	@override late final _TranslationsAuthorProfileZhCn authorProfile = _TranslationsAuthorProfileZhCn._(_root);
	@override late final _TranslationsFavoritesZhCn favorites = _TranslationsFavoritesZhCn._(_root);
	@override late final _TranslationsGalleryDetailZhCn galleryDetail = _TranslationsGalleryDetailZhCn._(_root);
	@override late final _TranslationsPlayListZhCn playList = _TranslationsPlayListZhCn._(_root);
	@override late final _TranslationsSearchZhCn search = _TranslationsSearchZhCn._(_root);
	@override late final _TranslationsMediaListZhCn mediaList = _TranslationsMediaListZhCn._(_root);
	@override late final _TranslationsSettingsZhCn settings = _TranslationsSettingsZhCn._(_root);
	@override late final _TranslationsFavoriteTagsZhCn favoriteTags = _TranslationsFavoriteTagsZhCn._(_root);
	@override late final _TranslationsOreno3dZhCn oreno3d = _TranslationsOreno3dZhCn._(_root);
	@override late final _TranslationsSignInZhCn signIn = _TranslationsSignInZhCn._(_root);
	@override late final _TranslationsSubscriptionsZhCn subscriptions = _TranslationsSubscriptionsZhCn._(_root);
	@override late final _TranslationsVideoDetailZhCn videoDetail = _TranslationsVideoDetailZhCn._(_root);
	@override late final _TranslationsShareZhCn share = _TranslationsShareZhCn._(_root);
	@override late final _TranslationsMarkdownZhCn markdown = _TranslationsMarkdownZhCn._(_root);
	@override late final _TranslationsForumZhCn forum = _TranslationsForumZhCn._(_root);
	@override late final _TranslationsNotificationsZhCn notifications = _TranslationsNotificationsZhCn._(_root);
	@override late final _TranslationsConversationZhCn conversation = _TranslationsConversationZhCn._(_root);
	@override late final _TranslationsSplashZhCn splash = _TranslationsSplashZhCn._(_root);
	@override late final _TranslationsDownloadZhCn download = _TranslationsDownloadZhCn._(_root);
	@override late final _TranslationsDownloadNotificationsZhCn downloadNotifications = _TranslationsDownloadNotificationsZhCn._(_root);
	@override late final _TranslationsFavoriteZhCn favorite = _TranslationsFavoriteZhCn._(_root);
	@override late final _TranslationsTranslationZhCn translation = _TranslationsTranslationZhCn._(_root);
	@override late final _TranslationsMediaPlayerZhCn mediaPlayer = _TranslationsMediaPlayerZhCn._(_root);
	@override late final _TranslationsDiagnosticsZhCn diagnostics = _TranslationsDiagnosticsZhCn._(_root);
	@override late final _TranslationsLogViewerZhCn logViewer = _TranslationsLogViewerZhCn._(_root);
	@override late final _TranslationsCrashRecoveryDialogZhCn crashRecoveryDialog = _TranslationsCrashRecoveryDialogZhCn._(_root);
	@override late final _TranslationsLinkInputDialogZhCn linkInputDialog = _TranslationsLinkInputDialogZhCn._(_root);
	@override late final _TranslationsLogZhCn log = _TranslationsLogZhCn._(_root);
	@override late final _TranslationsEmojiZhCn emoji = _TranslationsEmojiZhCn._(_root);
	@override late final _TranslationsDisplaySettingsZhCn displaySettings = _TranslationsDisplaySettingsZhCn._(_root);
	@override late final _TranslationsLayoutSettingsZhCn layoutSettings = _TranslationsLayoutSettingsZhCn._(_root);
	@override late final _TranslationsBottomNavZhCn bottomNav = _TranslationsBottomNavZhCn._(_root);
	@override late final _TranslationsNavigationOrderSettingsZhCn navigationOrderSettings = _TranslationsNavigationOrderSettingsZhCn._(_root);
	@override late final _TranslationsNewsZhCn news = _TranslationsNewsZhCn._(_root);
	@override late final _TranslationsSearchFilterZhCn searchFilter = _TranslationsSearchFilterZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupZhCn firstTimeSetup = _TranslationsFirstTimeSetupZhCn._(_root);
	@override late final _TranslationsProxyHelperZhCn proxyHelper = _TranslationsProxyHelperZhCn._(_root);
	@override late final _TranslationsTagSelectorZhCn tagSelector = _TranslationsTagSelectorZhCn._(_root);
	@override late final _TranslationsAnime4kZhCn anime4k = _TranslationsAnime4kZhCn._(_root);
	@override late final _TranslationsSiteModeZhCn siteMode = _TranslationsSiteModeZhCn._(_root);
	@override late final _TranslationsSavedSearchConfigZhCn savedSearchConfig = _TranslationsSavedSearchConfigZhCn._(_root);
	@override late final _TranslationsSavedSearchZhCn savedSearch = _TranslationsSavedSearchZhCn._(_root);
	@override late final _TranslationsDefaultBlacklistReminderZhCn defaultBlacklistReminder = _TranslationsDefaultBlacklistReminderZhCn._(_root);
	@override late final _TranslationsHideSensitiveReminderZhCn hideSensitiveReminder = _TranslationsHideSensitiveReminderZhCn._(_root);
	@override late final _TranslationsColorVisionAssistZhCn colorVisionAssist = _TranslationsColorVisionAssistZhCn._(_root);
	@override late final _TranslationsExternalPlayerZhCn externalPlayer = _TranslationsExternalPlayerZhCn._(_root);
	@override late final _TranslationsWatchLaterZhCn watchLater = _TranslationsWatchLaterZhCn._(_root);
	@override late final _TranslationsMediaMenuZhCn mediaMenu = _TranslationsMediaMenuZhCn._(_root);
	@override late final _TranslationsMediaPreviewZhCn mediaPreview = _TranslationsMediaPreviewZhCn._(_root);
	@override late final _TranslationsPlaybackQueueZhCn playbackQueue = _TranslationsPlaybackQueueZhCn._(_root);
	@override late final _TranslationsVrFormatZhCn vrFormat = _TranslationsVrFormatZhCn._(_root);
	@override late final _TranslationsLocalMediaZhCn localMedia = _TranslationsLocalMediaZhCn._(_root);
	@override late final _TranslationsHistoryPageZhCn historyPage = _TranslationsHistoryPageZhCn._(_root);
	@override late final _TranslationsAiZhCn ai = _TranslationsAiZhCn._(_root);
	@override late final _TranslationsFollowSearchZhCn followSearch = _TranslationsFollowSearchZhCn._(_root);
	@override late final _TranslationsPagedSearchZhCn pagedSearch = _TranslationsPagedSearchZhCn._(_root);
	@override late final _TranslationsPollZhCn poll = _TranslationsPollZhCn._(_root);
	@override late final _TranslationsFrameInterpZhCn frameInterp = _TranslationsFrameInterpZhCn._(_root);
	@override late final _TranslationsTagsPromoZhCn tagsPromo = _TranslationsTagsPromoZhCn._(_root);
	@override late final _TranslationsUserRoleZhCn userRole = _TranslationsUserRoleZhCn._(_root);
	@override late final _TranslationsDonateZhCn donate = _TranslationsDonateZhCn._(_root);
	@override late final _TranslationsTagPickerZhCn tagPicker = _TranslationsTagPickerZhCn._(_root);
}

// Path: personalProfile
class _TranslationsPersonalProfileZhCn extends TranslationsPersonalProfileEn {
	_TranslationsPersonalProfileZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get personalProfile => '个人资料';
	@override String get editPersonalProfile => '编辑个人资料';
	@override String get avatar => '头像';
	@override String get background => '背景';
	@override String fetchUserProfileFailed({required Object error}) => '获取用户信息失败: ${error}';
	@override String suggestedResolution({required Object resolution, required Object size}) => '建议分辨率：${resolution}，文件大小 < ${size}';
	@override String supportedFormats({required Object formats}) => '支持格式：${formats}';
	@override String premiumBenefit({required Object type, required Object formats}) => '高级用户可以使用动态${type} (${formats})';
	@override String get homepageBackground => '个人主页背景';
	@override String get basicInfo => '基本信息';
	@override String get nickname => '昵称';
	@override String get username => '用户名';
	@override String get copyUsername => '复制用户名';
	@override String get usernameCopied => '已复制用户名';
	@override String get personalIntroduction => '个人简介';
	@override String get noPersonalIntroduction => '暂无个人简介';
	@override String get clickToEdit => '点击编辑';
	@override String get privacySettings => '隐私设置';
	@override String get hideSensitiveContent => '隐藏敏感内容';
	@override String get hideSensitiveContentDesc => '隐藏任何包含敏感标签的视频或图片。';
	@override String get notificationSettings => '通知设置';
	@override String get contentCommentNotification => '内容评论通知';
	@override String get contentCommentNotificationDesc => '有人评论您的内容时通知。';
	@override String get commentReplyNotification => '评论回复通知';
	@override String get commentReplyNotificationDesc => '有人回复您的评论时通知。';
	@override String get mentionNotification => '提及通知';
	@override String get mentionNotificationDesc => '有人在内容中提及您时通知。';
	@override String get accountInfo => '账号信息';
	@override String get registrationTime => '注册时间';
	@override String updateSettingsFailed({required Object error}) => '更新设置失败: ${error}';
	@override String updateNotificationSettingsFailed({required Object error}) => '更新通知设置失败: ${error}';
	@override String get editNickname => '修改昵称';
	@override String get nicknameCannotBeEmpty => '昵称不能为空';
	@override String get changeSuccess => '修改成功';
	@override String get unsupportedFileFormat => '不支持的文件格式';
	@override String fileTooLarge({required Object size}) => '文件大小不能超过 ${size}';
	@override String get uploadFailed => '上传失败';
	@override String get avatarUpdatedSuccessfully => '头像更新成功';
	@override String updateAvatarFailed({required Object error}) => '更新头像失败: ${error}';
	@override String get backgroundUpdatedSuccessfully => '背景更新成功';
	@override String updateBackgroundFailed({required Object error}) => '更新背景失败: ${error}';
	@override String get editPersonalIntroduction => '修改个人简介';
	@override String get enterPersonalIntroduction => '请输入个人简介';
}

// Path: tutorial
class _TranslationsTutorialZhCn extends TranslationsTutorialEn {
	_TranslationsTutorialZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get specialFollowFeature => '特别关注';
	@override String get specialFollowDescription => '把常看的作者设为特别关注，就能从这里一键切过去，只看他的最新内容。';
	@override String get stepsTitle => '三步添加';
	@override String get stepFollowAuthor => '在作者的视频、图库或主页点「关注」。';
	@override String get stepPickSpecial => '再点一下「已关注」，在弹出的菜单里选「特别关注」。';
	@override String get stepSwitchHere => '回到订阅页，用上方的头像选择器切到这位作者。';
	@override String get specialFollowManagementTip => '特别关注列表可在侧边抽屉 - 关注列表 - 特别关注中管理。';
	@override String get gotIt => '知道了';
}

// Path: common
class _TranslationsCommonZhCn extends TranslationsCommonEn {
	_TranslationsCommonZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get sort => '排序';
	@override String get filter => '筛选';
	@override String get appName => 'Love Iwara';
	@override String get ok => '确定';
	@override String get cancel => '取消';
	@override String get select => '选择';
	@override String get save => '保存';
	@override String get delete => '删除';
	@override String get visit => '访问';
	@override String get loading => '加载中...';
	@override String get scrollToTop => '滚动到顶部';
	@override String get privacyHint => '隐私模式已开启，内容不予展示';
	@override String get latest => '最新';
	@override String get likesCount => '点赞数';
	@override String get viewsCount => '观看次数';
	@override String get popular => '受欢迎的';
	@override String get trending => '趋势';
	@override String get commentList => '评论列表';
	@override String get sendComment => '发表评论';
	@override String get send => '发表';
	@override String get retry => '重试';
	@override String get premium => '高级会员';
	@override String get follower => '粉丝';
	@override String get friend => '朋友';
	@override String get video => '视频';
	@override String get following => '关注';
	@override String get expand => '展开';
	@override String get collapse => '收起';
	@override String get cancelFriendRequest => '取消申请';
	@override String get cancelSpecialFollow => '取消特别关注';
	@override String get addFriend => '添加朋友';
	@override String get removeFriend => '解除朋友';
	@override String get followed => '已关注';
	@override String get follow => '关注';
	@override String get unfollow => '取消关注';
	@override String get specialFollow => '特别关注';
	@override String get specialFollowed => '已特别关注';
	@override String get gallery => '图库';
	@override String get playlist => '播放列表';
	@override String get commentPostedSuccessfully => '评论发表成功';
	@override String get commentPostedFailed => '评论发表失败';
	@override String get success => '成功';
	@override String get commentDeletedSuccessfully => '评论已删除';
	@override String get commentUpdatedSuccessfully => '评论已更新';
	@override String totalComments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '评论 ${n} 条',
		other: '评论 ${n} 条',
	);
	@override String get writeYourCommentHere => '在此输入评论...';
	@override String get tmpNoReplies => '暂无回复';
	@override String get loadMore => '加载更多';
	@override String get loadingMore => '正在加载更多...';
	@override String get noMoreDatas => '没有更多数据了';
	@override String get selectTranslationLanguage => '选择翻译语言';
	@override String get translate => '翻译';
	@override String get translateFailedPleaseTryAgainLater => '翻译失败，请稍后重试';
	@override String get translationResult => '翻译结果';
	@override String get justNow => '刚刚';
	@override String minutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}分钟前',
		other: '${n}分钟前',
	);
	@override String hoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}小时前',
		other: '${n}小时前',
	);
	@override String daysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n}天前',
		other: '${n}天前',
	);
	@override String editedAt({required Object num}) => '${num}编辑';
	@override String get editComment => '编辑评论';
	@override String get commentUpdated => '评论已更新';
	@override String get replyComment => '回复评论';
	@override String get reply => '回复';
	@override String get edit => '编辑';
	@override String get unknownUser => '未知用户';
	@override String get me => '我';
	@override String get author => '作者';
	@override String get admin => '管理员';
	@override String viewReplies({required Object num}) => '查看回复 (${num})';
	@override String get hideReplies => '隐藏回复';
	@override String get confirmDelete => '确认删除';
	@override String get areYouSureYouWantToDeleteThisItem => '确定要删除这条记录吗？';
	@override String get tmpNoComments => '暂无评论';
	@override String get refresh => '刷新';
	@override String get back => '返回';
	@override String get tips => '提示';
	@override String get linkIsEmpty => '链接地址为空';
	@override String get linkCopiedToClipboard => '链接地址已复制到剪贴板';
	@override String get imageCopiedToClipboard => '图片已复制到剪贴板';
	@override String get copyImageFailed => '复制图片失败';
	@override String get mobileSaveImageIsUnderDevelopment => '移动端的保存图片功能还在开发中';
	@override String get imageSavedTo => '图片已保存到';
	@override String get saveImageFailed => '保存图片失败';
	@override String get close => '关闭';
	@override String get more => '更多';
	@override String get unknownError => '未知错误';
	@override String get moreFeaturesToBeDeveloped => '更多功能待开发';
	@override String get all => '全部';
	@override String selectedRecords({required Object num}) => '已选择 ${num} 条记录';
	@override String get cancelSelectAll => '取消全选';
	@override String get selectAll => '全选';
	@override String get invertSelection => '反选';
	@override String get exitEditMode => '退出编辑模式';
	@override String areYouSureYouWantToDeleteSelectedItems({required Object num}) => '确定要删除选中的 ${num} 条记录吗？';
	@override String get searchHistoryRecords => '搜索历史记录...';
	@override String get settings => '设置';
	@override String get subscriptions => '订阅';
	@override String videoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 个视频',
		other: '${n} 个视频',
	);
	@override String get share => '分享';
	@override String get areYouSureYouWantToShareThisPlaylist => '要分享这个播放列表吗?';
	@override String get editTitle => '编辑标题';
	@override String get editMode => '编辑模式';
	@override String get pleaseEnterNewTitle => '请输入新标题';
	@override String get createPlayList => '创建播放列表';
	@override String get create => '创建';
	@override String get checkNetworkSettings => '检查网络设置';
	@override String get general => '大众的';
	@override String get r18 => 'R18';
	@override String get sensitive => '敏感';
	@override String get year => '年份';
	@override String get month => '月份';
	@override String get tag => '标签';
	@override String get private => '私密';
	@override String get noTitle => '无标题';
	@override String get search => '搜索';
	@override String get noContent => '没有内容哦';
	@override String get recording => '记录中';
	@override String get paused => '已暂停';
	@override String get clear => '清除';
	@override String get clearSelection => '清空选择';
	@override String get selectItemsToContinue => '选择项目以继续';
	@override String andMoreItems({required Object num}) => '还有 ${num} 项';
	@override String get batchDelete => '批量删除';
	@override String get user => '用户';
	@override String get post => '投稿';
	@override String get seconds => '秒';
	@override String get comingSoon => '敬请期待';
	@override String get confirm => '确认';
	@override String get hour => '时';
	@override String get minute => '分';
	@override String get clickToRefresh => '点击刷新';
	@override String get history => '历史记录';
	@override String get favorites => '最爱';
	@override String get friends => '好友';
	@override String get playList => '播放列表';
	@override String get checkLicense => '查看许可';
	@override String get logout => '退出登录';
	@override String get fensi => '粉丝';
	@override String get accept => '接受';
	@override String get reject => '拒绝';
	@override String get clearAllHistory => '清空所有历史记录';
	@override String get clearAllHistoryConfirm => '确定要清空所有历史记录吗？';
	@override String get followingList => '关注列表';
	@override String get followersList => '粉丝列表';
	@override String get follows => '关注';
	@override String get fans => '粉丝';
	@override String get followsAndFans => '关注与粉丝';
	@override String get numViews => '观看次数';
	@override String get updatedAt => '更新时间';
	@override String get publishedAt => '发布时间';
	@override String get externalVideo => '站外视频';
	@override String get originalText => '原文';
	@override String get translatedTag => '已翻译';
	@override String get translationText => '译文';
	@override String get alreadyInTargetLanguage => '已经是目标语言，无需翻译';
	@override String get translatingShort => '翻译中';
	@override String get showOriginalText => '显示原始文本';
	@override String get showProcessedText => '显示处理后文本';
	@override String get preview => '预览';
	@override String get rules => '规则';
	@override String get agree => '同意';
	@override String get disagree => '不同意';
	@override String get agreeToRules => '同意规则';
	@override String get tapToReread => '点击重读全文';
	@override String get rulesRequiredHint => '发表前需要先阅读并同意社区规则';
	@override String get readAndAgree => '阅读并同意';
	@override String get markdownSyntaxHelp => 'Markdown语法帮助';
	@override String get previewContent => '预览内容';
	@override String characterCount({required Object current, required Object max}) => '${current}/${max}';
	@override String exceedsMaxLengthLimit({required Object max}) => '超过最大长度限制 (${max})';
	@override String get agreeToCommunityRules => '同意社区规则';
	@override String get createPost => '创建投稿';
	@override String get title => '标题';
	@override String get enterTitle => '请输入标题';
	@override String get content => '内容';
	@override String get enterContent => '请输入内容';
	@override String get writeYourContentHere => '请输入内容...';
	@override String get tagBlacklist => '黑名单标签';
	@override String get noData => '没有数据';
	@override String get tagLimit => '标签上限';
	@override String get enableFloatingButtons => '启用浮动按钮';
	@override String get disableFloatingButtons => '禁用浮动按钮';
	@override String get enabledFloatingButtons => '已启用浮动按钮';
	@override String get disabledFloatingButtons => '已禁用浮动按钮';
	@override String get pendingCommentCount => '待审核评论';
	@override String joined({required Object str}) => '加入于 ${str}';
	@override String lastSeenAt({required Object str}) => '上次在线 ${str}';
	@override String get download => '下载';
	@override String get selectQuality => '选择画质';
	@override String get videoQualitySource => '原画';
	@override String get selectImageQuality => '选择清晰度';
	@override String get imageQualityStandard => '标清';
	@override String get imageQualityOriginal => '原画';
	@override String get selectDateRange => '选择日期范围';
	@override String get selectDateRangeHint => '选择日期范围，默认选择最近30天';
	@override String get clearDateRange => '清除日期范围';
	@override String get deleteRecordsInDateRange => '删除该时间范围内的记录';
	@override String deleteRecordsInDateRangeConfirm({required Object num}) => '确定要删除该时间范围内的 ${num} 条历史记录吗？此操作不可恢复。';
	@override String get noHistoryRecordsInRange => '该时间范围内没有历史记录';
	@override String get followSuccessClickAgainToSpecialFollow => '已成功关注，再次点击以特别关注';
	@override String get specialFollowTip => '已加入特别关注，可在订阅页右上角的选择框中切换到TA，快速查看更新';
	@override String get exitConfirmTip => '确定要退出吗？';
	@override String get error => '错误';
	@override String get taskRunning => '任务正在进行中，请稍后再试。';
	@override String get operationCancelled => '操作已取消。';
	@override String get unsavedChanges => '您有未保存的更改';
	@override String get specialFollowsManagementTip => '拖动手柄可重新排序 • 点右侧按钮可移除';
	@override String get specialFollowsManagement => '特别关注管理';
	@override String get removeSpecialFollow => '移除特别关注';
	@override String removeSpecialFollowConfirm({required Object name}) => '确定要将 ${name} 从特别关注中移除吗？';
	@override String get noSpecialFollows => '还没有特别关注的作者';
	@override String get createTimeDesc => '创建时间倒序';
	@override String get createTimeAsc => '创建时间正序';
	@override late final _TranslationsCommonPaginationZhCn pagination = _TranslationsCommonPaginationZhCn._(_root);
	@override String get notice => '通知';
	@override String get detail => '详情';
	@override String get parseExceptionDestopHint => ' - 桌面端用户可以在设置中配置代理';
	@override String get iwaraTags => 'Iwara 标签';
	@override String get tagInfo => '标签信息';
	@override String get tagOriginalKey => '原始标签';
	@override String get tagTranslation => '译文';
	@override String get copy => '复制';
	@override String get selectCopy => '选择复制';
	@override String get copiedToClipboard => '已复制到剪贴板';
	@override String get showOriginalTag => '显示原始标签';
	@override String get showTranslatedTag => '显示译文';
	@override String get tagTranslationFeedback => '对翻译有疑问？点此反馈';
	@override String get tagLocalizationGuideTitle => '关于标签本地化';
	@override String get tagLocalizationGuideContent => '应用会把 Iwara 的原始标签（如 mother）显示为你当前语言的译名。\n\n• 搜索标签时，输入译名或原始标签都能匹配。\n• 长按 / 右键标签可查看并复制原始标签与译文。\n• 译名由社区维护，属尽力翻译，可能存在错误。';
	@override String get likeThisVideo => '喜欢这个视频的人';
	@override String get likeThisGallery => '喜欢这个图库的人';
	@override String get operation => '操作';
	@override String get replies => '回复';
	@override String get externalLinkWarning => '外部链接警告';
	@override String get externalLinkWarningMessage => '您即将打开一个非 iwara.tv 的外部链接。请注意安全，确认链接可信后再继续访问。';
	@override String get continueToExternalLink => '继续访问';
	@override String get cancelExternalLink => '取消';
}

// Path: auth
class _TranslationsAuthZhCn extends TranslationsAuthEn {
	_TranslationsAuthZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get login => '登录';
	@override String get logout => '退出登录';
	@override String get email => '邮箱';
	@override String get password => '密码';
	@override String get loginOrRegister => '登录 / 注册';
	@override String get register => '注册';
	@override String get pleaseEnterEmail => '请输入邮箱';
	@override String get pleaseEnterPassword => '请输入密码';
	@override String get passwordMustBeAtLeast6Characters => '密码至少需要6位';
	@override String get pleaseEnterCaptcha => '请输入验证码';
	@override String get captcha => '验证码';
	@override String get refreshCaptcha => '刷新验证码';
	@override String get captchaNotLoaded => '无法加载验证码';
	@override String get loginSuccess => '登录成功';
	@override String get loginSuccessProfilePending => '已登录，正在加载资料…';
	@override String get emailVerificationSent => '邮箱指令已发送';
	@override String get notLoggedIn => '未登录';
	@override String get clickToLogin => '点击此处登录';
	@override String get logoutConfirmation => '你确定要退出登录吗？';
	@override String get logoutSuccess => '退出登录成功';
	@override String get logoutFailed => '退出登录失败';
	@override String get usernameOrEmail => '用户名或邮箱';
	@override String get pleaseEnterUsernameOrEmail => '请输入用户名或邮箱';
	@override String get rememberMe => '记住用户名';
	@override String get registerNoticeTitle => '前往官网注册账号';
	@override String get registerNoticeDescription => '应用内已不再提供注册功能。请前往 Iwara 官网创建账号，完成后回到这里登录即可。';
	@override String get registerNoticeReturnTip => '注册完成后，返回此处使用账号登录。';
	@override String get goToOfficialWebsite => '前往官网注册';
}

// Path: errors
class _TranslationsErrorsZhCn extends TranslationsErrorsEn {
	_TranslationsErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get error => '错误';
	@override String get required => '此项必填';
	@override String get invalidEmail => '邮箱格式不正确';
	@override String get networkError => '网络错误，请重试';
	@override String get errorWhileFetching => '获取信息失败';
	@override String get commentCanNotBeEmpty => '评论内容不能为空';
	@override String get errorWhileFetchingReplies => '获取回复时出错，请检查网络连接';
	@override String get canNotFindCommentController => '无法找到评论控制器';
	@override String get errorWhileLoadingGallery => '在加载图库时出现了错误';
	@override String get howCouldThereBeNoDataItCantBePossible => '啊？怎么会没有数据呢？出错了吧 :<';
	@override String unsupportedImageFormat({required Object str}) => '不支持的图片格式: ${str}';
	@override String get invalidGalleryId => '无效的图库ID';
	@override String get translationFailedPleaseTryAgainLater => '翻译失败，请稍后重试';
	@override String get errorOccurred => '发生错误，请稍后再试。';
	@override String get errorOccurredWhileProcessingRequest => '处理请求时出错';
	@override String get errorWhileFetchingDatas => '获取数据时出错，请稍后再试';
	@override String get serviceNotInitialized => '服务未初始化';
	@override String get unknownType => '未知类型';
	@override String errorWhileOpeningLink({required Object link}) => '无法打开链接: ${link}';
	@override String get invalidUrl => '无效的URL';
	@override String get failedToOperate => '操作失败';
	@override String get permissionDenied => '权限不足';
	@override String get youDoNotHavePermissionToAccessThisResource => '您没有权限访问此资源';
	@override String get loginFailed => '登录失败';
	@override String get unknownError => '未知错误';
	@override String get sessionExpired => '会话已过期';
	@override String get failedToFetchCaptcha => '获取验证码失败';
	@override String get emailAlreadyExists => '邮箱已存在';
	@override String get invalidCaptcha => '无效的验证码';
	@override String get registerFailed => '注册失败';
	@override String get failedToFetchComments => '获取评论失败';
	@override String get failedToFetchImageDetail => '获取图库详情失败';
	@override String get failedToFetchImageList => '获取图库列表失败';
	@override String get failedToFetchData => '获取数据失败';
	@override String get invalidParameter => '无效的参数';
	@override String get pleaseLoginFirst => '请先登录';
	@override String get errorWhileLoadingPost => '载入投稿内容时出错';
	@override String get errorWhileLoadingPostDetail => '载入投稿详情时出错';
	@override String get invalidPostId => '无效的投稿ID';
	@override String get forceUpdateNotPermittedToGoBack => '目前处于强制更新状态，无法返回';
	@override String get pleaseLoginAgain => '请重新登录';
	@override String get invalidLogin => '登录失败，请检查邮箱和密码';
	@override String get tooManyRequests => '请求过多，请稍后再试';
	@override String exceedsMaxLength({required Object max}) => '超出最大长度: ${max} 个字符';
	@override String get contentCanNotBeEmpty => '内容不能为空';
	@override String get titleCanNotBeEmpty => '标题不能为空';
	@override String get tooManyRequestsPleaseTryAgainLaterText => '请求过多，请稍后再试，剩余时间';
	@override String remainingHours({required Object num}) => '${num}小时';
	@override String remainingMinutes({required Object num}) => '${num}分钟';
	@override String remainingSeconds({required Object num}) => '${num}秒';
	@override String tagLimitExceeded({required Object limit}) => '标签上限超出，上限: ${limit}';
	@override String get failedToRefresh => '更新失败';
	@override String get noPermission => '权限不足';
	@override String get resourceNotFound => '资源不存在';
	@override String get failedToSaveCredentials => '无法安全保存登录信息';
	@override String get failedToLoadSavedCredentials => '加载保存的登录信息失败';
	@override String get notFound => '内容不存在或已被删除';
	@override late final _TranslationsErrorsNetworkZhCn network = _TranslationsErrorsNetworkZhCn._(_root);
}

// Path: friends
class _TranslationsFriendsZhCn extends TranslationsFriendsEn {
	_TranslationsFriendsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get clickToRestoreFriend => '点击恢复好友';
	@override String get friendsList => '好友列表';
	@override String get friendRequests => '好友请求';
	@override String get friendRequestsList => '好友请求列表';
	@override String get removingFriend => '正在解除好友关系...';
	@override String get failedToRemoveFriend => '解除好友关系失败';
	@override String get cancelingRequest => '正在取消好友申请...';
	@override String get failedToCancelRequest => '取消好友申请失败';
}

// Path: authorProfile
class _TranslationsAuthorProfileZhCn extends TranslationsAuthorProfileEn {
	_TranslationsAuthorProfileZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get noMoreDatas => '没有更多数据了';
	@override String get userProfile => '用户资料';
}

// Path: favorites
class _TranslationsFavoritesZhCn extends TranslationsFavoritesEn {
	_TranslationsFavoritesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get clickToRestoreFavorite => '点击恢复最爱';
	@override String get myFavorites => '我的最爱';
	@override String get batchCancelFavorite => '批量取消最爱';
	@override String batchCancelFavoriteConfirm({required Object count}) => '确定要取消选中的 ${count} 项最爱吗？取消后可以在列表中点击卡片恢复。';
	@override String batchCancelFavoriteSuccess({required Object count}) => '已取消 ${count} 项最爱';
	@override String batchCancelFavoriteResult({required Object success, required Object failed}) => '已取消 ${success} 项，${failed} 项失败';
}

// Path: galleryDetail
class _TranslationsGalleryDetailZhCn extends TranslationsGalleryDetailEn {
	_TranslationsGalleryDetailZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get browseInSpace => '在空间中浏览';
	@override String get galleryDetail => '图库详情';
	@override String get viewGalleryDetail => '查看图库详情';
	@override String get zoomReset => '重置缩放';
	@override String get copyLink => '复制链接地址';
	@override String get copyImage => '复制图片';
	@override String get saveAs => '另存为';
	@override String get saveToAlbum => '保存到相册';
	@override String get publishedAt => '发布时间';
	@override String get viewsCount => '观看次数';
	@override String get imageLibraryFunctionIntroduction => '图库功能介绍';
	@override String get rightClickToSaveSingleImage => '右键保存单张图片';
	@override String get batchSave => '批量保存';
	@override String get keyboardLeftAndRightToSwitch => '键盘的左右控制切换';
	@override String get keyboardUpAndDownToZoom => '键盘的上下控制缩放';
	@override String get mouseWheelToSwitch => '鼠标的滚轮滑动控制切换';
	@override String get ctrlAndMouseWheelToZoom => 'CTRL + 鼠标滚轮控制缩放';
	@override String get moreFeaturesToBeDiscovered => '更多功能待发现...';
	@override String get authorOtherGalleries => '作者的其他图库';
	@override String get relatedGalleries => '相关图库';
	@override String get authorNoOtherGalleries => '作者暂无其他图库';
	@override String get noRelatedGalleries => '暂无相关图库';
	@override String get scrollLeft => '向左滚动';
	@override String get scrollRight => '向右滚动';
	@override String get clickLeftAndRightEdgeToSwitchImage => '点击左右边缘以切换图片';
	@override String get rotateToLandscape => '横屏全屏';
	@override String get backToPortrait => '回到竖屏';
}

// Path: playList
class _TranslationsPlayListZhCn extends TranslationsPlayListEn {
	_TranslationsPlayListZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get myPlayList => '我的播放列表';
	@override String get friendlyTips => '友情提示';
	@override String get dearUser => '亲爱的用户';
	@override String get iwaraPlayListSystemIsNotPerfectYet => 'iwara的播放列表系统目前还不太完善';
	@override String get notSupportSetCover => '不支持设置封面';
	@override String get notSupportDeleteList => '不能删除列表';
	@override String get notSupportSetPrivate => '无法设为私密';
	@override String get yesCreateListWillAlwaysExistAndVisibleToEveryone => '没错...创建的列表会一直存在且对所有人可见';
	@override String get smallSuggestion => '小建议';
	@override String get useLikeToCollectContent => '如果您比较注重隐私，建议使用"点赞"功能来收藏内容';
	@override String get welcomeToDiscussOnGitHub => '如果你有其他的建议或想法，欢迎来 GitHub 讨论!';
	@override String get iUnderstand => '明白了';
	@override String get searchPlaylists => '搜索播放列表...';
	@override String get newPlaylistName => '新播放列表名称';
	@override String get createNewPlaylist => '创建新播放列表';
	@override String get videos => '视频';
}

// Path: search
class _TranslationsSearchZhCn extends TranslationsSearchEn {
	_TranslationsSearchZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get googleSearchScope => '搜索范围';
	@override String get searchTags => '搜索标签...';
	@override String get contentRating => '内容分级';
	@override String get removeTag => '移除标签';
	@override String get pleaseEnterSearchContent => '请输入搜索内容';
	@override String get exactMatch => '精确匹配';
	@override String get exactMatchOnHint => '正按整个词精确匹配，并额外搜索中文与日文标题。点一下改回松散搜索。';
	@override String get exactMatchOffHint => '正在松散匹配——iwara 会把词拆开。点一下改成精确匹配整个词。';
	@override String get tagExpansion => '按标签补搜';
	@override String tagExpansionOnHint({required Object tags}) => '同时按标签「${tags}」和它的日文、英文名搜索——很多作品的标题里根本没有你搜的这个词。';
	@override String tagExpansionOffHint({required Object tags}) => '只搜你输入的原话。打开后会同时按标签「${tags}」及其各语言名搜索。';
	@override String get searchHistory => '搜索历史';
	@override String get searchSuggestion => '搜索建议';
	@override String get usedTimes => '使用次数';
	@override String get lastUsed => '最后使用';
	@override String get noSearchHistoryRecords => '没有搜索历史';
	@override String get clearSearchHistoryConfirm => '确定要清除所有搜索历史吗？此操作无法撤销。';
	@override String notSupportCurrentSearchType({required Object searchType}) => '暂未实现当前搜索类型 ${searchType}，敬请期待';
	@override String get searchResult => '搜索结果';
	@override String unsupportedSearchType({required Object searchType}) => '不支持的搜索类型: ${searchType}';
	@override String get googleSearch => '谷歌搜索';
	@override String googleSearchHint({required Object webName}) => '${webName} 的搜索功能不好用？尝试谷歌搜索！';
	@override String get googleSearchDescription => '借助谷歌搜索的 :site 搜索运算符，你可以通过外部引擎来对站内的内容进行检索，此功能在搜索 视频、图库、播放列表、用户 时非常有用。';
	@override String get googleSearchKeywordsHint => '输入要搜索的关键词';
	@override String get openLinkJump => '打开链接跳转';
	@override String get googleSearchButton => '谷歌搜索';
	@override String get pleaseEnterSearchKeywords => '请输入搜索关键词';
	@override String get googleSearchQueryCopied => '搜索语句已复制到剪贴板';
	@override String googleSearchBrowserOpenFailed({required Object error}) => '无法打开浏览器: ${error}';
	@override String get searchRequestTimeout => '请求超时，请稍后重试';
	@override String get searchCannotConnectToServer => '无法连接到服务器，请检查网络连接';
	@override String get searchNetworkError => '网络连接失败，请检查网络设置或稍后重试';
	@override String get searchFailedPleaseRetry => '搜索失败，请稍后重试';
}

// Path: mediaList
class _TranslationsMediaListZhCn extends TranslationsMediaListEn {
	_TranslationsMediaListZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get personalIntroduction => '个人简介';
}

// Path: settings
class _TranslationsSettingsZhCn extends TranslationsSettingsEn {
	_TranslationsSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get listViewMode => '列表显示模式';
	@override String get previewEffect => '预览效果';
	@override String get useTraditionalPaginationMode => '使用传统分页模式';
	@override String get useTraditionalPaginationModeDesc => '开启后列表将使用传统分页模式，关闭则使用瀑布流模式。重新渲染页面或重启应用后生效';
	@override String get showVideoProgressBottomBarWhenToolbarHidden => '显示底部进度条';
	@override String get showVideoProgressBottomBarWhenToolbarHiddenDesc => '此配置决定是否在工具栏隐藏时显示底部进度条';
	@override String get seekPreviewSize => '进度预览窗口大小';
	@override String get seekPreviewSizeDesc => '进度条上方那扇预览窗口的大小。它本来就会跟着播放器大小和视频比例走，这里只是再调大或调小一点';
	@override String get seekPreviewSizeSmall => '小';
	@override String get seekPreviewSizeStandard => '标准';
	@override String get seekPreviewSizeLarge => '大';
	@override String get seekPreviewSizeStandardDesc => '按播放器与视频自动推算出的大小';
	@override String get showFullscreenUpNextHint => '显示「接着看」入口';
	@override String get showFullscreenUpNextHintDesc => '在播放器右缘显示一枚把手，用来打开视频池抽屉（来源 / 播放列表 / 稍后再看）。关掉之后就没有别的入口了。';
	@override String get basicSettings => '基础设置';
	@override String get personalizedSettings => '个性化设置';
	@override String get otherSettings => '其他设置';
	@override String get searchConfig => '搜索配置';
	@override String get thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain => '此配置决定当你之后播放视频时是否会沿用之前的配置。';
	@override String get playControl => '播放控制';
	@override String get playbackSpeedSettings => '播放与倍速';
	@override String get playbackBehaviorSettings => '播放行为';
	@override String get enhancementSettings => '剧院与画质增强';
	@override String get fastForwardTime => '快进时间';
	@override String get fastForwardTimeMustBeAPositiveInteger => '快进时间必须是一个正整数。';
	@override String get rewindTime => '后退时间';
	@override String get rewindTimeMustBeAPositiveInteger => '后退时间必须是一个正整数。';
	@override String get longPressPlaybackSpeed => '长按播放倍速';
	@override String get longPressPlaybackSpeedMustBeAPositiveNumber => '长按播放倍速必须是一个正数。';
	@override String get defaultPlaybackSpeed => '默认播放倍速';
	@override String get rememberPlaybackSpeed => '记住播放倍速';
	@override String get rememberPlaybackSpeedDesc => '开启后，在播放器中调整的倍速会自动保存为默认倍速，并应用到后续播放的新视频。';
	@override String get repeat => '循环播放';
	@override String get renderVerticalVideoInVerticalScreen => '全屏播放时以竖屏模式渲染竖屏视频';
	@override String get thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen => '此配置决定当你在全屏播放时是否以竖屏模式渲染竖屏视频。';
	@override String get rememberVolume => '记住音量';
	@override String get thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain => '此配置决定当你之后播放视频时是否会沿用之前的音量设置。';
	@override String get rememberBrightness => '记住亮度';
	@override String get thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain => '此配置决定当你之后播放视频时是否会沿用之前的亮度设置。';
	@override String get playControlArea => '播放控制区域';
	@override String get leftAndRightControlAreaWidth => '左右控制区域宽度';
	@override String get thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer => '此配置决定播放器左右两侧的控制区域宽度。';
	@override String get proxyAddressCannotBeEmpty => '代理地址不能为空。';
	@override String get invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort => '无效的代理地址格式。请使用 IP:端口 或 域名:端口 格式。';
	@override String get proxyNormalWork => '代理正常工作。';
	@override String testProxyFailedWithStatusCode({required Object code}) => '代理请求失败，状态码: ${code}';
	@override String testProxyFailedWithException({required Object exception}) => '代理请求出错: ${exception}';
	@override String get proxyConfig => '代理配置';
	@override late final _TranslationsSettingsProxyEditorZhCn proxyEditor = _TranslationsSettingsProxyEditorZhCn._(_root);
	@override String get thisIsHttpProxyAddress => '此处为http代理地址';
	@override String get checkProxy => '检查代理';
	@override String get proxyAddress => '代理地址';
	@override String get pleaseEnterTheUrlOfTheProxyServerForExample1270018080 => '请输入代理服务器的URL，例如 127.0.0.1:8080';
	@override String get enableProxy => '启用代理';
	@override String get left => '左侧';
	@override String get middle => '中间';
	@override String get right => '右侧';
	@override String get playerSettings => '播放器设置';
	@override String get networkSettings => '网络设置';
	@override String get customizeYourPlaybackExperience => '自定义您的播放体验';
	@override String get chooseYourFavoriteAppAppearance => '选择您喜欢的应用外观';
	@override String get configureYourProxyServer => '配置您的代理服务器';
	@override String get settings => '设置';
	@override String get themeSettings => '主题设置';
	@override String get followSystem => '跟随系统';
	@override String get lightMode => '浅色模式';
	@override String get darkMode => '深色模式';
	@override String get presetTheme => '预设主题';
	@override String get basicTheme => '基础主题';
	@override String get needRestartToApply => '需要重启应用以应用设置';
	@override String get themeNeedRestartDescription => '主题设置需要重启应用以应用设置';
	@override String get about => '关于';
	@override String get diagnosticsAndFeedback => '诊断与反馈';
	@override String get currentVersion => '当前版本';
	@override String get latestVersion => '最新版本';
	@override String get checkForUpdates => '检查更新';
	@override String get update => '更新';
	@override String get newVersionAvailable => '发现新版本';
	@override String get projectHome => '开源地址';
	@override String get release => '版本发布';
	@override String get issueReport => '问题反馈';
	@override String get openSourceLicense => '开源许可';
	@override String get checkForUpdatesFailed => '检查更新失败，请稍后重试';
	@override String get autoCheckUpdate => '自动检查更新';
	@override String get updateContent => '更新内容：';
	@override String get releaseDate => '发布日期';
	@override String get ignoreThisVersion => '忽略此版本';
	@override String get forceUpdateTip => '此版本为强制更新，请尽快更新到最新版本';
	@override String get viewChangelog => '查看更新日志';
	@override String get alreadyLatestVersion => '已是最新版本';
	@override String get appSettings => '应用设置';
	@override String get configureYourAppSettings => '配置您的应用程序设置';
	@override String get history => '历史记录';
	@override String get autoRecordHistory => '自动记录历史记录';
	@override String get autoRecordHistoryDesc => '自动记录您观看过的视频和图库等信息';
	@override String get autoDeleteHistory => '自动清理历史记录';
	@override String get autoDeleteHistoryDesc => '启动时自动删除超过保留天数的浏览历史（默认关闭）';
	@override String get autoDeleteHistoryDays => '保留天数';
	@override String autoDeleteHistoryDaysValue({required Object num}) => '保留最近 ${num} 天';
	@override String get autoDeleteHistoryDaysInvalid => '请输入有效的天数（至少 1 天）';
	@override String get showUnprocessedMarkdownText => '显示未处理文本';
	@override String get showUnprocessedMarkdownTextDesc => '显示Markdown的原始文本';
	@override String get markdown => 'Markdown';
	@override String get activeBackgroundPrivacyMode => '隐私模式';
	@override String get activeBackgroundPrivacyModeDesc => '禁止截图与录屏，并在切到后台时隐藏画面';
	@override String get activeBackgroundPrivacyModeDescNonAndroid => '切到后台时隐藏画面（当前平台无法阻止截图）';
	@override String get activeBackgroundPrivacyModeDescScreenshotOnly => '禁止截图与录屏';
	@override String get privacy => '隐私';
	@override String get appLock => '应用锁';
	@override String get appLockEnabled => '启用应用锁';
	@override String get appLockEnabledDesc => '打开应用时需要使用 PIN 或生物验证，并自动隐藏后台画面';
	@override String get appLockEnabledSummary => '已开启 · PIN 保护';
	@override String get appLockDisabledSummary => '未开启';
	@override String get appLockTimeout => '离开应用后锁定';
	@override String get appLockTimeoutDesc => '应用进入后台多久后需要重新验证';
	@override String get appLockAfterScreenOff => '锁屏后锁定';
	@override String get appLockAfterScreenOffDesc => '系统锁屏后，再次进入应用时需要重新验证';
	@override String get appLockTimeoutDisabled => '禁用';
	@override String get appLockImmediately => '立即';
	@override String appLockSeconds({required Object seconds}) => '${seconds} 秒';
	@override String appLockMinutes({required Object minutes}) => '${minutes} 分钟';
	@override String get appLockUseBiometrics => '使用生物验证';
	@override String get appLockUseBiometricsDesc => '使用指纹或面容识别解锁';
	@override String get appLockBiometricsUnavailable => '此设备没有可用的生物验证';
	@override String get appLockSetPin => '设置 PIN';
	@override String get appLockEnterPin => '输入 PIN';
	@override String get appLockConfirmPin => '确认 PIN';
	@override String get appLockCurrentPin => '输入当前 PIN';
	@override String get appLockNewPin => '输入新 PIN';
	@override String get appLockPinRequirements => 'PIN 必须为 4–8 位数字';
	@override String get appLockPinsDoNotMatch => '两次输入的 PIN 不一致';
	@override String get appLockInvalidPin => 'PIN 错误';
	@override String get appLockSetupFailed => '无法安全保存 PIN';
	@override String get appLockDisable => '输入 PIN 以关闭应用锁';
	@override String get appLockChangePin => '修改 PIN';
	@override String get appLockNow => '立即锁定';
	@override String get appLockUnlock => '解锁';
	@override String get appLockLockedTitle => '已锁定';
	@override String get appLockLockedDesc => '请验证身份以继续使用';
	@override String get appLockAuthenticateReason => '验证身份以解锁';
	@override String get appLockEnableBiometricsReason => '验证身份以启用生物解锁';
	@override String get appLockBiometricFailed => '未能完成生物验证';
	@override String appLockTooManyAttempts({required Object seconds}) => '尝试次数过多，请在 ${seconds} 秒后重试';
	@override String get appLockCredentialUnavailableTitle => '无法读取应用锁凭据';
	@override String get appLockCredentialUnavailableDesc => '系统安全存储暂时不可用或凭据已损坏。应用保持锁定状态。可以先重试；若始终失败，可以重置应用锁——重置会关闭应用锁并清除已保存的 PIN。';
	@override String get appLockRetry => '重试';
	@override String get appLockReset => '重置应用锁';
	@override String get appLockResetAction => '重置';
	@override String get appLockResetConfirmTitle => '重置应用锁？';
	@override String get appLockResetConfirmDesc => '将关闭应用锁并清除已保存的 PIN 与生物验证设置。之后可以重新设置。';
	@override String get appLockRetrySucceeded => '已重新读取到凭据，请输入 PIN';
	@override String get appLockRetryFailed => '仍然无法读取凭据';
	@override String get forum => '论坛';
	@override String get news => '新闻';
	@override String get community => '社区';
	@override String get disableForumReplyQuote => '禁用论坛回复引用';
	@override String get disableForumReplyQuoteDesc => '禁用论坛回复时携带被回复楼层信息';
	@override String get theaterMode => '剧院模式';
	@override String get theaterModeDesc => '画面四周的黑边会透出当前画面的柔光，随视频变化';
	@override String get appLinks => '应用链接';
	@override String get defaultBrowser => '默认浏览';
	@override String get defaultBrowserDesc => '请在系统设置中打开默认链接配置项，并添加网站链接';
	@override String get themeMode => '主题模式';
	@override String get themeModeDesc => '此配置决定应用的主题模式';
	@override String get glassQuality => '渲染画质';
	@override String get glassQualityAuto => '自动';
	@override String get glassQualityAutoDesc => '根据帧耗时调整画质，折射效果可能随之变化';
	@override String get glassQualityStandard => '流畅';
	@override String get glassQualityPremium => '完整折射';
	@override String get glassPreview => '预览';
	@override String get glassOpacity => '不透明度';
	@override String get glassBlur => '背景模糊（sigma）';
	@override String get glassTargetNav => '导航';
	@override String get glassTargetMenu => '菜单';
	@override String get glassThickness => '透镜厚度';
	@override String get glassRefractiveIndex => '折射率';
	@override String get glassLightIntensity => '高光强度';
	@override String get glassSaturation => '背景饱和度';
	@override String get glassChromaticAberration => '色散强度';
	@override String get glassShadows => '投影';
	@override String get glassResetParameters => '恢复玻璃默认参数';
	@override String get glassEffect => '界面材质';
	@override String get glassEffectDesc => '决定全局界面材质（顶栏胶囊、菜单、弹窗按钮、底部导航栏）';
	@override String get liquidGlassEffect => '液态玻璃';
	@override String get liquidGlassEffectDesc => '可调底色、折射与模糊，保留液态交互效果';
	@override String get plainGlassEffect => 'Material';
	@override String get plainGlassEffectDesc => '标准 Material 3 界面：不透明、无模糊、无阴影，性能与续航最好';
	@override String get glassEffectIntroTitle => '挑一套界面材质';
	@override String get glassEffectIntroContent => '现在顶栏、底栏和菜单用的是液态玻璃（真实的模糊与折射）。如果设备上觉得卡或更喜欢简洁，可以现在换成 Material（不透明、无模糊、无阴影）。';
	@override String get glassEffectIntroHint => '以后随时可以在「设置 → 主题设置 → 界面材质」里改。';
	@override String get glassEffectIntroDone => '就这样';
	@override String get dynamicColor => '动态颜色';
	@override String get dynamicColorDesc => '此配置决定应用是否使用动态颜色';
	@override String get useDynamicColor => '使用动态颜色';
	@override String get useDynamicColorDesc => '此配置决定应用是否使用动态颜色';
	@override String get presetColors => '预设颜色';
	@override String get customColors => '自定义颜色';
	@override String get customColorsDisabledByDynamicColor => '已开启动态颜色，预设/自定义颜色暂不可用，请先关闭动态颜色';
	@override String get pickColor => '选择颜色';
	@override String get cancel => '取消';
	@override String get confirm => '确认';
	@override String get noCustomColors => '没有自定义颜色';
	@override String get recordAndRestorePlaybackProgress => '记录和恢复播放进度';
	@override String get autoPlayVideoOnFirstEnter => '首次进入页面自动播放视频';
	@override String get autoPlayVideoOnFirstEnterDesc => '此设置决定首次进入视频页面时是否自动开始播放视频。';
	@override String get autoEnterFullscreen => '自动进入全屏';
	@override String get autoEnterFullscreenDesc => '播放器在什么时候自己进入全屏。私密/已删除视频、外站视频以及画中画期间始终不会进入';
	@override String get autoEnterFullscreenOff => '关闭';
	@override String get autoEnterFullscreenOffDesc => '不自动进入全屏';
	@override String get autoEnterFullscreenOnPlaybackStart => '播放时再进入';
	@override String get autoEnterFullscreenOnPlaybackStartDesc => '播放真正开始的那一刻进入全屏';
	@override String get autoEnterFullscreenOnDetailPageEnter => '进入详情页便进入';
	@override String get autoEnterFullscreenOnDetailPageEnterDesc => '打开视频页面就进入全屏，不等播放开始';
	@override String get autoEnterFullscreenKind => '全屏类型';
	@override String get autoEnterFullscreenKindDesc => '自动进入哪一种全屏。仅桌面端';
	@override String get autoEnterFullscreenKindSystem => '系统全屏';
	@override String get autoEnterFullscreenKindSystemDesc => '让窗口管理器把窗口变成全屏';
	@override String get autoEnterFullscreenKindApp => '应用全屏';
	@override String get autoEnterFullscreenKindAppDesc => '窗口大小不变，整只应用变成播放器';
	@override String get autoEnterPipOnLeave => '回桌面自动进小窗';
	@override String get autoEnterPipOnLeaveDesc => '在视频详情页或全屏播放时，回到桌面或切到别的应用会自动缩成小窗。暂停时不会；开着应用锁或后台隐私模式时也不会';
	@override String get signature => '小尾巴';
	@override String get enableSignature => '小尾巴启用';
	@override String get enableSignatureDesc => '此配置决定回复时是否自动添加小尾巴';
	@override String get enterSignature => '输入小尾巴';
	@override String get editSignature => '编辑小尾巴';
	@override String get signatureContent => '小尾巴内容';
	@override String get signaturePreview => '效果预览';
	@override String get signatureSampleBody => '这里是你写的正文';
	@override String get signatureRegenerate => '换一句';
	@override String get signatureNotSet => '还没设置';
	@override String get signatureRuleHint => '小尾巴会跟在正文后面，中间自动隔一条分隔线——分隔线由应用生成，你只需要写下面这句话。';
	@override String get signatureInsertVariable => '插入变量';
	@override String get varDate => '日期';
	@override String get varTime => '时间';
	@override String get varDatetime => '日期时间';
	@override String get varWeekday => '星期';
	@override String get varPlatform => '平台';
	@override String get varPick => '随机一句';
	@override String get varTitle => '标题';
	@override String get varAuthor => '作者';
	@override String get varTags => '标签';
	@override String get varSection => '所在分区';
	@override String get varReplyTo => '回复对象';
	@override String get varPlaytime => '播放进度';
	@override String get signatureContextGroup => '上下文变量';
	@override String get signatureContextHint => '值来自你发这条内容时所在的页面：视频页给得出标题、作者、标签和播放进度，论坛给得出分区和楼层。右边是示范值，填不出的那一段发出去时会自己消失。';
	@override String get signatureContextValue => '看页面而定';
	@override String get varFloor => '楼层';
	@override String get varDuration => '视频时长';
	@override String get signatureRecipesHint => '不知道写什么？点一条直接用，再照着改。下面显示的就是它发出去的样子。';
	@override String get recipeWatchingName => '正在看什么';
	@override String get recipeWatchingTemplate => '正在看《%title%》 · %date%';
	@override String get recipeTimestampName => '看到这里';
	@override String get recipeTimestampTemplate => '看到 %playtime% / %duration%';
	@override String get recipeHitokotoName => '今日一言';
	@override String get recipeHitokotoTemplate => '今日一言：%hitokoto%';
	@override String get recipeAiName => '让 AI 现写';
	@override String get recipeAiTemplate => '%ai_hitokoto%';
	@override String get recipeReplyName => '回复时报个到';
	@override String get recipeReplyTemplate => '回 %reply_to% · 发自 %platform%';
	@override String get recipeMoodName => '随机换着说';
	@override String get recipeMoodTemplate => '今天心情：%pick:好|一般|不想说%';
	@override String get signatureRecipesTitle => '案例';
	@override String get signatureRecipesMore => '更多案例';
	@override String get signatureSceneVideo => '在视频页';
	@override String get signatureSceneForum => '在论坛';
	@override String get signatureSceneAuthor => '在作者页';
	@override String get signatureSceneNone => '没有上下文';
	@override String get signatureSceneFromHistory => '示范内容取自你最近看过的那条。真发送时用的是你当时所在的页面。';
	@override String get signatureSceneFromDemo => '还没有浏览记录，先拿一条示范内容顶着。真发送时用的是你当时所在的页面。';
	@override String get signatureDemoVideoTitle => '月光下的旋转';
	@override String get signatureDemoAuthor => 'Hoshino';
	@override String get signatureDemoTags => 'mmd 4k 60fps';
	@override String get signatureDemoThreadTitle => '求一个画质设置的建议';
	@override String get signatureDemoSection => '综合讨论';
	@override String get signatureDemoQuote => '慢慢来，比较快。';
	@override String get signatureDemoAiQuote => '三分半那个转身，值回票价。';
	@override String get signatureRecipeGroupWatching => '看视频时';
	@override String get signatureRecipeGroupReplying => '回复别人时';
	@override String get signatureRecipeGroupForum => '逛论坛时';
	@override String get signatureRecipeGroupDaily => '每天换一句';
	@override String get signatureRecipeGroupAi => '交给 AI 写';
	@override String get recipeAuthorTagsName => '作者和标签';
	@override String get recipeAuthorTagsTemplate => '%author% · %tags%';
	@override String get recipeFloorName => '回某一楼';
	@override String get recipeFloorTemplate => '%floor% 楼路过 · 回 %reply_to%';
	@override String get recipeSectionName => '说清在哪个版块';
	@override String get recipeSectionTemplate => '来自「%section%」';
	@override String get recipeDailyName => '日期加一言';
	@override String get recipeDailyTemplate => '%date% %weekday% · %hitokoto%';
	@override String get signatureSources => '数据源';
	@override String get signatureAutoTranslate => '翻译成我的语言';
	@override String get signatureAutoTranslateDesc => '一言这类数据源目前只有中文。开着的话，取回来的话会在发出去之前先翻译一遍。';
	@override String get signatureWizardTitle => '接一个数据源';
	@override String get signatureWizardUrlTitle => '接口地址';
	@override String get signatureWizardUrlHint => '填一个打开后会返回一句话的网址。点下面的按钮会真的请求一次，看看它返回什么。';
	@override String get signatureWizardFetch => '请求一次';
	@override String get signatureWizardSkipTest => '跳过，只改名字';
	@override String get signatureWizardPickTitle => '挑一段内容';
	@override String get signatureWizardPickHint => '这是刚才那个接口返回的东西。点中哪一条，小尾巴里就显示哪一条。';
	@override String get signatureWizardPickPlainHint => '这个接口直接返回了一段文本，整段就是要显示的内容。';
	@override String get signatureWizardWholeBody => '整段内容';
	@override String get signatureWizardNameTitle => '起个名字';
	@override String get signatureWizardNameHint => '名字只是方便你自己认。下面那个引用名，才是小尾巴里用来指向它的词。';
	@override String get signatureWizardNext => '下一步';
	@override String get signatureWizardDone => '完成';
	@override String get signatureWizardStripHtml => '去掉 HTML 标签';
	@override String get signatureWizardAdvanced => '高级：用正则提取';
	@override String get signatureWizardExtractHint => '正则表达式，取第一个捕获组';
	@override String get signatureWizardExtractMissed => '这条规则没匹配上，先按原样用了';
	@override String get signatureWizardChooseTitle => '挑一个';
	@override String get signatureWizardChooseHint => '点现成的那几条就用上了。也可以填自己的接口地址。';
	@override String get signatureWizardCustomSource => '自己填接口地址';
	@override String get signatureWizardWithOrigin => '带上出处';
	@override String get signatureWizardRandomItem => '每次随机取一条';
	@override String get signatureWizardSuffixTitle => '再接一段';
	@override String get signatureWizardSuffixNone => '不接';
	@override String get signatureOptFlavor => '内容';
	@override String get signatureOptFlavorAny => '不限';
	@override String get signatureOptFlavorOtaku => '二次元';
	@override String get signatureOptFlavorLiterary => '文学诗词';
	@override String get signatureOptFlavorMeme => '网络流行';
	@override String get signatureOptLength => '长度';
	@override String get signatureOptLengthAny => '不限';
	@override String get signatureOptLengthShort => '只要短句';
	@override String get signatureRestoreDefault => '恢复默认';
	@override String get signatureSourceHitokoto => '一言';
	@override String get signatureAiSourceName => 'AI 一言';
	@override String get signatureEditTextHint => '这是这条评论里已经写好的小尾巴——一言、日期这会儿都只是普通文字，随便改。清空就是不要小尾巴了。';
	@override String signatureResolving({required Object name}) => '正在生成${name}…';
	@override String get signaturePendingValue => '（发送时生成）';
	@override String get signatureAiHint => '由 AI 现写的一句话，每条评论都是新的，用的是你配好的 AI 供应商。点开能看到它拿得到哪些信息，并告诉它写什么。';
	@override String get signatureAiUnavailable => '还没配 AI 供应商，所以它暂时不会出现在变量面板里。';
	@override String get signaturePromptReset => '恢复默认';
	@override String get signaturePromptTry => '试一下';
	@override String get signaturePromptEdited => '改过';
	@override String get signatureAiSheetTitle => 'AI 一言怎么写';
	@override String get signatureAiSeeTitle => 'AI 看得到什么';
	@override String get signatureAiFactUnavailable => '这里给不出';
	@override String get signatureAiFactTapHint => '点一项就把它插进下面的要求里。';
	@override String get signatureAiReadReply => '让它读对方的原话';
	@override String get signatureAiReadReplyDesc => '回复别人时，把对方那条评论的正文也给它看。默认关：那是别人写的字。';
	@override String signatureAiCannotSee({required Object items}) => '看不到：${items}';
	@override String get signatureAiCannotSeeDraft => '你正在写的正文';
	@override String get signatureAiCannotSeeReply => '对方的原话';
	@override String get signatureAiCannotSeeAccount => '你的账号信息';
	@override String get signatureAiPrivacy => '看得到的这些只会发给你在 AI 设置里配的供应商。';
	@override String get signatureAiWhatTitle => '你想让它写什么';
	@override String get signatureAiWhatHint => '用你自己的语言写一两句就行。点上面的标签能插进来，这个场合给不出的会自己消失。';
	@override String signatureAiWhatPreview({required Object scene}) => '按「${scene}」代入后';
	@override String get signatureAiDefaultInstruction => '用一句话接着我在看的东西随口感慨一下，别复述标题。';
	@override String get signatureAiFormatTitle => '格式';
	@override String get signatureAiFormatFixed => '只写一行 · 不带引号 · 不带署名';
	@override String get signatureAiLength => '长短';
	@override String get signatureAiLengthShort => '短 · 约 15 字';
	@override String get signatureAiLengthMedium => '中 · 约 30 字';
	@override String get signatureAiLengthLong => '长 · 约 60 字';
	@override String get signatureAiLanguage => '语言';
	@override String get signatureAiLanguageUi => '跟界面';
	@override String get signatureAiLanguageDraft => '跟正文';
	@override String get signatureAiLanguageDraftHint => '看你这条评论写的是哪种文字就用哪种。正文本身不会发给 AI；看不出来时跟界面。';
	@override String get signatureAiAllowEmoji => '允许 emoji';
	@override String get signatureAiRecipesTitle => '玩法';
	@override String get signatureAiRecipesHint => '点一张就换成它的要求，再照着改。下面那句是写好的示例，想看真的就点「试一下」。';
	@override String get signatureAiExample => '示例';
	@override String get signatureAiRecipeNeedsReply => '要先打开上面的「让它读对方的原话」';
	@override String get signatureAiTryTitle => '试一下';
	@override String signatureAiTryEmpty({required Object scene}) => '还没试过。会按「${scene}」的上下文写一句。';
	@override String get signatureAiTryNeedsProvider => '配好 AI 供应商之后才能试。';
	@override String get signatureAiWireTitle => '这次 AI 实际收到的';
	@override String get signatureAiWireSystem => '系统提示词（由上面的格式生成）';
	@override String get signatureAiWireUser => '用户消息（看得到的 + 你的要求）';
	@override String get signatureDemoReplyText => '这次的运镜比上一部顺多了，灯光是不是也换过了？';
	@override String get aiRecipeFeelName => '一句看后感';
	@override String get aiRecipeFeelInstruction => '写一句像刚看完《%title%》随口冒出来的感慨，别复述标题。';
	@override String get aiRecipeFeelExample => '看完才发现，原来夏天也能拍得这么安静。';
	@override String get aiRecipeRoastName => '毒舌吐槽标题';
	@override String get aiRecipeRoastInstruction => '毒舌吐槽一下《%title%》这个标题，损一点但别真的刻薄。';
	@override String get aiRecipeRoastExample => '标题起得比内容本身大胆多了。';
	@override String get aiRecipePraiseName => '彩虹屁夸作者';
	@override String get aiRecipePraiseInstruction => '用一句彩虹屁夸夸 %author%，夸得具体一点，别直接喊名字。';
	@override String get aiRecipePraiseExample => '这手速和审美，看起来都不像地球人。';
	@override String get aiRecipeHaikuName => '五七五俳句';
	@override String get aiRecipeHaikuInstruction => '照着《%title%》写一句五七五节奏的俳句，三段之间用「/」隔开。';
	@override String get aiRecipeHaikuExample => '风扇转不停 / 屏幕的光落在脸上 / 夜又深一寸';
	@override String get aiRecipeChuuniName => '中二台词';
	@override String get aiRecipeChuuniInstruction => '写一句中二动漫角色会喊出来的台词，和 %tags% 沾点边。';
	@override String get aiRecipeChuuniExample => '这份热度，我全部接下了。';
	@override String get aiRecipeAcrosticName => '标签藏头';
	@override String get aiRecipeAcrosticInstruction => '把 %tags% 里的词依次藏进句子里，写成一句通顺的话。';
	@override String get aiRecipeAcrosticExample => '梦里都是这个调调，4K 也装不下这份心动。';
	@override String get aiRecipeGreetName => '按时段问候';
	@override String get aiRecipeGreetInstruction => '现在是 %time%，按这个时段打个招呼，再顺口感慨一句。';
	@override String get aiRecipeGreetExample => '凌晨两点还在刷，看来今晚又不打算睡了。';
	@override String get aiRecipeEchoName => '接对方的梗';
	@override String get aiRecipeEchoInstruction => '接住 %reply_to% 刚才说的话，顺着往下补一句梗。';
	@override String get aiRecipeEchoExample => '你说得对，但我已经循环第三遍了。';
	@override String get signatureVariablesGroup => '内置变量';
	@override String get signatureNeedsNetwork => '需要联网';
	@override String get signatureBuiltinSource => '内置';
	@override String get signatureSourceIdReserved => '这个名字被内置变量占了';
	@override String get signatureSourcesTitle => '自定义数据源';
	@override String get signatureSourcesHint => '填一个会返回一句话的接口地址，就能把它接进小尾巴。';
	@override String get signatureSourcesEmpty => '还没有数据源';
	@override String get signatureAddSource => '添加';
	@override String get signatureEditSource => '编辑数据源';
	@override String get signatureSourceName => '名称';
	@override String get signatureSourceId => '引用名';
	@override String get signatureSourceIdHint => '小尾巴里用这个名字引用它';
	@override String get signatureSourceUrl => '接口地址';
	@override String get signatureSourcePath => '取值路径';
	@override String get signatureSourcePathHint => '留空表示整个返回内容就是那句话；填 data.text 表示取 JSON 里的那个字段。';
	@override String get signatureSourceTest => '测试';
	@override String get signatureSourceTestOk => '取到了';
	@override String get signatureSourceTestFailed => '什么也没取到';
	@override String get signatureSourceIdInvalid => '引用名只能用小写字母、数字和下划线';
	@override String get signatureSourceIdDuplicate => '这个引用名已经被用了';
	@override String get signatureSourceUrlRequired => '请填接口地址';
	@override String get exportConfig => '导出应用配置';
	@override String get exportConfigDesc => '将设置与历史记录（浏览历史、播放进度、收藏等）导出为文件，可用于备份或同步到其他设备。不包含下载任务。';
	@override String get importConfig => '导入应用配置';
	@override String get importConfigDesc => '从文件导入应用配置';
	@override String get exportConfigSuccess => '配置导出成功！';
	@override String get exportConfigFailed => '配置导出失败';
	@override String get importConfigSuccess => '配置导入成功！';
	@override String get importConfigFailed => '配置导入失败';
	@override String get exportIncludeSensitive => '包含敏感信息';
	@override String get exportIncludeSensitiveDesc => '包含 API 密钥、会话令牌和代理地址。仅在备份到自己的设备时开启。';
	@override String get importConfigOverwriteWarning => '导入会覆盖当前的设置与历史记录（浏览历史、播放进度、收藏等），确定继续吗？';
	@override String get importConfigRestartTitle => '导入成功';
	@override String get importConfigRestartContent => '配置已导入。请完全关闭并重新打开应用，所有更改才会生效。';
	@override String get historyUpdateLogs => '历代更新日志';
	@override String get noUpdateLogs => '未获取到更新日志';
	@override String get versionLabel => '版本: {version}';
	@override String get releaseDateLabel => '发布日期: {date}';
	@override String get noChanges => '暂无更新内容';
	@override String get interaction => '交互';
	@override String get enableVibration => '启用震动';
	@override String get enableVibrationDesc => '启用应用交互时的震动反馈';
	@override String get defaultKeepVideoToolbarVisible => '保持工具栏常驻';
	@override String get defaultKeepVideoToolbarVisibleDesc => '此设置决定首次进入视频页面时是否保持工具栏常驻显示。';
	@override String get theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt => '移动端开启剧院模式可能会造成性能问题，可酌情开启。';
	@override String get fullscreenOrientation => '竖屏进入全屏后的屏幕方向';
	@override String get fullscreenOrientationDesc => '此设置决定竖屏进入全屏时屏幕的默认方向（仅移动端有效）';
	@override String get fullscreenOrientationLeftLandscape => '左侧横屏';
	@override String get fullscreenOrientationRightLandscape => '右侧横屏';
	@override String get screenFit => '画面尺寸';
	@override String get screenFitDesc => '选择视频画面在播放区域内的显示方式。';
	@override String get rememberScreenFit => '记住画面尺寸';
	@override String get rememberScreenFitDesc => '开启后，之后打开的视频会沿用当前选择。';
	@override String get screenFitFit => '适应';
	@override String get screenFitFitDesc => '保持比例完整显示画面';
	@override String get screenFitStretch => '拉伸';
	@override String get screenFitStretchDesc => '铺满播放区域，画面可能变形';
	@override String get screenFitCover => '填充';
	@override String get screenFitCoverDesc => '保持比例铺满播放区域，超出部分将被裁剪';
	@override String get screenFitRatioDesc => '强制按该比例拉伸显示，画面可能变形';
	@override String get jumpLink => '跳转链接';
	@override String get language => '语言';
	@override String get languageNativeName => '简体中文';
	@override String get followSystemLanguage => '跟随系统';
	@override String get languageChangedMessage => '语言切换成功，部分功能需重启应用生效';
	@override String get languageChanged => '语言设置已更改，请重启应用以生效。';
	@override late final _TranslationsSettingsKeybindingZhCn keybinding = _TranslationsSettingsKeybindingZhCn._(_root);
	@override String get gestureControl => '手势控制';
	@override String get leftDoubleTapRewind => '左侧双击后退';
	@override String get rightDoubleTapFastForward => '右侧双击快进';
	@override String get doubleTapPause => '双击暂停';
	@override String get rightVerticalSwipeVolume => '右侧上下滑动调整音量（进入新页面时生效）';
	@override String get leftVerticalSwipeBrightness => '左侧上下滑动调整亮度（进入新页面时生效）';
	@override String get longPressFastForward => '长按快进';
	@override String get enableMouseHoverShowToolbar => '鼠标悬浮时显示工具栏';
	@override String get enableMouseHoverShowToolbarInfo => '开启后，当鼠标悬浮在播放器上移动时会自动显示工具栏，停止移动3秒后自动隐藏';
	@override String get enableHorizontalDragSeek => '横向滑动调整进度';
	@override String get enableVideoGestureZoom => '双指缩放视频画面';
	@override String get enableVideoGestureZoomInfo => '双指捏合（桌面端为 Ctrl + 鼠标滚轮）缩放视频画面，缩放后可拖动移动画面。';
	@override String get showCenterPlayPauseButton => '中央播放/暂停按钮';
	@override String get showCenterPlayPauseButtonDesc => '显示播放器中央的大号播放/暂停按钮。';
	@override String get audioVideoConfig => '音视频配置';
	@override String get expandBuffer => '扩大缓冲区';
	@override String get expandBufferInfo => '开启后预读更多视频，网络不稳时更少卡顿，但会多占用内存';
	@override String get videoSyncMode => '视频同步模式';
	@override String get videoSyncModeSubtitle => '音视频同步策略';
	@override String get hardwareDecodingMode => '硬解模式';
	@override String get hardwareDecodingModeSubtitle => '硬件解码设置';
	@override String get enableHardwareAcceleration => '启用硬件加速';
	@override String get enableHardwareAccelerationInfo => '开启硬件加速可以提高解码性能，但某些设备可能不兼容';
	@override String get videoSyncAudio => '音频同步';
	@override String get videoSyncDisplayResample => '显示重采样';
	@override String get videoSyncDisplayResampleVdrop => '显示重采样(丢帧)';
	@override String get videoSyncDisplayResampleDesync => '显示重采样(去同步)';
	@override String get videoSyncDisplayTempo => '显示节拍';
	@override String get videoSyncDisplayVdrop => '显示丢视频帧';
	@override String get videoSyncDisplayAdrop => '显示丢音频帧';
	@override String get videoSyncDisplayDesync => '显示去同步';
	@override String get videoSyncDesync => '去同步';
	@override late final _TranslationsSettingsForumSettingsZhCn forumSettings = _TranslationsSettingsForumSettingsZhCn._(_root);
	@override late final _TranslationsSettingsGallerySettingsZhCn gallerySettings = _TranslationsSettingsGallerySettingsZhCn._(_root);
	@override late final _TranslationsSettingsBlockSettingsZhCn blockSettings = _TranslationsSettingsBlockSettingsZhCn._(_root);
	@override late final _TranslationsSettingsChatSettingsZhCn chatSettings = _TranslationsSettingsChatSettingsZhCn._(_root);
	@override String get hardwareDecodingAuto => '自动';
	@override String get hardwareDecodingAutoCopy => '自动复制';
	@override String get hardwareDecodingAutoSafe => '自动安全';
	@override String get hardwareDecodingNo => '禁用';
	@override String get hardwareDecodingYes => '强制启用';
	@override String get cdnDistributionStrategy => '内容分发策略';
	@override String get cdnDistributionStrategyDesc => '选择视频源服务器的分发策略，可优化加载速度';
	@override String get cdnDistributionStrategyLabel => '分发策略';
	@override String get cdnDistributionStrategyNoChange => '不修改（使用原服务器）';
	@override String get cdnDistributionStrategyAuto => '自动选择（最快服务器）';
	@override String get cdnDistributionStrategySpecial => '指定服务器';
	@override String get cdnSpecialServer => '指定服务器';
	@override String get cdnRefreshServerListHint => '请先点击下方按钮刷新服务器列表';
	@override String get cdnRefreshButton => '刷新';
	@override String get cdnFastRingServers => '快速环服务器';
	@override String get cdnRefreshServerListTooltip => '刷新服务器列表';
	@override String get cdnSpeedTestButton => '测速';
	@override String cdnSpeedTestingButton({required Object count}) => '测速中 (${count})';
	@override String get cdnNoServerDataHint => '暂无服务器数据，请点击刷新按钮';
	@override String get cdnTestingStatus => '测速中';
	@override String get cdnUnreachableStatus => '不可达';
	@override String get cdnNotTestedStatus => '未测速';
	@override late final _TranslationsSettingsDownloadSettingsZhCn downloadSettings = _TranslationsSettingsDownloadSettingsZhCn._(_root);
}

// Path: favoriteTags
class _TranslationsFavoriteTagsZhCn extends TranslationsFavoriteTagsEn {
	_TranslationsFavoriteTagsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '收藏标签';
	@override String get emptyIwara => '还没有收藏的 Iwara 标签';
	@override String get emptyOreno3d => '还没有收藏';
	@override String get addIwaraTag => '添加 Iwara 标签';
	@override String get quickPickHint => '收藏的条目会出现在搜索的快速选择中。';
	@override String get pickerTitle => '选择 Oreno3D';
	@override String get searchHint => '按名称或原文搜索';
	@override String worksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n,
		one: '${n} 作品',
		other: '${n} 作品',
	);
	@override String get browseEntry => '浏览 原作 / 角色 / 标签';
	@override String get favoritesSection => '收藏';
	@override String get addFavorite => '添加';
	@override String get iwaraTitle => '收藏的 Iwara 标签';
	@override String get oreno3dTitle => '收藏的 Oreno3d 标签';
	@override String get changeTag => '更换标签';
	@override String get switchToText => '文本搜索';
}

// Path: oreno3d
class _TranslationsOreno3dZhCn extends TranslationsOreno3dEn {
	_TranslationsOreno3dZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get name => 'Oreno3D';
	@override String get tags => '标签';
	@override String get characters => '角色';
	@override String get origin => '原作';
	@override String get thirdPartyTagsExplanation => '此处显示的**标签**、**角色**和**原作**信息来自第三方站点 **Oreno3D**，仅供参考。\n\n由于此信息来源只有日文，目前缺乏国际化适配。\n\n如果你有兴趣参与国际化建设，欢迎访问相关仓库贡献你的力量！';
	@override late final _TranslationsOreno3dSortTypesZhCn sortTypes = _TranslationsOreno3dSortTypesZhCn._(_root);
	@override late final _TranslationsOreno3dErrorsZhCn errors = _TranslationsOreno3dErrorsZhCn._(_root);
	@override late final _TranslationsOreno3dLoadingZhCn loading = _TranslationsOreno3dLoadingZhCn._(_root);
	@override late final _TranslationsOreno3dMessagesZhCn messages = _TranslationsOreno3dMessagesZhCn._(_root);
}

// Path: signIn
class _TranslationsSignInZhCn extends TranslationsSignInEn {
	_TranslationsSignInZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pleaseLoginFirst => '请先登录';
	@override String get alreadySignedInToday => '您今天已经签到过了！';
	@override String get youDidNotStickToTheSignIn => '您未能坚持签到。';
	@override String get signInSuccess => '签到成功！';
	@override String get signInFailed => '签到失败，请稍后再试';
	@override String get consecutiveSignIns => '连续签到天数';
	@override String get failureReason => '未能坚持签到的原因';
	@override String get selectDateRange => '选择日期范围';
	@override String get startDate => '开始日期';
	@override String get endDate => '结束日期';
	@override String get invalidDate => '日期格式错误';
	@override String get invalidDateRange => '日期范围无效';
	@override String get errorFormatText => '日期格式错误';
	@override String get errorInvalidText => '日期范围无效';
	@override String get errorInvalidRangeText => '日期范围无效';
	@override String get dateRangeCantBeMoreThanOneYear => '日期范围不能超过1年';
	@override String get signIn => '签到';
	@override String get signInRecord => '签到记录';
	@override String get totalSignIns => '总成功签到';
	@override String get pleaseSelectSignInStatus => '请选择签到状态';
}

// Path: subscriptions
class _TranslationsSubscriptionsZhCn extends TranslationsSubscriptionsEn {
	_TranslationsSubscriptionsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pleaseLoginFirstToViewYourSubscriptions => '请登录以查看您的订阅内容。';
	@override String get selectUser => '选择用户';
	@override String get noSubscribedUsers => '暂无已订阅的用户';
	@override String get showAllSubscribedUsersContent => '显示所有已订阅用户的内容';
}

// Path: videoDetail
class _TranslationsVideoDetailZhCn extends TranslationsVideoDetailEn {
	_TranslationsVideoDetailZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pipMode => '画中画模式';
	@override String get pipUnsupported => '设备不支持画中画';
	@override String get pipEnterFailed => '进入画中画失败';
	@override String get pipEnterOnLeaveHint => '系统暂时没让小窗弹出，回到桌面即可进入小窗';
	@override String resumeFromLastPosition({required Object position}) => '从上次播放位置继续播放: ${position}';
	@override String resumedFromHistoryTip({required Object position}) => '已从 ${position} 继续播放';
	@override String get restartFromBeginning => '从头播放';
	@override String get dismissResumeTip => '知道了';
	@override late final _TranslationsVideoDetailLocalInfoZhCn localInfo = _TranslationsVideoDetailLocalInfoZhCn._(_root);
	@override String get videoIdIsEmpty => '视频ID为空';
	@override String get videoInfoIsEmpty => '视频信息为空';
	@override String get thisIsAPrivateVideo => '这是一个私密视频';
	@override String get getVideoInfoFailed => '获取视频信息失败，请稍后再试';
	@override String get noVideoSourceFound => '未找到对应的视频源';
	@override String get sourceFileMissingOnServer => '视频文件在 Iwara 服务器上不存在（HTTP 404），网页端同样播放不了。可能是服务器故障，请稍后再试。';
	@override String qualityFileMissingOnServer({required Object quality}) => '「${quality}」这一档的视频文件在服务器上不存在（HTTP 404），可以在清晰度菜单里换一档。';
	@override String get playbackRetryExhausted => '视频连续多次打不开，已停止自动重试。可以稍后点重试。';
	@override String tagCopiedToClipboard({required Object tagId}) => '标签 "${tagId}" 已复制到剪贴板';
	@override String get errorLoadingVideo => '在加载视频时出现了错误';
	@override String get play => '播放';
	@override String get pause => '暂停';
	@override String get exitAppFullscreen => '退出应用全屏';
	@override String get enterAppFullscreen => '应用全屏';
	@override String get exitSystemFullscreen => '退出系统全屏';
	@override String get enterSystemFullscreen => '系统全屏';
	@override String get seekTo => '跳转到指定时间';
	@override String get switchResolution => '切换分辨率';
	@override String get switchPlaybackSpeed => '切换播放倍速';
	@override String rewindSeconds({required Object num}) => '后退${num}秒';
	@override String fastForwardSeconds({required Object num}) => '快进${num}秒';
	@override String playbackSpeedIng({required Object rate}) => '正在以${rate}倍速播放';
	@override String get brightness => '亮度';
	@override String get brightnessLowest => '亮度已最低';
	@override String get volume => '音量';
	@override String get volumeMuted => '音量已静音';
	@override String get restoreDefaultZoom => '还原';
	@override late final _TranslationsVideoDetailGestureGuideZhCn gestureGuide = _TranslationsVideoDetailGestureGuideZhCn._(_root);
	@override String get home => '主页';
	@override String get videoPlayer => '视频播放器';
	@override String get videoPlayerInfo => '播放器信息';
	@override String get moreSettings => '更多设置';
	@override String get videoPlayerFeatureInfo => '播放器功能介绍';
	@override String get autoRewind => '自动重播';
	@override String get rewindAndFastForward => '左右两侧双击快进或后退';
	@override String get volumeAndBrightness => '左右两侧垂直滑动调整音量、亮度';
	@override String get centerAreaDoubleTapPauseOrPlay => '中心区域双击暂停或播放';
	@override String get showVerticalVideoInFullScreen => '在全屏时可以以竖屏方式显示竖屏视频';
	@override String get keepLastVolumeAndBrightness => '保持上次调整的音量、亮度';
	@override String get setProxy => '设置代理';
	@override String get moreFeaturesToBeDiscovered => '更多功能待发现...';
	@override String get videoPlayerSettings => '播放器设置';
	@override String commentCount({required Object num}) => '评论 ${num} 条';
	@override String get writeYourCommentHere => '写下你的评论...';
	@override String get authorOtherVideos => '作者的其他视频';
	@override String get relatedVideos => '相关视频';
	@override String get privateVideo => '这是一个私密视频';
	@override String get externalVideo => '这是一个站外视频';
	@override String get openInBrowser => '在浏览器中打开';
	@override String get resourceDeleted => '这个视频貌似被删除了 :/';
	@override String get noDownloadUrl => '没有下载链接';
	@override String get startDownloading => '开始下载';
	@override String get downloadFailed => '下载失败，请稍后再试';
	@override String get downloadSuccess => '下载成功';
	@override String get download => '下载';
	@override String get downloadManager => '下载管理';
	@override String get videoLoadError => '视频加载错误';
	@override String get resourceNotFound => '资源未找到';
	@override String get authorNoOtherVideos => '作者暂无其他视频';
	@override String get noRelatedVideos => '暂无相关视频';
	@override late final _TranslationsVideoDetailPlayerZhCn player = _TranslationsVideoDetailPlayerZhCn._(_root);
	@override late final _TranslationsVideoDetailSkeletonZhCn skeleton = _TranslationsVideoDetailSkeletonZhCn._(_root);
	@override late final _TranslationsVideoDetailCastZhCn cast = _TranslationsVideoDetailCastZhCn._(_root);
	@override late final _TranslationsVideoDetailLikeAvatarsZhCn likeAvatars = _TranslationsVideoDetailLikeAvatarsZhCn._(_root);
}

// Path: share
class _TranslationsShareZhCn extends TranslationsShareEn {
	_TranslationsShareZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get sharePlayList => '分享播放列表';
	@override String get wowDidYouSeeThis => '哇哦，你看过这个吗？';
	@override String get nameIs => '名字叫做';
	@override String get clickLinkToView => '点击链接查看';
	@override String get iReallyLikeThis => '我真的是太喜欢这个了，你也来看看吧！';
	@override String get shareFailed => '分享失败，请稍后再试';
	@override String get share => '分享';
	@override String get shareAsImage => '分享为图片';
	@override String get shareAsText => '分享为文本';
	@override String get shareAsImageDesc => '将视频封面分享为图片';
	@override String get shareAsTextDesc => '将视频详情分享为文本';
	@override String get shareAsImageFailed => '分享视频封面为图片失败，请稍后再试';
	@override String get shareAsTextFailed => '分享视频详情为文本失败，请稍后再试';
	@override String get shareVideo => '分享视频';
	@override String get authorIs => '作者是';
	@override String get shareGallery => '分享图库';
	@override String get galleryTitleIs => '图库名字叫做';
	@override String get galleryAuthorIs => '图库作者是';
	@override String get shareUser => '分享用户';
	@override String get userNameIs => '用户名字叫做';
	@override String get userAuthorIs => '用户作者是';
	@override String get comments => '评论';
	@override String get shareThread => '分享帖子';
	@override String get views => '浏览';
	@override String get sharePost => '分享投稿';
	@override String get postTitleIs => '投稿名字叫做';
	@override String get postAuthorIs => '投稿作者是';
}

// Path: markdown
class _TranslationsMarkdownZhCn extends TranslationsMarkdownEn {
	_TranslationsMarkdownZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get markdownSyntax => 'Markdown 语法';
	@override String get iwaraSpecialMarkdownSyntax => 'Iwara 专用语法';
	@override String get internalLink => '站内链接';
	@override String get supportAutoConvertLinkBelow => '支持自动转换以下类型的链接：';
	@override String get mentionUser => '提及用户';
	@override String get mentionUserDescription => '输入@后跟用户名，将自动转换为用户链接';
	@override String get markdownBasicSyntax => 'Markdown 基本语法';
	@override String get paragraphAndLineBreak => '段落与换行';
	@override String get paragraphAndLineBreakDescription => '段落之间空一行，行末加两个空格实现换行';
	@override String get paragraphAndLineBreakSyntax => '这是第一段文字\n\n这是第二段文字\n这一行后面加两个空格  \n就能换行了';
	@override String get textStyle => '文本样式';
	@override String get textStyleDescription => '使用特殊符号包围文本来改变样式';
	@override String get textStyleSyntax => '**粗体文本**\n*斜体文本*\n~~删除线文本~~\n`代码文本`';
	@override String get quote => '引用';
	@override String get quoteDescription => '使用 > 符号创建引用，多个 > 创建多级引用';
	@override String get quoteSyntax => '> 这是一级引用\n>> 这是二级引用';
	@override String get list => '列表';
	@override String get listDescription => '使用数字+点号创建有序列表，使用 - 创建无序列表';
	@override String get listSyntax => '1. 第一项\n2. 第二项\n\n- 无序项\n  - 子项\n  - 另一个子项';
	@override String get linkAndImage => '链接与图片';
	@override String get linkAndImageDescription => '链接格式：[文字](URL)\n图片格式：![描述](URL)';
	@override String linkAndImageSyntax({required Object link, required Object imgUrl}) => '[链接文字](${link})\n![图片描述](${imgUrl})';
	@override String get title => '标题';
	@override String get titleDescription => '使用 # 号创建标题，数量表示级别';
	@override String get titleSyntax => '# 一级标题\n## 二级标题\n### 三级标题';
	@override String get separator => '分隔线';
	@override String get separatorDescription => '使用三个或更多 - 号创建分隔线';
	@override String get separatorSyntax => '---';
	@override String get syntax => '语法';
}

// Path: forum
class _TranslationsForumZhCn extends TranslationsForumEn {
	_TranslationsForumZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get attachQuote => '携带引用';
	@override String replyToFloor({required Object floor, required Object username}) => '回复 #${floor} @${username}';
	@override String get removeQuote => '移除引用';
	@override String get recent => '最近';
	@override String get category => '分类';
	@override String get lastReply => '最后回复';
	@override late final _TranslationsForumSitewideZhCn sitewide = _TranslationsForumSitewideZhCn._(_root);
	@override late final _TranslationsForumErrorsZhCn errors = _TranslationsForumErrorsZhCn._(_root);
	@override String get createPost => '创建帖子';
	@override String get title => '标题';
	@override String get enterTitle => '输入标题';
	@override String get content => '内容';
	@override String get enterContent => '输入内容';
	@override String get writeYourContentHere => '在此输入内容...';
	@override String get posts => '帖子';
	@override String get threads => '主题';
	@override String get forum => '论坛';
	@override String get createThread => '创建主题';
	@override String get selectCategory => '选择分类';
	@override String cooldownRemaining({required Object minutes, required Object seconds}) => '冷却剩余时间 ${minutes} 分 ${seconds} 秒';
	@override late final _TranslationsForumGroupsZhCn groups = _TranslationsForumGroupsZhCn._(_root);
	@override late final _TranslationsForumLeafNamesZhCn leafNames = _TranslationsForumLeafNamesZhCn._(_root);
	@override late final _TranslationsForumLeafDescriptionsZhCn leafDescriptions = _TranslationsForumLeafDescriptionsZhCn._(_root);
	@override String get reply => '回复';
	@override String get pendingReview => '审核中';
	@override String get floorNotFound => '该楼层不存在或已被删除';
	@override String get floorNotLoadedYet => '该楼层在更早的位置，继续向上加载后才能跳转';
	@override String get editedAt => '编辑时间';
	@override String get copySuccess => '已复制到剪贴板';
	@override String copySuccessForMessage({required Object str}) => '已复制到剪贴板: ${str}';
	@override String get editReply => '编辑回复';
	@override String get editTitle => '编辑标题';
	@override String get submit => '提交';
}

// Path: notifications
class _TranslationsNotificationsZhCn extends TranslationsNotificationsEn {
	_TranslationsNotificationsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsNotificationsErrorsZhCn errors = _TranslationsNotificationsErrorsZhCn._(_root);
	@override String get notifications => '通知';
	@override String get video => '视频';
	@override String get profile => '个人主页';
	@override String get postedNewComment => '发表了评论';
	@override String get inYour => '在您的';
	@override String get copyInfoToClipboard => '复制通知信息到剪贴簿';
	@override String get copySuccess => '已复制到剪贴板';
	@override String copySuccessForMessage({required Object str}) => '已复制到剪贴板: ${str}';
	@override String get markAllAsRead => '全部标记已读';
	@override String get markAllAsReadSuccess => '所有通知已标记为已读';
	@override String get markAllAsReadFailed => '全部标记已读失败';
	@override String get markSelectedAsRead => '标记选中项为已读';
	@override String get markSelectedAsReadSuccess => '选中的通知已标记为已读';
	@override String get markSelectedAsReadFailed => '标记选中项为已读失败';
	@override String get markAsRead => '标记已读';
	@override String get markAsReadSuccess => '已标记为已读';
	@override String get markAsReadFailed => '标记已读失败';
	@override String get notificationTypeHelp => '通知类型帮助';
	@override String get dueToLackOfNotificationTypeDetails => '通知类型的详细信息不足，目前支持的类型可能没有覆盖到您当前收到的消息';
	@override String get helpUsImproveNotificationTypeSupport => '如果您愿意帮助我们完善通知类型的支持';
	@override String get helpUsImproveNotificationTypeSupportLongText => '1. 📋 复制通知信息\n2. 🐞 前往项目仓库提交 issue\n\n⚠️ 注意：通知信息可能包含个人隐私，如果你不想公开，也可以通过邮件发送给项目作者。';
	@override String get goToRepository => '前往项目仓库';
	@override String get copy => '复制';
	@override String get commentApproved => '评论已通过审核';
	@override String get repliedYourProfileComment => '回复了您的个人主页评论';
	@override String get repliedYourVideoComment => '回复了您的视频评论';
	@override String get kReplied => '回复了您在';
	@override String get kCommented => '评论了您的';
	@override String get kVideo => '视频';
	@override String get kGallery => '图库';
	@override String get kProfile => '主页';
	@override String get kThread => '主题';
	@override String get kPost => '投稿';
	@override String get kCommentSection => '下的评论';
	@override String get kApprovedComment => '评论审核通过';
	@override String get kApprovedVideo => '视频审核通过';
	@override String get kApprovedGallery => '图库审核通过';
	@override String get kApprovedThread => '帖子审核通过';
	@override String get kApprovedPost => '投稿审核通过';
	@override String get kApprovedForumPost => '论坛发言审核通过';
	@override String get kRejectedContent => '内容审核被拒绝';
	@override String get kWarning => '收到站点警告';
	@override String get kWarningHint => '站方对你的账号发出了警告，请留意社区规范。详情请在网页端查看。';
	@override String get kUnknownType => '未知通知类型';
}

// Path: conversation
class _TranslationsConversationZhCn extends TranslationsConversationEn {
	_TranslationsConversationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsConversationErrorsZhCn errors = _TranslationsConversationErrorsZhCn._(_root);
	@override String get conversation => '会话';
	@override String get startConversation => '发起会话';
	@override String get noConversation => '暂无会话';
	@override String get selectFromLeftListAndStartConversation => '从左侧的会话列表选择一个对话开始聊天';
	@override String get title => '标题';
	@override String get body => '内容';
	@override String get selectAUser => '选择用户';
	@override String get searchUsers => '搜索用户...';
	@override String get tmpNoConversions => '暂无会话';
	@override String get deleteThisMessage => '删除此消息';
	@override String get deleteThisMessageSubtitle => '此操作不可撤销';
	@override String get writeMessageHere => '在此处输入消息';
	@override String get lastMessageFromMe => '我：';
	@override String get sendMessage => '发送消息';
}

// Path: splash
class _TranslationsSplashZhCn extends TranslationsSplashEn {
	_TranslationsSplashZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsSplashErrorsZhCn errors = _TranslationsSplashErrorsZhCn._(_root);
	@override String get preparing => '准备中...';
	@override String get initializing => '初始化中...';
	@override String get loading => '加载中...';
	@override String get ready => '准备完成';
	@override String get initializingMessageService => '初始化消息服务中...';
}

// Path: download
class _TranslationsDownloadZhCn extends TranslationsDownloadEn {
	_TranslationsDownloadZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsDownloadErrorsZhCn errors = _TranslationsDownloadErrorsZhCn._(_root);
	@override String get downloadList => '下载列表';
	@override String get viewDownloadList => '查看下载列表';
	@override String get download => '下载';
	@override String get selectDownloadTitle => '选择下载';
	@override String get qualitySectionLabel => '清晰度';
	@override String get categorySectionLabel => '分类';
	@override String get saveToPreviewLabel => '将保存到';
	@override String saveToPreviewSuggested({required Object name}) => '建议文件名：${name}（可在系统对话框修改）';
	@override String get saveToPreviewChange => '更改…';
	@override String get lastUsedBadge => '上次选择';
	@override String get pickedBadge => '已选中';
	@override String get forceDeleteTask => '强制删除任务';
	@override String get startDownloading => '开始下载...';
	@override String get clearAllFailedTasks => '清除全部失败任务';
	@override String get clearAllFailedTasksConfirmation => '确定要清除所有失败的下载任务吗？\n这些任务的文件也会被删除。';
	@override String get clearAllFailedTasksSuccess => '已清除所有失败任务';
	@override String get clearAllFailedTasksError => '清除失败任务时出错';
	@override String get downloadStatus => '下载状态';
	@override String get imageList => '图片列表';
	@override String get retryDownload => '重试下载';
	@override String get notDownloaded => '未下载';
	@override String get downloaded => '已下载';
	@override String get waitingForDownload => '等待下载...';
	@override String downloadingProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => '下载中 (${downloaded}/${total}张 ${progress}%)';
	@override String downloadingSingleImageProgress({required Object downloaded}) => '下载中 (${downloaded}张)';
	@override String pausedProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => '已暂停 (${downloaded}/${total}张 ${progress}%)';
	@override String pausedSingleImageProgress({required Object downloaded}) => '已暂停 (已下载${downloaded}张)';
	@override String downloadedProgressForImageProgress({required Object total}) => '下载完成 (共${total}张)';
	@override String get viewVideoDetail => '查看视频详情';
	@override String get viewGalleryDetail => '查看图库详情';
	@override String get moreOptions => '更多操作';
	@override String get openFile => '打开文件';
	@override String get playLocally => '本地播放';
	@override String get pause => '暂停';
	@override String get resume => '继续';
	@override String get copyDownloadUrl => '复制下载链接';
	@override String get showInFolder => '在文件夹中显示';
	@override String get deleteTask => '删除任务';
	@override String get deleteTaskConfirmation => '确定要删除这个下载任务吗？\n任务的文件也会被删除。';
	@override String get forceDeleteTaskConfirmation => '确定要强制删除这个下载任务吗？\n任务的文件也会被删除，即使文件被占用也会尝试删除。';
	@override String downloadingProgressForVideoTask({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下载中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s';
	@override String downloadingOnlyDownloadedAndSpeed({required Object downloaded, required Object speed}) => '下载中 ${downloaded} • ${speed}MB/s';
	@override String pausedForDownloadedAndTotal({required Object downloaded, required Object total, required Object progress}) => '已暂停 • ${downloaded}/${total} (${progress}%)';
	@override String pausedAndDownloaded({required Object downloaded}) => '已暂停 • 已下载 ${downloaded}';
	@override String downloadedWithSize({required Object size}) => '下载完成 • ${size}';
	@override String get copyDownloadUrlSuccess => '已复制下载链接';
	@override String totalImageNums({required Object num}) => '${num}张';
	@override String downloadingDownloadedTotalProgressSpeed({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下载中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s';
	@override String get downloading => '下载中';
	@override String get failed => '失败';
	@override String get completed => '已完成';
	@override String get downloadDetail => '下载详情';
	@override String get copy => '复制';
	@override String get copySuccess => '已复制';
	@override String get waiting => '等待中';
	@override String get paused => '暂停中';
	@override String downloadingOnlyDownloaded({required Object downloaded}) => '下载中 ${downloaded}';
	@override String galleryDownloadCompletedWithName({required Object galleryName}) => '图库下载完成: ${galleryName}';
	@override String get searchTasks => '搜索下载任务...';
	@override String statusLabel({required Object label}) => '状态: ${label}';
	@override String get allStatus => '所有状态';
	@override String typeLabel({required Object label}) => '类型: ${label}';
	@override String get allTypes => '所有类型';
	@override String get taskType => '类型';
	@override String get video => '视频';
	@override String get gallery => '图库';
	@override String get other => '其他';
	@override String get clearFilters => '清除筛选';
	@override String get pauseAll => '全部暂停';
	@override String get resumeAll => '全部开始';
	@override String remainingTime({required Object time}) => '剩 ${time}';
	@override late final _TranslationsDownloadTimelineZhCn timeline = _TranslationsDownloadTimelineZhCn._(_root);
	@override late final _TranslationsDownloadErrorTypesZhCn errorTypes = _TranslationsDownloadErrorTypesZhCn._(_root);
	@override String get errorDetailCopied => '已复制错误详情';
	@override String get errorDetailCopyHint => '长按复制错误详情';
	@override late final _TranslationsDownloadRestoredPausedZhCn restoredPaused = _TranslationsDownloadRestoredPausedZhCn._(_root);
	@override late final _TranslationsDownloadActionsZhCn actions = _TranslationsDownloadActionsZhCn._(_root);
	@override late final _TranslationsDownloadNoticeZhCn notice = _TranslationsDownloadNoticeZhCn._(_root);
	@override String get emptyTaskList => '暂无下载任务';
	@override String get noMatchingTasks => '没有匹配的任务';
	@override late final _TranslationsDownloadDeleteByDateZhCn deleteByDate = _TranslationsDownloadDeleteByDateZhCn._(_root);
	@override late final _TranslationsDownloadRelocationZhCn relocation = _TranslationsDownloadRelocationZhCn._(_root);
	@override late final _TranslationsDownloadCategoryZhCn category = _TranslationsDownloadCategoryZhCn._(_root);
	@override late final _TranslationsDownloadLocationZhCn location = _TranslationsDownloadLocationZhCn._(_root);
	@override String get maxConcurrentDownloads => '最大同时下载数';
	@override String get maxConcurrentDownloadsDesc => '同时进行下载的任务数量（1-5）';
	@override String downloadCompletedWithName({required Object fileName}) => '下载完成: ${fileName}';
	@override String get stillInDevelopment => '开发中';
	@override String get saveToAppDirectory => '保存到应用目录';
	@override String get alreadyDownloadedWithQuality => '已有相同清晰度的任务，是否继续下载？';
	@override String alreadyDownloadedWithQualities({required Object qualities}) => '已有清晰度为${qualities}的任务，是否继续下载？';
	@override String get otherQualities => '其他清晰度';
	@override late final _TranslationsDownloadBatchDownloadZhCn batchDownload = _TranslationsDownloadBatchDownloadZhCn._(_root);
}

// Path: downloadNotifications
class _TranslationsDownloadNotificationsZhCn extends TranslationsDownloadNotificationsEn {
	_TranslationsDownloadNotificationsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get completedTitle => '下载完成';
	@override String get failedTitle => '下载失败';
	@override String completedBody({required Object name}) => '${name} 下载成功';
	@override String failedBody({required Object name}) => '${name} 下载失败';
	@override String completedToast({required Object name}) => '${name} 已下载完成';
	@override String failedToast({required Object name}) => '${name} 下载失败';
	@override String savedToFolder({required Object dir}) => '已保存到 ${dir}';
	@override String savedAsRenamed({required Object name}) => '已保存为 ${name}（原位置已有同名文件）';
	@override String savedToAppFolder({required Object target, required Object reason}) => '已保存到应用目录 — 无法写入 ${target}（${reason}）';
	@override String get viewFolder => '查看文件夹';
	@override String get fixInSettings => '去设置修复';
	@override String get channelName => '下载状态';
	@override String get channelDescription => '下载完成与失败的通知';
	@override String get progressChannelName => '下载进度';
	@override String get progressChannelDescription => '有下载在进行时常驻显示，保证熄屏或切到其他应用时下载不中断';
	@override String ongoingTitle({required Object count}) => '正在下载 ${count} 项';
	@override String ongoingQueued({required Object count}) => '${count} 项等待中';
}

// Path: favorite
class _TranslationsFavoriteZhCn extends TranslationsFavoriteEn {
	_TranslationsFavoriteZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsFavoriteErrorsZhCn errors = _TranslationsFavoriteErrorsZhCn._(_root);
	@override String get add => '追加';
	@override String get addSuccess => '追加成功';
	@override String get addFailed => '追加失败';
	@override String get remove => '删除';
	@override String get removeSuccess => '删除成功';
	@override String get removeFailed => '删除失败';
	@override String get removeConfirmation => '确定要删除这个项目吗？';
	@override String get removeConfirmationSuccess => '项目已从收藏夹中删除';
	@override String get removeConfirmationFailed => '删除项目失败';
	@override String get createFolderSuccess => '文件夹创建成功';
	@override String get createFolderFailed => '创建文件夹失败';
	@override String get createFolder => '创建文件夹';
	@override String get enterFolderName => '输入文件夹名称';
	@override String get enterFolderNameHere => '在此输入文件夹名称...';
	@override String get create => '创建';
	@override String get items => '项目';
	@override String get newFolderName => '新文件夹';
	@override String get searchFolders => '搜索文件夹...';
	@override String get searchItems => '搜索项目...';
	@override String get createdAt => '创建时间';
	@override String get myFavorites => '我的收藏';
	@override String get deleteFolderTitle => '删除文件夹';
	@override String deleteFolderConfirmWithTitle({required Object title}) => '确定要删除 ${title} 文件夹吗？';
	@override String get removeItemTitle => '删除项目';
	@override String removeItemConfirmWithTitle({required Object title}) => '确定要删除 ${title} 项目吗？';
	@override String get removeItemSuccess => '项目已从收藏夹中删除';
	@override String get removeItemFailed => '删除项目失败';
	@override String get localizeFavorite => '本地收藏';
	@override String get editFolderTitle => '编辑文件夹';
	@override String get editFolderSuccess => '文件夹更新成功';
	@override String get editFolderFailed => '文件夹更新失败';
	@override String get searchTags => '搜索标签';
	@override String get noTagsInFolder => '本收藏夹内的作品还没有标签';
	@override String get tagFilterMatchAll => '仅显示同时包含全部所选标签的作品';
	@override String get clearSelectedTags => '清除已选标签';
	@override String selectedTagCount({required Object count}) => '已选 ${count} 个';
	@override String get noMatchingTags => '没有匹配的标签';
}

// Path: translation
class _TranslationsTranslationZhCn extends TranslationsTranslationEn {
	_TranslationsTranslationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get currentService => '当前服务';
	@override String get testConnection => '测试连接';
	@override String get testConnectionSuccess => '测试连接成功';
	@override String get testConnectionFailed => '测试连接失败';
	@override String testConnectionFailedWithMessage({required Object message}) => '测试连接失败: ${message}';
	@override String get translation => '翻译';
	@override String get needVerification => '需要验证';
	@override String get needVerificationContent => '请先通过连接测试才能启用AI翻译';
	@override String get confirm => '确定';
	@override String get disclaimer => '使用须知';
	@override String get riskWarning => '风险提示';
	@override String get dureToRisk1 => '由于评论等文本为用户生成，可能包含违反AI服务商内容政策的内容';
	@override String get dureToRisk2 => '不当内容可能导致API密钥封禁或服务终止';
	@override String get operationSuggestion => '操作建议';
	@override String get operationSuggestion1 => '1. 使用前请严格审核待翻译内容';
	@override String get operationSuggestion2 => '2. 避免翻译涉及暴力、成人等敏感内容';
	@override String get apiConfig => 'API配置';
	@override String get modifyConfigWillAutoCloseAITranslation => '修改配置将自动关闭AI翻译，需重新测试后打开';
	@override String get apiAddress => 'API地址';
	@override String get modelName => '模型名称';
	@override String get modelNameHintText => '例如：gpt-4-turbo';
	@override String get maxTokens => '最大Token数';
	@override String get maxTokensHintText => '例如：32000';
	@override String get temperature => '温度系数';
	@override String get temperatureHintText => '0.0-2.0';
	@override String get clickTestButtonToVerifyAPIConnection => '点击测试按钮验证API连接有效性';
	@override String get requestPreview => '请求预览';
	@override String get enableAITranslation => 'AI翻译';
	@override String get enabled => '已启用';
	@override String get disabled => '已禁用';
	@override String get testing => '测试中...';
	@override String get testNow => '立即测试';
	@override String get connectionStatus => '连接状态';
	@override String get success => '成功';
	@override String get failed => '失败';
	@override String get information => '信息';
	@override String get viewRawResponse => '查看原始响应';
	@override String get pleaseCheckInputParametersFormat => '请检查输入参数格式';
	@override String get pleaseFillInAPIAddressModelNameAndKey => '请填写API地址、模型名称和密钥';
	@override String get pleaseFillInValidConfigurationParameters => '请填写有效的配置参数';
	@override String get pleaseCompleteConnectionTest => '请完成连接测试';
	@override String get notConfigured => '未配置';
	@override String get apiEndpoint => 'API端点';
	@override String get configuredKey => '已配置密钥';
	@override String get notConfiguredKey => '未配置密钥';
	@override String get authenticationStatus => '认证状态';
	@override String get thisFieldCannotBeEmpty => '此字段不能为空';
	@override String get apiKey => 'API密钥';
	@override String get apiKeyCannotBeEmpty => 'API密钥不能为空';
	@override String get pleaseEnterValidNumber => '请输入有效数字';
	@override String get range => '范围';
	@override String get mustBeGreaterThan => '必须大于';
	@override String get invalidAPIResponse => '无效的API响应';
	@override String connectionFailedForMessage({required Object message}) => '连接失败: ${message}';
	@override String get aiTranslationNotEnabledHint => 'AI翻译未启用，请在设置中启用';
	@override String get goToSettings => '前往设置';
	@override String get disableAITranslation => '禁用AI翻译';
	@override String get currentValue => '当前值';
	@override String get configureTranslationStrategy => '配置翻译策略';
	@override String get advancedSettings => '高级设置';
	@override String get translationPrompt => '翻译提示词';
	@override String get promptHint => '请输入翻译提示词,使用[TL]作为目标语言的占位符';
	@override String get promptHelperText => '提示词必须包含[TL]作为目标语言的占位符';
	@override String get promptMustContainTargetLang => '提示词必须包含[TL]占位符';
	@override String get aiTranslationWillBeDisabled => 'AI翻译将被自动关闭';
	@override String get aiTranslationWillBeDisabledDueToConfigChange => '由于修改了基础配置,AI翻译将被自动关闭';
	@override String get aiTranslationWillBeDisabledDueToPromptChange => '由于修改了翻译提示词,AI翻译将被自动关闭';
	@override String get aiTranslationWillBeDisabledDueToParamChange => '由于修改了参数配置,AI翻译将被自动关闭';
	@override String get onlyOpenAIAPISupported => '当前仅支持OpenAI兼容的API格式（application/json请求体格式）';
	@override String get streamingTranslation => '流式翻译';
	@override String get streamingTranslationSupported => '支持流式翻译';
	@override String get streamingTranslationNotSupported => '不支持流式翻译';
	@override String get streamingTranslationDescription => '流式翻译可以在翻译过程中实时显示结果，提供更好的用户体验';
	@override String get usingFullUrlWithHash => '使用完整URL（以#结尾）';
	@override String get baseUrlInputHelperText => '当以#结尾时，将以输入的URL作为实际请求地址';
	@override String currentActualUrl({required Object url}) => '当前实际URL: ${url}';
	@override String get urlEndingWithHashTip => 'URL以#结尾时，将以输入的URL作为实际请求地址';
	@override String get streamingTranslationWarning => '注意：此功能需要API服务支持流式传输，部分模型可能不支持';
	@override String get translationService => '翻译服务';
	@override String get translationServiceDescription => '选择您偏好的翻译服务';
	@override String get googleTranslation => 'Google 翻译';
	@override String get googleTranslationDescription => '免费的在线翻译服务，支持多种语言';
	@override String get aiTranslation => 'AI 翻译';
	@override String get aiTranslationDescription => '基于大语言模型的智能翻译服务';
	@override String get deeplxTranslation => 'DeepLX 翻译';
	@override String get deeplxTranslationDescription => 'DeepL 翻译的开源实现，提供高质量翻译';
	@override String get googleTranslationFeatures => '特性';
	@override String get freeToUse => '免费使用';
	@override String get freeToUseDescription => '无需配置，开箱即用';
	@override String get fastResponse => '快速响应';
	@override String get fastResponseDescription => '翻译速度快，延迟低';
	@override String get stableAndReliable => '稳定可靠';
	@override String get stableAndReliableDescription => '基于Google官方API';
	@override String get enabledDefaultService => '已启用 - 默认翻译服务';
	@override String get notEnabled => '未启用';
	@override String get deeplxTranslationService => 'DeepLX 翻译服务';
	@override String get deeplxDescription => 'DeepLX 是 DeepL 翻译的开源实现，支持 Free、Pro 和 Official 三种端点模式';
	@override String get serverAddress => '服务器地址';
	@override String get serverAddressHint => 'https://api.deeplx.org';
	@override String get serverAddressHelperText => 'DeepLX 服务器的基础地址';
	@override String get endpointType => '端点类型';
	@override String get freeEndpoint => 'Free - 免费端点，可能有频率限制';
	@override String get proEndpoint => 'Pro - 需要 dl_session，更稳定';
	@override String get officialEndpoint => 'Official - 官方 API 格式';
	@override String get finalRequestUrl => '最终请求URL';
	@override String get apiKeyOptional => 'API Key (可选)';
	@override String get apiKeyOptionalHint => '用于访问受保护的 DeepLX 服务';
	@override String get apiKeyOptionalHelperText => '某些 DeepLX 服务需要 API Key 进行身份验证';
	@override String get dlSession => 'DL Session';
	@override String get dlSessionHint => 'Pro 模式需要的 dl_session 参数';
	@override String get dlSessionHelperText => 'Pro 端点必需的会话参数，从 DeepL Pro 账户获取';
	@override String get proModeRequiresDlSession => 'Pro 模式需要填写 dl_session';
	@override String get clickTestButtonToVerifyDeepLXAPI => '点击测试按钮验证 DeepLX API 连接';
	@override String get enableDeepLXTranslation => '启用 DeepLX 翻译';
	@override String get deepLXTranslationWillBeDisabled => 'DeepLX翻译将因配置更改而被禁用';
	@override String get translatedResult => '翻译结果';
	@override String get testSuccess => '测试成功';
	@override String get pleaseFillInDeepLXServerAddress => '请填写DeepLX服务器地址';
	@override String get invalidAPIResponseFormat => '无效的API响应格式';
	@override String get translationServiceReturnedError => '翻译服务返回错误或空结果';
	@override String get connectionFailed => '连接失败';
	@override String get translationFailed => '翻译失败';
	@override String get aiTranslationFailed => 'AI翻译失败';
	@override String get deeplxTranslationFailed => 'DeepLX翻译失败';
	@override String get aiTranslationTestFailed => 'AI翻译测试失败';
	@override String get deeplxTranslationTestFailed => 'DeepLX翻译测试失败';
	@override String get streamingTranslationTimeout => '流式翻译超时，强制关闭资源';
	@override String get translationRequestTimeout => '翻译请求超时';
	@override String get streamingTranslationDataTimeout => '流式翻译接收数据超时';
	@override String get dataReceptionTimeout => '接收数据超时';
	@override String get streamDataParseError => '解析流数据时出错';
	@override String get streamingTranslationFailed => '流式翻译失败';
	@override String get fallbackTranslationFailed => '降级到普通翻译也失败';
	@override String get translationSettings => '翻译设置';
	@override String get enableGoogleTranslation => '启用 Google 翻译';
	@override String get thinking => '思考中…';
	@override String get thoughtProcess => '思考过程';
	@override String get modelCompatibility => '模型兼容性';
	@override String get modelCompatibilityDescription => '为推理模型(o1/o3、DeepSeek-R1、QwQ 等)等当代模型适配请求参数';
	@override String get reasoningModel => '推理模型';
	@override String get reasoningModelDescription => '适用于 o1/o3、DeepSeek-R1、QwQ 等：将提示词并入用户消息、不下发 temperature、改用 max_completion_tokens';
	@override String get useMaxCompletionTokens => '使用 max_completion_tokens';
	@override String get useMaxCompletionTokensDescription => '新版 OpenAI 端点已弃用 max_tokens，需改用 max_completion_tokens';
	@override String get sendTemperature => '下发 temperature';
	@override String get sendTemperatureDescription => '对于拒绝 temperature 参数的模型(多数推理模型)请关闭';
	@override String get showReasoningProcess => '显示思考过程';
	@override String get showReasoningProcessDescription => '在翻译弹窗中以可折叠形式展示推理模型的思考过程';
	@override String get provider => '服务商';
	@override String get providerOpenAI => 'OpenAI（及兼容端点）';
	@override String get providerAnthropic => 'Anthropic（Claude）';
	@override String get providerGoogle => 'Google（Gemini）';
	@override String get multiProviderHint => '通过 dartantic_ai SDK 支持 OpenAI（及一切 OpenAI 兼容端点）、Anthropic 与 Google';
	@override String get baseUrlOptionalHelperText => '可选。留空使用该服务商默认端点；OpenAI 兼容端点/中转请填写';
	@override String get defaultEndpoint => '默认端点';
	@override String get providerPreset => '服务商预设';
	@override String get selectProviderPreset => '选择预设';
	@override String get presetCustom => '自定义';
	@override String presetApplied({required Object name}) => '已应用预设：${name}';
	@override late final _TranslationsTranslationPresetNamesZhCn presetNames = _TranslationsTranslationPresetNamesZhCn._(_root);
	@override String get fetchModelList => '获取模型列表';
	@override String get fetchingModels => '获取中…';
	@override String get selectModel => '选择模型';
	@override String get searchModel => '搜索模型';
	@override String get noModelsFound => '未找到模型';
}

// Path: mediaPlayer
class _TranslationsMediaPlayerZhCn extends TranslationsMediaPlayerEn {
	_TranslationsMediaPlayerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get videoPlayerError => '视频播放器错误';
	@override String get videoLoadFailed => '视频加载失败';
	@override String get videoCodecNotSupported => '视频编解码器不支持';
	@override String get networkConnectionIssue => '网络连接问题';
	@override String get insufficientPermission => '权限不足';
	@override String get unsupportedVideoFormat => '不支持的视频格式';
	@override String get retry => '重试';
	@override String get externalPlayer => '外部播放器';
	@override String get detailedErrorInfo => '详细错误信息';
	@override String get format => '格式';
	@override String get suggestion => '建议';
	@override String get androidWebmCompatibilityIssue => 'Android设备对WEBM格式支持有限，建议使用外部播放器或下载支持WEBM的播放器应用';
	@override String get currentDeviceCodecNotSupported => '当前设备不支持此视频格式的编解码器';
	@override String get checkNetworkConnection => '请检查网络连接后重试';
	@override String get appMayLackMediaPermission => '应用可能缺少必要的媒体播放权限';
	@override String get tryOtherVideoPlayer => '请尝试使用其他视频播放器';
	@override String get unrecognizedVideoFormat => '无法识别的视频文件';
	@override String get unrecognizedVideoFormatSuggestion => '可能是链接已失效，或返回的根本不是视频。请重试，或用其他应用打开。';
	@override String get accessDenied => '服务器拒绝了这次访问（403）';
	@override String get accessDeniedSuggestion => '播放链接多半已经过期。点「重试」重新取一次，或用其他应用打开。';
	@override String get mute => '静音';
	@override String get unmute => '取消静音';
	@override String get video => '视频';
	@override String get serverSelector => 'CDN 服务器选择';
	@override String get serverSelectorDescription => '选择延迟最低的服务器以获得最佳播放体验';
	@override String get retestSpeed => '重新测速';
	@override String get waitingForSpeedTest => '等待测速';
	@override String get testingSpeed => '测速中...';
	@override String get testFailed => '测速失败';
	@override String get loadingServerList => '正在加载服务器列表...';
	@override String get noAvailableServers => '暂无可用服务器';
	@override String get refreshServerList => '刷新服务器列表';
	@override String get cannotGetSource => '无法获取当前播放源';
	@override String switchedToServer({required Object serverName}) => '已切换到服务器: ${serverName}';
	@override String serverCount({required Object count}) => '共 ${count} 个服务器';
	@override String statusCode({required Object code}) => '状态码: ${code}';
	@override String get connectionFailed => '连接失败';
	@override String get connectionTimeout => '连接超时';
	@override String get networkError => '网络错误';
	@override String get sslError => 'SSL证书错误';
	@override String get testCompleted => '测速完成';
	@override String get local => '本地';
	@override String get unknown => '未知';
	@override String get localVideoPathEmpty => '本地视频路径为空';
	@override String localVideoFileNotExists({required Object path}) => '本地视频文件不存在: ${path}';
	@override String unableToPlayLocalVideo({required Object error}) => '无法播放本地视频: ${error}';
	@override String unableToPlayNasVideo({required Object error}) => '无法播放 NAS 上的视频：${error}';
	@override String get dropVideoFileHere => '拖放视频文件到此处播放';
	@override String get supportedFormats => '支持格式: MP4, MKV, AVI, MOV, WEBM 等';
	@override String get noSupportedVideoFile => '未找到支持的视频文件';
	@override String get imageLoadFailed => '图片加载失败';
	@override String get unsupportedImageFormat => '不支持的图片格式';
	@override String get tryOtherViewer => '请尝试使用其他查看器';
	@override String get retryingOpenVideoLink => '视频链接打开失败，重试中';
	@override String decoderOpenFailedWithSuggestion({required Object event}) => '无法加载解码器: ${event}，可以通过在播放器设置里切换至软解，并重新进入页面尝试';
	@override String videoLoadErrorWithDetail({required Object event}) => '视频加载错误: ${event}';
	@override String get playbackFailureDiagnosticsHint => '多次播放失败，建议前往 设置 > 诊断与反馈 导出日志反馈';
	@override String get openSettingsAction => '查看';
	@override late final _TranslationsMediaPlayerNoticeZhCn notice = _TranslationsMediaPlayerNoticeZhCn._(_root);
}

// Path: diagnostics
class _TranslationsDiagnosticsZhCn extends TranslationsDiagnosticsEn {
	_TranslationsDiagnosticsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get infoSectionTitle => '诊断信息';
	@override String get appVersionLabel => '应用版本';
	@override String memoryUsage({required Object memMB}) => '内存使用: ${memMB}MB';
	@override String get deviceInfoUnavailable => '无法获取设备信息';
	@override String get secureStorageLabel => '安全存储';
	@override String get secureStorageHealthy => '可用';
	@override String get secureStorageRecovered => '已自愈重置（历史数据已清除）';
	@override String get secureStorageUnavailable => '不可用（登录态使用降级加密保存）';
	@override String get secureStoragePlatformOptOut => '按平台策略使用本地加密（macOS 不使用系统钥匙串）';
	@override String get secureStorageDualWrite => '（双写保护已启用）';
	@override String get schemaHealthLabel => '数据库结构';
	@override String get schemaHealthOk => '正常';
	@override String get schemaHealthRepairedNow => '本次启动被安全网补建（迁移未生效）';
	@override String get schemaHealthRepairedBefore => '曾被安全网补建';
	@override String get logPolicySectionTitle => '日志策略';
	@override String get configServiceUnavailable => '配置服务未初始化，无法调整日志策略';
	@override String get enableLoggingTitle => '启用日志记录';
	@override String get enableLoggingSubtitle => '关闭后将停止新增日志记录';
	@override String get enableLogPersistenceTitle => '启用日志持久化';
	@override String get enableLogPersistenceSubtitle => '关闭后仅保留内存日志，不再写入磁盘';
	@override String get minLogLevelTitle => '最小记录级别';
	@override String get minLogLevelSubtitle => '低于该级别的日志会被过滤';
	@override String get maxFileSizeTitle => '单文件大小上限';
	@override String get maxFileSizeSubtitle => '达到阈值后执行轮转';
	@override String get rotatedFileCountTitle => '主日志轮转文件数';
	@override String get rotatedFileCountSubtitle => '包含当前文件之外的保留份数';
	@override String get hangFileSizeTitle => '卡顿日志大小上限';
	@override String get hangFileSizeSubtitle => '控制 hang_events 文件增长';
	@override String get hangRotatedFileCountTitle => '卡顿日志轮转文件数';
	@override String get hangRotatedFileCountSubtitle => '控制 hang_events 历史保留份数';
	@override String get healthSectionTitle => '日志健康';
	@override String get refreshMetrics => '刷新指标';
	@override String get toolsSectionTitle => '工具';
	@override String get privacyNotice => '日志可能包含账号、请求参数等敏感信息。请勿直接公开附加到 Issue，建议检查后通过邮箱发送。';
	@override String get exportLogsTitle => '导出日志';
	@override String get exportLogsSubtitle => '导出后请先检查隐私，再发送给开发者';
	@override String get viewLogsTitle => '查看日志';
	@override String get viewLogsSubtitle => '实时查看应用运行日志';
	@override String get copySupportEmailTitle => '复制日志邮箱';
	@override String get reportIssueTitle => '反馈问题';
	@override String get reportIssueSubtitle => '在 GitHub 提供复现步骤（请勿附完整日志）';
	@override String get healthSummaryUnavailable => '暂无日志健康数据';
	@override String get healthMetricsUnavailable => '尚未采集到健康指标';
	@override String get healthNoRiskIndicators => '当前未发现风险指标';
	@override late final _TranslationsDiagnosticsHealthAlertZhCn healthAlert = _TranslationsDiagnosticsHealthAlertZhCn._(_root);
	@override late final _TranslationsDiagnosticsToastZhCn toast = _TranslationsDiagnosticsToastZhCn._(_root);
	@override String get shareSubject => 'LoveIwara 诊断日志（含隐私信息，请谨慎分享）';
}

// Path: logViewer
class _TranslationsLogViewerZhCn extends TranslationsLogViewerEn {
	_TranslationsLogViewerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '日志查看器';
	@override String get searchHint => '搜索日志...';
	@override String get emptyState => '暂无日志';
	@override String get copiedToClipboard => '已复制到剪贴板';
}

// Path: crashRecoveryDialog
class _TranslationsCrashRecoveryDialogZhCn extends TranslationsCrashRecoveryDialogEn {
	_TranslationsCrashRecoveryDialogZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '应用异常退出';
	@override String get description => '我们检测到应用上次异常退出。请按提示导出诊断日志并邮件发送给开发者，帮助我们修复问题。';
	@override String previousVersion({required Object version}) => '上次版本: ${version}';
	@override String previousStart({required Object time}) => '上次启动: ${time}';
	@override String lastException({required Object message}) => '最后异常: ${message}';
	@override String get lastHangRecovered => '上次检测到界面卡顿，已自动恢复';
	@override String lastHangStalled({required Object stalledMs}) => '上次检测到界面可能假死，持续约 ${stalledMs}ms';
	@override String get exportGuide => '请前往 设置 > 诊断与反馈 > 导出日志。';
	@override String get privacyHint => '日志可能包含隐私信息，请先检查后再通过邮件发送至：';
	@override String get issueWarning => '请勿将完整日志直接公开附加在 Issue 中';
	@override String get acknowledge => '我知道了';
	@override String get supportEmailCopied => '邮箱已复制';
}

// Path: linkInputDialog
class _TranslationsLinkInputDialogZhCn extends TranslationsLinkInputDialogEn {
	_TranslationsLinkInputDialogZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '输入链接';
	@override String supportedLinksHint({required Object webName}) => '支持智能识别多个${webName}链接，并快速跳转到应用内对应页面(链接与其他文本之间用空格隔开)';
	@override String inputHint({required Object webName}) => '请输入${webName}链接';
	@override String get validatorEmptyLink => '请输入链接';
	@override String validatorNoIwaraLink({required Object webName}) => '未检测到有效的${webName}链接';
	@override String get multipleLinksDetected => '检测到多个链接，请选择一个：';
	@override String notIwaraLink({required Object webName}) => '不是有效的${webName}链接';
	@override String linkParseError({required Object error}) => '链接解析出错: ${error}';
	@override String get unsupportedLinkDialogTitle => '不支持的链接';
	@override String get unsupportedLinkDialogContent => '该链接类型当前应用无法直接打开，需要使用外部浏览器访问。\n\n是否使用浏览器打开此链接？';
	@override String get openInBrowser => '用浏览器打开';
	@override String get confirmOpenBrowserDialogTitle => '确认打开浏览器';
	@override String get confirmOpenBrowserDialogContent => '即将使用外部浏览器打开以下链接：';
	@override String get confirmContinueBrowserOpen => '确定要继续吗？';
	@override String get browserOpenFailed => '无法打开链接';
	@override String get unsupportedLink => '不支持的链接';
	@override String get cancel => '取消';
	@override String get confirm => '用浏览器打开';
}

// Path: log
class _TranslationsLogZhCn extends TranslationsLogEn {
	_TranslationsLogZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get logManagement => '日志管理';
	@override String get enableLogPersistence => '启用日志持久化';
	@override String get enableLogPersistenceDesc => '将日志保存到数据库以便于分析问题';
	@override String get logDatabaseSizeLimit => '日志数据库大小上限';
	@override String logDatabaseSizeLimitDesc({required Object size}) => '当前: ${size}';
	@override String get exportCurrentLogs => '导出当前日志';
	@override String get exportCurrentLogsDesc => '导出当天应用日志以帮助开发者诊断问题';
	@override String get exportHistoryLogs => '导出历史日志';
	@override String get exportHistoryLogsDesc => '导出指定日期范围的日志';
	@override String get exportMergedLogs => '导出合并日志';
	@override String get exportMergedLogsDesc => '导出指定日期范围的合并日志';
	@override String get showLogStats => '显示日志统计信息';
	@override String get logExportSuccess => '日志导出成功';
	@override String logExportFailed({required Object error}) => '日志导出失败: ${error}';
	@override String get showLogStatsDesc => '查看各种类型日志的统计数据';
	@override String logExtractFailed({required Object error}) => '获取日志统计失败: ${error}';
	@override String get clearAllLogs => '清理所有日志';
	@override String get clearAllLogsDesc => '清理所有日志数据';
	@override String get confirmClearAllLogs => '确认清理';
	@override String get confirmClearAllLogsDesc => '确定要清理所有日志数据吗？此操作不可撤销。';
	@override String get clearAllLogsSuccess => '日志清理成功';
	@override String clearAllLogsFailed({required Object error}) => '清理日志失败: ${error}';
	@override String get unableToGetLogSizeInfo => '无法获取日志大小信息';
	@override String get currentLogSize => '当前日志大小:';
	@override String get logCount => '日志数量:';
	@override String get logCountUnit => '条';
	@override String get logSizeLimit => '大小上限:';
	@override String get usageRate => '使用率:';
	@override String get exceedLimit => '超出限制';
	@override String get remaining => '剩余';
	@override String get currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit => '当前日志大小已超出限制，建议立即清理旧日志或增加空间限制';
	@override String get currentLogSizeAlmostExceededPleaseCleanOldLogs => '当前日志大小即将用尽，建议清理旧日志';
	@override String get cleaningOldLogs => '正在自动清理旧日志...';
	@override String get logCleaningCompleted => '日志清理完成';
	@override String get logCleaningProcessMayNotBeCompleted => '日志清理过程可能未完成';
	@override String get cleanExceededLogs => '清理超出限制的日志';
	@override String get noLogsToExport => '没有可导出的日志数据';
	@override String get exportingLogs => '正在导出日志...';
	@override String get noHistoryLogsToExport => '尚无可导出的历史日志，请先使用应用一段时间再尝试';
	@override String get selectLogDate => '选择日志日期';
	@override String get today => '今天';
	@override String get selectMergeRange => '选择合并范围';
	@override String get selectMergeRangeHint => '请选择要合并的日志时间范围';
	@override String selectMergeRangeDays({required Object days}) => '最近 ${days} 天';
	@override String get logStats => '日志统计信息';
	@override String todayLogs({required Object count}) => '今日日志: ${count} 条';
	@override String recent7DaysLogs({required Object count}) => '最近7天: ${count} 条';
	@override String totalLogs({required Object count}) => '总计日志: ${count} 条';
	@override String get setLogDatabaseSizeLimit => '设置日志数据库大小上限';
	@override String currentLogSizeWithSize({required Object size}) => '当前日志大小: ${size}';
	@override String get warning => '警告';
	@override String newSizeLimit({required Object size}) => '新的大小限制: ${size}';
	@override String get confirmToContinue => '确定要继续吗？';
	@override String logSizeLimitSetSuccess({required Object size}) => '日志大小上限已设置为 ${size}';
}

// Path: emoji
class _TranslationsEmojiZhCn extends TranslationsEmojiEn {
	_TranslationsEmojiZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get recentlyUsed => '最近用过';
	@override String insertedCount({required Object count}) => '已插入 ${count} 个';
	@override String get name => '表情';
	@override String get size => '大小';
	@override String get small => '小';
	@override String get medium => '中';
	@override String get large => '大';
	@override String get extraLarge => '超大';
	@override String get copyEmojiLinkSuccess => '表情包链接已复制';
	@override String get preview => '表情包预览';
	@override String get library => '表情包库';
	@override String get noEmojis => '暂无表情包';
	@override String get clickToAddEmojis => '点击右上角按钮添加表情包';
	@override String get addEmojis => '添加表情包';
	@override String get imagePreview => '图片预览';
	@override String get imageLoadFailed => '图片加载失败';
	@override String get loading => '加载中...';
	@override String get delete => '删除';
	@override String get close => '关闭';
	@override String get deleteImage => '删除图片';
	@override String get confirmDeleteImage => '确定要删除这张图片吗？';
	@override String get cancel => '取消';
	@override String get batchDelete => '批量删除';
	@override String confirmBatchDelete({required Object count}) => '确定要删除选中的${count}张图片吗？此操作不可撤销。';
	@override String get deleteSuccess => '成功删除';
	@override String get addImage => '添加图片';
	@override String get addImageByUrl => '通过URL添加';
	@override String get addImageUrl => '添加图片URL';
	@override String get imageUrl => '图片URL';
	@override String get enterImageUrl => '请输入图片URL';
	@override String get add => '添加';
	@override String get batchImport => '批量导入';
	@override String get enterJsonUrlArray => '请输入JSON格式的URL数组:';
	@override String get formatExample => '格式示例:\n["url1", "url2", "url3"]';
	@override String get pasteJsonUrlArray => '请粘贴JSON格式的URL数组';
	@override String get import => '导入';
	@override String importSuccess({required Object count}) => '成功导入${count}张图片';
	@override String get jsonFormatError => 'JSON格式错误，请检查输入';
	@override String get createGroup => '创建表情包分组';
	@override String get groupName => '分组名称';
	@override String get enterGroupName => '请输入分组名称';
	@override String get create => '创建';
	@override String get editGroupName => '编辑分组名称';
	@override String get save => '保存';
	@override String get deleteGroup => '删除分组';
	@override String get confirmDeleteGroup => '确定要删除这个表情包分组吗？分组内的所有图片也会被删除。';
	@override String imageCount({required Object count}) => '${count}张图片';
	@override String get selectEmoji => '选择表情包';
	@override String get noEmojisInGroup => '该分组暂无表情包';
	@override String get goToSettingsToAddEmojis => '前往设置添加表情包';
	@override String get emojiManagement => '表情包管理';
	@override String get manageEmojiGroupsAndImages => '管理表情包分组和图片';
	@override String get uploadLocalImages => '上传本地图片';
	@override String get uploadingImages => '正在上传图片';
	@override String uploadingImagesProgress({required Object count}) => '正在上传 ${count} 张图片，请稍候...';
	@override String get doNotCloseDialog => '请不要关闭此对话框';
	@override String uploadSuccess({required Object count}) => '成功上传 ${count} 张图片';
	@override String uploadFailed({required Object count}) => '失败 ${count} 张';
	@override String get uploadFailedMessage => '图片上传失败，请检查网络连接或文件格式';
	@override String uploadErrorMessage({required Object error}) => '上传过程中发生错误: ${error}';
}

// Path: displaySettings
class _TranslationsDisplaySettingsZhCn extends TranslationsDisplaySettingsEn {
	_TranslationsDisplaySettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '显示设置';
	@override String get layoutSettings => '布局设置';
	@override String get layoutSettingsDesc => '自定义列数和断点配置';
	@override String get gridLayout => '网格布局';
	@override String get navigationOrderSettings => '导航排序设置';
	@override String get customNavigationOrder => '自定义导航顺序';
	@override String get customNavigationOrderDesc => '调整底部导航栏和侧边栏中页面的显示顺序';
	@override String get mediaCardSettings => '媒体卡片';
	@override String get followingMarkTitle => '标记已关注的作者';
	@override String get followingMarkDesc => '关注的人头像右下角带一枚对勾，特别关注是星星；订阅页只显示星星，作者页不标作者本人';
}

// Path: layoutSettings
class _TranslationsLayoutSettingsZhCn extends TranslationsLayoutSettingsEn {
	_TranslationsLayoutSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '布局设置';
	@override String get descriptionTitle => '布局配置说明';
	@override String get descriptionContent => '这里的配置将决定视频、图库列表页面中显示的列数。您可以选择自动模式让系统根据屏幕宽度自动调整，或选择手动模式固定列数。';
	@override String get layoutMode => '布局模式';
	@override String get reset => '重置';
	@override String get autoMode => '自动模式';
	@override String get autoModeDesc => '根据屏幕宽度自动调整';
	@override String get manualMode => '手动模式';
	@override String get manualModeDesc => '使用固定列数';
	@override String get manualSettings => '手动设置';
	@override String get fixedColumns => '固定列数';
	@override String get columns => '列';
	@override String get breakpointConfig => '断点配置';
	@override String get add => '添加';
	@override String get defaultColumns => '默认列数';
	@override String get defaultColumnsDesc => '大屏幕默认显示';
	@override String get previewEffect => '预览效果';
	@override String get screenWidth => '屏幕宽度';
	@override String get addBreakpoint => '添加断点';
	@override String get editBreakpoint => '编辑断点';
	@override String get deleteBreakpoint => '删除断点';
	@override String get screenWidthLabel => '屏幕宽度';
	@override String get screenWidthHint => '600';
	@override String get columnsLabel => '列数';
	@override String get columnsHint => '3';
	@override String get enterWidth => '请输入宽度';
	@override String get enterValidWidth => '请输入有效宽度';
	@override String get widthCannotExceed9999 => '宽度不能超过9999';
	@override String get breakpointAlreadyExists => '断点已存在';
	@override String get enterColumns => '请输入列数';
	@override String get enterValidColumns => '请输入有效列数';
	@override String get columnsCannotExceed12 => '列数不能超过12';
	@override String get breakpointConflict => '断点已存在';
	@override String get confirmResetLayoutSettings => '重置布局设置';
	@override String get confirmResetLayoutSettingsDesc => '确定要重置所有布局设置到默认值吗？\n\n将恢复为：\n• 自动模式\n• 默认断点配置';
	@override String get resetToDefaults => '重置为默认值';
	@override String get confirmDeleteBreakpoint => '删除断点';
	@override String confirmDeleteBreakpointDesc({required Object width}) => '确定要删除 ${width}px 断点吗？';
	@override String get noCustomBreakpoints => '暂无自定义断点，使用默认列数';
	@override String get breakpointRange => '断点区间';
	@override String breakpointRangeDesc({required Object range}) => '${range}px';
	@override String breakpointRangeDescFirst({required Object width}) => '≤${width}px';
	@override String breakpointRangeDescMiddle({required Object start, required Object end}) => '${start}-${end}px';
	@override String get edit => '编辑';
	@override String get delete => '删除';
	@override String get cancel => '取消';
	@override String get save => '保存';
}

// Path: bottomNav
class _TranslationsBottomNavZhCn extends TranslationsBottomNavEn {
	_TranslationsBottomNavZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get video => '视频';
	@override String get gallery => '图库';
	@override String get subscription => '订阅';
	@override String get community => '社区';
	@override String get localMedia => '本机';
}

// Path: navigationOrderSettings
class _TranslationsNavigationOrderSettingsZhCn extends TranslationsNavigationOrderSettingsEn {
	_TranslationsNavigationOrderSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '导航排序设置';
	@override String get customNavigationOrder => '自定义导航顺序';
	@override String get customNavigationOrderDesc => '拖拽调整底部导航栏和侧边栏中各个页面的显示顺序';
	@override String get restartRequired => '需重启应用生效';
	@override String get navigationItemSorting => '导航项排序';
	@override String get done => '完成';
	@override String get edit => '编辑';
	@override String get reset => '重置';
	@override String get previewEffect => '预览效果';
	@override String get bottomNavigationPreview => '底部导航栏预览：';
	@override String get sidebarPreview => '侧边栏预览：';
	@override String get confirmResetNavigationOrder => '确认重置导航顺序';
	@override String get confirmResetNavigationOrderDesc => '确定要将导航顺序重置为默认设置吗？';
	@override String get cancel => '取消';
	@override String get show => '显示';
	@override String get hide => '隐藏';
	@override String get hidden => '已隐藏';
	@override String get hideHint => '点击眼睛图标可显示或隐藏社区和本机文件';
	@override String get videoDescription => '浏览热门视频内容';
	@override String get galleryDescription => '浏览图片和画廊';
	@override String get subscriptionDescription => '查看关注用户的最新内容';
	@override String get forumDescription => '参与社区讨论';
	@override String get newsDescription => '浏览官方新闻、文章和公告广播';
	@override String get communityDescription => '论坛讨论与官方新闻、文章、公告广播';
	@override String get localMediaDescription => '浏览这台设备上的视频和图片';
}

// Path: news
class _TranslationsNewsZhCn extends TranslationsNewsEn {
	_TranslationsNewsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '新闻';
	@override String get newsUpdates => '最新动态';
	@override String get articles => '文章';
	@override String get broadcast => '广播';
	@override String get openInBrowser => '在浏览器中打开';
}

// Path: searchFilter
class _TranslationsSearchFilterZhCn extends TranslationsSearchFilterEn {
	_TranslationsSearchFilterZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get selectField => '选择字段';
	@override String get add => '添加';
	@override String get clear => '清空';
	@override String get clearAll => '清空全部';
	@override String get generatedQuery => '生成的查询';
	@override String get copyToClipboard => '复制到剪贴板';
	@override String get copied => '已复制';
	@override String filterCount({required Object count}) => '${count} 个过滤器';
	@override String get filterSettings => '筛选项设置';
	@override String get field => '字段';
	@override String get operator => '操作符';
	@override String get language => '语言';
	@override String get value => '值';
	@override String get dateRange => '日期范围';
	@override String get numberRange => '数值范围';
	@override String get from => '从';
	@override String get to => '到';
	@override String get date => '日期';
	@override String get number => '数值';
	@override String get boolean => '布尔值';
	@override String get tags => '标签';
	@override String get select => '选择';
	@override String get clickToSelectDate => '点击选择日期';
	@override String get pleaseEnterValidNumber => '请输入有效的数值';
	@override String get pleaseEnterValidDate => '请输入有效的日期格式 (YYYY-MM-DD)';
	@override String get startValueMustBeLessThanEndValue => '起始值必须小于结束值';
	@override String get startDateMustBeBeforeEndDate => '起始日期必须早于结束日期';
	@override String get pleaseFillStartValue => '请填写起始值';
	@override String get pleaseFillEndValue => '请填写结束值';
	@override String get rangeValueFormatError => '范围值格式错误';
	@override String get contains => '包含';
	@override String get equals => '等于';
	@override String get notEquals => '不等于';
	@override String get greaterThan => '>';
	@override String get greaterEqual => '>=';
	@override String get lessThan => '<';
	@override String get lessEqual => '<=';
	@override String get range => '范围';
	@override String get kIn => '包含任意一项';
	@override String get notIn => '不包含任意一项';
	@override String get username => '用户名';
	@override String get nickname => '昵称';
	@override String get registrationDate => '注册日期';
	@override String get description => '描述';
	@override String get title => '标题';
	@override String get body => '内容';
	@override String get author => '作者';
	@override String get publishDate => '发布日期';
	@override String get private => '私密';
	@override String get duration => '时长(秒)';
	@override String get likes => '点赞数';
	@override String get views => '观看数';
	@override String get comments => '评论数';
	@override String get rating => '评级';
	@override String get imageCount => '图片数量';
	@override String get videoCount => '视频数量';
	@override String get createDate => '创建日期';
	@override String get content => '内容';
	@override String get all => '全部的';
	@override String get adult => '成人的';
	@override String get general => '大众的';
	@override String get yes => '是';
	@override String get no => '否';
	@override String get users => '用户';
	@override String get videos => '视频';
	@override String get images => '图片';
	@override String get posts => '帖子';
	@override String get forumThreads => '论坛主题';
	@override String get forumPosts => '论坛帖子';
	@override String get playlists => '播放列表';
	@override late final _TranslationsSearchFilterSortTypesZhCn sortTypes = _TranslationsSearchFilterSortTypesZhCn._(_root);
	@override String get drawerSubtitle => '改动即时生效';
}

// Path: firstTimeSetup
class _TranslationsFirstTimeSetupZhCn extends TranslationsFirstTimeSetupEn {
	_TranslationsFirstTimeSetupZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsFirstTimeSetupWelcomeZhCn welcome = _TranslationsFirstTimeSetupWelcomeZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupBasicZhCn basic = _TranslationsFirstTimeSetupBasicZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupNetworkZhCn network = _TranslationsFirstTimeSetupNetworkZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupThemeZhCn theme = _TranslationsFirstTimeSetupThemeZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupPlayerZhCn player = _TranslationsFirstTimeSetupPlayerZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupSpatialZhCn spatial = _TranslationsFirstTimeSetupSpatialZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupCompletionZhCn completion = _TranslationsFirstTimeSetupCompletionZhCn._(_root);
	@override late final _TranslationsFirstTimeSetupCommonZhCn common = _TranslationsFirstTimeSetupCommonZhCn._(_root);
}

// Path: proxyHelper
class _TranslationsProxyHelperZhCn extends TranslationsProxyHelperEn {
	_TranslationsProxyHelperZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get systemProxyDetected => '检测到系统代理';
	@override String get copied => '已复制';
	@override String get copy => '复制';
}

// Path: tagSelector
class _TranslationsTagSelectorZhCn extends TranslationsTagSelectorEn {
	_TranslationsTagSelectorZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get selectTags => '选择标签';
	@override String get clickToSelectTags => '点击选择标签';
	@override String get addTag => '添加标签';
	@override String get removeTag => '移除标签';
	@override String get deleteTag => '删除标签';
	@override String get usageInstructions => '需先添加标签，然后再从已有的标签中点击选中';
	@override String get usageInstructionsTooltip => '使用说明';
	@override String get addTagTooltip => '添加标签';
	@override String get removeTagTooltip => '删除标签';
	@override String get cancelSelection => '取消选择';
	@override String get selectAll => '全选';
	@override String get cancelSelectAll => '取消全选';
	@override String get delete => '删除';
}

// Path: anime4k
class _TranslationsAnime4kZhCn extends TranslationsAnime4kEn {
	_TranslationsAnime4kZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get realTimeVideoUpscalingAndDenoising => 'Anime4K 实时视频上采样和降噪，提升动画视频质量';
	@override String get settings => 'Anime4K 设置';
	@override String get preset => 'Anime4K 预设';
	@override String get disable => '关闭 Anime4K';
	@override String get disableDescription => '禁用视频增强效果';
	@override String get highQualityPresets => '高质量预设';
	@override String get fastPresets => '快速预设';
	@override String get litePresets => '轻量级预设';
	@override String get moreLitePresets => '更多轻量级预设';
	@override String get customPresets => '自定义预设';
	@override late final _TranslationsAnime4kPresetGroupsZhCn presetGroups = _TranslationsAnime4kPresetGroupsZhCn._(_root);
	@override late final _TranslationsAnime4kPresetDescriptionsZhCn presetDescriptions = _TranslationsAnime4kPresetDescriptionsZhCn._(_root);
	@override late final _TranslationsAnime4kPresetNamesZhCn presetNames = _TranslationsAnime4kPresetNamesZhCn._(_root);
	@override String get performanceTip => '💡 提示：根据设备性能选择合适的预设，低端设备建议选择轻量级预设。';
	@override String get compatibilityTip => '⚠️ 部分移动端 GPU（如麒麟 980 / Mali-G76）无法渲染任何自定义着色器。若开启后出现「有声音但画面全黑」，请在此关闭 Anime4K。';
	@override String get autoDisabledOnRenderFailure => '当前设备 GPU 无法渲染 Anime4K 着色器，已自动关闭。';
}

// Path: siteMode
class _TranslationsSiteModeZhCn extends TranslationsSiteModeEn {
	_TranslationsSiteModeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '站点模式';
	@override String get mainSite => '主站';
	@override String get aiSite => 'AI站';
	@override String drawerSubtitle({required Object currentSite, required Object nextSite}) => '当前 ${currentSite} · 点击切换到 ${nextSite}';
	@override String get dialogTitle => '切换站点模式';
	@override String get dialogDescription => '切换后会刷新整个应用，并重置之前已加载的列表和页面状态。';
	@override String get chooseLinkTargetTitle => '选择链接目标站点';
	@override String get chooseLinkTargetDescription => '此链接未包含域名，请选择要跳往主站还是 AI 站。';
	@override String get chooseLinkTargetHint => '进入后，该页面及其后续详情请求会沿用你选择的站点。';
	@override String get alreadyUsing => '当前已是该站点模式。';
	@override String openInSite({required Object site}) => '打开到 ${site}';
	@override String confirmUsing({required Object site}) => '确认后，后续请求将统一使用 ${site} 模式。';
	@override String switched({required Object site}) => '已切换到 ${site}，应用已刷新。';
}

// Path: savedSearchConfig
class _TranslationsSavedSearchConfigZhCn extends TranslationsSavedSearchConfigEn {
	_TranslationsSavedSearchConfigZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '已保存筛选';
	@override String get empty => '还没有保存的筛选配置';
	@override String get saveTooltip => '保存当前筛选';
	@override String get namePromptTitle => '保存筛选配置';
	@override String get nameLabel => '名称';
	@override String get nameHint => '请输入名称';
	@override String get saveSuccess => '已保存筛选配置';
	@override String get deleteSuccess => '已删除筛选配置';
	@override String get addCurrent => '保存当前筛选';
	@override String get reorderHint => '长按拖动可调整顺序';
	@override String get rename => '重命名';
	@override String get unnamed => '未命名';
	@override String get noConditions => '全部内容（无筛选）';
	@override String tagsCount({required Object count}) => '${count} 个标签';
}

// Path: savedSearch
class _TranslationsSavedSearchZhCn extends TranslationsSavedSearchEn {
	_TranslationsSavedSearchZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '已保存搜索';
	@override String get empty => '还没有保存的搜索';
	@override String get saveTooltip => '保存当前搜索';
	@override String get namePromptTitle => '保存搜索';
	@override String get nameLabel => '名称';
	@override String get nameHint => '请输入名称';
	@override String get saveSuccess => '已保存搜索';
	@override String get deleteSuccess => '已删除搜索';
	@override String get addCurrent => '保存当前搜索';
	@override String get reorderHint => '长按拖动可调整顺序';
	@override String get rename => '重命名';
	@override String get noKeyword => '（无关键词）';
	@override String filtersCount({required Object count}) => '${count} 个筛选';
}

// Path: defaultBlacklistReminder
class _TranslationsDefaultBlacklistReminderZhCn extends TranslationsDefaultBlacklistReminderEn {
	_TranslationsDefaultBlacklistReminderZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '检测到网站默认标签黑名单';
	@override String get content => '你的账号当前仍在使用网站为每个新用户自动设置的默认标签黑名单。是否前往黑名单管理页查看并调整？';
	@override String get goManage => '去管理';
	@override String get dismiss => '暂不处理';
}

// Path: hideSensitiveReminder
class _TranslationsHideSensitiveReminderZhCn extends TranslationsHideSensitiveReminderEn {
	_TranslationsHideSensitiveReminderZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get contentFilter => '内容过滤';
	@override String get desc => '开启后，所有带敏感标签的视频和图片都不会出现在搜索和列表里。这和标签黑名单无关：即使黑名单里没有这些标签，也照样看不到。与 iwara 网站的账号设置同步。';
	@override String get blacklistHint => '只隐藏你自己加进去的标签';
	@override String get turnedOff => '已关闭「隐藏敏感内容」，刷新列表后生效';
	@override String get turnedOn => '已开启「隐藏敏感内容」';
	@override String updateFailed({required Object error}) => '更新「隐藏敏感内容」失败：${error}';
	@override String get reminderTitle => '「隐藏敏感内容」是开着的';
	@override String get reminderContent => '你的 iwara 账号开着「隐藏敏感内容」，它会把所有带敏感标签的视频和图片从搜索和列表里整个藏起来。这和标签黑名单是两回事：就算黑名单里没有这些标签，开着它也照样搜不到、看不到。\n\n只提醒这一次，之后可以在标签黑名单页或个人资料页随时开关。';
	@override String get keepOn => '保持开启';
	@override String get goSettings => '去设置';
	@override String get turnOff => '关闭它';
}

// Path: colorVisionAssist
class _TranslationsColorVisionAssistZhCn extends TranslationsColorVisionAssistEn {
	_TranslationsColorVisionAssistZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '色觉辅助';
	@override String get description => '为色觉障碍用户矫正视频画面色彩，可与 Anime4K 同时开启';
	@override String get galleryDescription => '为色觉障碍用户矫正图库图片色彩（与播放器开关相互独立）';
	@override String get galleryDescriptionSpatial => '为色觉障碍用户矫正图库图片色彩。仅作用于这块面板里的 2D 大图页——空间幕布上的画面由原生渲染，不套这个滤镜';
	@override String get disable => '关闭';
	@override String get disableDescription => '不进行色彩矫正';
	@override String get protanopia => '红色觉辅助';
	@override String get protanopiaDescription => '适用于红色觉异常（难以分辨红色）';
	@override String get deuteranopia => '绿色觉辅助';
	@override String get deuteranopiaDescription => '适用于绿色觉异常（难以分辨绿色）';
	@override String get tritanopia => '蓝色觉辅助';
	@override String get tritanopiaDescription => '适用于蓝色觉异常（难以分辨蓝色与黄色）';
	@override String appliedToast({required Object filterName}) => '已应用${filterName}，画面即时生效';
	@override String get disabledToast => '已关闭色觉辅助滤镜';
}

// Path: externalPlayer
class _TranslationsExternalPlayerZhCn extends TranslationsExternalPlayerEn {
	_TranslationsExternalPlayerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '用其他应用打开';
	@override String get description => '把当前视频交给本机的其它播放器，例如 VR 头显上的 Skybox、Pigasus，手机上的 MX Player、VLC';
	@override String get openWithOtherApp => '选择其他应用打开';
	@override String get openWithOtherAppDescription => '弹出系统选择器，挑一个播放器接手';
	@override String get openWithSystemPlayer => '用系统默认播放器打开';
	@override String get openWithSystemPlayerDescription => '交给系统关联的默认视频程序';
	@override String get copyLink => '复制视频链接';
	@override String get copyLinkDescription => '给只能粘贴链接的播放器用，例如 Skybox、DeoVR';
	@override String get linkCopied => '视频链接已复制';
	@override String get sourceLocal => '本地文件';
	@override String get sourceOnline => '在线直链';
	@override String sourceOnlineWithQuality({required Object quality}) => '在线直链 · ${quality}';
	@override String get onlineLinkExpiryHint => '在线直链有时效，外部播放器可能播到一半失效；先下载再转交最稳';
	@override String get vrPlayerHint => 'VR 播放器没出现在选择器里的话，用「复制视频链接」再到播放器内粘贴打开';
	@override String get noHandler => '没有找到能打开视频的应用';
	@override String handoffFailed({required Object message}) => '转交失败：${message}';
	@override String get handoffFailedUnknown => '转交失败';
	@override String get sourceUnavailable => '拿不到当前视频的地址，请稍后重试';
	@override String get localFileMissing => '本地文件不存在，可能已被删除';
	@override String get handedOff => '已交给外部播放器';
	@override String get desktopSectionTitle => '外部播放器';
	@override String get managePlayers => '管理外部播放器';
	@override String get managePlayersDescWindows => 'HereSphere、DeoVR、Whirligig 这类 PCVR 播放器不是系统默认关联程序，指定它们的 .exe 之后，就能从播放器里把当前视频直接转交过去';
	@override String get managePlayersDescMac => '指定 IINA、VLC、mpv 这类播放器的应用程序，之后就能从播放器里把当前视频直接转交过去';
	@override String get managePlayersDescLinux => '指定 mpv、VLC、Celluloid 这类播放器的可执行文件，之后就能从播放器里把当前视频直接转交过去';
	@override String get pickExecutableHintWindows => '选播放器安装目录里的 .exe 主程序，例如 HereSphere.exe、vlc.exe。桌面快捷方式（.lnk）不行';
	@override String get pickExecutableHintMac => '在「应用程序」里选播放器的 .app，例如 IINA.app；里面真正的可执行文件会自动定位';
	@override String get pickExecutableHintLinux => '选播放器的可执行文件，例如 /usr/bin/mpv；用 which mpv 就能查到它在哪儿';
	@override String emptyStateGuide({required Object examples}) => '配好之后，播放页的「用其他应用打开」里会直接多出对应的条目。常见的有：${examples}';
	@override String get detectNothingFoundGuide => '没探测到已安装的播放器。装在自定义目录、或者是免安装的绿色版都探不到，用「添加播放器」手动指定即可';
	@override String get detectNothingNew => '没有发现新的播放器，装了的都已经在列表里了';
	@override String get detectFailed => '探测失败，可以改用「添加播放器」手动指定';
	@override String get advancedOptions => '高级选项';
	@override String get playerNameHint => '留空就用文件名';
	@override String get executablePathRequired => '请先选择播放器的可执行文件';
	@override String playerCount({required Object count}) => '已配置 ${count} 个';
	@override String get noPlayerConfigured => '还没有配置任何外部播放器';
	@override String get autoDetect => '自动探测';
	@override String get detecting => '探测中…';
	@override String detectFound({required Object count}) => '探测到 ${count} 个播放器';
	@override String get detectNothingFound => '没有探测到新的播放器，可以手动添加';
	@override String get autoDetectedTag => '自动探测';
	@override String get addPlayer => '添加播放器';
	@override String get editPlayer => '编辑播放器';
	@override String get playerName => '名称';
	@override String get executablePath => '可执行文件';
	@override String get browse => '浏览';
	@override String get argumentTemplate => '启动参数';
	@override String get argumentTemplateHint => '用 {input} 代表视频路径或链接；留空就是把它当唯一参数传给播放器';
	@override String get nameAndPathRequired => '名称和可执行文件都不能为空';
	@override String get testLaunch => '测试启动';
	@override String get testLaunched => '播放器已启动';
	@override String get testFailed => '启动失败，请检查可执行文件路径';
	@override String get executableMissing => '可执行文件不存在';
	@override String openWithNamed({required Object name}) => '用 ${name} 打开';
	@override String get managePlayersEntry => '管理外部播放器…';
}

// Path: watchLater
class _TranslationsWatchLaterZhCn extends TranslationsWatchLaterEn {
	_TranslationsWatchLaterZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '稍后再看';
	@override String get addToWatchLater => '稍后再看';
	@override String get removeFromWatchLater => '移出稍后再看';
	@override String get addedToWatchLater => '已添加至稍后再看';
	@override String get alreadyInWatchLater => '已经在稍后再看里了';
	@override String get removedFromWatchLater => '已移出稍后再看';
	@override String removedCount({required Object count}) => '已移出 ${count} 条';
	@override String get viewWatchLaterList => '查看列表';
	@override String get addFailed => '加入稍后再看失败';
	@override String get invalidItem => '已失效';
	@override String get clearWatched => '清除已看完';
	@override String watchedCleared({required Object count}) => '已清除 ${count} 条看完的内容';
	@override String get noWatchedToClear => '没有已看完的内容';
	@override String get emptyVideo => '还没有加入稍后再看的视频';
	@override String get emptyGallery => '还没有加入稍后再看的图库';
	@override String get filterAll => '全部';
	@override String get filterUnwatched => '未看完';
	@override String get sortRecentlyAdded => '最近添加';
	@override String get sortEarliestAdded => '最早添加';
	@override String get watched => '已看完';
	@override String get playlistLoadFailed => '播放列表加载失败';
	@override String get noPlaylists => '还没有播放列表';
	@override String get undo => '撤销';
	@override String get clearWatchedConfirm => '要清除这个分类下所有已看完的内容吗？此操作不可撤销。';
	@override String get emptyUnwatchedVideo => '没有未看完的视频';
	@override String get emptyUnwatchedGallery => '没有未看完的图库';
	@override String get queueLoadFailed => '加载失败，点击重试';
}

// Path: mediaMenu
class _TranslationsMediaMenuZhCn extends TranslationsMediaMenuEn {
	_TranslationsMediaMenuZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get like => '点赞';
	@override String get unlike => '取消点赞';
	@override String get viewAuthor => '查看作者主页';
	@override String inFolders({required Object count}) => '${count} 个收藏夹';
	@override String inPlaylists({required Object count}) => '${count} 个播放列表';
	@override String get downloaded => '已下载';
}

// Path: mediaPreview
class _TranslationsMediaPreviewZhCn extends TranslationsMediaPreviewEn {
	_TranslationsMediaPreviewZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get preview => '预览';
	@override String get openDetail => '打开';
	@override String get moreActions => '更多操作';
	@override String get previousImage => '上一张';
	@override String get nextImage => '下一张';
}

// Path: playbackQueue
class _TranslationsPlaybackQueueZhCn extends TranslationsPlaybackQueueEn {
	_TranslationsPlaybackQueueZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String galleryImageCount({required Object count}) => '${count} 张';
	@override String get upNext => '接着看';
	@override String get sourceTab => '来源';
	@override String get emptyQueue => '这个池里没有可播的视频';
	@override String get emptyGalleryQueue => '这个池里没有可看的图库';
	@override String get nowPlaying => '正在播放';
	@override String get myPlaylists => '我的播放列表';
	@override String get authorPlaylists => '作者的播放列表';
	@override String get openQueue => '接着看';
	@override String get continueInQueue => '在当前视频池内续播';
	@override String get continueInQueueSubtitle => '一条播完自动播池里的下一条；开启后「播放结束重播」不再生效';
	@override String get repeatDisabledByQueue => '已开启「池内续播」，重播不再生效';
	@override String get playNext => '下一个';
	@override String get queueEnded => '已经是这个池里的最后一条了';
	@override String get playNextHint => '点击播放下一条，长按打开「接着看」';
	@override String get authorVideos => '作者的视频';
	@override String get authorGalleries => '作者的图库';
	@override String get favoriteFolders => '收藏夹';
	@override String get localFiles => '本机文件';
	@override String get currentFolder => '当前文件所在文件夹';
	@override String get playThisFolder => '查看本目录下的视频池';
	@override String get browseThisFolder => '查看本目录下的图库池';
	@override String get downloads => '已下载';
	@override String get otherPlaylists => '他人的播放列表';
	@override String get nothingHere => '暂无内容';
}

// Path: vrFormat
class _TranslationsVrFormatZhCn extends TranslationsVrFormatEn {
	_TranslationsVrFormatZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get playInSpace => '在空间播放器中播放';
	@override String get handingOff => '正在交给空间…';
	@override String get title => '播放模式';
	@override String get spatialSectionTitle => '空间播放';
	@override String get spatialSectionDesc => '头显上的视频不画在这块面板里，而是交给空间播放器呈现在幕布上。';
	@override String get spatialPanelEntry => '空间控制面板';
	@override String get spatialPanelEntryDesc => '幕布的远近、大小、曲率、背景环境，以及倍速、循环、面板自动隐藏，都在空间控制面板里调。';
	@override String get spatialGuideEntry => '头显操作指引';
	@override String get spatialGuideEntryDesc => '手柄按键、抓取挪动幕布、摇杆快进与翻页';
	@override String get spatialFlatOmitted => '触屏手势、画质增强与音视频参数只对 2D 播放器生效；空间播放器用的是另一套引擎，因此不在这里列出。';
	@override String get spatialGallerySectionTitle => '空间画廊';
	@override String get spatialGalleryPanelDesc => '幻灯片间隔、短片单条循环、幕布曲率都在空间控制面板里调。';
	@override String get autoEnterGallery => '点开图库图片自动进入空间画廊';
	@override String get autoEnterGalleryDesc => '在 Quest 上，点一张图就把整本图库放到空间里的幕布上浏览：缩略图胶片、幻灯片、摇杆翻页，而不是在这块面板里开大图页。';
	@override String get panelSettings => '面板与背景';
	@override String get panelSettingsDesc => '这块应用面板放多远，背后透出多少真实房间';
	@override String get panelDistance => '面板距离';
	@override String panelDistanceValue({required Object meters}) => '${meters} 米';
	@override String get panelResetPlacement => '重置位置';
	@override String get panelResetBackground => '恢复默认';
	@override String get panelBackground => '背景不透明度';
	@override String get panelBackgroundHint => '0%：纯黑环境，只剩画面 · 100%：环境光下的真实房间';
	@override String get panelUnavailable => '面板此刻不在场，稍后再试';
	@override String get desc => '选择这个视频的画面按什么几何来放。网站不提供这个信息，自动识别只给一个默认档，最终以你的选择为准。';
	@override String get sectionFlat => '平面';
	@override String get sectionStereo => '平面立体';
	@override String get sectionPanorama => 'VR 全景';
	@override String get flat => '普通视频';
	@override String get flatDesc => '不做任何处理，按原样播放';
	@override String get flatSideBySide => '左右 3D';
	@override String get flatSideBySideDesc => '一帧里左右各一只眼，只显示左眼并还原比例';
	@override String get flatTopBottom => '上下 3D';
	@override String get flatTopBottomDesc => '一帧里上下各一只眼，只显示上半幅并还原比例';
	@override String get vr180SideBySide => 'VR180 左右';
	@override String get vr180SideBySideDesc => '半球全景 + 左右双眼，最常见的 VR 片源';
	@override String get vr180Mono => 'VR180 单目';
	@override String get vr180MonoDesc => '半球全景，整帧只有一只眼';
	@override String get vr360Mono => 'VR360 单目';
	@override String get vr360MonoDesc => '环绕一圈的全景，整帧只有一只眼';
	@override String get vr360TopBottom => 'VR360 上下';
	@override String get vr360TopBottomDesc => '环绕一圈的全景 + 上下双眼';
	@override String get resetView => '重置视角';
	@override String get resetViewDesc => '把环视方向和视野角复位到正前方';
	@override String get resetToAuto => '恢复自动识别';
	@override String get resetToAutoDesc => '忘掉这个视频的手动选择，交回给自动判断';
	@override String get manualBadge => '已手动指定';
	@override String get panoramaHint => '拖动画面即可环视，捏合改变视野';
	@override String get gyroControl => '重力感应控制视角';
	@override String get gyroControlDesc => 'VR 全景播放时转动手机即可环视，拖动画面仍可微调';
	@override String get gyroPromptTitle => '开启重力感应？';
	@override String get gyroPromptBody => '是否开启重力感应，获得更好的 VR 模拟体验？此功能可以在设置中关闭。';
	@override String get gyroPromptEnable => '开启';
	@override String get gyroPromptDecline => '不用了';
	@override String get panoramaGestureNotice => '环视时画面区的拖动用于转头，快进请用进度条';
	@override String get shaderUnsupported => '本机不支持实时环视，已退回单眼显示';
	@override String get handoffTooltip => '换个方式播放';
	@override String get suggestedBadge => '建议';
	@override String suggestedEntryDesc({required Object format}) => '可能是 ${format}，点这里切过去';
	@override String suggestionTitle({required Object format}) => '这可能是 VR 视频（${format}）';
	@override String get suggestionTitleShort => '这可能是 VR 视频';
	@override String get suggestionAction => '以 VR 播放';
	@override String get suggestionDismiss => '不再提示';
}

// Path: localMedia
class _TranslationsLocalMediaZhCn extends TranslationsLocalMediaEn {
	_TranslationsLocalMediaZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override late final _TranslationsLocalMediaBrowseZhCn browse = _TranslationsLocalMediaBrowseZhCn._(_root);
	@override String get tabFolders => '文件目录';
	@override String get tabFavoriteVideos => '精选视频';
	@override String get tabAllVideos => '所有视频';
	@override String get tabAllImages => '所有图片';
	@override String get tabDownloadedVideos => '下载完成视频';
	@override String get tabDownloadedGalleries => '下载完成图库';
	@override String get title => '本机文件';
	@override String get sourceOnline => 'Iwara 线上';
	@override String get manageSources => '管理来源';
	@override String get moveToCategory => '移到分类';
	@override String get manageCategories => '管理分类';
	@override String get suggestedFolders => '检测到含视频的文件夹';
	@override String get sortRecentlyAdded => '最近添加';
	@override String get sortRecentlyPlayed => '最近播放';
	@override String get sortName => '名称';
	@override String get sortDuration => '时长';
	@override String get sortSize => '大小';
	@override String get sortFolder => '文件夹';
	@override String get sortRecentlyModified => '最近修改';
	@override String get sortCount => '数量';
	@override String folderCardItemCount({required Object count}) => '${count} 张';
	@override String get downloadsSource => '已下载';
	@override String get builtInSourceHint => '「已下载」由下载模块自动维护';
	@override String get filterByCategory => '按分类筛选';
	@override String get longPressToCategorize => '长按可移到分类';
	@override String get uncategorized => '未分类';
	@override String get setCategoryFailed => '设置分类失败';
	@override String get categoryUpdated => '已更新分类';
	@override String get addFolder => '添加文件夹';
	@override String get addDeviceVideos => '扫描设备视频';
	@override String get mediaStoreSourceName => '设备视频';
	@override String get scanQueued => '排队等待扫描';
	@override String get itemInfo => '文件信息';
	@override String get revealInFolder => '在文件夹中显示';
	@override String get rescanAll => '全部重新扫描';
	@override String rescanAllStarted({required Object count}) => '开始重新扫描 ${count} 个来源';
	@override String get searchLibrary => '搜索';
	@override String get searchIncludeSubfolders => '含子文件夹';
	@override String get searchThisFolderOnly => '仅此文件夹';
	@override String searchResultCount({required Object count}) => '找到 ${count} 项';
	@override String get savedServers => '已保存的 NAS';
	@override String get newServer => '连接新的 NAS';
	@override late final _TranslationsLocalMediaItemInfoLabelsZhCn itemInfoLabels = _TranslationsLocalMediaItemInfoLabelsZhCn._(_root);
	@override String get addSource => '添加来源';
	@override String get addSourceKinds => '文件夹 · NAS';
	@override String get openSettings => '去设置开启';
	@override String removeSourceLoses({required Object items}) => '下面这些会一起清掉，重新添加也找不回来：${items}';
	@override String loseProgress({required Object count}) => '${count} 条观看进度';
	@override String loseFavorites({required Object count}) => '${count} 个精选';
	@override String losePinned({required Object count}) => '${count} 个常用目录';
	@override String loseHidden({required Object count}) => '${count} 个隐藏设置';
	@override String loseCovers({required Object count}) => '${count} 张手选封面';
	@override String get renameSource => '重命名';
	@override String get renameSourceTitle => '重命名来源';
	@override String get renameSourceLabel => '名称';
	@override String get renamed => '已重命名';
	@override String get nasAggregateHint => 'NAS 上的内容只收录打开过的文件夹。没打开过的文件夹，里面的视频和图片不会出现在这里。';
	@override String rescanDone({required Object name}) => '「${name}」已更新';
	@override String get unknownSourceHint => '这个来源需要更新版本的应用才能使用';
	@override late final _TranslationsLocalMediaMissingZhCn missing = _TranslationsLocalMediaMissingZhCn._(_root);
	@override late final _TranslationsLocalMediaWebdavZhCn webdav = _TranslationsLocalMediaWebdavZhCn._(_root);
	@override String get mediaStoreUnavailable => '设备媒体索引仅在 Android 上可用';
	@override String get mediaStorePermissionDenied => '未授予视频访问权限';
	@override String get mediaStorePermissionNeeded => '需要授权才能读取设备视频';
	@override String get mediaStoreGrantAction => '授权';
	@override String get rescan => '重新扫描';
	@override String scanning({required Object count}) => '扫描中… 已发现 ${count} 个';
	@override String scanFailed({required Object reason}) => '扫描失败：${reason}';
	@override String scanTruncated({required Object count}) => '这个文件夹太大了，只收了前 ${count} 个文件。';
	@override String sourceOverlaps({required Object name}) => '已被文件夹「${name}」覆盖';
	@override String addedAsPinnedFolder({required Object name, required Object source}) => '「${name}」在「${source}」里面，已加到常用目录';
	@override String alreadyPinnedFolder({required Object name}) => '「${name}」已经在常用目录里了';
	@override String sourceAlreadyAdded({required Object name}) => '已经添加过「${name}」';
	@override String sourceContainsExisting({required Object name}) => '里面已经有添加过的文件夹「${name}」，暂时不能再添加它的上层文件夹';
	@override String get addSourceFailed => '添加文件夹失败';
	@override String get fileMissing => '这个文件已经不在磁盘上了';
	@override String get permissionDenied => '未授予文件访问权限，添加文件夹前需要先开启';
	@override String get noVideosFound => '这个文件夹里没有视频';
	@override String get emptyTitle => '添加文件夹或连接 NAS，看你已有的视频';
	@override String get emptyPrivacyNote => '只在本机读取，不上传任何东西。';
	@override String removeSourceTitle({required Object name}) => '移除「${name}」？';
	@override String get removeSourceBody => '文件本身一个不动，只是把它从本地库里移出去。';
	@override String get remove => '移除';
	@override String get removeFolder => '移除来源';
	@override String get removeFolderSelectTitle => '选择要移除的来源';
	@override String get longPressToRemove => '长按可移除这个文件夹';
	@override String get clearProgress => '清除本机观看记录';
	@override String clearProgressCount({required Object count}) => '共 ${count} 条';
	@override String get clearProgressEmpty => '还没有任何本机观看记录';
	@override String get clearProgressTitle => '清除本机观看记录？';
	@override String get clearProgressBody => '只删观看进度和「已看完」标记，磁盘上的文件和已添加的文件夹一个不动。';
	@override String clearProgressDone({required Object count}) => '已清除 ${count} 条本机观看记录';
	@override String get clearAction => '清除';
	@override String get iosManualRescanNotice => 'iOS 不会自动发现新文件，添加或删除文件后需要手动重新扫描。';
}

// Path: historyPage
class _TranslationsHistoryPageZhCn extends TranslationsHistoryPageEn {
	_TranslationsHistoryPageZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get removeFromHistory => '从历史中删除';
	@override String get removed => '已从历史中删除';
	@override String watchedTo({required Object time}) => '看到 ${time}';
	@override String get finished => '已看完';
	@override String clearTabTitle({required Object tab}) => '清空「${tab}」';
	@override String clearTabConfirm({required Object tab}) => '将删除「${tab}」中的全部历史记录，以及对应视频的观看进度。此操作无法撤销。';
	@override String get rangeByLastViewed => '按最后浏览时间筛选';
}

// Path: ai
class _TranslationsAiZhCn extends TranslationsAiEn {
	_TranslationsAiZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => 'AI';
	@override String get providers => '供应商';
	@override String get providersHint => '添加一个或多个 AI 供应商，再为每项功能指定用哪一个。';
	@override String get addProvider => '添加供应商';
	@override String get noProviders => '还没有供应商。添加一个之后，翻译、搜索和小尾巴才能用上 AI。';
	@override String get pickPreset => '选择供应商';
	@override String get providerNameLabel => '名称';
	@override String get apiKey => 'API 密钥';
	@override String get baseUrl => '端点地址';
	@override String get model => '模型';
	@override String get modelPick => '选择模型';
	@override String get modelEmpty => '没拉到模型列表，直接填模型名也可以';
	@override String get advanced => '高级';
	@override String get reasoning => '推理模型';
	@override String get streaming => '流式输出';
	@override String get structuredOutput => '结构化输出';
	@override String get structuredOutputHint => 'AI 搜索要用它。不少中转端点并不支持，搜索老是失败就关掉。';
	@override String get temperature => '温度';
	@override String get maxTokens => '输出上限（token）';
	@override String get maxTokensAuto => '自动（模型上限）';
	@override String get test => '测试';
	@override String get testOk => '连接正常';
	@override String get deleteProvider => '删除供应商';
	@override String get usedBy => '正在用于';
	@override String get taskBindings => '功能分配';
	@override String get taskBindingsHint => '每项功能可以指定不同的供应商。';
	@override String get taskTranslate => '翻译';
	@override String get taskSearch => 'AI 搜索';
	@override String get taskSignature => '小尾巴';
	@override String get taskAuto => '自动';
	@override String get usage => '用量';
	@override String get usageCalls => '调用';
	@override String get usageTokens => 'token';
	@override String get usageFailures => '失败';
	@override String get usageReset => '清空统计';
	@override String get usageEmpty => '还没有调用记录';
	@override String get openSettings => '前往 AI 设置';
	@override String get notConfigured => '未配置';
	@override String get searchTitle => 'AI 搜索';
	@override String get searchHint => '用一句话描述你想找什么，AI 会替你填好搜索词和筛选条件。';
	@override String get searchPlaceholder => '例如：播放量过万的最新 MMD';
	@override String get searchApply => '用这些条件搜索';
	@override String get searchEmpty => '没能从这句话里解析出搜索条件，换个说法试试';
	@override String get searchFilters => '筛选条件';
	@override String searchSwitchSegment({required Object segment}) => '切换到「${segment}」';
	@override String get searchGenerating => '正在理解…';
	@override String get searchRetrying => '上一次失败了，正在重试…';
	@override String searchRetryReason({required Object reason}) => '失败原因：${reason}';
	@override String get searchStageWaiting => '已发出请求，等待回应…';
	@override String get searchStageThinkingNext => '正在继续思考…';
	@override String get searchStageReasoning => '正在推理…';
	@override String get searchStageTool => '正在试搜…';
	@override String searchStageDrafting({required Object chars}) => '正在写答案 · 已 ${chars} 字';
	@override String get searchStageParsing => '正在整理结果…';
	@override String get searchThinking => '思考过程';
	@override String get searchKeywordNeedsQuotes => '这个关键词没加引号，iwara 会把它拆碎了松散匹配——按这个排序，第一页多半与它无关。给它加上英文双引号，或者改成按相关度排序。';
	@override String searchToolProbing({required Object query}) => '试搜 ${query}';
	@override String searchToolFound({required Object count, required Object titles}) => '约 ${count} 条 · ${titles}';
	@override String searchToolFailed({required Object reason}) => '试搜失败：${reason}';
	@override String searchToolFilterCount({required Object count}) => '${count} 个筛选';
	@override String searchToolExpanded({required Object tags}) => '按 ${tags} 补搜';
	@override String searchToolLookupTags({required Object terms}) => '查标签 ${terms}';
	@override String get searchToolTagMissing => '词库里没有';
	@override String searchToolFindUser({required Object name}) => '查作者 ${name}';
	@override String searchToolUsersFound({required Object count, required Object users}) => '${count} 位 · ${users}';
	@override String get searchPlanTitle => '搜索方案';
	@override String searchPlanEstimate({required Object count}) => '约 ${count} 条';
	@override String searchToolCount({required Object count}) => '查了 ${count} 次';
	@override String get searchWillExpandTags => '会自动按标签补搜';
	@override String get searchTraceReasoning => '推理';
	@override String searchFiltersDropped({required Object count}) => '已移除 ${count} 条本板块没有的筛选。';
	@override String get revealKey => '显示';
	@override String get hideKey => '隐藏';
	@override String get connection => '连接';
	@override String get providerEnabled => '启用';
	@override String get providerEnabledHint => '关掉之后配置还在，只是不再用这一家。';
	@override String providerModelCount({required Object count}) => '${count} 个模型';
	@override String get noModels => '没有模型';
	@override String get noModelsHint => '还没有模型。从服务端拉一张列表，或者直接填模型名。';
	@override String get missingApiKey => '缺少密钥';
	@override String get providerGone => '这家供应商已经不在了。';
	@override String get deleteProviderConfirm => '删除这家供应商？它下面的模型和功能分配会一起没有。';
	@override String get getApiKey => '去拿一个密钥';
	@override String get providerDocs => '文档';
	@override String get models => '模型';
	@override String get fetchModels => '从服务端拉取';
	@override String get fetchModelsHint => '从这个端点真有的模型里挑，不用猜名字。';
	@override String get addModel => '手填模型名';
	@override String get deleteModel => '移除模型';
	@override String get modelUnknown => '目录里没有这条，能力未知';
	@override String get serverDefaultModel => '服务端默认模型';
	@override String get resetToDefault => '重置为默认';
	@override String contextWindow({required Object tokens}) => '上下文 ${tokens}';
	@override String get capFunctionCall => '函数调用';
	@override String get capReasoning => '推理';
	@override String get capStructuredOutput => 'JSON 输出';
	@override String get capVision => '看图';
	@override String get capFileInput => '读文件';
	@override String get triOn => '开';
	@override String get triOff => '关';
	@override String get triAutoOn => '自动（开）';
	@override String get triAutoOff => '自动（关）';
	@override String get triAutoUnknown => '自动（未知）';
	@override String endpointPreview({required Object url}) => '实际会请求 ${url}';
	@override String get endpointTrailingSlash => '结尾这个斜杠会让路径里多出一个 //。';
	@override String get endpointMissingVersion => '没有版本段——多数 OpenAI 兼容端点要带 /v1。';
	@override String get modelOverrideHint => '下面每一项都可以不填。不动它就跟着模型自己的能力和内置目录走。';
	@override String followCatalog({required Object value}) => '跟随目录：${value}';
	@override String get userOverride => '你改过了';
	@override String get sendTemperature => '下发 temperature';
	@override String get sendTemperatureHint => '有的端点收到这个参数会直接拒绝请求。';
	@override String maxTokensFromCatalog({required Object tokens}) => '目录里写的是 ${tokens}';
	@override String get contextWindowLabel => '上下文长度';
	@override String get contextWindowUnknown => '目录里没记，按模型文档填';
	@override String get maxTokensHint => '留空＝跟随目录。填 0 ＝ 根本不发这个参数，由服务端用该模型自己的上限。';
	@override String catalogVersion({required Object version}) => '供应商目录 ${version}';
	@override String get catalogMissing => '供应商目录还没就绪。';
	@override String get searchModel => '搜索模型';
	@override String get searchProvider => '搜索供应商';
	@override String get customProvider => '自定义（OpenAI 兼容端点）';
	@override String get customProviderHint => '列表里没有的中转或自建网关走这条。';
	@override String get wizardNext => '下一步';
	@override String get wizardApiKeyTitle => '填密钥';
	@override String get wizardModelsTitle => '选模型';
	@override String get wizardVerifyTitle => '验证';
	@override String get wizardModelsHint => '这些是端点自己报上来的，挑你想用的。';
	@override String get wizardModelsFallbackHint => '没拉到列表，这些是这一家常见的模型。';
	@override String get wizardNoModels => '拿不到列表。跳过这一步，回头手填模型名也行——模型名留空同样能用，服务端会挑它的默认模型。';
	@override String get wizardVerifyHint => '真发一次请求。列表里有的模型不一定能用，而这家端点认不认 JSON schema，也只有发一次才知道。';
	@override String get wizardCheckChat => '发一条测试消息';
	@override String get wizardCheckSchema => '探测 JSON 输出支持';
	@override String get wizardCheckSchemaWarn => '这家端点会忽略 JSON schema。AI 搜索仍然能用（走提示词契约那条路），只是慢一点。';
	@override String get unsavedBadge => '有未保存的修改';
	@override String get unsavedTitle => '未保存的修改';
	@override String get unsavedBody => '这一页有改动还没保存，现在离开就会丢掉。';
	@override String get saveAndLeave => '保存并离开';
	@override String get discardChanges => '放弃修改';
	@override String get savedToast => '已保存';
}

// Path: followSearch
class _TranslationsFollowSearchZhCn extends TranslationsFollowSearchEn {
	_TranslationsFollowSearchZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get scopeLoaded => '已加载';
	@override String get scopeAll => '整个列表';
	@override String get hint => '搜索昵称或 @用户名';
	@override String get loaded => '已加载数据';
	@override String get all => '全量搜索';
	@override String loadedCount({required Object count, required Object total}) => '已加载 ${count} / ${total}';
	@override String get noLoadedMatches => '已加载数据中没有匹配结果，可尝试全量搜索。';
	@override String get noAllMatches => '完整列表中没有匹配结果。';
	@override String get noLocalMatches => '没有匹配的特别关注。';
	@override String get probing => '正在探测接口支持的最大分页大小…';
	@override String complete({required Object count, required Object size, required Object rounds}) => '全量数据已就绪：${count} 位用户 · 每页 ${size} 条 · 共 ${rounds} 轮请求';
	@override String get incomplete => '全量数据尚未加载完整，仍可搜索已加载结果。';
	@override String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 位用户 · 每页 ${size} 条 · 请求 ${done} / 约 ${rounds} 轮 · 预计还需 ${time}';
	@override String get longWait => '列表较大时可能需要等待很久。预估已增加等待余量，并会根据实际请求速度更新。';
	@override String get failed => '加载未完成，可搜索已加载结果或重试。';
	@override String get cancelled => '已取消加载，已获取的数据会保留。';
	@override String seconds({required Object value}) => '${value} 秒';
	@override String minutes({required Object value}) => '${value} 分钟';
	@override String get continueSearch => '继续加载';
}

// Path: pagedSearch
class _TranslationsPagedSearchZhCn extends TranslationsPagedSearchEn {
	_TranslationsPagedSearchZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get mediaHint => '搜索标题或作者';
	@override String get authorWorksHint => '搜索该作者的作品';
	@override String get nameHint => '搜索名称';
	@override String get noMatches => '没有匹配的结果。';
	@override String get scopeLoaded => '已加载';
	@override String get scopeAll => '整个列表';
	@override String get all => '全量搜索';
	@override String loadedCount({required Object count, required Object total}) => '已加载 ${count} / ${total}';
	@override String get noLoadedMatches => '已加载数据中没有匹配结果，可尝试全量搜索。';
	@override String get noAllMatches => '完整列表中没有匹配结果。';
	@override String get probing => '正在探测接口支持的最大分页大小…';
	@override String complete({required Object count, required Object size, required Object rounds}) => '全量数据已就绪：${count} 项 · 每页 ${size} 条 · 共 ${rounds} 轮请求';
	@override String get incomplete => '全量数据尚未加载完整，仍可搜索已加载结果。';
	@override String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 项 · 每页 ${size} 条 · 请求 ${done} / 约 ${rounds} 轮 · 预计还需 ${time}';
	@override String get longWait => '列表较大时可能需要等待很久。预估已增加等待余量，并会根据实际请求速度更新。';
	@override String get failed => '加载未完成，可搜索已加载结果或重试。';
	@override String get cancelled => '已取消加载，已获取的数据会保留。';
	@override String seconds({required Object value}) => '${value} 秒';
	@override String minutes({required Object value}) => '${value} 分钟';
	@override String get continueSearch => '继续加载';
}

// Path: poll
class _TranslationsPollZhCn extends TranslationsPollEn {
	_TranslationsPollZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '投票';
	@override String get chooseThenVote => '选一个选项，再点「投票」';
	@override String get vote => '投票';
	@override String get voteIrreversible => '投出后不能修改';
	@override String get youVoted => '你已投票';
	@override String totalVotes({required Object count}) => '共 ${count} 票';
	@override String get loginToVote => '登录后投票';
	@override String get notFound => '这个投票已被删除';
	@override String get loadFailed => '投票加载失败';
	@override String get alreadyVoted => '你已经投过这个投票了';
	@override String get voteFailed => '投票没有提交成功';
	@override String get copyLink => '复制投票链接';
	@override String get translateFailed => '投票翻译失败';
}

// Path: frameInterp
class _TranslationsFrameInterpZhCn extends TranslationsFrameInterpEn {
	_TranslationsFrameInterpZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '补帧任务';
	@override String get action => '补帧（生成 2 倍帧率版本）';
	@override String get playInterpolated => '播放补帧版本';
	@override String get playOriginal => '播放原视频';
	@override String get deleteInterpolated => '同时删除补帧版本';
	@override String get deleteInterpolatedDesc => '补帧后的视频文件和它的任务记录一起删除';
	@override String get deleteInterpolatedOnly => '删除补帧版本';
	@override String get deleteInterpolatedOnlyTitle => '删除补帧版本？';
	@override String get deleteInterpolatedOnlyBody => '只删除补帧后的视频文件和它的任务记录，原视频保留不动。之后还可以重新补帧。';
	@override String get interpolatedDeleted => '已删除补帧版本';
	@override String get deleteInterpolatedFailed => '补帧版本没有删掉，文件可能正被占用或没有权限';
	@override String get viewTasks => '查看补帧任务';
	@override String get badge => '补帧';
	@override String fpsBadge({required Object fps}) => '${fps}帧';
	@override String specLine({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} 帧/秒';
	@override String runningDetail({required Object percent, required Object speed}) => '${percent}% · ${speed} 帧/秒';
	@override String get preparing => '准备中…';
	@override String get outputMissing => '补帧文件已不存在';
	@override String get empty => '还没有补帧任务';
	@override String get emptyHint => '在「本机文件」或「下载列表」里对视频选择「补帧」。';
	@override String get clearFinished => '清除已结束的记录';
	@override late final _TranslationsFrameInterpStatusZhCn status = _TranslationsFrameInterpStatusZhCn._(_root);
	@override late final _TranslationsFrameInterpActionsZhCn actions = _TranslationsFrameInterpActionsZhCn._(_root);
	@override late final _TranslationsFrameInterpConfirmZhCn confirm = _TranslationsFrameInterpConfirmZhCn._(_root);
	@override late final _TranslationsFrameInterpToastZhCn toast = _TranslationsFrameInterpToastZhCn._(_root);
	@override late final _TranslationsFrameInterpRejectZhCn reject = _TranslationsFrameInterpRejectZhCn._(_root);
	@override late final _TranslationsFrameInterpErrorZhCn error = _TranslationsFrameInterpErrorZhCn._(_root);
	@override late final _TranslationsFrameInterpNotificationZhCn notification = _TranslationsFrameInterpNotificationZhCn._(_root);
	@override late final _TranslationsFrameInterpComponentZhCn component = _TranslationsFrameInterpComponentZhCn._(_root);
	@override late final _TranslationsFrameInterpRemoteZhCn remote = _TranslationsFrameInterpRemoteZhCn._(_root);
}

// Path: tagsPromo
class _TranslationsTagsPromoZhCn extends TranslationsTagsPromoEn {
	_TranslationsTagsPromoZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get line => '标签太少？管理标签麻烦？推荐作者试试我们的网页插件';
	@override String get title => '让作者更方便地打标签';
	@override String get tagline => '给创作者的 Iwara 网页端增强 · 电脑浏览器使用';
	@override String get intro => '把它推荐给作者，作者给作品挑标签、整理标签都会省事很多。';
	@override String get fTags => '多语言标签选择';
	@override String get fPublish => '分步发布';
	@override String get fDrafts => '草稿与模板';
	@override String get fWall => '作品管理墙';
	@override String get open => '查看插件';
}

// Path: userRole
class _TranslationsUserRoleZhCn extends TranslationsUserRoleEn {
	_TranslationsUserRoleZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get user => '普通用户';
	@override String get current => '当前身份';
	@override String get limitedCan => '可以发评论、论坛帖和回复，也能上传作品';
	@override String get limitedReview => '发出的内容要先经版主审核：几分钟到几天不等';
	@override String get limitedPromote => '升级看的是评论和论坛回复：通过审核的够多后自动升为普通用户，不是靠上传视频或图库';
	@override String get limitedBanned => '曾被封禁的账号会降到这里，且不会自动升级';
	@override String get restrictedBasic => '只能使用网站最基础的功能';
	@override String get restrictedNoInteract => '不能与其他用户有任何互动';
	@override String get restrictedWho => '用于被封禁的账号或特殊情况';
	@override String get admin => '管理员';
	@override String get adminDesc => '可以使用网站的全部功能。';
	@override String get officer => '管理官';
	@override String get officerDesc => '可以管理网站页面和规则等后台功能，并拥有最高级别的处理权限。';
	@override String get moderator => '版主';
	@override String get moderatorDesc => '负责基础的社区管理：封禁用户、编辑或删除用户发布的内容。';
	@override String get janitor => '社区助理';
	@override String get janitorDesc => '可以访问一般人看不到的页面（如私密视频、管理面板），并能发出警告；同时享有高级会员的全部权益。';
	@override String get limited => '受限用户';
	@override String get restricted => '限制用户';
}

// Path: donate
class _TranslationsDonateZhCn extends TranslationsDonateEn {
	_TranslationsDonateZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get button => '打赏';
	@override String title({required Object name}) => '支持 ${name}';
	@override String get lead => 'Iwara 上的打赏用站内货币 Wura 完成，需要到网页端操作。';
	@override String get step1Title => '准备 Wura';
	@override String get step1 => '在 Iwara 商店购买 Wura 兑换券，兑换码会发到邮箱';
	@override String get step2Title => '兑换到钱包';
	@override String get step2 => '在网页端兑换兑换码，余额会出现在你的钱包里';
	@override String get step3Title => '在主页上打赏';
	@override String step3({required Object name}) => '打开 ${name} 的主页，点「捐」，填好数量和留言即可';
	@override String get whatIsWura => '什么是 Wura？';
	@override String get loadFailed => '说明没加载出来，可以先去网页端看看';
	@override String get openWeb => '去网页端打赏';
	@override String whyOnlySome({required Object program}) => '为什么有的作者有这个按钮，有的没有？只有加入了 Iwara「${program}」的作者才能收打赏，所以按钮只出现在他们的视频、图库和主页上。';
	@override String get programName => '创作者计划';
}

// Path: tagPicker
class _TranslationsTagPickerZhCn extends TranslationsTagPickerEn {
	_TranslationsTagPickerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '标签';
	@override String get searchHint => '搜索标签';
	@override String get clearSearch => '清空搜索';
	@override String get translatedShort => '译';
	@override String get originalShort => '原';
	@override String get showTranslated => '显示译名';
	@override String get showOriginal => '显示原名';
	@override String get browseAll => '浏览全部标签';
	@override String get browseByGroup => '按分组浏览';
	@override String get back => '返回';
	@override String get close => '关闭';
	@override String get recommended => '推荐';
	@override String get allGroups => '全部分组';
	@override String get searchTitle => '搜索';
	@override String get noMatch => '没有匹配的标签';
	@override String get unknownTag => '未收录';
	@override String get exclude => '排除';
	@override String get toInclude => '改为包含';
	@override String get toExclude => '改为排除';
	@override String get select => '选中';
	@override String get deselect => '取消选中';
	@override String removeTag({required Object name}) => '移除 ${name}';
	@override String get modeAll => '全部';
	@override String get modeAny => '任一';
	@override String get modeLabel => '多个标签的匹配方式';
	@override String get clear => '清空';
	@override String get cancel => '取消';
	@override String get apply => '应用';
	@override String get done => '完成';
	@override String selectedCount({required Object n}) => '已选 ${n} 个';
	@override String limitUsed({required Object used, required Object limit}) => '已用 ${used} / ${limit}';
	@override String limitReached({required Object limit}) => '最多 ${limit} 个';
	@override String get alreadyListed => '已在名单里';
	@override String sameAs({required Object name}) => '同 ${name}';
	@override String get otherBlock => '其他';
	@override String drillInto({required Object name, required Object n}) => '${name} 下的 ${n} 个标签';
	@override String get toc => '本页目录';
	@override String get needCategory => '选一个分类';
	@override late final _TranslationsTagPickerHomeZhCn home = _TranslationsTagPickerHomeZhCn._(_root);
	@override late final _TranslationsTagPickerWorkZhCn work = _TranslationsTagPickerWorkZhCn._(_root);
	@override late final _TranslationsTagPickerDisplayZhCn display = _TranslationsTagPickerDisplayZhCn._(_root);
	@override late final _TranslationsTagPickerManageZhCn manage = _TranslationsTagPickerManageZhCn._(_root);
	@override Map<String, String> get groups => {
		'work': '作品',
		'character': '角色',
		'music': '音乐',
		'genre': '题材',
		'appearance': '外观',
		'outfit': '服装',
		'adult': '成人',
		'creator': '作者',
		'format': '规格',
		'category': '分类',
		'other': '其他',
	};
	@override Map<String, String> get subs => {
		'work_game': '游戏',
		'work_anime_manga': '动漫',
		'work_vtuber': 'VTuber',
		'work_vocal_synth': '虚拟歌手',
		'work_film_tv': '影视',
		'work_other': '其他',
		'character_game': '游戏',
		'character_anime_manga': '动漫',
		'character_vtuber': 'VTuber',
		'character_vocal_synth': '虚拟歌手',
		'character_film_tv': '影视',
		'character_original': '原创',
		'character_other': '其他',
		'music_song': '歌曲',
		'music_artist': '歌手 · 组合',
		'appearance_hair_eyes': '发色 · 瞳色',
		'appearance_body': '身材',
		'appearance_species': '种族 · 兽耳',
		'appearance_other': '其他',
		'outfit_swimwear': '泳装',
		'outfit_underwear': '内衣',
		'outfit_uniform': '制服',
		'outfit_traditional': '传统服饰',
		'outfit_costume': '角色服',
		'outfit_accessory': '配饰',
		'outfit_exposure': '着装状态',
		'outfit_other': '其他',
		'act_sex': '性爱',
		'act_oral': '口',
		'act_anal': '后庭',
		'act_masturbation': '自慰',
		'act_toy': '道具',
		'act_group': '多人',
		'act_position': '体位',
		'act_other': '其他行为',
		'fetish_relationship': '关系',
		'fetish_domination': '支配',
		'fetish_body': '身体',
		'fetish_fluid': '体液',
		'fetish_monster': '异种',
		'fetish_other': '其他癖好',
		'genre_dance': '舞蹈',
		'genre_story': '剧情',
		'genre_music_video': 'MV · 翻跳',
		'genre_animation': '画风 · 动画',
		'genre_parody': '恶搞',
		'genre_setting': '场景 · 节日',
		'genre_other': '其他',
		'format_quality': '画质',
		'format_orientation': '画幅',
		'format_camera': '镜头 · 视角',
		'format_vr': 'VR',
		'format_tool': '工具',
		'format_other': '其他',
	};
}

// Path: common.pagination
class _TranslationsCommonPaginationZhCn extends TranslationsCommonPaginationEn {
	_TranslationsCommonPaginationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String totalItems({required Object num}) => '共 ${num} 项';
	@override String get jumpToPage => '跳转到指定页面';
	@override String pleaseEnterPageNumber({required Object max}) => '请输入页码 (1-${max})';
	@override String get pageNumber => '页码';
	@override String get jump => '跳转';
	@override String invalidPageNumber({required Object max}) => '请输入有效页码 (1-${max})';
	@override String get invalidInput => '请输入有效页码';
	@override String get waterfall => '瀑布流';
	@override String get pagination => '分页';
}

// Path: errors.network
class _TranslationsErrorsNetworkZhCn extends TranslationsErrorsNetworkEn {
	_TranslationsErrorsNetworkZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get basicPrefix => '网络错误 - ';
	@override String get failedToConnectToServer => '连接服务器失败';
	@override String get serverNotAvailable => '服务器不可用';
	@override String get requestTimeout => '请求超时';
	@override String get unexpectedError => '意外错误';
	@override String get invalidResponse => '无效响应';
	@override String get invalidRequest => '无效请求';
	@override String get invalidUrl => '无效URL';
	@override String get invalidMethod => '无效方法';
	@override String get invalidHeader => '无效头';
	@override String get invalidBody => '无效体';
	@override String get invalidStatusCode => '无效状态码';
	@override String get serverError => '服务器错误';
	@override String get requestCanceled => '请求已取消';
	@override String get invalidPort => '无效端口';
	@override String get proxyPortError => '代理端口设置异常';
	@override String get connectionRefused => '连接被拒绝';
	@override String get networkUnreachable => '网络不可达';
	@override String get noRouteToHost => '无法找到主机';
	@override String get connectionFailed => '连接失败';
	@override String get sslConnectionFailed => 'SSL连接失败，请检查网络设置';
}

// Path: settings.proxyEditor
class _TranslationsSettingsProxyEditorZhCn extends TranslationsSettingsProxyEditorEn {
	_TranslationsSettingsProxyEditorZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get description => '填写代理软件或服务器提供的地址和 HTTP 端口。';
	@override String get hostLabel => '服务器地址';
	@override String get portLabel => '端口';
	@override String get fieldsHelp => '地址填写 IP 或域名，端口使用代理软件的 HTTP 或混合端口。粘贴完整地址会自动拆分，请勿填写订阅链接。';
	@override String get hostRequired => '请填写服务器地址。';
	@override String get invalidHost => '请填写 IP 或域名，例如 127.0.0.1 或 proxy.example.com。';
	@override String get portRequired => '请填写端口。';
	@override String get invalidPort => '端口应为 1–65535 之间的数字。';
	@override String useSystemProxy({required Object address}) => '使用 ${address}';
	@override String get saved => '已保存';
	@override String get testConnection => '测试连接';
	@override String get testing => '测试中…';
	@override String get testSuccess => '此代理可以访问 Google。测试不会启用代理。';
	@override String get testFailure => '无法通过此代理访问 Google。请确认代理软件正在运行，并检查地址和 HTTP 端口。';
	@override String get enabled => '重启后使用已保存的代理。';
	@override String get disabled => '使用当前网络连接。';
}

// Path: settings.keybinding
class _TranslationsSettingsKeybindingZhCn extends TranslationsSettingsKeybindingEn {
	_TranslationsSettingsKeybindingZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '键盘快捷键';
	@override String get entryLabel => '键盘快捷键';
	@override String get entryDesc => '自定义应用的键盘快捷键（主要用于桌面端）';
	@override String get desktopHint => '快捷键主要在桌面端键盘上生效，移动端通常使用手势控制。';
	@override String get resetAll => '全部恢复默认';
	@override String get resetAllConfirm => '确定要将所有快捷键恢复为默认设置吗？';
	@override String get resetToDefault => '恢复默认';
	@override String get resetScope => '恢复此区域默认';
	@override String get notSet => '未设置';
	@override String get addShortcut => '添加快捷键';
	@override String get removeShortcut => '移除此快捷键';
	@override String get pressNewShortcut => '请按下新的快捷键…';
	@override String get recordingCancelHint => '按 Esc 取消';
	@override String get mouseHint => '也可绑定鼠标侧键（后退 / 前进）或中键';
	@override String get mouseNotSupportedInScope => '此区域不处理鼠标按键，请改用键盘';
	@override String get capabilityKeyboardOnly => '本区域只接受键盘按键';
	@override String get capabilityKeyboardAndMouse => '本区域接受键盘按键，以及鼠标中键 / 侧键';
	@override String get capabilityKeyboardAndMouseMobile => '本区域接受键盘按键，以及鼠标中键 / 前进键（后退键已被系统用作返回，无法绑定）';
	@override String get rejectMultipleButtons => '请一次只按一个鼠标键';
	@override String get rejectPlatformBack => '该按键已被系统用作「返回」，绑定后会返回两次';
	@override String get detectedLabel => '检测到';
	@override String get reservedKey => '该按键为系统保留，无法绑定';
	@override String reservedForGlobalBack({required Object action}) => '该按键是「${action}」的快捷键，本区域保留给它，否则在这里就退不出去了';
	@override String get conflictTitle => '快捷键冲突';
	@override String conflictMessage({required Object action}) => '该组合已绑定到「${action}」，继续将解除其原有绑定。';
	@override String get conflictContinue => '仍然绑定';
	@override String get shadowWarningTitle => '全局快捷键重叠';
	@override String shadowWarningMessage({required Object action}) => '该组合已全局绑定到「${action}」。在此绑定会在本区域内覆盖该动作。';
	@override String globalShadowedMessage({required Object scope, required Object action}) => '该组合已在「${scope}」中绑定到「${action}」，进入该区域后此全局快捷键会被其覆盖。';
	@override String get searchHint => '搜索快捷键…';
	@override String get scopeGlobal => '全局';
	@override String get scopeGallery => '图库';
	@override String get scopeVideo => '视频';
	@override String get categoryNavigation => '导航';
	@override String get categoryZoom => '缩放';
	@override String get categoryPlayback => '播放控制';
	@override String get categorySeek => '进度';
	@override String get categoryVolume => '音量';
	@override String get categoryDisplay => '显示';
	@override String get actionGlobalBack => '返回';
	@override String get actionGalleryNext => '下一张';
	@override String get actionGalleryPrevious => '上一张';
	@override String get actionGalleryZoomIn => '放大';
	@override String get actionGalleryZoomOut => '缩小';
	@override String get actionGalleryResetZoom => '重置缩放';
	@override String get actionGalleryPlayPause => '播放 / 暂停';
	@override String get actionGallerySeekBackward => '快退';
	@override String get actionGallerySeekForward => '快进';
	@override String get actionGalleryToggleMute => '静音切换';
	@override String get actionPlayPause => '播放 / 暂停';
	@override String get actionSpeedUp => '加快倍速';
	@override String get actionSpeedDown => '减慢倍速';
	@override String get actionSeekForward => '快进';
	@override String get actionSeekBackward => '快退';
	@override String get actionVolumeUp => '增大音量';
	@override String get actionVolumeDown => '减小音量';
	@override String get actionToggleMute => '静音切换';
	@override String get actionToggleFullscreen => '全屏切换';
	@override String get seekLongPressHint => '长按快进 / 快退键可触发长按倍速模式';
	@override String get zoomSectionTitle => '画面缩放（固定）';
	@override String get zoomFixedNote => '以下快捷键为固定，无法修改';
	@override String get zoomScaleLabel => '缩放画面';
	@override String get zoomScaleHint => 'Ctrl + 滚轮';
	@override String get zoomRotateLabel => '旋转画面';
	@override String get zoomRotateHint => 'Shift + 滚轮';
	@override String get zoomPinchGesture => '双指捏合';
	@override String get zoomTwoFingerRotateGesture => '双指旋转';
}

// Path: settings.forumSettings
class _TranslationsSettingsForumSettingsZhCn extends TranslationsSettingsForumSettingsEn {
	_TranslationsSettingsForumSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get name => '论坛';
	@override String get configureYourForumSettings => '配置您的论坛设置';
}

// Path: settings.gallerySettings
class _TranslationsSettingsGallerySettingsZhCn extends TranslationsSettingsGallerySettingsEn {
	_TranslationsSettingsGallerySettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get gallerySettingsTitle => '图库设置';
	@override String get gallerySettingsSubtitle => '配置图库查看器偏好';
	@override String get defaultViewerQuality => '默认清晰度';
	@override String get defaultViewerQualityDesc => '打开图库查看器时默认显示哪一种清晰度。';
}

// Path: settings.blockSettings
class _TranslationsSettingsBlockSettingsZhCn extends TranslationsSettingsBlockSettingsEn {
	_TranslationsSettingsBlockSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '内容屏蔽';
	@override String get subtitle => '当视频或图库的标题命中关键词或正则、带有被屏蔽的标签，或来自被屏蔽的用户时，自动隐藏。所有匹配都在本地完成，不会上传。';
	@override String get blocked => '已屏蔽';
	@override String get reveal => '显示';
	@override String get reblock => '重新屏蔽';
	@override String get why => '为何被屏蔽';
	@override String get manageRules => '管理屏蔽规则';
	@override String reasonKeyword({required Object value}) => '标题包含「${value}」';
	@override String reasonRegex({required Object value}) => '标题匹配正则「${value}」';
	@override String get reasonUser => '来自已屏蔽的用户';
	@override String reasonTag({required Object value}) => '带有标签「${value}」';
	@override String get addRule => '添加规则';
	@override String get editRule => '编辑规则';
	@override String get deleteRule => '删除规则';
	@override String get ruleType => '规则类型';
	@override String get keyword => '关键词';
	@override String get regex => '正则';
	@override String get userId => '用户';
	@override String get tag => '标签';
	@override String get value => '要匹配的内容';
	@override String get caseSensitive => '区分大小写';
	@override String get regexHint => '例如 预告|花絮';
	@override String get valueRequired => '请输入要匹配的内容';
	@override String get invalidRegex => '正则表达式格式有误';
	@override String get noRules => '还没有规则，点右下角的 + 添加';
	@override String get blockUser => '屏蔽';
	@override String get unblockUser => '取消屏蔽';
	@override String blockUserConfirm({required Object name}) => '确定屏蔽「${name}」吗？TA 的视频和图库会在列表和搜索中被隐藏。';
	@override String get userBlocked => '已屏蔽该用户';
	@override String get userUnblocked => '已取消屏蔽';
	@override String get selectTags => '选择标签';
	@override String get tagRequired => '请至少选择一个标签';
	@override String get blockTag => '本地屏蔽此标签';
	@override String get unblockTag => '取消屏蔽此标签';
	@override String get tagBlocked => '已屏蔽该标签';
	@override String get tagUnblocked => '已取消屏蔽该标签';
	@override String get exportRules => '导出';
	@override String get importRules => '导入';
	@override String get importExport => '导入 / 导出';
	@override String get exportSuccess => '规则已导出';
	@override String get exportFailed => '导出失败';
	@override String importSuccess({required Object count}) => '已导入 ${count} 条规则';
	@override String get importFailed => '导入失败';
	@override String get regexHelp => '正则帮助';
	@override String get regexHelpTitle => '正则表达式参考';
	@override String get regexHelpIntro => '正则能比关键词更灵活地匹配标题。下面是几个常见写法：';
	@override String get regexHelpTapHint => '点击示例即可直接填入。';
	@override String get regexEx1Pattern => '预告|花絮|彩蛋';
	@override String get regexEx1Desc => '用「|」匹配其中任意一个词（表示「或」）';
	@override String get regexEx2Pattern => '^【.*】';
	@override String get regexEx2Desc => '匹配以【…】开头的标题';
	@override String get regexEx3Pattern => '合集\$';
	@override String get regexEx3Desc => '匹配以「合集」结尾的标题';
	@override String get regexEx4Pattern => '第.话';
	@override String get regexEx4Desc => '「.」代表任意一个字，可匹配「第1话」「第X话」';
	@override String get regexEx5Pattern => '\\d{4}';
	@override String get regexEx5Desc => '「\\d」是数字，{4} 表示连续 4 位，可匹配年份等';
	@override String get regexEx1Sample => '新作预告抢先看';
	@override String get regexEx2Sample => '【合集】夏日特辑';
	@override String get regexEx3Sample => '夏日泳装合集';
	@override String get regexEx4Sample => '番外 第3话 上线';
	@override String get regexEx5Sample => '2024 年度精选';
	@override String get regexHelpSampleLabel => '示例标题';
	@override String get regexHelpMatchedTag => '会被屏蔽';
	@override String get regexHelpNoMatch => '未命中';
	@override String get regexEx6Pattern => '[完未]结';
	@override String get regexEx6Desc => '「[完未]」表示「完」或「未」其中一个字，可匹配 完结 / 未结';
	@override String get regexEx6Sample => '番剧 完结 合集';
	@override String get regexEx7Pattern => '(预告|宣传)片';
	@override String get regexEx7Desc => '小括号 () 把多个词归为一组，可匹配 预告片 或 宣传片';
	@override String get regexEx7Sample => '首部宣传片公开';
	@override String get regexEx8Pattern => '预告(片)?';
	@override String get regexEx8Desc => '(片)? 表示「片」可有可无，可匹配 预告 或 预告片';
	@override String get regexEx8Sample => '新作预告 上线';
	@override String get regexEx9Pattern => '哈+';
	@override String get regexEx9Desc => '「+」表示前一个字一个或多个，可匹配 哈、哈哈、哈哈哈';
	@override String get regexEx9Sample => '搞笑 哈哈哈 合集';
	@override String get regexEx10Pattern => '预告.*版';
	@override String get regexEx10Desc => '「.*」匹配中间任意内容，可匹配「预告…版」';
	@override String get regexEx10Sample => '预告 完整版 公开';
}

// Path: settings.chatSettings
class _TranslationsSettingsChatSettingsZhCn extends TranslationsSettingsChatSettingsEn {
	_TranslationsSettingsChatSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get name => '聊天';
	@override String get configureYourChatSettings => '配置您的聊天设置';
}

// Path: settings.downloadSettings
class _TranslationsSettingsDownloadSettingsZhCn extends TranslationsSettingsDownloadSettingsEn {
	_TranslationsSettingsDownloadSettingsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get downloadSettings => '下载设置';
	@override String get enableDownloadNotifications => '下载通知';
	@override String get enableDownloadNotificationsDescription => '单个下载完成或失败时弹出系统通知';
	@override String get notificationPermissionDenied => '通知权限被拒绝。应用内通知仍可用；如需系统通知请在系统设置中开启。';
	@override String get storagePermissionStatus => '存储权限状态';
	@override String get accessPublicDirectoryNeedStoragePermission => '访问公共目录需要存储权限';
	@override String get checkingPermissionStatus => '检查权限状态...';
	@override String get storagePermissionGranted => '已授权存储权限';
	@override String get storagePermissionNotGranted => '需要存储权限';
	@override String get storagePermissionGrantSuccess => '存储权限授权成功';
	@override String get storagePermissionGrantFailedButSomeFeaturesMayBeLimited => '存储权限授权失败，部分功能可能受限';
	@override String get storagePermissionRationale => '为了把文件下载到你选择的位置，应用需要存储权限。\n\nAndroid 11 及以上需要授予「所有文件访问权限」才能写入公共目录；不授予的话，文件会保存到应用专用目录。';
	@override String get storagePermissionRationaleLegacy => '为了把文件下载到你选择的位置，应用需要存储权限。\n\n不授予的话，文件会保存到应用专用目录。';
	@override String get grantStoragePermission => '授权存储权限';
	@override String get customDownloadPath => '自定义下载位置';
	@override String get customDownloadPathDescription => '启用后可以为下载的文件选择自定义保存位置';
	@override String get customDownloadPathTip => '💡 提示：选择公共目录（如下载文件夹）需要授予存储权限，建议优先使用推荐路径';
	@override String get androidWarning => 'Android提示：避免选择公共目录（如下载文件夹），建议使用应用专用目录以确保访问权限。';
	@override String get publicDirectoryPermissionTip => '⚠️ 注意：您选择的是公共目录，需要存储权限才能正常下载文件';
	@override String get permissionRequiredForPublicDirectory => '选择公共目录需要存储权限';
	@override String get currentDownloadPath => '当前下载路径';
	@override String get actualDownloadPath => '实际下载路径';
	@override String get defaultAppDirectory => '应用默认目录';
	@override String get permissionGranted => '已授权';
	@override String get permissionRequired => '需要权限';
	@override String get enableCustomDownloadPath => '启用自定义下载路径';
	@override String get disableCustomDownloadPath => '关闭时使用应用默认路径';
	@override String get customDownloadPathLabel => '自定义下载路径';
	@override String get selectDownloadFolder => '选择下载文件夹';
	@override String get recommendedPath => '推荐路径';
	@override String get selectFolder => '选择文件夹';
	@override String get filenameTemplate => '文件命名模板';
	@override String get filenameTemplateDescription => '自定义下载文件的命名规则，支持变量替换';
	@override String get videoFilenameTemplate => '视频文件命名模板';
	@override String get galleryFolderTemplate => '图库文件夹命名模板';
	@override String get imageFilenameTemplate => '单张图片命名模板';
	@override String get resetToDefault => '重置为默认值';
	@override String get supportedVariables => '支持的变量';
	@override String get supportedVariablesDescription => '在文件命名模板中可以使用以下变量：';
	@override String get copyVariable => '复制变量';
	@override String get variableCopied => '变量已复制';
	@override String get warningPublicDirectory => '警告：选择的是公共目录，可能无法访问。建议选择应用专用目录。';
	@override String get downloadPathUpdated => '下载路径已更新';
	@override String get selectPathFailed => '选择路径失败';
	@override String get pickerAlreadyActive => '目录选择器已在运行';
	@override String get unsupportedStorageVolume => '不支持的存储位置，请选择设备存储或 SD 卡中的目录';
	@override String get recommendedPathSet => '已设置为推荐路径';
	@override String get setRecommendedPathFailed => '设置推荐路径失败';
	@override String get templateResetToDefault => '已重置为默认模板';
	@override String get functionalTest => '功能测试';
	@override String get testInProgress => '测试中...';
	@override String get runTest => '运行测试';
	@override String get testDownloadPathAndPermissions => '测试下载路径和权限配置是否正常工作';
	@override String get testResults => '测试结果';
	@override String get testCompleted => '测试完成';
	@override String get testMultisegmentDomain => '值域校验（多段 / 超段 / 逃逸形状）';
	@override String get testMultisegmentPaths => '多段结构渲染（issue';
	@override String get testPassed => '项通过';
	@override String get testFailed => '测试失败';
	@override String get testStoragePermissionCheck => '存储权限检查';
	@override String get testStoragePermissionGranted => '已获得存储权限';
	@override String get testStoragePermissionMissing => '缺少存储权限，部分功能可能受限';
	@override String get testPermissionCheckFailed => '权限检查失败';
	@override String get testDownloadPathValidation => '下载路径验证';
	@override String get testPathValidationFailed => '路径验证失败';
	@override String get testFilenameTemplateValidation => '文件命名模板验证';
	@override String get testAllTemplatesValid => '所有模板都有效';
	@override String get testSomeTemplatesInvalid => '部分模板包含无效字符';
	@override String get testTemplateValidationFailed => '模板验证失败';
	@override String get testDirectoryOperationTest => '目录操作测试';
	@override String get testDirectoryOperationNormal => '目录创建和文件写入正常';
	@override String get testDirectoryOperationFailed => '目录操作失败';
	@override String get testVideoTemplate => '视频模板';
	@override String get testGalleryTemplate => '图库模板';
	@override String get testImageTemplate => '图片模板';
	@override String get testValid => '有效';
	@override String get testInvalid => '无效';
	@override String get testSuccess => '成功';
	@override String get testCorrect => '正确';
	@override String get testError => '错误';
	@override String get testPath => '测试路径';
	@override String get testBasePath => '基础路径';
	@override String get testDirectoryCreation => '目录创建';
	@override String get testFileWriting => '文件写入';
	@override String get testFileContent => '文件内容';
	@override String get checkingPathStatus => '检查路径状态...';
	@override String get unableToGetPathStatus => '无法获取路径状态';
	@override String get actualPathDifferentFromSelected => '注意：实际使用路径与选择路径不同';
	@override String get grantPermission => '授权权限';
	@override String get fixIssue => '修复问题';
	@override String get issueFixed => '问题已修复';
	@override String get fixFailed => '修复失败，请手动处理';
	@override String get lackStoragePermission => '缺少存储权限';
	@override String get cannotAccessPublicDirectory => '无法访问公共目录，需要"所有文件访问权限"';
	@override String get cannotCreateDirectory => '无法创建目录';
	@override String get directoryNotWritable => '目录不可写';
	@override String get insufficientSpace => '可用空间不足';
	@override String get pathValid => '路径有效';
	@override String get validationFailed => '验证失败';
	@override String get usingDefaultAppDirectory => '使用默认应用目录';
	@override String get appPrivateDirectory => '应用专用目录';
	@override String get appPrivateDirectoryDesc => '安全可靠，无需额外权限';
	@override String get downloadDirectory => '下载目录';
	@override String get downloadDirectoryDesc => '系统默认下载位置，便于管理';
	@override String get moviesDirectory => '影片目录';
	@override String get moviesDirectoryDesc => '系统影片目录，媒体应用可识别';
	@override String get documentsDirectory => '文档目录';
	@override String get documentsDirectoryDesc => 'iOS应用文档目录';
	@override String get requiresStoragePermission => '需要存储权限才能访问';
	@override String get recommendedPaths => '推荐路径';
	@override String get externalAppPrivateDirectory => '外部应用专用目录';
	@override String get externalAppPrivateDirectoryDesc => '外部存储的应用专用目录，用户可访问，空间较大';
	@override String get internalAppPrivateDirectory => '内部应用专用目录';
	@override String get internalAppPrivateDirectoryDesc => '应用内部存储，无需权限，空间较小';
	@override String get appDocumentsDirectory => '应用文档目录';
	@override String get appDocumentsDirectoryDesc => '应用专用文档目录，安全可靠';
	@override String get downloadsFolder => '下载文件夹';
	@override String get downloadsFolderDesc => '系统默认下载目录';
	@override String get selectRecommendedDownloadLocation => '选择一个推荐的下载位置';
	@override String get noRecommendedPaths => '暂无推荐路径';
	@override String get recommended => '推荐';
	@override String get requiresPermission => '需要权限';
	@override String get authorizeAndSelect => '授权并选择';
	@override String get select => '选择';
	@override String get permissionAuthorizationFailed => '权限授权失败，无法选择此路径';
	@override String get pathValidationFailed => '路径验证失败';
	@override String get downloadPathSetTo => '下载路径已设置为';
	@override String get setPathFailed => '设置路径失败';
	@override String get variableTitle => '标题';
	@override String get variableTitletext => '纯文本标题（过滤特殊符号，适用于外置存储）';
	@override String get variableAuthorcache => '作者首见名（作者改名不漂移）';
	@override String get variableAuthor => '作者名称';
	@override String get variableUsername => '作者用户名';
	@override String get variableQuality => '视频质量';
	@override String get variableFilename => '原始文件名';
	@override String get variableId => '内容ID';
	@override String get variableCount => '图库图片数量';
	@override String get variableDate => '当前日期 (YYYY-MM-DD)';
	@override String get variableTime => '当前时间 (HH-MM-SS)';
	@override String get variableDatetime => '当前日期时间 (YYYY-MM-DD_HH-MM-SS)';
	@override String get downloadSettingsTitle => '下载设置';
	@override String get downloadSettingsSubtitle => '配置下载路径和文件命名规则';
	@override String get suchAsTitleQuality => '例如: %title_%quality';
	@override String get suchAsTitleId => '例如: %title_%id';
	@override String get suchAsTitleFilename => '例如: %title_%filename';
	@override String get structureSection => '保存结构与命名';
	@override String get structureSectionDescription => '下载的文件按下方所选方式自动归入子文件夹。只影响之后的新下载，已经下载的不动。';
	@override String get structureNoticeTitle => '新功能：可按作者自动归档';
	@override String get structureNoticeBody => '在下方选择即可 · 只影响新下载的文件，已经下载的不动。';
	@override String get presetFlat => '平铺';
	@override String get presetFlatDesc => '全部文件直接放在下载根目录';
	@override String get presetAuthor => '按作者';
	@override String get presetAuthorBadge => '推荐';
	@override String get presetAuthorDesc => '每个作者一个文件夹 · 改名不漂移';
	@override String get presetDate => '按日期';
	@override String get presetDateDesc => '按下载日期归档';
	@override String get presetCustomActive => '当前生效';
	@override String get structurePreviewLabel => '效果预览';
	@override String get structurePreviewNote => '彩色段 = 组织层级，随所选方式即时变化。';
	@override String get pathTooLongWarning => '相对路径超过 200 字符，部分设备可能无法保存';
	@override String get pathTemplateEditorEntry => '自定义路径模板';
	@override String get pathTemplateEditorEntryDesc => '自己决定文件夹怎么分';
	@override late final _TranslationsSettingsDownloadSettingsPathTemplateEditorZhCn pathTemplateEditor = _TranslationsSettingsDownloadSettingsPathTemplateEditorZhCn._(_root);
}

// Path: oreno3d.sortTypes
class _TranslationsOreno3dSortTypesZhCn extends TranslationsOreno3dSortTypesEn {
	_TranslationsOreno3dSortTypesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get hot => '热门';
	@override String get favorites => '高评价';
	@override String get latest => '最新';
	@override String get popularity => '人气';
}

// Path: oreno3d.errors
class _TranslationsOreno3dErrorsZhCn extends TranslationsOreno3dErrorsEn {
	_TranslationsOreno3dErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get requestFailed => '请求失败，状态码';
	@override String get connectionTimeout => '连接超时，请检查网络连接';
	@override String get sendTimeout => '发送请求超时';
	@override String get receiveTimeout => '接收响应超时';
	@override String get badCertificate => '证书验证失败';
	@override String get resourceNotFound => '请求的资源不存在';
	@override String get accessDenied => '访问被拒绝，可能需要验证或权限';
	@override String get serverError => '服务器内部错误';
	@override String get serviceUnavailable => '服务暂时不可用';
	@override String get requestCancelled => '请求已取消';
	@override String get connectionError => '网络连接错误，请检查网络设置';
	@override String get networkRequestFailed => '网络请求失败';
	@override String get searchVideoError => '搜索视频时发生未知错误';
	@override String get getPopularVideoError => '获取热门视频时发生未知错误';
	@override String get getVideoDetailError => '获取视频详情时发生未知错误';
	@override String get parseVideoDetailError => '获取并解析视频详情时发生未知错误';
	@override String get downloadFileError => '下载文件时发生未知错误';
}

// Path: oreno3d.loading
class _TranslationsOreno3dLoadingZhCn extends TranslationsOreno3dLoadingEn {
	_TranslationsOreno3dLoadingZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get gettingVideoInfo => '正在获取视频信息...';
	@override String get cancel => '取消';
}

// Path: oreno3d.messages
class _TranslationsOreno3dMessagesZhCn extends TranslationsOreno3dMessagesEn {
	_TranslationsOreno3dMessagesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get videoNotFoundOrDeleted => '视频不存在或已被删除';
	@override String get unableToGetVideoPlayLink => '无法获取视频播放链接';
	@override String get getVideoDetailFailed => '获取视频详情失败';
}

// Path: videoDetail.localInfo
class _TranslationsVideoDetailLocalInfoZhCn extends TranslationsVideoDetailLocalInfoEn {
	_TranslationsVideoDetailLocalInfoZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get videoInfo => '视频信息';
	@override String get currentQuality => '当前清晰度';
	@override String get duration => '时长';
	@override String get resolution => '分辨率';
	@override String get frameRate => '帧率';
	@override String frameRateValue({required Object fps}) => '${fps} 帧/秒';
	@override String frameRateInterpolated({required Object fps, required Object from}) => '${fps} 帧/秒（补帧版，原片 ${from} 帧/秒）';
	@override String frameRateHasInterpolated({required Object fps, required Object to}) => '${fps} 帧/秒（原片，已有 ${to} 帧/秒补帧版）';
	@override String get fileInfo => '文件信息';
	@override String get fileName => '文件名';
	@override String get fileSize => '文件大小';
	@override String get filePath => '文件路径';
	@override String get copyPath => '复制路径';
	@override String get openFolder => '打开文件夹';
	@override String get pathCopiedToClipboard => '路径已复制到剪贴板';
	@override String get openFolderFailed => '打开文件夹失败';
}

// Path: videoDetail.gestureGuide
class _TranslationsVideoDetailGestureGuideZhCn extends TranslationsVideoDetailGestureGuideEn {
	_TranslationsVideoDetailGestureGuideZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get sampleVideo => '示例视频';
	@override String get title => '手势与交互指引';
	@override String get viewGuide => '查看手势与交互指引';
	@override String get firstTimeIntro => '花几秒了解播放器手势，之后可随时在播放器设置里再次查看。';
	@override String get startWatching => '知道了，开始观看';
	@override String get basicTitle => '基础操作';
	@override String get zoomTitle => '缩放 / 旋转 / 平移';
	@override String get restoreTip => '点击右下角「还原」按钮可复位缩放、旋转与位置。';
	@override String get mTap => '单击：显示 / 隐藏控制栏';
	@override String get mDoubleTap => '双击：左侧后退 / 中央暂停 / 右侧快进';
	@override String get mHorizontalDrag => '横向滑动：调整进度';
	@override String get mVerticalDrag => '竖向滑动：左侧亮度 / 右侧音量';
	@override String get mLongPress => '长按：临时倍速播放';
	@override String get mPinch => '双指捏合：缩放画面';
	@override String get mRotate => '双指旋转：旋转画面';
	@override String get dTap => '单击：显示 / 隐藏控制栏';
	@override String get dDoubleTap => '双击：左侧后退 / 中央暂停 / 右侧快进';
	@override String get dKeys => '快退 / 快进键：单击瞬间跳转，长按进入倍速播放；调速键：常速播放时逐档调整倍速；空格：播放 / 暂停';
	@override String get dTrackpadPinch => '触控板捏合：缩放画面';
	@override String get dTrackpadRotate => '触控板旋转：旋转画面';
	@override String get dCtrlWheel => 'Ctrl + 滚轮：以光标为中心缩放';
	@override String get dShiftWheel => 'Shift + 滚轮：以光标为中心旋转';
	@override late final _TranslationsVideoDetailGestureGuideQuestZhCn quest = _TranslationsVideoDetailGestureGuideQuestZhCn._(_root);
}

// Path: videoDetail.player
class _TranslationsVideoDetailPlayerZhCn extends TranslationsVideoDetailPlayerEn {
	_TranslationsVideoDetailPlayerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get errorWhileLoadingVideoSource => '在加载视频源时出现了错误';
	@override String get errorWhileSettingUpListeners => '在设置监听器时出现了错误';
	@override String get serverFaultDetectedAutoSwitched => '检测到服务器故障，已自动切换线路并重试';
}

// Path: videoDetail.skeleton
class _TranslationsVideoDetailSkeletonZhCn extends TranslationsVideoDetailSkeletonEn {
	_TranslationsVideoDetailSkeletonZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get fetchingVideoInfo => '正在获取视频信息...';
	@override String get fetchingVideoSources => '正在获取视频源...';
	@override String get loadingVideo => '正在加载视频...';
	@override String get applyingSolution => '正在应用此分辨率...';
	@override String get addingListeners => '正在连接视频服务器...';
	@override String get successFecthVideoDurationInfo => '成功获取视频资源，开始加载视频...';
	@override String get successFecthVideoHeightInfo => '加载完成';
}

// Path: videoDetail.cast
class _TranslationsVideoDetailCastZhCn extends TranslationsVideoDetailCastEn {
	_TranslationsVideoDetailCastZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get dlnaCast => '投屏';
	@override String unableToStartCastingSearch({required Object error}) => '启动投屏搜索失败: ${error}';
	@override String startCastingTo({required Object deviceName}) => '开始投屏到 ${deviceName}';
	@override String castFailed({required Object error}) => '投屏失败: ${error}\n请尝试重新搜索设备或切换网络';
	@override String get castStopped => '已停止投屏';
	@override late final _TranslationsVideoDetailCastDeviceTypesZhCn deviceTypes = _TranslationsVideoDetailCastDeviceTypesZhCn._(_root);
	@override String get currentPlatformNotSupported => '当前平台不支持投屏功能';
	@override String get unableToGetVideoUrl => '无法获取视频地址，请稍后重试';
	@override String get stopCasting => '停止投屏';
	@override late final _TranslationsVideoDetailCastDlnaCastSheetZhCn dlnaCastSheet = _TranslationsVideoDetailCastDlnaCastSheetZhCn._(_root);
}

// Path: videoDetail.likeAvatars
class _TranslationsVideoDetailLikeAvatarsZhCn extends TranslationsVideoDetailLikeAvatarsEn {
	_TranslationsVideoDetailLikeAvatarsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get dialogTitle => '谁在偷偷喜欢';
	@override String get dialogDescription => '好奇他们是谁？翻翻这本「点赞相册」吧～';
	@override String get closeTooltip => '关闭';
	@override String get retry => '重试';
	@override String get noLikesYet => '还没有人出现在这里，来当第一个吧！';
	@override String pageInfo({required Object page, required Object totalPages, required Object totalCount}) => '第 ${page} / ${totalPages} 页 · 共 ${totalCount} 人';
	@override String get prevPage => '上一页';
	@override String get nextPage => '下一页';
}

// Path: forum.sitewide
class _TranslationsForumSitewideZhCn extends TranslationsForumSitewideEn {
	_TranslationsForumSitewideZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get badge => '全站';
	@override String get title => '全站公告';
	@override String get readMore => '查看全文';
}

// Path: forum.errors
class _TranslationsForumErrorsZhCn extends TranslationsForumErrorsEn {
	_TranslationsForumErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pleaseSelectCategory => '请选择分类';
	@override String get threadLocked => '该主题已锁定，无法回复';
}

// Path: forum.groups
class _TranslationsForumGroupsZhCn extends TranslationsForumGroupsEn {
	_TranslationsForumGroupsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get administration => '管理';
	@override String get global => '全球';
	@override String get chinese => '中文';
	@override String get japanese => '日语';
	@override String get korean => '韩语';
	@override String get other => '其他';
}

// Path: forum.leafNames
class _TranslationsForumLeafNamesZhCn extends TranslationsForumLeafNamesEn {
	_TranslationsForumLeafNamesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get announcements => '公告';
	@override String get feedback => '反馈';
	@override String get support => '帮助';
	@override String get general => '一般';
	@override String get guides => '指南';
	@override String get questions => '问题';
	@override String get requests => '请求';
	@override String get sharing => '分享';
	@override String get general_zh => '一般';
	@override String get questions_zh => '问题';
	@override String get requests_zh => '请求';
	@override String get support_zh => '帮助';
	@override String get general_ja => '一般';
	@override String get questions_ja => '问题';
	@override String get requests_ja => '请求';
	@override String get support_ja => '帮助';
	@override String get korean => '韩语';
	@override String get other => '其他';
}

// Path: forum.leafDescriptions
class _TranslationsForumLeafDescriptionsZhCn extends TranslationsForumLeafDescriptionsEn {
	_TranslationsForumLeafDescriptionsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get announcements => '官方重要通知和公告';
	@override String get feedback => '对网站功能和服务的反馈';
	@override String get support => '帮助解决网站相关问题';
	@override String get general => '讨论任何话题';
	@override String get guides => '分享你的经验和教程';
	@override String get questions => '提出你的疑问';
	@override String get requests => '发布你的请求';
	@override String get sharing => '分享有趣的内容';
	@override String get general_zh => '讨论任何话题';
	@override String get questions_zh => '提出你的疑问';
	@override String get requests_zh => '发布你的请求';
	@override String get support_zh => '帮助解决网站相关问题';
	@override String get general_ja => '讨论任何话题';
	@override String get questions_ja => '提出你的疑问';
	@override String get requests_ja => '发布你的请求';
	@override String get support_ja => '帮助解决网站相关问题';
	@override String get korean => '韩语相关讨论';
	@override String get other => '其他未分类的内容';
}

// Path: notifications.errors
class _TranslationsNotificationsErrorsZhCn extends TranslationsNotificationsErrorsEn {
	_TranslationsNotificationsErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get unsupportedNotificationType => '暂不支持的通知类型';
	@override String get unknownUser => '未知用户';
	@override String unsupportedNotificationTypeWithType({required Object type}) => '暂不支持的通知类型: ${type}';
	@override String get unknownNotificationType => '未知通知类型';
}

// Path: conversation.errors
class _TranslationsConversationErrorsZhCn extends TranslationsConversationErrorsEn {
	_TranslationsConversationErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pleaseSelectAUser => '请选择一个用户';
	@override String get pleaseEnterATitle => '请输入标题';
	@override String get clickToSelectAUser => '点击选择用户';
	@override String get loadFailedClickToRetry => '加载失败,点击重试';
	@override String get loadFailed => '加载失败';
	@override String get clickToRetry => '点击重试';
	@override String get noMoreConversations => '没有更多消息了';
}

// Path: splash.errors
class _TranslationsSplashErrorsZhCn extends TranslationsSplashErrorsEn {
	_TranslationsSplashErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get initializationFailed => '初始化失败，请重启应用';
}

// Path: download.errors
class _TranslationsDownloadErrorsZhCn extends TranslationsDownloadErrorsEn {
	_TranslationsDownloadErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get imageModelNotFound => '图库信息不存在';
	@override String get downloadFailed => '下载失败';
	@override String get videoInfoNotFound => '视频信息不存在';
	@override String get unknown => '未知';
	@override String get downloadTaskAlreadyExists => '下载任务已存在';
	@override String get downloadTaskSavePathConflict => '该保存路径已被其他任务占用';
	@override String get videoAlreadyDownloaded => '该视频已下载';
	@override String downloadFailedForMessage({required Object errorInfo}) => '添加下载任务失败: ${errorInfo}';
	@override String get userPausedDownload => '用户暂停下载';
	@override String fileSystemError({required Object errorInfo}) => '文件系统错误: ${errorInfo}';
	@override String unknownError({required Object errorInfo}) => '未知错误: ${errorInfo}';
	@override String writeFileFailedForMessage({required Object errorInfo}) => '写入文件失败: ${errorInfo}';
	@override String get connectionTimeout => '连接超时';
	@override String get sendTimeout => '发送超时';
	@override String get receiveTimeout => '接收超时';
	@override String serverError({required Object errorInfo}) => '服务器错误: ${errorInfo}';
	@override String get unknownNetworkError => '未知网络错误';
	@override String get sslHandshakeFailed => 'SSL握手失败，请检查网络环境';
	@override String get connectionFailed => '连接失败，请检查网络';
	@override String get serviceIsClosing => '下载服务正在关闭';
	@override String get partialDownloadFailed => '部分内容下载失败';
	@override String get noDownloadTask => '暂无下载任务';
	@override String get taskNotFoundOrDataError => '任务不存在或数据错误';
	@override String get copyDownloadUrlFailed => '复制下载链接失败';
	@override String get fileNotFound => '文件不存在';
	@override String get openFolderFailed => '打开文件夹失败';
	@override String openFolderFailedWithMessage({required Object message}) => '打开文件夹失败: ${message}';
	@override String get directoryNotFound => '目录不存在';
	@override String get copyFailed => '复制失败';
	@override String get openFileFailed => '打开文件失败';
	@override String openFileFailedWithMessage({required Object message}) => '打开文件失败: ${message}';
	@override String get playLocallyFailed => '本地播放失败';
	@override String playLocallyFailedWithMessage({required Object message}) => '本地播放失败: ${message}';
	@override String get noDownloadSource => '没有下载源';
	@override String get noDownloadSourceNowPleaseWaitInfoLoaded => '暂无下载源，请等待信息加载完成后重试';
	@override String get noActiveDownloadTask => '暂无正在下载的任务';
	@override String get noFailedDownloadTask => '暂无失败的任务';
	@override String get noCompletedDownloadTask => '暂无已完成的任务';
	@override String get taskAlreadyCompletedDoNotAdd => '任务已完成，请勿重复添加';
	@override String get linkExpiredTryAgain => '链接已过期，正在重新获取下载链接';
	@override String get linkExpiredTryAgainSuccess => '链接已过期，正在重新获取下载链接成功';
	@override String get linkExpiredTryAgainFailed => '链接已过期,正在重新获取下载链接失败';
	@override String get taskDeleted => '任务已删除';
	@override String unsupportedImageFormat({required Object format}) => '不支持的图片格式: ${format}';
	@override String get deleteFileError => '文件删除失败，可能是因为文件被占用';
	@override String get deleteTaskError => '任务删除失败';
	@override String get taskNotFound => '任务未找到';
	@override String get canNotRefreshVideoTask => '无法刷新视频任务';
	@override String get videoRemovedCanNotRefresh => '视频已被删除或不存在，无法重新获取下载链接';
	@override String get videoInaccessibleCanNotRefresh => '视频无法访问，可能已设为私密或需要重新登录';
	@override String get videoQualityGone => '该清晰度已不再提供，请重新添加下载';
	@override String get refreshLinkNetworkFailed => '网络异常，暂时无法重新获取下载链接，请稍后重试';
	@override String get taskAlreadyProcessing => '任务已处理中';
	@override String get failedToLoadTasks => '加载任务失败';
	@override String partialDownloadFailedWithMessage({required Object message}) => '部分下载失败: ${message}';
	@override String unsupportedImageFormatWithMessage({required Object extension}) => '不支持的图片格式: ${extension}, 可以尝试下载到设备上查看';
	@override String get imageLoadFailed => '图片加载失败';
	@override String get pleaseTryOtherViewer => '请尝试使用其他查看器打开';
}

// Path: download.timeline
class _TranslationsDownloadTimelineZhCn extends TranslationsDownloadTimelineEn {
	_TranslationsDownloadTimelineZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get today => '今天';
	@override String get yesterday => '昨天';
	@override String get thisWeek => '本周';
	@override String get thisMonth => '本月';
}

// Path: download.errorTypes
class _TranslationsDownloadErrorTypesZhCn extends TranslationsDownloadErrorTypesEn {
	_TranslationsDownloadErrorTypesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get network => '网络异常，可重试';
	@override String get serverRejected => '服务器拒绝，可能需要重新登录';
	@override String get notFound => '资源已失效或被删除';
	@override String get diskFull => '存储空间不足';
	@override String get fileInUse => '文件被其他程序占用';
	@override String get permission => '没有写入权限';
	@override String get cancelled => '已取消';
	@override String get unknown => '未知错误';
}

// Path: download.restoredPaused
class _TranslationsDownloadRestoredPausedZhCn extends TranslationsDownloadRestoredPausedEn {
	_TranslationsDownloadRestoredPausedZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String banner({required Object num}) => '上次退出时有 ${num} 个任务未完成，已暂停';
	@override String get resume => '全部继续';
	@override String get dismiss => '忽略';
}

// Path: download.actions
class _TranslationsDownloadActionsZhCn extends TranslationsDownloadActionsEn {
	_TranslationsDownloadActionsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get open => '打开';
	@override String get play => '播放';
	@override String get openWith => '用其他应用打开';
	@override String get redownload => '重新下载';
	@override String get relocate => '移动文件到…';
	@override String get categorize => '归类到…';
	@override String get viewOnline => '查看在线页面';
	@override String get delete => '删除…';
	@override String redownloadStarted({required Object count}) => '已开始重新下载 ${count} 项';
	@override String get redownloadNone => '没有可重新下载的项目';
	@override String deleteTitle({required Object count}) => '删除 ${count} 项下载？';
	@override String deleteSummary({required Object count, required Object size}) => '共 ${count} 项 · ${size}';
	@override String deleteSummaryNoSize({required Object count}) => '共 ${count} 项';
	@override String deleteGalleryNote({required Object count}) => '其中 ${count} 个图库的大小未计入';
	@override String get deleteFiles => '同时删除磁盘文件';
	@override String get deleteFilesDesc => '关闭后只移除列表记录，文件留在原处';
	@override String get deleteFilesAllMissing => '文件已经不在了，只会移除记录';
	@override String deleteDone({required Object count}) => '已删除 ${count} 项';
	@override String deletePartial({required Object failed}) => '${failed} 项的文件删不掉（可能正被占用），记录已保留';
	@override String get removeRecordAnyway => '仍移除记录';
	@override String get fileMissing => '文件已不在';
	@override String get filePending => '暂时找不到文件，可能还能找回';
	@override String get statusActive => '进行中';
	@override String get statusCompleted => '已完成';
	@override String get needsAttention => '需处理';
	@override String needsAttentionCount({required Object count}) => '需处理 · ${count}';
	@override String get organize => '整理';
	@override String get checkIntegrity => '检查文件完整性…';
	@override String get migrateToCurrent => '迁移到当前下载目录…';
	@override String get migrateNone => '所有已下载内容都在当前下载目录里';
}

// Path: download.notice
class _TranslationsDownloadNoticeZhCn extends TranslationsDownloadNoticeEn {
	_TranslationsDownloadNoticeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String failed({required Object count}) => '${count} 个任务下载失败';
	@override String get retryAll => '全部重试';
	@override String get view => '查看';
	@override String missing({required Object count}) => '${count} 项已下载内容的文件不见了';
	@override String get handle => '处理…';
	@override String outside({required Object count}) => '旧下载目录里还有 ${count} 项';
	@override String get migrate => '迁移';
	@override String get dismiss => '忽略';
}

// Path: download.deleteByDate
class _TranslationsDownloadDeleteByDateZhCn extends TranslationsDownloadDeleteByDateEn {
	_TranslationsDownloadDeleteByDateZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get menuTitle => '按日期删除';
	@override String get dialogTitle => '按日期删除';
	@override String get description => '按创建日期批量删除下载任务。被占用的文件会跳过；文件已不存在的任务会一并清理。';
	@override String get modeRange => '日期区间';
	@override String get modeDays => '多少天以前';
	@override String get startDate => '开始日期';
	@override String get endDate => '结束日期';
	@override String get notSet => '未设置';
	@override String get daysUnit => '天';
	@override String olderThanDaysHint({required Object days}) => '删除 ${days} 天以前创建的任务';
	@override String get noMatch => '没有符合条件的任务';
	@override String get invalidRange => '开始日期不能晚于结束日期';
	@override String get confirmTitle => '确认删除';
	@override String confirmContent({required Object count}) => '确定删除这 ${count} 个下载任务及其文件吗？此操作不可撤销。';
	@override String deleting({required Object done, required Object total}) => '正在删除 ${done}/${total}…';
	@override String resultSuccess({required Object count}) => '已删除 ${count} 个任务';
	@override String resultPartial({required Object deleted, required Object skipped}) => '已删除 ${deleted} 个任务，跳过 ${skipped} 个（被占用）';
}

// Path: download.relocation
class _TranslationsDownloadRelocationZhCn extends TranslationsDownloadRelocationEn {
	_TranslationsDownloadRelocationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get moveFiles => '移动文件';
	@override String get moveFilesEllipsis => '移动文件…';
	@override String get chooseDestination => '把文件移动到';
	@override String get currentDownloadDir => '当前下载目录';
	@override String get otherFolder => '选择其他文件夹…';
	@override String get pickerUnsupported => '此设备不能选择文件夹，下载内容只能留在应用自己的目录里。';
	@override String get planning => '正在检查文件…';
	@override String get confirmTitle => '移动文件？';
	@override String get confirmNote => '会真的在磁盘上移动文件，观看进度、VR 设置和收藏会跟着一起走。';
	@override String get nothingToMove => '所选内容都不能移动，每一项的原因见下方。';
	@override String get move => '移动';
	@override String moving({required Object done, required Object total}) => '正在移动 ${done}/${total}';
	@override String get stop => '停止';
	@override String get stopping => '当前这一项完成后停止…';
	@override String get resultTitle => '移动完成';
	@override String resultMoved({required Object count}) => '已移动 ${count} 项';
	@override String get cancelled => '已停止。已移动的项目都是完整的。';
	@override String get alreadyRunning => '已有一个移动任务在进行';
	@override String get destination => '目标位置';
	@override String get statMove => '将移动';
	@override String get statSkip => '跳过';
	@override String get statRenamed => '改名';
	@override String get statMoved => '已移动';
	@override String get statFailed => '未移动';
	@override String get statLeftover => '残留';
	@override String get sectionMove => '将移动';
	@override String get sectionSkip => '将跳过';
	@override String get sectionMoved => '已移动';
	@override String get sectionFailed => '未移动（仍在原处）';
	@override String get sectionLeftover => '没删干净的旧文件夹';
	@override String get leftoverHint => '新位置的那份是完整的，这些残留可以放心删除。';
	@override String get from => '从';
	@override String get to => '到';
	@override String renamedBadge({required Object name}) => '目标处已有同名项，将另存为「${name}」';
	@override String get showPaths => '显示路径';
	@override String get hidePaths => '收起路径';
	@override String get revealInFolder => '在文件夹中显示';
	@override String get copyPath => '复制路径';
	@override String get pathCopied => '已复制路径';
	@override String stateDownloading({required Object percent}) => '下载中 ${percent}%';
	@override String get statePending => '等待下载';
	@override String statePaused({required Object percent}) => '已暂停于 ${percent}%';
	@override String get stateFailed => '下载失败';
	@override String get skipAlreadyThere => '已经在这个文件夹里';
	@override String get skipInsideSource => '目标文件夹就在这个图库自己的文件夹里面';
	@override String get reasonBusy => '正在进行其他操作（删除或移动）';
	@override String get reasonSourceLocked => '文件正被占用（如正在播放），旧位置删不掉，本项已撤回，什么都没改。';
	@override String get reasonNoSpace => '目标位置空间不足，剩下的已全部停止。';
	@override String get reasonVerifyFailed => '复制出的文件与原文件大小不一致，复制件已丢弃。';
	@override String get reasonIoError => '读写文件出错，什么都没改。';
	@override String systemMessage({required Object message}) => '系统信息：${message}';
	@override String outsideTitle({required Object count}) => '有 ${count} 项已下载内容不在这个目录里';
	@override String get outsideSubtitle => '它们在原位置照样能播放。移到这里可以把内容集中在一处。';
	@override String get moveHere => '移到这里';
	@override String get missingTitle => '找不到文件';
	@override String get recordedLocation => '记录的位置';
	@override String get legendExists => '仍然存在';
	@override String get legendMissing => '已不存在';
	@override String diagVolume({required Object volume}) => '存储「${volume}」当前不可用，存储卡或移动硬盘可能没有连接。';
	@override String diagVolumeShort({required Object volume}) => '存储「${volume}」未连接';
	@override String get diagContainer => '应用更新后，系统挪了应用的存储位置。文件还在这里：';
	@override String get diagContainerShort => '应用更新后存储位置变了';
	@override String get diagNoAccess => '应用没有读取这个位置的权限。授予「所有文件访问」后再检查一次。';
	@override String get diagNoAccessShort => '没有读取该位置的权限';
	@override String diagFolder({required Object folder}) => '文件夹「${folder}」已经不存在了。';
	@override String diagFolderShort({required Object folder}) => '文件夹「${folder}」已不存在';
	@override String diagFile({required Object name}) => '文件夹还在，但里面没有「${name}」。';
	@override String get diagFileShort => '原文件夹里没有它';
	@override String get diagCandidates => '在那个文件夹里找到了像是它的（可能被改了名）：';
	@override String get diagNoCandidates => '那个文件夹里没有大小相同的文件。';
	@override String get useThis => '就是它';
	@override String get fixPath => '修复路径';
	@override String get checkAgain => '再检查一次';
	@override String get grantPermission => '授予权限';
	@override String get locate => '去其他文件夹找…';
	@override String get deleteRecord => '删除记录';
	@override String get locateNotFound => '那个文件夹里没有这项下载的文件';
	@override String get located => '已找到，记录已指向新位置';
	@override String get stillMissing => '仍然找不到';
	@override String downloadedOn({required Object date}) => '下载于 ${date}';
	@override String galleryImages({required Object count}) => '${count} 张图';
	@override String unfinishedDownloading({required Object percent}) => '下载中 ${percent}%：先暂停，已下的部分一起搬，搬完自动继续';
	@override String get unfinishedPending => '等待下载：搬完重新排队';
	@override String unfinishedPaused({required Object percent}) => '已暂停于 ${percent}%：已下的部分一起搬，搬完仍保持暂停';
	@override String get unfinishedFailed => '下载失败：已下的部分一起搬';
	@override String get noDataYet => '还没有下载任何内容，只改保存位置';
	@override String missingGroup({required Object count}) => '找不到文件的 ${count} 项';
	@override String get missingSkip => '不处理';
	@override String get missingRedownload => '重新下载到目标位置';
	@override String get missingRemove => '移除记录';
	@override String missingRemoveVolumeNote({required Object count}) => '其中 ${count} 项所在的存储未连接，不会被移除';
	@override String failedGroup({required Object count}) => '下载失败的 ${count} 项';
	@override String get failedMoveOnly => '只移动';
	@override String get failedMoveAndRetry => '移动后重新下载';
	@override String get failedRemove => '移除任务';
	@override String get failedRemoveNote => '会一并删除已下载的半截文件';
	@override String get execute => '执行';
	@override String get actionWillRedownload => '将重新下载到目标位置';
	@override String get actionWillRemove => '将移除这条记录';
	@override String get actionWillKeep => '存储未连接，保留不移除';
	@override String get actionWillRetry => '移动后重新下载';
	@override String get actionWillRemoveTask => '将移除任务';
	@override String get statRedownload => '重新下载';
	@override String get statRemoved => '已移除';
	@override String get sectionRedownloaded => '已开始重新下载';
	@override String get sectionRedownloadFailed => '没能开始重新下载';
	@override String get redownloadFailedHint => '多半是下载链接已失效（作品被删或设为私密），可以稍后在下载列表里重试。';
	@override String get sectionRemoved => '已移除';
	@override String get sectionKept => '保留（存储未连接）';
	@override String get redownload => '重新下载';
	@override String get redownloadStarted => '已开始重新下载';
	@override String get redownloadNotStarted => '没能开始重新下载';
	@override String get diagFileShortWithCandidates => '原文件夹里有大小相同的文件，可能被改了名';
	@override String get cleanupMenu => '清理失效记录…';
	@override String cleanupScanning({required Object done, required Object total}) => '正在检查 ${done}/${total}';
	@override String get cleanupTitle => '清理失效记录';
	@override String cleanupNone({required Object count}) => '检查了 ${count} 项已完成的下载，文件都在。';
	@override String get statChecked => '已检查';
	@override String get statMissing => '找不到';
	@override String get statKeep => '建议保留';
	@override String get cleanupGroupGone => '文件已不在';
	@override String get cleanupGroupRecoverable => '可能还能找回';
	@override String get cleanupRecoverableHint => '存储未连接、没有权限、或可能被改了名，默认不选。点开单项可查看详情并找回。';
	@override String get selectAll => '全选';
	@override String get selectNone => '全不选';
	@override String removeSelected({required Object count}) => '移除所选（${count}）';
	@override String redownloadSelected({required Object count}) => '重新下载所选（${count}）';
	@override String processing({required Object done, required Object total}) => '正在处理 ${done}/${total}';
	@override String cleanupRemoved({required Object count}) => '已移除 ${count} 条记录';
	@override String cleanupRedownloaded({required Object count}) => '已开始重新下载 ${count} 项';
	@override String get tapForDetail => '查看详情';
	@override String get deleteRecordFailed => '删除记录失败，请稍后再试';
	@override String get sectionNotAttempted => '未处理（已停止，原样未动）';
	@override String unexpectedError({required Object message}) => '中途出错停止：${message}。已移动的项目都是完整的。';
}

// Path: download.category
class _TranslationsDownloadCategoryZhCn extends TranslationsDownloadCategoryEn {
	_TranslationsDownloadCategoryZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get manageTitle => '管理分类';
	@override String get label => '分类';
	@override String get uncategorized => '未分类';
	@override String get manage => '管理';
	@override String get createShortcut => '新建';
	@override String get newCategoryHint => '新分类名称';
	@override String get createSuccess => '分类已创建';
	@override String get createFailed => '创建分类失败';
	@override String get nameEmpty => '分类名称不能为空';
	@override String get emptyHint => '还没有分类，新建一个来整理你的下载。';
	@override String get moveTo => '移至分类';
	@override String moveToWithCount({required Object count}) => '移动 ${count} 项到…';
	@override String moveSuccess({required Object title}) => '已移至「${title}」';
	@override String get moveToUncategorizedSuccess => '已移至「未分类」';
	@override String get moveFailed => '移动失败';
	@override String get renameTitle => '重命名分类';
	@override String get renameHint => '输入分类名称';
	@override String get renameSuccess => '已重命名';
	@override String get renameFailed => '重命名失败';
	@override String get deleteTitle => '删除分类';
	@override String deleteConfirm({required Object title, required Object count}) => '删除分类「${title}」？该分类下的 ${count} 项内容将移到「未分类」，文件不会被删除。';
	@override String get deleteSuccess => '分类已删除';
	@override String get deleteFailed => '删除分类失败';
}

// Path: download.location
class _TranslationsDownloadLocationZhCn extends TranslationsDownloadLocationEn {
	_TranslationsDownloadLocationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get sectionTitle => '保存位置';
	@override String get behaviorSection => '下载行为';
	@override String get namingSection => '文件命名';
	@override String get advancedSection => '高级';
	@override String get advancedSubtitle => '写入诊断等工具';
	@override String get volumeInternal => '内部存储';
	@override String get volumeSdCard => 'SD 卡';
	@override String get volumeExternalDrive => '外置盘';
	@override String get appSpace => '应用专属空间';
	@override String get downloadsFolder => '下载';
	@override String get askEveryTime => '每次询问';
	@override String askEveryTimeDesc({required Object location}) => '每次下载时选择保存位置；批量下载存到 ${location}';
	@override String firstDownloadNotice({required Object location}) => '已开始下载，文件存到「${location}」，可在下载设置中更改';
	@override String freeSpace({required Object size}) => '剩余 ${size}';
	@override String get statusWritable => '可写';
	@override String get statusNeedsPermission => '需要授权';
	@override String get statusFallback => '已临时回退';
	@override String get statusLowSpace => '空间不足';
	@override String get statusChecking => '检查中';
	@override String get grant => '授权';
	@override String get fix => '修复';
	@override String get changeLocation => '更改位置';
	@override String get openInFileManager => '在文件管理器中打开';
	@override String get moreActions => '更多';
	@override String get copyPath => '复制路径';
	@override String get pathCopied => '已复制路径';
	@override String get manualInput => '手动输入路径（高级）';
	@override String get restoreDefault => '恢复默认';
	@override String get runDiagnostics => '运行诊断';
	@override String get restoredDefault => '已恢复默认位置';
	@override String get sheetTitle => '选择下载位置';
	@override String get chooseOtherFolder => '选择其他文件夹…';
	@override String get chooseOtherFolderDesc => '用系统文件选择器挑一个';
	@override String get optionRecommendedDesc => '推荐 · 无需授权';
	@override String get optionRecommendedLegacyDesc => '推荐 · 需要存储权限';
	@override String get optionAppPrivateDesc => '卸载时删除 · 相册看不到';
	@override String get optionRemovableDesc => '需要「所有文件访问」';
	@override String get optionDesktopDownloadsDesc => '推荐 · 系统的下载文件夹';
	@override String get optionAskEveryTimeDesc => '每次下载时挑一个文件夹';
	@override String get current => '当前';
	@override String get fallbackBanner => '上次下载临时存到了应用空间，因为选定的文件夹暂时不能用。';
	@override String get fallbackReasonPermission => '缺少存储权限';
	@override String get fallbackReasonVolumeMissing => '存储设备没有连接';
	@override String get fallbackReasonCannotCreate => '文件夹建不出来';
	@override String get fallbackReasonNotWritable => '文件夹没法写入';
	@override String fallbackDetail({required Object reason}) => '已临时回退：${reason}';
	@override String get errorUnresolvable => '这个位置来自云盘或其他 App，没法直接写入。请选择手机存储或 SD 卡里的文件夹。';
	@override String get errorNotWritable => '这个文件夹没法写入（只读、被系统保护或已断开），位置没有改动。';
	@override String get errorVolumeMissing => '找不到这个存储设备（已拔出或没有连接），位置没有改动。';
	@override String get permissionTitle => '需要授权';
	@override String get permissionAllFiles => '要写到这个文件夹需开启「所有文件访问」，不想开可改用「下载 › LoveIwara」。';
	@override String get permissionLegacy => '要写到这个文件夹需要存储权限，不想开可改用应用专属空间。';
	@override String get useDownloadsInstead => '改用 下载 › LoveIwara';
	@override String get useAppSpaceInstead => '改用应用专属空间';
	@override String get goToSettings => '去授权';
	@override String get permissionDenied => '没有拿到权限，位置没有改动。';
	@override String get checking => '正在检查这个位置…';
	@override String get confirmTitle => '改用这个位置？';
	@override String confirmFree({required Object size}) => '剩余空间 ${size}';
	@override String confirmOutside({required Object count}) => '有 ${count} 项已下载内容还在旧位置';
	@override String get confirmOutsideDesc => '以后的下载会存到新位置。已经下载的内容要怎么办？';
	@override String get moveThem => '搬过去';
	@override String get keepThem => '保留在原处';
	@override String get decideLater => '以后再说';
	@override String get useThisLocation => '使用这个位置';
	@override String get locationChanged => '下载位置已更改';
	@override String get manualTitle => '手动输入路径';
	@override String get manualLabel => '文件夹路径';
	@override String get manualHint => '例如 /storage/emulated/0/Download/LoveIwara';
	@override String get manualSubmit => '检查并使用';
	@override String get manualEmpty => '请输入路径';
	@override String get manualNotAbsolute => '请输入完整的绝对路径';
	@override String get fixStillFailing => '这个位置仍然不能用，请换一个。';
	@override String get fixed => '位置已恢复正常';
}

// Path: download.batchDownload
class _TranslationsDownloadBatchDownloadZhCn extends TranslationsDownloadBatchDownloadEn {
	_TranslationsDownloadBatchDownloadZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '批量下载';
	@override String get downloadTaskAlreadyRunning => '任务正在运行中，请稍候';
	@override String get userCancelled => '用户取消';
	@override String get failedToGetVideoInfo => '无法获取视频信息';
	@override String get failedToGetVideoSource => '无法获取视频源';
	@override String get failedToGetGalleryInfo => '无法获取图库信息';
	@override String get galleryNoImages => '图库中没有图片';
	@override String get failedToGetSavePath => '无法获取保存路径';
	@override String batchDownloadFailedWithException({required Object exception}) => '批量下载失败: ${exception}';
	@override String get selectQuality => '选择清晰度';
	@override String get downloading => '下载中';
	@override String get downloadResult => '下载结果';
	@override String selectedVideosCount({required Object count}) => '已选择 ${count} 个视频';
	@override String selectedGalleriesCount({required Object count}) => '已选择 ${count} 个图库';
	@override String get qualityNote => '如果所选清晰度不可用，将使用最佳可用清晰度';
	@override String progress({required Object current, required Object total}) => '处理中 ${current}/${total}';
	@override String get queued => '已入队';
	@override String get success => '成功';
	@override String get skipped => '跳过';
	@override String get failed => '失败';
	@override String get failureDetails => '失败详情';
	@override String get reasonPrivateVideo => '私人视频';
	@override String get reasonAlreadyExists => '任务已存在';
	@override String get reasonNoSource => '无下载源';
	@override String get reasonNoSavePath => '无法获取保存路径';
	@override String get reasonOther => '其他错误';
	@override String get startDownload => '开始下载';
}

// Path: favorite.errors
class _TranslationsFavoriteErrorsZhCn extends TranslationsFavoriteErrorsEn {
	_TranslationsFavoriteErrorsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get addFailed => '追加失败';
	@override String get addSuccess => '追加成功';
	@override String get deleteFolderFailed => '删除文件夹失败';
	@override String get deleteFolderSuccess => '删除文件夹成功';
	@override String get folderNameCannotBeEmpty => '文件夹名称不能为空';
}

// Path: translation.presetNames
class _TranslationsTranslationPresetNamesZhCn extends TranslationsTranslationPresetNamesEn {
	_TranslationsTranslationPresetNamesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get openai => 'OpenAI (GPT-4o / GPT-4.1)';
	@override String get openaiReasoning => 'OpenAI 推理 (o1 / o3 / o4)';
	@override String get anthropic => 'Anthropic Claude';
	@override String get anthropicReasoning => 'Anthropic Claude 推理 (extended thinking)';
	@override String get gemini => 'Google Gemini (原生)';
	@override String get geminiReasoning => 'Google Gemini 推理 (thinking)';
	@override String get deepseek => 'DeepSeek (deepseek-chat)';
	@override String get deepseekReasoner => 'DeepSeek 推理 (deepseek-reasoner / R1)';
	@override String get siliconflow => 'SiliconFlow 硅基流动';
	@override String get zhipu => '智谱 GLM';
}

// Path: mediaPlayer.notice
class _TranslationsMediaPlayerNoticeZhCn extends TranslationsMediaPlayerNoticeEn {
	_TranslationsMediaPlayerNoticeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String semanticsPrefix({required Object message}) => '播放提示：${message}';
	@override String get networkUnstable => '请检查网络，播放可能卡顿';
	@override String get audioTrackUnavailable => '无法播放声音，画面继续播放';
	@override String get hardwareDecodeFellBack => '已切换为软件解码，可能更耗电';
	@override String get videoDecodeProblem => '可尝试切换清晰度，画面可能花屏';
	@override String get repeatedPlaybackProblems => '导出日志反馈：播放多次出错';
	@override String get issuesSheetTitle => '播放问题';
	@override String issueOccurrences({required Object count}) => '出现 ${count} 次';
	@override String issueAtPosition({required Object position}) => '位于 ${position}';
	@override String get noIssuesRecorded => '暂无问题记录';
	@override String get exportLogsAction => '导出日志';
}

// Path: diagnostics.healthAlert
class _TranslationsDiagnosticsHealthAlertZhCn extends TranslationsDiagnosticsHealthAlertEn {
	_TranslationsDiagnosticsHealthAlertZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get flushFailureTitle => '写盘失败';
	@override String get sinkDegradedTitle => '日志写入已降级';
	@override String get sinkDegradedDetail => '文件 sink 处于 degraded 状态';
	@override String get queueBacklogTitle => '写队列积压';
	@override String queueBacklogDetail({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (阈值=${threshold}, 可能增加内存占用)';
	@override String get highFlushLatencyTitle => '落盘延迟偏高';
	@override String get droppedTooManyTitle => '日志丢弃较多';
	@override String droppedTooManyDetail({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (阈值=${threshold})';
	@override String get rateLimitedTitle => '触发限流';
	@override String get exportFailedTitle => '日志导出失败';
	@override String get fileNearLimitTitle => '日志文件接近上限';
	@override String fileNearLimitDetail({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (IO 轮转压力增大)';
}

// Path: diagnostics.toast
class _TranslationsDiagnosticsToastZhCn extends TranslationsDiagnosticsToastEn {
	_TranslationsDiagnosticsToastZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get logServiceNotInitialized => '日志服务未初始化';
	@override String get exportSuccess => '日志已导出，请检查隐私后再通过邮箱发送';
	@override String exportFailed({required Object error}) => '导出失败: ${error}';
	@override String get supportEmailCopied => '邮箱已复制，请粘贴到邮件客户端并附上日志';
}

// Path: searchFilter.sortTypes
class _TranslationsSearchFilterSortTypesZhCn extends TranslationsSearchFilterSortTypesEn {
	_TranslationsSearchFilterSortTypesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get relevance => '相关性';
	@override String get latest => '最新';
	@override String get views => '观看次数';
	@override String get likes => '点赞数';
}

// Path: firstTimeSetup.welcome
class _TranslationsFirstTimeSetupWelcomeZhCn extends TranslationsFirstTimeSetupWelcomeEn {
	_TranslationsFirstTimeSetupWelcomeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '欢迎使用';
	@override String get subtitle => '让我们开始您的个性化设置之旅';
	@override String get description => '只需几步，即可为您量身定制最佳使用体验';
}

// Path: firstTimeSetup.basic
class _TranslationsFirstTimeSetupBasicZhCn extends TranslationsFirstTimeSetupBasicEn {
	_TranslationsFirstTimeSetupBasicZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '基础设置';
	@override String get subtitle => '个性化您的使用体验';
	@override String get description => '选择适合您的功能偏好';
}

// Path: firstTimeSetup.network
class _TranslationsFirstTimeSetupNetworkZhCn extends TranslationsFirstTimeSetupNetworkEn {
	_TranslationsFirstTimeSetupNetworkZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '网络设置';
	@override String get subtitle => '配置网络连接选项';
	@override String get description => '根据您的网络环境进行相应配置';
	@override String get tip => '需设置成功后重启应用才能生效';
}

// Path: firstTimeSetup.theme
class _TranslationsFirstTimeSetupThemeZhCn extends TranslationsFirstTimeSetupThemeEn {
	_TranslationsFirstTimeSetupThemeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '主题设置';
	@override String get subtitle => '选择您喜欢的界面主题';
	@override String get description => '个性化您的视觉体验';
}

// Path: firstTimeSetup.player
class _TranslationsFirstTimeSetupPlayerZhCn extends TranslationsFirstTimeSetupPlayerEn {
	_TranslationsFirstTimeSetupPlayerZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '播放器设置';
	@override String get subtitle => '配置播放控制偏好';
	@override String get description => '你可以在此快速设置常用的播放体验';
}

// Path: firstTimeSetup.spatial
class _TranslationsFirstTimeSetupSpatialZhCn extends TranslationsFirstTimeSetupSpatialEn {
	_TranslationsFirstTimeSetupSpatialZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '空间播放';
	@override String get subtitle => '头显上的播放与浏览';
	@override String get description => '在头显上，视频和图库都会放到空间里呈现，而不是画在这块悬浮面板上';
}

// Path: firstTimeSetup.completion
class _TranslationsFirstTimeSetupCompletionZhCn extends TranslationsFirstTimeSetupCompletionEn {
	_TranslationsFirstTimeSetupCompletionZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '完成设置';
	@override String get subtitle => '即将开始您的精彩之旅';
	@override String get description => '请阅读并同意相关协议';
	@override String get agreementTitle => '用户协议和社区规则';
	@override String get agreementDesc => '在使用本应用前，请您仔细阅读并同意我们的用户协议和社区规则。这些条款有助于维护良好的使用环境。';
	@override String get checkboxTitle => '我已阅读并同意用户协议和社区规则';
	@override String get checkboxSubtitle => '不同意将无法使用本应用';
}

// Path: firstTimeSetup.common
class _TranslationsFirstTimeSetupCommonZhCn extends TranslationsFirstTimeSetupCommonEn {
	_TranslationsFirstTimeSetupCommonZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get settingsChangeableTip => '这些设置都可以在应用设置中随时修改';
	@override String get previousStep => '上一步';
	@override String get nextStep => '下一步';
	@override String get finishSetup => '完成设置';
	@override String get agreeAgreementSnackbar => '请先同意用户协议和社区规则';
}

// Path: anime4k.presetGroups
class _TranslationsAnime4kPresetGroupsZhCn extends TranslationsAnime4kPresetGroupsEn {
	_TranslationsAnime4kPresetGroupsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get highQuality => '高质量';
	@override String get fast => '快速';
	@override String get lite => '轻量级';
	@override String get moreLite => '更多轻量级';
	@override String get custom => '自定义';
}

// Path: anime4k.presetDescriptions
class _TranslationsAnime4kPresetDescriptionsZhCn extends TranslationsAnime4kPresetDescriptionsEn {
	_TranslationsAnime4kPresetDescriptionsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get mode_a_hq => '适用于大多数1080p动漫，特别是处理模糊、重采样和压缩瑕疵。提供最高的感知质量。';
	@override String get mode_b_hq => '适用于轻微模糊或因缩放产生的振铃效应的动漫。可以有效减少振铃和锯齿。';
	@override String get mode_c_hq => '适用于几乎没有瑕疵的高质量片源（如原生1080p的动画电影或壁纸）。降噪并提供最高的PSNR。';
	@override String get mode_a_a_hq => 'Mode A的强化版，提供极致的感知质量，能重建几乎所有退化的线条。可能产生过度锐化或振铃。';
	@override String get mode_b_b_hq => 'Mode B的强化版，提供更高的感知质量，进一步优化线条和减少瑕疵。';
	@override String get mode_c_a_hq => 'Mode C的感知质量增强版，在保持高PSNR的同时尝试重建一些线条细节。';
	@override String get mode_a_fast => 'Mode A的快速版本，平衡了质量与性能，适用于大多数1080p动漫。';
	@override String get mode_b_fast => 'Mode B的快速版本，用于处理轻微瑕疵和振铃，性能开销较低。';
	@override String get mode_c_fast => 'Mode C的快速版本，适用于高质量片源的快速降噪和放大。';
	@override String get mode_a_a_fast => 'Mode A+A的快速版本，在性能有限的设备上追求更高的感知质量。';
	@override String get mode_b_b_fast => 'Mode B+B的快速版本，为性能有限的设备提供增强的线条修复和瑕疵处理。';
	@override String get mode_c_a_fast => 'Mode C+A的快速版本，在快速处理高质量片源的同时，进行轻度的线条修复。';
	@override String get upscale_only_s => '仅使用最快的CNN模型进行x2放大，无修复和降噪，性能开销最低。';
	@override String get upscale_deblur_fast => '使用快速的非CNN算法进行放大和去模糊，效果优于传统算法，性能开销很低。';
	@override String get restore_s_only => '仅使用最快的CNN模型修复画面瑕疵，不进行放大。适用于原生分辨率播放，但希望改善画质的情况。';
	@override String get denoise_bilateral_fast => '使用传统的双边滤波器进行降噪，速度极快，适用于处理轻微噪点。';
	@override String get upscale_non_cnn => '使用快速的传统算法进行放大，性能开销极低，效果优于播放器自带算法。';
	@override String get mode_a_fast_darken => 'Mode A (Fast) + 线条加深，在快速模式A的基础上增加线条加深效果，使线条更突出，风格化处理。';
	@override String get mode_a_hq_thin => 'Mode A (HQ) + 线条细化，在高质量模式A的基础上增加线条细化效果，让画面看起来更精致。';
}

// Path: anime4k.presetNames
class _TranslationsAnime4kPresetNamesZhCn extends TranslationsAnime4kPresetNamesEn {
	_TranslationsAnime4kPresetNamesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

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
	@override String get restore_s_only => '修复 (超快)';
	@override String get denoise_bilateral_fast => '双边降噪 (极快)';
	@override String get upscale_non_cnn => '非CNN放大 (极快)';
	@override String get mode_a_fast_darken => 'Mode A (Fast) + 线条加深';
	@override String get mode_a_hq_thin => 'Mode A (HQ) + 线条细化';
}

// Path: localMedia.browse
class _TranslationsLocalMediaBrowseZhCn extends TranslationsLocalMediaBrowseEn {
	_TranslationsLocalMediaBrowseZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pinnedSection => '常用目录';
	@override String get sourcesSection => '文件夹';
	@override String get pin => '设为常用';
	@override String get unpin => '取消常用';
	@override String get pinned => '已设为常用目录';
	@override String get unpinned => '已取消常用';
	@override String folderCount({required Object count}) => '${count} 个文件夹';
	@override String videoCount({required Object count}) => '${count} 个视频';
	@override String imageCount({required Object count}) => '${count} 张图片';
	@override String get emptyFolder => '这个文件夹是空的';
	@override String get videosSection => '视频';
	@override String get imagesSection => '图片';
	@override String get galleriesSection => '图库';
	@override String get filterAll => '全部';
	@override String get searchInFolder => '在这个文件夹里搜索';
	@override String get searchHint => '按名称搜索';
	@override String get clearSearch => '清除搜索';
	@override String searchNoResult({required Object query}) => '没有匹配「${query}」的内容';
	@override String viewAllFolders({required Object count}) => '查看全部 ${count} 个文件夹';
	@override String viewAllVideos({required Object count}) => '查看全部 ${count} 个视频';
	@override String viewAllImages({required Object count}) => '查看全部 ${count} 张图片';
	@override String viewAllGalleries({required Object count}) => '查看全部 ${count} 个图库';
	@override String get location => '位置';
	@override String get sourceMissing => '这个来源已经不在了';
	@override String get notScannedYet => '还没扫描过这个文件夹';
	@override String get scanning => '正在读取这个文件夹…';
	@override String get deleteFileTitle => '删除这个文件？';
	@override String deleteFileBody({required Object name}) => '「${name}」会从这台设备上真的被删掉，不能撤销。';
	@override String get hideFolder => '隐藏此文件夹';
	@override String get unhideFolder => '取消隐藏';
	@override String get showHiddenFolders => '显示隐藏的文件夹';
	@override String get includeDotFolders => '扫描 . 开头的文件夹';
	@override String get dotFoldersIncluded => '开始扫描 . 开头的文件夹';
	@override String get dotFoldersExcluded => '不再扫描 . 开头的文件夹';
	@override String get showDotFolders => '显示 . 开头的文件夹';
	@override String dotFoldersSkipped({required Object count}) => '这里还有 ${count} 个以 . 开头的文件夹没有扫描';
	@override String get scanDotFoldersAction => '为此来源开启';
	@override String get otherAppsPrivateNotice => 'Android 11 起，系统不允许任何应用读取其他应用在 Android/data、Android/obb 里的文件，本应用也无法绕过。请在原应用里把视频下载或导出到 Download 等公共目录，再把那个文件夹添加进来。边看边缓存的数据通常是分片，即使读到也无法播放。';
	@override String get folderHidden => '已隐藏，扫描也会跳过它';
	@override String get folderUnhidden => '已取消隐藏';
	@override String get hiddenFolderBadge => '已隐藏';
	@override String get deleteFolder => '删除文件夹';
	@override String get deleteFolderTitle => '删除这个文件夹？';
	@override String deleteFolderBody({required Object name}) => '「${name}」连同里面的所有内容都会从这台设备上真的被删掉，不能撤销。';
	@override String get deleteFolderIncludesOthers => '里面的其它文件也会一并删掉';
	@override String get folderDeleted => '已删除文件夹';
	@override String get deleteFolderFailed => '删除失败，可能没有权限，或里面的文件正被占用';
	@override String get deleteGalleryTitle => '删除这个图库？';
	@override String deleteGalleryBody({required Object name}) => '「${name}」的下载记录和本地图片文件都会被删除，不能撤销。';
	@override String get galleryResourceMissing => '本地资源已不存在，已清理该记录';
	@override String get viewDownloadDetail => '查看下载详情';
	@override String get viewOnlineGallery => '在网页中查看';
	@override String get pickFolderTitle => '选择文件夹';
	@override String get useThisFolder => '使用这个文件夹';
	@override String get noSubfolders => '这里没有子文件夹';
	@override String get storageRoot => '设备存储';
	@override String get homeFolder => '个人文件夹';
	@override String get filesystemRoot => '根目录';
	@override String get folderUnreadable => '这个文件夹读不动';
	@override String get setCover => '设置封面';
	@override String get setAsFolderCover => '设为文件夹封面';
	@override String get folderCoverSet => '已设为文件夹封面';
	@override String get setFolderCoverPick => '设为封面…';
	@override String get restoreAutoCover => '恢复自动封面';
	@override String get autoCoverRestored => '已恢复自动封面';
	@override String get rescanFolder => '重新扫描此目录';
	@override String get coverPickerTitle => '挑一帧做封面';
	@override String get folderCoverPickerTitle => '选择封面';
	@override String get coverPickerEmpty => '这个目录里还没有可用的图片。视频的缩略图可能还在后台生成，稍后再来看看。';
	@override String get coverSaved => '封面已更新';
	@override String get coverSaveFailed => '封面保存失败';
	@override String get coverUnavailable => '这个文件读不出画面';
	@override String get deleted => '已删除';
	@override String get deleteFailed => '删除失败，文件可能正被占用或没有权限';
	@override String get openFolder => '打开';
	@override String get favorite => '精选';
	@override String get unfavorite => '取消精选';
	@override String get favorited => '已加入精选';
	@override String get unfavorited => '已取消精选';
	@override String get sortBy => '排序方式';
	@override String get sortAscending => '升序';
	@override String get sortDescending => '降序';
	@override String get sortFieldName => '文件名';
	@override String get sortFieldModified => '修改日期';
	@override String get sortFieldDuration => '时长';
	@override String get sortFieldSize => '文件大小';
	@override String get sortFieldResolution => '分辨率';
	@override String get sortFieldFileType => '文件类型';
	@override String get sortFieldFps => '帧率';
	@override String get sortFieldFavorited => '精选时间';
	@override String get emptyAllVideos => '还没有扫描到视频。到「文件目录」里添加一个文件夹试试。';
	@override String get emptyAllImages => '还没有扫描到图片。到「文件目录」里添加一个文件夹试试。';
	@override String get emptyFavorites => '还没有精选。在视频的「⋮」菜单里可以把它加进来。';
	@override String get emptyPinned => '还没有常用目录。在「文件目录」里长按一个文件夹，选「设为常用」。';
	@override String get emptyDownloadedVideos => '还没有下载完成的视频。';
	@override String get emptyDownloadedGalleries => '还没有下载完成的图库。';
	@override String get folderInfo => '文件夹信息';
	@override String get folderInfoName => '名称';
	@override String get folderInfoPath => '路径';
	@override String get folderInfoSource => '所属来源';
	@override String get folderInfoContents => '内容';
	@override String get folderInfoSize => '占用空间';
	@override String get folderInfoScannedAt => '最近扫描';
	@override String get folderInfoNeverScanned => '还没扫描过';
	@override String get folderInfoNoPath => '这个来源没有可打开的目录';
	@override String get copyPath => '复制路径';
	@override String get pathCopied => '路径已复制';
}

// Path: localMedia.itemInfoLabels
class _TranslationsLocalMediaItemInfoLabelsZhCn extends TranslationsLocalMediaItemInfoLabelsEn {
	_TranslationsLocalMediaItemInfoLabelsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get size => '大小';
	@override String get resolution => '分辨率';
	@override String get duration => '时长';
	@override String get modified => '修改时间';
	@override String get lastPlayed => '上次播放';
	@override String get neverPlayed => '还没看过';
	@override String get completed => '已看完';
}

// Path: localMedia.missing
class _TranslationsLocalMediaMissingZhCn extends TranslationsLocalMediaMissingEn {
	_TranslationsLocalMediaMissingZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '找不到这个文件';
	@override String get rescanFolder => '重新扫描文件夹';
	@override String get relistNas => '重新列这个文件夹';
	@override String get removeFromList => '从列表移除';
	@override String get removed => '已从列表移除，磁盘上的文件没有改动';
	@override String get found => '找到了';
	@override String nasGone({required Object name}) => 'NAS 上已经找不到「${name}」：可能被删除、移动或改了名。重新列一遍这个文件夹，就能看到它现在的样子。';
}

// Path: localMedia.webdav
class _TranslationsLocalMediaWebdavZhCn extends TranslationsLocalMediaWebdavEn {
	_TranslationsLocalMediaWebdavZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get addNas => '连接 NAS（WebDAV）';
	@override String get connectTitle => '连接 NAS';
	@override String get editTitle => '重新登录 NAS';
	@override String get hint => '在 NAS 管理页开启 WebDAV 服务后，填入它的地址和账号。';
	@override String get address => '地址';
	@override String get addressHint => '例如 192.168.1.10:5005';
	@override String get username => '用户名';
	@override String get password => '密码';
	@override String get displayName => '名称（可选）';
	@override String get connect => '连接';
	@override String get invalidAddress => '地址格式不对';
	@override String get errorAuth => '用户名或密码不对';
	@override String get errorUnreachable => '连不上服务器：检查地址和端口，以及设备和 NAS 是否在同一网络';
	@override String get errorNotWebdav => '这个地址不是 WebDAV 服务';
	@override String errorGeneric({required Object code}) => '连接失败（${code}）';
	@override String get errorCredUnreadable => '读取已保存的密码失败，请稍后重试';
	@override String get certTitle => '信任这个服务器？';
	@override String get certBody => '服务器的证书不受系统信任（NAS 自签证书常见这种情况）。请确认下面的指纹与 NAS 管理页显示的一致：';
	@override String get certChangedBody => '这个服务器的证书和上次信任的不一样。如果你没有更换过 NAS 的证书，可能有人在冒充它，请不要继续。';
	@override String get trust => '信任';
	@override String get pickRootTitle => '选择要添加的文件夹';
	@override String get serverRoot => '根目录';
	@override String get alreadyAdded => '这个 NAS 文件夹已经添加过了';
	@override String get relogin => '重新登录';
	@override String get stateAuthFailed => '需要重新登录';
	@override String get stateCertUntrusted => '服务器证书已变化';
	@override String get stateUnreachable => '连不上 NAS';
	@override String get stateCredUnreadable => '读取密码失败';
	@override String get connected => '已连接';
	@override String get errorForbidden => '这个账号没有 WebDAV 访问权限：请在 NAS 的 WebDAV 设置里给它开权限';
	@override String get errorTls => '安全连接失败：检查地址开头的 http:// 或 https:// 与 NAS 设置是否一致';
	@override String get errorTryHttps => '如果 NAS 只开了 HTTPS，请在地址前加上 https://';
	@override String get previousStep => '上一步';
	@override String get bannerUnreachable => '连不上 NAS，下面是上次看到的内容';
	@override String get bannerAuthFailed => '登录已失效，重新登录后才能看到最新内容';
	@override String get bannerCertUntrusted => 'NAS 的证书变了，确认之后才能继续';
	@override String get bannerCredUnreadable => '读取保存的密码失败，重新登录一次即可';
}

// Path: frameInterp.status
class _TranslationsFrameInterpStatusZhCn extends TranslationsFrameInterpStatusEn {
	_TranslationsFrameInterpStatusZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pending => '排队中';
	@override String get running => '处理中';
	@override String get completed => '已完成';
	@override String get failed => '失败';
	@override String get cancelled => '已取消';
}

// Path: frameInterp.actions
class _TranslationsFrameInterpActionsZhCn extends TranslationsFrameInterpActionsEn {
	_TranslationsFrameInterpActionsZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get play => '播放';
	@override String get cancel => '取消';
	@override String get retry => '重试';
	@override String get delete => '删除记录';
	@override String get revealInFolder => '在文件夹中显示';
}

// Path: frameInterp.confirm
class _TranslationsFrameInterpConfirmZhCn extends TranslationsFrameInterpConfirmEn {
	_TranslationsFrameInterpConfirmZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get cancelTitle => '取消这个任务？';
	@override String get cancelContent => '已处理的进度会丢失，之后可以从头重试。';
	@override String get deleteTitle => '删除这条记录？';
	@override String get deleteContent => '原视频不受影响。';
	@override String get deleteOutput => '同时删除补帧文件';
	@override String get clearTitle => '清除已结束的记录？';
	@override String get clearContent => '补帧文件保留在磁盘上，只移除记录。';
	@override String get enqueueTitle => '加入补帧？';
	@override String get enqueueAction => '开始补帧';
	@override String get fpsUnit => '帧/秒';
	@override String get saveNote => '另存为新文件，原视频保留不动';
	@override String get resetTitle => '暂不支持断点续传，以下情况会从头开始：';
	@override String get resetBackground => '切到其他应用或锁屏';
	@override String get resetClosed => '关闭应用，或应用被系统清理';
}

// Path: frameInterp.toast
class _TranslationsFrameInterpToastZhCn extends TranslationsFrameInterpToastEn {
	_TranslationsFrameInterpToastZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get queued => '已加入补帧队列';
	@override String completed({required Object title}) => '补帧完成：${title}';
	@override String failed({required Object title}) => '补帧失败：${title}';
}

// Path: frameInterp.reject
class _TranslationsFrameInterpRejectZhCn extends TranslationsFrameInterpRejectEn {
	_TranslationsFrameInterpRejectZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get sourceMissing => '视频文件已不存在';
	@override String get alreadyInterpolated => '这已经是补帧后的视频';
	@override String get alreadyQueued => '该视频已在补帧队列中';
	@override String get alreadyDone => '该视频已有补帧版本';
	@override String get hdr => '暂不支持 HDR 视频';
	@override String get resolutionTooLarge => '分辨率过高，无法补帧';
	@override String get unreadable => '无法读取该视频';
	@override String get noGpu => '未检测到可用的显卡（需要支持 Vulkan）';
}

// Path: frameInterp.error
class _TranslationsFrameInterpErrorZhCn extends TranslationsFrameInterpErrorEn {
	_TranslationsFrameInterpErrorZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get unknown => '出了点问题';
	@override String get openInput => '无法打开视频';
	@override String get noVideo => '文件里没有视频轨';
	@override String get decoder => '视频解码失败';
	@override String get hdrUnsupported => '暂不支持 HDR 视频';
	@override String get noGpu => '未检测到可用的显卡';
	@override String get model => '补帧模型加载失败，可尝试重新安装组件';
	@override String get encoder => '没有可用的视频编码器';
	@override String get openOutput => '无法创建输出文件';
	@override String get write => '写入失败，可能是磁盘空间不足';
	@override String get interpolate => '处理失败，可能是显存不足';
	@override String get componentUnavailable => '补帧组件不可用';
	@override String get interrupted => '应用关闭导致任务中断';
	@override String get finalizeFailed => '成品文件保存失败';
	@override String get sourceMissing => '视频文件已不存在';
	@override String get backgrounded => '应用切到了后台，回到前台后会自动重新开始';
	@override String get remoteUnreachable => '连不上处理补帧的电脑';
	@override String get remoteUnauthorized => '电脑已撤销配对，请重新配对';
	@override String get remoteRejected => '电脑没能处理这个视频';
	@override String get remoteCancelled => '在电脑上被取消了';
}

// Path: frameInterp.notification
class _TranslationsFrameInterpNotificationZhCn extends TranslationsFrameInterpNotificationEn {
	_TranslationsFrameInterpNotificationZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '正在补帧';
	@override String titleWithQueue({required Object count}) => '正在补帧 · ${count} 个排队';
	@override String get waiting => '等待开始';
}

// Path: frameInterp.component
class _TranslationsFrameInterpComponentZhCn extends TranslationsFrameInterpComponentEn {
	_TranslationsFrameInterpComponentZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get unsupported => '此设备暂不支持补帧';
}

// Path: frameInterp.remote
class _TranslationsFrameInterpRemoteZhCn extends TranslationsFrameInterpRemoteEn {
	_TranslationsFrameInterpRemoteZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get entry => '交给电脑补帧';
	@override String get title => '局域网补帧';
	@override String get preferRemote => '补帧交给电脑';
	@override String get unpair => '取消配对';
	@override String unpairConfirm({required Object name}) => '取消与「${name}」的配对？之后的补帧会在本机处理。';
	@override String get myComputer => '我的电脑';
	@override String get address => '地址';
	@override String get nearby => '附近的电脑';
	@override String get manualAdd => '手动输入地址';
	@override String get addressHint => '例如 192.168.1.5:47821';
	@override String get addressInvalid => '地址格式不对';
	@override String get probeFailed => '这个地址上没有找到补帧服务';
	@override String get pairTooMany => '试错次数太多，请稍等片刻，用电脑上新的配对码再试';
	@override String get pairUnreachable => '连不上这台电脑';
	@override String get pairError => '配对失败';
	@override String get hostTitle => '局域网补帧服务';
	@override String hostStartFailed({required Object error}) => '服务没能启动：${error}';
	@override String get pairingCode => '配对码';
	@override String get firewallHint => '手机搜不到这台电脑时，检查系统防火墙是否放行了本应用，或在手机上手动输入上面的地址。';
	@override String get pairedDevices => '已配对的手机';
	@override String get revoke => '撤销';
	@override String revokeConfirm({required Object name}) => '撤销后「${name}」不能再把补帧交给这台电脑，需要重新配对。';
	@override String get thisDevice => '本机';
	@override String get online => '在线';
	@override String get offline => '连不上';
	@override String get troubleshoot => '搜不到电脑？';
	@override String get checkSameWifi => '手机和电脑连同一个 Wi-Fi';
	@override String get checkVpn => '关掉手机上的 VPN 或代理';
	@override String get checkFirewall => '电脑防火墙放行本应用';
	@override String get checkRouter => '路由器没开 AP 隔离，不是访客网络';
	@override String pairedAt({required Object time}) => '配对于 ${time}';
	@override String get copyAddress => '复制地址';
	@override String get firstUseHostTitle => '让手机也能用这台电脑补帧？';
	@override String get firstUseHostBody => '打开「局域网补帧服务」后，同一 Wi-Fi 下的手机可以把补帧交给这台电脑来算，比在手机上快得多。之后可以在「设置 › 局域网补帧」里随时关掉。';
	@override String get firstUseHostAction => '打开服务';
	@override String get firstUseNotNow => '暂不';
	@override String get firstUseClientTitle => '交给电脑补帧？';
	@override String get firstUseClientBody => '在手机上补帧很慢，一段视频可能要算很久。如果同一 Wi-Fi 下有一台装了本应用的电脑，可以让它来算。';
	@override String get firstUseClientLocal => '在手机上补帧';
	@override String get firstUseClientConnect => '连接电脑';
	@override String get checkDesktopService => '在电脑上打开本应用，进入「设置 › 局域网补帧」，打开「局域网补帧服务」';
	@override String get hostHelpTitle => '这个页面是做什么的？';
	@override String get hostHelpWhat => '让同一个 Wi-Fi 下的手机把补帧任务交给这台电脑：电脑算得快，手机不发烫也不耗电。';
	@override String get hostHelpStep1 => '在这里打开「局域网补帧服务」';
	@override String get hostHelpStep2 => '在手机上进入「设置 › 局域网补帧」，点这台电脑，输入这里显示的配对码';
	@override String get hostHelpStep3 => '之后手机发起的补帧会在这台电脑上跑，完成后手机自动取回成品';
	@override String get hostHelpKeepOpen => '处理期间让本应用保持运行；手机和电脑要连同一个 Wi-Fi';
	@override String fromDevice({required Object name}) => '来自 ${name}';
	@override String uploading({required Object percent}) => '正在传到电脑 · ${percent}%';
	@override String queued({required Object count}) => '在电脑上排队 · 前面还有 ${count} 个';
	@override String get remotePreparing => '电脑准备中…';
	@override String processing({required Object percent, required Object speed}) => '电脑处理中 · ${percent}% · ${speed} 帧/秒';
	@override String downloading({required Object percent}) => '正在取回 · ${percent}%';
}

// Path: tagPicker.home
class _TranslationsTagPickerHomeZhCn extends TranslationsTagPickerHomeEn {
	_TranslationsTagPickerHomeZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get pool => '常用';
	@override String get recent => '最近';
	@override String get used => '用过';
	@override String get sens => '敏感';
	@override String get folderTop => '夹内标签';
	@override String get hot => '热门';
	@override String get mine => '我的常用';
}

// Path: tagPicker.work
class _TranslationsTagPickerWorkZhCn extends TranslationsTagPickerWorkEn {
	_TranslationsTagPickerWorkZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get characters => '角色';
	@override String get sequels => '分部 · 续作';
	@override String get others => '其他';
}

// Path: tagPicker.display
class _TranslationsTagPickerDisplayZhCn extends TranslationsTagPickerDisplayEn {
	_TranslationsTagPickerDisplayZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get actions => '标签操作';
	@override String get watch => '看视频';
	@override String get favorite => '常用';
	@override String get block => '屏蔽';
	@override String get copy => '复制';
	@override String watchTag({required Object name}) => '看「${name}」的视频';
	@override String get addFavorite => '加入常用';
	@override String get removeFavorite => '移出常用';
	@override String get blockTag => '屏蔽这个标签';
	@override String get copyId => '复制原名';
	@override String copied({required Object id}) => '已复制 ${id}';
}

// Path: tagPicker.manage
class _TranslationsTagPickerManageZhCn extends TranslationsTagPickerManageEn {
	_TranslationsTagPickerManageZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get blockTitle => '屏蔽标签';
	@override String get add => '加入';
	@override String get replaceTitle => '换一个标签';
	@override String get replace => '替换';
	@override String get details => '详情';
	@override String get unblockTag => '取消屏蔽这个标签';
}

// Path: settings.downloadSettings.pathTemplateEditor
class _TranslationsSettingsDownloadSettingsPathTemplateEditorZhCn extends TranslationsSettingsDownloadSettingsPathTemplateEditorEn {
	_TranslationsSettingsDownloadSettingsPathTemplateEditorZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '路径模板';
	@override String get subtitle => '给下载的文件自动分文件夹';
	@override String get tabVideo => '视频';
	@override String get tabGallery => '图库';
	@override String get tabImage => '单张图片';
	@override String get previewLabel => '预览 · 清洗后的真实落盘结果';
	@override String get galleryPreviewLabel => '预览 · 图库模板 = 文件夹名（内部图片按 ID 命名）';
	@override String get addFolder => '添加一层文件夹';
	@override String get folderCapReached => '已达文件夹层数上限';
	@override String get folderSegmentHint => '%authorcache、变量或固定文本';
	@override String get fileSegmentHint => '如 %title_%quality';
	@override String videoCapNote({required Object max}) => '扩展名（.mp4）会自动添加 · 段内输入 / 自动拆为两层 · 最多 ${max} 层文件夹';
	@override String imageCapNote({required Object max}) => '原扩展名会自动添加 · 段内输入 / 自动拆为两层 · 最多 ${max} 层文件夹';
	@override String galleryCapNote({required Object max}) => '图库模板全部为文件夹段，最多 ${max} 层 · 内部图片沿用 图片ID.扩展名';
	@override String get trayHint => '点按插入到当前焦点段 · 长按查看说明';
	@override String get emptySegment => '空段';
	@override String get emptySegmentSaveBlocked => '无法保存：存在空段，请删除或填入内容';
	@override String get tooManySegmentsSaveBlocked => '无法保存：路径段数超过上限（最多 4 段），请合并或删减';
	@override String get templateInvalidSaveBlocked => '无法保存：模板含非法字符或格式无效';
	@override String get variableInserted => '变量已插入';
	@override String get savedToast => '已保存 · 只影响之后的新下载';
	@override String get trayCategoryContent => '内容';
	@override String get trayCategoryAuthor => '作者';
	@override String get trayCategoryTime => '时间';
	@override String get chipTitletext => '纯文本标题';
	@override String get chipAuthorcache => '作者名·固定';
	@override String get chipDate => '日期';
	@override String get chipTime => '时间';
	@override String get chipDatetime => '日期时间';
	@override String get chipCount => '序号';
}

// Path: videoDetail.gestureGuide.quest
class _TranslationsVideoDetailGestureGuideQuestZhCn extends TranslationsVideoDetailGestureGuideQuestEn {
	_TranslationsVideoDetailGestureGuideQuestZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '熟悉你的 Quest 操作';
	@override String get intro => '看看手柄上的哪个键会做什么，再回到你的空间里试一试。';
	@override String get videoTab => '空间视频';
	@override String get galleryTab => '空间图库';
	@override String get scopeNote => '适用于 Quest 空间中的幕布与窗口。可随时从播放器设置重新打开。';
	@override String get catalog => '选择一个操作';
	@override String lessonCount({required Object current, required Object total}) => '${current} / ${total}';
	@override String get previous => '上一个';
	@override String get next => '下一个操作';
	@override String get replay => '重播示范';
	@override String get pauseDemo => '暂停示范';
	@override String get resumeDemo => '继续示范';
	@override String get looping => '操作示范';
	@override String get still => '静态示意';
	@override String get done => '知道了，继续';
	@override String get leftController => '左手';
	@override String get rightController => '右手';
	@override String get trigger => '食指扳机';
	@override String get grip => '侧握键';
	@override String get bothGrips => '双手侧握键';
	@override String get stick => '摇杆';
	@override String get handTracking => '手势追踪';
	@override String get ready => '准备';
	@override String get press => '按下';
	@override String get hold => '保持';
	@override String get release => '松开';
	@override String get result => '查看效果';
	@override String get pinch => '捏合';
	@override String get selectTitle => '用射线点选';
	@override String get selectBody => '将射线对准按钮，轻扣并松开食指扳机即可选择。控制面板上的播放、设置和滑块都可以这样操作。';
	@override String get selectHint => '食指扳机在圆盘背面；手柄内侧的侧握键用于抓取窗口。';
	@override String get panelTitle => '唤出或收起面板';
	@override String get panelBody => '将射线移到控制面板外，轻扣并松开食指扳机，切换面板的显示状态。用手时，在面板外轻捏一下也可以。';
	@override String get panelHint => '短按后松开即可。按住拖动是在操作画面或窗口，不会切换面板。';
	@override String get playTitle => '播放与暂停';
	@override String get playBody => '射线离开控制面板后，按右手 A 或左手 X，切换视频播放与暂停。也可以直接点控制面板上的播放按钮。';
	@override String get playHint => '这是默认快捷键，可在空间播放器设置中关闭。射线停在面板上时，按键优先操作面板。';
	@override String get seekTitle => '用摇杆调整进度';
	@override String get seekBody => '任一摇杆向左或向右轻拨一次，后退或快进 5 秒。持续推住会逐渐加速，预览目标时间，松开摇杆后才跳转。';
	@override String get seekHint => '操作这只摇杆时，让它的射线离开控制面板；指向面板时摇杆会滚动面板。';
	@override String get browseTitle => '用摇杆翻阅图库';
	@override String get browseBody => '任一摇杆向左或向右拨动，查看上一项或下一项，按住可连续翻阅。也可以用射线点选胶片条中的缩略图。';
	@override String get browseHint => '图库中的视频也按“项”翻阅。射线指向控制面板时，摇杆用于滚动面板。';
	@override String get swipeTitle => '按住画面，横拖翻页';
	@override String get swipeBody => '对准大图，按住食指扳机向左拖动，出现翻页提示后松开，进入下一项；向右拖则返回上一项。捏合拖动也可以。';
	@override String get swipeHint => '图片在 1× 时才能横拖翻页，图库里的视频也支持。拖动时舞台保持原位，松开才换图。';
	@override String get zoomTitle => '放大图片细节';
	@override String get zoomBody => '对准图片中想看的位置，按住食指扳机，再向上推摇杆放大，向下推缩小。缩放以射线按下的位置为中心。';
	@override String get zoomHint => '只放大图片内容，窗口大小不变。未按住图片时，摇杆上下调整的是观看距离。';
	@override String get panTitle => '移动细节与还原';
	@override String get panBody => '图片放大后，按住食指扳机拖动可查看其他部分。双击图片可在 2.5× 放大和还原之间切换，手势追踪下也可快速捏合两次。';
	@override String get panHint => '放大状态下，拖动用于平移；还原到 1× 后，横拖才会翻页。';
	@override String get slideshowTitle => '自动播放图库';
	@override String get slideshowBody => '看图片时，按 A / X 开始或暂停幻灯片；在控制面板中选择 3、5、10 或 20 秒的间隔，也可切换标准画质或原图。';
	@override String get slideshowHint => '遇到图库中的视频时，A / X 控制这段视频的播放与暂停。快捷键需在设置中保持开启。';
	@override String get moveTitle => '抓起并移动幕布';
	@override String get moveBody => '按住手柄内侧的侧握键，移动手柄，把幕布放到舒服的位置，再松开。观看时不必瞄准幕布即可抓起它。';
	@override String get moveHint => '瞄准应用窗口或控制面板时，会优先抓取那块窗口。全景视频用抓握调整朝向。';
	@override String get scaleTitle => '双手改变幕布大小';
	@override String get scaleBody => '同时按住两只手柄的侧握键，双手拉开放大，靠拢缩小。手势追踪时，也可双手同时捏住后拉开或靠拢。';
	@override String get scaleHint => '适用于平面或弧形幕布，图库舞台也支持。让射线离开控制面板；这会改变整块幕布的大小。';
	@override String get distanceTitle => '调整观看距离';
	@override String get distanceBody => '摇杆向上推远，向下拉近。抓着某块窗口时，摇杆上下会调整那块窗口的距离。音量请在控制面板中调节。';
	@override String get distanceHint => '射线要离开控制面板。图库中按住图片再推摇杆会改为缩放细节；全景视频调整的是观看视野。';
	@override String get resizeTitle => '拖动窗边与窗角';
	@override String get resizeBody => '射线靠近窗边时会亮起边框。对准边缘，按住扳机或捏合可移动窗口；对准角落，按住拖动可改变大小。';
	@override String get resizeHint => '应用窗口、控制面板和幕布使用同一套操作。应用窗口可调整宽高，幕布保持画面比例。';
	@override String get navigationTitle => '返回与空间设置';
	@override String get navigationBody => 'B / Y 每次返回一层：先关浮层或返回面板主页，再收起面板，最后回到应用。左手 Menu 键可直接唤出空间设置。';
	@override String get navigationHint => '右手 Meta 键由系统处理。使用系统回正可把视线前方重新设为中心，保留幕布大小和距离。';
	@override String get handsTitle => '放下手柄，用手操作';
	@override String get handsBody => '开启手势追踪后，用系统射线瞄准按钮，食指与拇指捏合并松开即可选择。播放、进度和图库翻页都可通过控制面板操作。';
	@override String get handsHint => '轻捏面板外可切换面板显隐；捏住窗边可移动，捏住窗角可缩放，双手捏住拉开可放大幕布。';
}

// Path: videoDetail.cast.deviceTypes
class _TranslationsVideoDetailCastDeviceTypesZhCn extends TranslationsVideoDetailCastDeviceTypesEn {
	_TranslationsVideoDetailCastDeviceTypesZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get mediaRenderer => '媒体播放器';
	@override String get mediaServer => '媒体服务器';
	@override String get internetGatewayDevice => '路由器';
	@override String get basicDevice => '基础设备';
	@override String get dimmableLight => '智能灯';
	@override String get wlanAccessPoint => '无线接入点';
	@override String get wlanConnectionDevice => '无线连接设备';
	@override String get printer => '打印机';
	@override String get scanner => '扫描仪';
	@override String get digitalSecurityCamera => '摄像头';
	@override String get unknownDevice => '未知设备';
}

// Path: videoDetail.cast.dlnaCastSheet
class _TranslationsVideoDetailCastDlnaCastSheetZhCn extends TranslationsVideoDetailCastDlnaCastSheetEn {
	_TranslationsVideoDetailCastDlnaCastSheetZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get title => '远程投屏';
	@override String get close => '关闭';
	@override String get searchingDevices => '正在搜索设备...';
	@override String get searchPrompt => '点击搜索按钮重新搜索投屏设备';
	@override String get searching => '搜索中';
	@override String get searchAgain => '重新搜索';
	@override String get noDevicesFound => '未发现投屏设备\n请确保设备在同一网络下';
	@override String get searchingDevicesPrompt => '正在搜索设备，请稍候...';
	@override String get cast => '投屏';
	@override String connectedTo({required Object deviceName}) => '已连接到: ${deviceName}';
	@override String get notConnected => '未连接设备';
	@override String get stopCasting => '停止投屏';
	@override String searchFinished({required Object count}) => '搜索完成，找到 ${count} 台设备';
	@override String get protocolDlna => 'DLNA';
	@override String get protocolGoogleCast => 'Google Cast';
	@override String get addByIp => '手动添加';
	@override String get addByIpTitle => '手动添加设备';
	@override String get addByIpDesc => '输入电视或盒子的 IP 地址。一般在电视的「设置 → 网络 → 网络状态」里能看到。';
	@override String get addByIpHint => '例如 192.168.1.20';
	@override String get addByIpAction => '查找';
	@override String get addByIpInvalid => '地址格式不对，请输入类似 192.168.1.20 的 IPv4 地址';
	@override String addByIpNotFound({required Object host}) => '在 ${host} 上没有找到投屏设备';
	@override String get troubleshootTitle => '找不到你的设备？';
	@override String get troubleshoot => '· 手机（电脑）和电视要连同一个 Wi-Fi；访客网络、路由器开了「AP 隔离」都会搜不到\n· 开着 VPN／代理软件时可能搜不到，先关掉再试\n· 支持 DLNA 和 Google Cast（Chromecast）；不支持 Apple TV（AirPlay）和部分品牌的私有投屏协议，电视需打开 DLNA／多屏互动功能\n· 仍然没有？点「手动添加」输入电视的 IP';
	@override late final _TranslationsVideoDetailCastDlnaCastSheetFailureZhCn failure = _TranslationsVideoDetailCastDlnaCastSheetFailureZhCn._(_root);
}

// Path: videoDetail.cast.dlnaCastSheet.failure
class _TranslationsVideoDetailCastDlnaCastSheetFailureZhCn extends TranslationsVideoDetailCastDlnaCastSheetFailureEn {
	_TranslationsVideoDetailCastDlnaCastSheetFailureZhCn._(TranslationsZhCn root) : this._root = root, super.internal(root);

	final TranslationsZhCn _root; // ignore: unused_field

	// Translations
	@override String get unreachable => '连不上设备，请确认在同一个 Wi-Fi，并暂时关闭 VPN';
	@override String get timeout => '设备没有响应';
	@override String get mediaRejected => '设备无法播放这个视频（格式不支持或地址打不开）';
	@override String get deviceRejected => '设备拒绝了投屏指令';
}

/// The flat map containing all translations for locale <zh-CN>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on TranslationsZhCn {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'personalProfile.personalProfile' => '个人资料',
			'personalProfile.editPersonalProfile' => '编辑个人资料',
			'personalProfile.avatar' => '头像',
			'personalProfile.background' => '背景',
			'personalProfile.fetchUserProfileFailed' => ({required Object error}) => '获取用户信息失败: ${error}',
			'personalProfile.suggestedResolution' => ({required Object resolution, required Object size}) => '建议分辨率：${resolution}，文件大小 < ${size}',
			'personalProfile.supportedFormats' => ({required Object formats}) => '支持格式：${formats}',
			'personalProfile.premiumBenefit' => ({required Object type, required Object formats}) => '高级用户可以使用动态${type} (${formats})',
			'personalProfile.homepageBackground' => '个人主页背景',
			'personalProfile.basicInfo' => '基本信息',
			'personalProfile.nickname' => '昵称',
			'personalProfile.username' => '用户名',
			'personalProfile.copyUsername' => '复制用户名',
			'personalProfile.usernameCopied' => '已复制用户名',
			'personalProfile.personalIntroduction' => '个人简介',
			'personalProfile.noPersonalIntroduction' => '暂无个人简介',
			'personalProfile.clickToEdit' => '点击编辑',
			'personalProfile.privacySettings' => '隐私设置',
			'personalProfile.hideSensitiveContent' => '隐藏敏感内容',
			'personalProfile.hideSensitiveContentDesc' => '隐藏任何包含敏感标签的视频或图片。',
			'personalProfile.notificationSettings' => '通知设置',
			'personalProfile.contentCommentNotification' => '内容评论通知',
			'personalProfile.contentCommentNotificationDesc' => '有人评论您的内容时通知。',
			'personalProfile.commentReplyNotification' => '评论回复通知',
			'personalProfile.commentReplyNotificationDesc' => '有人回复您的评论时通知。',
			'personalProfile.mentionNotification' => '提及通知',
			'personalProfile.mentionNotificationDesc' => '有人在内容中提及您时通知。',
			'personalProfile.accountInfo' => '账号信息',
			'personalProfile.registrationTime' => '注册时间',
			'personalProfile.updateSettingsFailed' => ({required Object error}) => '更新设置失败: ${error}',
			'personalProfile.updateNotificationSettingsFailed' => ({required Object error}) => '更新通知设置失败: ${error}',
			'personalProfile.editNickname' => '修改昵称',
			'personalProfile.nicknameCannotBeEmpty' => '昵称不能为空',
			'personalProfile.changeSuccess' => '修改成功',
			'personalProfile.unsupportedFileFormat' => '不支持的文件格式',
			'personalProfile.fileTooLarge' => ({required Object size}) => '文件大小不能超过 ${size}',
			'personalProfile.uploadFailed' => '上传失败',
			'personalProfile.avatarUpdatedSuccessfully' => '头像更新成功',
			'personalProfile.updateAvatarFailed' => ({required Object error}) => '更新头像失败: ${error}',
			'personalProfile.backgroundUpdatedSuccessfully' => '背景更新成功',
			'personalProfile.updateBackgroundFailed' => ({required Object error}) => '更新背景失败: ${error}',
			'personalProfile.editPersonalIntroduction' => '修改个人简介',
			'personalProfile.enterPersonalIntroduction' => '请输入个人简介',
			'tutorial.specialFollowFeature' => '特别关注',
			'tutorial.specialFollowDescription' => '把常看的作者设为特别关注，就能从这里一键切过去，只看他的最新内容。',
			'tutorial.stepsTitle' => '三步添加',
			'tutorial.stepFollowAuthor' => '在作者的视频、图库或主页点「关注」。',
			'tutorial.stepPickSpecial' => '再点一下「已关注」，在弹出的菜单里选「特别关注」。',
			'tutorial.stepSwitchHere' => '回到订阅页，用上方的头像选择器切到这位作者。',
			'tutorial.specialFollowManagementTip' => '特别关注列表可在侧边抽屉 - 关注列表 - 特别关注中管理。',
			'tutorial.gotIt' => '知道了',
			'common.sort' => '排序',
			'common.filter' => '筛选',
			'common.appName' => 'Love Iwara',
			'common.ok' => '确定',
			'common.cancel' => '取消',
			'common.select' => '选择',
			'common.save' => '保存',
			'common.delete' => '删除',
			'common.visit' => '访问',
			'common.loading' => '加载中...',
			'common.scrollToTop' => '滚动到顶部',
			'common.privacyHint' => '隐私模式已开启，内容不予展示',
			'common.latest' => '最新',
			'common.likesCount' => '点赞数',
			'common.viewsCount' => '观看次数',
			'common.popular' => '受欢迎的',
			'common.trending' => '趋势',
			'common.commentList' => '评论列表',
			'common.sendComment' => '发表评论',
			'common.send' => '发表',
			'common.retry' => '重试',
			'common.premium' => '高级会员',
			'common.follower' => '粉丝',
			'common.friend' => '朋友',
			'common.video' => '视频',
			'common.following' => '关注',
			'common.expand' => '展开',
			'common.collapse' => '收起',
			'common.cancelFriendRequest' => '取消申请',
			'common.cancelSpecialFollow' => '取消特别关注',
			'common.addFriend' => '添加朋友',
			'common.removeFriend' => '解除朋友',
			'common.followed' => '已关注',
			'common.follow' => '关注',
			'common.unfollow' => '取消关注',
			'common.specialFollow' => '特别关注',
			'common.specialFollowed' => '已特别关注',
			'common.gallery' => '图库',
			'common.playlist' => '播放列表',
			'common.commentPostedSuccessfully' => '评论发表成功',
			'common.commentPostedFailed' => '评论发表失败',
			'common.success' => '成功',
			'common.commentDeletedSuccessfully' => '评论已删除',
			'common.commentUpdatedSuccessfully' => '评论已更新',
			'common.totalComments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '评论 ${n} 条', other: '评论 ${n} 条', ), 
			'common.writeYourCommentHere' => '在此输入评论...',
			'common.tmpNoReplies' => '暂无回复',
			'common.loadMore' => '加载更多',
			'common.loadingMore' => '正在加载更多...',
			'common.noMoreDatas' => '没有更多数据了',
			'common.selectTranslationLanguage' => '选择翻译语言',
			'common.translate' => '翻译',
			'common.translateFailedPleaseTryAgainLater' => '翻译失败，请稍后重试',
			'common.translationResult' => '翻译结果',
			'common.justNow' => '刚刚',
			'common.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}分钟前', other: '${n}分钟前', ), 
			'common.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}小时前', other: '${n}小时前', ), 
			'common.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n}天前', other: '${n}天前', ), 
			'common.editedAt' => ({required Object num}) => '${num}编辑',
			'common.editComment' => '编辑评论',
			'common.commentUpdated' => '评论已更新',
			'common.replyComment' => '回复评论',
			'common.reply' => '回复',
			'common.edit' => '编辑',
			'common.unknownUser' => '未知用户',
			'common.me' => '我',
			'common.author' => '作者',
			'common.admin' => '管理员',
			'common.viewReplies' => ({required Object num}) => '查看回复 (${num})',
			'common.hideReplies' => '隐藏回复',
			'common.confirmDelete' => '确认删除',
			'common.areYouSureYouWantToDeleteThisItem' => '确定要删除这条记录吗？',
			'common.tmpNoComments' => '暂无评论',
			'common.refresh' => '刷新',
			'common.back' => '返回',
			'common.tips' => '提示',
			'common.linkIsEmpty' => '链接地址为空',
			'common.linkCopiedToClipboard' => '链接地址已复制到剪贴板',
			'common.imageCopiedToClipboard' => '图片已复制到剪贴板',
			'common.copyImageFailed' => '复制图片失败',
			'common.mobileSaveImageIsUnderDevelopment' => '移动端的保存图片功能还在开发中',
			'common.imageSavedTo' => '图片已保存到',
			'common.saveImageFailed' => '保存图片失败',
			'common.close' => '关闭',
			'common.more' => '更多',
			'common.unknownError' => '未知错误',
			'common.moreFeaturesToBeDeveloped' => '更多功能待开发',
			'common.all' => '全部',
			'common.selectedRecords' => ({required Object num}) => '已选择 ${num} 条记录',
			'common.cancelSelectAll' => '取消全选',
			'common.selectAll' => '全选',
			'common.invertSelection' => '反选',
			'common.exitEditMode' => '退出编辑模式',
			'common.areYouSureYouWantToDeleteSelectedItems' => ({required Object num}) => '确定要删除选中的 ${num} 条记录吗？',
			'common.searchHistoryRecords' => '搜索历史记录...',
			'common.settings' => '设置',
			'common.subscriptions' => '订阅',
			'common.videoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 个视频', other: '${n} 个视频', ), 
			'common.share' => '分享',
			'common.areYouSureYouWantToShareThisPlaylist' => '要分享这个播放列表吗?',
			'common.editTitle' => '编辑标题',
			'common.editMode' => '编辑模式',
			'common.pleaseEnterNewTitle' => '请输入新标题',
			'common.createPlayList' => '创建播放列表',
			'common.create' => '创建',
			'common.checkNetworkSettings' => '检查网络设置',
			'common.general' => '大众的',
			'common.r18' => 'R18',
			'common.sensitive' => '敏感',
			'common.year' => '年份',
			'common.month' => '月份',
			'common.tag' => '标签',
			'common.private' => '私密',
			'common.noTitle' => '无标题',
			'common.search' => '搜索',
			'common.noContent' => '没有内容哦',
			'common.recording' => '记录中',
			'common.paused' => '已暂停',
			'common.clear' => '清除',
			'common.clearSelection' => '清空选择',
			'common.selectItemsToContinue' => '选择项目以继续',
			'common.andMoreItems' => ({required Object num}) => '还有 ${num} 项',
			'common.batchDelete' => '批量删除',
			'common.user' => '用户',
			'common.post' => '投稿',
			'common.seconds' => '秒',
			'common.comingSoon' => '敬请期待',
			'common.confirm' => '确认',
			'common.hour' => '时',
			'common.minute' => '分',
			'common.clickToRefresh' => '点击刷新',
			'common.history' => '历史记录',
			'common.favorites' => '最爱',
			'common.friends' => '好友',
			'common.playList' => '播放列表',
			'common.checkLicense' => '查看许可',
			'common.logout' => '退出登录',
			'common.fensi' => '粉丝',
			'common.accept' => '接受',
			'common.reject' => '拒绝',
			'common.clearAllHistory' => '清空所有历史记录',
			'common.clearAllHistoryConfirm' => '确定要清空所有历史记录吗？',
			'common.followingList' => '关注列表',
			'common.followersList' => '粉丝列表',
			'common.follows' => '关注',
			'common.fans' => '粉丝',
			'common.followsAndFans' => '关注与粉丝',
			'common.numViews' => '观看次数',
			'common.updatedAt' => '更新时间',
			'common.publishedAt' => '发布时间',
			'common.externalVideo' => '站外视频',
			'common.originalText' => '原文',
			'common.translatedTag' => '已翻译',
			'common.translationText' => '译文',
			'common.alreadyInTargetLanguage' => '已经是目标语言，无需翻译',
			'common.translatingShort' => '翻译中',
			'common.showOriginalText' => '显示原始文本',
			'common.showProcessedText' => '显示处理后文本',
			'common.preview' => '预览',
			'common.rules' => '规则',
			'common.agree' => '同意',
			'common.disagree' => '不同意',
			'common.agreeToRules' => '同意规则',
			'common.tapToReread' => '点击重读全文',
			'common.rulesRequiredHint' => '发表前需要先阅读并同意社区规则',
			'common.readAndAgree' => '阅读并同意',
			'common.markdownSyntaxHelp' => 'Markdown语法帮助',
			'common.previewContent' => '预览内容',
			'common.characterCount' => ({required Object current, required Object max}) => '${current}/${max}',
			'common.exceedsMaxLengthLimit' => ({required Object max}) => '超过最大长度限制 (${max})',
			'common.agreeToCommunityRules' => '同意社区规则',
			'common.createPost' => '创建投稿',
			'common.title' => '标题',
			'common.enterTitle' => '请输入标题',
			'common.content' => '内容',
			'common.enterContent' => '请输入内容',
			'common.writeYourContentHere' => '请输入内容...',
			'common.tagBlacklist' => '黑名单标签',
			'common.noData' => '没有数据',
			'common.tagLimit' => '标签上限',
			'common.enableFloatingButtons' => '启用浮动按钮',
			'common.disableFloatingButtons' => '禁用浮动按钮',
			'common.enabledFloatingButtons' => '已启用浮动按钮',
			'common.disabledFloatingButtons' => '已禁用浮动按钮',
			'common.pendingCommentCount' => '待审核评论',
			'common.joined' => ({required Object str}) => '加入于 ${str}',
			'common.lastSeenAt' => ({required Object str}) => '上次在线 ${str}',
			'common.download' => '下载',
			'common.selectQuality' => '选择画质',
			'common.videoQualitySource' => '原画',
			'common.selectImageQuality' => '选择清晰度',
			'common.imageQualityStandard' => '标清',
			'common.imageQualityOriginal' => '原画',
			'common.selectDateRange' => '选择日期范围',
			'common.selectDateRangeHint' => '选择日期范围，默认选择最近30天',
			'common.clearDateRange' => '清除日期范围',
			'common.deleteRecordsInDateRange' => '删除该时间范围内的记录',
			'common.deleteRecordsInDateRangeConfirm' => ({required Object num}) => '确定要删除该时间范围内的 ${num} 条历史记录吗？此操作不可恢复。',
			'common.noHistoryRecordsInRange' => '该时间范围内没有历史记录',
			'common.followSuccessClickAgainToSpecialFollow' => '已成功关注，再次点击以特别关注',
			'common.specialFollowTip' => '已加入特别关注，可在订阅页右上角的选择框中切换到TA，快速查看更新',
			'common.exitConfirmTip' => '确定要退出吗？',
			'common.error' => '错误',
			'common.taskRunning' => '任务正在进行中，请稍后再试。',
			'common.operationCancelled' => '操作已取消。',
			'common.unsavedChanges' => '您有未保存的更改',
			'common.specialFollowsManagementTip' => '拖动手柄可重新排序 • 点右侧按钮可移除',
			'common.specialFollowsManagement' => '特别关注管理',
			'common.removeSpecialFollow' => '移除特别关注',
			'common.removeSpecialFollowConfirm' => ({required Object name}) => '确定要将 ${name} 从特别关注中移除吗？',
			'common.noSpecialFollows' => '还没有特别关注的作者',
			'common.createTimeDesc' => '创建时间倒序',
			'common.createTimeAsc' => '创建时间正序',
			'common.pagination.totalItems' => ({required Object num}) => '共 ${num} 项',
			'common.pagination.jumpToPage' => '跳转到指定页面',
			'common.pagination.pleaseEnterPageNumber' => ({required Object max}) => '请输入页码 (1-${max})',
			'common.pagination.pageNumber' => '页码',
			'common.pagination.jump' => '跳转',
			'common.pagination.invalidPageNumber' => ({required Object max}) => '请输入有效页码 (1-${max})',
			'common.pagination.invalidInput' => '请输入有效页码',
			'common.pagination.waterfall' => '瀑布流',
			'common.pagination.pagination' => '分页',
			'common.notice' => '通知',
			'common.detail' => '详情',
			'common.parseExceptionDestopHint' => ' - 桌面端用户可以在设置中配置代理',
			'common.iwaraTags' => 'Iwara 标签',
			'common.tagInfo' => '标签信息',
			'common.tagOriginalKey' => '原始标签',
			'common.tagTranslation' => '译文',
			'common.copy' => '复制',
			'common.selectCopy' => '选择复制',
			'common.copiedToClipboard' => '已复制到剪贴板',
			'common.showOriginalTag' => '显示原始标签',
			'common.showTranslatedTag' => '显示译文',
			'common.tagTranslationFeedback' => '对翻译有疑问？点此反馈',
			'common.tagLocalizationGuideTitle' => '关于标签本地化',
			'common.tagLocalizationGuideContent' => '应用会把 Iwara 的原始标签（如 mother）显示为你当前语言的译名。\n\n• 搜索标签时，输入译名或原始标签都能匹配。\n• 长按 / 右键标签可查看并复制原始标签与译文。\n• 译名由社区维护，属尽力翻译，可能存在错误。',
			'common.likeThisVideo' => '喜欢这个视频的人',
			'common.likeThisGallery' => '喜欢这个图库的人',
			'common.operation' => '操作',
			'common.replies' => '回复',
			'common.externalLinkWarning' => '外部链接警告',
			'common.externalLinkWarningMessage' => '您即将打开一个非 iwara.tv 的外部链接。请注意安全，确认链接可信后再继续访问。',
			'common.continueToExternalLink' => '继续访问',
			'common.cancelExternalLink' => '取消',
			'auth.login' => '登录',
			'auth.logout' => '退出登录',
			'auth.email' => '邮箱',
			'auth.password' => '密码',
			'auth.loginOrRegister' => '登录 / 注册',
			'auth.register' => '注册',
			'auth.pleaseEnterEmail' => '请输入邮箱',
			'auth.pleaseEnterPassword' => '请输入密码',
			'auth.passwordMustBeAtLeast6Characters' => '密码至少需要6位',
			'auth.pleaseEnterCaptcha' => '请输入验证码',
			'auth.captcha' => '验证码',
			'auth.refreshCaptcha' => '刷新验证码',
			'auth.captchaNotLoaded' => '无法加载验证码',
			'auth.loginSuccess' => '登录成功',
			'auth.loginSuccessProfilePending' => '已登录，正在加载资料…',
			'auth.emailVerificationSent' => '邮箱指令已发送',
			'auth.notLoggedIn' => '未登录',
			'auth.clickToLogin' => '点击此处登录',
			'auth.logoutConfirmation' => '你确定要退出登录吗？',
			'auth.logoutSuccess' => '退出登录成功',
			'auth.logoutFailed' => '退出登录失败',
			'auth.usernameOrEmail' => '用户名或邮箱',
			'auth.pleaseEnterUsernameOrEmail' => '请输入用户名或邮箱',
			'auth.rememberMe' => '记住用户名',
			'auth.registerNoticeTitle' => '前往官网注册账号',
			'auth.registerNoticeDescription' => '应用内已不再提供注册功能。请前往 Iwara 官网创建账号，完成后回到这里登录即可。',
			'auth.registerNoticeReturnTip' => '注册完成后，返回此处使用账号登录。',
			'auth.goToOfficialWebsite' => '前往官网注册',
			'errors.error' => '错误',
			'errors.required' => '此项必填',
			'errors.invalidEmail' => '邮箱格式不正确',
			'errors.networkError' => '网络错误，请重试',
			'errors.errorWhileFetching' => '获取信息失败',
			'errors.commentCanNotBeEmpty' => '评论内容不能为空',
			'errors.errorWhileFetchingReplies' => '获取回复时出错，请检查网络连接',
			'errors.canNotFindCommentController' => '无法找到评论控制器',
			'errors.errorWhileLoadingGallery' => '在加载图库时出现了错误',
			'errors.howCouldThereBeNoDataItCantBePossible' => '啊？怎么会没有数据呢？出错了吧 :<',
			'errors.unsupportedImageFormat' => ({required Object str}) => '不支持的图片格式: ${str}',
			'errors.invalidGalleryId' => '无效的图库ID',
			'errors.translationFailedPleaseTryAgainLater' => '翻译失败，请稍后重试',
			'errors.errorOccurred' => '发生错误，请稍后再试。',
			'errors.errorOccurredWhileProcessingRequest' => '处理请求时出错',
			'errors.errorWhileFetchingDatas' => '获取数据时出错，请稍后再试',
			'errors.serviceNotInitialized' => '服务未初始化',
			'errors.unknownType' => '未知类型',
			'errors.errorWhileOpeningLink' => ({required Object link}) => '无法打开链接: ${link}',
			'errors.invalidUrl' => '无效的URL',
			'errors.failedToOperate' => '操作失败',
			'errors.permissionDenied' => '权限不足',
			'errors.youDoNotHavePermissionToAccessThisResource' => '您没有权限访问此资源',
			'errors.loginFailed' => '登录失败',
			'errors.unknownError' => '未知错误',
			'errors.sessionExpired' => '会话已过期',
			'errors.failedToFetchCaptcha' => '获取验证码失败',
			'errors.emailAlreadyExists' => '邮箱已存在',
			'errors.invalidCaptcha' => '无效的验证码',
			'errors.registerFailed' => '注册失败',
			'errors.failedToFetchComments' => '获取评论失败',
			'errors.failedToFetchImageDetail' => '获取图库详情失败',
			'errors.failedToFetchImageList' => '获取图库列表失败',
			'errors.failedToFetchData' => '获取数据失败',
			'errors.invalidParameter' => '无效的参数',
			'errors.pleaseLoginFirst' => '请先登录',
			'errors.errorWhileLoadingPost' => '载入投稿内容时出错',
			'errors.errorWhileLoadingPostDetail' => '载入投稿详情时出错',
			'errors.invalidPostId' => '无效的投稿ID',
			'errors.forceUpdateNotPermittedToGoBack' => '目前处于强制更新状态，无法返回',
			'errors.pleaseLoginAgain' => '请重新登录',
			'errors.invalidLogin' => '登录失败，请检查邮箱和密码',
			'errors.tooManyRequests' => '请求过多，请稍后再试',
			'errors.exceedsMaxLength' => ({required Object max}) => '超出最大长度: ${max} 个字符',
			'errors.contentCanNotBeEmpty' => '内容不能为空',
			'errors.titleCanNotBeEmpty' => '标题不能为空',
			'errors.tooManyRequestsPleaseTryAgainLaterText' => '请求过多，请稍后再试，剩余时间',
			'errors.remainingHours' => ({required Object num}) => '${num}小时',
			'errors.remainingMinutes' => ({required Object num}) => '${num}分钟',
			'errors.remainingSeconds' => ({required Object num}) => '${num}秒',
			'errors.tagLimitExceeded' => ({required Object limit}) => '标签上限超出，上限: ${limit}',
			'errors.failedToRefresh' => '更新失败',
			'errors.noPermission' => '权限不足',
			'errors.resourceNotFound' => '资源不存在',
			'errors.failedToSaveCredentials' => '无法安全保存登录信息',
			'errors.failedToLoadSavedCredentials' => '加载保存的登录信息失败',
			'errors.notFound' => '内容不存在或已被删除',
			'errors.network.basicPrefix' => '网络错误 - ',
			'errors.network.failedToConnectToServer' => '连接服务器失败',
			'errors.network.serverNotAvailable' => '服务器不可用',
			'errors.network.requestTimeout' => '请求超时',
			'errors.network.unexpectedError' => '意外错误',
			'errors.network.invalidResponse' => '无效响应',
			'errors.network.invalidRequest' => '无效请求',
			'errors.network.invalidUrl' => '无效URL',
			'errors.network.invalidMethod' => '无效方法',
			'errors.network.invalidHeader' => '无效头',
			'errors.network.invalidBody' => '无效体',
			'errors.network.invalidStatusCode' => '无效状态码',
			'errors.network.serverError' => '服务器错误',
			'errors.network.requestCanceled' => '请求已取消',
			'errors.network.invalidPort' => '无效端口',
			'errors.network.proxyPortError' => '代理端口设置异常',
			'errors.network.connectionRefused' => '连接被拒绝',
			'errors.network.networkUnreachable' => '网络不可达',
			'errors.network.noRouteToHost' => '无法找到主机',
			'errors.network.connectionFailed' => '连接失败',
			'errors.network.sslConnectionFailed' => 'SSL连接失败，请检查网络设置',
			'friends.clickToRestoreFriend' => '点击恢复好友',
			'friends.friendsList' => '好友列表',
			'friends.friendRequests' => '好友请求',
			'friends.friendRequestsList' => '好友请求列表',
			'friends.removingFriend' => '正在解除好友关系...',
			'friends.failedToRemoveFriend' => '解除好友关系失败',
			'friends.cancelingRequest' => '正在取消好友申请...',
			'friends.failedToCancelRequest' => '取消好友申请失败',
			'authorProfile.noMoreDatas' => '没有更多数据了',
			'authorProfile.userProfile' => '用户资料',
			'favorites.clickToRestoreFavorite' => '点击恢复最爱',
			'favorites.myFavorites' => '我的最爱',
			'favorites.batchCancelFavorite' => '批量取消最爱',
			'favorites.batchCancelFavoriteConfirm' => ({required Object count}) => '确定要取消选中的 ${count} 项最爱吗？取消后可以在列表中点击卡片恢复。',
			'favorites.batchCancelFavoriteSuccess' => ({required Object count}) => '已取消 ${count} 项最爱',
			'favorites.batchCancelFavoriteResult' => ({required Object success, required Object failed}) => '已取消 ${success} 项，${failed} 项失败',
			'galleryDetail.browseInSpace' => '在空间中浏览',
			'galleryDetail.galleryDetail' => '图库详情',
			'galleryDetail.viewGalleryDetail' => '查看图库详情',
			'galleryDetail.zoomReset' => '重置缩放',
			'galleryDetail.copyLink' => '复制链接地址',
			'galleryDetail.copyImage' => '复制图片',
			'galleryDetail.saveAs' => '另存为',
			'galleryDetail.saveToAlbum' => '保存到相册',
			'galleryDetail.publishedAt' => '发布时间',
			'galleryDetail.viewsCount' => '观看次数',
			'galleryDetail.imageLibraryFunctionIntroduction' => '图库功能介绍',
			'galleryDetail.rightClickToSaveSingleImage' => '右键保存单张图片',
			'galleryDetail.batchSave' => '批量保存',
			'galleryDetail.keyboardLeftAndRightToSwitch' => '键盘的左右控制切换',
			'galleryDetail.keyboardUpAndDownToZoom' => '键盘的上下控制缩放',
			'galleryDetail.mouseWheelToSwitch' => '鼠标的滚轮滑动控制切换',
			'galleryDetail.ctrlAndMouseWheelToZoom' => 'CTRL + 鼠标滚轮控制缩放',
			'galleryDetail.moreFeaturesToBeDiscovered' => '更多功能待发现...',
			'galleryDetail.authorOtherGalleries' => '作者的其他图库',
			'galleryDetail.relatedGalleries' => '相关图库',
			'galleryDetail.authorNoOtherGalleries' => '作者暂无其他图库',
			'galleryDetail.noRelatedGalleries' => '暂无相关图库',
			'galleryDetail.scrollLeft' => '向左滚动',
			'galleryDetail.scrollRight' => '向右滚动',
			'galleryDetail.clickLeftAndRightEdgeToSwitchImage' => '点击左右边缘以切换图片',
			'galleryDetail.rotateToLandscape' => '横屏全屏',
			'galleryDetail.backToPortrait' => '回到竖屏',
			'playList.myPlayList' => '我的播放列表',
			'playList.friendlyTips' => '友情提示',
			'playList.dearUser' => '亲爱的用户',
			'playList.iwaraPlayListSystemIsNotPerfectYet' => 'iwara的播放列表系统目前还不太完善',
			'playList.notSupportSetCover' => '不支持设置封面',
			'playList.notSupportDeleteList' => '不能删除列表',
			'playList.notSupportSetPrivate' => '无法设为私密',
			'playList.yesCreateListWillAlwaysExistAndVisibleToEveryone' => '没错...创建的列表会一直存在且对所有人可见',
			'playList.smallSuggestion' => '小建议',
			'playList.useLikeToCollectContent' => '如果您比较注重隐私，建议使用"点赞"功能来收藏内容',
			'playList.welcomeToDiscussOnGitHub' => '如果你有其他的建议或想法，欢迎来 GitHub 讨论!',
			'playList.iUnderstand' => '明白了',
			'playList.searchPlaylists' => '搜索播放列表...',
			'playList.newPlaylistName' => '新播放列表名称',
			'playList.createNewPlaylist' => '创建新播放列表',
			'playList.videos' => '视频',
			'search.googleSearchScope' => '搜索范围',
			'search.searchTags' => '搜索标签...',
			'search.contentRating' => '内容分级',
			'search.removeTag' => '移除标签',
			'search.pleaseEnterSearchContent' => '请输入搜索内容',
			'search.exactMatch' => '精确匹配',
			'search.exactMatchOnHint' => '正按整个词精确匹配，并额外搜索中文与日文标题。点一下改回松散搜索。',
			'search.exactMatchOffHint' => '正在松散匹配——iwara 会把词拆开。点一下改成精确匹配整个词。',
			'search.tagExpansion' => '按标签补搜',
			'search.tagExpansionOnHint' => ({required Object tags}) => '同时按标签「${tags}」和它的日文、英文名搜索——很多作品的标题里根本没有你搜的这个词。',
			'search.tagExpansionOffHint' => ({required Object tags}) => '只搜你输入的原话。打开后会同时按标签「${tags}」及其各语言名搜索。',
			'search.searchHistory' => '搜索历史',
			'search.searchSuggestion' => '搜索建议',
			'search.usedTimes' => '使用次数',
			'search.lastUsed' => '最后使用',
			'search.noSearchHistoryRecords' => '没有搜索历史',
			'search.clearSearchHistoryConfirm' => '确定要清除所有搜索历史吗？此操作无法撤销。',
			'search.notSupportCurrentSearchType' => ({required Object searchType}) => '暂未实现当前搜索类型 ${searchType}，敬请期待',
			'search.searchResult' => '搜索结果',
			'search.unsupportedSearchType' => ({required Object searchType}) => '不支持的搜索类型: ${searchType}',
			'search.googleSearch' => '谷歌搜索',
			'search.googleSearchHint' => ({required Object webName}) => '${webName} 的搜索功能不好用？尝试谷歌搜索！',
			'search.googleSearchDescription' => '借助谷歌搜索的 :site 搜索运算符，你可以通过外部引擎来对站内的内容进行检索，此功能在搜索 视频、图库、播放列表、用户 时非常有用。',
			'search.googleSearchKeywordsHint' => '输入要搜索的关键词',
			'search.openLinkJump' => '打开链接跳转',
			'search.googleSearchButton' => '谷歌搜索',
			'search.pleaseEnterSearchKeywords' => '请输入搜索关键词',
			'search.googleSearchQueryCopied' => '搜索语句已复制到剪贴板',
			'search.googleSearchBrowserOpenFailed' => ({required Object error}) => '无法打开浏览器: ${error}',
			'search.searchRequestTimeout' => '请求超时，请稍后重试',
			'search.searchCannotConnectToServer' => '无法连接到服务器，请检查网络连接',
			'search.searchNetworkError' => '网络连接失败，请检查网络设置或稍后重试',
			'search.searchFailedPleaseRetry' => '搜索失败，请稍后重试',
			'mediaList.personalIntroduction' => '个人简介',
			'settings.listViewMode' => '列表显示模式',
			'settings.previewEffect' => '预览效果',
			'settings.useTraditionalPaginationMode' => '使用传统分页模式',
			'settings.useTraditionalPaginationModeDesc' => '开启后列表将使用传统分页模式，关闭则使用瀑布流模式。重新渲染页面或重启应用后生效',
			'settings.showVideoProgressBottomBarWhenToolbarHidden' => '显示底部进度条',
			'settings.showVideoProgressBottomBarWhenToolbarHiddenDesc' => '此配置决定是否在工具栏隐藏时显示底部进度条',
			'settings.seekPreviewSize' => '进度预览窗口大小',
			'settings.seekPreviewSizeDesc' => '进度条上方那扇预览窗口的大小。它本来就会跟着播放器大小和视频比例走，这里只是再调大或调小一点',
			'settings.seekPreviewSizeSmall' => '小',
			'settings.seekPreviewSizeStandard' => '标准',
			'settings.seekPreviewSizeLarge' => '大',
			'settings.seekPreviewSizeStandardDesc' => '按播放器与视频自动推算出的大小',
			'settings.showFullscreenUpNextHint' => '显示「接着看」入口',
			'settings.showFullscreenUpNextHintDesc' => '在播放器右缘显示一枚把手，用来打开视频池抽屉（来源 / 播放列表 / 稍后再看）。关掉之后就没有别的入口了。',
			'settings.basicSettings' => '基础设置',
			'settings.personalizedSettings' => '个性化设置',
			'settings.otherSettings' => '其他设置',
			_ => null,
		} ?? switch (path) {
			'settings.searchConfig' => '搜索配置',
			'settings.thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain' => '此配置决定当你之后播放视频时是否会沿用之前的配置。',
			'settings.playControl' => '播放控制',
			'settings.playbackSpeedSettings' => '播放与倍速',
			'settings.playbackBehaviorSettings' => '播放行为',
			'settings.enhancementSettings' => '剧院与画质增强',
			'settings.fastForwardTime' => '快进时间',
			'settings.fastForwardTimeMustBeAPositiveInteger' => '快进时间必须是一个正整数。',
			'settings.rewindTime' => '后退时间',
			'settings.rewindTimeMustBeAPositiveInteger' => '后退时间必须是一个正整数。',
			'settings.longPressPlaybackSpeed' => '长按播放倍速',
			'settings.longPressPlaybackSpeedMustBeAPositiveNumber' => '长按播放倍速必须是一个正数。',
			'settings.defaultPlaybackSpeed' => '默认播放倍速',
			'settings.rememberPlaybackSpeed' => '记住播放倍速',
			'settings.rememberPlaybackSpeedDesc' => '开启后，在播放器中调整的倍速会自动保存为默认倍速，并应用到后续播放的新视频。',
			'settings.repeat' => '循环播放',
			'settings.renderVerticalVideoInVerticalScreen' => '全屏播放时以竖屏模式渲染竖屏视频',
			'settings.thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen' => '此配置决定当你在全屏播放时是否以竖屏模式渲染竖屏视频。',
			'settings.rememberVolume' => '记住音量',
			'settings.thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain' => '此配置决定当你之后播放视频时是否会沿用之前的音量设置。',
			'settings.rememberBrightness' => '记住亮度',
			'settings.thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain' => '此配置决定当你之后播放视频时是否会沿用之前的亮度设置。',
			'settings.playControlArea' => '播放控制区域',
			'settings.leftAndRightControlAreaWidth' => '左右控制区域宽度',
			'settings.thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer' => '此配置决定播放器左右两侧的控制区域宽度。',
			'settings.proxyAddressCannotBeEmpty' => '代理地址不能为空。',
			'settings.invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort' => '无效的代理地址格式。请使用 IP:端口 或 域名:端口 格式。',
			'settings.proxyNormalWork' => '代理正常工作。',
			'settings.testProxyFailedWithStatusCode' => ({required Object code}) => '代理请求失败，状态码: ${code}',
			'settings.testProxyFailedWithException' => ({required Object exception}) => '代理请求出错: ${exception}',
			'settings.proxyConfig' => '代理配置',
			'settings.proxyEditor.description' => '填写代理软件或服务器提供的地址和 HTTP 端口。',
			'settings.proxyEditor.hostLabel' => '服务器地址',
			'settings.proxyEditor.portLabel' => '端口',
			'settings.proxyEditor.fieldsHelp' => '地址填写 IP 或域名，端口使用代理软件的 HTTP 或混合端口。粘贴完整地址会自动拆分，请勿填写订阅链接。',
			'settings.proxyEditor.hostRequired' => '请填写服务器地址。',
			'settings.proxyEditor.invalidHost' => '请填写 IP 或域名，例如 127.0.0.1 或 proxy.example.com。',
			'settings.proxyEditor.portRequired' => '请填写端口。',
			'settings.proxyEditor.invalidPort' => '端口应为 1–65535 之间的数字。',
			'settings.proxyEditor.useSystemProxy' => ({required Object address}) => '使用 ${address}',
			'settings.proxyEditor.saved' => '已保存',
			'settings.proxyEditor.testConnection' => '测试连接',
			'settings.proxyEditor.testing' => '测试中…',
			'settings.proxyEditor.testSuccess' => '此代理可以访问 Google。测试不会启用代理。',
			'settings.proxyEditor.testFailure' => '无法通过此代理访问 Google。请确认代理软件正在运行，并检查地址和 HTTP 端口。',
			'settings.proxyEditor.enabled' => '重启后使用已保存的代理。',
			'settings.proxyEditor.disabled' => '使用当前网络连接。',
			'settings.thisIsHttpProxyAddress' => '此处为http代理地址',
			'settings.checkProxy' => '检查代理',
			'settings.proxyAddress' => '代理地址',
			'settings.pleaseEnterTheUrlOfTheProxyServerForExample1270018080' => '请输入代理服务器的URL，例如 127.0.0.1:8080',
			'settings.enableProxy' => '启用代理',
			'settings.left' => '左侧',
			'settings.middle' => '中间',
			'settings.right' => '右侧',
			'settings.playerSettings' => '播放器设置',
			'settings.networkSettings' => '网络设置',
			'settings.customizeYourPlaybackExperience' => '自定义您的播放体验',
			'settings.chooseYourFavoriteAppAppearance' => '选择您喜欢的应用外观',
			'settings.configureYourProxyServer' => '配置您的代理服务器',
			'settings.settings' => '设置',
			'settings.themeSettings' => '主题设置',
			'settings.followSystem' => '跟随系统',
			'settings.lightMode' => '浅色模式',
			'settings.darkMode' => '深色模式',
			'settings.presetTheme' => '预设主题',
			'settings.basicTheme' => '基础主题',
			'settings.needRestartToApply' => '需要重启应用以应用设置',
			'settings.themeNeedRestartDescription' => '主题设置需要重启应用以应用设置',
			'settings.about' => '关于',
			'settings.diagnosticsAndFeedback' => '诊断与反馈',
			'settings.currentVersion' => '当前版本',
			'settings.latestVersion' => '最新版本',
			'settings.checkForUpdates' => '检查更新',
			'settings.update' => '更新',
			'settings.newVersionAvailable' => '发现新版本',
			'settings.projectHome' => '开源地址',
			'settings.release' => '版本发布',
			'settings.issueReport' => '问题反馈',
			'settings.openSourceLicense' => '开源许可',
			'settings.checkForUpdatesFailed' => '检查更新失败，请稍后重试',
			'settings.autoCheckUpdate' => '自动检查更新',
			'settings.updateContent' => '更新内容：',
			'settings.releaseDate' => '发布日期',
			'settings.ignoreThisVersion' => '忽略此版本',
			'settings.forceUpdateTip' => '此版本为强制更新，请尽快更新到最新版本',
			'settings.viewChangelog' => '查看更新日志',
			'settings.alreadyLatestVersion' => '已是最新版本',
			'settings.appSettings' => '应用设置',
			'settings.configureYourAppSettings' => '配置您的应用程序设置',
			'settings.history' => '历史记录',
			'settings.autoRecordHistory' => '自动记录历史记录',
			'settings.autoRecordHistoryDesc' => '自动记录您观看过的视频和图库等信息',
			'settings.autoDeleteHistory' => '自动清理历史记录',
			'settings.autoDeleteHistoryDesc' => '启动时自动删除超过保留天数的浏览历史（默认关闭）',
			'settings.autoDeleteHistoryDays' => '保留天数',
			'settings.autoDeleteHistoryDaysValue' => ({required Object num}) => '保留最近 ${num} 天',
			'settings.autoDeleteHistoryDaysInvalid' => '请输入有效的天数（至少 1 天）',
			'settings.showUnprocessedMarkdownText' => '显示未处理文本',
			'settings.showUnprocessedMarkdownTextDesc' => '显示Markdown的原始文本',
			'settings.markdown' => 'Markdown',
			'settings.activeBackgroundPrivacyMode' => '隐私模式',
			'settings.activeBackgroundPrivacyModeDesc' => '禁止截图与录屏，并在切到后台时隐藏画面',
			'settings.activeBackgroundPrivacyModeDescNonAndroid' => '切到后台时隐藏画面（当前平台无法阻止截图）',
			'settings.activeBackgroundPrivacyModeDescScreenshotOnly' => '禁止截图与录屏',
			'settings.privacy' => '隐私',
			'settings.appLock' => '应用锁',
			'settings.appLockEnabled' => '启用应用锁',
			'settings.appLockEnabledDesc' => '打开应用时需要使用 PIN 或生物验证，并自动隐藏后台画面',
			'settings.appLockEnabledSummary' => '已开启 · PIN 保护',
			'settings.appLockDisabledSummary' => '未开启',
			'settings.appLockTimeout' => '离开应用后锁定',
			'settings.appLockTimeoutDesc' => '应用进入后台多久后需要重新验证',
			'settings.appLockAfterScreenOff' => '锁屏后锁定',
			'settings.appLockAfterScreenOffDesc' => '系统锁屏后，再次进入应用时需要重新验证',
			'settings.appLockTimeoutDisabled' => '禁用',
			'settings.appLockImmediately' => '立即',
			'settings.appLockSeconds' => ({required Object seconds}) => '${seconds} 秒',
			'settings.appLockMinutes' => ({required Object minutes}) => '${minutes} 分钟',
			'settings.appLockUseBiometrics' => '使用生物验证',
			'settings.appLockUseBiometricsDesc' => '使用指纹或面容识别解锁',
			'settings.appLockBiometricsUnavailable' => '此设备没有可用的生物验证',
			'settings.appLockSetPin' => '设置 PIN',
			'settings.appLockEnterPin' => '输入 PIN',
			'settings.appLockConfirmPin' => '确认 PIN',
			'settings.appLockCurrentPin' => '输入当前 PIN',
			'settings.appLockNewPin' => '输入新 PIN',
			'settings.appLockPinRequirements' => 'PIN 必须为 4–8 位数字',
			'settings.appLockPinsDoNotMatch' => '两次输入的 PIN 不一致',
			'settings.appLockInvalidPin' => 'PIN 错误',
			'settings.appLockSetupFailed' => '无法安全保存 PIN',
			'settings.appLockDisable' => '输入 PIN 以关闭应用锁',
			'settings.appLockChangePin' => '修改 PIN',
			'settings.appLockNow' => '立即锁定',
			'settings.appLockUnlock' => '解锁',
			'settings.appLockLockedTitle' => '已锁定',
			'settings.appLockLockedDesc' => '请验证身份以继续使用',
			'settings.appLockAuthenticateReason' => '验证身份以解锁',
			'settings.appLockEnableBiometricsReason' => '验证身份以启用生物解锁',
			'settings.appLockBiometricFailed' => '未能完成生物验证',
			'settings.appLockTooManyAttempts' => ({required Object seconds}) => '尝试次数过多，请在 ${seconds} 秒后重试',
			'settings.appLockCredentialUnavailableTitle' => '无法读取应用锁凭据',
			'settings.appLockCredentialUnavailableDesc' => '系统安全存储暂时不可用或凭据已损坏。应用保持锁定状态。可以先重试；若始终失败，可以重置应用锁——重置会关闭应用锁并清除已保存的 PIN。',
			'settings.appLockRetry' => '重试',
			'settings.appLockReset' => '重置应用锁',
			'settings.appLockResetAction' => '重置',
			'settings.appLockResetConfirmTitle' => '重置应用锁？',
			'settings.appLockResetConfirmDesc' => '将关闭应用锁并清除已保存的 PIN 与生物验证设置。之后可以重新设置。',
			'settings.appLockRetrySucceeded' => '已重新读取到凭据，请输入 PIN',
			'settings.appLockRetryFailed' => '仍然无法读取凭据',
			'settings.forum' => '论坛',
			'settings.news' => '新闻',
			'settings.community' => '社区',
			'settings.disableForumReplyQuote' => '禁用论坛回复引用',
			'settings.disableForumReplyQuoteDesc' => '禁用论坛回复时携带被回复楼层信息',
			'settings.theaterMode' => '剧院模式',
			'settings.theaterModeDesc' => '画面四周的黑边会透出当前画面的柔光，随视频变化',
			'settings.appLinks' => '应用链接',
			'settings.defaultBrowser' => '默认浏览',
			'settings.defaultBrowserDesc' => '请在系统设置中打开默认链接配置项，并添加网站链接',
			'settings.themeMode' => '主题模式',
			'settings.themeModeDesc' => '此配置决定应用的主题模式',
			'settings.glassQuality' => '渲染画质',
			'settings.glassQualityAuto' => '自动',
			'settings.glassQualityAutoDesc' => '根据帧耗时调整画质，折射效果可能随之变化',
			'settings.glassQualityStandard' => '流畅',
			'settings.glassQualityPremium' => '完整折射',
			'settings.glassPreview' => '预览',
			'settings.glassOpacity' => '不透明度',
			'settings.glassBlur' => '背景模糊（sigma）',
			'settings.glassTargetNav' => '导航',
			'settings.glassTargetMenu' => '菜单',
			'settings.glassThickness' => '透镜厚度',
			'settings.glassRefractiveIndex' => '折射率',
			'settings.glassLightIntensity' => '高光强度',
			'settings.glassSaturation' => '背景饱和度',
			'settings.glassChromaticAberration' => '色散强度',
			'settings.glassShadows' => '投影',
			'settings.glassResetParameters' => '恢复玻璃默认参数',
			'settings.glassEffect' => '界面材质',
			'settings.glassEffectDesc' => '决定全局界面材质（顶栏胶囊、菜单、弹窗按钮、底部导航栏）',
			'settings.liquidGlassEffect' => '液态玻璃',
			'settings.liquidGlassEffectDesc' => '可调底色、折射与模糊，保留液态交互效果',
			'settings.plainGlassEffect' => 'Material',
			'settings.plainGlassEffectDesc' => '标准 Material 3 界面：不透明、无模糊、无阴影，性能与续航最好',
			'settings.glassEffectIntroTitle' => '挑一套界面材质',
			'settings.glassEffectIntroContent' => '现在顶栏、底栏和菜单用的是液态玻璃（真实的模糊与折射）。如果设备上觉得卡或更喜欢简洁，可以现在换成 Material（不透明、无模糊、无阴影）。',
			'settings.glassEffectIntroHint' => '以后随时可以在「设置 → 主题设置 → 界面材质」里改。',
			'settings.glassEffectIntroDone' => '就这样',
			'settings.dynamicColor' => '动态颜色',
			'settings.dynamicColorDesc' => '此配置决定应用是否使用动态颜色',
			'settings.useDynamicColor' => '使用动态颜色',
			'settings.useDynamicColorDesc' => '此配置决定应用是否使用动态颜色',
			'settings.presetColors' => '预设颜色',
			'settings.customColors' => '自定义颜色',
			'settings.customColorsDisabledByDynamicColor' => '已开启动态颜色，预设/自定义颜色暂不可用，请先关闭动态颜色',
			'settings.pickColor' => '选择颜色',
			'settings.cancel' => '取消',
			'settings.confirm' => '确认',
			'settings.noCustomColors' => '没有自定义颜色',
			'settings.recordAndRestorePlaybackProgress' => '记录和恢复播放进度',
			'settings.autoPlayVideoOnFirstEnter' => '首次进入页面自动播放视频',
			'settings.autoPlayVideoOnFirstEnterDesc' => '此设置决定首次进入视频页面时是否自动开始播放视频。',
			'settings.autoEnterFullscreen' => '自动进入全屏',
			'settings.autoEnterFullscreenDesc' => '播放器在什么时候自己进入全屏。私密/已删除视频、外站视频以及画中画期间始终不会进入',
			'settings.autoEnterFullscreenOff' => '关闭',
			'settings.autoEnterFullscreenOffDesc' => '不自动进入全屏',
			'settings.autoEnterFullscreenOnPlaybackStart' => '播放时再进入',
			'settings.autoEnterFullscreenOnPlaybackStartDesc' => '播放真正开始的那一刻进入全屏',
			'settings.autoEnterFullscreenOnDetailPageEnter' => '进入详情页便进入',
			'settings.autoEnterFullscreenOnDetailPageEnterDesc' => '打开视频页面就进入全屏，不等播放开始',
			'settings.autoEnterFullscreenKind' => '全屏类型',
			'settings.autoEnterFullscreenKindDesc' => '自动进入哪一种全屏。仅桌面端',
			'settings.autoEnterFullscreenKindSystem' => '系统全屏',
			'settings.autoEnterFullscreenKindSystemDesc' => '让窗口管理器把窗口变成全屏',
			'settings.autoEnterFullscreenKindApp' => '应用全屏',
			'settings.autoEnterFullscreenKindAppDesc' => '窗口大小不变，整只应用变成播放器',
			'settings.autoEnterPipOnLeave' => '回桌面自动进小窗',
			'settings.autoEnterPipOnLeaveDesc' => '在视频详情页或全屏播放时，回到桌面或切到别的应用会自动缩成小窗。暂停时不会；开着应用锁或后台隐私模式时也不会',
			'settings.signature' => '小尾巴',
			'settings.enableSignature' => '小尾巴启用',
			'settings.enableSignatureDesc' => '此配置决定回复时是否自动添加小尾巴',
			'settings.enterSignature' => '输入小尾巴',
			'settings.editSignature' => '编辑小尾巴',
			'settings.signatureContent' => '小尾巴内容',
			'settings.signaturePreview' => '效果预览',
			'settings.signatureSampleBody' => '这里是你写的正文',
			'settings.signatureRegenerate' => '换一句',
			'settings.signatureNotSet' => '还没设置',
			'settings.signatureRuleHint' => '小尾巴会跟在正文后面，中间自动隔一条分隔线——分隔线由应用生成，你只需要写下面这句话。',
			'settings.signatureInsertVariable' => '插入变量',
			'settings.varDate' => '日期',
			'settings.varTime' => '时间',
			'settings.varDatetime' => '日期时间',
			'settings.varWeekday' => '星期',
			'settings.varPlatform' => '平台',
			'settings.varPick' => '随机一句',
			'settings.varTitle' => '标题',
			'settings.varAuthor' => '作者',
			'settings.varTags' => '标签',
			'settings.varSection' => '所在分区',
			'settings.varReplyTo' => '回复对象',
			'settings.varPlaytime' => '播放进度',
			'settings.signatureContextGroup' => '上下文变量',
			'settings.signatureContextHint' => '值来自你发这条内容时所在的页面：视频页给得出标题、作者、标签和播放进度，论坛给得出分区和楼层。右边是示范值，填不出的那一段发出去时会自己消失。',
			'settings.signatureContextValue' => '看页面而定',
			'settings.varFloor' => '楼层',
			'settings.varDuration' => '视频时长',
			'settings.signatureRecipesHint' => '不知道写什么？点一条直接用，再照着改。下面显示的就是它发出去的样子。',
			'settings.recipeWatchingName' => '正在看什么',
			'settings.recipeWatchingTemplate' => '正在看《%title%》 · %date%',
			'settings.recipeTimestampName' => '看到这里',
			'settings.recipeTimestampTemplate' => '看到 %playtime% / %duration%',
			'settings.recipeHitokotoName' => '今日一言',
			'settings.recipeHitokotoTemplate' => '今日一言：%hitokoto%',
			'settings.recipeAiName' => '让 AI 现写',
			'settings.recipeAiTemplate' => '%ai_hitokoto%',
			'settings.recipeReplyName' => '回复时报个到',
			'settings.recipeReplyTemplate' => '回 %reply_to% · 发自 %platform%',
			'settings.recipeMoodName' => '随机换着说',
			'settings.recipeMoodTemplate' => '今天心情：%pick:好|一般|不想说%',
			'settings.signatureRecipesTitle' => '案例',
			'settings.signatureRecipesMore' => '更多案例',
			'settings.signatureSceneVideo' => '在视频页',
			'settings.signatureSceneForum' => '在论坛',
			'settings.signatureSceneAuthor' => '在作者页',
			'settings.signatureSceneNone' => '没有上下文',
			'settings.signatureSceneFromHistory' => '示范内容取自你最近看过的那条。真发送时用的是你当时所在的页面。',
			'settings.signatureSceneFromDemo' => '还没有浏览记录，先拿一条示范内容顶着。真发送时用的是你当时所在的页面。',
			'settings.signatureDemoVideoTitle' => '月光下的旋转',
			'settings.signatureDemoAuthor' => 'Hoshino',
			'settings.signatureDemoTags' => 'mmd 4k 60fps',
			'settings.signatureDemoThreadTitle' => '求一个画质设置的建议',
			'settings.signatureDemoSection' => '综合讨论',
			'settings.signatureDemoQuote' => '慢慢来，比较快。',
			'settings.signatureDemoAiQuote' => '三分半那个转身，值回票价。',
			'settings.signatureRecipeGroupWatching' => '看视频时',
			'settings.signatureRecipeGroupReplying' => '回复别人时',
			'settings.signatureRecipeGroupForum' => '逛论坛时',
			'settings.signatureRecipeGroupDaily' => '每天换一句',
			'settings.signatureRecipeGroupAi' => '交给 AI 写',
			'settings.recipeAuthorTagsName' => '作者和标签',
			'settings.recipeAuthorTagsTemplate' => '%author% · %tags%',
			'settings.recipeFloorName' => '回某一楼',
			'settings.recipeFloorTemplate' => '%floor% 楼路过 · 回 %reply_to%',
			'settings.recipeSectionName' => '说清在哪个版块',
			'settings.recipeSectionTemplate' => '来自「%section%」',
			'settings.recipeDailyName' => '日期加一言',
			'settings.recipeDailyTemplate' => '%date% %weekday% · %hitokoto%',
			'settings.signatureSources' => '数据源',
			'settings.signatureAutoTranslate' => '翻译成我的语言',
			'settings.signatureAutoTranslateDesc' => '一言这类数据源目前只有中文。开着的话，取回来的话会在发出去之前先翻译一遍。',
			'settings.signatureWizardTitle' => '接一个数据源',
			'settings.signatureWizardUrlTitle' => '接口地址',
			'settings.signatureWizardUrlHint' => '填一个打开后会返回一句话的网址。点下面的按钮会真的请求一次，看看它返回什么。',
			'settings.signatureWizardFetch' => '请求一次',
			'settings.signatureWizardSkipTest' => '跳过，只改名字',
			'settings.signatureWizardPickTitle' => '挑一段内容',
			'settings.signatureWizardPickHint' => '这是刚才那个接口返回的东西。点中哪一条，小尾巴里就显示哪一条。',
			'settings.signatureWizardPickPlainHint' => '这个接口直接返回了一段文本，整段就是要显示的内容。',
			'settings.signatureWizardWholeBody' => '整段内容',
			'settings.signatureWizardNameTitle' => '起个名字',
			'settings.signatureWizardNameHint' => '名字只是方便你自己认。下面那个引用名，才是小尾巴里用来指向它的词。',
			'settings.signatureWizardNext' => '下一步',
			'settings.signatureWizardDone' => '完成',
			'settings.signatureWizardStripHtml' => '去掉 HTML 标签',
			'settings.signatureWizardAdvanced' => '高级：用正则提取',
			'settings.signatureWizardExtractHint' => '正则表达式，取第一个捕获组',
			'settings.signatureWizardExtractMissed' => '这条规则没匹配上，先按原样用了',
			'settings.signatureWizardChooseTitle' => '挑一个',
			'settings.signatureWizardChooseHint' => '点现成的那几条就用上了。也可以填自己的接口地址。',
			'settings.signatureWizardCustomSource' => '自己填接口地址',
			'settings.signatureWizardWithOrigin' => '带上出处',
			'settings.signatureWizardRandomItem' => '每次随机取一条',
			'settings.signatureWizardSuffixTitle' => '再接一段',
			'settings.signatureWizardSuffixNone' => '不接',
			'settings.signatureOptFlavor' => '内容',
			'settings.signatureOptFlavorAny' => '不限',
			'settings.signatureOptFlavorOtaku' => '二次元',
			'settings.signatureOptFlavorLiterary' => '文学诗词',
			'settings.signatureOptFlavorMeme' => '网络流行',
			'settings.signatureOptLength' => '长度',
			'settings.signatureOptLengthAny' => '不限',
			'settings.signatureOptLengthShort' => '只要短句',
			'settings.signatureRestoreDefault' => '恢复默认',
			'settings.signatureSourceHitokoto' => '一言',
			'settings.signatureAiSourceName' => 'AI 一言',
			'settings.signatureEditTextHint' => '这是这条评论里已经写好的小尾巴——一言、日期这会儿都只是普通文字，随便改。清空就是不要小尾巴了。',
			'settings.signatureResolving' => ({required Object name}) => '正在生成${name}…',
			'settings.signaturePendingValue' => '（发送时生成）',
			'settings.signatureAiHint' => '由 AI 现写的一句话，每条评论都是新的，用的是你配好的 AI 供应商。点开能看到它拿得到哪些信息，并告诉它写什么。',
			'settings.signatureAiUnavailable' => '还没配 AI 供应商，所以它暂时不会出现在变量面板里。',
			'settings.signaturePromptReset' => '恢复默认',
			'settings.signaturePromptTry' => '试一下',
			'settings.signaturePromptEdited' => '改过',
			'settings.signatureAiSheetTitle' => 'AI 一言怎么写',
			'settings.signatureAiSeeTitle' => 'AI 看得到什么',
			'settings.signatureAiFactUnavailable' => '这里给不出',
			'settings.signatureAiFactTapHint' => '点一项就把它插进下面的要求里。',
			'settings.signatureAiReadReply' => '让它读对方的原话',
			'settings.signatureAiReadReplyDesc' => '回复别人时，把对方那条评论的正文也给它看。默认关：那是别人写的字。',
			'settings.signatureAiCannotSee' => ({required Object items}) => '看不到：${items}',
			'settings.signatureAiCannotSeeDraft' => '你正在写的正文',
			'settings.signatureAiCannotSeeReply' => '对方的原话',
			'settings.signatureAiCannotSeeAccount' => '你的账号信息',
			'settings.signatureAiPrivacy' => '看得到的这些只会发给你在 AI 设置里配的供应商。',
			'settings.signatureAiWhatTitle' => '你想让它写什么',
			'settings.signatureAiWhatHint' => '用你自己的语言写一两句就行。点上面的标签能插进来，这个场合给不出的会自己消失。',
			'settings.signatureAiWhatPreview' => ({required Object scene}) => '按「${scene}」代入后',
			'settings.signatureAiDefaultInstruction' => '用一句话接着我在看的东西随口感慨一下，别复述标题。',
			'settings.signatureAiFormatTitle' => '格式',
			'settings.signatureAiFormatFixed' => '只写一行 · 不带引号 · 不带署名',
			'settings.signatureAiLength' => '长短',
			'settings.signatureAiLengthShort' => '短 · 约 15 字',
			'settings.signatureAiLengthMedium' => '中 · 约 30 字',
			'settings.signatureAiLengthLong' => '长 · 约 60 字',
			'settings.signatureAiLanguage' => '语言',
			'settings.signatureAiLanguageUi' => '跟界面',
			'settings.signatureAiLanguageDraft' => '跟正文',
			'settings.signatureAiLanguageDraftHint' => '看你这条评论写的是哪种文字就用哪种。正文本身不会发给 AI；看不出来时跟界面。',
			'settings.signatureAiAllowEmoji' => '允许 emoji',
			'settings.signatureAiRecipesTitle' => '玩法',
			'settings.signatureAiRecipesHint' => '点一张就换成它的要求，再照着改。下面那句是写好的示例，想看真的就点「试一下」。',
			'settings.signatureAiExample' => '示例',
			'settings.signatureAiRecipeNeedsReply' => '要先打开上面的「让它读对方的原话」',
			'settings.signatureAiTryTitle' => '试一下',
			'settings.signatureAiTryEmpty' => ({required Object scene}) => '还没试过。会按「${scene}」的上下文写一句。',
			'settings.signatureAiTryNeedsProvider' => '配好 AI 供应商之后才能试。',
			'settings.signatureAiWireTitle' => '这次 AI 实际收到的',
			'settings.signatureAiWireSystem' => '系统提示词（由上面的格式生成）',
			'settings.signatureAiWireUser' => '用户消息（看得到的 + 你的要求）',
			'settings.signatureDemoReplyText' => '这次的运镜比上一部顺多了，灯光是不是也换过了？',
			'settings.aiRecipeFeelName' => '一句看后感',
			'settings.aiRecipeFeelInstruction' => '写一句像刚看完《%title%》随口冒出来的感慨，别复述标题。',
			'settings.aiRecipeFeelExample' => '看完才发现，原来夏天也能拍得这么安静。',
			'settings.aiRecipeRoastName' => '毒舌吐槽标题',
			'settings.aiRecipeRoastInstruction' => '毒舌吐槽一下《%title%》这个标题，损一点但别真的刻薄。',
			'settings.aiRecipeRoastExample' => '标题起得比内容本身大胆多了。',
			'settings.aiRecipePraiseName' => '彩虹屁夸作者',
			'settings.aiRecipePraiseInstruction' => '用一句彩虹屁夸夸 %author%，夸得具体一点，别直接喊名字。',
			'settings.aiRecipePraiseExample' => '这手速和审美，看起来都不像地球人。',
			'settings.aiRecipeHaikuName' => '五七五俳句',
			'settings.aiRecipeHaikuInstruction' => '照着《%title%》写一句五七五节奏的俳句，三段之间用「/」隔开。',
			'settings.aiRecipeHaikuExample' => '风扇转不停 / 屏幕的光落在脸上 / 夜又深一寸',
			'settings.aiRecipeChuuniName' => '中二台词',
			'settings.aiRecipeChuuniInstruction' => '写一句中二动漫角色会喊出来的台词，和 %tags% 沾点边。',
			'settings.aiRecipeChuuniExample' => '这份热度，我全部接下了。',
			'settings.aiRecipeAcrosticName' => '标签藏头',
			'settings.aiRecipeAcrosticInstruction' => '把 %tags% 里的词依次藏进句子里，写成一句通顺的话。',
			'settings.aiRecipeAcrosticExample' => '梦里都是这个调调，4K 也装不下这份心动。',
			'settings.aiRecipeGreetName' => '按时段问候',
			'settings.aiRecipeGreetInstruction' => '现在是 %time%，按这个时段打个招呼，再顺口感慨一句。',
			'settings.aiRecipeGreetExample' => '凌晨两点还在刷，看来今晚又不打算睡了。',
			'settings.aiRecipeEchoName' => '接对方的梗',
			'settings.aiRecipeEchoInstruction' => '接住 %reply_to% 刚才说的话，顺着往下补一句梗。',
			'settings.aiRecipeEchoExample' => '你说得对，但我已经循环第三遍了。',
			'settings.signatureVariablesGroup' => '内置变量',
			'settings.signatureNeedsNetwork' => '需要联网',
			'settings.signatureBuiltinSource' => '内置',
			'settings.signatureSourceIdReserved' => '这个名字被内置变量占了',
			'settings.signatureSourcesTitle' => '自定义数据源',
			'settings.signatureSourcesHint' => '填一个会返回一句话的接口地址，就能把它接进小尾巴。',
			'settings.signatureSourcesEmpty' => '还没有数据源',
			'settings.signatureAddSource' => '添加',
			'settings.signatureEditSource' => '编辑数据源',
			'settings.signatureSourceName' => '名称',
			'settings.signatureSourceId' => '引用名',
			'settings.signatureSourceIdHint' => '小尾巴里用这个名字引用它',
			'settings.signatureSourceUrl' => '接口地址',
			'settings.signatureSourcePath' => '取值路径',
			'settings.signatureSourcePathHint' => '留空表示整个返回内容就是那句话；填 data.text 表示取 JSON 里的那个字段。',
			'settings.signatureSourceTest' => '测试',
			'settings.signatureSourceTestOk' => '取到了',
			'settings.signatureSourceTestFailed' => '什么也没取到',
			'settings.signatureSourceIdInvalid' => '引用名只能用小写字母、数字和下划线',
			'settings.signatureSourceIdDuplicate' => '这个引用名已经被用了',
			'settings.signatureSourceUrlRequired' => '请填接口地址',
			'settings.exportConfig' => '导出应用配置',
			'settings.exportConfigDesc' => '将设置与历史记录（浏览历史、播放进度、收藏等）导出为文件，可用于备份或同步到其他设备。不包含下载任务。',
			'settings.importConfig' => '导入应用配置',
			'settings.importConfigDesc' => '从文件导入应用配置',
			'settings.exportConfigSuccess' => '配置导出成功！',
			'settings.exportConfigFailed' => '配置导出失败',
			'settings.importConfigSuccess' => '配置导入成功！',
			'settings.importConfigFailed' => '配置导入失败',
			'settings.exportIncludeSensitive' => '包含敏感信息',
			'settings.exportIncludeSensitiveDesc' => '包含 API 密钥、会话令牌和代理地址。仅在备份到自己的设备时开启。',
			'settings.importConfigOverwriteWarning' => '导入会覆盖当前的设置与历史记录（浏览历史、播放进度、收藏等），确定继续吗？',
			'settings.importConfigRestartTitle' => '导入成功',
			'settings.importConfigRestartContent' => '配置已导入。请完全关闭并重新打开应用，所有更改才会生效。',
			'settings.historyUpdateLogs' => '历代更新日志',
			'settings.noUpdateLogs' => '未获取到更新日志',
			'settings.versionLabel' => '版本: {version}',
			'settings.releaseDateLabel' => '发布日期: {date}',
			'settings.noChanges' => '暂无更新内容',
			'settings.interaction' => '交互',
			'settings.enableVibration' => '启用震动',
			'settings.enableVibrationDesc' => '启用应用交互时的震动反馈',
			'settings.defaultKeepVideoToolbarVisible' => '保持工具栏常驻',
			'settings.defaultKeepVideoToolbarVisibleDesc' => '此设置决定首次进入视频页面时是否保持工具栏常驻显示。',
			'settings.theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt' => '移动端开启剧院模式可能会造成性能问题，可酌情开启。',
			'settings.fullscreenOrientation' => '竖屏进入全屏后的屏幕方向',
			'settings.fullscreenOrientationDesc' => '此设置决定竖屏进入全屏时屏幕的默认方向（仅移动端有效）',
			'settings.fullscreenOrientationLeftLandscape' => '左侧横屏',
			'settings.fullscreenOrientationRightLandscape' => '右侧横屏',
			'settings.screenFit' => '画面尺寸',
			'settings.screenFitDesc' => '选择视频画面在播放区域内的显示方式。',
			'settings.rememberScreenFit' => '记住画面尺寸',
			'settings.rememberScreenFitDesc' => '开启后，之后打开的视频会沿用当前选择。',
			'settings.screenFitFit' => '适应',
			'settings.screenFitFitDesc' => '保持比例完整显示画面',
			'settings.screenFitStretch' => '拉伸',
			'settings.screenFitStretchDesc' => '铺满播放区域，画面可能变形',
			'settings.screenFitCover' => '填充',
			'settings.screenFitCoverDesc' => '保持比例铺满播放区域，超出部分将被裁剪',
			'settings.screenFitRatioDesc' => '强制按该比例拉伸显示，画面可能变形',
			'settings.jumpLink' => '跳转链接',
			'settings.language' => '语言',
			'settings.languageNativeName' => '简体中文',
			'settings.followSystemLanguage' => '跟随系统',
			'settings.languageChangedMessage' => '语言切换成功，部分功能需重启应用生效',
			'settings.languageChanged' => '语言设置已更改，请重启应用以生效。',
			'settings.keybinding.title' => '键盘快捷键',
			'settings.keybinding.entryLabel' => '键盘快捷键',
			'settings.keybinding.entryDesc' => '自定义应用的键盘快捷键（主要用于桌面端）',
			'settings.keybinding.desktopHint' => '快捷键主要在桌面端键盘上生效，移动端通常使用手势控制。',
			'settings.keybinding.resetAll' => '全部恢复默认',
			'settings.keybinding.resetAllConfirm' => '确定要将所有快捷键恢复为默认设置吗？',
			'settings.keybinding.resetToDefault' => '恢复默认',
			'settings.keybinding.resetScope' => '恢复此区域默认',
			'settings.keybinding.notSet' => '未设置',
			'settings.keybinding.addShortcut' => '添加快捷键',
			'settings.keybinding.removeShortcut' => '移除此快捷键',
			'settings.keybinding.pressNewShortcut' => '请按下新的快捷键…',
			'settings.keybinding.recordingCancelHint' => '按 Esc 取消',
			'settings.keybinding.mouseHint' => '也可绑定鼠标侧键（后退 / 前进）或中键',
			'settings.keybinding.mouseNotSupportedInScope' => '此区域不处理鼠标按键，请改用键盘',
			'settings.keybinding.capabilityKeyboardOnly' => '本区域只接受键盘按键',
			'settings.keybinding.capabilityKeyboardAndMouse' => '本区域接受键盘按键，以及鼠标中键 / 侧键',
			'settings.keybinding.capabilityKeyboardAndMouseMobile' => '本区域接受键盘按键，以及鼠标中键 / 前进键（后退键已被系统用作返回，无法绑定）',
			'settings.keybinding.rejectMultipleButtons' => '请一次只按一个鼠标键',
			'settings.keybinding.rejectPlatformBack' => '该按键已被系统用作「返回」，绑定后会返回两次',
			'settings.keybinding.detectedLabel' => '检测到',
			'settings.keybinding.reservedKey' => '该按键为系统保留，无法绑定',
			'settings.keybinding.reservedForGlobalBack' => ({required Object action}) => '该按键是「${action}」的快捷键，本区域保留给它，否则在这里就退不出去了',
			'settings.keybinding.conflictTitle' => '快捷键冲突',
			'settings.keybinding.conflictMessage' => ({required Object action}) => '该组合已绑定到「${action}」，继续将解除其原有绑定。',
			'settings.keybinding.conflictContinue' => '仍然绑定',
			'settings.keybinding.shadowWarningTitle' => '全局快捷键重叠',
			'settings.keybinding.shadowWarningMessage' => ({required Object action}) => '该组合已全局绑定到「${action}」。在此绑定会在本区域内覆盖该动作。',
			'settings.keybinding.globalShadowedMessage' => ({required Object scope, required Object action}) => '该组合已在「${scope}」中绑定到「${action}」，进入该区域后此全局快捷键会被其覆盖。',
			'settings.keybinding.searchHint' => '搜索快捷键…',
			'settings.keybinding.scopeGlobal' => '全局',
			'settings.keybinding.scopeGallery' => '图库',
			'settings.keybinding.scopeVideo' => '视频',
			'settings.keybinding.categoryNavigation' => '导航',
			'settings.keybinding.categoryZoom' => '缩放',
			'settings.keybinding.categoryPlayback' => '播放控制',
			'settings.keybinding.categorySeek' => '进度',
			'settings.keybinding.categoryVolume' => '音量',
			'settings.keybinding.categoryDisplay' => '显示',
			'settings.keybinding.actionGlobalBack' => '返回',
			'settings.keybinding.actionGalleryNext' => '下一张',
			'settings.keybinding.actionGalleryPrevious' => '上一张',
			'settings.keybinding.actionGalleryZoomIn' => '放大',
			'settings.keybinding.actionGalleryZoomOut' => '缩小',
			'settings.keybinding.actionGalleryResetZoom' => '重置缩放',
			'settings.keybinding.actionGalleryPlayPause' => '播放 / 暂停',
			'settings.keybinding.actionGallerySeekBackward' => '快退',
			'settings.keybinding.actionGallerySeekForward' => '快进',
			'settings.keybinding.actionGalleryToggleMute' => '静音切换',
			'settings.keybinding.actionPlayPause' => '播放 / 暂停',
			_ => null,
		} ?? switch (path) {
			'settings.keybinding.actionSpeedUp' => '加快倍速',
			'settings.keybinding.actionSpeedDown' => '减慢倍速',
			'settings.keybinding.actionSeekForward' => '快进',
			'settings.keybinding.actionSeekBackward' => '快退',
			'settings.keybinding.actionVolumeUp' => '增大音量',
			'settings.keybinding.actionVolumeDown' => '减小音量',
			'settings.keybinding.actionToggleMute' => '静音切换',
			'settings.keybinding.actionToggleFullscreen' => '全屏切换',
			'settings.keybinding.seekLongPressHint' => '长按快进 / 快退键可触发长按倍速模式',
			'settings.keybinding.zoomSectionTitle' => '画面缩放（固定）',
			'settings.keybinding.zoomFixedNote' => '以下快捷键为固定，无法修改',
			'settings.keybinding.zoomScaleLabel' => '缩放画面',
			'settings.keybinding.zoomScaleHint' => 'Ctrl + 滚轮',
			'settings.keybinding.zoomRotateLabel' => '旋转画面',
			'settings.keybinding.zoomRotateHint' => 'Shift + 滚轮',
			'settings.keybinding.zoomPinchGesture' => '双指捏合',
			'settings.keybinding.zoomTwoFingerRotateGesture' => '双指旋转',
			'settings.gestureControl' => '手势控制',
			'settings.leftDoubleTapRewind' => '左侧双击后退',
			'settings.rightDoubleTapFastForward' => '右侧双击快进',
			'settings.doubleTapPause' => '双击暂停',
			'settings.rightVerticalSwipeVolume' => '右侧上下滑动调整音量（进入新页面时生效）',
			'settings.leftVerticalSwipeBrightness' => '左侧上下滑动调整亮度（进入新页面时生效）',
			'settings.longPressFastForward' => '长按快进',
			'settings.enableMouseHoverShowToolbar' => '鼠标悬浮时显示工具栏',
			'settings.enableMouseHoverShowToolbarInfo' => '开启后，当鼠标悬浮在播放器上移动时会自动显示工具栏，停止移动3秒后自动隐藏',
			'settings.enableHorizontalDragSeek' => '横向滑动调整进度',
			'settings.enableVideoGestureZoom' => '双指缩放视频画面',
			'settings.enableVideoGestureZoomInfo' => '双指捏合（桌面端为 Ctrl + 鼠标滚轮）缩放视频画面，缩放后可拖动移动画面。',
			'settings.showCenterPlayPauseButton' => '中央播放/暂停按钮',
			'settings.showCenterPlayPauseButtonDesc' => '显示播放器中央的大号播放/暂停按钮。',
			'settings.audioVideoConfig' => '音视频配置',
			'settings.expandBuffer' => '扩大缓冲区',
			'settings.expandBufferInfo' => '开启后预读更多视频，网络不稳时更少卡顿，但会多占用内存',
			'settings.videoSyncMode' => '视频同步模式',
			'settings.videoSyncModeSubtitle' => '音视频同步策略',
			'settings.hardwareDecodingMode' => '硬解模式',
			'settings.hardwareDecodingModeSubtitle' => '硬件解码设置',
			'settings.enableHardwareAcceleration' => '启用硬件加速',
			'settings.enableHardwareAccelerationInfo' => '开启硬件加速可以提高解码性能，但某些设备可能不兼容',
			'settings.videoSyncAudio' => '音频同步',
			'settings.videoSyncDisplayResample' => '显示重采样',
			'settings.videoSyncDisplayResampleVdrop' => '显示重采样(丢帧)',
			'settings.videoSyncDisplayResampleDesync' => '显示重采样(去同步)',
			'settings.videoSyncDisplayTempo' => '显示节拍',
			'settings.videoSyncDisplayVdrop' => '显示丢视频帧',
			'settings.videoSyncDisplayAdrop' => '显示丢音频帧',
			'settings.videoSyncDisplayDesync' => '显示去同步',
			'settings.videoSyncDesync' => '去同步',
			'settings.forumSettings.name' => '论坛',
			'settings.forumSettings.configureYourForumSettings' => '配置您的论坛设置',
			'settings.gallerySettings.gallerySettingsTitle' => '图库设置',
			'settings.gallerySettings.gallerySettingsSubtitle' => '配置图库查看器偏好',
			'settings.gallerySettings.defaultViewerQuality' => '默认清晰度',
			'settings.gallerySettings.defaultViewerQualityDesc' => '打开图库查看器时默认显示哪一种清晰度。',
			'settings.blockSettings.title' => '内容屏蔽',
			'settings.blockSettings.subtitle' => '当视频或图库的标题命中关键词或正则、带有被屏蔽的标签，或来自被屏蔽的用户时，自动隐藏。所有匹配都在本地完成，不会上传。',
			'settings.blockSettings.blocked' => '已屏蔽',
			'settings.blockSettings.reveal' => '显示',
			'settings.blockSettings.reblock' => '重新屏蔽',
			'settings.blockSettings.why' => '为何被屏蔽',
			'settings.blockSettings.manageRules' => '管理屏蔽规则',
			'settings.blockSettings.reasonKeyword' => ({required Object value}) => '标题包含「${value}」',
			'settings.blockSettings.reasonRegex' => ({required Object value}) => '标题匹配正则「${value}」',
			'settings.blockSettings.reasonUser' => '来自已屏蔽的用户',
			'settings.blockSettings.reasonTag' => ({required Object value}) => '带有标签「${value}」',
			'settings.blockSettings.addRule' => '添加规则',
			'settings.blockSettings.editRule' => '编辑规则',
			'settings.blockSettings.deleteRule' => '删除规则',
			'settings.blockSettings.ruleType' => '规则类型',
			'settings.blockSettings.keyword' => '关键词',
			'settings.blockSettings.regex' => '正则',
			'settings.blockSettings.userId' => '用户',
			'settings.blockSettings.tag' => '标签',
			'settings.blockSettings.value' => '要匹配的内容',
			'settings.blockSettings.caseSensitive' => '区分大小写',
			'settings.blockSettings.regexHint' => '例如 预告|花絮',
			'settings.blockSettings.valueRequired' => '请输入要匹配的内容',
			'settings.blockSettings.invalidRegex' => '正则表达式格式有误',
			'settings.blockSettings.noRules' => '还没有规则，点右下角的 + 添加',
			'settings.blockSettings.blockUser' => '屏蔽',
			'settings.blockSettings.unblockUser' => '取消屏蔽',
			'settings.blockSettings.blockUserConfirm' => ({required Object name}) => '确定屏蔽「${name}」吗？TA 的视频和图库会在列表和搜索中被隐藏。',
			'settings.blockSettings.userBlocked' => '已屏蔽该用户',
			'settings.blockSettings.userUnblocked' => '已取消屏蔽',
			'settings.blockSettings.selectTags' => '选择标签',
			'settings.blockSettings.tagRequired' => '请至少选择一个标签',
			'settings.blockSettings.blockTag' => '本地屏蔽此标签',
			'settings.blockSettings.unblockTag' => '取消屏蔽此标签',
			'settings.blockSettings.tagBlocked' => '已屏蔽该标签',
			'settings.blockSettings.tagUnblocked' => '已取消屏蔽该标签',
			'settings.blockSettings.exportRules' => '导出',
			'settings.blockSettings.importRules' => '导入',
			'settings.blockSettings.importExport' => '导入 / 导出',
			'settings.blockSettings.exportSuccess' => '规则已导出',
			'settings.blockSettings.exportFailed' => '导出失败',
			'settings.blockSettings.importSuccess' => ({required Object count}) => '已导入 ${count} 条规则',
			'settings.blockSettings.importFailed' => '导入失败',
			'settings.blockSettings.regexHelp' => '正则帮助',
			'settings.blockSettings.regexHelpTitle' => '正则表达式参考',
			'settings.blockSettings.regexHelpIntro' => '正则能比关键词更灵活地匹配标题。下面是几个常见写法：',
			'settings.blockSettings.regexHelpTapHint' => '点击示例即可直接填入。',
			'settings.blockSettings.regexEx1Pattern' => '预告|花絮|彩蛋',
			'settings.blockSettings.regexEx1Desc' => '用「|」匹配其中任意一个词（表示「或」）',
			'settings.blockSettings.regexEx2Pattern' => '^【.*】',
			'settings.blockSettings.regexEx2Desc' => '匹配以【…】开头的标题',
			'settings.blockSettings.regexEx3Pattern' => '合集\$',
			'settings.blockSettings.regexEx3Desc' => '匹配以「合集」结尾的标题',
			'settings.blockSettings.regexEx4Pattern' => '第.话',
			'settings.blockSettings.regexEx4Desc' => '「.」代表任意一个字，可匹配「第1话」「第X话」',
			'settings.blockSettings.regexEx5Pattern' => '\\d{4}',
			'settings.blockSettings.regexEx5Desc' => '「\\d」是数字，{4} 表示连续 4 位，可匹配年份等',
			'settings.blockSettings.regexEx1Sample' => '新作预告抢先看',
			'settings.blockSettings.regexEx2Sample' => '【合集】夏日特辑',
			'settings.blockSettings.regexEx3Sample' => '夏日泳装合集',
			'settings.blockSettings.regexEx4Sample' => '番外 第3话 上线',
			'settings.blockSettings.regexEx5Sample' => '2024 年度精选',
			'settings.blockSettings.regexHelpSampleLabel' => '示例标题',
			'settings.blockSettings.regexHelpMatchedTag' => '会被屏蔽',
			'settings.blockSettings.regexHelpNoMatch' => '未命中',
			'settings.blockSettings.regexEx6Pattern' => '[完未]结',
			'settings.blockSettings.regexEx6Desc' => '「[完未]」表示「完」或「未」其中一个字，可匹配 完结 / 未结',
			'settings.blockSettings.regexEx6Sample' => '番剧 完结 合集',
			'settings.blockSettings.regexEx7Pattern' => '(预告|宣传)片',
			'settings.blockSettings.regexEx7Desc' => '小括号 () 把多个词归为一组，可匹配 预告片 或 宣传片',
			'settings.blockSettings.regexEx7Sample' => '首部宣传片公开',
			'settings.blockSettings.regexEx8Pattern' => '预告(片)?',
			'settings.blockSettings.regexEx8Desc' => '(片)? 表示「片」可有可无，可匹配 预告 或 预告片',
			'settings.blockSettings.regexEx8Sample' => '新作预告 上线',
			'settings.blockSettings.regexEx9Pattern' => '哈+',
			'settings.blockSettings.regexEx9Desc' => '「+」表示前一个字一个或多个，可匹配 哈、哈哈、哈哈哈',
			'settings.blockSettings.regexEx9Sample' => '搞笑 哈哈哈 合集',
			'settings.blockSettings.regexEx10Pattern' => '预告.*版',
			'settings.blockSettings.regexEx10Desc' => '「.*」匹配中间任意内容，可匹配「预告…版」',
			'settings.blockSettings.regexEx10Sample' => '预告 完整版 公开',
			'settings.chatSettings.name' => '聊天',
			'settings.chatSettings.configureYourChatSettings' => '配置您的聊天设置',
			'settings.hardwareDecodingAuto' => '自动',
			'settings.hardwareDecodingAutoCopy' => '自动复制',
			'settings.hardwareDecodingAutoSafe' => '自动安全',
			'settings.hardwareDecodingNo' => '禁用',
			'settings.hardwareDecodingYes' => '强制启用',
			'settings.cdnDistributionStrategy' => '内容分发策略',
			'settings.cdnDistributionStrategyDesc' => '选择视频源服务器的分发策略，可优化加载速度',
			'settings.cdnDistributionStrategyLabel' => '分发策略',
			'settings.cdnDistributionStrategyNoChange' => '不修改（使用原服务器）',
			'settings.cdnDistributionStrategyAuto' => '自动选择（最快服务器）',
			'settings.cdnDistributionStrategySpecial' => '指定服务器',
			'settings.cdnSpecialServer' => '指定服务器',
			'settings.cdnRefreshServerListHint' => '请先点击下方按钮刷新服务器列表',
			'settings.cdnRefreshButton' => '刷新',
			'settings.cdnFastRingServers' => '快速环服务器',
			'settings.cdnRefreshServerListTooltip' => '刷新服务器列表',
			'settings.cdnSpeedTestButton' => '测速',
			'settings.cdnSpeedTestingButton' => ({required Object count}) => '测速中 (${count})',
			'settings.cdnNoServerDataHint' => '暂无服务器数据，请点击刷新按钮',
			'settings.cdnTestingStatus' => '测速中',
			'settings.cdnUnreachableStatus' => '不可达',
			'settings.cdnNotTestedStatus' => '未测速',
			'settings.downloadSettings.downloadSettings' => '下载设置',
			'settings.downloadSettings.enableDownloadNotifications' => '下载通知',
			'settings.downloadSettings.enableDownloadNotificationsDescription' => '单个下载完成或失败时弹出系统通知',
			'settings.downloadSettings.notificationPermissionDenied' => '通知权限被拒绝。应用内通知仍可用；如需系统通知请在系统设置中开启。',
			'settings.downloadSettings.storagePermissionStatus' => '存储权限状态',
			'settings.downloadSettings.accessPublicDirectoryNeedStoragePermission' => '访问公共目录需要存储权限',
			'settings.downloadSettings.checkingPermissionStatus' => '检查权限状态...',
			'settings.downloadSettings.storagePermissionGranted' => '已授权存储权限',
			'settings.downloadSettings.storagePermissionNotGranted' => '需要存储权限',
			'settings.downloadSettings.storagePermissionGrantSuccess' => '存储权限授权成功',
			'settings.downloadSettings.storagePermissionGrantFailedButSomeFeaturesMayBeLimited' => '存储权限授权失败，部分功能可能受限',
			'settings.downloadSettings.storagePermissionRationale' => '为了把文件下载到你选择的位置，应用需要存储权限。\n\nAndroid 11 及以上需要授予「所有文件访问权限」才能写入公共目录；不授予的话，文件会保存到应用专用目录。',
			'settings.downloadSettings.storagePermissionRationaleLegacy' => '为了把文件下载到你选择的位置，应用需要存储权限。\n\n不授予的话，文件会保存到应用专用目录。',
			'settings.downloadSettings.grantStoragePermission' => '授权存储权限',
			'settings.downloadSettings.customDownloadPath' => '自定义下载位置',
			'settings.downloadSettings.customDownloadPathDescription' => '启用后可以为下载的文件选择自定义保存位置',
			'settings.downloadSettings.customDownloadPathTip' => '💡 提示：选择公共目录（如下载文件夹）需要授予存储权限，建议优先使用推荐路径',
			'settings.downloadSettings.androidWarning' => 'Android提示：避免选择公共目录（如下载文件夹），建议使用应用专用目录以确保访问权限。',
			'settings.downloadSettings.publicDirectoryPermissionTip' => '⚠️ 注意：您选择的是公共目录，需要存储权限才能正常下载文件',
			'settings.downloadSettings.permissionRequiredForPublicDirectory' => '选择公共目录需要存储权限',
			'settings.downloadSettings.currentDownloadPath' => '当前下载路径',
			'settings.downloadSettings.actualDownloadPath' => '实际下载路径',
			'settings.downloadSettings.defaultAppDirectory' => '应用默认目录',
			'settings.downloadSettings.permissionGranted' => '已授权',
			'settings.downloadSettings.permissionRequired' => '需要权限',
			'settings.downloadSettings.enableCustomDownloadPath' => '启用自定义下载路径',
			'settings.downloadSettings.disableCustomDownloadPath' => '关闭时使用应用默认路径',
			'settings.downloadSettings.customDownloadPathLabel' => '自定义下载路径',
			'settings.downloadSettings.selectDownloadFolder' => '选择下载文件夹',
			'settings.downloadSettings.recommendedPath' => '推荐路径',
			'settings.downloadSettings.selectFolder' => '选择文件夹',
			'settings.downloadSettings.filenameTemplate' => '文件命名模板',
			'settings.downloadSettings.filenameTemplateDescription' => '自定义下载文件的命名规则，支持变量替换',
			'settings.downloadSettings.videoFilenameTemplate' => '视频文件命名模板',
			'settings.downloadSettings.galleryFolderTemplate' => '图库文件夹命名模板',
			'settings.downloadSettings.imageFilenameTemplate' => '单张图片命名模板',
			'settings.downloadSettings.resetToDefault' => '重置为默认值',
			'settings.downloadSettings.supportedVariables' => '支持的变量',
			'settings.downloadSettings.supportedVariablesDescription' => '在文件命名模板中可以使用以下变量：',
			'settings.downloadSettings.copyVariable' => '复制变量',
			'settings.downloadSettings.variableCopied' => '变量已复制',
			'settings.downloadSettings.warningPublicDirectory' => '警告：选择的是公共目录，可能无法访问。建议选择应用专用目录。',
			'settings.downloadSettings.downloadPathUpdated' => '下载路径已更新',
			'settings.downloadSettings.selectPathFailed' => '选择路径失败',
			'settings.downloadSettings.pickerAlreadyActive' => '目录选择器已在运行',
			'settings.downloadSettings.unsupportedStorageVolume' => '不支持的存储位置，请选择设备存储或 SD 卡中的目录',
			'settings.downloadSettings.recommendedPathSet' => '已设置为推荐路径',
			'settings.downloadSettings.setRecommendedPathFailed' => '设置推荐路径失败',
			'settings.downloadSettings.templateResetToDefault' => '已重置为默认模板',
			'settings.downloadSettings.functionalTest' => '功能测试',
			'settings.downloadSettings.testInProgress' => '测试中...',
			'settings.downloadSettings.runTest' => '运行测试',
			'settings.downloadSettings.testDownloadPathAndPermissions' => '测试下载路径和权限配置是否正常工作',
			'settings.downloadSettings.testResults' => '测试结果',
			'settings.downloadSettings.testCompleted' => '测试完成',
			'settings.downloadSettings.testMultisegmentDomain' => '值域校验（多段 / 超段 / 逃逸形状）',
			'settings.downloadSettings.testMultisegmentPaths' => '多段结构渲染（issue',
			'settings.downloadSettings.testPassed' => '项通过',
			'settings.downloadSettings.testFailed' => '测试失败',
			'settings.downloadSettings.testStoragePermissionCheck' => '存储权限检查',
			'settings.downloadSettings.testStoragePermissionGranted' => '已获得存储权限',
			'settings.downloadSettings.testStoragePermissionMissing' => '缺少存储权限，部分功能可能受限',
			'settings.downloadSettings.testPermissionCheckFailed' => '权限检查失败',
			'settings.downloadSettings.testDownloadPathValidation' => '下载路径验证',
			'settings.downloadSettings.testPathValidationFailed' => '路径验证失败',
			'settings.downloadSettings.testFilenameTemplateValidation' => '文件命名模板验证',
			'settings.downloadSettings.testAllTemplatesValid' => '所有模板都有效',
			'settings.downloadSettings.testSomeTemplatesInvalid' => '部分模板包含无效字符',
			'settings.downloadSettings.testTemplateValidationFailed' => '模板验证失败',
			'settings.downloadSettings.testDirectoryOperationTest' => '目录操作测试',
			'settings.downloadSettings.testDirectoryOperationNormal' => '目录创建和文件写入正常',
			'settings.downloadSettings.testDirectoryOperationFailed' => '目录操作失败',
			'settings.downloadSettings.testVideoTemplate' => '视频模板',
			'settings.downloadSettings.testGalleryTemplate' => '图库模板',
			'settings.downloadSettings.testImageTemplate' => '图片模板',
			'settings.downloadSettings.testValid' => '有效',
			'settings.downloadSettings.testInvalid' => '无效',
			'settings.downloadSettings.testSuccess' => '成功',
			'settings.downloadSettings.testCorrect' => '正确',
			'settings.downloadSettings.testError' => '错误',
			'settings.downloadSettings.testPath' => '测试路径',
			'settings.downloadSettings.testBasePath' => '基础路径',
			'settings.downloadSettings.testDirectoryCreation' => '目录创建',
			'settings.downloadSettings.testFileWriting' => '文件写入',
			'settings.downloadSettings.testFileContent' => '文件内容',
			'settings.downloadSettings.checkingPathStatus' => '检查路径状态...',
			'settings.downloadSettings.unableToGetPathStatus' => '无法获取路径状态',
			'settings.downloadSettings.actualPathDifferentFromSelected' => '注意：实际使用路径与选择路径不同',
			'settings.downloadSettings.grantPermission' => '授权权限',
			'settings.downloadSettings.fixIssue' => '修复问题',
			'settings.downloadSettings.issueFixed' => '问题已修复',
			'settings.downloadSettings.fixFailed' => '修复失败，请手动处理',
			'settings.downloadSettings.lackStoragePermission' => '缺少存储权限',
			'settings.downloadSettings.cannotAccessPublicDirectory' => '无法访问公共目录，需要"所有文件访问权限"',
			'settings.downloadSettings.cannotCreateDirectory' => '无法创建目录',
			'settings.downloadSettings.directoryNotWritable' => '目录不可写',
			'settings.downloadSettings.insufficientSpace' => '可用空间不足',
			'settings.downloadSettings.pathValid' => '路径有效',
			'settings.downloadSettings.validationFailed' => '验证失败',
			'settings.downloadSettings.usingDefaultAppDirectory' => '使用默认应用目录',
			'settings.downloadSettings.appPrivateDirectory' => '应用专用目录',
			'settings.downloadSettings.appPrivateDirectoryDesc' => '安全可靠，无需额外权限',
			'settings.downloadSettings.downloadDirectory' => '下载目录',
			'settings.downloadSettings.downloadDirectoryDesc' => '系统默认下载位置，便于管理',
			'settings.downloadSettings.moviesDirectory' => '影片目录',
			'settings.downloadSettings.moviesDirectoryDesc' => '系统影片目录，媒体应用可识别',
			'settings.downloadSettings.documentsDirectory' => '文档目录',
			'settings.downloadSettings.documentsDirectoryDesc' => 'iOS应用文档目录',
			'settings.downloadSettings.requiresStoragePermission' => '需要存储权限才能访问',
			'settings.downloadSettings.recommendedPaths' => '推荐路径',
			'settings.downloadSettings.externalAppPrivateDirectory' => '外部应用专用目录',
			'settings.downloadSettings.externalAppPrivateDirectoryDesc' => '外部存储的应用专用目录，用户可访问，空间较大',
			'settings.downloadSettings.internalAppPrivateDirectory' => '内部应用专用目录',
			'settings.downloadSettings.internalAppPrivateDirectoryDesc' => '应用内部存储，无需权限，空间较小',
			'settings.downloadSettings.appDocumentsDirectory' => '应用文档目录',
			'settings.downloadSettings.appDocumentsDirectoryDesc' => '应用专用文档目录，安全可靠',
			'settings.downloadSettings.downloadsFolder' => '下载文件夹',
			'settings.downloadSettings.downloadsFolderDesc' => '系统默认下载目录',
			'settings.downloadSettings.selectRecommendedDownloadLocation' => '选择一个推荐的下载位置',
			'settings.downloadSettings.noRecommendedPaths' => '暂无推荐路径',
			'settings.downloadSettings.recommended' => '推荐',
			'settings.downloadSettings.requiresPermission' => '需要权限',
			'settings.downloadSettings.authorizeAndSelect' => '授权并选择',
			'settings.downloadSettings.select' => '选择',
			'settings.downloadSettings.permissionAuthorizationFailed' => '权限授权失败，无法选择此路径',
			'settings.downloadSettings.pathValidationFailed' => '路径验证失败',
			'settings.downloadSettings.downloadPathSetTo' => '下载路径已设置为',
			'settings.downloadSettings.setPathFailed' => '设置路径失败',
			'settings.downloadSettings.variableTitle' => '标题',
			'settings.downloadSettings.variableTitletext' => '纯文本标题（过滤特殊符号，适用于外置存储）',
			'settings.downloadSettings.variableAuthorcache' => '作者首见名（作者改名不漂移）',
			'settings.downloadSettings.variableAuthor' => '作者名称',
			'settings.downloadSettings.variableUsername' => '作者用户名',
			'settings.downloadSettings.variableQuality' => '视频质量',
			'settings.downloadSettings.variableFilename' => '原始文件名',
			'settings.downloadSettings.variableId' => '内容ID',
			'settings.downloadSettings.variableCount' => '图库图片数量',
			'settings.downloadSettings.variableDate' => '当前日期 (YYYY-MM-DD)',
			'settings.downloadSettings.variableTime' => '当前时间 (HH-MM-SS)',
			'settings.downloadSettings.variableDatetime' => '当前日期时间 (YYYY-MM-DD_HH-MM-SS)',
			'settings.downloadSettings.downloadSettingsTitle' => '下载设置',
			'settings.downloadSettings.downloadSettingsSubtitle' => '配置下载路径和文件命名规则',
			'settings.downloadSettings.suchAsTitleQuality' => '例如: %title_%quality',
			'settings.downloadSettings.suchAsTitleId' => '例如: %title_%id',
			'settings.downloadSettings.suchAsTitleFilename' => '例如: %title_%filename',
			'settings.downloadSettings.structureSection' => '保存结构与命名',
			'settings.downloadSettings.structureSectionDescription' => '下载的文件按下方所选方式自动归入子文件夹。只影响之后的新下载，已经下载的不动。',
			'settings.downloadSettings.structureNoticeTitle' => '新功能：可按作者自动归档',
			'settings.downloadSettings.structureNoticeBody' => '在下方选择即可 · 只影响新下载的文件，已经下载的不动。',
			'settings.downloadSettings.presetFlat' => '平铺',
			'settings.downloadSettings.presetFlatDesc' => '全部文件直接放在下载根目录',
			'settings.downloadSettings.presetAuthor' => '按作者',
			'settings.downloadSettings.presetAuthorBadge' => '推荐',
			'settings.downloadSettings.presetAuthorDesc' => '每个作者一个文件夹 · 改名不漂移',
			'settings.downloadSettings.presetDate' => '按日期',
			'settings.downloadSettings.presetDateDesc' => '按下载日期归档',
			'settings.downloadSettings.presetCustomActive' => '当前生效',
			'settings.downloadSettings.structurePreviewLabel' => '效果预览',
			'settings.downloadSettings.structurePreviewNote' => '彩色段 = 组织层级，随所选方式即时变化。',
			'settings.downloadSettings.pathTooLongWarning' => '相对路径超过 200 字符，部分设备可能无法保存',
			'settings.downloadSettings.pathTemplateEditorEntry' => '自定义路径模板',
			'settings.downloadSettings.pathTemplateEditorEntryDesc' => '自己决定文件夹怎么分',
			'settings.downloadSettings.pathTemplateEditor.title' => '路径模板',
			'settings.downloadSettings.pathTemplateEditor.subtitle' => '给下载的文件自动分文件夹',
			'settings.downloadSettings.pathTemplateEditor.tabVideo' => '视频',
			'settings.downloadSettings.pathTemplateEditor.tabGallery' => '图库',
			'settings.downloadSettings.pathTemplateEditor.tabImage' => '单张图片',
			'settings.downloadSettings.pathTemplateEditor.previewLabel' => '预览 · 清洗后的真实落盘结果',
			'settings.downloadSettings.pathTemplateEditor.galleryPreviewLabel' => '预览 · 图库模板 = 文件夹名（内部图片按 ID 命名）',
			'settings.downloadSettings.pathTemplateEditor.addFolder' => '添加一层文件夹',
			'settings.downloadSettings.pathTemplateEditor.folderCapReached' => '已达文件夹层数上限',
			'settings.downloadSettings.pathTemplateEditor.folderSegmentHint' => '%authorcache、变量或固定文本',
			'settings.downloadSettings.pathTemplateEditor.fileSegmentHint' => '如 %title_%quality',
			'settings.downloadSettings.pathTemplateEditor.videoCapNote' => ({required Object max}) => '扩展名（.mp4）会自动添加 · 段内输入 / 自动拆为两层 · 最多 ${max} 层文件夹',
			'settings.downloadSettings.pathTemplateEditor.imageCapNote' => ({required Object max}) => '原扩展名会自动添加 · 段内输入 / 自动拆为两层 · 最多 ${max} 层文件夹',
			'settings.downloadSettings.pathTemplateEditor.galleryCapNote' => ({required Object max}) => '图库模板全部为文件夹段，最多 ${max} 层 · 内部图片沿用 图片ID.扩展名',
			'settings.downloadSettings.pathTemplateEditor.trayHint' => '点按插入到当前焦点段 · 长按查看说明',
			'settings.downloadSettings.pathTemplateEditor.emptySegment' => '空段',
			'settings.downloadSettings.pathTemplateEditor.emptySegmentSaveBlocked' => '无法保存：存在空段，请删除或填入内容',
			'settings.downloadSettings.pathTemplateEditor.tooManySegmentsSaveBlocked' => '无法保存：路径段数超过上限（最多 4 段），请合并或删减',
			'settings.downloadSettings.pathTemplateEditor.templateInvalidSaveBlocked' => '无法保存：模板含非法字符或格式无效',
			'settings.downloadSettings.pathTemplateEditor.variableInserted' => '变量已插入',
			'settings.downloadSettings.pathTemplateEditor.savedToast' => '已保存 · 只影响之后的新下载',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryContent' => '内容',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryAuthor' => '作者',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryTime' => '时间',
			'settings.downloadSettings.pathTemplateEditor.chipTitletext' => '纯文本标题',
			'settings.downloadSettings.pathTemplateEditor.chipAuthorcache' => '作者名·固定',
			'settings.downloadSettings.pathTemplateEditor.chipDate' => '日期',
			'settings.downloadSettings.pathTemplateEditor.chipTime' => '时间',
			'settings.downloadSettings.pathTemplateEditor.chipDatetime' => '日期时间',
			'settings.downloadSettings.pathTemplateEditor.chipCount' => '序号',
			'favoriteTags.title' => '收藏标签',
			'favoriteTags.emptyIwara' => '还没有收藏的 Iwara 标签',
			'favoriteTags.emptyOreno3d' => '还没有收藏',
			'favoriteTags.addIwaraTag' => '添加 Iwara 标签',
			'favoriteTags.quickPickHint' => '收藏的条目会出现在搜索的快速选择中。',
			'favoriteTags.pickerTitle' => '选择 Oreno3D',
			'favoriteTags.searchHint' => '按名称或原文搜索',
			'favoriteTags.worksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('zh'))(n, one: '${n} 作品', other: '${n} 作品', ), 
			'favoriteTags.browseEntry' => '浏览 原作 / 角色 / 标签',
			'favoriteTags.favoritesSection' => '收藏',
			'favoriteTags.addFavorite' => '添加',
			'favoriteTags.iwaraTitle' => '收藏的 Iwara 标签',
			'favoriteTags.oreno3dTitle' => '收藏的 Oreno3d 标签',
			'favoriteTags.changeTag' => '更换标签',
			'favoriteTags.switchToText' => '文本搜索',
			'oreno3d.name' => 'Oreno3D',
			'oreno3d.tags' => '标签',
			'oreno3d.characters' => '角色',
			'oreno3d.origin' => '原作',
			'oreno3d.thirdPartyTagsExplanation' => '此处显示的**标签**、**角色**和**原作**信息来自第三方站点 **Oreno3D**，仅供参考。\n\n由于此信息来源只有日文，目前缺乏国际化适配。\n\n如果你有兴趣参与国际化建设，欢迎访问相关仓库贡献你的力量！',
			'oreno3d.sortTypes.hot' => '热门',
			'oreno3d.sortTypes.favorites' => '高评价',
			'oreno3d.sortTypes.latest' => '最新',
			'oreno3d.sortTypes.popularity' => '人气',
			'oreno3d.errors.requestFailed' => '请求失败，状态码',
			'oreno3d.errors.connectionTimeout' => '连接超时，请检查网络连接',
			'oreno3d.errors.sendTimeout' => '发送请求超时',
			'oreno3d.errors.receiveTimeout' => '接收响应超时',
			'oreno3d.errors.badCertificate' => '证书验证失败',
			'oreno3d.errors.resourceNotFound' => '请求的资源不存在',
			'oreno3d.errors.accessDenied' => '访问被拒绝，可能需要验证或权限',
			'oreno3d.errors.serverError' => '服务器内部错误',
			'oreno3d.errors.serviceUnavailable' => '服务暂时不可用',
			'oreno3d.errors.requestCancelled' => '请求已取消',
			'oreno3d.errors.connectionError' => '网络连接错误，请检查网络设置',
			'oreno3d.errors.networkRequestFailed' => '网络请求失败',
			'oreno3d.errors.searchVideoError' => '搜索视频时发生未知错误',
			'oreno3d.errors.getPopularVideoError' => '获取热门视频时发生未知错误',
			'oreno3d.errors.getVideoDetailError' => '获取视频详情时发生未知错误',
			'oreno3d.errors.parseVideoDetailError' => '获取并解析视频详情时发生未知错误',
			'oreno3d.errors.downloadFileError' => '下载文件时发生未知错误',
			'oreno3d.loading.gettingVideoInfo' => '正在获取视频信息...',
			'oreno3d.loading.cancel' => '取消',
			'oreno3d.messages.videoNotFoundOrDeleted' => '视频不存在或已被删除',
			'oreno3d.messages.unableToGetVideoPlayLink' => '无法获取视频播放链接',
			'oreno3d.messages.getVideoDetailFailed' => '获取视频详情失败',
			'signIn.pleaseLoginFirst' => '请先登录',
			'signIn.alreadySignedInToday' => '您今天已经签到过了！',
			'signIn.youDidNotStickToTheSignIn' => '您未能坚持签到。',
			'signIn.signInSuccess' => '签到成功！',
			'signIn.signInFailed' => '签到失败，请稍后再试',
			'signIn.consecutiveSignIns' => '连续签到天数',
			'signIn.failureReason' => '未能坚持签到的原因',
			'signIn.selectDateRange' => '选择日期范围',
			'signIn.startDate' => '开始日期',
			'signIn.endDate' => '结束日期',
			'signIn.invalidDate' => '日期格式错误',
			'signIn.invalidDateRange' => '日期范围无效',
			'signIn.errorFormatText' => '日期格式错误',
			'signIn.errorInvalidText' => '日期范围无效',
			'signIn.errorInvalidRangeText' => '日期范围无效',
			'signIn.dateRangeCantBeMoreThanOneYear' => '日期范围不能超过1年',
			'signIn.signIn' => '签到',
			'signIn.signInRecord' => '签到记录',
			'signIn.totalSignIns' => '总成功签到',
			'signIn.pleaseSelectSignInStatus' => '请选择签到状态',
			'subscriptions.pleaseLoginFirstToViewYourSubscriptions' => '请登录以查看您的订阅内容。',
			'subscriptions.selectUser' => '选择用户',
			'subscriptions.noSubscribedUsers' => '暂无已订阅的用户',
			'subscriptions.showAllSubscribedUsersContent' => '显示所有已订阅用户的内容',
			'videoDetail.pipMode' => '画中画模式',
			'videoDetail.pipUnsupported' => '设备不支持画中画',
			'videoDetail.pipEnterFailed' => '进入画中画失败',
			'videoDetail.pipEnterOnLeaveHint' => '系统暂时没让小窗弹出，回到桌面即可进入小窗',
			'videoDetail.resumeFromLastPosition' => ({required Object position}) => '从上次播放位置继续播放: ${position}',
			'videoDetail.resumedFromHistoryTip' => ({required Object position}) => '已从 ${position} 继续播放',
			'videoDetail.restartFromBeginning' => '从头播放',
			'videoDetail.dismissResumeTip' => '知道了',
			'videoDetail.localInfo.videoInfo' => '视频信息',
			'videoDetail.localInfo.currentQuality' => '当前清晰度',
			'videoDetail.localInfo.duration' => '时长',
			'videoDetail.localInfo.resolution' => '分辨率',
			'videoDetail.localInfo.frameRate' => '帧率',
			'videoDetail.localInfo.frameRateValue' => ({required Object fps}) => '${fps} 帧/秒',
			'videoDetail.localInfo.frameRateInterpolated' => ({required Object fps, required Object from}) => '${fps} 帧/秒（补帧版，原片 ${from} 帧/秒）',
			'videoDetail.localInfo.frameRateHasInterpolated' => ({required Object fps, required Object to}) => '${fps} 帧/秒（原片，已有 ${to} 帧/秒补帧版）',
			'videoDetail.localInfo.fileInfo' => '文件信息',
			'videoDetail.localInfo.fileName' => '文件名',
			'videoDetail.localInfo.fileSize' => '文件大小',
			'videoDetail.localInfo.filePath' => '文件路径',
			'videoDetail.localInfo.copyPath' => '复制路径',
			'videoDetail.localInfo.openFolder' => '打开文件夹',
			'videoDetail.localInfo.pathCopiedToClipboard' => '路径已复制到剪贴板',
			'videoDetail.localInfo.openFolderFailed' => '打开文件夹失败',
			'videoDetail.videoIdIsEmpty' => '视频ID为空',
			'videoDetail.videoInfoIsEmpty' => '视频信息为空',
			'videoDetail.thisIsAPrivateVideo' => '这是一个私密视频',
			'videoDetail.getVideoInfoFailed' => '获取视频信息失败，请稍后再试',
			'videoDetail.noVideoSourceFound' => '未找到对应的视频源',
			'videoDetail.sourceFileMissingOnServer' => '视频文件在 Iwara 服务器上不存在（HTTP 404），网页端同样播放不了。可能是服务器故障，请稍后再试。',
			'videoDetail.qualityFileMissingOnServer' => ({required Object quality}) => '「${quality}」这一档的视频文件在服务器上不存在（HTTP 404），可以在清晰度菜单里换一档。',
			'videoDetail.playbackRetryExhausted' => '视频连续多次打不开，已停止自动重试。可以稍后点重试。',
			'videoDetail.tagCopiedToClipboard' => ({required Object tagId}) => '标签 "${tagId}" 已复制到剪贴板',
			'videoDetail.errorLoadingVideo' => '在加载视频时出现了错误',
			'videoDetail.play' => '播放',
			'videoDetail.pause' => '暂停',
			'videoDetail.exitAppFullscreen' => '退出应用全屏',
			'videoDetail.enterAppFullscreen' => '应用全屏',
			'videoDetail.exitSystemFullscreen' => '退出系统全屏',
			'videoDetail.enterSystemFullscreen' => '系统全屏',
			'videoDetail.seekTo' => '跳转到指定时间',
			'videoDetail.switchResolution' => '切换分辨率',
			'videoDetail.switchPlaybackSpeed' => '切换播放倍速',
			'videoDetail.rewindSeconds' => ({required Object num}) => '后退${num}秒',
			'videoDetail.fastForwardSeconds' => ({required Object num}) => '快进${num}秒',
			'videoDetail.playbackSpeedIng' => ({required Object rate}) => '正在以${rate}倍速播放',
			'videoDetail.brightness' => '亮度',
			'videoDetail.brightnessLowest' => '亮度已最低',
			'videoDetail.volume' => '音量',
			'videoDetail.volumeMuted' => '音量已静音',
			'videoDetail.restoreDefaultZoom' => '还原',
			'videoDetail.gestureGuide.sampleVideo' => '示例视频',
			'videoDetail.gestureGuide.title' => '手势与交互指引',
			'videoDetail.gestureGuide.viewGuide' => '查看手势与交互指引',
			'videoDetail.gestureGuide.firstTimeIntro' => '花几秒了解播放器手势，之后可随时在播放器设置里再次查看。',
			'videoDetail.gestureGuide.startWatching' => '知道了，开始观看',
			'videoDetail.gestureGuide.basicTitle' => '基础操作',
			'videoDetail.gestureGuide.zoomTitle' => '缩放 / 旋转 / 平移',
			'videoDetail.gestureGuide.restoreTip' => '点击右下角「还原」按钮可复位缩放、旋转与位置。',
			'videoDetail.gestureGuide.mTap' => '单击：显示 / 隐藏控制栏',
			'videoDetail.gestureGuide.mDoubleTap' => '双击：左侧后退 / 中央暂停 / 右侧快进',
			'videoDetail.gestureGuide.mHorizontalDrag' => '横向滑动：调整进度',
			'videoDetail.gestureGuide.mVerticalDrag' => '竖向滑动：左侧亮度 / 右侧音量',
			'videoDetail.gestureGuide.mLongPress' => '长按：临时倍速播放',
			'videoDetail.gestureGuide.mPinch' => '双指捏合：缩放画面',
			'videoDetail.gestureGuide.mRotate' => '双指旋转：旋转画面',
			'videoDetail.gestureGuide.dTap' => '单击：显示 / 隐藏控制栏',
			'videoDetail.gestureGuide.dDoubleTap' => '双击：左侧后退 / 中央暂停 / 右侧快进',
			'videoDetail.gestureGuide.dKeys' => '快退 / 快进键：单击瞬间跳转，长按进入倍速播放；调速键：常速播放时逐档调整倍速；空格：播放 / 暂停',
			'videoDetail.gestureGuide.dTrackpadPinch' => '触控板捏合：缩放画面',
			'videoDetail.gestureGuide.dTrackpadRotate' => '触控板旋转：旋转画面',
			'videoDetail.gestureGuide.dCtrlWheel' => 'Ctrl + 滚轮：以光标为中心缩放',
			'videoDetail.gestureGuide.dShiftWheel' => 'Shift + 滚轮：以光标为中心旋转',
			'videoDetail.gestureGuide.quest.title' => '熟悉你的 Quest 操作',
			'videoDetail.gestureGuide.quest.intro' => '看看手柄上的哪个键会做什么，再回到你的空间里试一试。',
			'videoDetail.gestureGuide.quest.videoTab' => '空间视频',
			'videoDetail.gestureGuide.quest.galleryTab' => '空间图库',
			'videoDetail.gestureGuide.quest.scopeNote' => '适用于 Quest 空间中的幕布与窗口。可随时从播放器设置重新打开。',
			'videoDetail.gestureGuide.quest.catalog' => '选择一个操作',
			'videoDetail.gestureGuide.quest.lessonCount' => ({required Object current, required Object total}) => '${current} / ${total}',
			'videoDetail.gestureGuide.quest.previous' => '上一个',
			'videoDetail.gestureGuide.quest.next' => '下一个操作',
			'videoDetail.gestureGuide.quest.replay' => '重播示范',
			'videoDetail.gestureGuide.quest.pauseDemo' => '暂停示范',
			'videoDetail.gestureGuide.quest.resumeDemo' => '继续示范',
			'videoDetail.gestureGuide.quest.looping' => '操作示范',
			'videoDetail.gestureGuide.quest.still' => '静态示意',
			'videoDetail.gestureGuide.quest.done' => '知道了，继续',
			'videoDetail.gestureGuide.quest.leftController' => '左手',
			'videoDetail.gestureGuide.quest.rightController' => '右手',
			'videoDetail.gestureGuide.quest.trigger' => '食指扳机',
			_ => null,
		} ?? switch (path) {
			'videoDetail.gestureGuide.quest.grip' => '侧握键',
			'videoDetail.gestureGuide.quest.bothGrips' => '双手侧握键',
			'videoDetail.gestureGuide.quest.stick' => '摇杆',
			'videoDetail.gestureGuide.quest.handTracking' => '手势追踪',
			'videoDetail.gestureGuide.quest.ready' => '准备',
			'videoDetail.gestureGuide.quest.press' => '按下',
			'videoDetail.gestureGuide.quest.hold' => '保持',
			'videoDetail.gestureGuide.quest.release' => '松开',
			'videoDetail.gestureGuide.quest.result' => '查看效果',
			'videoDetail.gestureGuide.quest.pinch' => '捏合',
			'videoDetail.gestureGuide.quest.selectTitle' => '用射线点选',
			'videoDetail.gestureGuide.quest.selectBody' => '将射线对准按钮，轻扣并松开食指扳机即可选择。控制面板上的播放、设置和滑块都可以这样操作。',
			'videoDetail.gestureGuide.quest.selectHint' => '食指扳机在圆盘背面；手柄内侧的侧握键用于抓取窗口。',
			'videoDetail.gestureGuide.quest.panelTitle' => '唤出或收起面板',
			'videoDetail.gestureGuide.quest.panelBody' => '将射线移到控制面板外，轻扣并松开食指扳机，切换面板的显示状态。用手时，在面板外轻捏一下也可以。',
			'videoDetail.gestureGuide.quest.panelHint' => '短按后松开即可。按住拖动是在操作画面或窗口，不会切换面板。',
			'videoDetail.gestureGuide.quest.playTitle' => '播放与暂停',
			'videoDetail.gestureGuide.quest.playBody' => '射线离开控制面板后，按右手 A 或左手 X，切换视频播放与暂停。也可以直接点控制面板上的播放按钮。',
			'videoDetail.gestureGuide.quest.playHint' => '这是默认快捷键，可在空间播放器设置中关闭。射线停在面板上时，按键优先操作面板。',
			'videoDetail.gestureGuide.quest.seekTitle' => '用摇杆调整进度',
			'videoDetail.gestureGuide.quest.seekBody' => '任一摇杆向左或向右轻拨一次，后退或快进 5 秒。持续推住会逐渐加速，预览目标时间，松开摇杆后才跳转。',
			'videoDetail.gestureGuide.quest.seekHint' => '操作这只摇杆时，让它的射线离开控制面板；指向面板时摇杆会滚动面板。',
			'videoDetail.gestureGuide.quest.browseTitle' => '用摇杆翻阅图库',
			'videoDetail.gestureGuide.quest.browseBody' => '任一摇杆向左或向右拨动，查看上一项或下一项，按住可连续翻阅。也可以用射线点选胶片条中的缩略图。',
			'videoDetail.gestureGuide.quest.browseHint' => '图库中的视频也按“项”翻阅。射线指向控制面板时，摇杆用于滚动面板。',
			'videoDetail.gestureGuide.quest.swipeTitle' => '按住画面，横拖翻页',
			'videoDetail.gestureGuide.quest.swipeBody' => '对准大图，按住食指扳机向左拖动，出现翻页提示后松开，进入下一项；向右拖则返回上一项。捏合拖动也可以。',
			'videoDetail.gestureGuide.quest.swipeHint' => '图片在 1× 时才能横拖翻页，图库里的视频也支持。拖动时舞台保持原位，松开才换图。',
			'videoDetail.gestureGuide.quest.zoomTitle' => '放大图片细节',
			'videoDetail.gestureGuide.quest.zoomBody' => '对准图片中想看的位置，按住食指扳机，再向上推摇杆放大，向下推缩小。缩放以射线按下的位置为中心。',
			'videoDetail.gestureGuide.quest.zoomHint' => '只放大图片内容，窗口大小不变。未按住图片时，摇杆上下调整的是观看距离。',
			'videoDetail.gestureGuide.quest.panTitle' => '移动细节与还原',
			'videoDetail.gestureGuide.quest.panBody' => '图片放大后，按住食指扳机拖动可查看其他部分。双击图片可在 2.5× 放大和还原之间切换，手势追踪下也可快速捏合两次。',
			'videoDetail.gestureGuide.quest.panHint' => '放大状态下，拖动用于平移；还原到 1× 后，横拖才会翻页。',
			'videoDetail.gestureGuide.quest.slideshowTitle' => '自动播放图库',
			'videoDetail.gestureGuide.quest.slideshowBody' => '看图片时，按 A / X 开始或暂停幻灯片；在控制面板中选择 3、5、10 或 20 秒的间隔，也可切换标准画质或原图。',
			'videoDetail.gestureGuide.quest.slideshowHint' => '遇到图库中的视频时，A / X 控制这段视频的播放与暂停。快捷键需在设置中保持开启。',
			'videoDetail.gestureGuide.quest.moveTitle' => '抓起并移动幕布',
			'videoDetail.gestureGuide.quest.moveBody' => '按住手柄内侧的侧握键，移动手柄，把幕布放到舒服的位置，再松开。观看时不必瞄准幕布即可抓起它。',
			'videoDetail.gestureGuide.quest.moveHint' => '瞄准应用窗口或控制面板时，会优先抓取那块窗口。全景视频用抓握调整朝向。',
			'videoDetail.gestureGuide.quest.scaleTitle' => '双手改变幕布大小',
			'videoDetail.gestureGuide.quest.scaleBody' => '同时按住两只手柄的侧握键，双手拉开放大，靠拢缩小。手势追踪时，也可双手同时捏住后拉开或靠拢。',
			'videoDetail.gestureGuide.quest.scaleHint' => '适用于平面或弧形幕布，图库舞台也支持。让射线离开控制面板；这会改变整块幕布的大小。',
			'videoDetail.gestureGuide.quest.distanceTitle' => '调整观看距离',
			'videoDetail.gestureGuide.quest.distanceBody' => '摇杆向上推远，向下拉近。抓着某块窗口时，摇杆上下会调整那块窗口的距离。音量请在控制面板中调节。',
			'videoDetail.gestureGuide.quest.distanceHint' => '射线要离开控制面板。图库中按住图片再推摇杆会改为缩放细节；全景视频调整的是观看视野。',
			'videoDetail.gestureGuide.quest.resizeTitle' => '拖动窗边与窗角',
			'videoDetail.gestureGuide.quest.resizeBody' => '射线靠近窗边时会亮起边框。对准边缘，按住扳机或捏合可移动窗口；对准角落，按住拖动可改变大小。',
			'videoDetail.gestureGuide.quest.resizeHint' => '应用窗口、控制面板和幕布使用同一套操作。应用窗口可调整宽高，幕布保持画面比例。',
			'videoDetail.gestureGuide.quest.navigationTitle' => '返回与空间设置',
			'videoDetail.gestureGuide.quest.navigationBody' => 'B / Y 每次返回一层：先关浮层或返回面板主页，再收起面板，最后回到应用。左手 Menu 键可直接唤出空间设置。',
			'videoDetail.gestureGuide.quest.navigationHint' => '右手 Meta 键由系统处理。使用系统回正可把视线前方重新设为中心，保留幕布大小和距离。',
			'videoDetail.gestureGuide.quest.handsTitle' => '放下手柄，用手操作',
			'videoDetail.gestureGuide.quest.handsBody' => '开启手势追踪后，用系统射线瞄准按钮，食指与拇指捏合并松开即可选择。播放、进度和图库翻页都可通过控制面板操作。',
			'videoDetail.gestureGuide.quest.handsHint' => '轻捏面板外可切换面板显隐；捏住窗边可移动，捏住窗角可缩放，双手捏住拉开可放大幕布。',
			'videoDetail.home' => '主页',
			'videoDetail.videoPlayer' => '视频播放器',
			'videoDetail.videoPlayerInfo' => '播放器信息',
			'videoDetail.moreSettings' => '更多设置',
			'videoDetail.videoPlayerFeatureInfo' => '播放器功能介绍',
			'videoDetail.autoRewind' => '自动重播',
			'videoDetail.rewindAndFastForward' => '左右两侧双击快进或后退',
			'videoDetail.volumeAndBrightness' => '左右两侧垂直滑动调整音量、亮度',
			'videoDetail.centerAreaDoubleTapPauseOrPlay' => '中心区域双击暂停或播放',
			'videoDetail.showVerticalVideoInFullScreen' => '在全屏时可以以竖屏方式显示竖屏视频',
			'videoDetail.keepLastVolumeAndBrightness' => '保持上次调整的音量、亮度',
			'videoDetail.setProxy' => '设置代理',
			'videoDetail.moreFeaturesToBeDiscovered' => '更多功能待发现...',
			'videoDetail.videoPlayerSettings' => '播放器设置',
			'videoDetail.commentCount' => ({required Object num}) => '评论 ${num} 条',
			'videoDetail.writeYourCommentHere' => '写下你的评论...',
			'videoDetail.authorOtherVideos' => '作者的其他视频',
			'videoDetail.relatedVideos' => '相关视频',
			'videoDetail.privateVideo' => '这是一个私密视频',
			'videoDetail.externalVideo' => '这是一个站外视频',
			'videoDetail.openInBrowser' => '在浏览器中打开',
			'videoDetail.resourceDeleted' => '这个视频貌似被删除了 :/',
			'videoDetail.noDownloadUrl' => '没有下载链接',
			'videoDetail.startDownloading' => '开始下载',
			'videoDetail.downloadFailed' => '下载失败，请稍后再试',
			'videoDetail.downloadSuccess' => '下载成功',
			'videoDetail.download' => '下载',
			'videoDetail.downloadManager' => '下载管理',
			'videoDetail.videoLoadError' => '视频加载错误',
			'videoDetail.resourceNotFound' => '资源未找到',
			'videoDetail.authorNoOtherVideos' => '作者暂无其他视频',
			'videoDetail.noRelatedVideos' => '暂无相关视频',
			'videoDetail.player.errorWhileLoadingVideoSource' => '在加载视频源时出现了错误',
			'videoDetail.player.errorWhileSettingUpListeners' => '在设置监听器时出现了错误',
			'videoDetail.player.serverFaultDetectedAutoSwitched' => '检测到服务器故障，已自动切换线路并重试',
			'videoDetail.skeleton.fetchingVideoInfo' => '正在获取视频信息...',
			'videoDetail.skeleton.fetchingVideoSources' => '正在获取视频源...',
			'videoDetail.skeleton.loadingVideo' => '正在加载视频...',
			'videoDetail.skeleton.applyingSolution' => '正在应用此分辨率...',
			'videoDetail.skeleton.addingListeners' => '正在连接视频服务器...',
			'videoDetail.skeleton.successFecthVideoDurationInfo' => '成功获取视频资源，开始加载视频...',
			'videoDetail.skeleton.successFecthVideoHeightInfo' => '加载完成',
			'videoDetail.cast.dlnaCast' => '投屏',
			'videoDetail.cast.unableToStartCastingSearch' => ({required Object error}) => '启动投屏搜索失败: ${error}',
			'videoDetail.cast.startCastingTo' => ({required Object deviceName}) => '开始投屏到 ${deviceName}',
			'videoDetail.cast.castFailed' => ({required Object error}) => '投屏失败: ${error}\n请尝试重新搜索设备或切换网络',
			'videoDetail.cast.castStopped' => '已停止投屏',
			'videoDetail.cast.deviceTypes.mediaRenderer' => '媒体播放器',
			'videoDetail.cast.deviceTypes.mediaServer' => '媒体服务器',
			'videoDetail.cast.deviceTypes.internetGatewayDevice' => '路由器',
			'videoDetail.cast.deviceTypes.basicDevice' => '基础设备',
			'videoDetail.cast.deviceTypes.dimmableLight' => '智能灯',
			'videoDetail.cast.deviceTypes.wlanAccessPoint' => '无线接入点',
			'videoDetail.cast.deviceTypes.wlanConnectionDevice' => '无线连接设备',
			'videoDetail.cast.deviceTypes.printer' => '打印机',
			'videoDetail.cast.deviceTypes.scanner' => '扫描仪',
			'videoDetail.cast.deviceTypes.digitalSecurityCamera' => '摄像头',
			'videoDetail.cast.deviceTypes.unknownDevice' => '未知设备',
			'videoDetail.cast.currentPlatformNotSupported' => '当前平台不支持投屏功能',
			'videoDetail.cast.unableToGetVideoUrl' => '无法获取视频地址，请稍后重试',
			'videoDetail.cast.stopCasting' => '停止投屏',
			'videoDetail.cast.dlnaCastSheet.title' => '远程投屏',
			'videoDetail.cast.dlnaCastSheet.close' => '关闭',
			'videoDetail.cast.dlnaCastSheet.searchingDevices' => '正在搜索设备...',
			'videoDetail.cast.dlnaCastSheet.searchPrompt' => '点击搜索按钮重新搜索投屏设备',
			'videoDetail.cast.dlnaCastSheet.searching' => '搜索中',
			'videoDetail.cast.dlnaCastSheet.searchAgain' => '重新搜索',
			'videoDetail.cast.dlnaCastSheet.noDevicesFound' => '未发现投屏设备\n请确保设备在同一网络下',
			'videoDetail.cast.dlnaCastSheet.searchingDevicesPrompt' => '正在搜索设备，请稍候...',
			'videoDetail.cast.dlnaCastSheet.cast' => '投屏',
			'videoDetail.cast.dlnaCastSheet.connectedTo' => ({required Object deviceName}) => '已连接到: ${deviceName}',
			'videoDetail.cast.dlnaCastSheet.notConnected' => '未连接设备',
			'videoDetail.cast.dlnaCastSheet.stopCasting' => '停止投屏',
			'videoDetail.cast.dlnaCastSheet.searchFinished' => ({required Object count}) => '搜索完成，找到 ${count} 台设备',
			'videoDetail.cast.dlnaCastSheet.protocolDlna' => 'DLNA',
			'videoDetail.cast.dlnaCastSheet.protocolGoogleCast' => 'Google Cast',
			'videoDetail.cast.dlnaCastSheet.addByIp' => '手动添加',
			'videoDetail.cast.dlnaCastSheet.addByIpTitle' => '手动添加设备',
			'videoDetail.cast.dlnaCastSheet.addByIpDesc' => '输入电视或盒子的 IP 地址。一般在电视的「设置 → 网络 → 网络状态」里能看到。',
			'videoDetail.cast.dlnaCastSheet.addByIpHint' => '例如 192.168.1.20',
			'videoDetail.cast.dlnaCastSheet.addByIpAction' => '查找',
			'videoDetail.cast.dlnaCastSheet.addByIpInvalid' => '地址格式不对，请输入类似 192.168.1.20 的 IPv4 地址',
			'videoDetail.cast.dlnaCastSheet.addByIpNotFound' => ({required Object host}) => '在 ${host} 上没有找到投屏设备',
			'videoDetail.cast.dlnaCastSheet.troubleshootTitle' => '找不到你的设备？',
			'videoDetail.cast.dlnaCastSheet.troubleshoot' => '· 手机（电脑）和电视要连同一个 Wi-Fi；访客网络、路由器开了「AP 隔离」都会搜不到\n· 开着 VPN／代理软件时可能搜不到，先关掉再试\n· 支持 DLNA 和 Google Cast（Chromecast）；不支持 Apple TV（AirPlay）和部分品牌的私有投屏协议，电视需打开 DLNA／多屏互动功能\n· 仍然没有？点「手动添加」输入电视的 IP',
			'videoDetail.cast.dlnaCastSheet.failure.unreachable' => '连不上设备，请确认在同一个 Wi-Fi，并暂时关闭 VPN',
			'videoDetail.cast.dlnaCastSheet.failure.timeout' => '设备没有响应',
			'videoDetail.cast.dlnaCastSheet.failure.mediaRejected' => '设备无法播放这个视频（格式不支持或地址打不开）',
			'videoDetail.cast.dlnaCastSheet.failure.deviceRejected' => '设备拒绝了投屏指令',
			'videoDetail.likeAvatars.dialogTitle' => '谁在偷偷喜欢',
			'videoDetail.likeAvatars.dialogDescription' => '好奇他们是谁？翻翻这本「点赞相册」吧～',
			'videoDetail.likeAvatars.closeTooltip' => '关闭',
			'videoDetail.likeAvatars.retry' => '重试',
			'videoDetail.likeAvatars.noLikesYet' => '还没有人出现在这里，来当第一个吧！',
			'videoDetail.likeAvatars.pageInfo' => ({required Object page, required Object totalPages, required Object totalCount}) => '第 ${page} / ${totalPages} 页 · 共 ${totalCount} 人',
			'videoDetail.likeAvatars.prevPage' => '上一页',
			'videoDetail.likeAvatars.nextPage' => '下一页',
			'share.sharePlayList' => '分享播放列表',
			'share.wowDidYouSeeThis' => '哇哦，你看过这个吗？',
			'share.nameIs' => '名字叫做',
			'share.clickLinkToView' => '点击链接查看',
			'share.iReallyLikeThis' => '我真的是太喜欢这个了，你也来看看吧！',
			'share.shareFailed' => '分享失败，请稍后再试',
			'share.share' => '分享',
			'share.shareAsImage' => '分享为图片',
			'share.shareAsText' => '分享为文本',
			'share.shareAsImageDesc' => '将视频封面分享为图片',
			'share.shareAsTextDesc' => '将视频详情分享为文本',
			'share.shareAsImageFailed' => '分享视频封面为图片失败，请稍后再试',
			'share.shareAsTextFailed' => '分享视频详情为文本失败，请稍后再试',
			'share.shareVideo' => '分享视频',
			'share.authorIs' => '作者是',
			'share.shareGallery' => '分享图库',
			'share.galleryTitleIs' => '图库名字叫做',
			'share.galleryAuthorIs' => '图库作者是',
			'share.shareUser' => '分享用户',
			'share.userNameIs' => '用户名字叫做',
			'share.userAuthorIs' => '用户作者是',
			'share.comments' => '评论',
			'share.shareThread' => '分享帖子',
			'share.views' => '浏览',
			'share.sharePost' => '分享投稿',
			'share.postTitleIs' => '投稿名字叫做',
			'share.postAuthorIs' => '投稿作者是',
			'markdown.markdownSyntax' => 'Markdown 语法',
			'markdown.iwaraSpecialMarkdownSyntax' => 'Iwara 专用语法',
			'markdown.internalLink' => '站内链接',
			'markdown.supportAutoConvertLinkBelow' => '支持自动转换以下类型的链接：',
			'markdown.mentionUser' => '提及用户',
			'markdown.mentionUserDescription' => '输入@后跟用户名，将自动转换为用户链接',
			'markdown.markdownBasicSyntax' => 'Markdown 基本语法',
			'markdown.paragraphAndLineBreak' => '段落与换行',
			'markdown.paragraphAndLineBreakDescription' => '段落之间空一行，行末加两个空格实现换行',
			'markdown.paragraphAndLineBreakSyntax' => '这是第一段文字\n\n这是第二段文字\n这一行后面加两个空格  \n就能换行了',
			'markdown.textStyle' => '文本样式',
			'markdown.textStyleDescription' => '使用特殊符号包围文本来改变样式',
			'markdown.textStyleSyntax' => '**粗体文本**\n*斜体文本*\n~~删除线文本~~\n`代码文本`',
			'markdown.quote' => '引用',
			'markdown.quoteDescription' => '使用 > 符号创建引用，多个 > 创建多级引用',
			'markdown.quoteSyntax' => '> 这是一级引用\n>> 这是二级引用',
			'markdown.list' => '列表',
			'markdown.listDescription' => '使用数字+点号创建有序列表，使用 - 创建无序列表',
			'markdown.listSyntax' => '1. 第一项\n2. 第二项\n\n- 无序项\n  - 子项\n  - 另一个子项',
			'markdown.linkAndImage' => '链接与图片',
			'markdown.linkAndImageDescription' => '链接格式：[文字](URL)\n图片格式：![描述](URL)',
			'markdown.linkAndImageSyntax' => ({required Object link, required Object imgUrl}) => '[链接文字](${link})\n![图片描述](${imgUrl})',
			'markdown.title' => '标题',
			'markdown.titleDescription' => '使用 # 号创建标题，数量表示级别',
			'markdown.titleSyntax' => '# 一级标题\n## 二级标题\n### 三级标题',
			'markdown.separator' => '分隔线',
			'markdown.separatorDescription' => '使用三个或更多 - 号创建分隔线',
			'markdown.separatorSyntax' => '---',
			'markdown.syntax' => '语法',
			'forum.attachQuote' => '携带引用',
			'forum.replyToFloor' => ({required Object floor, required Object username}) => '回复 #${floor} @${username}',
			'forum.removeQuote' => '移除引用',
			'forum.recent' => '最近',
			'forum.category' => '分类',
			'forum.lastReply' => '最后回复',
			'forum.sitewide.badge' => '全站',
			'forum.sitewide.title' => '全站公告',
			'forum.sitewide.readMore' => '查看全文',
			'forum.errors.pleaseSelectCategory' => '请选择分类',
			'forum.errors.threadLocked' => '该主题已锁定，无法回复',
			'forum.createPost' => '创建帖子',
			'forum.title' => '标题',
			'forum.enterTitle' => '输入标题',
			'forum.content' => '内容',
			'forum.enterContent' => '输入内容',
			'forum.writeYourContentHere' => '在此输入内容...',
			'forum.posts' => '帖子',
			'forum.threads' => '主题',
			'forum.forum' => '论坛',
			'forum.createThread' => '创建主题',
			'forum.selectCategory' => '选择分类',
			'forum.cooldownRemaining' => ({required Object minutes, required Object seconds}) => '冷却剩余时间 ${minutes} 分 ${seconds} 秒',
			'forum.groups.administration' => '管理',
			'forum.groups.global' => '全球',
			'forum.groups.chinese' => '中文',
			'forum.groups.japanese' => '日语',
			'forum.groups.korean' => '韩语',
			'forum.groups.other' => '其他',
			'forum.leafNames.announcements' => '公告',
			'forum.leafNames.feedback' => '反馈',
			'forum.leafNames.support' => '帮助',
			'forum.leafNames.general' => '一般',
			'forum.leafNames.guides' => '指南',
			'forum.leafNames.questions' => '问题',
			'forum.leafNames.requests' => '请求',
			'forum.leafNames.sharing' => '分享',
			'forum.leafNames.general_zh' => '一般',
			'forum.leafNames.questions_zh' => '问题',
			'forum.leafNames.requests_zh' => '请求',
			'forum.leafNames.support_zh' => '帮助',
			'forum.leafNames.general_ja' => '一般',
			'forum.leafNames.questions_ja' => '问题',
			'forum.leafNames.requests_ja' => '请求',
			'forum.leafNames.support_ja' => '帮助',
			'forum.leafNames.korean' => '韩语',
			'forum.leafNames.other' => '其他',
			'forum.leafDescriptions.announcements' => '官方重要通知和公告',
			'forum.leafDescriptions.feedback' => '对网站功能和服务的反馈',
			'forum.leafDescriptions.support' => '帮助解决网站相关问题',
			'forum.leafDescriptions.general' => '讨论任何话题',
			'forum.leafDescriptions.guides' => '分享你的经验和教程',
			'forum.leafDescriptions.questions' => '提出你的疑问',
			'forum.leafDescriptions.requests' => '发布你的请求',
			'forum.leafDescriptions.sharing' => '分享有趣的内容',
			'forum.leafDescriptions.general_zh' => '讨论任何话题',
			'forum.leafDescriptions.questions_zh' => '提出你的疑问',
			'forum.leafDescriptions.requests_zh' => '发布你的请求',
			'forum.leafDescriptions.support_zh' => '帮助解决网站相关问题',
			'forum.leafDescriptions.general_ja' => '讨论任何话题',
			'forum.leafDescriptions.questions_ja' => '提出你的疑问',
			'forum.leafDescriptions.requests_ja' => '发布你的请求',
			'forum.leafDescriptions.support_ja' => '帮助解决网站相关问题',
			'forum.leafDescriptions.korean' => '韩语相关讨论',
			'forum.leafDescriptions.other' => '其他未分类的内容',
			'forum.reply' => '回复',
			'forum.pendingReview' => '审核中',
			'forum.floorNotFound' => '该楼层不存在或已被删除',
			'forum.floorNotLoadedYet' => '该楼层在更早的位置，继续向上加载后才能跳转',
			'forum.editedAt' => '编辑时间',
			'forum.copySuccess' => '已复制到剪贴板',
			'forum.copySuccessForMessage' => ({required Object str}) => '已复制到剪贴板: ${str}',
			'forum.editReply' => '编辑回复',
			'forum.editTitle' => '编辑标题',
			'forum.submit' => '提交',
			'notifications.errors.unsupportedNotificationType' => '暂不支持的通知类型',
			'notifications.errors.unknownUser' => '未知用户',
			'notifications.errors.unsupportedNotificationTypeWithType' => ({required Object type}) => '暂不支持的通知类型: ${type}',
			'notifications.errors.unknownNotificationType' => '未知通知类型',
			'notifications.notifications' => '通知',
			'notifications.video' => '视频',
			'notifications.profile' => '个人主页',
			'notifications.postedNewComment' => '发表了评论',
			'notifications.inYour' => '在您的',
			'notifications.copyInfoToClipboard' => '复制通知信息到剪贴簿',
			'notifications.copySuccess' => '已复制到剪贴板',
			'notifications.copySuccessForMessage' => ({required Object str}) => '已复制到剪贴板: ${str}',
			'notifications.markAllAsRead' => '全部标记已读',
			'notifications.markAllAsReadSuccess' => '所有通知已标记为已读',
			'notifications.markAllAsReadFailed' => '全部标记已读失败',
			'notifications.markSelectedAsRead' => '标记选中项为已读',
			'notifications.markSelectedAsReadSuccess' => '选中的通知已标记为已读',
			'notifications.markSelectedAsReadFailed' => '标记选中项为已读失败',
			'notifications.markAsRead' => '标记已读',
			'notifications.markAsReadSuccess' => '已标记为已读',
			'notifications.markAsReadFailed' => '标记已读失败',
			'notifications.notificationTypeHelp' => '通知类型帮助',
			'notifications.dueToLackOfNotificationTypeDetails' => '通知类型的详细信息不足，目前支持的类型可能没有覆盖到您当前收到的消息',
			'notifications.helpUsImproveNotificationTypeSupport' => '如果您愿意帮助我们完善通知类型的支持',
			'notifications.helpUsImproveNotificationTypeSupportLongText' => '1. 📋 复制通知信息\n2. 🐞 前往项目仓库提交 issue\n\n⚠️ 注意：通知信息可能包含个人隐私，如果你不想公开，也可以通过邮件发送给项目作者。',
			'notifications.goToRepository' => '前往项目仓库',
			'notifications.copy' => '复制',
			'notifications.commentApproved' => '评论已通过审核',
			'notifications.repliedYourProfileComment' => '回复了您的个人主页评论',
			'notifications.repliedYourVideoComment' => '回复了您的视频评论',
			'notifications.kReplied' => '回复了您在',
			'notifications.kCommented' => '评论了您的',
			'notifications.kVideo' => '视频',
			'notifications.kGallery' => '图库',
			'notifications.kProfile' => '主页',
			'notifications.kThread' => '主题',
			'notifications.kPost' => '投稿',
			'notifications.kCommentSection' => '下的评论',
			'notifications.kApprovedComment' => '评论审核通过',
			'notifications.kApprovedVideo' => '视频审核通过',
			'notifications.kApprovedGallery' => '图库审核通过',
			'notifications.kApprovedThread' => '帖子审核通过',
			'notifications.kApprovedPost' => '投稿审核通过',
			'notifications.kApprovedForumPost' => '论坛发言审核通过',
			'notifications.kRejectedContent' => '内容审核被拒绝',
			'notifications.kWarning' => '收到站点警告',
			'notifications.kWarningHint' => '站方对你的账号发出了警告，请留意社区规范。详情请在网页端查看。',
			'notifications.kUnknownType' => '未知通知类型',
			'conversation.errors.pleaseSelectAUser' => '请选择一个用户',
			'conversation.errors.pleaseEnterATitle' => '请输入标题',
			'conversation.errors.clickToSelectAUser' => '点击选择用户',
			'conversation.errors.loadFailedClickToRetry' => '加载失败,点击重试',
			'conversation.errors.loadFailed' => '加载失败',
			'conversation.errors.clickToRetry' => '点击重试',
			'conversation.errors.noMoreConversations' => '没有更多消息了',
			'conversation.conversation' => '会话',
			'conversation.startConversation' => '发起会话',
			'conversation.noConversation' => '暂无会话',
			'conversation.selectFromLeftListAndStartConversation' => '从左侧的会话列表选择一个对话开始聊天',
			'conversation.title' => '标题',
			'conversation.body' => '内容',
			'conversation.selectAUser' => '选择用户',
			'conversation.searchUsers' => '搜索用户...',
			'conversation.tmpNoConversions' => '暂无会话',
			'conversation.deleteThisMessage' => '删除此消息',
			'conversation.deleteThisMessageSubtitle' => '此操作不可撤销',
			'conversation.writeMessageHere' => '在此处输入消息',
			'conversation.lastMessageFromMe' => '我：',
			'conversation.sendMessage' => '发送消息',
			'splash.errors.initializationFailed' => '初始化失败，请重启应用',
			'splash.preparing' => '准备中...',
			'splash.initializing' => '初始化中...',
			'splash.loading' => '加载中...',
			'splash.ready' => '准备完成',
			'splash.initializingMessageService' => '初始化消息服务中...',
			'download.errors.imageModelNotFound' => '图库信息不存在',
			'download.errors.downloadFailed' => '下载失败',
			'download.errors.videoInfoNotFound' => '视频信息不存在',
			'download.errors.unknown' => '未知',
			'download.errors.downloadTaskAlreadyExists' => '下载任务已存在',
			'download.errors.downloadTaskSavePathConflict' => '该保存路径已被其他任务占用',
			'download.errors.videoAlreadyDownloaded' => '该视频已下载',
			'download.errors.downloadFailedForMessage' => ({required Object errorInfo}) => '添加下载任务失败: ${errorInfo}',
			'download.errors.userPausedDownload' => '用户暂停下载',
			'download.errors.fileSystemError' => ({required Object errorInfo}) => '文件系统错误: ${errorInfo}',
			'download.errors.unknownError' => ({required Object errorInfo}) => '未知错误: ${errorInfo}',
			'download.errors.writeFileFailedForMessage' => ({required Object errorInfo}) => '写入文件失败: ${errorInfo}',
			'download.errors.connectionTimeout' => '连接超时',
			'download.errors.sendTimeout' => '发送超时',
			'download.errors.receiveTimeout' => '接收超时',
			'download.errors.serverError' => ({required Object errorInfo}) => '服务器错误: ${errorInfo}',
			'download.errors.unknownNetworkError' => '未知网络错误',
			'download.errors.sslHandshakeFailed' => 'SSL握手失败，请检查网络环境',
			'download.errors.connectionFailed' => '连接失败，请检查网络',
			'download.errors.serviceIsClosing' => '下载服务正在关闭',
			'download.errors.partialDownloadFailed' => '部分内容下载失败',
			'download.errors.noDownloadTask' => '暂无下载任务',
			'download.errors.taskNotFoundOrDataError' => '任务不存在或数据错误',
			'download.errors.copyDownloadUrlFailed' => '复制下载链接失败',
			'download.errors.fileNotFound' => '文件不存在',
			'download.errors.openFolderFailed' => '打开文件夹失败',
			'download.errors.openFolderFailedWithMessage' => ({required Object message}) => '打开文件夹失败: ${message}',
			'download.errors.directoryNotFound' => '目录不存在',
			'download.errors.copyFailed' => '复制失败',
			'download.errors.openFileFailed' => '打开文件失败',
			'download.errors.openFileFailedWithMessage' => ({required Object message}) => '打开文件失败: ${message}',
			'download.errors.playLocallyFailed' => '本地播放失败',
			'download.errors.playLocallyFailedWithMessage' => ({required Object message}) => '本地播放失败: ${message}',
			'download.errors.noDownloadSource' => '没有下载源',
			'download.errors.noDownloadSourceNowPleaseWaitInfoLoaded' => '暂无下载源，请等待信息加载完成后重试',
			'download.errors.noActiveDownloadTask' => '暂无正在下载的任务',
			'download.errors.noFailedDownloadTask' => '暂无失败的任务',
			'download.errors.noCompletedDownloadTask' => '暂无已完成的任务',
			'download.errors.taskAlreadyCompletedDoNotAdd' => '任务已完成，请勿重复添加',
			'download.errors.linkExpiredTryAgain' => '链接已过期，正在重新获取下载链接',
			'download.errors.linkExpiredTryAgainSuccess' => '链接已过期，正在重新获取下载链接成功',
			'download.errors.linkExpiredTryAgainFailed' => '链接已过期,正在重新获取下载链接失败',
			'download.errors.taskDeleted' => '任务已删除',
			'download.errors.unsupportedImageFormat' => ({required Object format}) => '不支持的图片格式: ${format}',
			'download.errors.deleteFileError' => '文件删除失败，可能是因为文件被占用',
			'download.errors.deleteTaskError' => '任务删除失败',
			'download.errors.taskNotFound' => '任务未找到',
			'download.errors.canNotRefreshVideoTask' => '无法刷新视频任务',
			'download.errors.videoRemovedCanNotRefresh' => '视频已被删除或不存在，无法重新获取下载链接',
			'download.errors.videoInaccessibleCanNotRefresh' => '视频无法访问，可能已设为私密或需要重新登录',
			'download.errors.videoQualityGone' => '该清晰度已不再提供，请重新添加下载',
			'download.errors.refreshLinkNetworkFailed' => '网络异常，暂时无法重新获取下载链接，请稍后重试',
			'download.errors.taskAlreadyProcessing' => '任务已处理中',
			'download.errors.failedToLoadTasks' => '加载任务失败',
			'download.errors.partialDownloadFailedWithMessage' => ({required Object message}) => '部分下载失败: ${message}',
			'download.errors.unsupportedImageFormatWithMessage' => ({required Object extension}) => '不支持的图片格式: ${extension}, 可以尝试下载到设备上查看',
			'download.errors.imageLoadFailed' => '图片加载失败',
			'download.errors.pleaseTryOtherViewer' => '请尝试使用其他查看器打开',
			'download.downloadList' => '下载列表',
			'download.viewDownloadList' => '查看下载列表',
			'download.download' => '下载',
			'download.selectDownloadTitle' => '选择下载',
			'download.qualitySectionLabel' => '清晰度',
			'download.categorySectionLabel' => '分类',
			'download.saveToPreviewLabel' => '将保存到',
			'download.saveToPreviewSuggested' => ({required Object name}) => '建议文件名：${name}（可在系统对话框修改）',
			'download.saveToPreviewChange' => '更改…',
			'download.lastUsedBadge' => '上次选择',
			'download.pickedBadge' => '已选中',
			'download.forceDeleteTask' => '强制删除任务',
			'download.startDownloading' => '开始下载...',
			'download.clearAllFailedTasks' => '清除全部失败任务',
			'download.clearAllFailedTasksConfirmation' => '确定要清除所有失败的下载任务吗？\n这些任务的文件也会被删除。',
			'download.clearAllFailedTasksSuccess' => '已清除所有失败任务',
			'download.clearAllFailedTasksError' => '清除失败任务时出错',
			'download.downloadStatus' => '下载状态',
			'download.imageList' => '图片列表',
			'download.retryDownload' => '重试下载',
			'download.notDownloaded' => '未下载',
			'download.downloaded' => '已下载',
			'download.waitingForDownload' => '等待下载...',
			'download.downloadingProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => '下载中 (${downloaded}/${total}张 ${progress}%)',
			'download.downloadingSingleImageProgress' => ({required Object downloaded}) => '下载中 (${downloaded}张)',
			'download.pausedProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => '已暂停 (${downloaded}/${total}张 ${progress}%)',
			'download.pausedSingleImageProgress' => ({required Object downloaded}) => '已暂停 (已下载${downloaded}张)',
			'download.downloadedProgressForImageProgress' => ({required Object total}) => '下载完成 (共${total}张)',
			'download.viewVideoDetail' => '查看视频详情',
			'download.viewGalleryDetail' => '查看图库详情',
			'download.moreOptions' => '更多操作',
			'download.openFile' => '打开文件',
			'download.playLocally' => '本地播放',
			'download.pause' => '暂停',
			'download.resume' => '继续',
			'download.copyDownloadUrl' => '复制下载链接',
			'download.showInFolder' => '在文件夹中显示',
			'download.deleteTask' => '删除任务',
			'download.deleteTaskConfirmation' => '确定要删除这个下载任务吗？\n任务的文件也会被删除。',
			'download.forceDeleteTaskConfirmation' => '确定要强制删除这个下载任务吗？\n任务的文件也会被删除，即使文件被占用也会尝试删除。',
			'download.downloadingProgressForVideoTask' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下载中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloadingOnlyDownloadedAndSpeed' => ({required Object downloaded, required Object speed}) => '下载中 ${downloaded} • ${speed}MB/s',
			'download.pausedForDownloadedAndTotal' => ({required Object downloaded, required Object total, required Object progress}) => '已暂停 • ${downloaded}/${total} (${progress}%)',
			'download.pausedAndDownloaded' => ({required Object downloaded}) => '已暂停 • 已下载 ${downloaded}',
			'download.downloadedWithSize' => ({required Object size}) => '下载完成 • ${size}',
			'download.copyDownloadUrlSuccess' => '已复制下载链接',
			'download.totalImageNums' => ({required Object num}) => '${num}张',
			'download.downloadingDownloadedTotalProgressSpeed' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => '下载中 ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloading' => '下载中',
			'download.failed' => '失败',
			'download.completed' => '已完成',
			'download.downloadDetail' => '下载详情',
			'download.copy' => '复制',
			'download.copySuccess' => '已复制',
			'download.waiting' => '等待中',
			'download.paused' => '暂停中',
			'download.downloadingOnlyDownloaded' => ({required Object downloaded}) => '下载中 ${downloaded}',
			'download.galleryDownloadCompletedWithName' => ({required Object galleryName}) => '图库下载完成: ${galleryName}',
			'download.searchTasks' => '搜索下载任务...',
			'download.statusLabel' => ({required Object label}) => '状态: ${label}',
			'download.allStatus' => '所有状态',
			'download.typeLabel' => ({required Object label}) => '类型: ${label}',
			'download.allTypes' => '所有类型',
			'download.taskType' => '类型',
			'download.video' => '视频',
			'download.gallery' => '图库',
			'download.other' => '其他',
			'download.clearFilters' => '清除筛选',
			'download.pauseAll' => '全部暂停',
			'download.resumeAll' => '全部开始',
			'download.remainingTime' => ({required Object time}) => '剩 ${time}',
			'download.timeline.today' => '今天',
			'download.timeline.yesterday' => '昨天',
			'download.timeline.thisWeek' => '本周',
			'download.timeline.thisMonth' => '本月',
			'download.errorTypes.network' => '网络异常，可重试',
			'download.errorTypes.serverRejected' => '服务器拒绝，可能需要重新登录',
			'download.errorTypes.notFound' => '资源已失效或被删除',
			'download.errorTypes.diskFull' => '存储空间不足',
			'download.errorTypes.fileInUse' => '文件被其他程序占用',
			'download.errorTypes.permission' => '没有写入权限',
			'download.errorTypes.cancelled' => '已取消',
			'download.errorTypes.unknown' => '未知错误',
			'download.errorDetailCopied' => '已复制错误详情',
			'download.errorDetailCopyHint' => '长按复制错误详情',
			'download.restoredPaused.banner' => ({required Object num}) => '上次退出时有 ${num} 个任务未完成，已暂停',
			'download.restoredPaused.resume' => '全部继续',
			'download.restoredPaused.dismiss' => '忽略',
			'download.actions.open' => '打开',
			'download.actions.play' => '播放',
			'download.actions.openWith' => '用其他应用打开',
			'download.actions.redownload' => '重新下载',
			'download.actions.relocate' => '移动文件到…',
			'download.actions.categorize' => '归类到…',
			'download.actions.viewOnline' => '查看在线页面',
			'download.actions.delete' => '删除…',
			_ => null,
		} ?? switch (path) {
			'download.actions.redownloadStarted' => ({required Object count}) => '已开始重新下载 ${count} 项',
			'download.actions.redownloadNone' => '没有可重新下载的项目',
			'download.actions.deleteTitle' => ({required Object count}) => '删除 ${count} 项下载？',
			'download.actions.deleteSummary' => ({required Object count, required Object size}) => '共 ${count} 项 · ${size}',
			'download.actions.deleteSummaryNoSize' => ({required Object count}) => '共 ${count} 项',
			'download.actions.deleteGalleryNote' => ({required Object count}) => '其中 ${count} 个图库的大小未计入',
			'download.actions.deleteFiles' => '同时删除磁盘文件',
			'download.actions.deleteFilesDesc' => '关闭后只移除列表记录，文件留在原处',
			'download.actions.deleteFilesAllMissing' => '文件已经不在了，只会移除记录',
			'download.actions.deleteDone' => ({required Object count}) => '已删除 ${count} 项',
			'download.actions.deletePartial' => ({required Object failed}) => '${failed} 项的文件删不掉（可能正被占用），记录已保留',
			'download.actions.removeRecordAnyway' => '仍移除记录',
			'download.actions.fileMissing' => '文件已不在',
			'download.actions.filePending' => '暂时找不到文件，可能还能找回',
			'download.actions.statusActive' => '进行中',
			'download.actions.statusCompleted' => '已完成',
			'download.actions.needsAttention' => '需处理',
			'download.actions.needsAttentionCount' => ({required Object count}) => '需处理 · ${count}',
			'download.actions.organize' => '整理',
			'download.actions.checkIntegrity' => '检查文件完整性…',
			'download.actions.migrateToCurrent' => '迁移到当前下载目录…',
			'download.actions.migrateNone' => '所有已下载内容都在当前下载目录里',
			'download.notice.failed' => ({required Object count}) => '${count} 个任务下载失败',
			'download.notice.retryAll' => '全部重试',
			'download.notice.view' => '查看',
			'download.notice.missing' => ({required Object count}) => '${count} 项已下载内容的文件不见了',
			'download.notice.handle' => '处理…',
			'download.notice.outside' => ({required Object count}) => '旧下载目录里还有 ${count} 项',
			'download.notice.migrate' => '迁移',
			'download.notice.dismiss' => '忽略',
			'download.emptyTaskList' => '暂无下载任务',
			'download.noMatchingTasks' => '没有匹配的任务',
			'download.deleteByDate.menuTitle' => '按日期删除',
			'download.deleteByDate.dialogTitle' => '按日期删除',
			'download.deleteByDate.description' => '按创建日期批量删除下载任务。被占用的文件会跳过；文件已不存在的任务会一并清理。',
			'download.deleteByDate.modeRange' => '日期区间',
			'download.deleteByDate.modeDays' => '多少天以前',
			'download.deleteByDate.startDate' => '开始日期',
			'download.deleteByDate.endDate' => '结束日期',
			'download.deleteByDate.notSet' => '未设置',
			'download.deleteByDate.daysUnit' => '天',
			'download.deleteByDate.olderThanDaysHint' => ({required Object days}) => '删除 ${days} 天以前创建的任务',
			'download.deleteByDate.noMatch' => '没有符合条件的任务',
			'download.deleteByDate.invalidRange' => '开始日期不能晚于结束日期',
			'download.deleteByDate.confirmTitle' => '确认删除',
			'download.deleteByDate.confirmContent' => ({required Object count}) => '确定删除这 ${count} 个下载任务及其文件吗？此操作不可撤销。',
			'download.deleteByDate.deleting' => ({required Object done, required Object total}) => '正在删除 ${done}/${total}…',
			'download.deleteByDate.resultSuccess' => ({required Object count}) => '已删除 ${count} 个任务',
			'download.deleteByDate.resultPartial' => ({required Object deleted, required Object skipped}) => '已删除 ${deleted} 个任务，跳过 ${skipped} 个（被占用）',
			'download.relocation.moveFiles' => '移动文件',
			'download.relocation.moveFilesEllipsis' => '移动文件…',
			'download.relocation.chooseDestination' => '把文件移动到',
			'download.relocation.currentDownloadDir' => '当前下载目录',
			'download.relocation.otherFolder' => '选择其他文件夹…',
			'download.relocation.pickerUnsupported' => '此设备不能选择文件夹，下载内容只能留在应用自己的目录里。',
			'download.relocation.planning' => '正在检查文件…',
			'download.relocation.confirmTitle' => '移动文件？',
			'download.relocation.confirmNote' => '会真的在磁盘上移动文件，观看进度、VR 设置和收藏会跟着一起走。',
			'download.relocation.nothingToMove' => '所选内容都不能移动，每一项的原因见下方。',
			'download.relocation.move' => '移动',
			'download.relocation.moving' => ({required Object done, required Object total}) => '正在移动 ${done}/${total}',
			'download.relocation.stop' => '停止',
			'download.relocation.stopping' => '当前这一项完成后停止…',
			'download.relocation.resultTitle' => '移动完成',
			'download.relocation.resultMoved' => ({required Object count}) => '已移动 ${count} 项',
			'download.relocation.cancelled' => '已停止。已移动的项目都是完整的。',
			'download.relocation.alreadyRunning' => '已有一个移动任务在进行',
			'download.relocation.destination' => '目标位置',
			'download.relocation.statMove' => '将移动',
			'download.relocation.statSkip' => '跳过',
			'download.relocation.statRenamed' => '改名',
			'download.relocation.statMoved' => '已移动',
			'download.relocation.statFailed' => '未移动',
			'download.relocation.statLeftover' => '残留',
			'download.relocation.sectionMove' => '将移动',
			'download.relocation.sectionSkip' => '将跳过',
			'download.relocation.sectionMoved' => '已移动',
			'download.relocation.sectionFailed' => '未移动（仍在原处）',
			'download.relocation.sectionLeftover' => '没删干净的旧文件夹',
			'download.relocation.leftoverHint' => '新位置的那份是完整的，这些残留可以放心删除。',
			'download.relocation.from' => '从',
			'download.relocation.to' => '到',
			'download.relocation.renamedBadge' => ({required Object name}) => '目标处已有同名项，将另存为「${name}」',
			'download.relocation.showPaths' => '显示路径',
			'download.relocation.hidePaths' => '收起路径',
			'download.relocation.revealInFolder' => '在文件夹中显示',
			'download.relocation.copyPath' => '复制路径',
			'download.relocation.pathCopied' => '已复制路径',
			'download.relocation.stateDownloading' => ({required Object percent}) => '下载中 ${percent}%',
			'download.relocation.statePending' => '等待下载',
			'download.relocation.statePaused' => ({required Object percent}) => '已暂停于 ${percent}%',
			'download.relocation.stateFailed' => '下载失败',
			'download.relocation.skipAlreadyThere' => '已经在这个文件夹里',
			'download.relocation.skipInsideSource' => '目标文件夹就在这个图库自己的文件夹里面',
			'download.relocation.reasonBusy' => '正在进行其他操作（删除或移动）',
			'download.relocation.reasonSourceLocked' => '文件正被占用（如正在播放），旧位置删不掉，本项已撤回，什么都没改。',
			'download.relocation.reasonNoSpace' => '目标位置空间不足，剩下的已全部停止。',
			'download.relocation.reasonVerifyFailed' => '复制出的文件与原文件大小不一致，复制件已丢弃。',
			'download.relocation.reasonIoError' => '读写文件出错，什么都没改。',
			'download.relocation.systemMessage' => ({required Object message}) => '系统信息：${message}',
			'download.relocation.outsideTitle' => ({required Object count}) => '有 ${count} 项已下载内容不在这个目录里',
			'download.relocation.outsideSubtitle' => '它们在原位置照样能播放。移到这里可以把内容集中在一处。',
			'download.relocation.moveHere' => '移到这里',
			'download.relocation.missingTitle' => '找不到文件',
			'download.relocation.recordedLocation' => '记录的位置',
			'download.relocation.legendExists' => '仍然存在',
			'download.relocation.legendMissing' => '已不存在',
			'download.relocation.diagVolume' => ({required Object volume}) => '存储「${volume}」当前不可用，存储卡或移动硬盘可能没有连接。',
			'download.relocation.diagVolumeShort' => ({required Object volume}) => '存储「${volume}」未连接',
			'download.relocation.diagContainer' => '应用更新后，系统挪了应用的存储位置。文件还在这里：',
			'download.relocation.diagContainerShort' => '应用更新后存储位置变了',
			'download.relocation.diagNoAccess' => '应用没有读取这个位置的权限。授予「所有文件访问」后再检查一次。',
			'download.relocation.diagNoAccessShort' => '没有读取该位置的权限',
			'download.relocation.diagFolder' => ({required Object folder}) => '文件夹「${folder}」已经不存在了。',
			'download.relocation.diagFolderShort' => ({required Object folder}) => '文件夹「${folder}」已不存在',
			'download.relocation.diagFile' => ({required Object name}) => '文件夹还在，但里面没有「${name}」。',
			'download.relocation.diagFileShort' => '原文件夹里没有它',
			'download.relocation.diagCandidates' => '在那个文件夹里找到了像是它的（可能被改了名）：',
			'download.relocation.diagNoCandidates' => '那个文件夹里没有大小相同的文件。',
			'download.relocation.useThis' => '就是它',
			'download.relocation.fixPath' => '修复路径',
			'download.relocation.checkAgain' => '再检查一次',
			'download.relocation.grantPermission' => '授予权限',
			'download.relocation.locate' => '去其他文件夹找…',
			'download.relocation.deleteRecord' => '删除记录',
			'download.relocation.locateNotFound' => '那个文件夹里没有这项下载的文件',
			'download.relocation.located' => '已找到，记录已指向新位置',
			'download.relocation.stillMissing' => '仍然找不到',
			'download.relocation.downloadedOn' => ({required Object date}) => '下载于 ${date}',
			'download.relocation.galleryImages' => ({required Object count}) => '${count} 张图',
			'download.relocation.unfinishedDownloading' => ({required Object percent}) => '下载中 ${percent}%：先暂停，已下的部分一起搬，搬完自动继续',
			'download.relocation.unfinishedPending' => '等待下载：搬完重新排队',
			'download.relocation.unfinishedPaused' => ({required Object percent}) => '已暂停于 ${percent}%：已下的部分一起搬，搬完仍保持暂停',
			'download.relocation.unfinishedFailed' => '下载失败：已下的部分一起搬',
			'download.relocation.noDataYet' => '还没有下载任何内容，只改保存位置',
			'download.relocation.missingGroup' => ({required Object count}) => '找不到文件的 ${count} 项',
			'download.relocation.missingSkip' => '不处理',
			'download.relocation.missingRedownload' => '重新下载到目标位置',
			'download.relocation.missingRemove' => '移除记录',
			'download.relocation.missingRemoveVolumeNote' => ({required Object count}) => '其中 ${count} 项所在的存储未连接，不会被移除',
			'download.relocation.failedGroup' => ({required Object count}) => '下载失败的 ${count} 项',
			'download.relocation.failedMoveOnly' => '只移动',
			'download.relocation.failedMoveAndRetry' => '移动后重新下载',
			'download.relocation.failedRemove' => '移除任务',
			'download.relocation.failedRemoveNote' => '会一并删除已下载的半截文件',
			'download.relocation.execute' => '执行',
			'download.relocation.actionWillRedownload' => '将重新下载到目标位置',
			'download.relocation.actionWillRemove' => '将移除这条记录',
			'download.relocation.actionWillKeep' => '存储未连接，保留不移除',
			'download.relocation.actionWillRetry' => '移动后重新下载',
			'download.relocation.actionWillRemoveTask' => '将移除任务',
			'download.relocation.statRedownload' => '重新下载',
			'download.relocation.statRemoved' => '已移除',
			'download.relocation.sectionRedownloaded' => '已开始重新下载',
			'download.relocation.sectionRedownloadFailed' => '没能开始重新下载',
			'download.relocation.redownloadFailedHint' => '多半是下载链接已失效（作品被删或设为私密），可以稍后在下载列表里重试。',
			'download.relocation.sectionRemoved' => '已移除',
			'download.relocation.sectionKept' => '保留（存储未连接）',
			'download.relocation.redownload' => '重新下载',
			'download.relocation.redownloadStarted' => '已开始重新下载',
			'download.relocation.redownloadNotStarted' => '没能开始重新下载',
			'download.relocation.diagFileShortWithCandidates' => '原文件夹里有大小相同的文件，可能被改了名',
			'download.relocation.cleanupMenu' => '清理失效记录…',
			'download.relocation.cleanupScanning' => ({required Object done, required Object total}) => '正在检查 ${done}/${total}',
			'download.relocation.cleanupTitle' => '清理失效记录',
			'download.relocation.cleanupNone' => ({required Object count}) => '检查了 ${count} 项已完成的下载，文件都在。',
			'download.relocation.statChecked' => '已检查',
			'download.relocation.statMissing' => '找不到',
			'download.relocation.statKeep' => '建议保留',
			'download.relocation.cleanupGroupGone' => '文件已不在',
			'download.relocation.cleanupGroupRecoverable' => '可能还能找回',
			'download.relocation.cleanupRecoverableHint' => '存储未连接、没有权限、或可能被改了名，默认不选。点开单项可查看详情并找回。',
			'download.relocation.selectAll' => '全选',
			'download.relocation.selectNone' => '全不选',
			'download.relocation.removeSelected' => ({required Object count}) => '移除所选（${count}）',
			'download.relocation.redownloadSelected' => ({required Object count}) => '重新下载所选（${count}）',
			'download.relocation.processing' => ({required Object done, required Object total}) => '正在处理 ${done}/${total}',
			'download.relocation.cleanupRemoved' => ({required Object count}) => '已移除 ${count} 条记录',
			'download.relocation.cleanupRedownloaded' => ({required Object count}) => '已开始重新下载 ${count} 项',
			'download.relocation.tapForDetail' => '查看详情',
			'download.relocation.deleteRecordFailed' => '删除记录失败，请稍后再试',
			'download.relocation.sectionNotAttempted' => '未处理（已停止，原样未动）',
			'download.relocation.unexpectedError' => ({required Object message}) => '中途出错停止：${message}。已移动的项目都是完整的。',
			'download.category.manageTitle' => '管理分类',
			'download.category.label' => '分类',
			'download.category.uncategorized' => '未分类',
			'download.category.manage' => '管理',
			'download.category.createShortcut' => '新建',
			'download.category.newCategoryHint' => '新分类名称',
			'download.category.createSuccess' => '分类已创建',
			'download.category.createFailed' => '创建分类失败',
			'download.category.nameEmpty' => '分类名称不能为空',
			'download.category.emptyHint' => '还没有分类，新建一个来整理你的下载。',
			'download.category.moveTo' => '移至分类',
			'download.category.moveToWithCount' => ({required Object count}) => '移动 ${count} 项到…',
			'download.category.moveSuccess' => ({required Object title}) => '已移至「${title}」',
			'download.category.moveToUncategorizedSuccess' => '已移至「未分类」',
			'download.category.moveFailed' => '移动失败',
			'download.category.renameTitle' => '重命名分类',
			'download.category.renameHint' => '输入分类名称',
			'download.category.renameSuccess' => '已重命名',
			'download.category.renameFailed' => '重命名失败',
			'download.category.deleteTitle' => '删除分类',
			'download.category.deleteConfirm' => ({required Object title, required Object count}) => '删除分类「${title}」？该分类下的 ${count} 项内容将移到「未分类」，文件不会被删除。',
			'download.category.deleteSuccess' => '分类已删除',
			'download.category.deleteFailed' => '删除分类失败',
			'download.location.sectionTitle' => '保存位置',
			'download.location.behaviorSection' => '下载行为',
			'download.location.namingSection' => '文件命名',
			'download.location.advancedSection' => '高级',
			'download.location.advancedSubtitle' => '写入诊断等工具',
			'download.location.volumeInternal' => '内部存储',
			'download.location.volumeSdCard' => 'SD 卡',
			'download.location.volumeExternalDrive' => '外置盘',
			'download.location.appSpace' => '应用专属空间',
			'download.location.downloadsFolder' => '下载',
			'download.location.askEveryTime' => '每次询问',
			'download.location.askEveryTimeDesc' => ({required Object location}) => '每次下载时选择保存位置；批量下载存到 ${location}',
			'download.location.firstDownloadNotice' => ({required Object location}) => '已开始下载，文件存到「${location}」，可在下载设置中更改',
			'download.location.freeSpace' => ({required Object size}) => '剩余 ${size}',
			'download.location.statusWritable' => '可写',
			'download.location.statusNeedsPermission' => '需要授权',
			'download.location.statusFallback' => '已临时回退',
			'download.location.statusLowSpace' => '空间不足',
			'download.location.statusChecking' => '检查中',
			'download.location.grant' => '授权',
			'download.location.fix' => '修复',
			'download.location.changeLocation' => '更改位置',
			'download.location.openInFileManager' => '在文件管理器中打开',
			'download.location.moreActions' => '更多',
			'download.location.copyPath' => '复制路径',
			'download.location.pathCopied' => '已复制路径',
			'download.location.manualInput' => '手动输入路径（高级）',
			'download.location.restoreDefault' => '恢复默认',
			'download.location.runDiagnostics' => '运行诊断',
			'download.location.restoredDefault' => '已恢复默认位置',
			'download.location.sheetTitle' => '选择下载位置',
			'download.location.chooseOtherFolder' => '选择其他文件夹…',
			'download.location.chooseOtherFolderDesc' => '用系统文件选择器挑一个',
			'download.location.optionRecommendedDesc' => '推荐 · 无需授权',
			'download.location.optionRecommendedLegacyDesc' => '推荐 · 需要存储权限',
			'download.location.optionAppPrivateDesc' => '卸载时删除 · 相册看不到',
			'download.location.optionRemovableDesc' => '需要「所有文件访问」',
			'download.location.optionDesktopDownloadsDesc' => '推荐 · 系统的下载文件夹',
			'download.location.optionAskEveryTimeDesc' => '每次下载时挑一个文件夹',
			'download.location.current' => '当前',
			'download.location.fallbackBanner' => '上次下载临时存到了应用空间，因为选定的文件夹暂时不能用。',
			'download.location.fallbackReasonPermission' => '缺少存储权限',
			'download.location.fallbackReasonVolumeMissing' => '存储设备没有连接',
			'download.location.fallbackReasonCannotCreate' => '文件夹建不出来',
			'download.location.fallbackReasonNotWritable' => '文件夹没法写入',
			'download.location.fallbackDetail' => ({required Object reason}) => '已临时回退：${reason}',
			'download.location.errorUnresolvable' => '这个位置来自云盘或其他 App，没法直接写入。请选择手机存储或 SD 卡里的文件夹。',
			'download.location.errorNotWritable' => '这个文件夹没法写入（只读、被系统保护或已断开），位置没有改动。',
			'download.location.errorVolumeMissing' => '找不到这个存储设备（已拔出或没有连接），位置没有改动。',
			'download.location.permissionTitle' => '需要授权',
			'download.location.permissionAllFiles' => '要写到这个文件夹需开启「所有文件访问」，不想开可改用「下载 › LoveIwara」。',
			'download.location.permissionLegacy' => '要写到这个文件夹需要存储权限，不想开可改用应用专属空间。',
			'download.location.useDownloadsInstead' => '改用 下载 › LoveIwara',
			'download.location.useAppSpaceInstead' => '改用应用专属空间',
			'download.location.goToSettings' => '去授权',
			'download.location.permissionDenied' => '没有拿到权限，位置没有改动。',
			'download.location.checking' => '正在检查这个位置…',
			'download.location.confirmTitle' => '改用这个位置？',
			'download.location.confirmFree' => ({required Object size}) => '剩余空间 ${size}',
			'download.location.confirmOutside' => ({required Object count}) => '有 ${count} 项已下载内容还在旧位置',
			'download.location.confirmOutsideDesc' => '以后的下载会存到新位置。已经下载的内容要怎么办？',
			'download.location.moveThem' => '搬过去',
			'download.location.keepThem' => '保留在原处',
			'download.location.decideLater' => '以后再说',
			'download.location.useThisLocation' => '使用这个位置',
			'download.location.locationChanged' => '下载位置已更改',
			'download.location.manualTitle' => '手动输入路径',
			'download.location.manualLabel' => '文件夹路径',
			'download.location.manualHint' => '例如 /storage/emulated/0/Download/LoveIwara',
			'download.location.manualSubmit' => '检查并使用',
			'download.location.manualEmpty' => '请输入路径',
			'download.location.manualNotAbsolute' => '请输入完整的绝对路径',
			'download.location.fixStillFailing' => '这个位置仍然不能用，请换一个。',
			'download.location.fixed' => '位置已恢复正常',
			'download.maxConcurrentDownloads' => '最大同时下载数',
			'download.maxConcurrentDownloadsDesc' => '同时进行下载的任务数量（1-5）',
			'download.downloadCompletedWithName' => ({required Object fileName}) => '下载完成: ${fileName}',
			'download.stillInDevelopment' => '开发中',
			'download.saveToAppDirectory' => '保存到应用目录',
			'download.alreadyDownloadedWithQuality' => '已有相同清晰度的任务，是否继续下载？',
			'download.alreadyDownloadedWithQualities' => ({required Object qualities}) => '已有清晰度为${qualities}的任务，是否继续下载？',
			'download.otherQualities' => '其他清晰度',
			'download.batchDownload.title' => '批量下载',
			'download.batchDownload.downloadTaskAlreadyRunning' => '任务正在运行中，请稍候',
			'download.batchDownload.userCancelled' => '用户取消',
			'download.batchDownload.failedToGetVideoInfo' => '无法获取视频信息',
			'download.batchDownload.failedToGetVideoSource' => '无法获取视频源',
			'download.batchDownload.failedToGetGalleryInfo' => '无法获取图库信息',
			'download.batchDownload.galleryNoImages' => '图库中没有图片',
			'download.batchDownload.failedToGetSavePath' => '无法获取保存路径',
			'download.batchDownload.batchDownloadFailedWithException' => ({required Object exception}) => '批量下载失败: ${exception}',
			'download.batchDownload.selectQuality' => '选择清晰度',
			'download.batchDownload.downloading' => '下载中',
			'download.batchDownload.downloadResult' => '下载结果',
			'download.batchDownload.selectedVideosCount' => ({required Object count}) => '已选择 ${count} 个视频',
			'download.batchDownload.selectedGalleriesCount' => ({required Object count}) => '已选择 ${count} 个图库',
			'download.batchDownload.qualityNote' => '如果所选清晰度不可用，将使用最佳可用清晰度',
			'download.batchDownload.progress' => ({required Object current, required Object total}) => '处理中 ${current}/${total}',
			'download.batchDownload.queued' => '已入队',
			'download.batchDownload.success' => '成功',
			'download.batchDownload.skipped' => '跳过',
			'download.batchDownload.failed' => '失败',
			'download.batchDownload.failureDetails' => '失败详情',
			'download.batchDownload.reasonPrivateVideo' => '私人视频',
			'download.batchDownload.reasonAlreadyExists' => '任务已存在',
			'download.batchDownload.reasonNoSource' => '无下载源',
			'download.batchDownload.reasonNoSavePath' => '无法获取保存路径',
			'download.batchDownload.reasonOther' => '其他错误',
			'download.batchDownload.startDownload' => '开始下载',
			'downloadNotifications.completedTitle' => '下载完成',
			'downloadNotifications.failedTitle' => '下载失败',
			'downloadNotifications.completedBody' => ({required Object name}) => '${name} 下载成功',
			'downloadNotifications.failedBody' => ({required Object name}) => '${name} 下载失败',
			'downloadNotifications.completedToast' => ({required Object name}) => '${name} 已下载完成',
			'downloadNotifications.failedToast' => ({required Object name}) => '${name} 下载失败',
			'downloadNotifications.savedToFolder' => ({required Object dir}) => '已保存到 ${dir}',
			'downloadNotifications.savedAsRenamed' => ({required Object name}) => '已保存为 ${name}（原位置已有同名文件）',
			'downloadNotifications.savedToAppFolder' => ({required Object target, required Object reason}) => '已保存到应用目录 — 无法写入 ${target}（${reason}）',
			'downloadNotifications.viewFolder' => '查看文件夹',
			'downloadNotifications.fixInSettings' => '去设置修复',
			'downloadNotifications.channelName' => '下载状态',
			'downloadNotifications.channelDescription' => '下载完成与失败的通知',
			'downloadNotifications.progressChannelName' => '下载进度',
			'downloadNotifications.progressChannelDescription' => '有下载在进行时常驻显示，保证熄屏或切到其他应用时下载不中断',
			'downloadNotifications.ongoingTitle' => ({required Object count}) => '正在下载 ${count} 项',
			'downloadNotifications.ongoingQueued' => ({required Object count}) => '${count} 项等待中',
			'favorite.errors.addFailed' => '追加失败',
			'favorite.errors.addSuccess' => '追加成功',
			'favorite.errors.deleteFolderFailed' => '删除文件夹失败',
			'favorite.errors.deleteFolderSuccess' => '删除文件夹成功',
			'favorite.errors.folderNameCannotBeEmpty' => '文件夹名称不能为空',
			'favorite.add' => '追加',
			'favorite.addSuccess' => '追加成功',
			'favorite.addFailed' => '追加失败',
			'favorite.remove' => '删除',
			'favorite.removeSuccess' => '删除成功',
			'favorite.removeFailed' => '删除失败',
			'favorite.removeConfirmation' => '确定要删除这个项目吗？',
			'favorite.removeConfirmationSuccess' => '项目已从收藏夹中删除',
			'favorite.removeConfirmationFailed' => '删除项目失败',
			'favorite.createFolderSuccess' => '文件夹创建成功',
			'favorite.createFolderFailed' => '创建文件夹失败',
			'favorite.createFolder' => '创建文件夹',
			'favorite.enterFolderName' => '输入文件夹名称',
			'favorite.enterFolderNameHere' => '在此输入文件夹名称...',
			'favorite.create' => '创建',
			'favorite.items' => '项目',
			'favorite.newFolderName' => '新文件夹',
			'favorite.searchFolders' => '搜索文件夹...',
			'favorite.searchItems' => '搜索项目...',
			'favorite.createdAt' => '创建时间',
			'favorite.myFavorites' => '我的收藏',
			'favorite.deleteFolderTitle' => '删除文件夹',
			'favorite.deleteFolderConfirmWithTitle' => ({required Object title}) => '确定要删除 ${title} 文件夹吗？',
			'favorite.removeItemTitle' => '删除项目',
			'favorite.removeItemConfirmWithTitle' => ({required Object title}) => '确定要删除 ${title} 项目吗？',
			'favorite.removeItemSuccess' => '项目已从收藏夹中删除',
			'favorite.removeItemFailed' => '删除项目失败',
			'favorite.localizeFavorite' => '本地收藏',
			'favorite.editFolderTitle' => '编辑文件夹',
			'favorite.editFolderSuccess' => '文件夹更新成功',
			'favorite.editFolderFailed' => '文件夹更新失败',
			'favorite.searchTags' => '搜索标签',
			'favorite.noTagsInFolder' => '本收藏夹内的作品还没有标签',
			'favorite.tagFilterMatchAll' => '仅显示同时包含全部所选标签的作品',
			'favorite.clearSelectedTags' => '清除已选标签',
			'favorite.selectedTagCount' => ({required Object count}) => '已选 ${count} 个',
			'favorite.noMatchingTags' => '没有匹配的标签',
			'translation.currentService' => '当前服务',
			'translation.testConnection' => '测试连接',
			'translation.testConnectionSuccess' => '测试连接成功',
			'translation.testConnectionFailed' => '测试连接失败',
			'translation.testConnectionFailedWithMessage' => ({required Object message}) => '测试连接失败: ${message}',
			'translation.translation' => '翻译',
			'translation.needVerification' => '需要验证',
			'translation.needVerificationContent' => '请先通过连接测试才能启用AI翻译',
			'translation.confirm' => '确定',
			'translation.disclaimer' => '使用须知',
			'translation.riskWarning' => '风险提示',
			'translation.dureToRisk1' => '由于评论等文本为用户生成，可能包含违反AI服务商内容政策的内容',
			'translation.dureToRisk2' => '不当内容可能导致API密钥封禁或服务终止',
			'translation.operationSuggestion' => '操作建议',
			'translation.operationSuggestion1' => '1. 使用前请严格审核待翻译内容',
			'translation.operationSuggestion2' => '2. 避免翻译涉及暴力、成人等敏感内容',
			'translation.apiConfig' => 'API配置',
			'translation.modifyConfigWillAutoCloseAITranslation' => '修改配置将自动关闭AI翻译，需重新测试后打开',
			'translation.apiAddress' => 'API地址',
			'translation.modelName' => '模型名称',
			'translation.modelNameHintText' => '例如：gpt-4-turbo',
			'translation.maxTokens' => '最大Token数',
			'translation.maxTokensHintText' => '例如：32000',
			'translation.temperature' => '温度系数',
			'translation.temperatureHintText' => '0.0-2.0',
			'translation.clickTestButtonToVerifyAPIConnection' => '点击测试按钮验证API连接有效性',
			'translation.requestPreview' => '请求预览',
			'translation.enableAITranslation' => 'AI翻译',
			'translation.enabled' => '已启用',
			'translation.disabled' => '已禁用',
			'translation.testing' => '测试中...',
			'translation.testNow' => '立即测试',
			'translation.connectionStatus' => '连接状态',
			'translation.success' => '成功',
			'translation.failed' => '失败',
			'translation.information' => '信息',
			'translation.viewRawResponse' => '查看原始响应',
			'translation.pleaseCheckInputParametersFormat' => '请检查输入参数格式',
			'translation.pleaseFillInAPIAddressModelNameAndKey' => '请填写API地址、模型名称和密钥',
			'translation.pleaseFillInValidConfigurationParameters' => '请填写有效的配置参数',
			'translation.pleaseCompleteConnectionTest' => '请完成连接测试',
			'translation.notConfigured' => '未配置',
			'translation.apiEndpoint' => 'API端点',
			'translation.configuredKey' => '已配置密钥',
			'translation.notConfiguredKey' => '未配置密钥',
			'translation.authenticationStatus' => '认证状态',
			'translation.thisFieldCannotBeEmpty' => '此字段不能为空',
			'translation.apiKey' => 'API密钥',
			'translation.apiKeyCannotBeEmpty' => 'API密钥不能为空',
			'translation.pleaseEnterValidNumber' => '请输入有效数字',
			'translation.range' => '范围',
			'translation.mustBeGreaterThan' => '必须大于',
			'translation.invalidAPIResponse' => '无效的API响应',
			'translation.connectionFailedForMessage' => ({required Object message}) => '连接失败: ${message}',
			'translation.aiTranslationNotEnabledHint' => 'AI翻译未启用，请在设置中启用',
			'translation.goToSettings' => '前往设置',
			'translation.disableAITranslation' => '禁用AI翻译',
			'translation.currentValue' => '当前值',
			'translation.configureTranslationStrategy' => '配置翻译策略',
			'translation.advancedSettings' => '高级设置',
			'translation.translationPrompt' => '翻译提示词',
			'translation.promptHint' => '请输入翻译提示词,使用[TL]作为目标语言的占位符',
			'translation.promptHelperText' => '提示词必须包含[TL]作为目标语言的占位符',
			'translation.promptMustContainTargetLang' => '提示词必须包含[TL]占位符',
			'translation.aiTranslationWillBeDisabled' => 'AI翻译将被自动关闭',
			'translation.aiTranslationWillBeDisabledDueToConfigChange' => '由于修改了基础配置,AI翻译将被自动关闭',
			'translation.aiTranslationWillBeDisabledDueToPromptChange' => '由于修改了翻译提示词,AI翻译将被自动关闭',
			'translation.aiTranslationWillBeDisabledDueToParamChange' => '由于修改了参数配置,AI翻译将被自动关闭',
			'translation.onlyOpenAIAPISupported' => '当前仅支持OpenAI兼容的API格式（application/json请求体格式）',
			'translation.streamingTranslation' => '流式翻译',
			'translation.streamingTranslationSupported' => '支持流式翻译',
			'translation.streamingTranslationNotSupported' => '不支持流式翻译',
			'translation.streamingTranslationDescription' => '流式翻译可以在翻译过程中实时显示结果，提供更好的用户体验',
			'translation.usingFullUrlWithHash' => '使用完整URL（以#结尾）',
			'translation.baseUrlInputHelperText' => '当以#结尾时，将以输入的URL作为实际请求地址',
			'translation.currentActualUrl' => ({required Object url}) => '当前实际URL: ${url}',
			'translation.urlEndingWithHashTip' => 'URL以#结尾时，将以输入的URL作为实际请求地址',
			'translation.streamingTranslationWarning' => '注意：此功能需要API服务支持流式传输，部分模型可能不支持',
			'translation.translationService' => '翻译服务',
			'translation.translationServiceDescription' => '选择您偏好的翻译服务',
			'translation.googleTranslation' => 'Google 翻译',
			'translation.googleTranslationDescription' => '免费的在线翻译服务，支持多种语言',
			'translation.aiTranslation' => 'AI 翻译',
			'translation.aiTranslationDescription' => '基于大语言模型的智能翻译服务',
			'translation.deeplxTranslation' => 'DeepLX 翻译',
			'translation.deeplxTranslationDescription' => 'DeepL 翻译的开源实现，提供高质量翻译',
			'translation.googleTranslationFeatures' => '特性',
			'translation.freeToUse' => '免费使用',
			'translation.freeToUseDescription' => '无需配置，开箱即用',
			'translation.fastResponse' => '快速响应',
			'translation.fastResponseDescription' => '翻译速度快，延迟低',
			'translation.stableAndReliable' => '稳定可靠',
			'translation.stableAndReliableDescription' => '基于Google官方API',
			'translation.enabledDefaultService' => '已启用 - 默认翻译服务',
			'translation.notEnabled' => '未启用',
			'translation.deeplxTranslationService' => 'DeepLX 翻译服务',
			'translation.deeplxDescription' => 'DeepLX 是 DeepL 翻译的开源实现，支持 Free、Pro 和 Official 三种端点模式',
			'translation.serverAddress' => '服务器地址',
			'translation.serverAddressHint' => 'https://api.deeplx.org',
			'translation.serverAddressHelperText' => 'DeepLX 服务器的基础地址',
			'translation.endpointType' => '端点类型',
			'translation.freeEndpoint' => 'Free - 免费端点，可能有频率限制',
			'translation.proEndpoint' => 'Pro - 需要 dl_session，更稳定',
			'translation.officialEndpoint' => 'Official - 官方 API 格式',
			'translation.finalRequestUrl' => '最终请求URL',
			'translation.apiKeyOptional' => 'API Key (可选)',
			'translation.apiKeyOptionalHint' => '用于访问受保护的 DeepLX 服务',
			'translation.apiKeyOptionalHelperText' => '某些 DeepLX 服务需要 API Key 进行身份验证',
			'translation.dlSession' => 'DL Session',
			'translation.dlSessionHint' => 'Pro 模式需要的 dl_session 参数',
			'translation.dlSessionHelperText' => 'Pro 端点必需的会话参数，从 DeepL Pro 账户获取',
			'translation.proModeRequiresDlSession' => 'Pro 模式需要填写 dl_session',
			'translation.clickTestButtonToVerifyDeepLXAPI' => '点击测试按钮验证 DeepLX API 连接',
			'translation.enableDeepLXTranslation' => '启用 DeepLX 翻译',
			'translation.deepLXTranslationWillBeDisabled' => 'DeepLX翻译将因配置更改而被禁用',
			'translation.translatedResult' => '翻译结果',
			'translation.testSuccess' => '测试成功',
			'translation.pleaseFillInDeepLXServerAddress' => '请填写DeepLX服务器地址',
			'translation.invalidAPIResponseFormat' => '无效的API响应格式',
			'translation.translationServiceReturnedError' => '翻译服务返回错误或空结果',
			'translation.connectionFailed' => '连接失败',
			'translation.translationFailed' => '翻译失败',
			'translation.aiTranslationFailed' => 'AI翻译失败',
			'translation.deeplxTranslationFailed' => 'DeepLX翻译失败',
			'translation.aiTranslationTestFailed' => 'AI翻译测试失败',
			'translation.deeplxTranslationTestFailed' => 'DeepLX翻译测试失败',
			'translation.streamingTranslationTimeout' => '流式翻译超时，强制关闭资源',
			'translation.translationRequestTimeout' => '翻译请求超时',
			'translation.streamingTranslationDataTimeout' => '流式翻译接收数据超时',
			'translation.dataReceptionTimeout' => '接收数据超时',
			'translation.streamDataParseError' => '解析流数据时出错',
			'translation.streamingTranslationFailed' => '流式翻译失败',
			'translation.fallbackTranslationFailed' => '降级到普通翻译也失败',
			'translation.translationSettings' => '翻译设置',
			'translation.enableGoogleTranslation' => '启用 Google 翻译',
			'translation.thinking' => '思考中…',
			'translation.thoughtProcess' => '思考过程',
			'translation.modelCompatibility' => '模型兼容性',
			_ => null,
		} ?? switch (path) {
			'translation.modelCompatibilityDescription' => '为推理模型(o1/o3、DeepSeek-R1、QwQ 等)等当代模型适配请求参数',
			'translation.reasoningModel' => '推理模型',
			'translation.reasoningModelDescription' => '适用于 o1/o3、DeepSeek-R1、QwQ 等：将提示词并入用户消息、不下发 temperature、改用 max_completion_tokens',
			'translation.useMaxCompletionTokens' => '使用 max_completion_tokens',
			'translation.useMaxCompletionTokensDescription' => '新版 OpenAI 端点已弃用 max_tokens，需改用 max_completion_tokens',
			'translation.sendTemperature' => '下发 temperature',
			'translation.sendTemperatureDescription' => '对于拒绝 temperature 参数的模型(多数推理模型)请关闭',
			'translation.showReasoningProcess' => '显示思考过程',
			'translation.showReasoningProcessDescription' => '在翻译弹窗中以可折叠形式展示推理模型的思考过程',
			'translation.provider' => '服务商',
			'translation.providerOpenAI' => 'OpenAI（及兼容端点）',
			'translation.providerAnthropic' => 'Anthropic（Claude）',
			'translation.providerGoogle' => 'Google（Gemini）',
			'translation.multiProviderHint' => '通过 dartantic_ai SDK 支持 OpenAI（及一切 OpenAI 兼容端点）、Anthropic 与 Google',
			'translation.baseUrlOptionalHelperText' => '可选。留空使用该服务商默认端点；OpenAI 兼容端点/中转请填写',
			'translation.defaultEndpoint' => '默认端点',
			'translation.providerPreset' => '服务商预设',
			'translation.selectProviderPreset' => '选择预设',
			'translation.presetCustom' => '自定义',
			'translation.presetApplied' => ({required Object name}) => '已应用预设：${name}',
			'translation.presetNames.openai' => 'OpenAI (GPT-4o / GPT-4.1)',
			'translation.presetNames.openaiReasoning' => 'OpenAI 推理 (o1 / o3 / o4)',
			'translation.presetNames.anthropic' => 'Anthropic Claude',
			'translation.presetNames.anthropicReasoning' => 'Anthropic Claude 推理 (extended thinking)',
			'translation.presetNames.gemini' => 'Google Gemini (原生)',
			'translation.presetNames.geminiReasoning' => 'Google Gemini 推理 (thinking)',
			'translation.presetNames.deepseek' => 'DeepSeek (deepseek-chat)',
			'translation.presetNames.deepseekReasoner' => 'DeepSeek 推理 (deepseek-reasoner / R1)',
			'translation.presetNames.siliconflow' => 'SiliconFlow 硅基流动',
			'translation.presetNames.zhipu' => '智谱 GLM',
			'translation.fetchModelList' => '获取模型列表',
			'translation.fetchingModels' => '获取中…',
			'translation.selectModel' => '选择模型',
			'translation.searchModel' => '搜索模型',
			'translation.noModelsFound' => '未找到模型',
			'mediaPlayer.videoPlayerError' => '视频播放器错误',
			'mediaPlayer.videoLoadFailed' => '视频加载失败',
			'mediaPlayer.videoCodecNotSupported' => '视频编解码器不支持',
			'mediaPlayer.networkConnectionIssue' => '网络连接问题',
			'mediaPlayer.insufficientPermission' => '权限不足',
			'mediaPlayer.unsupportedVideoFormat' => '不支持的视频格式',
			'mediaPlayer.retry' => '重试',
			'mediaPlayer.externalPlayer' => '外部播放器',
			'mediaPlayer.detailedErrorInfo' => '详细错误信息',
			'mediaPlayer.format' => '格式',
			'mediaPlayer.suggestion' => '建议',
			'mediaPlayer.androidWebmCompatibilityIssue' => 'Android设备对WEBM格式支持有限，建议使用外部播放器或下载支持WEBM的播放器应用',
			'mediaPlayer.currentDeviceCodecNotSupported' => '当前设备不支持此视频格式的编解码器',
			'mediaPlayer.checkNetworkConnection' => '请检查网络连接后重试',
			'mediaPlayer.appMayLackMediaPermission' => '应用可能缺少必要的媒体播放权限',
			'mediaPlayer.tryOtherVideoPlayer' => '请尝试使用其他视频播放器',
			'mediaPlayer.unrecognizedVideoFormat' => '无法识别的视频文件',
			'mediaPlayer.unrecognizedVideoFormatSuggestion' => '可能是链接已失效，或返回的根本不是视频。请重试，或用其他应用打开。',
			'mediaPlayer.accessDenied' => '服务器拒绝了这次访问（403）',
			'mediaPlayer.accessDeniedSuggestion' => '播放链接多半已经过期。点「重试」重新取一次，或用其他应用打开。',
			'mediaPlayer.mute' => '静音',
			'mediaPlayer.unmute' => '取消静音',
			'mediaPlayer.video' => '视频',
			'mediaPlayer.serverSelector' => 'CDN 服务器选择',
			'mediaPlayer.serverSelectorDescription' => '选择延迟最低的服务器以获得最佳播放体验',
			'mediaPlayer.retestSpeed' => '重新测速',
			'mediaPlayer.waitingForSpeedTest' => '等待测速',
			'mediaPlayer.testingSpeed' => '测速中...',
			'mediaPlayer.testFailed' => '测速失败',
			'mediaPlayer.loadingServerList' => '正在加载服务器列表...',
			'mediaPlayer.noAvailableServers' => '暂无可用服务器',
			'mediaPlayer.refreshServerList' => '刷新服务器列表',
			'mediaPlayer.cannotGetSource' => '无法获取当前播放源',
			'mediaPlayer.switchedToServer' => ({required Object serverName}) => '已切换到服务器: ${serverName}',
			'mediaPlayer.serverCount' => ({required Object count}) => '共 ${count} 个服务器',
			'mediaPlayer.statusCode' => ({required Object code}) => '状态码: ${code}',
			'mediaPlayer.connectionFailed' => '连接失败',
			'mediaPlayer.connectionTimeout' => '连接超时',
			'mediaPlayer.networkError' => '网络错误',
			'mediaPlayer.sslError' => 'SSL证书错误',
			'mediaPlayer.testCompleted' => '测速完成',
			'mediaPlayer.local' => '本地',
			'mediaPlayer.unknown' => '未知',
			'mediaPlayer.localVideoPathEmpty' => '本地视频路径为空',
			'mediaPlayer.localVideoFileNotExists' => ({required Object path}) => '本地视频文件不存在: ${path}',
			'mediaPlayer.unableToPlayLocalVideo' => ({required Object error}) => '无法播放本地视频: ${error}',
			'mediaPlayer.unableToPlayNasVideo' => ({required Object error}) => '无法播放 NAS 上的视频：${error}',
			'mediaPlayer.dropVideoFileHere' => '拖放视频文件到此处播放',
			'mediaPlayer.supportedFormats' => '支持格式: MP4, MKV, AVI, MOV, WEBM 等',
			'mediaPlayer.noSupportedVideoFile' => '未找到支持的视频文件',
			'mediaPlayer.imageLoadFailed' => '图片加载失败',
			'mediaPlayer.unsupportedImageFormat' => '不支持的图片格式',
			'mediaPlayer.tryOtherViewer' => '请尝试使用其他查看器',
			'mediaPlayer.retryingOpenVideoLink' => '视频链接打开失败，重试中',
			'mediaPlayer.decoderOpenFailedWithSuggestion' => ({required Object event}) => '无法加载解码器: ${event}，可以通过在播放器设置里切换至软解，并重新进入页面尝试',
			'mediaPlayer.videoLoadErrorWithDetail' => ({required Object event}) => '视频加载错误: ${event}',
			'mediaPlayer.playbackFailureDiagnosticsHint' => '多次播放失败，建议前往 设置 > 诊断与反馈 导出日志反馈',
			'mediaPlayer.openSettingsAction' => '查看',
			'mediaPlayer.notice.semanticsPrefix' => ({required Object message}) => '播放提示：${message}',
			'mediaPlayer.notice.networkUnstable' => '请检查网络，播放可能卡顿',
			'mediaPlayer.notice.audioTrackUnavailable' => '无法播放声音，画面继续播放',
			'mediaPlayer.notice.hardwareDecodeFellBack' => '已切换为软件解码，可能更耗电',
			'mediaPlayer.notice.videoDecodeProblem' => '可尝试切换清晰度，画面可能花屏',
			'mediaPlayer.notice.repeatedPlaybackProblems' => '导出日志反馈：播放多次出错',
			'mediaPlayer.notice.issuesSheetTitle' => '播放问题',
			'mediaPlayer.notice.issueOccurrences' => ({required Object count}) => '出现 ${count} 次',
			'mediaPlayer.notice.issueAtPosition' => ({required Object position}) => '位于 ${position}',
			'mediaPlayer.notice.noIssuesRecorded' => '暂无问题记录',
			'mediaPlayer.notice.exportLogsAction' => '导出日志',
			'diagnostics.infoSectionTitle' => '诊断信息',
			'diagnostics.appVersionLabel' => '应用版本',
			'diagnostics.memoryUsage' => ({required Object memMB}) => '内存使用: ${memMB}MB',
			'diagnostics.deviceInfoUnavailable' => '无法获取设备信息',
			'diagnostics.secureStorageLabel' => '安全存储',
			'diagnostics.secureStorageHealthy' => '可用',
			'diagnostics.secureStorageRecovered' => '已自愈重置（历史数据已清除）',
			'diagnostics.secureStorageUnavailable' => '不可用（登录态使用降级加密保存）',
			'diagnostics.secureStoragePlatformOptOut' => '按平台策略使用本地加密（macOS 不使用系统钥匙串）',
			'diagnostics.secureStorageDualWrite' => '（双写保护已启用）',
			'diagnostics.schemaHealthLabel' => '数据库结构',
			'diagnostics.schemaHealthOk' => '正常',
			'diagnostics.schemaHealthRepairedNow' => '本次启动被安全网补建（迁移未生效）',
			'diagnostics.schemaHealthRepairedBefore' => '曾被安全网补建',
			'diagnostics.logPolicySectionTitle' => '日志策略',
			'diagnostics.configServiceUnavailable' => '配置服务未初始化，无法调整日志策略',
			'diagnostics.enableLoggingTitle' => '启用日志记录',
			'diagnostics.enableLoggingSubtitle' => '关闭后将停止新增日志记录',
			'diagnostics.enableLogPersistenceTitle' => '启用日志持久化',
			'diagnostics.enableLogPersistenceSubtitle' => '关闭后仅保留内存日志，不再写入磁盘',
			'diagnostics.minLogLevelTitle' => '最小记录级别',
			'diagnostics.minLogLevelSubtitle' => '低于该级别的日志会被过滤',
			'diagnostics.maxFileSizeTitle' => '单文件大小上限',
			'diagnostics.maxFileSizeSubtitle' => '达到阈值后执行轮转',
			'diagnostics.rotatedFileCountTitle' => '主日志轮转文件数',
			'diagnostics.rotatedFileCountSubtitle' => '包含当前文件之外的保留份数',
			'diagnostics.hangFileSizeTitle' => '卡顿日志大小上限',
			'diagnostics.hangFileSizeSubtitle' => '控制 hang_events 文件增长',
			'diagnostics.hangRotatedFileCountTitle' => '卡顿日志轮转文件数',
			'diagnostics.hangRotatedFileCountSubtitle' => '控制 hang_events 历史保留份数',
			'diagnostics.healthSectionTitle' => '日志健康',
			'diagnostics.refreshMetrics' => '刷新指标',
			'diagnostics.toolsSectionTitle' => '工具',
			'diagnostics.privacyNotice' => '日志可能包含账号、请求参数等敏感信息。请勿直接公开附加到 Issue，建议检查后通过邮箱发送。',
			'diagnostics.exportLogsTitle' => '导出日志',
			'diagnostics.exportLogsSubtitle' => '导出后请先检查隐私，再发送给开发者',
			'diagnostics.viewLogsTitle' => '查看日志',
			'diagnostics.viewLogsSubtitle' => '实时查看应用运行日志',
			'diagnostics.copySupportEmailTitle' => '复制日志邮箱',
			'diagnostics.reportIssueTitle' => '反馈问题',
			'diagnostics.reportIssueSubtitle' => '在 GitHub 提供复现步骤（请勿附完整日志）',
			'diagnostics.healthSummaryUnavailable' => '暂无日志健康数据',
			'diagnostics.healthMetricsUnavailable' => '尚未采集到健康指标',
			'diagnostics.healthNoRiskIndicators' => '当前未发现风险指标',
			'diagnostics.healthAlert.flushFailureTitle' => '写盘失败',
			'diagnostics.healthAlert.sinkDegradedTitle' => '日志写入已降级',
			'diagnostics.healthAlert.sinkDegradedDetail' => '文件 sink 处于 degraded 状态',
			'diagnostics.healthAlert.queueBacklogTitle' => '写队列积压',
			'diagnostics.healthAlert.queueBacklogDetail' => ({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (阈值=${threshold}, 可能增加内存占用)',
			'diagnostics.healthAlert.highFlushLatencyTitle' => '落盘延迟偏高',
			'diagnostics.healthAlert.droppedTooManyTitle' => '日志丢弃较多',
			'diagnostics.healthAlert.droppedTooManyDetail' => ({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (阈值=${threshold})',
			'diagnostics.healthAlert.rateLimitedTitle' => '触发限流',
			'diagnostics.healthAlert.exportFailedTitle' => '日志导出失败',
			'diagnostics.healthAlert.fileNearLimitTitle' => '日志文件接近上限',
			'diagnostics.healthAlert.fileNearLimitDetail' => ({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (IO 轮转压力增大)',
			'diagnostics.toast.logServiceNotInitialized' => '日志服务未初始化',
			'diagnostics.toast.exportSuccess' => '日志已导出，请检查隐私后再通过邮箱发送',
			'diagnostics.toast.exportFailed' => ({required Object error}) => '导出失败: ${error}',
			'diagnostics.toast.supportEmailCopied' => '邮箱已复制，请粘贴到邮件客户端并附上日志',
			'diagnostics.shareSubject' => 'LoveIwara 诊断日志（含隐私信息，请谨慎分享）',
			'logViewer.title' => '日志查看器',
			'logViewer.searchHint' => '搜索日志...',
			'logViewer.emptyState' => '暂无日志',
			'logViewer.copiedToClipboard' => '已复制到剪贴板',
			'crashRecoveryDialog.title' => '应用异常退出',
			'crashRecoveryDialog.description' => '我们检测到应用上次异常退出。请按提示导出诊断日志并邮件发送给开发者，帮助我们修复问题。',
			'crashRecoveryDialog.previousVersion' => ({required Object version}) => '上次版本: ${version}',
			'crashRecoveryDialog.previousStart' => ({required Object time}) => '上次启动: ${time}',
			'crashRecoveryDialog.lastException' => ({required Object message}) => '最后异常: ${message}',
			'crashRecoveryDialog.lastHangRecovered' => '上次检测到界面卡顿，已自动恢复',
			'crashRecoveryDialog.lastHangStalled' => ({required Object stalledMs}) => '上次检测到界面可能假死，持续约 ${stalledMs}ms',
			'crashRecoveryDialog.exportGuide' => '请前往 设置 > 诊断与反馈 > 导出日志。',
			'crashRecoveryDialog.privacyHint' => '日志可能包含隐私信息，请先检查后再通过邮件发送至：',
			'crashRecoveryDialog.issueWarning' => '请勿将完整日志直接公开附加在 Issue 中',
			'crashRecoveryDialog.acknowledge' => '我知道了',
			'crashRecoveryDialog.supportEmailCopied' => '邮箱已复制',
			'linkInputDialog.title' => '输入链接',
			'linkInputDialog.supportedLinksHint' => ({required Object webName}) => '支持智能识别多个${webName}链接，并快速跳转到应用内对应页面(链接与其他文本之间用空格隔开)',
			'linkInputDialog.inputHint' => ({required Object webName}) => '请输入${webName}链接',
			'linkInputDialog.validatorEmptyLink' => '请输入链接',
			'linkInputDialog.validatorNoIwaraLink' => ({required Object webName}) => '未检测到有效的${webName}链接',
			'linkInputDialog.multipleLinksDetected' => '检测到多个链接，请选择一个：',
			'linkInputDialog.notIwaraLink' => ({required Object webName}) => '不是有效的${webName}链接',
			'linkInputDialog.linkParseError' => ({required Object error}) => '链接解析出错: ${error}',
			'linkInputDialog.unsupportedLinkDialogTitle' => '不支持的链接',
			'linkInputDialog.unsupportedLinkDialogContent' => '该链接类型当前应用无法直接打开，需要使用外部浏览器访问。\n\n是否使用浏览器打开此链接？',
			'linkInputDialog.openInBrowser' => '用浏览器打开',
			'linkInputDialog.confirmOpenBrowserDialogTitle' => '确认打开浏览器',
			'linkInputDialog.confirmOpenBrowserDialogContent' => '即将使用外部浏览器打开以下链接：',
			'linkInputDialog.confirmContinueBrowserOpen' => '确定要继续吗？',
			'linkInputDialog.browserOpenFailed' => '无法打开链接',
			'linkInputDialog.unsupportedLink' => '不支持的链接',
			'linkInputDialog.cancel' => '取消',
			'linkInputDialog.confirm' => '用浏览器打开',
			'log.logManagement' => '日志管理',
			'log.enableLogPersistence' => '启用日志持久化',
			'log.enableLogPersistenceDesc' => '将日志保存到数据库以便于分析问题',
			'log.logDatabaseSizeLimit' => '日志数据库大小上限',
			'log.logDatabaseSizeLimitDesc' => ({required Object size}) => '当前: ${size}',
			'log.exportCurrentLogs' => '导出当前日志',
			'log.exportCurrentLogsDesc' => '导出当天应用日志以帮助开发者诊断问题',
			'log.exportHistoryLogs' => '导出历史日志',
			'log.exportHistoryLogsDesc' => '导出指定日期范围的日志',
			'log.exportMergedLogs' => '导出合并日志',
			'log.exportMergedLogsDesc' => '导出指定日期范围的合并日志',
			'log.showLogStats' => '显示日志统计信息',
			'log.logExportSuccess' => '日志导出成功',
			'log.logExportFailed' => ({required Object error}) => '日志导出失败: ${error}',
			'log.showLogStatsDesc' => '查看各种类型日志的统计数据',
			'log.logExtractFailed' => ({required Object error}) => '获取日志统计失败: ${error}',
			'log.clearAllLogs' => '清理所有日志',
			'log.clearAllLogsDesc' => '清理所有日志数据',
			'log.confirmClearAllLogs' => '确认清理',
			'log.confirmClearAllLogsDesc' => '确定要清理所有日志数据吗？此操作不可撤销。',
			'log.clearAllLogsSuccess' => '日志清理成功',
			'log.clearAllLogsFailed' => ({required Object error}) => '清理日志失败: ${error}',
			'log.unableToGetLogSizeInfo' => '无法获取日志大小信息',
			'log.currentLogSize' => '当前日志大小:',
			'log.logCount' => '日志数量:',
			'log.logCountUnit' => '条',
			'log.logSizeLimit' => '大小上限:',
			'log.usageRate' => '使用率:',
			'log.exceedLimit' => '超出限制',
			'log.remaining' => '剩余',
			'log.currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit' => '当前日志大小已超出限制，建议立即清理旧日志或增加空间限制',
			'log.currentLogSizeAlmostExceededPleaseCleanOldLogs' => '当前日志大小即将用尽，建议清理旧日志',
			'log.cleaningOldLogs' => '正在自动清理旧日志...',
			'log.logCleaningCompleted' => '日志清理完成',
			'log.logCleaningProcessMayNotBeCompleted' => '日志清理过程可能未完成',
			'log.cleanExceededLogs' => '清理超出限制的日志',
			'log.noLogsToExport' => '没有可导出的日志数据',
			'log.exportingLogs' => '正在导出日志...',
			'log.noHistoryLogsToExport' => '尚无可导出的历史日志，请先使用应用一段时间再尝试',
			'log.selectLogDate' => '选择日志日期',
			'log.today' => '今天',
			'log.selectMergeRange' => '选择合并范围',
			'log.selectMergeRangeHint' => '请选择要合并的日志时间范围',
			'log.selectMergeRangeDays' => ({required Object days}) => '最近 ${days} 天',
			'log.logStats' => '日志统计信息',
			'log.todayLogs' => ({required Object count}) => '今日日志: ${count} 条',
			'log.recent7DaysLogs' => ({required Object count}) => '最近7天: ${count} 条',
			'log.totalLogs' => ({required Object count}) => '总计日志: ${count} 条',
			'log.setLogDatabaseSizeLimit' => '设置日志数据库大小上限',
			'log.currentLogSizeWithSize' => ({required Object size}) => '当前日志大小: ${size}',
			'log.warning' => '警告',
			'log.newSizeLimit' => ({required Object size}) => '新的大小限制: ${size}',
			'log.confirmToContinue' => '确定要继续吗？',
			'log.logSizeLimitSetSuccess' => ({required Object size}) => '日志大小上限已设置为 ${size}',
			'emoji.recentlyUsed' => '最近用过',
			'emoji.insertedCount' => ({required Object count}) => '已插入 ${count} 个',
			'emoji.name' => '表情',
			'emoji.size' => '大小',
			'emoji.small' => '小',
			'emoji.medium' => '中',
			'emoji.large' => '大',
			'emoji.extraLarge' => '超大',
			'emoji.copyEmojiLinkSuccess' => '表情包链接已复制',
			'emoji.preview' => '表情包预览',
			'emoji.library' => '表情包库',
			'emoji.noEmojis' => '暂无表情包',
			'emoji.clickToAddEmojis' => '点击右上角按钮添加表情包',
			'emoji.addEmojis' => '添加表情包',
			'emoji.imagePreview' => '图片预览',
			'emoji.imageLoadFailed' => '图片加载失败',
			'emoji.loading' => '加载中...',
			'emoji.delete' => '删除',
			'emoji.close' => '关闭',
			'emoji.deleteImage' => '删除图片',
			'emoji.confirmDeleteImage' => '确定要删除这张图片吗？',
			'emoji.cancel' => '取消',
			'emoji.batchDelete' => '批量删除',
			'emoji.confirmBatchDelete' => ({required Object count}) => '确定要删除选中的${count}张图片吗？此操作不可撤销。',
			'emoji.deleteSuccess' => '成功删除',
			'emoji.addImage' => '添加图片',
			'emoji.addImageByUrl' => '通过URL添加',
			'emoji.addImageUrl' => '添加图片URL',
			'emoji.imageUrl' => '图片URL',
			'emoji.enterImageUrl' => '请输入图片URL',
			'emoji.add' => '添加',
			'emoji.batchImport' => '批量导入',
			'emoji.enterJsonUrlArray' => '请输入JSON格式的URL数组:',
			'emoji.formatExample' => '格式示例:\n["url1", "url2", "url3"]',
			'emoji.pasteJsonUrlArray' => '请粘贴JSON格式的URL数组',
			'emoji.import' => '导入',
			'emoji.importSuccess' => ({required Object count}) => '成功导入${count}张图片',
			'emoji.jsonFormatError' => 'JSON格式错误，请检查输入',
			'emoji.createGroup' => '创建表情包分组',
			'emoji.groupName' => '分组名称',
			'emoji.enterGroupName' => '请输入分组名称',
			'emoji.create' => '创建',
			'emoji.editGroupName' => '编辑分组名称',
			'emoji.save' => '保存',
			'emoji.deleteGroup' => '删除分组',
			'emoji.confirmDeleteGroup' => '确定要删除这个表情包分组吗？分组内的所有图片也会被删除。',
			'emoji.imageCount' => ({required Object count}) => '${count}张图片',
			'emoji.selectEmoji' => '选择表情包',
			'emoji.noEmojisInGroup' => '该分组暂无表情包',
			'emoji.goToSettingsToAddEmojis' => '前往设置添加表情包',
			'emoji.emojiManagement' => '表情包管理',
			'emoji.manageEmojiGroupsAndImages' => '管理表情包分组和图片',
			'emoji.uploadLocalImages' => '上传本地图片',
			'emoji.uploadingImages' => '正在上传图片',
			'emoji.uploadingImagesProgress' => ({required Object count}) => '正在上传 ${count} 张图片，请稍候...',
			'emoji.doNotCloseDialog' => '请不要关闭此对话框',
			'emoji.uploadSuccess' => ({required Object count}) => '成功上传 ${count} 张图片',
			'emoji.uploadFailed' => ({required Object count}) => '失败 ${count} 张',
			'emoji.uploadFailedMessage' => '图片上传失败，请检查网络连接或文件格式',
			'emoji.uploadErrorMessage' => ({required Object error}) => '上传过程中发生错误: ${error}',
			'displaySettings.title' => '显示设置',
			'displaySettings.layoutSettings' => '布局设置',
			'displaySettings.layoutSettingsDesc' => '自定义列数和断点配置',
			'displaySettings.gridLayout' => '网格布局',
			'displaySettings.navigationOrderSettings' => '导航排序设置',
			'displaySettings.customNavigationOrder' => '自定义导航顺序',
			'displaySettings.customNavigationOrderDesc' => '调整底部导航栏和侧边栏中页面的显示顺序',
			'displaySettings.mediaCardSettings' => '媒体卡片',
			'displaySettings.followingMarkTitle' => '标记已关注的作者',
			'displaySettings.followingMarkDesc' => '关注的人头像右下角带一枚对勾，特别关注是星星；订阅页只显示星星，作者页不标作者本人',
			'layoutSettings.title' => '布局设置',
			'layoutSettings.descriptionTitle' => '布局配置说明',
			'layoutSettings.descriptionContent' => '这里的配置将决定视频、图库列表页面中显示的列数。您可以选择自动模式让系统根据屏幕宽度自动调整，或选择手动模式固定列数。',
			'layoutSettings.layoutMode' => '布局模式',
			'layoutSettings.reset' => '重置',
			'layoutSettings.autoMode' => '自动模式',
			'layoutSettings.autoModeDesc' => '根据屏幕宽度自动调整',
			'layoutSettings.manualMode' => '手动模式',
			'layoutSettings.manualModeDesc' => '使用固定列数',
			'layoutSettings.manualSettings' => '手动设置',
			'layoutSettings.fixedColumns' => '固定列数',
			'layoutSettings.columns' => '列',
			'layoutSettings.breakpointConfig' => '断点配置',
			'layoutSettings.add' => '添加',
			'layoutSettings.defaultColumns' => '默认列数',
			'layoutSettings.defaultColumnsDesc' => '大屏幕默认显示',
			'layoutSettings.previewEffect' => '预览效果',
			'layoutSettings.screenWidth' => '屏幕宽度',
			'layoutSettings.addBreakpoint' => '添加断点',
			'layoutSettings.editBreakpoint' => '编辑断点',
			'layoutSettings.deleteBreakpoint' => '删除断点',
			'layoutSettings.screenWidthLabel' => '屏幕宽度',
			'layoutSettings.screenWidthHint' => '600',
			'layoutSettings.columnsLabel' => '列数',
			'layoutSettings.columnsHint' => '3',
			'layoutSettings.enterWidth' => '请输入宽度',
			'layoutSettings.enterValidWidth' => '请输入有效宽度',
			'layoutSettings.widthCannotExceed9999' => '宽度不能超过9999',
			'layoutSettings.breakpointAlreadyExists' => '断点已存在',
			'layoutSettings.enterColumns' => '请输入列数',
			'layoutSettings.enterValidColumns' => '请输入有效列数',
			'layoutSettings.columnsCannotExceed12' => '列数不能超过12',
			'layoutSettings.breakpointConflict' => '断点已存在',
			'layoutSettings.confirmResetLayoutSettings' => '重置布局设置',
			'layoutSettings.confirmResetLayoutSettingsDesc' => '确定要重置所有布局设置到默认值吗？\n\n将恢复为：\n• 自动模式\n• 默认断点配置',
			'layoutSettings.resetToDefaults' => '重置为默认值',
			'layoutSettings.confirmDeleteBreakpoint' => '删除断点',
			'layoutSettings.confirmDeleteBreakpointDesc' => ({required Object width}) => '确定要删除 ${width}px 断点吗？',
			'layoutSettings.noCustomBreakpoints' => '暂无自定义断点，使用默认列数',
			'layoutSettings.breakpointRange' => '断点区间',
			'layoutSettings.breakpointRangeDesc' => ({required Object range}) => '${range}px',
			'layoutSettings.breakpointRangeDescFirst' => ({required Object width}) => '≤${width}px',
			'layoutSettings.breakpointRangeDescMiddle' => ({required Object start, required Object end}) => '${start}-${end}px',
			'layoutSettings.edit' => '编辑',
			'layoutSettings.delete' => '删除',
			'layoutSettings.cancel' => '取消',
			'layoutSettings.save' => '保存',
			'bottomNav.video' => '视频',
			'bottomNav.gallery' => '图库',
			'bottomNav.subscription' => '订阅',
			'bottomNav.community' => '社区',
			'bottomNav.localMedia' => '本机',
			'navigationOrderSettings.title' => '导航排序设置',
			'navigationOrderSettings.customNavigationOrder' => '自定义导航顺序',
			'navigationOrderSettings.customNavigationOrderDesc' => '拖拽调整底部导航栏和侧边栏中各个页面的显示顺序',
			'navigationOrderSettings.restartRequired' => '需重启应用生效',
			'navigationOrderSettings.navigationItemSorting' => '导航项排序',
			'navigationOrderSettings.done' => '完成',
			'navigationOrderSettings.edit' => '编辑',
			'navigationOrderSettings.reset' => '重置',
			'navigationOrderSettings.previewEffect' => '预览效果',
			'navigationOrderSettings.bottomNavigationPreview' => '底部导航栏预览：',
			'navigationOrderSettings.sidebarPreview' => '侧边栏预览：',
			'navigationOrderSettings.confirmResetNavigationOrder' => '确认重置导航顺序',
			'navigationOrderSettings.confirmResetNavigationOrderDesc' => '确定要将导航顺序重置为默认设置吗？',
			'navigationOrderSettings.cancel' => '取消',
			'navigationOrderSettings.show' => '显示',
			'navigationOrderSettings.hide' => '隐藏',
			'navigationOrderSettings.hidden' => '已隐藏',
			'navigationOrderSettings.hideHint' => '点击眼睛图标可显示或隐藏社区和本机文件',
			'navigationOrderSettings.videoDescription' => '浏览热门视频内容',
			'navigationOrderSettings.galleryDescription' => '浏览图片和画廊',
			'navigationOrderSettings.subscriptionDescription' => '查看关注用户的最新内容',
			'navigationOrderSettings.forumDescription' => '参与社区讨论',
			'navigationOrderSettings.newsDescription' => '浏览官方新闻、文章和公告广播',
			'navigationOrderSettings.communityDescription' => '论坛讨论与官方新闻、文章、公告广播',
			'navigationOrderSettings.localMediaDescription' => '浏览这台设备上的视频和图片',
			'news.title' => '新闻',
			'news.newsUpdates' => '最新动态',
			'news.articles' => '文章',
			'news.broadcast' => '广播',
			'news.openInBrowser' => '在浏览器中打开',
			'searchFilter.selectField' => '选择字段',
			'searchFilter.add' => '添加',
			'searchFilter.clear' => '清空',
			'searchFilter.clearAll' => '清空全部',
			'searchFilter.generatedQuery' => '生成的查询',
			'searchFilter.copyToClipboard' => '复制到剪贴板',
			'searchFilter.copied' => '已复制',
			'searchFilter.filterCount' => ({required Object count}) => '${count} 个过滤器',
			'searchFilter.filterSettings' => '筛选项设置',
			'searchFilter.field' => '字段',
			'searchFilter.operator' => '操作符',
			'searchFilter.language' => '语言',
			'searchFilter.value' => '值',
			'searchFilter.dateRange' => '日期范围',
			'searchFilter.numberRange' => '数值范围',
			'searchFilter.from' => '从',
			'searchFilter.to' => '到',
			'searchFilter.date' => '日期',
			'searchFilter.number' => '数值',
			'searchFilter.boolean' => '布尔值',
			'searchFilter.tags' => '标签',
			'searchFilter.select' => '选择',
			'searchFilter.clickToSelectDate' => '点击选择日期',
			'searchFilter.pleaseEnterValidNumber' => '请输入有效的数值',
			'searchFilter.pleaseEnterValidDate' => '请输入有效的日期格式 (YYYY-MM-DD)',
			'searchFilter.startValueMustBeLessThanEndValue' => '起始值必须小于结束值',
			'searchFilter.startDateMustBeBeforeEndDate' => '起始日期必须早于结束日期',
			'searchFilter.pleaseFillStartValue' => '请填写起始值',
			'searchFilter.pleaseFillEndValue' => '请填写结束值',
			'searchFilter.rangeValueFormatError' => '范围值格式错误',
			'searchFilter.contains' => '包含',
			'searchFilter.equals' => '等于',
			'searchFilter.notEquals' => '不等于',
			'searchFilter.greaterThan' => '>',
			'searchFilter.greaterEqual' => '>=',
			'searchFilter.lessThan' => '<',
			'searchFilter.lessEqual' => '<=',
			'searchFilter.range' => '范围',
			'searchFilter.kIn' => '包含任意一项',
			'searchFilter.notIn' => '不包含任意一项',
			'searchFilter.username' => '用户名',
			'searchFilter.nickname' => '昵称',
			'searchFilter.registrationDate' => '注册日期',
			'searchFilter.description' => '描述',
			'searchFilter.title' => '标题',
			'searchFilter.body' => '内容',
			'searchFilter.author' => '作者',
			'searchFilter.publishDate' => '发布日期',
			'searchFilter.private' => '私密',
			'searchFilter.duration' => '时长(秒)',
			'searchFilter.likes' => '点赞数',
			'searchFilter.views' => '观看数',
			'searchFilter.comments' => '评论数',
			'searchFilter.rating' => '评级',
			'searchFilter.imageCount' => '图片数量',
			'searchFilter.videoCount' => '视频数量',
			'searchFilter.createDate' => '创建日期',
			'searchFilter.content' => '内容',
			'searchFilter.all' => '全部的',
			'searchFilter.adult' => '成人的',
			'searchFilter.general' => '大众的',
			'searchFilter.yes' => '是',
			'searchFilter.no' => '否',
			'searchFilter.users' => '用户',
			'searchFilter.videos' => '视频',
			'searchFilter.images' => '图片',
			'searchFilter.posts' => '帖子',
			'searchFilter.forumThreads' => '论坛主题',
			'searchFilter.forumPosts' => '论坛帖子',
			'searchFilter.playlists' => '播放列表',
			'searchFilter.sortTypes.relevance' => '相关性',
			'searchFilter.sortTypes.latest' => '最新',
			'searchFilter.sortTypes.views' => '观看次数',
			'searchFilter.sortTypes.likes' => '点赞数',
			'searchFilter.drawerSubtitle' => '改动即时生效',
			'firstTimeSetup.welcome.title' => '欢迎使用',
			'firstTimeSetup.welcome.subtitle' => '让我们开始您的个性化设置之旅',
			'firstTimeSetup.welcome.description' => '只需几步，即可为您量身定制最佳使用体验',
			'firstTimeSetup.basic.title' => '基础设置',
			'firstTimeSetup.basic.subtitle' => '个性化您的使用体验',
			'firstTimeSetup.basic.description' => '选择适合您的功能偏好',
			'firstTimeSetup.network.title' => '网络设置',
			'firstTimeSetup.network.subtitle' => '配置网络连接选项',
			'firstTimeSetup.network.description' => '根据您的网络环境进行相应配置',
			'firstTimeSetup.network.tip' => '需设置成功后重启应用才能生效',
			'firstTimeSetup.theme.title' => '主题设置',
			'firstTimeSetup.theme.subtitle' => '选择您喜欢的界面主题',
			'firstTimeSetup.theme.description' => '个性化您的视觉体验',
			'firstTimeSetup.player.title' => '播放器设置',
			'firstTimeSetup.player.subtitle' => '配置播放控制偏好',
			'firstTimeSetup.player.description' => '你可以在此快速设置常用的播放体验',
			'firstTimeSetup.spatial.title' => '空间播放',
			'firstTimeSetup.spatial.subtitle' => '头显上的播放与浏览',
			'firstTimeSetup.spatial.description' => '在头显上，视频和图库都会放到空间里呈现，而不是画在这块悬浮面板上',
			'firstTimeSetup.completion.title' => '完成设置',
			'firstTimeSetup.completion.subtitle' => '即将开始您的精彩之旅',
			'firstTimeSetup.completion.description' => '请阅读并同意相关协议',
			'firstTimeSetup.completion.agreementTitle' => '用户协议和社区规则',
			'firstTimeSetup.completion.agreementDesc' => '在使用本应用前，请您仔细阅读并同意我们的用户协议和社区规则。这些条款有助于维护良好的使用环境。',
			'firstTimeSetup.completion.checkboxTitle' => '我已阅读并同意用户协议和社区规则',
			'firstTimeSetup.completion.checkboxSubtitle' => '不同意将无法使用本应用',
			'firstTimeSetup.common.settingsChangeableTip' => '这些设置都可以在应用设置中随时修改',
			'firstTimeSetup.common.previousStep' => '上一步',
			'firstTimeSetup.common.nextStep' => '下一步',
			'firstTimeSetup.common.finishSetup' => '完成设置',
			'firstTimeSetup.common.agreeAgreementSnackbar' => '请先同意用户协议和社区规则',
			'proxyHelper.systemProxyDetected' => '检测到系统代理',
			_ => null,
		} ?? switch (path) {
			'proxyHelper.copied' => '已复制',
			'proxyHelper.copy' => '复制',
			'tagSelector.selectTags' => '选择标签',
			'tagSelector.clickToSelectTags' => '点击选择标签',
			'tagSelector.addTag' => '添加标签',
			'tagSelector.removeTag' => '移除标签',
			'tagSelector.deleteTag' => '删除标签',
			'tagSelector.usageInstructions' => '需先添加标签，然后再从已有的标签中点击选中',
			'tagSelector.usageInstructionsTooltip' => '使用说明',
			'tagSelector.addTagTooltip' => '添加标签',
			'tagSelector.removeTagTooltip' => '删除标签',
			'tagSelector.cancelSelection' => '取消选择',
			'tagSelector.selectAll' => '全选',
			'tagSelector.cancelSelectAll' => '取消全选',
			'tagSelector.delete' => '删除',
			'anime4k.realTimeVideoUpscalingAndDenoising' => 'Anime4K 实时视频上采样和降噪，提升动画视频质量',
			'anime4k.settings' => 'Anime4K 设置',
			'anime4k.preset' => 'Anime4K 预设',
			'anime4k.disable' => '关闭 Anime4K',
			'anime4k.disableDescription' => '禁用视频增强效果',
			'anime4k.highQualityPresets' => '高质量预设',
			'anime4k.fastPresets' => '快速预设',
			'anime4k.litePresets' => '轻量级预设',
			'anime4k.moreLitePresets' => '更多轻量级预设',
			'anime4k.customPresets' => '自定义预设',
			'anime4k.presetGroups.highQuality' => '高质量',
			'anime4k.presetGroups.fast' => '快速',
			'anime4k.presetGroups.lite' => '轻量级',
			'anime4k.presetGroups.moreLite' => '更多轻量级',
			'anime4k.presetGroups.custom' => '自定义',
			'anime4k.presetDescriptions.mode_a_hq' => '适用于大多数1080p动漫，特别是处理模糊、重采样和压缩瑕疵。提供最高的感知质量。',
			'anime4k.presetDescriptions.mode_b_hq' => '适用于轻微模糊或因缩放产生的振铃效应的动漫。可以有效减少振铃和锯齿。',
			'anime4k.presetDescriptions.mode_c_hq' => '适用于几乎没有瑕疵的高质量片源（如原生1080p的动画电影或壁纸）。降噪并提供最高的PSNR。',
			'anime4k.presetDescriptions.mode_a_a_hq' => 'Mode A的强化版，提供极致的感知质量，能重建几乎所有退化的线条。可能产生过度锐化或振铃。',
			'anime4k.presetDescriptions.mode_b_b_hq' => 'Mode B的强化版，提供更高的感知质量，进一步优化线条和减少瑕疵。',
			'anime4k.presetDescriptions.mode_c_a_hq' => 'Mode C的感知质量增强版，在保持高PSNR的同时尝试重建一些线条细节。',
			'anime4k.presetDescriptions.mode_a_fast' => 'Mode A的快速版本，平衡了质量与性能，适用于大多数1080p动漫。',
			'anime4k.presetDescriptions.mode_b_fast' => 'Mode B的快速版本，用于处理轻微瑕疵和振铃，性能开销较低。',
			'anime4k.presetDescriptions.mode_c_fast' => 'Mode C的快速版本，适用于高质量片源的快速降噪和放大。',
			'anime4k.presetDescriptions.mode_a_a_fast' => 'Mode A+A的快速版本，在性能有限的设备上追求更高的感知质量。',
			'anime4k.presetDescriptions.mode_b_b_fast' => 'Mode B+B的快速版本，为性能有限的设备提供增强的线条修复和瑕疵处理。',
			'anime4k.presetDescriptions.mode_c_a_fast' => 'Mode C+A的快速版本，在快速处理高质量片源的同时，进行轻度的线条修复。',
			'anime4k.presetDescriptions.upscale_only_s' => '仅使用最快的CNN模型进行x2放大，无修复和降噪，性能开销最低。',
			'anime4k.presetDescriptions.upscale_deblur_fast' => '使用快速的非CNN算法进行放大和去模糊，效果优于传统算法，性能开销很低。',
			'anime4k.presetDescriptions.restore_s_only' => '仅使用最快的CNN模型修复画面瑕疵，不进行放大。适用于原生分辨率播放，但希望改善画质的情况。',
			'anime4k.presetDescriptions.denoise_bilateral_fast' => '使用传统的双边滤波器进行降噪，速度极快，适用于处理轻微噪点。',
			'anime4k.presetDescriptions.upscale_non_cnn' => '使用快速的传统算法进行放大，性能开销极低，效果优于播放器自带算法。',
			'anime4k.presetDescriptions.mode_a_fast_darken' => 'Mode A (Fast) + 线条加深，在快速模式A的基础上增加线条加深效果，使线条更突出，风格化处理。',
			'anime4k.presetDescriptions.mode_a_hq_thin' => 'Mode A (HQ) + 线条细化，在高质量模式A的基础上增加线条细化效果，让画面看起来更精致。',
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
			'anime4k.presetNames.restore_s_only' => '修复 (超快)',
			'anime4k.presetNames.denoise_bilateral_fast' => '双边降噪 (极快)',
			'anime4k.presetNames.upscale_non_cnn' => '非CNN放大 (极快)',
			'anime4k.presetNames.mode_a_fast_darken' => 'Mode A (Fast) + 线条加深',
			'anime4k.presetNames.mode_a_hq_thin' => 'Mode A (HQ) + 线条细化',
			'anime4k.performanceTip' => '💡 提示：根据设备性能选择合适的预设，低端设备建议选择轻量级预设。',
			'anime4k.compatibilityTip' => '⚠️ 部分移动端 GPU（如麒麟 980 / Mali-G76）无法渲染任何自定义着色器。若开启后出现「有声音但画面全黑」，请在此关闭 Anime4K。',
			'anime4k.autoDisabledOnRenderFailure' => '当前设备 GPU 无法渲染 Anime4K 着色器，已自动关闭。',
			'siteMode.title' => '站点模式',
			'siteMode.mainSite' => '主站',
			'siteMode.aiSite' => 'AI站',
			'siteMode.drawerSubtitle' => ({required Object currentSite, required Object nextSite}) => '当前 ${currentSite} · 点击切换到 ${nextSite}',
			'siteMode.dialogTitle' => '切换站点模式',
			'siteMode.dialogDescription' => '切换后会刷新整个应用，并重置之前已加载的列表和页面状态。',
			'siteMode.chooseLinkTargetTitle' => '选择链接目标站点',
			'siteMode.chooseLinkTargetDescription' => '此链接未包含域名，请选择要跳往主站还是 AI 站。',
			'siteMode.chooseLinkTargetHint' => '进入后，该页面及其后续详情请求会沿用你选择的站点。',
			'siteMode.alreadyUsing' => '当前已是该站点模式。',
			'siteMode.openInSite' => ({required Object site}) => '打开到 ${site}',
			'siteMode.confirmUsing' => ({required Object site}) => '确认后，后续请求将统一使用 ${site} 模式。',
			'siteMode.switched' => ({required Object site}) => '已切换到 ${site}，应用已刷新。',
			'savedSearchConfig.title' => '已保存筛选',
			'savedSearchConfig.empty' => '还没有保存的筛选配置',
			'savedSearchConfig.saveTooltip' => '保存当前筛选',
			'savedSearchConfig.namePromptTitle' => '保存筛选配置',
			'savedSearchConfig.nameLabel' => '名称',
			'savedSearchConfig.nameHint' => '请输入名称',
			'savedSearchConfig.saveSuccess' => '已保存筛选配置',
			'savedSearchConfig.deleteSuccess' => '已删除筛选配置',
			'savedSearchConfig.addCurrent' => '保存当前筛选',
			'savedSearchConfig.reorderHint' => '长按拖动可调整顺序',
			'savedSearchConfig.rename' => '重命名',
			'savedSearchConfig.unnamed' => '未命名',
			'savedSearchConfig.noConditions' => '全部内容（无筛选）',
			'savedSearchConfig.tagsCount' => ({required Object count}) => '${count} 个标签',
			'savedSearch.title' => '已保存搜索',
			'savedSearch.empty' => '还没有保存的搜索',
			'savedSearch.saveTooltip' => '保存当前搜索',
			'savedSearch.namePromptTitle' => '保存搜索',
			'savedSearch.nameLabel' => '名称',
			'savedSearch.nameHint' => '请输入名称',
			'savedSearch.saveSuccess' => '已保存搜索',
			'savedSearch.deleteSuccess' => '已删除搜索',
			'savedSearch.addCurrent' => '保存当前搜索',
			'savedSearch.reorderHint' => '长按拖动可调整顺序',
			'savedSearch.rename' => '重命名',
			'savedSearch.noKeyword' => '（无关键词）',
			'savedSearch.filtersCount' => ({required Object count}) => '${count} 个筛选',
			'defaultBlacklistReminder.title' => '检测到网站默认标签黑名单',
			'defaultBlacklistReminder.content' => '你的账号当前仍在使用网站为每个新用户自动设置的默认标签黑名单。是否前往黑名单管理页查看并调整？',
			'defaultBlacklistReminder.goManage' => '去管理',
			'defaultBlacklistReminder.dismiss' => '暂不处理',
			'hideSensitiveReminder.contentFilter' => '内容过滤',
			'hideSensitiveReminder.desc' => '开启后，所有带敏感标签的视频和图片都不会出现在搜索和列表里。这和标签黑名单无关：即使黑名单里没有这些标签，也照样看不到。与 iwara 网站的账号设置同步。',
			'hideSensitiveReminder.blacklistHint' => '只隐藏你自己加进去的标签',
			'hideSensitiveReminder.turnedOff' => '已关闭「隐藏敏感内容」，刷新列表后生效',
			'hideSensitiveReminder.turnedOn' => '已开启「隐藏敏感内容」',
			'hideSensitiveReminder.updateFailed' => ({required Object error}) => '更新「隐藏敏感内容」失败：${error}',
			'hideSensitiveReminder.reminderTitle' => '「隐藏敏感内容」是开着的',
			'hideSensitiveReminder.reminderContent' => '你的 iwara 账号开着「隐藏敏感内容」，它会把所有带敏感标签的视频和图片从搜索和列表里整个藏起来。这和标签黑名单是两回事：就算黑名单里没有这些标签，开着它也照样搜不到、看不到。\n\n只提醒这一次，之后可以在标签黑名单页或个人资料页随时开关。',
			'hideSensitiveReminder.keepOn' => '保持开启',
			'hideSensitiveReminder.goSettings' => '去设置',
			'hideSensitiveReminder.turnOff' => '关闭它',
			'colorVisionAssist.title' => '色觉辅助',
			'colorVisionAssist.description' => '为色觉障碍用户矫正视频画面色彩，可与 Anime4K 同时开启',
			'colorVisionAssist.galleryDescription' => '为色觉障碍用户矫正图库图片色彩（与播放器开关相互独立）',
			'colorVisionAssist.galleryDescriptionSpatial' => '为色觉障碍用户矫正图库图片色彩。仅作用于这块面板里的 2D 大图页——空间幕布上的画面由原生渲染，不套这个滤镜',
			'colorVisionAssist.disable' => '关闭',
			'colorVisionAssist.disableDescription' => '不进行色彩矫正',
			'colorVisionAssist.protanopia' => '红色觉辅助',
			'colorVisionAssist.protanopiaDescription' => '适用于红色觉异常（难以分辨红色）',
			'colorVisionAssist.deuteranopia' => '绿色觉辅助',
			'colorVisionAssist.deuteranopiaDescription' => '适用于绿色觉异常（难以分辨绿色）',
			'colorVisionAssist.tritanopia' => '蓝色觉辅助',
			'colorVisionAssist.tritanopiaDescription' => '适用于蓝色觉异常（难以分辨蓝色与黄色）',
			'colorVisionAssist.appliedToast' => ({required Object filterName}) => '已应用${filterName}，画面即时生效',
			'colorVisionAssist.disabledToast' => '已关闭色觉辅助滤镜',
			'externalPlayer.title' => '用其他应用打开',
			'externalPlayer.description' => '把当前视频交给本机的其它播放器，例如 VR 头显上的 Skybox、Pigasus，手机上的 MX Player、VLC',
			'externalPlayer.openWithOtherApp' => '选择其他应用打开',
			'externalPlayer.openWithOtherAppDescription' => '弹出系统选择器，挑一个播放器接手',
			'externalPlayer.openWithSystemPlayer' => '用系统默认播放器打开',
			'externalPlayer.openWithSystemPlayerDescription' => '交给系统关联的默认视频程序',
			'externalPlayer.copyLink' => '复制视频链接',
			'externalPlayer.copyLinkDescription' => '给只能粘贴链接的播放器用，例如 Skybox、DeoVR',
			'externalPlayer.linkCopied' => '视频链接已复制',
			'externalPlayer.sourceLocal' => '本地文件',
			'externalPlayer.sourceOnline' => '在线直链',
			'externalPlayer.sourceOnlineWithQuality' => ({required Object quality}) => '在线直链 · ${quality}',
			'externalPlayer.onlineLinkExpiryHint' => '在线直链有时效，外部播放器可能播到一半失效；先下载再转交最稳',
			'externalPlayer.vrPlayerHint' => 'VR 播放器没出现在选择器里的话，用「复制视频链接」再到播放器内粘贴打开',
			'externalPlayer.noHandler' => '没有找到能打开视频的应用',
			'externalPlayer.handoffFailed' => ({required Object message}) => '转交失败：${message}',
			'externalPlayer.handoffFailedUnknown' => '转交失败',
			'externalPlayer.sourceUnavailable' => '拿不到当前视频的地址，请稍后重试',
			'externalPlayer.localFileMissing' => '本地文件不存在，可能已被删除',
			'externalPlayer.handedOff' => '已交给外部播放器',
			'externalPlayer.desktopSectionTitle' => '外部播放器',
			'externalPlayer.managePlayers' => '管理外部播放器',
			'externalPlayer.managePlayersDescWindows' => 'HereSphere、DeoVR、Whirligig 这类 PCVR 播放器不是系统默认关联程序，指定它们的 .exe 之后，就能从播放器里把当前视频直接转交过去',
			'externalPlayer.managePlayersDescMac' => '指定 IINA、VLC、mpv 这类播放器的应用程序，之后就能从播放器里把当前视频直接转交过去',
			'externalPlayer.managePlayersDescLinux' => '指定 mpv、VLC、Celluloid 这类播放器的可执行文件，之后就能从播放器里把当前视频直接转交过去',
			'externalPlayer.pickExecutableHintWindows' => '选播放器安装目录里的 .exe 主程序，例如 HereSphere.exe、vlc.exe。桌面快捷方式（.lnk）不行',
			'externalPlayer.pickExecutableHintMac' => '在「应用程序」里选播放器的 .app，例如 IINA.app；里面真正的可执行文件会自动定位',
			'externalPlayer.pickExecutableHintLinux' => '选播放器的可执行文件，例如 /usr/bin/mpv；用 which mpv 就能查到它在哪儿',
			'externalPlayer.emptyStateGuide' => ({required Object examples}) => '配好之后，播放页的「用其他应用打开」里会直接多出对应的条目。常见的有：${examples}',
			'externalPlayer.detectNothingFoundGuide' => '没探测到已安装的播放器。装在自定义目录、或者是免安装的绿色版都探不到，用「添加播放器」手动指定即可',
			'externalPlayer.detectNothingNew' => '没有发现新的播放器，装了的都已经在列表里了',
			'externalPlayer.detectFailed' => '探测失败，可以改用「添加播放器」手动指定',
			'externalPlayer.advancedOptions' => '高级选项',
			'externalPlayer.playerNameHint' => '留空就用文件名',
			'externalPlayer.executablePathRequired' => '请先选择播放器的可执行文件',
			'externalPlayer.playerCount' => ({required Object count}) => '已配置 ${count} 个',
			'externalPlayer.noPlayerConfigured' => '还没有配置任何外部播放器',
			'externalPlayer.autoDetect' => '自动探测',
			'externalPlayer.detecting' => '探测中…',
			'externalPlayer.detectFound' => ({required Object count}) => '探测到 ${count} 个播放器',
			'externalPlayer.detectNothingFound' => '没有探测到新的播放器，可以手动添加',
			'externalPlayer.autoDetectedTag' => '自动探测',
			'externalPlayer.addPlayer' => '添加播放器',
			'externalPlayer.editPlayer' => '编辑播放器',
			'externalPlayer.playerName' => '名称',
			'externalPlayer.executablePath' => '可执行文件',
			'externalPlayer.browse' => '浏览',
			'externalPlayer.argumentTemplate' => '启动参数',
			'externalPlayer.argumentTemplateHint' => '用 {input} 代表视频路径或链接；留空就是把它当唯一参数传给播放器',
			'externalPlayer.nameAndPathRequired' => '名称和可执行文件都不能为空',
			'externalPlayer.testLaunch' => '测试启动',
			'externalPlayer.testLaunched' => '播放器已启动',
			'externalPlayer.testFailed' => '启动失败，请检查可执行文件路径',
			'externalPlayer.executableMissing' => '可执行文件不存在',
			'externalPlayer.openWithNamed' => ({required Object name}) => '用 ${name} 打开',
			'externalPlayer.managePlayersEntry' => '管理外部播放器…',
			'watchLater.title' => '稍后再看',
			'watchLater.addToWatchLater' => '稍后再看',
			'watchLater.removeFromWatchLater' => '移出稍后再看',
			'watchLater.addedToWatchLater' => '已添加至稍后再看',
			'watchLater.alreadyInWatchLater' => '已经在稍后再看里了',
			'watchLater.removedFromWatchLater' => '已移出稍后再看',
			'watchLater.removedCount' => ({required Object count}) => '已移出 ${count} 条',
			'watchLater.viewWatchLaterList' => '查看列表',
			'watchLater.addFailed' => '加入稍后再看失败',
			'watchLater.invalidItem' => '已失效',
			'watchLater.clearWatched' => '清除已看完',
			'watchLater.watchedCleared' => ({required Object count}) => '已清除 ${count} 条看完的内容',
			'watchLater.noWatchedToClear' => '没有已看完的内容',
			'watchLater.emptyVideo' => '还没有加入稍后再看的视频',
			'watchLater.emptyGallery' => '还没有加入稍后再看的图库',
			'watchLater.filterAll' => '全部',
			'watchLater.filterUnwatched' => '未看完',
			'watchLater.sortRecentlyAdded' => '最近添加',
			'watchLater.sortEarliestAdded' => '最早添加',
			'watchLater.watched' => '已看完',
			'watchLater.playlistLoadFailed' => '播放列表加载失败',
			'watchLater.noPlaylists' => '还没有播放列表',
			'watchLater.undo' => '撤销',
			'watchLater.clearWatchedConfirm' => '要清除这个分类下所有已看完的内容吗？此操作不可撤销。',
			'watchLater.emptyUnwatchedVideo' => '没有未看完的视频',
			'watchLater.emptyUnwatchedGallery' => '没有未看完的图库',
			'watchLater.queueLoadFailed' => '加载失败，点击重试',
			'mediaMenu.like' => '点赞',
			'mediaMenu.unlike' => '取消点赞',
			'mediaMenu.viewAuthor' => '查看作者主页',
			'mediaMenu.inFolders' => ({required Object count}) => '${count} 个收藏夹',
			'mediaMenu.inPlaylists' => ({required Object count}) => '${count} 个播放列表',
			'mediaMenu.downloaded' => '已下载',
			'mediaPreview.preview' => '预览',
			'mediaPreview.openDetail' => '打开',
			'mediaPreview.moreActions' => '更多操作',
			'mediaPreview.previousImage' => '上一张',
			'mediaPreview.nextImage' => '下一张',
			'playbackQueue.galleryImageCount' => ({required Object count}) => '${count} 张',
			'playbackQueue.upNext' => '接着看',
			'playbackQueue.sourceTab' => '来源',
			'playbackQueue.emptyQueue' => '这个池里没有可播的视频',
			'playbackQueue.emptyGalleryQueue' => '这个池里没有可看的图库',
			'playbackQueue.nowPlaying' => '正在播放',
			'playbackQueue.myPlaylists' => '我的播放列表',
			'playbackQueue.authorPlaylists' => '作者的播放列表',
			'playbackQueue.openQueue' => '接着看',
			'playbackQueue.continueInQueue' => '在当前视频池内续播',
			'playbackQueue.continueInQueueSubtitle' => '一条播完自动播池里的下一条；开启后「播放结束重播」不再生效',
			'playbackQueue.repeatDisabledByQueue' => '已开启「池内续播」，重播不再生效',
			'playbackQueue.playNext' => '下一个',
			'playbackQueue.queueEnded' => '已经是这个池里的最后一条了',
			'playbackQueue.playNextHint' => '点击播放下一条，长按打开「接着看」',
			'playbackQueue.authorVideos' => '作者的视频',
			'playbackQueue.authorGalleries' => '作者的图库',
			'playbackQueue.favoriteFolders' => '收藏夹',
			'playbackQueue.localFiles' => '本机文件',
			'playbackQueue.currentFolder' => '当前文件所在文件夹',
			'playbackQueue.playThisFolder' => '查看本目录下的视频池',
			'playbackQueue.browseThisFolder' => '查看本目录下的图库池',
			'playbackQueue.downloads' => '已下载',
			'playbackQueue.otherPlaylists' => '他人的播放列表',
			'playbackQueue.nothingHere' => '暂无内容',
			'vrFormat.playInSpace' => '在空间播放器中播放',
			'vrFormat.handingOff' => '正在交给空间…',
			'vrFormat.title' => '播放模式',
			'vrFormat.spatialSectionTitle' => '空间播放',
			'vrFormat.spatialSectionDesc' => '头显上的视频不画在这块面板里，而是交给空间播放器呈现在幕布上。',
			'vrFormat.spatialPanelEntry' => '空间控制面板',
			'vrFormat.spatialPanelEntryDesc' => '幕布的远近、大小、曲率、背景环境，以及倍速、循环、面板自动隐藏，都在空间控制面板里调。',
			'vrFormat.spatialGuideEntry' => '头显操作指引',
			'vrFormat.spatialGuideEntryDesc' => '手柄按键、抓取挪动幕布、摇杆快进与翻页',
			'vrFormat.spatialFlatOmitted' => '触屏手势、画质增强与音视频参数只对 2D 播放器生效；空间播放器用的是另一套引擎，因此不在这里列出。',
			'vrFormat.spatialGallerySectionTitle' => '空间画廊',
			'vrFormat.spatialGalleryPanelDesc' => '幻灯片间隔、短片单条循环、幕布曲率都在空间控制面板里调。',
			'vrFormat.autoEnterGallery' => '点开图库图片自动进入空间画廊',
			'vrFormat.autoEnterGalleryDesc' => '在 Quest 上，点一张图就把整本图库放到空间里的幕布上浏览：缩略图胶片、幻灯片、摇杆翻页，而不是在这块面板里开大图页。',
			'vrFormat.panelSettings' => '面板与背景',
			'vrFormat.panelSettingsDesc' => '这块应用面板放多远，背后透出多少真实房间',
			'vrFormat.panelDistance' => '面板距离',
			'vrFormat.panelDistanceValue' => ({required Object meters}) => '${meters} 米',
			'vrFormat.panelResetPlacement' => '重置位置',
			'vrFormat.panelResetBackground' => '恢复默认',
			'vrFormat.panelBackground' => '背景不透明度',
			'vrFormat.panelBackgroundHint' => '0%：纯黑环境，只剩画面 · 100%：环境光下的真实房间',
			'vrFormat.panelUnavailable' => '面板此刻不在场，稍后再试',
			'vrFormat.desc' => '选择这个视频的画面按什么几何来放。网站不提供这个信息，自动识别只给一个默认档，最终以你的选择为准。',
			'vrFormat.sectionFlat' => '平面',
			'vrFormat.sectionStereo' => '平面立体',
			'vrFormat.sectionPanorama' => 'VR 全景',
			'vrFormat.flat' => '普通视频',
			'vrFormat.flatDesc' => '不做任何处理，按原样播放',
			'vrFormat.flatSideBySide' => '左右 3D',
			'vrFormat.flatSideBySideDesc' => '一帧里左右各一只眼，只显示左眼并还原比例',
			'vrFormat.flatTopBottom' => '上下 3D',
			'vrFormat.flatTopBottomDesc' => '一帧里上下各一只眼，只显示上半幅并还原比例',
			'vrFormat.vr180SideBySide' => 'VR180 左右',
			'vrFormat.vr180SideBySideDesc' => '半球全景 + 左右双眼，最常见的 VR 片源',
			'vrFormat.vr180Mono' => 'VR180 单目',
			'vrFormat.vr180MonoDesc' => '半球全景，整帧只有一只眼',
			'vrFormat.vr360Mono' => 'VR360 单目',
			'vrFormat.vr360MonoDesc' => '环绕一圈的全景，整帧只有一只眼',
			'vrFormat.vr360TopBottom' => 'VR360 上下',
			'vrFormat.vr360TopBottomDesc' => '环绕一圈的全景 + 上下双眼',
			'vrFormat.resetView' => '重置视角',
			'vrFormat.resetViewDesc' => '把环视方向和视野角复位到正前方',
			'vrFormat.resetToAuto' => '恢复自动识别',
			'vrFormat.resetToAutoDesc' => '忘掉这个视频的手动选择，交回给自动判断',
			'vrFormat.manualBadge' => '已手动指定',
			'vrFormat.panoramaHint' => '拖动画面即可环视，捏合改变视野',
			'vrFormat.gyroControl' => '重力感应控制视角',
			'vrFormat.gyroControlDesc' => 'VR 全景播放时转动手机即可环视，拖动画面仍可微调',
			'vrFormat.gyroPromptTitle' => '开启重力感应？',
			'vrFormat.gyroPromptBody' => '是否开启重力感应，获得更好的 VR 模拟体验？此功能可以在设置中关闭。',
			'vrFormat.gyroPromptEnable' => '开启',
			'vrFormat.gyroPromptDecline' => '不用了',
			'vrFormat.panoramaGestureNotice' => '环视时画面区的拖动用于转头，快进请用进度条',
			'vrFormat.shaderUnsupported' => '本机不支持实时环视，已退回单眼显示',
			'vrFormat.handoffTooltip' => '换个方式播放',
			'vrFormat.suggestedBadge' => '建议',
			'vrFormat.suggestedEntryDesc' => ({required Object format}) => '可能是 ${format}，点这里切过去',
			'vrFormat.suggestionTitle' => ({required Object format}) => '这可能是 VR 视频（${format}）',
			'vrFormat.suggestionTitleShort' => '这可能是 VR 视频',
			'vrFormat.suggestionAction' => '以 VR 播放',
			'vrFormat.suggestionDismiss' => '不再提示',
			'localMedia.browse.pinnedSection' => '常用目录',
			'localMedia.browse.sourcesSection' => '文件夹',
			'localMedia.browse.pin' => '设为常用',
			'localMedia.browse.unpin' => '取消常用',
			'localMedia.browse.pinned' => '已设为常用目录',
			'localMedia.browse.unpinned' => '已取消常用',
			'localMedia.browse.folderCount' => ({required Object count}) => '${count} 个文件夹',
			'localMedia.browse.videoCount' => ({required Object count}) => '${count} 个视频',
			'localMedia.browse.imageCount' => ({required Object count}) => '${count} 张图片',
			'localMedia.browse.emptyFolder' => '这个文件夹是空的',
			'localMedia.browse.videosSection' => '视频',
			'localMedia.browse.imagesSection' => '图片',
			'localMedia.browse.galleriesSection' => '图库',
			'localMedia.browse.filterAll' => '全部',
			'localMedia.browse.searchInFolder' => '在这个文件夹里搜索',
			'localMedia.browse.searchHint' => '按名称搜索',
			'localMedia.browse.clearSearch' => '清除搜索',
			'localMedia.browse.searchNoResult' => ({required Object query}) => '没有匹配「${query}」的内容',
			'localMedia.browse.viewAllFolders' => ({required Object count}) => '查看全部 ${count} 个文件夹',
			'localMedia.browse.viewAllVideos' => ({required Object count}) => '查看全部 ${count} 个视频',
			'localMedia.browse.viewAllImages' => ({required Object count}) => '查看全部 ${count} 张图片',
			'localMedia.browse.viewAllGalleries' => ({required Object count}) => '查看全部 ${count} 个图库',
			'localMedia.browse.location' => '位置',
			'localMedia.browse.sourceMissing' => '这个来源已经不在了',
			'localMedia.browse.notScannedYet' => '还没扫描过这个文件夹',
			'localMedia.browse.scanning' => '正在读取这个文件夹…',
			'localMedia.browse.deleteFileTitle' => '删除这个文件？',
			'localMedia.browse.deleteFileBody' => ({required Object name}) => '「${name}」会从这台设备上真的被删掉，不能撤销。',
			'localMedia.browse.hideFolder' => '隐藏此文件夹',
			'localMedia.browse.unhideFolder' => '取消隐藏',
			'localMedia.browse.showHiddenFolders' => '显示隐藏的文件夹',
			'localMedia.browse.includeDotFolders' => '扫描 . 开头的文件夹',
			'localMedia.browse.dotFoldersIncluded' => '开始扫描 . 开头的文件夹',
			'localMedia.browse.dotFoldersExcluded' => '不再扫描 . 开头的文件夹',
			'localMedia.browse.showDotFolders' => '显示 . 开头的文件夹',
			'localMedia.browse.dotFoldersSkipped' => ({required Object count}) => '这里还有 ${count} 个以 . 开头的文件夹没有扫描',
			'localMedia.browse.scanDotFoldersAction' => '为此来源开启',
			'localMedia.browse.otherAppsPrivateNotice' => 'Android 11 起，系统不允许任何应用读取其他应用在 Android/data、Android/obb 里的文件，本应用也无法绕过。请在原应用里把视频下载或导出到 Download 等公共目录，再把那个文件夹添加进来。边看边缓存的数据通常是分片，即使读到也无法播放。',
			'localMedia.browse.folderHidden' => '已隐藏，扫描也会跳过它',
			'localMedia.browse.folderUnhidden' => '已取消隐藏',
			'localMedia.browse.hiddenFolderBadge' => '已隐藏',
			'localMedia.browse.deleteFolder' => '删除文件夹',
			'localMedia.browse.deleteFolderTitle' => '删除这个文件夹？',
			'localMedia.browse.deleteFolderBody' => ({required Object name}) => '「${name}」连同里面的所有内容都会从这台设备上真的被删掉，不能撤销。',
			'localMedia.browse.deleteFolderIncludesOthers' => '里面的其它文件也会一并删掉',
			'localMedia.browse.folderDeleted' => '已删除文件夹',
			'localMedia.browse.deleteFolderFailed' => '删除失败，可能没有权限，或里面的文件正被占用',
			'localMedia.browse.deleteGalleryTitle' => '删除这个图库？',
			'localMedia.browse.deleteGalleryBody' => ({required Object name}) => '「${name}」的下载记录和本地图片文件都会被删除，不能撤销。',
			'localMedia.browse.galleryResourceMissing' => '本地资源已不存在，已清理该记录',
			'localMedia.browse.viewDownloadDetail' => '查看下载详情',
			'localMedia.browse.viewOnlineGallery' => '在网页中查看',
			'localMedia.browse.pickFolderTitle' => '选择文件夹',
			'localMedia.browse.useThisFolder' => '使用这个文件夹',
			'localMedia.browse.noSubfolders' => '这里没有子文件夹',
			'localMedia.browse.storageRoot' => '设备存储',
			'localMedia.browse.homeFolder' => '个人文件夹',
			'localMedia.browse.filesystemRoot' => '根目录',
			'localMedia.browse.folderUnreadable' => '这个文件夹读不动',
			'localMedia.browse.setCover' => '设置封面',
			'localMedia.browse.setAsFolderCover' => '设为文件夹封面',
			'localMedia.browse.folderCoverSet' => '已设为文件夹封面',
			'localMedia.browse.setFolderCoverPick' => '设为封面…',
			'localMedia.browse.restoreAutoCover' => '恢复自动封面',
			'localMedia.browse.autoCoverRestored' => '已恢复自动封面',
			'localMedia.browse.rescanFolder' => '重新扫描此目录',
			'localMedia.browse.coverPickerTitle' => '挑一帧做封面',
			'localMedia.browse.folderCoverPickerTitle' => '选择封面',
			'localMedia.browse.coverPickerEmpty' => '这个目录里还没有可用的图片。视频的缩略图可能还在后台生成，稍后再来看看。',
			'localMedia.browse.coverSaved' => '封面已更新',
			'localMedia.browse.coverSaveFailed' => '封面保存失败',
			'localMedia.browse.coverUnavailable' => '这个文件读不出画面',
			'localMedia.browse.deleted' => '已删除',
			'localMedia.browse.deleteFailed' => '删除失败，文件可能正被占用或没有权限',
			'localMedia.browse.openFolder' => '打开',
			'localMedia.browse.favorite' => '精选',
			'localMedia.browse.unfavorite' => '取消精选',
			'localMedia.browse.favorited' => '已加入精选',
			'localMedia.browse.unfavorited' => '已取消精选',
			'localMedia.browse.sortBy' => '排序方式',
			'localMedia.browse.sortAscending' => '升序',
			'localMedia.browse.sortDescending' => '降序',
			'localMedia.browse.sortFieldName' => '文件名',
			'localMedia.browse.sortFieldModified' => '修改日期',
			'localMedia.browse.sortFieldDuration' => '时长',
			'localMedia.browse.sortFieldSize' => '文件大小',
			'localMedia.browse.sortFieldResolution' => '分辨率',
			'localMedia.browse.sortFieldFileType' => '文件类型',
			'localMedia.browse.sortFieldFps' => '帧率',
			'localMedia.browse.sortFieldFavorited' => '精选时间',
			'localMedia.browse.emptyAllVideos' => '还没有扫描到视频。到「文件目录」里添加一个文件夹试试。',
			'localMedia.browse.emptyAllImages' => '还没有扫描到图片。到「文件目录」里添加一个文件夹试试。',
			'localMedia.browse.emptyFavorites' => '还没有精选。在视频的「⋮」菜单里可以把它加进来。',
			'localMedia.browse.emptyPinned' => '还没有常用目录。在「文件目录」里长按一个文件夹，选「设为常用」。',
			'localMedia.browse.emptyDownloadedVideos' => '还没有下载完成的视频。',
			'localMedia.browse.emptyDownloadedGalleries' => '还没有下载完成的图库。',
			'localMedia.browse.folderInfo' => '文件夹信息',
			'localMedia.browse.folderInfoName' => '名称',
			'localMedia.browse.folderInfoPath' => '路径',
			'localMedia.browse.folderInfoSource' => '所属来源',
			'localMedia.browse.folderInfoContents' => '内容',
			'localMedia.browse.folderInfoSize' => '占用空间',
			'localMedia.browse.folderInfoScannedAt' => '最近扫描',
			'localMedia.browse.folderInfoNeverScanned' => '还没扫描过',
			'localMedia.browse.folderInfoNoPath' => '这个来源没有可打开的目录',
			'localMedia.browse.copyPath' => '复制路径',
			'localMedia.browse.pathCopied' => '路径已复制',
			'localMedia.tabFolders' => '文件目录',
			'localMedia.tabFavoriteVideos' => '精选视频',
			'localMedia.tabAllVideos' => '所有视频',
			'localMedia.tabAllImages' => '所有图片',
			'localMedia.tabDownloadedVideos' => '下载完成视频',
			'localMedia.tabDownloadedGalleries' => '下载完成图库',
			'localMedia.title' => '本机文件',
			'localMedia.sourceOnline' => 'Iwara 线上',
			'localMedia.manageSources' => '管理来源',
			'localMedia.moveToCategory' => '移到分类',
			'localMedia.manageCategories' => '管理分类',
			'localMedia.suggestedFolders' => '检测到含视频的文件夹',
			'localMedia.sortRecentlyAdded' => '最近添加',
			'localMedia.sortRecentlyPlayed' => '最近播放',
			'localMedia.sortName' => '名称',
			'localMedia.sortDuration' => '时长',
			'localMedia.sortSize' => '大小',
			'localMedia.sortFolder' => '文件夹',
			'localMedia.sortRecentlyModified' => '最近修改',
			'localMedia.sortCount' => '数量',
			'localMedia.folderCardItemCount' => ({required Object count}) => '${count} 张',
			'localMedia.downloadsSource' => '已下载',
			'localMedia.builtInSourceHint' => '「已下载」由下载模块自动维护',
			'localMedia.filterByCategory' => '按分类筛选',
			'localMedia.longPressToCategorize' => '长按可移到分类',
			'localMedia.uncategorized' => '未分类',
			'localMedia.setCategoryFailed' => '设置分类失败',
			'localMedia.categoryUpdated' => '已更新分类',
			'localMedia.addFolder' => '添加文件夹',
			'localMedia.addDeviceVideos' => '扫描设备视频',
			'localMedia.mediaStoreSourceName' => '设备视频',
			'localMedia.scanQueued' => '排队等待扫描',
			'localMedia.itemInfo' => '文件信息',
			'localMedia.revealInFolder' => '在文件夹中显示',
			'localMedia.rescanAll' => '全部重新扫描',
			'localMedia.rescanAllStarted' => ({required Object count}) => '开始重新扫描 ${count} 个来源',
			'localMedia.searchLibrary' => '搜索',
			'localMedia.searchIncludeSubfolders' => '含子文件夹',
			'localMedia.searchThisFolderOnly' => '仅此文件夹',
			'localMedia.searchResultCount' => ({required Object count}) => '找到 ${count} 项',
			'localMedia.savedServers' => '已保存的 NAS',
			'localMedia.newServer' => '连接新的 NAS',
			'localMedia.itemInfoLabels.size' => '大小',
			'localMedia.itemInfoLabels.resolution' => '分辨率',
			'localMedia.itemInfoLabels.duration' => '时长',
			'localMedia.itemInfoLabels.modified' => '修改时间',
			'localMedia.itemInfoLabels.lastPlayed' => '上次播放',
			'localMedia.itemInfoLabels.neverPlayed' => '还没看过',
			'localMedia.itemInfoLabels.completed' => '已看完',
			'localMedia.addSource' => '添加来源',
			'localMedia.addSourceKinds' => '文件夹 · NAS',
			'localMedia.openSettings' => '去设置开启',
			'localMedia.removeSourceLoses' => ({required Object items}) => '下面这些会一起清掉，重新添加也找不回来：${items}',
			'localMedia.loseProgress' => ({required Object count}) => '${count} 条观看进度',
			'localMedia.loseFavorites' => ({required Object count}) => '${count} 个精选',
			'localMedia.losePinned' => ({required Object count}) => '${count} 个常用目录',
			'localMedia.loseHidden' => ({required Object count}) => '${count} 个隐藏设置',
			'localMedia.loseCovers' => ({required Object count}) => '${count} 张手选封面',
			'localMedia.renameSource' => '重命名',
			'localMedia.renameSourceTitle' => '重命名来源',
			'localMedia.renameSourceLabel' => '名称',
			'localMedia.renamed' => '已重命名',
			'localMedia.nasAggregateHint' => 'NAS 上的内容只收录打开过的文件夹。没打开过的文件夹，里面的视频和图片不会出现在这里。',
			'localMedia.rescanDone' => ({required Object name}) => '「${name}」已更新',
			'localMedia.unknownSourceHint' => '这个来源需要更新版本的应用才能使用',
			'localMedia.missing.title' => '找不到这个文件',
			'localMedia.missing.rescanFolder' => '重新扫描文件夹',
			'localMedia.missing.relistNas' => '重新列这个文件夹',
			'localMedia.missing.removeFromList' => '从列表移除',
			'localMedia.missing.removed' => '已从列表移除，磁盘上的文件没有改动',
			'localMedia.missing.found' => '找到了',
			'localMedia.missing.nasGone' => ({required Object name}) => 'NAS 上已经找不到「${name}」：可能被删除、移动或改了名。重新列一遍这个文件夹，就能看到它现在的样子。',
			'localMedia.webdav.addNas' => '连接 NAS（WebDAV）',
			'localMedia.webdav.connectTitle' => '连接 NAS',
			'localMedia.webdav.editTitle' => '重新登录 NAS',
			'localMedia.webdav.hint' => '在 NAS 管理页开启 WebDAV 服务后，填入它的地址和账号。',
			'localMedia.webdav.address' => '地址',
			'localMedia.webdav.addressHint' => '例如 192.168.1.10:5005',
			'localMedia.webdav.username' => '用户名',
			'localMedia.webdav.password' => '密码',
			'localMedia.webdav.displayName' => '名称（可选）',
			'localMedia.webdav.connect' => '连接',
			'localMedia.webdav.invalidAddress' => '地址格式不对',
			'localMedia.webdav.errorAuth' => '用户名或密码不对',
			_ => null,
		} ?? switch (path) {
			'localMedia.webdav.errorUnreachable' => '连不上服务器：检查地址和端口，以及设备和 NAS 是否在同一网络',
			'localMedia.webdav.errorNotWebdav' => '这个地址不是 WebDAV 服务',
			'localMedia.webdav.errorGeneric' => ({required Object code}) => '连接失败（${code}）',
			'localMedia.webdav.errorCredUnreadable' => '读取已保存的密码失败，请稍后重试',
			'localMedia.webdav.certTitle' => '信任这个服务器？',
			'localMedia.webdav.certBody' => '服务器的证书不受系统信任（NAS 自签证书常见这种情况）。请确认下面的指纹与 NAS 管理页显示的一致：',
			'localMedia.webdav.certChangedBody' => '这个服务器的证书和上次信任的不一样。如果你没有更换过 NAS 的证书，可能有人在冒充它，请不要继续。',
			'localMedia.webdav.trust' => '信任',
			'localMedia.webdav.pickRootTitle' => '选择要添加的文件夹',
			'localMedia.webdav.serverRoot' => '根目录',
			'localMedia.webdav.alreadyAdded' => '这个 NAS 文件夹已经添加过了',
			'localMedia.webdav.relogin' => '重新登录',
			'localMedia.webdav.stateAuthFailed' => '需要重新登录',
			'localMedia.webdav.stateCertUntrusted' => '服务器证书已变化',
			'localMedia.webdav.stateUnreachable' => '连不上 NAS',
			'localMedia.webdav.stateCredUnreadable' => '读取密码失败',
			'localMedia.webdav.connected' => '已连接',
			'localMedia.webdav.errorForbidden' => '这个账号没有 WebDAV 访问权限：请在 NAS 的 WebDAV 设置里给它开权限',
			'localMedia.webdav.errorTls' => '安全连接失败：检查地址开头的 http:// 或 https:// 与 NAS 设置是否一致',
			'localMedia.webdav.errorTryHttps' => '如果 NAS 只开了 HTTPS，请在地址前加上 https://',
			'localMedia.webdav.previousStep' => '上一步',
			'localMedia.webdav.bannerUnreachable' => '连不上 NAS，下面是上次看到的内容',
			'localMedia.webdav.bannerAuthFailed' => '登录已失效，重新登录后才能看到最新内容',
			'localMedia.webdav.bannerCertUntrusted' => 'NAS 的证书变了，确认之后才能继续',
			'localMedia.webdav.bannerCredUnreadable' => '读取保存的密码失败，重新登录一次即可',
			'localMedia.mediaStoreUnavailable' => '设备媒体索引仅在 Android 上可用',
			'localMedia.mediaStorePermissionDenied' => '未授予视频访问权限',
			'localMedia.mediaStorePermissionNeeded' => '需要授权才能读取设备视频',
			'localMedia.mediaStoreGrantAction' => '授权',
			'localMedia.rescan' => '重新扫描',
			'localMedia.scanning' => ({required Object count}) => '扫描中… 已发现 ${count} 个',
			'localMedia.scanFailed' => ({required Object reason}) => '扫描失败：${reason}',
			'localMedia.scanTruncated' => ({required Object count}) => '这个文件夹太大了，只收了前 ${count} 个文件。',
			'localMedia.sourceOverlaps' => ({required Object name}) => '已被文件夹「${name}」覆盖',
			'localMedia.addedAsPinnedFolder' => ({required Object name, required Object source}) => '「${name}」在「${source}」里面，已加到常用目录',
			'localMedia.alreadyPinnedFolder' => ({required Object name}) => '「${name}」已经在常用目录里了',
			'localMedia.sourceAlreadyAdded' => ({required Object name}) => '已经添加过「${name}」',
			'localMedia.sourceContainsExisting' => ({required Object name}) => '里面已经有添加过的文件夹「${name}」，暂时不能再添加它的上层文件夹',
			'localMedia.addSourceFailed' => '添加文件夹失败',
			'localMedia.fileMissing' => '这个文件已经不在磁盘上了',
			'localMedia.permissionDenied' => '未授予文件访问权限，添加文件夹前需要先开启',
			'localMedia.noVideosFound' => '这个文件夹里没有视频',
			'localMedia.emptyTitle' => '添加文件夹或连接 NAS，看你已有的视频',
			'localMedia.emptyPrivacyNote' => '只在本机读取，不上传任何东西。',
			'localMedia.removeSourceTitle' => ({required Object name}) => '移除「${name}」？',
			'localMedia.removeSourceBody' => '文件本身一个不动，只是把它从本地库里移出去。',
			'localMedia.remove' => '移除',
			'localMedia.removeFolder' => '移除来源',
			'localMedia.removeFolderSelectTitle' => '选择要移除的来源',
			'localMedia.longPressToRemove' => '长按可移除这个文件夹',
			'localMedia.clearProgress' => '清除本机观看记录',
			'localMedia.clearProgressCount' => ({required Object count}) => '共 ${count} 条',
			'localMedia.clearProgressEmpty' => '还没有任何本机观看记录',
			'localMedia.clearProgressTitle' => '清除本机观看记录？',
			'localMedia.clearProgressBody' => '只删观看进度和「已看完」标记，磁盘上的文件和已添加的文件夹一个不动。',
			'localMedia.clearProgressDone' => ({required Object count}) => '已清除 ${count} 条本机观看记录',
			'localMedia.clearAction' => '清除',
			'localMedia.iosManualRescanNotice' => 'iOS 不会自动发现新文件，添加或删除文件后需要手动重新扫描。',
			'historyPage.removeFromHistory' => '从历史中删除',
			'historyPage.removed' => '已从历史中删除',
			'historyPage.watchedTo' => ({required Object time}) => '看到 ${time}',
			'historyPage.finished' => '已看完',
			'historyPage.clearTabTitle' => ({required Object tab}) => '清空「${tab}」',
			'historyPage.clearTabConfirm' => ({required Object tab}) => '将删除「${tab}」中的全部历史记录，以及对应视频的观看进度。此操作无法撤销。',
			'historyPage.rangeByLastViewed' => '按最后浏览时间筛选',
			'ai.title' => 'AI',
			'ai.providers' => '供应商',
			'ai.providersHint' => '添加一个或多个 AI 供应商，再为每项功能指定用哪一个。',
			'ai.addProvider' => '添加供应商',
			'ai.noProviders' => '还没有供应商。添加一个之后，翻译、搜索和小尾巴才能用上 AI。',
			'ai.pickPreset' => '选择供应商',
			'ai.providerNameLabel' => '名称',
			'ai.apiKey' => 'API 密钥',
			'ai.baseUrl' => '端点地址',
			'ai.model' => '模型',
			'ai.modelPick' => '选择模型',
			'ai.modelEmpty' => '没拉到模型列表，直接填模型名也可以',
			'ai.advanced' => '高级',
			'ai.reasoning' => '推理模型',
			'ai.streaming' => '流式输出',
			'ai.structuredOutput' => '结构化输出',
			'ai.structuredOutputHint' => 'AI 搜索要用它。不少中转端点并不支持，搜索老是失败就关掉。',
			'ai.temperature' => '温度',
			'ai.maxTokens' => '输出上限（token）',
			'ai.maxTokensAuto' => '自动（模型上限）',
			'ai.test' => '测试',
			'ai.testOk' => '连接正常',
			'ai.deleteProvider' => '删除供应商',
			'ai.usedBy' => '正在用于',
			'ai.taskBindings' => '功能分配',
			'ai.taskBindingsHint' => '每项功能可以指定不同的供应商。',
			'ai.taskTranslate' => '翻译',
			'ai.taskSearch' => 'AI 搜索',
			'ai.taskSignature' => '小尾巴',
			'ai.taskAuto' => '自动',
			'ai.usage' => '用量',
			'ai.usageCalls' => '调用',
			'ai.usageTokens' => 'token',
			'ai.usageFailures' => '失败',
			'ai.usageReset' => '清空统计',
			'ai.usageEmpty' => '还没有调用记录',
			'ai.openSettings' => '前往 AI 设置',
			'ai.notConfigured' => '未配置',
			'ai.searchTitle' => 'AI 搜索',
			'ai.searchHint' => '用一句话描述你想找什么，AI 会替你填好搜索词和筛选条件。',
			'ai.searchPlaceholder' => '例如：播放量过万的最新 MMD',
			'ai.searchApply' => '用这些条件搜索',
			'ai.searchEmpty' => '没能从这句话里解析出搜索条件，换个说法试试',
			'ai.searchFilters' => '筛选条件',
			'ai.searchSwitchSegment' => ({required Object segment}) => '切换到「${segment}」',
			'ai.searchGenerating' => '正在理解…',
			'ai.searchRetrying' => '上一次失败了，正在重试…',
			'ai.searchRetryReason' => ({required Object reason}) => '失败原因：${reason}',
			'ai.searchStageWaiting' => '已发出请求，等待回应…',
			'ai.searchStageThinkingNext' => '正在继续思考…',
			'ai.searchStageReasoning' => '正在推理…',
			'ai.searchStageTool' => '正在试搜…',
			'ai.searchStageDrafting' => ({required Object chars}) => '正在写答案 · 已 ${chars} 字',
			'ai.searchStageParsing' => '正在整理结果…',
			'ai.searchThinking' => '思考过程',
			'ai.searchKeywordNeedsQuotes' => '这个关键词没加引号，iwara 会把它拆碎了松散匹配——按这个排序，第一页多半与它无关。给它加上英文双引号，或者改成按相关度排序。',
			'ai.searchToolProbing' => ({required Object query}) => '试搜 ${query}',
			'ai.searchToolFound' => ({required Object count, required Object titles}) => '约 ${count} 条 · ${titles}',
			'ai.searchToolFailed' => ({required Object reason}) => '试搜失败：${reason}',
			'ai.searchToolFilterCount' => ({required Object count}) => '${count} 个筛选',
			'ai.searchToolExpanded' => ({required Object tags}) => '按 ${tags} 补搜',
			'ai.searchToolLookupTags' => ({required Object terms}) => '查标签 ${terms}',
			'ai.searchToolTagMissing' => '词库里没有',
			'ai.searchToolFindUser' => ({required Object name}) => '查作者 ${name}',
			'ai.searchToolUsersFound' => ({required Object count, required Object users}) => '${count} 位 · ${users}',
			'ai.searchPlanTitle' => '搜索方案',
			'ai.searchPlanEstimate' => ({required Object count}) => '约 ${count} 条',
			'ai.searchToolCount' => ({required Object count}) => '查了 ${count} 次',
			'ai.searchWillExpandTags' => '会自动按标签补搜',
			'ai.searchTraceReasoning' => '推理',
			'ai.searchFiltersDropped' => ({required Object count}) => '已移除 ${count} 条本板块没有的筛选。',
			'ai.revealKey' => '显示',
			'ai.hideKey' => '隐藏',
			'ai.connection' => '连接',
			'ai.providerEnabled' => '启用',
			'ai.providerEnabledHint' => '关掉之后配置还在，只是不再用这一家。',
			'ai.providerModelCount' => ({required Object count}) => '${count} 个模型',
			'ai.noModels' => '没有模型',
			'ai.noModelsHint' => '还没有模型。从服务端拉一张列表，或者直接填模型名。',
			'ai.missingApiKey' => '缺少密钥',
			'ai.providerGone' => '这家供应商已经不在了。',
			'ai.deleteProviderConfirm' => '删除这家供应商？它下面的模型和功能分配会一起没有。',
			'ai.getApiKey' => '去拿一个密钥',
			'ai.providerDocs' => '文档',
			'ai.models' => '模型',
			'ai.fetchModels' => '从服务端拉取',
			'ai.fetchModelsHint' => '从这个端点真有的模型里挑，不用猜名字。',
			'ai.addModel' => '手填模型名',
			'ai.deleteModel' => '移除模型',
			'ai.modelUnknown' => '目录里没有这条，能力未知',
			'ai.serverDefaultModel' => '服务端默认模型',
			'ai.resetToDefault' => '重置为默认',
			'ai.contextWindow' => ({required Object tokens}) => '上下文 ${tokens}',
			'ai.capFunctionCall' => '函数调用',
			'ai.capReasoning' => '推理',
			'ai.capStructuredOutput' => 'JSON 输出',
			'ai.capVision' => '看图',
			'ai.capFileInput' => '读文件',
			'ai.triOn' => '开',
			'ai.triOff' => '关',
			'ai.triAutoOn' => '自动（开）',
			'ai.triAutoOff' => '自动（关）',
			'ai.triAutoUnknown' => '自动（未知）',
			'ai.endpointPreview' => ({required Object url}) => '实际会请求 ${url}',
			'ai.endpointTrailingSlash' => '结尾这个斜杠会让路径里多出一个 //。',
			'ai.endpointMissingVersion' => '没有版本段——多数 OpenAI 兼容端点要带 /v1。',
			'ai.modelOverrideHint' => '下面每一项都可以不填。不动它就跟着模型自己的能力和内置目录走。',
			'ai.followCatalog' => ({required Object value}) => '跟随目录：${value}',
			'ai.userOverride' => '你改过了',
			'ai.sendTemperature' => '下发 temperature',
			'ai.sendTemperatureHint' => '有的端点收到这个参数会直接拒绝请求。',
			'ai.maxTokensFromCatalog' => ({required Object tokens}) => '目录里写的是 ${tokens}',
			'ai.contextWindowLabel' => '上下文长度',
			'ai.contextWindowUnknown' => '目录里没记，按模型文档填',
			'ai.maxTokensHint' => '留空＝跟随目录。填 0 ＝ 根本不发这个参数，由服务端用该模型自己的上限。',
			'ai.catalogVersion' => ({required Object version}) => '供应商目录 ${version}',
			'ai.catalogMissing' => '供应商目录还没就绪。',
			'ai.searchModel' => '搜索模型',
			'ai.searchProvider' => '搜索供应商',
			'ai.customProvider' => '自定义（OpenAI 兼容端点）',
			'ai.customProviderHint' => '列表里没有的中转或自建网关走这条。',
			'ai.wizardNext' => '下一步',
			'ai.wizardApiKeyTitle' => '填密钥',
			'ai.wizardModelsTitle' => '选模型',
			'ai.wizardVerifyTitle' => '验证',
			'ai.wizardModelsHint' => '这些是端点自己报上来的，挑你想用的。',
			'ai.wizardModelsFallbackHint' => '没拉到列表，这些是这一家常见的模型。',
			'ai.wizardNoModels' => '拿不到列表。跳过这一步，回头手填模型名也行——模型名留空同样能用，服务端会挑它的默认模型。',
			'ai.wizardVerifyHint' => '真发一次请求。列表里有的模型不一定能用，而这家端点认不认 JSON schema，也只有发一次才知道。',
			'ai.wizardCheckChat' => '发一条测试消息',
			'ai.wizardCheckSchema' => '探测 JSON 输出支持',
			'ai.wizardCheckSchemaWarn' => '这家端点会忽略 JSON schema。AI 搜索仍然能用（走提示词契约那条路），只是慢一点。',
			'ai.unsavedBadge' => '有未保存的修改',
			'ai.unsavedTitle' => '未保存的修改',
			'ai.unsavedBody' => '这一页有改动还没保存，现在离开就会丢掉。',
			'ai.saveAndLeave' => '保存并离开',
			'ai.discardChanges' => '放弃修改',
			'ai.savedToast' => '已保存',
			'followSearch.scopeLoaded' => '已加载',
			'followSearch.scopeAll' => '整个列表',
			'followSearch.hint' => '搜索昵称或 @用户名',
			'followSearch.loaded' => '已加载数据',
			'followSearch.all' => '全量搜索',
			'followSearch.loadedCount' => ({required Object count, required Object total}) => '已加载 ${count} / ${total}',
			'followSearch.noLoadedMatches' => '已加载数据中没有匹配结果，可尝试全量搜索。',
			'followSearch.noAllMatches' => '完整列表中没有匹配结果。',
			'followSearch.noLocalMatches' => '没有匹配的特别关注。',
			'followSearch.probing' => '正在探测接口支持的最大分页大小…',
			'followSearch.complete' => ({required Object count, required Object size, required Object rounds}) => '全量数据已就绪：${count} 位用户 · 每页 ${size} 条 · 共 ${rounds} 轮请求',
			'followSearch.incomplete' => '全量数据尚未加载完整，仍可搜索已加载结果。',
			'followSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 位用户 · 每页 ${size} 条 · 请求 ${done} / 约 ${rounds} 轮 · 预计还需 ${time}',
			'followSearch.longWait' => '列表较大时可能需要等待很久。预估已增加等待余量，并会根据实际请求速度更新。',
			'followSearch.failed' => '加载未完成，可搜索已加载结果或重试。',
			'followSearch.cancelled' => '已取消加载，已获取的数据会保留。',
			'followSearch.seconds' => ({required Object value}) => '${value} 秒',
			'followSearch.minutes' => ({required Object value}) => '${value} 分钟',
			'followSearch.continueSearch' => '继续加载',
			'pagedSearch.mediaHint' => '搜索标题或作者',
			'pagedSearch.authorWorksHint' => '搜索该作者的作品',
			'pagedSearch.nameHint' => '搜索名称',
			'pagedSearch.noMatches' => '没有匹配的结果。',
			'pagedSearch.scopeLoaded' => '已加载',
			'pagedSearch.scopeAll' => '整个列表',
			'pagedSearch.all' => '全量搜索',
			'pagedSearch.loadedCount' => ({required Object count, required Object total}) => '已加载 ${count} / ${total}',
			'pagedSearch.noLoadedMatches' => '已加载数据中没有匹配结果，可尝试全量搜索。',
			'pagedSearch.noAllMatches' => '完整列表中没有匹配结果。',
			'pagedSearch.probing' => '正在探测接口支持的最大分页大小…',
			'pagedSearch.complete' => ({required Object count, required Object size, required Object rounds}) => '全量数据已就绪：${count} 项 · 每页 ${size} 条 · 共 ${rounds} 轮请求',
			'pagedSearch.incomplete' => '全量数据尚未加载完整，仍可搜索已加载结果。',
			'pagedSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} 项 · 每页 ${size} 条 · 请求 ${done} / 约 ${rounds} 轮 · 预计还需 ${time}',
			'pagedSearch.longWait' => '列表较大时可能需要等待很久。预估已增加等待余量，并会根据实际请求速度更新。',
			'pagedSearch.failed' => '加载未完成，可搜索已加载结果或重试。',
			'pagedSearch.cancelled' => '已取消加载，已获取的数据会保留。',
			'pagedSearch.seconds' => ({required Object value}) => '${value} 秒',
			'pagedSearch.minutes' => ({required Object value}) => '${value} 分钟',
			'pagedSearch.continueSearch' => '继续加载',
			'poll.title' => '投票',
			'poll.chooseThenVote' => '选一个选项，再点「投票」',
			'poll.vote' => '投票',
			'poll.voteIrreversible' => '投出后不能修改',
			'poll.youVoted' => '你已投票',
			'poll.totalVotes' => ({required Object count}) => '共 ${count} 票',
			'poll.loginToVote' => '登录后投票',
			'poll.notFound' => '这个投票已被删除',
			'poll.loadFailed' => '投票加载失败',
			'poll.alreadyVoted' => '你已经投过这个投票了',
			'poll.voteFailed' => '投票没有提交成功',
			'poll.copyLink' => '复制投票链接',
			'poll.translateFailed' => '投票翻译失败',
			'frameInterp.title' => '补帧任务',
			'frameInterp.action' => '补帧（生成 2 倍帧率版本）',
			'frameInterp.playInterpolated' => '播放补帧版本',
			'frameInterp.playOriginal' => '播放原视频',
			'frameInterp.deleteInterpolated' => '同时删除补帧版本',
			'frameInterp.deleteInterpolatedDesc' => '补帧后的视频文件和它的任务记录一起删除',
			'frameInterp.deleteInterpolatedOnly' => '删除补帧版本',
			'frameInterp.deleteInterpolatedOnlyTitle' => '删除补帧版本？',
			'frameInterp.deleteInterpolatedOnlyBody' => '只删除补帧后的视频文件和它的任务记录，原视频保留不动。之后还可以重新补帧。',
			'frameInterp.interpolatedDeleted' => '已删除补帧版本',
			'frameInterp.deleteInterpolatedFailed' => '补帧版本没有删掉，文件可能正被占用或没有权限',
			'frameInterp.viewTasks' => '查看补帧任务',
			'frameInterp.badge' => '补帧',
			'frameInterp.fpsBadge' => ({required Object fps}) => '${fps}帧',
			'frameInterp.specLine' => ({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} 帧/秒',
			'frameInterp.runningDetail' => ({required Object percent, required Object speed}) => '${percent}% · ${speed} 帧/秒',
			'frameInterp.preparing' => '准备中…',
			'frameInterp.outputMissing' => '补帧文件已不存在',
			'frameInterp.empty' => '还没有补帧任务',
			'frameInterp.emptyHint' => '在「本机文件」或「下载列表」里对视频选择「补帧」。',
			'frameInterp.clearFinished' => '清除已结束的记录',
			'frameInterp.status.pending' => '排队中',
			'frameInterp.status.running' => '处理中',
			'frameInterp.status.completed' => '已完成',
			'frameInterp.status.failed' => '失败',
			'frameInterp.status.cancelled' => '已取消',
			'frameInterp.actions.play' => '播放',
			'frameInterp.actions.cancel' => '取消',
			'frameInterp.actions.retry' => '重试',
			'frameInterp.actions.delete' => '删除记录',
			'frameInterp.actions.revealInFolder' => '在文件夹中显示',
			'frameInterp.confirm.cancelTitle' => '取消这个任务？',
			'frameInterp.confirm.cancelContent' => '已处理的进度会丢失，之后可以从头重试。',
			'frameInterp.confirm.deleteTitle' => '删除这条记录？',
			'frameInterp.confirm.deleteContent' => '原视频不受影响。',
			'frameInterp.confirm.deleteOutput' => '同时删除补帧文件',
			'frameInterp.confirm.clearTitle' => '清除已结束的记录？',
			'frameInterp.confirm.clearContent' => '补帧文件保留在磁盘上，只移除记录。',
			'frameInterp.confirm.enqueueTitle' => '加入补帧？',
			'frameInterp.confirm.enqueueAction' => '开始补帧',
			'frameInterp.confirm.fpsUnit' => '帧/秒',
			'frameInterp.confirm.saveNote' => '另存为新文件，原视频保留不动',
			'frameInterp.confirm.resetTitle' => '暂不支持断点续传，以下情况会从头开始：',
			'frameInterp.confirm.resetBackground' => '切到其他应用或锁屏',
			'frameInterp.confirm.resetClosed' => '关闭应用，或应用被系统清理',
			'frameInterp.toast.queued' => '已加入补帧队列',
			'frameInterp.toast.completed' => ({required Object title}) => '补帧完成：${title}',
			'frameInterp.toast.failed' => ({required Object title}) => '补帧失败：${title}',
			'frameInterp.reject.sourceMissing' => '视频文件已不存在',
			'frameInterp.reject.alreadyInterpolated' => '这已经是补帧后的视频',
			'frameInterp.reject.alreadyQueued' => '该视频已在补帧队列中',
			'frameInterp.reject.alreadyDone' => '该视频已有补帧版本',
			'frameInterp.reject.hdr' => '暂不支持 HDR 视频',
			'frameInterp.reject.resolutionTooLarge' => '分辨率过高，无法补帧',
			'frameInterp.reject.unreadable' => '无法读取该视频',
			'frameInterp.reject.noGpu' => '未检测到可用的显卡（需要支持 Vulkan）',
			'frameInterp.error.unknown' => '出了点问题',
			'frameInterp.error.openInput' => '无法打开视频',
			'frameInterp.error.noVideo' => '文件里没有视频轨',
			'frameInterp.error.decoder' => '视频解码失败',
			'frameInterp.error.hdrUnsupported' => '暂不支持 HDR 视频',
			'frameInterp.error.noGpu' => '未检测到可用的显卡',
			'frameInterp.error.model' => '补帧模型加载失败，可尝试重新安装组件',
			'frameInterp.error.encoder' => '没有可用的视频编码器',
			'frameInterp.error.openOutput' => '无法创建输出文件',
			'frameInterp.error.write' => '写入失败，可能是磁盘空间不足',
			'frameInterp.error.interpolate' => '处理失败，可能是显存不足',
			'frameInterp.error.componentUnavailable' => '补帧组件不可用',
			'frameInterp.error.interrupted' => '应用关闭导致任务中断',
			'frameInterp.error.finalizeFailed' => '成品文件保存失败',
			'frameInterp.error.sourceMissing' => '视频文件已不存在',
			'frameInterp.error.backgrounded' => '应用切到了后台，回到前台后会自动重新开始',
			'frameInterp.error.remoteUnreachable' => '连不上处理补帧的电脑',
			'frameInterp.error.remoteUnauthorized' => '电脑已撤销配对，请重新配对',
			'frameInterp.error.remoteRejected' => '电脑没能处理这个视频',
			'frameInterp.error.remoteCancelled' => '在电脑上被取消了',
			'frameInterp.notification.title' => '正在补帧',
			'frameInterp.notification.titleWithQueue' => ({required Object count}) => '正在补帧 · ${count} 个排队',
			'frameInterp.notification.waiting' => '等待开始',
			'frameInterp.component.unsupported' => '此设备暂不支持补帧',
			'frameInterp.remote.entry' => '交给电脑补帧',
			'frameInterp.remote.title' => '局域网补帧',
			'frameInterp.remote.preferRemote' => '补帧交给电脑',
			'frameInterp.remote.unpair' => '取消配对',
			'frameInterp.remote.unpairConfirm' => ({required Object name}) => '取消与「${name}」的配对？之后的补帧会在本机处理。',
			'frameInterp.remote.myComputer' => '我的电脑',
			'frameInterp.remote.address' => '地址',
			'frameInterp.remote.nearby' => '附近的电脑',
			'frameInterp.remote.manualAdd' => '手动输入地址',
			'frameInterp.remote.addressHint' => '例如 192.168.1.5:47821',
			'frameInterp.remote.addressInvalid' => '地址格式不对',
			'frameInterp.remote.probeFailed' => '这个地址上没有找到补帧服务',
			'frameInterp.remote.pairTooMany' => '试错次数太多，请稍等片刻，用电脑上新的配对码再试',
			'frameInterp.remote.pairUnreachable' => '连不上这台电脑',
			'frameInterp.remote.pairError' => '配对失败',
			'frameInterp.remote.hostTitle' => '局域网补帧服务',
			'frameInterp.remote.hostStartFailed' => ({required Object error}) => '服务没能启动：${error}',
			'frameInterp.remote.pairingCode' => '配对码',
			'frameInterp.remote.firewallHint' => '手机搜不到这台电脑时，检查系统防火墙是否放行了本应用，或在手机上手动输入上面的地址。',
			'frameInterp.remote.pairedDevices' => '已配对的手机',
			'frameInterp.remote.revoke' => '撤销',
			'frameInterp.remote.revokeConfirm' => ({required Object name}) => '撤销后「${name}」不能再把补帧交给这台电脑，需要重新配对。',
			'frameInterp.remote.thisDevice' => '本机',
			'frameInterp.remote.online' => '在线',
			'frameInterp.remote.offline' => '连不上',
			'frameInterp.remote.troubleshoot' => '搜不到电脑？',
			'frameInterp.remote.checkSameWifi' => '手机和电脑连同一个 Wi-Fi',
			'frameInterp.remote.checkVpn' => '关掉手机上的 VPN 或代理',
			'frameInterp.remote.checkFirewall' => '电脑防火墙放行本应用',
			'frameInterp.remote.checkRouter' => '路由器没开 AP 隔离，不是访客网络',
			'frameInterp.remote.pairedAt' => ({required Object time}) => '配对于 ${time}',
			'frameInterp.remote.copyAddress' => '复制地址',
			'frameInterp.remote.firstUseHostTitle' => '让手机也能用这台电脑补帧？',
			'frameInterp.remote.firstUseHostBody' => '打开「局域网补帧服务」后，同一 Wi-Fi 下的手机可以把补帧交给这台电脑来算，比在手机上快得多。之后可以在「设置 › 局域网补帧」里随时关掉。',
			'frameInterp.remote.firstUseHostAction' => '打开服务',
			'frameInterp.remote.firstUseNotNow' => '暂不',
			'frameInterp.remote.firstUseClientTitle' => '交给电脑补帧？',
			'frameInterp.remote.firstUseClientBody' => '在手机上补帧很慢，一段视频可能要算很久。如果同一 Wi-Fi 下有一台装了本应用的电脑，可以让它来算。',
			'frameInterp.remote.firstUseClientLocal' => '在手机上补帧',
			'frameInterp.remote.firstUseClientConnect' => '连接电脑',
			'frameInterp.remote.checkDesktopService' => '在电脑上打开本应用，进入「设置 › 局域网补帧」，打开「局域网补帧服务」',
			'frameInterp.remote.hostHelpTitle' => '这个页面是做什么的？',
			'frameInterp.remote.hostHelpWhat' => '让同一个 Wi-Fi 下的手机把补帧任务交给这台电脑：电脑算得快，手机不发烫也不耗电。',
			'frameInterp.remote.hostHelpStep1' => '在这里打开「局域网补帧服务」',
			'frameInterp.remote.hostHelpStep2' => '在手机上进入「设置 › 局域网补帧」，点这台电脑，输入这里显示的配对码',
			'frameInterp.remote.hostHelpStep3' => '之后手机发起的补帧会在这台电脑上跑，完成后手机自动取回成品',
			'frameInterp.remote.hostHelpKeepOpen' => '处理期间让本应用保持运行；手机和电脑要连同一个 Wi-Fi',
			'frameInterp.remote.fromDevice' => ({required Object name}) => '来自 ${name}',
			'frameInterp.remote.uploading' => ({required Object percent}) => '正在传到电脑 · ${percent}%',
			'frameInterp.remote.queued' => ({required Object count}) => '在电脑上排队 · 前面还有 ${count} 个',
			'frameInterp.remote.remotePreparing' => '电脑准备中…',
			'frameInterp.remote.processing' => ({required Object percent, required Object speed}) => '电脑处理中 · ${percent}% · ${speed} 帧/秒',
			'frameInterp.remote.downloading' => ({required Object percent}) => '正在取回 · ${percent}%',
			'tagsPromo.line' => '标签太少？管理标签麻烦？推荐作者试试我们的网页插件',
			'tagsPromo.title' => '让作者更方便地打标签',
			'tagsPromo.tagline' => '给创作者的 Iwara 网页端增强 · 电脑浏览器使用',
			'tagsPromo.intro' => '把它推荐给作者，作者给作品挑标签、整理标签都会省事很多。',
			'tagsPromo.fTags' => '多语言标签选择',
			'tagsPromo.fPublish' => '分步发布',
			'tagsPromo.fDrafts' => '草稿与模板',
			'tagsPromo.fWall' => '作品管理墙',
			'tagsPromo.open' => '查看插件',
			'userRole.user' => '普通用户',
			'userRole.current' => '当前身份',
			'userRole.limitedCan' => '可以发评论、论坛帖和回复，也能上传作品',
			'userRole.limitedReview' => '发出的内容要先经版主审核：几分钟到几天不等',
			'userRole.limitedPromote' => '升级看的是评论和论坛回复：通过审核的够多后自动升为普通用户，不是靠上传视频或图库',
			'userRole.limitedBanned' => '曾被封禁的账号会降到这里，且不会自动升级',
			'userRole.restrictedBasic' => '只能使用网站最基础的功能',
			'userRole.restrictedNoInteract' => '不能与其他用户有任何互动',
			'userRole.restrictedWho' => '用于被封禁的账号或特殊情况',
			'userRole.admin' => '管理员',
			'userRole.adminDesc' => '可以使用网站的全部功能。',
			'userRole.officer' => '管理官',
			'userRole.officerDesc' => '可以管理网站页面和规则等后台功能，并拥有最高级别的处理权限。',
			'userRole.moderator' => '版主',
			'userRole.moderatorDesc' => '负责基础的社区管理：封禁用户、编辑或删除用户发布的内容。',
			'userRole.janitor' => '社区助理',
			'userRole.janitorDesc' => '可以访问一般人看不到的页面（如私密视频、管理面板），并能发出警告；同时享有高级会员的全部权益。',
			'userRole.limited' => '受限用户',
			'userRole.restricted' => '限制用户',
			'donate.button' => '打赏',
			'donate.title' => ({required Object name}) => '支持 ${name}',
			'donate.lead' => 'Iwara 上的打赏用站内货币 Wura 完成，需要到网页端操作。',
			'donate.step1Title' => '准备 Wura',
			'donate.step1' => '在 Iwara 商店购买 Wura 兑换券，兑换码会发到邮箱',
			'donate.step2Title' => '兑换到钱包',
			'donate.step2' => '在网页端兑换兑换码，余额会出现在你的钱包里',
			'donate.step3Title' => '在主页上打赏',
			'donate.step3' => ({required Object name}) => '打开 ${name} 的主页，点「捐」，填好数量和留言即可',
			'donate.whatIsWura' => '什么是 Wura？',
			'donate.loadFailed' => '说明没加载出来，可以先去网页端看看',
			'donate.openWeb' => '去网页端打赏',
			'donate.whyOnlySome' => ({required Object program}) => '为什么有的作者有这个按钮，有的没有？只有加入了 Iwara「${program}」的作者才能收打赏，所以按钮只出现在他们的视频、图库和主页上。',
			'donate.programName' => '创作者计划',
			'tagPicker.title' => '标签',
			'tagPicker.searchHint' => '搜索标签',
			'tagPicker.clearSearch' => '清空搜索',
			'tagPicker.translatedShort' => '译',
			'tagPicker.originalShort' => '原',
			'tagPicker.showTranslated' => '显示译名',
			'tagPicker.showOriginal' => '显示原名',
			'tagPicker.browseAll' => '浏览全部标签',
			'tagPicker.browseByGroup' => '按分组浏览',
			'tagPicker.back' => '返回',
			'tagPicker.close' => '关闭',
			'tagPicker.recommended' => '推荐',
			'tagPicker.allGroups' => '全部分组',
			'tagPicker.searchTitle' => '搜索',
			'tagPicker.noMatch' => '没有匹配的标签',
			'tagPicker.unknownTag' => '未收录',
			'tagPicker.exclude' => '排除',
			'tagPicker.toInclude' => '改为包含',
			'tagPicker.toExclude' => '改为排除',
			'tagPicker.select' => '选中',
			'tagPicker.deselect' => '取消选中',
			'tagPicker.removeTag' => ({required Object name}) => '移除 ${name}',
			'tagPicker.modeAll' => '全部',
			'tagPicker.modeAny' => '任一',
			'tagPicker.modeLabel' => '多个标签的匹配方式',
			'tagPicker.clear' => '清空',
			'tagPicker.cancel' => '取消',
			'tagPicker.apply' => '应用',
			'tagPicker.done' => '完成',
			'tagPicker.selectedCount' => ({required Object n}) => '已选 ${n} 个',
			'tagPicker.limitUsed' => ({required Object used, required Object limit}) => '已用 ${used} / ${limit}',
			'tagPicker.limitReached' => ({required Object limit}) => '最多 ${limit} 个',
			'tagPicker.alreadyListed' => '已在名单里',
			'tagPicker.sameAs' => ({required Object name}) => '同 ${name}',
			'tagPicker.otherBlock' => '其他',
			'tagPicker.drillInto' => ({required Object name, required Object n}) => '${name} 下的 ${n} 个标签',
			'tagPicker.toc' => '本页目录',
			'tagPicker.needCategory' => '选一个分类',
			'tagPicker.home.pool' => '常用',
			'tagPicker.home.recent' => '最近',
			'tagPicker.home.used' => '用过',
			'tagPicker.home.sens' => '敏感',
			'tagPicker.home.folderTop' => '夹内标签',
			'tagPicker.home.hot' => '热门',
			'tagPicker.home.mine' => '我的常用',
			'tagPicker.work.characters' => '角色',
			'tagPicker.work.sequels' => '分部 · 续作',
			'tagPicker.work.others' => '其他',
			'tagPicker.display.actions' => '标签操作',
			'tagPicker.display.watch' => '看视频',
			'tagPicker.display.favorite' => '常用',
			'tagPicker.display.block' => '屏蔽',
			'tagPicker.display.copy' => '复制',
			'tagPicker.display.watchTag' => ({required Object name}) => '看「${name}」的视频',
			'tagPicker.display.addFavorite' => '加入常用',
			'tagPicker.display.removeFavorite' => '移出常用',
			'tagPicker.display.blockTag' => '屏蔽这个标签',
			'tagPicker.display.copyId' => '复制原名',
			'tagPicker.display.copied' => ({required Object id}) => '已复制 ${id}',
			'tagPicker.manage.blockTitle' => '屏蔽标签',
			'tagPicker.manage.add' => '加入',
			'tagPicker.manage.replaceTitle' => '换一个标签',
			'tagPicker.manage.replace' => '替换',
			'tagPicker.manage.details' => '详情',
			'tagPicker.manage.unblockTag' => '取消屏蔽这个标签',
			'tagPicker.groups.work' => '作品',
			'tagPicker.groups.character' => '角色',
			'tagPicker.groups.music' => '音乐',
			'tagPicker.groups.genre' => '题材',
			'tagPicker.groups.appearance' => '外观',
			'tagPicker.groups.outfit' => '服装',
			'tagPicker.groups.adult' => '成人',
			'tagPicker.groups.creator' => '作者',
			'tagPicker.groups.format' => '规格',
			'tagPicker.groups.category' => '分类',
			'tagPicker.groups.other' => '其他',
			'tagPicker.subs.work_game' => '游戏',
			'tagPicker.subs.work_anime_manga' => '动漫',
			'tagPicker.subs.work_vtuber' => 'VTuber',
			'tagPicker.subs.work_vocal_synth' => '虚拟歌手',
			'tagPicker.subs.work_film_tv' => '影视',
			'tagPicker.subs.work_other' => '其他',
			_ => null,
		} ?? switch (path) {
			'tagPicker.subs.character_game' => '游戏',
			'tagPicker.subs.character_anime_manga' => '动漫',
			'tagPicker.subs.character_vtuber' => 'VTuber',
			'tagPicker.subs.character_vocal_synth' => '虚拟歌手',
			'tagPicker.subs.character_film_tv' => '影视',
			'tagPicker.subs.character_original' => '原创',
			'tagPicker.subs.character_other' => '其他',
			'tagPicker.subs.music_song' => '歌曲',
			'tagPicker.subs.music_artist' => '歌手 · 组合',
			'tagPicker.subs.appearance_hair_eyes' => '发色 · 瞳色',
			'tagPicker.subs.appearance_body' => '身材',
			'tagPicker.subs.appearance_species' => '种族 · 兽耳',
			'tagPicker.subs.appearance_other' => '其他',
			'tagPicker.subs.outfit_swimwear' => '泳装',
			'tagPicker.subs.outfit_underwear' => '内衣',
			'tagPicker.subs.outfit_uniform' => '制服',
			'tagPicker.subs.outfit_traditional' => '传统服饰',
			'tagPicker.subs.outfit_costume' => '角色服',
			'tagPicker.subs.outfit_accessory' => '配饰',
			'tagPicker.subs.outfit_exposure' => '着装状态',
			'tagPicker.subs.outfit_other' => '其他',
			'tagPicker.subs.act_sex' => '性爱',
			'tagPicker.subs.act_oral' => '口',
			'tagPicker.subs.act_anal' => '后庭',
			'tagPicker.subs.act_masturbation' => '自慰',
			'tagPicker.subs.act_toy' => '道具',
			'tagPicker.subs.act_group' => '多人',
			'tagPicker.subs.act_position' => '体位',
			'tagPicker.subs.act_other' => '其他行为',
			'tagPicker.subs.fetish_relationship' => '关系',
			'tagPicker.subs.fetish_domination' => '支配',
			'tagPicker.subs.fetish_body' => '身体',
			'tagPicker.subs.fetish_fluid' => '体液',
			'tagPicker.subs.fetish_monster' => '异种',
			'tagPicker.subs.fetish_other' => '其他癖好',
			'tagPicker.subs.genre_dance' => '舞蹈',
			'tagPicker.subs.genre_story' => '剧情',
			'tagPicker.subs.genre_music_video' => 'MV · 翻跳',
			'tagPicker.subs.genre_animation' => '画风 · 动画',
			'tagPicker.subs.genre_parody' => '恶搞',
			'tagPicker.subs.genre_setting' => '场景 · 节日',
			'tagPicker.subs.genre_other' => '其他',
			'tagPicker.subs.format_quality' => '画质',
			'tagPicker.subs.format_orientation' => '画幅',
			'tagPicker.subs.format_camera' => '镜头 · 视角',
			'tagPicker.subs.format_vr' => 'VR',
			'tagPicker.subs.format_tool' => '工具',
			'tagPicker.subs.format_other' => '其他',
			_ => null,
		};
	}
}
