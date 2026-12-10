///
/// Generated file. Do not edit.
///
// coverage:ignore-file
// ignore_for_file: type=lint, unused_import
// dart format off

part of 'strings.g.dart';

// Path: <root>
typedef TranslationsEn = Translations; // ignore: unused_element
class Translations with BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver, TranslationMetadata<AppLocale, Translations>? meta})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = meta ?? TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	Translations $copyWith({TranslationMetadata<AppLocale, Translations>? meta}) => Translations(meta: meta ?? this.$meta);

	// Translations
	late final TranslationsPersonalProfileEn personalProfile = TranslationsPersonalProfileEn.internal(_root);
	late final TranslationsTutorialEn tutorial = TranslationsTutorialEn.internal(_root);
	late final TranslationsCommonEn common = TranslationsCommonEn.internal(_root);
	late final TranslationsAuthEn auth = TranslationsAuthEn.internal(_root);
	late final TranslationsErrorsEn errors = TranslationsErrorsEn.internal(_root);
	late final TranslationsFriendsEn friends = TranslationsFriendsEn.internal(_root);
	late final TranslationsAuthorProfileEn authorProfile = TranslationsAuthorProfileEn.internal(_root);
	late final TranslationsFavoritesEn favorites = TranslationsFavoritesEn.internal(_root);
	late final TranslationsGalleryDetailEn galleryDetail = TranslationsGalleryDetailEn.internal(_root);
	late final TranslationsPlayListEn playList = TranslationsPlayListEn.internal(_root);
	late final TranslationsSearchEn search = TranslationsSearchEn.internal(_root);
	late final TranslationsMediaListEn mediaList = TranslationsMediaListEn.internal(_root);
	late final TranslationsSettingsEn settings = TranslationsSettingsEn.internal(_root);
	late final TranslationsFavoriteTagsEn favoriteTags = TranslationsFavoriteTagsEn.internal(_root);
	late final TranslationsOreno3dEn oreno3d = TranslationsOreno3dEn.internal(_root);
	late final TranslationsSignInEn signIn = TranslationsSignInEn.internal(_root);
	late final TranslationsSubscriptionsEn subscriptions = TranslationsSubscriptionsEn.internal(_root);
	late final TranslationsVideoDetailEn videoDetail = TranslationsVideoDetailEn.internal(_root);
	late final TranslationsShareEn share = TranslationsShareEn.internal(_root);
	late final TranslationsMarkdownEn markdown = TranslationsMarkdownEn.internal(_root);
	late final TranslationsForumEn forum = TranslationsForumEn.internal(_root);
	late final TranslationsNotificationsEn notifications = TranslationsNotificationsEn.internal(_root);
	late final TranslationsConversationEn conversation = TranslationsConversationEn.internal(_root);
	late final TranslationsSplashEn splash = TranslationsSplashEn.internal(_root);
	late final TranslationsDownloadEn download = TranslationsDownloadEn.internal(_root);
	late final TranslationsDownloadNotificationsEn downloadNotifications = TranslationsDownloadNotificationsEn.internal(_root);
	late final TranslationsFavoriteEn favorite = TranslationsFavoriteEn.internal(_root);
	late final TranslationsTranslationEn translation = TranslationsTranslationEn.internal(_root);
	late final TranslationsBottomNavEn bottomNav = TranslationsBottomNavEn.internal(_root);
	late final TranslationsNavigationOrderSettingsEn navigationOrderSettings = TranslationsNavigationOrderSettingsEn.internal(_root);
	late final TranslationsNewsEn news = TranslationsNewsEn.internal(_root);
	late final TranslationsDisplaySettingsEn displaySettings = TranslationsDisplaySettingsEn.internal(_root);
	late final TranslationsLayoutSettingsEn layoutSettings = TranslationsLayoutSettingsEn.internal(_root);
	late final TranslationsMediaPlayerEn mediaPlayer = TranslationsMediaPlayerEn.internal(_root);
	late final TranslationsDiagnosticsEn diagnostics = TranslationsDiagnosticsEn.internal(_root);
	late final TranslationsLogViewerEn logViewer = TranslationsLogViewerEn.internal(_root);
	late final TranslationsCrashRecoveryDialogEn crashRecoveryDialog = TranslationsCrashRecoveryDialogEn.internal(_root);
	late final TranslationsLinkInputDialogEn linkInputDialog = TranslationsLinkInputDialogEn.internal(_root);
	late final TranslationsLogEn log = TranslationsLogEn.internal(_root);
	late final TranslationsEmojiEn emoji = TranslationsEmojiEn.internal(_root);
	late final TranslationsSearchFilterEn searchFilter = TranslationsSearchFilterEn.internal(_root);
	late final TranslationsFirstTimeSetupEn firstTimeSetup = TranslationsFirstTimeSetupEn.internal(_root);
	late final TranslationsProxyHelperEn proxyHelper = TranslationsProxyHelperEn.internal(_root);
	late final TranslationsTagSelectorEn tagSelector = TranslationsTagSelectorEn.internal(_root);
	late final TranslationsAnime4kEn anime4k = TranslationsAnime4kEn.internal(_root);
	late final TranslationsSiteModeEn siteMode = TranslationsSiteModeEn.internal(_root);
	late final TranslationsSavedSearchConfigEn savedSearchConfig = TranslationsSavedSearchConfigEn.internal(_root);
	late final TranslationsSavedSearchEn savedSearch = TranslationsSavedSearchEn.internal(_root);
	late final TranslationsDefaultBlacklistReminderEn defaultBlacklistReminder = TranslationsDefaultBlacklistReminderEn.internal(_root);
	late final TranslationsHideSensitiveReminderEn hideSensitiveReminder = TranslationsHideSensitiveReminderEn.internal(_root);
	late final TranslationsColorVisionAssistEn colorVisionAssist = TranslationsColorVisionAssistEn.internal(_root);
	late final TranslationsExternalPlayerEn externalPlayer = TranslationsExternalPlayerEn.internal(_root);
	late final TranslationsWatchLaterEn watchLater = TranslationsWatchLaterEn.internal(_root);
	late final TranslationsMediaMenuEn mediaMenu = TranslationsMediaMenuEn.internal(_root);
	late final TranslationsMediaPreviewEn mediaPreview = TranslationsMediaPreviewEn.internal(_root);
	late final TranslationsPlaybackQueueEn playbackQueue = TranslationsPlaybackQueueEn.internal(_root);
	late final TranslationsVrFormatEn vrFormat = TranslationsVrFormatEn.internal(_root);
	late final TranslationsLocalMediaEn localMedia = TranslationsLocalMediaEn.internal(_root);
	late final TranslationsHistoryPageEn historyPage = TranslationsHistoryPageEn.internal(_root);
	late final TranslationsAiEn ai = TranslationsAiEn.internal(_root);
	late final TranslationsFollowSearchEn followSearch = TranslationsFollowSearchEn.internal(_root);
	late final TranslationsPagedSearchEn pagedSearch = TranslationsPagedSearchEn.internal(_root);
	late final TranslationsPollEn poll = TranslationsPollEn.internal(_root);
	late final TranslationsFrameInterpEn frameInterp = TranslationsFrameInterpEn.internal(_root);
	late final TranslationsTagsPromoEn tagsPromo = TranslationsTagsPromoEn.internal(_root);
	late final TranslationsUserRoleEn userRole = TranslationsUserRoleEn.internal(_root);
	late final TranslationsDonateEn donate = TranslationsDonateEn.internal(_root);
	late final TranslationsTagPickerEn tagPicker = TranslationsTagPickerEn.internal(_root);
}

// Path: personalProfile
class TranslationsPersonalProfileEn {
	TranslationsPersonalProfileEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Personal Profile'
	String get personalProfile => 'Personal Profile';

	/// en: 'Edit Personal Profile'
	String get editPersonalProfile => 'Edit Personal Profile';

	/// en: 'Avatar'
	String get avatar => 'Avatar';

	/// en: 'Background'
	String get background => 'Background';

	/// en: 'Failed to fetch user profile: ${error}'
	String fetchUserProfileFailed({required Object error}) => 'Failed to fetch user profile: ${error}';

	/// en: 'Suggested resolution: ${resolution}, file size < ${size}'
	String suggestedResolution({required Object resolution, required Object size}) => 'Suggested resolution: ${resolution}, file size < ${size}';

	/// en: 'Supported formats: ${formats}'
	String supportedFormats({required Object formats}) => 'Supported formats: ${formats}';

	/// en: 'Premium users can use dynamic ${type} (${formats})'
	String premiumBenefit({required Object type, required Object formats}) => 'Premium users can use dynamic ${type} (${formats})';

	/// en: 'Homepage Background'
	String get homepageBackground => 'Homepage Background';

	/// en: 'Basic Information'
	String get basicInfo => 'Basic Information';

	/// en: 'Nickname'
	String get nickname => 'Nickname';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Copy Username'
	String get copyUsername => 'Copy Username';

	/// en: 'Username copied'
	String get usernameCopied => 'Username copied';

	/// en: 'Personal Introduction'
	String get personalIntroduction => 'Personal Introduction';

	/// en: 'No personal introduction'
	String get noPersonalIntroduction => 'No personal introduction';

	/// en: 'Click to edit'
	String get clickToEdit => 'Click to edit';

	/// en: 'Privacy Settings'
	String get privacySettings => 'Privacy Settings';

	/// en: 'Hide Sensitive Content'
	String get hideSensitiveContent => 'Hide Sensitive Content';

	/// en: 'Hide any videos or images containing sensitive tags.'
	String get hideSensitiveContentDesc => 'Hide any videos or images containing sensitive tags.';

	/// en: 'Notification Settings'
	String get notificationSettings => 'Notification Settings';

	/// en: 'Content Comment Notification'
	String get contentCommentNotification => 'Content Comment Notification';

	/// en: 'Notify when someone comments on your content.'
	String get contentCommentNotificationDesc => 'Notify when someone comments on your content.';

	/// en: 'Comment Reply Notification'
	String get commentReplyNotification => 'Comment Reply Notification';

	/// en: 'Notify when someone replies to your comment.'
	String get commentReplyNotificationDesc => 'Notify when someone replies to your comment.';

	/// en: 'Mention Notification'
	String get mentionNotification => 'Mention Notification';

	/// en: 'Notify when someone mentions you in content.'
	String get mentionNotificationDesc => 'Notify when someone mentions you in content.';

	/// en: 'Account Info'
	String get accountInfo => 'Account Info';

	/// en: 'Registration Time'
	String get registrationTime => 'Registration Time';

	/// en: 'Failed to update settings: ${error}'
	String updateSettingsFailed({required Object error}) => 'Failed to update settings: ${error}';

	/// en: 'Failed to update notification settings: ${error}'
	String updateNotificationSettingsFailed({required Object error}) => 'Failed to update notification settings: ${error}';

	/// en: 'Edit Nickname'
	String get editNickname => 'Edit Nickname';

	/// en: 'Nickname cannot be empty'
	String get nicknameCannotBeEmpty => 'Nickname cannot be empty';

	/// en: 'Change success'
	String get changeSuccess => 'Change success';

	/// en: 'Unsupported file format'
	String get unsupportedFileFormat => 'Unsupported file format';

	/// en: 'File size cannot exceed ${size}'
	String fileTooLarge({required Object size}) => 'File size cannot exceed ${size}';

	/// en: 'Upload failed'
	String get uploadFailed => 'Upload failed';

	/// en: 'Avatar updated successfully'
	String get avatarUpdatedSuccessfully => 'Avatar updated successfully';

	/// en: 'Failed to update avatar: ${error}'
	String updateAvatarFailed({required Object error}) => 'Failed to update avatar: ${error}';

	/// en: 'Background updated successfully'
	String get backgroundUpdatedSuccessfully => 'Background updated successfully';

	/// en: 'Failed to update background: ${error}'
	String updateBackgroundFailed({required Object error}) => 'Failed to update background: ${error}';

	/// en: 'Edit Personal Introduction'
	String get editPersonalIntroduction => 'Edit Personal Introduction';

	/// en: 'Please enter personal introduction'
	String get enterPersonalIntroduction => 'Please enter personal introduction';
}

// Path: tutorial
class TranslationsTutorialEn {
	TranslationsTutorialEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Special Follow'
	String get specialFollowFeature => 'Special Follow';

	/// en: 'Mark the authors you watch most as special follows, then jump straight to their latest uploads from here.'
	String get specialFollowDescription => 'Mark the authors you watch most as special follows, then jump straight to their latest uploads from here.';

	/// en: 'Three steps'
	String get stepsTitle => 'Three steps';

	/// en: 'Tap Follow on the author's video, gallery, or profile page.'
	String get stepFollowAuthor => 'Tap Follow on the author\'s video, gallery, or profile page.';

	/// en: 'Tap Followed again, then pick Special Follow from the menu.'
	String get stepPickSpecial => 'Tap Followed again, then pick Special Follow from the menu.';

	/// en: 'Come back here and switch to that author with the avatar picker above.'
	String get stepSwitchHere => 'Come back here and switch to that author with the avatar picker above.';

	/// en: 'Manage the special follow list under Sidebar - Following List - Special Follows.'
	String get specialFollowManagementTip => 'Manage the special follow list under Sidebar - Following List - Special Follows.';

	/// en: 'Got it'
	String get gotIt => 'Got it';
}

// Path: common
class TranslationsCommonEn {
	TranslationsCommonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sort'
	String get sort => 'Sort';

	/// en: 'Filter'
	String get filter => 'Filter';

	/// en: 'Love Iwara'
	String get appName => 'Love Iwara';

	/// en: 'OK'
	String get ok => 'OK';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Visit'
	String get visit => 'Visit';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Scroll to Top'
	String get scrollToTop => 'Scroll to Top';

	/// en: 'Privacy mode is on, content is hidden'
	String get privacyHint => 'Privacy mode is on, content is hidden';

	/// en: 'Latest'
	String get latest => 'Latest';

	/// en: 'Likes'
	String get likesCount => 'Likes';

	/// en: 'Views'
	String get viewsCount => 'Views';

	/// en: 'Popular'
	String get popular => 'Popular';

	/// en: 'Trending'
	String get trending => 'Trending';

	/// en: 'Comment List'
	String get commentList => 'Comment List';

	/// en: 'Send Comment'
	String get sendComment => 'Send Comment';

	/// en: 'Send'
	String get send => 'Send';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Premium'
	String get premium => 'Premium';

	/// en: 'Follower'
	String get follower => 'Follower';

	/// en: 'Friend'
	String get friend => 'Friend';

	/// en: 'Video'
	String get video => 'Video';

	/// en: 'Following'
	String get following => 'Following';

	/// en: 'Expand'
	String get expand => 'Expand';

	/// en: 'Collapse'
	String get collapse => 'Collapse';

	/// en: 'Cancel Request'
	String get cancelFriendRequest => 'Cancel Request';

	/// en: 'Cancel Special Follow'
	String get cancelSpecialFollow => 'Cancel Special Follow';

	/// en: 'Add Friend'
	String get addFriend => 'Add Friend';

	/// en: 'Remove Friend'
	String get removeFriend => 'Remove Friend';

	/// en: 'Followed'
	String get followed => 'Followed';

	/// en: 'Follow'
	String get follow => 'Follow';

	/// en: 'Unfollow'
	String get unfollow => 'Unfollow';

	/// en: 'Special Follow'
	String get specialFollow => 'Special Follow';

	/// en: 'Special Followed'
	String get specialFollowed => 'Special Followed';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Playlist'
	String get playlist => 'Playlist';

	/// en: 'Comment Posted Successfully'
	String get commentPostedSuccessfully => 'Comment Posted Successfully';

	/// en: 'Comment Posted Failed'
	String get commentPostedFailed => 'Comment Posted Failed';

	/// en: 'Success'
	String get success => 'Success';

	/// en: 'Comment Deleted Successfully'
	String get commentDeletedSuccessfully => 'Comment Deleted Successfully';

	/// en: 'Comment Updated Successfully'
	String get commentUpdatedSuccessfully => 'Comment Updated Successfully';

	/// en: '(one) {${n} Comment} (other) {${n} Comments}'
	String totalComments({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} Comment',
		other: '${n} Comments',
	);

	/// en: 'Write your comment here...'
	String get writeYourCommentHere => 'Write your comment here...';

	/// en: 'No replies yet'
	String get tmpNoReplies => 'No replies yet';

	/// en: 'Load More'
	String get loadMore => 'Load More';

	/// en: 'Loading more...'
	String get loadingMore => 'Loading more...';

	/// en: 'No more data'
	String get noMoreDatas => 'No more data';

	/// en: 'Select Translation Language'
	String get selectTranslationLanguage => 'Select Translation Language';

	/// en: 'Translate'
	String get translate => 'Translate';

	/// en: 'Translate failed, please try again later'
	String get translateFailedPleaseTryAgainLater => 'Translate failed, please try again later';

	/// en: 'Translation Result'
	String get translationResult => 'Translation Result';

	/// en: 'Just Now'
	String get justNow => 'Just Now';

	/// en: '(one) {${n} minute ago} (other) {${n} minutes ago}'
	String minutesAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} minute ago',
		other: '${n} minutes ago',
	);

	/// en: '(one) {${n} hour ago} (other) {${n} hours ago}'
	String hoursAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} hour ago',
		other: '${n} hours ago',
	);

	/// en: '(one) {${n} day ago} (other) {${n} days ago}'
	String daysAgo({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} day ago',
		other: '${n} days ago',
	);

	/// en: '${num} edited'
	String editedAt({required Object num}) => '${num} edited';

	/// en: 'Edit Comment'
	String get editComment => 'Edit Comment';

	/// en: 'Comment Updated'
	String get commentUpdated => 'Comment Updated';

	/// en: 'Reply Comment'
	String get replyComment => 'Reply Comment';

	/// en: 'Reply'
	String get reply => 'Reply';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Unknown User'
	String get unknownUser => 'Unknown User';

	/// en: 'Me'
	String get me => 'Me';

	/// en: 'Author'
	String get author => 'Author';

	/// en: 'Admin'
	String get admin => 'Admin';

	/// en: 'View Replies (${num})'
	String viewReplies({required Object num}) => 'View Replies (${num})';

	/// en: 'Hide Replies'
	String get hideReplies => 'Hide Replies';

	/// en: 'Confirm Delete'
	String get confirmDelete => 'Confirm Delete';

	/// en: 'Are you sure you want to delete this item?'
	String get areYouSureYouWantToDeleteThisItem => 'Are you sure you want to delete this item?';

	/// en: 'No comments yet'
	String get tmpNoComments => 'No comments yet';

	/// en: 'Refresh'
	String get refresh => 'Refresh';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Tips'
	String get tips => 'Tips';

	/// en: 'Link is empty'
	String get linkIsEmpty => 'Link is empty';

	/// en: 'Link copied to clipboard'
	String get linkCopiedToClipboard => 'Link copied to clipboard';

	/// en: 'Image copied to clipboard'
	String get imageCopiedToClipboard => 'Image copied to clipboard';

	/// en: 'Copy image failed'
	String get copyImageFailed => 'Copy image failed';

	/// en: 'Mobile save image is under development'
	String get mobileSaveImageIsUnderDevelopment => 'Mobile save image is under development';

	/// en: 'Image saved to'
	String get imageSavedTo => 'Image saved to';

	/// en: 'Save image failed'
	String get saveImageFailed => 'Save image failed';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'More'
	String get more => 'More';

	/// en: 'Unknown Error'
	String get unknownError => 'Unknown Error';

	/// en: 'More features to be developed'
	String get moreFeaturesToBeDeveloped => 'More features to be developed';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Selected ${num} records'
	String selectedRecords({required Object num}) => 'Selected ${num} records';

	/// en: 'Cancel Select All'
	String get cancelSelectAll => 'Cancel Select All';

	/// en: 'Select All'
	String get selectAll => 'Select All';

	/// en: 'Invert Selection'
	String get invertSelection => 'Invert Selection';

	/// en: 'Exit Edit Mode'
	String get exitEditMode => 'Exit Edit Mode';

	/// en: 'Are you sure you want to delete selected ${num} items?'
	String areYouSureYouWantToDeleteSelectedItems({required Object num}) => 'Are you sure you want to delete selected ${num} items?';

	/// en: 'Search History Records...'
	String get searchHistoryRecords => 'Search History Records...';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Subscriptions'
	String get subscriptions => 'Subscriptions';

	/// en: '(one) {${n} video} (other) {${n} videos}'
	String videoCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} video',
		other: '${n} videos',
	);

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Are you sure you want to share this playlist?'
	String get areYouSureYouWantToShareThisPlaylist => 'Are you sure you want to share this playlist?';

	/// en: 'Edit Title'
	String get editTitle => 'Edit Title';

	/// en: 'Edit Mode'
	String get editMode => 'Edit Mode';

	/// en: 'Please enter new title'
	String get pleaseEnterNewTitle => 'Please enter new title';

	/// en: 'Create Play List'
	String get createPlayList => 'Create Play List';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Check Network Settings'
	String get checkNetworkSettings => 'Check Network Settings';

	/// en: 'General'
	String get general => 'General';

	/// en: 'R18'
	String get r18 => 'R18';

	/// en: 'Sensitive'
	String get sensitive => 'Sensitive';

	/// en: 'Year'
	String get year => 'Year';

	/// en: 'Month'
	String get month => 'Month';

	/// en: 'Tag'
	String get tag => 'Tag';

	/// en: 'Private'
	String get private => 'Private';

	/// en: 'No Title'
	String get noTitle => 'No Title';

	/// en: 'Search'
	String get search => 'Search';

	/// en: 'No content'
	String get noContent => 'No content';

	/// en: 'Recording'
	String get recording => 'Recording';

	/// en: 'Paused'
	String get paused => 'Paused';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Clear Selection'
	String get clearSelection => 'Clear Selection';

	/// en: 'Select items to continue'
	String get selectItemsToContinue => 'Select items to continue';

	/// en: 'and ${num} more'
	String andMoreItems({required Object num}) => 'and ${num} more';

	/// en: 'Batch Delete'
	String get batchDelete => 'Batch Delete';

	/// en: 'User'
	String get user => 'User';

	/// en: 'Post'
	String get post => 'Post';

	/// en: 'Seconds'
	String get seconds => 'Seconds';

	/// en: 'Coming Soon'
	String get comingSoon => 'Coming Soon';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Hour'
	String get hour => 'Hour';

	/// en: 'Minute'
	String get minute => 'Minute';

	/// en: 'Click to Refresh'
	String get clickToRefresh => 'Click to Refresh';

	/// en: 'History'
	String get history => 'History';

	/// en: 'Favorites'
	String get favorites => 'Favorites';

	/// en: 'Friends'
	String get friends => 'Friends';

	/// en: 'Play List'
	String get playList => 'Play List';

	/// en: 'Check License'
	String get checkLicense => 'Check License';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Fans'
	String get fensi => 'Fans';

	/// en: 'Accept'
	String get accept => 'Accept';

	/// en: 'Reject'
	String get reject => 'Reject';

	/// en: 'Clear All History'
	String get clearAllHistory => 'Clear All History';

	/// en: 'Are you sure you want to clear all history?'
	String get clearAllHistoryConfirm => 'Are you sure you want to clear all history?';

	/// en: 'Following List'
	String get followingList => 'Following List';

	/// en: 'Followers List'
	String get followersList => 'Followers List';

	/// en: 'Follows'
	String get follows => 'Follows';

	/// en: 'Fans'
	String get fans => 'Fans';

	/// en: 'Follows and Fans'
	String get followsAndFans => 'Follows and Fans';

	/// en: 'Views'
	String get numViews => 'Views';

	/// en: 'Updated At'
	String get updatedAt => 'Updated At';

	/// en: 'Published At'
	String get publishedAt => 'Published At';

	/// en: 'External Video'
	String get externalVideo => 'External Video';

	/// en: 'Original Text'
	String get originalText => 'Original Text';

	/// en: 'Translated'
	String get translatedTag => 'Translated';

	/// en: 'Translation'
	String get translationText => 'Translation';

	/// en: 'Already in the target language'
	String get alreadyInTargetLanguage => 'Already in the target language';

	/// en: 'Translating'
	String get translatingShort => 'Translating';

	/// en: 'Show Original Text'
	String get showOriginalText => 'Show Original Text';

	/// en: 'Show Processed Text'
	String get showProcessedText => 'Show Processed Text';

	/// en: 'Preview'
	String get preview => 'Preview';

	/// en: 'Rules'
	String get rules => 'Rules';

	/// en: 'Agree'
	String get agree => 'Agree';

	/// en: 'Disagree'
	String get disagree => 'Disagree';

	/// en: 'Agree to Rules'
	String get agreeToRules => 'Agree to Rules';

	/// en: 'Tap to read again'
	String get tapToReread => 'Tap to read again';

	/// en: 'Read and agree to the community rules before posting'
	String get rulesRequiredHint => 'Read and agree to the community rules before posting';

	/// en: 'Read & agree'
	String get readAndAgree => 'Read & agree';

	/// en: 'Markdown Syntax Help'
	String get markdownSyntaxHelp => 'Markdown Syntax Help';

	/// en: 'Preview Content'
	String get previewContent => 'Preview Content';

	/// en: '${current}/${max}'
	String characterCount({required Object current, required Object max}) => '${current}/${max}';

	/// en: 'Exceeds max length limit (${max})'
	String exceedsMaxLengthLimit({required Object max}) => 'Exceeds max length limit (${max})';

	/// en: 'Agree to Community Rules'
	String get agreeToCommunityRules => 'Agree to Community Rules';

	/// en: 'Create Post'
	String get createPost => 'Create Post';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Please enter title'
	String get enterTitle => 'Please enter title';

	/// en: 'Content'
	String get content => 'Content';

	/// en: 'Please enter content'
	String get enterContent => 'Please enter content';

	/// en: 'Please enter content...'
	String get writeYourContentHere => 'Please enter content...';

	/// en: 'Tag Blacklist'
	String get tagBlacklist => 'Tag Blacklist';

	/// en: 'No data'
	String get noData => 'No data';

	/// en: 'Tag Limit'
	String get tagLimit => 'Tag Limit';

	/// en: 'Enable Floating Buttons'
	String get enableFloatingButtons => 'Enable Floating Buttons';

	/// en: 'Disable Floating Buttons'
	String get disableFloatingButtons => 'Disable Floating Buttons';

	/// en: 'Enabled Floating Buttons'
	String get enabledFloatingButtons => 'Enabled Floating Buttons';

	/// en: 'Disabled Floating Buttons'
	String get disabledFloatingButtons => 'Disabled Floating Buttons';

	/// en: 'Pending Comment Count'
	String get pendingCommentCount => 'Pending Comment Count';

	/// en: 'Joined at ${str}'
	String joined({required Object str}) => 'Joined at ${str}';

	/// en: 'Last seen ${str}'
	String lastSeenAt({required Object str}) => 'Last seen ${str}';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Select Quality'
	String get selectQuality => 'Select Quality';

	/// en: 'Source'
	String get videoQualitySource => 'Source';

	/// en: 'Select image quality'
	String get selectImageQuality => 'Select image quality';

	/// en: 'Standard'
	String get imageQualityStandard => 'Standard';

	/// en: 'Original'
	String get imageQualityOriginal => 'Original';

	/// en: 'Select Date Range'
	String get selectDateRange => 'Select Date Range';

	/// en: 'Select date range, default is recent 30 days'
	String get selectDateRangeHint => 'Select date range, default is recent 30 days';

	/// en: 'Clear Date Range'
	String get clearDateRange => 'Clear Date Range';

	/// en: 'Delete Records in This Range'
	String get deleteRecordsInDateRange => 'Delete Records in This Range';

	/// en: 'Are you sure you want to delete ${num} history records in this date range? This cannot be undone.'
	String deleteRecordsInDateRangeConfirm({required Object num}) => 'Are you sure you want to delete ${num} history records in this date range? This cannot be undone.';

	/// en: 'No history records in this date range'
	String get noHistoryRecordsInRange => 'No history records in this date range';

	/// en: 'Followed successfully, click again to special follow'
	String get followSuccessClickAgainToSpecialFollow => 'Followed successfully, click again to special follow';

	/// en: 'Added to special follows — pick them from the selector at the top-right of the Subscriptions page for quick access'
	String get specialFollowTip => 'Added to special follows — pick them from the selector at the top-right of the Subscriptions page for quick access';

	/// en: 'Are you sure you want to exit?'
	String get exitConfirmTip => 'Are you sure you want to exit?';

	/// en: 'Error'
	String get error => 'Error';

	/// en: 'A task is already running, please wait.'
	String get taskRunning => 'A task is already running, please wait.';

	/// en: 'Operation cancelled.'
	String get operationCancelled => 'Operation cancelled.';

	/// en: 'You have unsaved changes'
	String get unsavedChanges => 'You have unsaved changes';

	/// en: 'Drag the handle to reorder • Tap the button to remove'
	String get specialFollowsManagementTip => 'Drag the handle to reorder • Tap the button to remove';

	/// en: 'Special Follows Management'
	String get specialFollowsManagement => 'Special Follows Management';

	/// en: 'Remove special follow'
	String get removeSpecialFollow => 'Remove special follow';

	/// en: 'Remove ${name} from special follows?'
	String removeSpecialFollowConfirm({required Object name}) => 'Remove ${name} from special follows?';

	/// en: 'No special follows yet'
	String get noSpecialFollows => 'No special follows yet';

	/// en: 'Create Time Desc'
	String get createTimeDesc => 'Create Time Desc';

	/// en: 'Create Time Asc'
	String get createTimeAsc => 'Create Time Asc';

	late final TranslationsCommonPaginationEn pagination = TranslationsCommonPaginationEn.internal(_root);

	/// en: 'Notice'
	String get notice => 'Notice';

	/// en: 'Detail'
	String get detail => 'Detail';

	/// en: ' - Desktop users can configure proxy in settings'
	String get parseExceptionDestopHint => ' - Desktop users can configure proxy in settings';

	/// en: 'Iwara Tags'
	String get iwaraTags => 'Iwara Tags';

	/// en: 'Tag Info'
	String get tagInfo => 'Tag Info';

	/// en: 'Original Tag'
	String get tagOriginalKey => 'Original Tag';

	/// en: 'Translation'
	String get tagTranslation => 'Translation';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Select & Copy'
	String get selectCopy => 'Select & Copy';

	/// en: 'Copied to clipboard'
	String get copiedToClipboard => 'Copied to clipboard';

	/// en: 'Show Original Tag'
	String get showOriginalTag => 'Show Original Tag';

	/// en: 'Show Translation'
	String get showTranslatedTag => 'Show Translation';

	/// en: 'Have doubts about a translation? Give feedback'
	String get tagTranslationFeedback => 'Have doubts about a translation? Give feedback';

	/// en: 'About Tag Localization'
	String get tagLocalizationGuideTitle => 'About Tag Localization';

	/// en: 'The app shows Iwara's raw tags (e.g. mother) using the name in your current language. • When searching tags, both the translation and the original tag match. • Long-press / right-click a tag to view and copy its original key and translation. • Translations are community-maintained and best-effort — they may contain mistakes.'
	String get tagLocalizationGuideContent => 'The app shows Iwara\'s raw tags (e.g. mother) using the name in your current language.\n\n• When searching tags, both the translation and the original tag match.\n• Long-press / right-click a tag to view and copy its original key and translation.\n• Translations are community-maintained and best-effort — they may contain mistakes.';

	/// en: 'Like This Video'
	String get likeThisVideo => 'Like This Video';

	/// en: 'Like This Gallery'
	String get likeThisGallery => 'Like This Gallery';

	/// en: 'Operation'
	String get operation => 'Operation';

	/// en: 'Replies'
	String get replies => 'Replies';

	/// en: 'External Link Warning'
	String get externalLinkWarning => 'External Link Warning';

	/// en: 'You are about to open an external link that is not part of iwara.tv. Please be cautious and ensure the link is safe before proceeding.'
	String get externalLinkWarningMessage => 'You are about to open an external link that is not part of iwara.tv. Please be cautious and ensure the link is safe before proceeding.';

	/// en: 'Continue'
	String get continueToExternalLink => 'Continue';

	/// en: 'Cancel'
	String get cancelExternalLink => 'Cancel';
}

// Path: auth
class TranslationsAuthEn {
	TranslationsAuthEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Login'
	String get login => 'Login';

	/// en: 'Logout'
	String get logout => 'Logout';

	/// en: 'Email'
	String get email => 'Email';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Login / Register'
	String get loginOrRegister => 'Login / Register';

	/// en: 'Register'
	String get register => 'Register';

	/// en: 'Please enter email'
	String get pleaseEnterEmail => 'Please enter email';

	/// en: 'Please enter password'
	String get pleaseEnterPassword => 'Please enter password';

	/// en: 'Password must be at least 6 characters'
	String get passwordMustBeAtLeast6Characters => 'Password must be at least 6 characters';

	/// en: 'Please enter captcha'
	String get pleaseEnterCaptcha => 'Please enter captcha';

	/// en: 'Captcha'
	String get captcha => 'Captcha';

	/// en: 'Refresh Captcha'
	String get refreshCaptcha => 'Refresh Captcha';

	/// en: 'Captcha not loaded'
	String get captchaNotLoaded => 'Captcha not loaded';

	/// en: 'Login Success'
	String get loginSuccess => 'Login Success';

	/// en: 'Logged in. Loading your profile…'
	String get loginSuccessProfilePending => 'Logged in. Loading your profile…';

	/// en: 'Email verification sent'
	String get emailVerificationSent => 'Email verification sent';

	/// en: 'Not Logged In'
	String get notLoggedIn => 'Not Logged In';

	/// en: 'Click to Login'
	String get clickToLogin => 'Click to Login';

	/// en: 'Are you sure you want to logout?'
	String get logoutConfirmation => 'Are you sure you want to logout?';

	/// en: 'Logout Success'
	String get logoutSuccess => 'Logout Success';

	/// en: 'Logout Failed'
	String get logoutFailed => 'Logout Failed';

	/// en: 'Username or Email'
	String get usernameOrEmail => 'Username or Email';

	/// en: 'Please enter username or email'
	String get pleaseEnterUsernameOrEmail => 'Please enter username or email';

	/// en: 'Remember Username'
	String get rememberMe => 'Remember Username';

	/// en: 'Register on the official website'
	String get registerNoticeTitle => 'Register on the official website';

	/// en: 'In-app registration is no longer available. Please head to the official Iwara website to create your account, then come back here to log in.'
	String get registerNoticeDescription => 'In-app registration is no longer available. Please head to the official Iwara website to create your account, then come back here to log in.';

	/// en: 'After registering, return here and log in with your account.'
	String get registerNoticeReturnTip => 'After registering, return here and log in with your account.';

	/// en: 'Go to official website'
	String get goToOfficialWebsite => 'Go to official website';
}

// Path: errors
class TranslationsErrorsEn {
	TranslationsErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Error'
	String get error => 'Error';

	/// en: 'This field is required'
	String get required => 'This field is required';

	/// en: 'Invalid email address'
	String get invalidEmail => 'Invalid email address';

	/// en: 'Network error, please try again'
	String get networkError => 'Network error, please try again';

	/// en: 'Error while fetching'
	String get errorWhileFetching => 'Error while fetching';

	/// en: 'Comment content cannot be empty'
	String get commentCanNotBeEmpty => 'Comment content cannot be empty';

	/// en: 'Error while fetching replies, please check network connection'
	String get errorWhileFetchingReplies => 'Error while fetching replies, please check network connection';

	/// en: 'Can not find comment controller'
	String get canNotFindCommentController => 'Can not find comment controller';

	/// en: 'Error while loading gallery'
	String get errorWhileLoadingGallery => 'Error while loading gallery';

	/// en: 'How could there be no data? It can't be possible :<'
	String get howCouldThereBeNoDataItCantBePossible => 'How could there be no data? It can\'t be possible :<';

	/// en: 'Unsupported image format: ${str}'
	String unsupportedImageFormat({required Object str}) => 'Unsupported image format: ${str}';

	/// en: 'Invalid gallery ID'
	String get invalidGalleryId => 'Invalid gallery ID';

	/// en: 'Translation failed, please try again later'
	String get translationFailedPleaseTryAgainLater => 'Translation failed, please try again later';

	/// en: 'An error occurred, please try again later.'
	String get errorOccurred => 'An error occurred, please try again later.';

	/// en: 'Error occurred while processing request'
	String get errorOccurredWhileProcessingRequest => 'Error occurred while processing request';

	/// en: 'Error while fetching datas, please try again later'
	String get errorWhileFetchingDatas => 'Error while fetching datas, please try again later';

	/// en: 'Service not initialized'
	String get serviceNotInitialized => 'Service not initialized';

	/// en: 'Unknown type'
	String get unknownType => 'Unknown type';

	/// en: 'Error while opening link: ${link}'
	String errorWhileOpeningLink({required Object link}) => 'Error while opening link: ${link}';

	/// en: 'Invalid URL'
	String get invalidUrl => 'Invalid URL';

	/// en: 'Failed to operate'
	String get failedToOperate => 'Failed to operate';

	/// en: 'Permission Denied'
	String get permissionDenied => 'Permission Denied';

	/// en: 'You do not have permission to access this resource'
	String get youDoNotHavePermissionToAccessThisResource => 'You do not have permission to access this resource';

	/// en: 'Login Failed'
	String get loginFailed => 'Login Failed';

	/// en: 'Unknown Error'
	String get unknownError => 'Unknown Error';

	/// en: 'Session Expired'
	String get sessionExpired => 'Session Expired';

	/// en: 'Failed to fetch captcha'
	String get failedToFetchCaptcha => 'Failed to fetch captcha';

	/// en: 'Email already exists'
	String get emailAlreadyExists => 'Email already exists';

	/// en: 'Invalid Captcha'
	String get invalidCaptcha => 'Invalid Captcha';

	/// en: 'Register Failed'
	String get registerFailed => 'Register Failed';

	/// en: 'Failed to fetch comments'
	String get failedToFetchComments => 'Failed to fetch comments';

	/// en: 'Failed to fetch image detail'
	String get failedToFetchImageDetail => 'Failed to fetch image detail';

	/// en: 'Failed to fetch image list'
	String get failedToFetchImageList => 'Failed to fetch image list';

	/// en: 'Failed to fetch data'
	String get failedToFetchData => 'Failed to fetch data';

	/// en: 'Invalid parameter'
	String get invalidParameter => 'Invalid parameter';

	/// en: 'Please login first'
	String get pleaseLoginFirst => 'Please login first';

	/// en: 'Error while loading post'
	String get errorWhileLoadingPost => 'Error while loading post';

	/// en: 'Error while loading post detail'
	String get errorWhileLoadingPostDetail => 'Error while loading post detail';

	/// en: 'Invalid post ID'
	String get invalidPostId => 'Invalid post ID';

	/// en: 'Currently in force update state, cannot go back'
	String get forceUpdateNotPermittedToGoBack => 'Currently in force update state, cannot go back';

	/// en: 'Please login again'
	String get pleaseLoginAgain => 'Please login again';

	/// en: 'Invalid login, Please check your email and password'
	String get invalidLogin => 'Invalid login, Please check your email and password';

	/// en: 'Too many requests, please try again later'
	String get tooManyRequests => 'Too many requests, please try again later';

	/// en: 'Exceeds max length: ${max}'
	String exceedsMaxLength({required Object max}) => 'Exceeds max length: ${max}';

	/// en: 'Content cannot be empty'
	String get contentCanNotBeEmpty => 'Content cannot be empty';

	/// en: 'Title cannot be empty'
	String get titleCanNotBeEmpty => 'Title cannot be empty';

	/// en: 'Too many requests, please try again later, remaining'
	String get tooManyRequestsPleaseTryAgainLaterText => 'Too many requests, please try again later, remaining';

	/// en: '${num} hours'
	String remainingHours({required Object num}) => '${num} hours';

	/// en: '${num} minutes'
	String remainingMinutes({required Object num}) => '${num} minutes';

	/// en: '${num} seconds'
	String remainingSeconds({required Object num}) => '${num} seconds';

	/// en: 'Tag limit exceeded, limit: ${limit}'
	String tagLimitExceeded({required Object limit}) => 'Tag limit exceeded, limit: ${limit}';

	/// en: 'Failed to refresh'
	String get failedToRefresh => 'Failed to refresh';

	/// en: 'No permission'
	String get noPermission => 'No permission';

	/// en: 'Resource not found'
	String get resourceNotFound => 'Resource not found';

	/// en: 'Failed to save login credentials'
	String get failedToSaveCredentials => 'Failed to save login credentials';

	/// en: 'Failed to load saved credentials'
	String get failedToLoadSavedCredentials => 'Failed to load saved credentials';

	/// en: 'Content not found or has been deleted'
	String get notFound => 'Content not found or has been deleted';

	late final TranslationsErrorsNetworkEn network = TranslationsErrorsNetworkEn.internal(_root);
}

// Path: friends
class TranslationsFriendsEn {
	TranslationsFriendsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Click to restore friend'
	String get clickToRestoreFriend => 'Click to restore friend';

	/// en: 'Friends List'
	String get friendsList => 'Friends List';

	/// en: 'Friend Requests'
	String get friendRequests => 'Friend Requests';

	/// en: 'Friend Requests List'
	String get friendRequestsList => 'Friend Requests List';

	/// en: 'Removing friend...'
	String get removingFriend => 'Removing friend...';

	/// en: 'Failed to remove friend'
	String get failedToRemoveFriend => 'Failed to remove friend';

	/// en: 'Canceling friend request...'
	String get cancelingRequest => 'Canceling friend request...';

	/// en: 'Failed to cancel friend request'
	String get failedToCancelRequest => 'Failed to cancel friend request';
}

// Path: authorProfile
class TranslationsAuthorProfileEn {
	TranslationsAuthorProfileEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'No more data'
	String get noMoreDatas => 'No more data';

	/// en: 'User Profile'
	String get userProfile => 'User Profile';
}

// Path: favorites
class TranslationsFavoritesEn {
	TranslationsFavoritesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Click to restore favorite'
	String get clickToRestoreFavorite => 'Click to restore favorite';

	/// en: 'My Favorites'
	String get myFavorites => 'My Favorites';

	/// en: 'Remove selected favorites'
	String get batchCancelFavorite => 'Remove selected favorites';

	/// en: 'Remove the ${count} selected item(s) from favorites? You can restore them by tapping the cards afterwards.'
	String batchCancelFavoriteConfirm({required Object count}) => 'Remove the ${count} selected item(s) from favorites? You can restore them by tapping the cards afterwards.';

	/// en: 'Removed ${count} item(s) from favorites'
	String batchCancelFavoriteSuccess({required Object count}) => 'Removed ${count} item(s) from favorites';

	/// en: 'Removed ${success} item(s), ${failed} failed'
	String batchCancelFavoriteResult({required Object success, required Object failed}) => 'Removed ${success} item(s), ${failed} failed';
}

// Path: galleryDetail
class TranslationsGalleryDetailEn {
	TranslationsGalleryDetailEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Browse in space'
	String get browseInSpace => 'Browse in space';

	/// en: 'Gallery Detail'
	String get galleryDetail => 'Gallery Detail';

	/// en: 'View Gallery Detail'
	String get viewGalleryDetail => 'View Gallery Detail';

	/// en: 'Reset zoom'
	String get zoomReset => 'Reset zoom';

	/// en: 'Copy Link'
	String get copyLink => 'Copy Link';

	/// en: 'Copy Image'
	String get copyImage => 'Copy Image';

	/// en: 'Save As'
	String get saveAs => 'Save As';

	/// en: 'Save to Album'
	String get saveToAlbum => 'Save to Album';

	/// en: 'Published At'
	String get publishedAt => 'Published At';

	/// en: 'Views Count'
	String get viewsCount => 'Views Count';

	/// en: 'Image Library Function Introduction'
	String get imageLibraryFunctionIntroduction => 'Image Library Function Introduction';

	/// en: 'Right Click to Save Single Image'
	String get rightClickToSaveSingleImage => 'Right Click to Save Single Image';

	/// en: 'Batch Save'
	String get batchSave => 'Batch Save';

	/// en: 'Keyboard Left and Right to Switch'
	String get keyboardLeftAndRightToSwitch => 'Keyboard Left and Right to Switch';

	/// en: 'Keyboard Up and Down to Zoom'
	String get keyboardUpAndDownToZoom => 'Keyboard Up and Down to Zoom';

	/// en: 'Mouse Wheel to Switch'
	String get mouseWheelToSwitch => 'Mouse Wheel to Switch';

	/// en: 'CTRL + Mouse Wheel to Zoom'
	String get ctrlAndMouseWheelToZoom => 'CTRL + Mouse Wheel to Zoom';

	/// en: 'More Features to Be Discovered...'
	String get moreFeaturesToBeDiscovered => 'More Features to Be Discovered...';

	/// en: 'Author's Other Galleries'
	String get authorOtherGalleries => 'Author\'s Other Galleries';

	/// en: 'Related Galleries'
	String get relatedGalleries => 'Related Galleries';

	/// en: 'No other galleries from this author'
	String get authorNoOtherGalleries => 'No other galleries from this author';

	/// en: 'No related galleries'
	String get noRelatedGalleries => 'No related galleries';

	/// en: 'Scroll left'
	String get scrollLeft => 'Scroll left';

	/// en: 'Scroll right'
	String get scrollRight => 'Scroll right';

	/// en: 'Click Left and Right Edge to Switch Image'
	String get clickLeftAndRightEdgeToSwitchImage => 'Click Left and Right Edge to Switch Image';

	/// en: 'Landscape Fullscreen'
	String get rotateToLandscape => 'Landscape Fullscreen';

	/// en: 'Back to Portrait'
	String get backToPortrait => 'Back to Portrait';
}

// Path: playList
class TranslationsPlayListEn {
	TranslationsPlayListEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'My Play List'
	String get myPlayList => 'My Play List';

	/// en: 'Friendly Tips'
	String get friendlyTips => 'Friendly Tips';

	/// en: 'Dear User'
	String get dearUser => 'Dear User';

	/// en: 'iwara's play list system is not perfect yet'
	String get iwaraPlayListSystemIsNotPerfectYet => 'iwara\'s play list system is not perfect yet';

	/// en: 'Not support set cover'
	String get notSupportSetCover => 'Not support set cover';

	/// en: 'Not support delete list'
	String get notSupportDeleteList => 'Not support delete list';

	/// en: 'Not support set private'
	String get notSupportSetPrivate => 'Not support set private';

	/// en: 'Yes... create list will always exist and visible to everyone'
	String get yesCreateListWillAlwaysExistAndVisibleToEveryone => 'Yes... create list will always exist and visible to everyone';

	/// en: 'Small Suggestion'
	String get smallSuggestion => 'Small Suggestion';

	/// en: 'If you are more concerned about privacy, it is recommended to use the "like" function to collect content'
	String get useLikeToCollectContent => 'If you are more concerned about privacy, it is recommended to use the "like" function to collect content';

	/// en: 'If you have other suggestions or ideas, welcome to discuss on GitHub!'
	String get welcomeToDiscussOnGitHub => 'If you have other suggestions or ideas, welcome to discuss on GitHub!';

	/// en: 'I Understand'
	String get iUnderstand => 'I Understand';

	/// en: 'Search Playlists...'
	String get searchPlaylists => 'Search Playlists...';

	/// en: 'New Playlist Name'
	String get newPlaylistName => 'New Playlist Name';

	/// en: 'Create New Playlist'
	String get createNewPlaylist => 'Create New Playlist';

	/// en: 'Videos'
	String get videos => 'Videos';
}

// Path: search
class TranslationsSearchEn {
	TranslationsSearchEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search Scope'
	String get googleSearchScope => 'Search Scope';

	/// en: 'Search Tags...'
	String get searchTags => 'Search Tags...';

	/// en: 'Content Rating'
	String get contentRating => 'Content Rating';

	/// en: 'Remove Tag'
	String get removeTag => 'Remove Tag';

	/// en: 'Please enter search content'
	String get pleaseEnterSearchContent => 'Please enter search content';

	/// en: 'Exact'
	String get exactMatch => 'Exact';

	/// en: 'Matching the phrase exactly, and searching Chinese and Japanese titles too. Tap for a looser search.'
	String get exactMatchOnHint => 'Matching the phrase exactly, and searching Chinese and Japanese titles too. Tap for a looser search.';

	/// en: 'Loose matching — Iwara splits the words up. Tap to match the exact phrase.'
	String get exactMatchOffHint => 'Loose matching — Iwara splits the words up. Tap to match the exact phrase.';

	/// en: 'Also search the tag'
	String get tagExpansion => 'Also search the tag';

	/// en: 'Also searching the tag “${tags}” and its Japanese/English names — many uploads never put your word in the title.'
	String tagExpansionOnHint({required Object tags}) => 'Also searching the tag “${tags}” and its Japanese/English names — many uploads never put your word in the title.';

	/// en: 'Searching only your exact words. Turn on to also search the tag “${tags}” and its names in other languages.'
	String tagExpansionOffHint({required Object tags}) => 'Searching only your exact words. Turn on to also search the tag “${tags}” and its names in other languages.';

	/// en: 'Search History'
	String get searchHistory => 'Search History';

	/// en: 'Search Suggestion'
	String get searchSuggestion => 'Search Suggestion';

	/// en: 'Used Times'
	String get usedTimes => 'Used Times';

	/// en: 'Last Used'
	String get lastUsed => 'Last Used';

	/// en: 'No search history'
	String get noSearchHistoryRecords => 'No search history';

	/// en: 'Are you sure you want to clear all search history? This cannot be undone.'
	String get clearSearchHistoryConfirm => 'Are you sure you want to clear all search history? This cannot be undone.';

	/// en: 'Not support current search type ${searchType}, please wait for the update'
	String notSupportCurrentSearchType({required Object searchType}) => 'Not support current search type ${searchType}, please wait for the update';

	/// en: 'Search Result'
	String get searchResult => 'Search Result';

	/// en: 'Unsupported search type: ${searchType}'
	String unsupportedSearchType({required Object searchType}) => 'Unsupported search type: ${searchType}';

	/// en: 'Google Search'
	String get googleSearch => 'Google Search';

	/// en: '${webName} 's search function is not easy to use? Try Google Search!'
	String googleSearchHint({required Object webName}) => '${webName} \'s search function is not easy to use? Try Google Search!';

	/// en: 'Use the :site search operator of Google Search to search for content on the site. This is very useful when searching for videos, galleries, playlists, and users.'
	String get googleSearchDescription => 'Use the :site search operator of Google Search to search for content on the site. This is very useful when searching for videos, galleries, playlists, and users.';

	/// en: 'Enter keywords to search'
	String get googleSearchKeywordsHint => 'Enter keywords to search';

	/// en: 'Open Link Jump'
	String get openLinkJump => 'Open Link Jump';

	/// en: 'Google Search'
	String get googleSearchButton => 'Google Search';

	/// en: 'Please enter search keywords'
	String get pleaseEnterSearchKeywords => 'Please enter search keywords';

	/// en: 'Search query copied to clipboard'
	String get googleSearchQueryCopied => 'Search query copied to clipboard';

	/// en: 'Failed to open browser: ${error}'
	String googleSearchBrowserOpenFailed({required Object error}) => 'Failed to open browser: ${error}';

	/// en: 'Request timed out, please try again later'
	String get searchRequestTimeout => 'Request timed out, please try again later';

	/// en: 'Cannot connect to the server, please check your network connection'
	String get searchCannotConnectToServer => 'Cannot connect to the server, please check your network connection';

	/// en: 'Network connection failed, please check your network settings or try again later'
	String get searchNetworkError => 'Network connection failed, please check your network settings or try again later';

	/// en: 'Search failed, please try again later'
	String get searchFailedPleaseRetry => 'Search failed, please try again later';
}

// Path: mediaList
class TranslationsMediaListEn {
	TranslationsMediaListEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Introduction'
	String get personalIntroduction => 'Introduction';
}

// Path: settings
class TranslationsSettingsEn {
	TranslationsSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'List View Mode'
	String get listViewMode => 'List View Mode';

	/// en: 'Preview Effect'
	String get previewEffect => 'Preview Effect';

	/// en: 'Use Traditional Pagination Mode'
	String get useTraditionalPaginationMode => 'Use Traditional Pagination Mode';

	/// en: 'Enable traditional pagination mode, disable waterfall mode. Takes effect after re-rendering the page or restarting the app'
	String get useTraditionalPaginationModeDesc => 'Enable traditional pagination mode, disable waterfall mode. Takes effect after re-rendering the page or restarting the app';

	/// en: 'Show Video Progress Bottom Bar When Toolbar Hidden'
	String get showVideoProgressBottomBarWhenToolbarHidden => 'Show Video Progress Bottom Bar When Toolbar Hidden';

	/// en: 'This configuration determines whether the video progress bottom bar will be shown when the toolbar is hidden.'
	String get showVideoProgressBottomBarWhenToolbarHiddenDesc => 'This configuration determines whether the video progress bottom bar will be shown when the toolbar is hidden.';

	/// en: 'Seek Preview Size'
	String get seekPreviewSize => 'Seek Preview Size';

	/// en: 'How large the preview window above the progress bar is. It already follows the player size and the video's aspect ratio; this only nudges it.'
	String get seekPreviewSizeDesc => 'How large the preview window above the progress bar is. It already follows the player size and the video\'s aspect ratio; this only nudges it.';

	/// en: 'Small'
	String get seekPreviewSizeSmall => 'Small';

	/// en: 'Standard'
	String get seekPreviewSizeStandard => 'Standard';

	/// en: 'Large'
	String get seekPreviewSizeLarge => 'Large';

	/// en: 'The size derived from the player and the video'
	String get seekPreviewSizeStandardDesc => 'The size derived from the player and the video';

	/// en: 'Show the "Up next" handle'
	String get showFullscreenUpNextHint => 'Show the "Up next" handle';

	/// en: 'Shows a small handle on the right edge of the player that opens the queue drawer (source / playlist / watch later). There is no other way in once it is off.'
	String get showFullscreenUpNextHintDesc => 'Shows a small handle on the right edge of the player that opens the queue drawer (source / playlist / watch later). There is no other way in once it is off.';

	/// en: 'Basic Settings'
	String get basicSettings => 'Basic Settings';

	/// en: 'Personalized Settings'
	String get personalizedSettings => 'Personalized Settings';

	/// en: 'Other Settings'
	String get otherSettings => 'Other Settings';

	/// en: 'Search Config'
	String get searchConfig => 'Search Config';

	/// en: 'This configuration determines whether the previous configuration will be used when playing videos again.'
	String get thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain => 'This configuration determines whether the previous configuration will be used when playing videos again.';

	/// en: 'Play Control'
	String get playControl => 'Play Control';

	/// en: 'Playback & Speed'
	String get playbackSpeedSettings => 'Playback & Speed';

	/// en: 'Playback Behavior'
	String get playbackBehaviorSettings => 'Playback Behavior';

	/// en: 'Theater & Enhancement'
	String get enhancementSettings => 'Theater & Enhancement';

	/// en: 'Fast Forward Time'
	String get fastForwardTime => 'Fast Forward Time';

	/// en: 'Fast forward time must be a positive integer.'
	String get fastForwardTimeMustBeAPositiveInteger => 'Fast forward time must be a positive integer.';

	/// en: 'Rewind Time'
	String get rewindTime => 'Rewind Time';

	/// en: 'Rewind time must be a positive integer.'
	String get rewindTimeMustBeAPositiveInteger => 'Rewind time must be a positive integer.';

	/// en: 'Long Press Playback Speed'
	String get longPressPlaybackSpeed => 'Long Press Playback Speed';

	/// en: 'Long press playback speed must be a positive number.'
	String get longPressPlaybackSpeedMustBeAPositiveNumber => 'Long press playback speed must be a positive number.';

	/// en: 'Default Playback Speed'
	String get defaultPlaybackSpeed => 'Default Playback Speed';

	/// en: 'Remember Playback Speed'
	String get rememberPlaybackSpeed => 'Remember Playback Speed';

	/// en: 'When enabled, the speed you set in the player is saved as the default and applied automatically to new videos.'
	String get rememberPlaybackSpeedDesc => 'When enabled, the speed you set in the player is saved as the default and applied automatically to new videos.';

	/// en: 'Repeat'
	String get repeat => 'Repeat';

	/// en: 'Render Vertical Video in Vertical Screen'
	String get renderVerticalVideoInVerticalScreen => 'Render Vertical Video in Vertical Screen';

	/// en: 'This configuration determines whether the video will be rendered in vertical screen when playing in full screen.'
	String get thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen => 'This configuration determines whether the video will be rendered in vertical screen when playing in full screen.';

	/// en: 'Remember Volume'
	String get rememberVolume => 'Remember Volume';

	/// en: 'This configuration determines whether the volume will be kept when playing videos again.'
	String get thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain => 'This configuration determines whether the volume will be kept when playing videos again.';

	/// en: 'Remember Brightness'
	String get rememberBrightness => 'Remember Brightness';

	/// en: 'This configuration determines whether the brightness will be kept when playing videos again.'
	String get thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain => 'This configuration determines whether the brightness will be kept when playing videos again.';

	/// en: 'Play Control Area'
	String get playControlArea => 'Play Control Area';

	/// en: 'Left and Right Control Area Width'
	String get leftAndRightControlAreaWidth => 'Left and Right Control Area Width';

	/// en: 'This configuration determines the width of the control areas on the left and right sides of the player.'
	String get thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer => 'This configuration determines the width of the control areas on the left and right sides of the player.';

	/// en: 'Proxy address cannot be empty.'
	String get proxyAddressCannotBeEmpty => 'Proxy address cannot be empty.';

	/// en: 'Invalid proxy address format. Please use the format of IP:port or domain name:port.'
	String get invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort => 'Invalid proxy address format. Please use the format of IP:port or domain name:port.';

	/// en: 'Proxy normal work.'
	String get proxyNormalWork => 'Proxy normal work.';

	/// en: 'Test proxy failed, status code: ${code}'
	String testProxyFailedWithStatusCode({required Object code}) => 'Test proxy failed, status code: ${code}';

	/// en: 'Test proxy failed, exception: ${exception}'
	String testProxyFailedWithException({required Object exception}) => 'Test proxy failed, exception: ${exception}';

	/// en: 'Proxy Config'
	String get proxyConfig => 'Proxy Config';

	late final TranslationsSettingsProxyEditorEn proxyEditor = TranslationsSettingsProxyEditorEn.internal(_root);

	/// en: 'This is http proxy address'
	String get thisIsHttpProxyAddress => 'This is http proxy address';

	/// en: 'Check Proxy'
	String get checkProxy => 'Check Proxy';

	/// en: 'Proxy Address'
	String get proxyAddress => 'Proxy Address';

	/// en: 'Please enter the URL of the proxy server, for example 127.0.0.1:8080'
	String get pleaseEnterTheUrlOfTheProxyServerForExample1270018080 => 'Please enter the URL of the proxy server, for example 127.0.0.1:8080';

	/// en: 'Enable Proxy'
	String get enableProxy => 'Enable Proxy';

	/// en: 'Left'
	String get left => 'Left';

	/// en: 'Middle'
	String get middle => 'Middle';

	/// en: 'Right'
	String get right => 'Right';

	/// en: 'Player Settings'
	String get playerSettings => 'Player Settings';

	/// en: 'Network Settings'
	String get networkSettings => 'Network Settings';

	/// en: 'Customize Your Playback Experience'
	String get customizeYourPlaybackExperience => 'Customize Your Playback Experience';

	/// en: 'Choose Your Favorite App Appearance'
	String get chooseYourFavoriteAppAppearance => 'Choose Your Favorite App Appearance';

	/// en: 'Configure Your Proxy Server'
	String get configureYourProxyServer => 'Configure Your Proxy Server';

	/// en: 'Settings'
	String get settings => 'Settings';

	/// en: 'Theme Settings'
	String get themeSettings => 'Theme Settings';

	/// en: 'Follow System'
	String get followSystem => 'Follow System';

	/// en: 'Light Mode'
	String get lightMode => 'Light Mode';

	/// en: 'Dark Mode'
	String get darkMode => 'Dark Mode';

	/// en: 'Preset Theme'
	String get presetTheme => 'Preset Theme';

	/// en: 'Basic Theme'
	String get basicTheme => 'Basic Theme';

	/// en: 'Need to restart the app to apply the settings'
	String get needRestartToApply => 'Need to restart the app to apply the settings';

	/// en: 'The theme settings need to restart the app to apply the settings'
	String get themeNeedRestartDescription => 'The theme settings need to restart the app to apply the settings';

	/// en: 'About'
	String get about => 'About';

	/// en: 'Diagnostics & Feedback'
	String get diagnosticsAndFeedback => 'Diagnostics & Feedback';

	/// en: 'Current Version'
	String get currentVersion => 'Current Version';

	/// en: 'Latest Version'
	String get latestVersion => 'Latest Version';

	/// en: 'Check for Updates'
	String get checkForUpdates => 'Check for Updates';

	/// en: 'Update'
	String get update => 'Update';

	/// en: 'New Version Available'
	String get newVersionAvailable => 'New Version Available';

	/// en: 'Project Home'
	String get projectHome => 'Project Home';

	/// en: 'Release'
	String get release => 'Release';

	/// en: 'Issue Report'
	String get issueReport => 'Issue Report';

	/// en: 'Open Source License'
	String get openSourceLicense => 'Open Source License';

	/// en: 'Check for updates failed, please try again later'
	String get checkForUpdatesFailed => 'Check for updates failed, please try again later';

	/// en: 'Auto Check Update'
	String get autoCheckUpdate => 'Auto Check Update';

	/// en: 'Update Content'
	String get updateContent => 'Update Content';

	/// en: 'Release Date'
	String get releaseDate => 'Release Date';

	/// en: 'Ignore This Version'
	String get ignoreThisVersion => 'Ignore This Version';

	/// en: 'This is a mandatory update. Please update to the latest version as soon as possible'
	String get forceUpdateTip => 'This is a mandatory update. Please update to the latest version as soon as possible';

	/// en: 'View Changelog'
	String get viewChangelog => 'View Changelog';

	/// en: 'Already the latest version'
	String get alreadyLatestVersion => 'Already the latest version';

	/// en: 'App Settings'
	String get appSettings => 'App Settings';

	/// en: 'Configure Your App Settings'
	String get configureYourAppSettings => 'Configure Your App Settings';

	/// en: 'History'
	String get history => 'History';

	/// en: 'Auto Record History'
	String get autoRecordHistory => 'Auto Record History';

	/// en: 'Auto record the videos and images you have watched'
	String get autoRecordHistoryDesc => 'Auto record the videos and images you have watched';

	/// en: 'Auto Clean History'
	String get autoDeleteHistory => 'Auto Clean History';

	/// en: 'Automatically delete browsing history older than the retention days on startup (off by default)'
	String get autoDeleteHistoryDesc => 'Automatically delete browsing history older than the retention days on startup (off by default)';

	/// en: 'Retention Days'
	String get autoDeleteHistoryDays => 'Retention Days';

	/// en: 'Keep the last ${num} days'
	String autoDeleteHistoryDaysValue({required Object num}) => 'Keep the last ${num} days';

	/// en: 'Please enter a valid number of days (at least 1)'
	String get autoDeleteHistoryDaysInvalid => 'Please enter a valid number of days (at least 1)';

	/// en: 'Show Unprocessed Markdown Text'
	String get showUnprocessedMarkdownText => 'Show Unprocessed Markdown Text';

	/// en: 'Show the original text of the markdown'
	String get showUnprocessedMarkdownTextDesc => 'Show the original text of the markdown';

	/// en: 'Markdown'
	String get markdown => 'Markdown';

	/// en: 'Privacy Mode'
	String get activeBackgroundPrivacyMode => 'Privacy Mode';

	/// en: 'Block screenshots and screen recording, and hide the screen in the background'
	String get activeBackgroundPrivacyModeDesc => 'Block screenshots and screen recording, and hide the screen in the background';

	/// en: 'Hide the screen when the app goes to the background (this platform cannot block screenshots)'
	String get activeBackgroundPrivacyModeDescNonAndroid => 'Hide the screen when the app goes to the background (this platform cannot block screenshots)';

	/// en: 'Block screenshots and screen recording'
	String get activeBackgroundPrivacyModeDescScreenshotOnly => 'Block screenshots and screen recording';

	/// en: 'Privacy'
	String get privacy => 'Privacy';

	/// en: 'App Lock'
	String get appLock => 'App Lock';

	/// en: 'Enable app lock'
	String get appLockEnabled => 'Enable app lock';

	/// en: 'Require a PIN or biometrics to open the app; the background preview is hidden automatically'
	String get appLockEnabledDesc => 'Require a PIN or biometrics to open the app; the background preview is hidden automatically';

	/// en: 'On · PIN protected'
	String get appLockEnabledSummary => 'On · PIN protected';

	/// en: 'Off'
	String get appLockDisabledSummary => 'Off';

	/// en: 'Lock after leaving app'
	String get appLockTimeout => 'Lock after leaving app';

	/// en: 'Time allowed in the background before authentication is required'
	String get appLockTimeoutDesc => 'Time allowed in the background before authentication is required';

	/// en: 'Lock after screen lock'
	String get appLockAfterScreenOff => 'Lock after screen lock';

	/// en: 'Require authentication after the device screen is locked'
	String get appLockAfterScreenOffDesc => 'Require authentication after the device screen is locked';

	/// en: 'Disabled'
	String get appLockTimeoutDisabled => 'Disabled';

	/// en: 'Immediately'
	String get appLockImmediately => 'Immediately';

	/// en: '${seconds} seconds'
	String appLockSeconds({required Object seconds}) => '${seconds} seconds';

	/// en: '${minutes} minutes'
	String appLockMinutes({required Object minutes}) => '${minutes} minutes';

	/// en: 'Use biometrics'
	String get appLockUseBiometrics => 'Use biometrics';

	/// en: 'Unlock with fingerprint or face recognition'
	String get appLockUseBiometricsDesc => 'Unlock with fingerprint or face recognition';

	/// en: 'No enrolled biometrics are available on this device'
	String get appLockBiometricsUnavailable => 'No enrolled biometrics are available on this device';

	/// en: 'Set PIN'
	String get appLockSetPin => 'Set PIN';

	/// en: 'Enter PIN'
	String get appLockEnterPin => 'Enter PIN';

	/// en: 'Confirm PIN'
	String get appLockConfirmPin => 'Confirm PIN';

	/// en: 'Enter current PIN'
	String get appLockCurrentPin => 'Enter current PIN';

	/// en: 'Enter new PIN'
	String get appLockNewPin => 'Enter new PIN';

	/// en: 'PIN must contain 4–8 digits'
	String get appLockPinRequirements => 'PIN must contain 4–8 digits';

	/// en: 'PINs do not match'
	String get appLockPinsDoNotMatch => 'PINs do not match';

	/// en: 'Incorrect PIN'
	String get appLockInvalidPin => 'Incorrect PIN';

	/// en: 'Could not securely save the PIN'
	String get appLockSetupFailed => 'Could not securely save the PIN';

	/// en: 'Enter PIN to disable app lock'
	String get appLockDisable => 'Enter PIN to disable app lock';

	/// en: 'Change PIN'
	String get appLockChangePin => 'Change PIN';

	/// en: 'Lock now'
	String get appLockNow => 'Lock now';

	/// en: 'Unlock'
	String get appLockUnlock => 'Unlock';

	/// en: 'Locked'
	String get appLockLockedTitle => 'Locked';

	/// en: 'Authenticate to continue'
	String get appLockLockedDesc => 'Authenticate to continue';

	/// en: 'Authenticate to unlock'
	String get appLockAuthenticateReason => 'Authenticate to unlock';

	/// en: 'Authenticate to enable biometric unlock'
	String get appLockEnableBiometricsReason => 'Authenticate to enable biometric unlock';

	/// en: 'Biometric authentication was not completed'
	String get appLockBiometricFailed => 'Biometric authentication was not completed';

	/// en: 'Too many attempts. Try again in ${seconds}s'
	String appLockTooManyAttempts({required Object seconds}) => 'Too many attempts. Try again in ${seconds}s';

	/// en: 'Can't read the app lock credential'
	String get appLockCredentialUnavailableTitle => 'Can\'t read the app lock credential';

	/// en: 'The system secure storage is temporarily unavailable, or the credential is corrupted. The app stays locked. Try again first; if it keeps failing you can reset the app lock, which turns it off and clears the saved PIN.'
	String get appLockCredentialUnavailableDesc => 'The system secure storage is temporarily unavailable, or the credential is corrupted. The app stays locked. Try again first; if it keeps failing you can reset the app lock, which turns it off and clears the saved PIN.';

	/// en: 'Retry'
	String get appLockRetry => 'Retry';

	/// en: 'Reset app lock'
	String get appLockReset => 'Reset app lock';

	/// en: 'Reset'
	String get appLockResetAction => 'Reset';

	/// en: 'Reset app lock?'
	String get appLockResetConfirmTitle => 'Reset app lock?';

	/// en: 'This turns off the app lock and clears the saved PIN and biometric setting. You can set it up again afterwards.'
	String get appLockResetConfirmDesc => 'This turns off the app lock and clears the saved PIN and biometric setting. You can set it up again afterwards.';

	/// en: 'Credential read succeeded. Enter your PIN.'
	String get appLockRetrySucceeded => 'Credential read succeeded. Enter your PIN.';

	/// en: 'Still unable to read the credential'
	String get appLockRetryFailed => 'Still unable to read the credential';

	/// en: 'Forum'
	String get forum => 'Forum';

	/// en: 'News'
	String get news => 'News';

	/// en: 'Community'
	String get community => 'Community';

	/// en: 'Disable Forum Reply Quote'
	String get disableForumReplyQuote => 'Disable Forum Reply Quote';

	/// en: 'Disable carrying replied floor information when replying in forum'
	String get disableForumReplyQuoteDesc => 'Disable carrying replied floor information when replying in forum';

	/// en: 'Theater Mode'
	String get theaterMode => 'Theater Mode';

	/// en: 'The black bars around the video glow with soft light from the current frame, following the video'
	String get theaterModeDesc => 'The black bars around the video glow with soft light from the current frame, following the video';

	/// en: 'App Links'
	String get appLinks => 'App Links';

	/// en: 'Default Browse'
	String get defaultBrowser => 'Default Browse';

	/// en: 'Please open the default link configuration item in the system settings and add the iwara.tv website link'
	String get defaultBrowserDesc => 'Please open the default link configuration item in the system settings and add the iwara.tv website link';

	/// en: 'Theme Mode'
	String get themeMode => 'Theme Mode';

	/// en: 'This configuration determines the theme mode of the app'
	String get themeModeDesc => 'This configuration determines the theme mode of the app';

	/// en: 'Rendering quality'
	String get glassQuality => 'Rendering quality';

	/// en: 'Automatic'
	String get glassQualityAuto => 'Automatic';

	/// en: 'Adapts to frame time; refraction can change as quality adjusts'
	String get glassQualityAutoDesc => 'Adapts to frame time; refraction can change as quality adjusts';

	/// en: 'Smooth'
	String get glassQualityStandard => 'Smooth';

	/// en: 'Full refraction'
	String get glassQualityPremium => 'Full refraction';

	/// en: 'Preview'
	String get glassPreview => 'Preview';

	/// en: 'Opacity'
	String get glassOpacity => 'Opacity';

	/// en: 'Background blur (sigma)'
	String get glassBlur => 'Background blur (sigma)';

	/// en: 'Navigation'
	String get glassTargetNav => 'Navigation';

	/// en: 'Menu'
	String get glassTargetMenu => 'Menu';

	/// en: 'Lens thickness'
	String get glassThickness => 'Lens thickness';

	/// en: 'Refractive index'
	String get glassRefractiveIndex => 'Refractive index';

	/// en: 'Highlight intensity'
	String get glassLightIntensity => 'Highlight intensity';

	/// en: 'Background saturation'
	String get glassSaturation => 'Background saturation';

	/// en: 'Chromatic aberration'
	String get glassChromaticAberration => 'Chromatic aberration';

	/// en: 'Shadows'
	String get glassShadows => 'Shadows';

	/// en: 'Restore glass defaults'
	String get glassResetParameters => 'Restore glass defaults';

	/// en: 'Interface Material'
	String get glassEffect => 'Interface Material';

	/// en: 'Chooses the material used across the app — header capsules, menus, dialog buttons and the bottom navigation bar'
	String get glassEffectDesc => 'Chooses the material used across the app — header capsules, menus, dialog buttons and the bottom navigation bar';

	/// en: 'Liquid Glass'
	String get liquidGlassEffect => 'Liquid Glass';

	/// en: 'Configurable glass tint, refraction and blur, with liquid interactions'
	String get liquidGlassEffectDesc => 'Configurable glass tint, refraction and blur, with liquid interactions';

	/// en: 'Material'
	String get plainGlassEffect => 'Material';

	/// en: 'Standard Material 3 surfaces — opaque, no blur, no shadows. Best performance and battery life'
	String get plainGlassEffectDesc => 'Standard Material 3 surfaces — opaque, no blur, no shadows. Best performance and battery life';

	/// en: 'Pick your interface material'
	String get glassEffectIntroTitle => 'Pick your interface material';

	/// en: 'Headers, the tab bar and menus use liquid glass — real blur and refraction. If it feels slow on your device, or you prefer something plainer, switch to Material now (opaque surfaces, no blur, no shadows).'
	String get glassEffectIntroContent => 'Headers, the tab bar and menus use liquid glass — real blur and refraction. If it feels slow on your device, or you prefer something plainer, switch to Material now (opaque surfaces, no blur, no shadows).';

	/// en: 'You can change this any time in Settings → Theme → Interface Material.'
	String get glassEffectIntroHint => 'You can change this any time in Settings → Theme → Interface Material.';

	/// en: 'Keep it'
	String get glassEffectIntroDone => 'Keep it';

	/// en: 'Dynamic Color'
	String get dynamicColor => 'Dynamic Color';

	/// en: 'This configuration determines whether the app uses dynamic color'
	String get dynamicColorDesc => 'This configuration determines whether the app uses dynamic color';

	/// en: 'Use Dynamic Color'
	String get useDynamicColor => 'Use Dynamic Color';

	/// en: 'This configuration determines whether the app uses dynamic color'
	String get useDynamicColorDesc => 'This configuration determines whether the app uses dynamic color';

	/// en: 'Preset Colors'
	String get presetColors => 'Preset Colors';

	/// en: 'Custom Colors'
	String get customColors => 'Custom Colors';

	/// en: 'Dynamic color is on, so preset/custom colors are unavailable. Turn off dynamic color first.'
	String get customColorsDisabledByDynamicColor => 'Dynamic color is on, so preset/custom colors are unavailable. Turn off dynamic color first.';

	/// en: 'Pick Color'
	String get pickColor => 'Pick Color';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'No custom colors'
	String get noCustomColors => 'No custom colors';

	/// en: 'Record and Restore Playback Progress'
	String get recordAndRestorePlaybackProgress => 'Record and Restore Playback Progress';

	/// en: 'Auto Play Video on First Enter'
	String get autoPlayVideoOnFirstEnter => 'Auto Play Video on First Enter';

	/// en: 'This setting determines whether the video starts playing automatically when first entering the video page.'
	String get autoPlayVideoOnFirstEnterDesc => 'This setting determines whether the video starts playing automatically when first entering the video page.';

	/// en: 'Enter Fullscreen Automatically'
	String get autoEnterFullscreen => 'Enter Fullscreen Automatically';

	/// en: 'When the player should go fullscreen on its own. Private, deleted and external videos are always left alone, as is picture-in-picture.'
	String get autoEnterFullscreenDesc => 'When the player should go fullscreen on its own. Private, deleted and external videos are always left alone, as is picture-in-picture.';

	/// en: 'Off'
	String get autoEnterFullscreenOff => 'Off';

	/// en: 'Never enter fullscreen on its own'
	String get autoEnterFullscreenOffDesc => 'Never enter fullscreen on its own';

	/// en: 'When Playback Starts'
	String get autoEnterFullscreenOnPlaybackStart => 'When Playback Starts';

	/// en: 'Go fullscreen the moment playback actually starts'
	String get autoEnterFullscreenOnPlaybackStartDesc => 'Go fullscreen the moment playback actually starts';

	/// en: 'On Opening The Video'
	String get autoEnterFullscreenOnDetailPageEnter => 'On Opening The Video';

	/// en: 'Go fullscreen as soon as the video page opens, without waiting for playback'
	String get autoEnterFullscreenOnDetailPageEnterDesc => 'Go fullscreen as soon as the video page opens, without waiting for playback';

	/// en: 'Fullscreen Type'
	String get autoEnterFullscreenKind => 'Fullscreen Type';

	/// en: 'Which kind of fullscreen to enter automatically. Desktop only.'
	String get autoEnterFullscreenKindDesc => 'Which kind of fullscreen to enter automatically. Desktop only.';

	/// en: 'System Fullscreen'
	String get autoEnterFullscreenKindSystem => 'System Fullscreen';

	/// en: 'Let the window manager take the window fullscreen'
	String get autoEnterFullscreenKindSystemDesc => 'Let the window manager take the window fullscreen';

	/// en: 'App Fullscreen'
	String get autoEnterFullscreenKindApp => 'App Fullscreen';

	/// en: 'Keep the window as it is and turn the whole app into the player'
	String get autoEnterFullscreenKindAppDesc => 'Keep the window as it is and turn the whole app into the player';

	/// en: 'Picture-in-picture when leaving'
	String get autoEnterPipOnLeave => 'Picture-in-picture when leaving';

	/// en: 'While a video is playing on its detail page or in fullscreen, going home or switching apps shrinks it into picture-in-picture. Not when paused, or while app lock or background privacy mode is on'
	String get autoEnterPipOnLeaveDesc => 'While a video is playing on its detail page or in fullscreen, going home or switching apps shrinks it into picture-in-picture. Not when paused, or while app lock or background privacy mode is on';

	/// en: 'Signature'
	String get signature => 'Signature';

	/// en: 'Enable Signature'
	String get enableSignature => 'Enable Signature';

	/// en: 'This configuration determines whether the app will add signature when replying'
	String get enableSignatureDesc => 'This configuration determines whether the app will add signature when replying';

	/// en: 'Enter Signature'
	String get enterSignature => 'Enter Signature';

	/// en: 'Edit Signature'
	String get editSignature => 'Edit Signature';

	/// en: 'Signature Content'
	String get signatureContent => 'Signature Content';

	/// en: 'Preview'
	String get signaturePreview => 'Preview';

	/// en: 'Your message goes here'
	String get signatureSampleBody => 'Your message goes here';

	/// en: 'Regenerate'
	String get signatureRegenerate => 'Regenerate';

	/// en: 'Not set'
	String get signatureNotSet => 'Not set';

	/// en: 'Your signature is appended after the body, separated by a horizontal rule. The app adds the rule for you — just write the line below.'
	String get signatureRuleHint => 'Your signature is appended after the body, separated by a horizontal rule. The app adds the rule for you — just write the line below.';

	/// en: 'Insert a variable'
	String get signatureInsertVariable => 'Insert a variable';

	/// en: 'Date'
	String get varDate => 'Date';

	/// en: 'Time'
	String get varTime => 'Time';

	/// en: 'Date & time'
	String get varDatetime => 'Date & time';

	/// en: 'Weekday'
	String get varWeekday => 'Weekday';

	/// en: 'Platform'
	String get varPlatform => 'Platform';

	/// en: 'Random pick'
	String get varPick => 'Random pick';

	/// en: 'Title'
	String get varTitle => 'Title';

	/// en: 'Author'
	String get varAuthor => 'Author';

	/// en: 'Tags'
	String get varTags => 'Tags';

	/// en: 'Section'
	String get varSection => 'Section';

	/// en: 'Replying to'
	String get varReplyTo => 'Replying to';

	/// en: 'Playback position'
	String get varPlaytime => 'Playback position';

	/// en: 'Context variables'
	String get signatureContextGroup => 'Context variables';

	/// en: 'Filled in from wherever you post: a video page knows the title, author, tags and playback position; the forum knows the section and the floor. The column on the right shows sample values — anything that cannot be filled simply disappears when you send.'
	String get signatureContextHint => 'Filled in from wherever you post: a video page knows the title, author, tags and playback position; the forum knows the section and the floor. The column on the right shows sample values — anything that cannot be filled simply disappears when you send.';

	/// en: 'Depends on the page'
	String get signatureContextValue => 'Depends on the page';

	/// en: 'Floor'
	String get varFloor => 'Floor';

	/// en: 'Video length'
	String get varDuration => 'Video length';

	/// en: 'Not sure what to write? Tap one to use it, then edit it. What you see below is how it will actually look.'
	String get signatureRecipesHint => 'Not sure what to write? Tap one to use it, then edit it. What you see below is how it will actually look.';

	/// en: 'What I am watching'
	String get recipeWatchingName => 'What I am watching';

	/// en: 'Watching %title% · %date%'
	String get recipeWatchingTemplate => 'Watching %title% · %date%';

	/// en: 'Where I got to'
	String get recipeTimestampName => 'Where I got to';

	/// en: 'At %playtime% of %duration%'
	String get recipeTimestampTemplate => 'At %playtime% of %duration%';

	/// en: 'Quote of the day'
	String get recipeHitokotoName => 'Quote of the day';

	/// en: 'Quote of the day: %hitokoto%'
	String get recipeHitokotoTemplate => 'Quote of the day: %hitokoto%';

	/// en: 'Let the AI write it'
	String get recipeAiName => 'Let the AI write it';

	/// en: '%ai_hitokoto%'
	String get recipeAiTemplate => '%ai_hitokoto%';

	/// en: 'Say hi when replying'
	String get recipeReplyName => 'Say hi when replying';

	/// en: 'Re: %reply_to% · sent from %platform%'
	String get recipeReplyTemplate => 'Re: %reply_to% · sent from %platform%';

	/// en: 'Rotating mood'
	String get recipeMoodName => 'Rotating mood';

	/// en: 'Mood today: %pick:great|so-so|do not ask%'
	String get recipeMoodTemplate => 'Mood today: %pick:great|so-so|do not ask%';

	/// en: 'Examples'
	String get signatureRecipesTitle => 'Examples';

	/// en: 'More examples'
	String get signatureRecipesMore => 'More examples';

	/// en: 'On a video'
	String get signatureSceneVideo => 'On a video';

	/// en: 'In the forum'
	String get signatureSceneForum => 'In the forum';

	/// en: 'On a profile'
	String get signatureSceneAuthor => 'On a profile';

	/// en: 'No context'
	String get signatureSceneNone => 'No context';

	/// en: 'The sample content comes from what you watched most recently. When you actually post, it uses the page you are on.'
	String get signatureSceneFromHistory => 'The sample content comes from what you watched most recently. When you actually post, it uses the page you are on.';

	/// en: 'No history yet, so a stand-in example is used. When you actually post, it uses the page you are on.'
	String get signatureSceneFromDemo => 'No history yet, so a stand-in example is used. When you actually post, it uses the page you are on.';

	/// en: 'Dancing in the Moonlight'
	String get signatureDemoVideoTitle => 'Dancing in the Moonlight';

	/// en: 'Hoshino'
	String get signatureDemoAuthor => 'Hoshino';

	/// en: 'mmd 4k 60fps'
	String get signatureDemoTags => 'mmd 4k 60fps';

	/// en: 'Any advice on quality settings?'
	String get signatureDemoThreadTitle => 'Any advice on quality settings?';

	/// en: 'General'
	String get signatureDemoSection => 'General';

	/// en: 'Slow is smooth, smooth is fast.'
	String get signatureDemoQuote => 'Slow is smooth, smooth is fast.';

	/// en: 'That turn around the three-minute mark was worth the whole thing.'
	String get signatureDemoAiQuote => 'That turn around the three-minute mark was worth the whole thing.';

	/// en: 'While watching'
	String get signatureRecipeGroupWatching => 'While watching';

	/// en: 'When replying'
	String get signatureRecipeGroupReplying => 'When replying';

	/// en: 'In the forum'
	String get signatureRecipeGroupForum => 'In the forum';

	/// en: 'A new line every day'
	String get signatureRecipeGroupDaily => 'A new line every day';

	/// en: 'Let the AI write it'
	String get signatureRecipeGroupAi => 'Let the AI write it';

	/// en: 'Author and tags'
	String get recipeAuthorTagsName => 'Author and tags';

	/// en: '%author% · %tags%'
	String get recipeAuthorTagsTemplate => '%author% · %tags%';

	/// en: 'Replying to a floor'
	String get recipeFloorName => 'Replying to a floor';

	/// en: 'From floor %floor% · re %reply_to%'
	String get recipeFloorTemplate => 'From floor %floor% · re %reply_to%';

	/// en: 'Name the board'
	String get recipeSectionName => 'Name the board';

	/// en: 'From the %section% board'
	String get recipeSectionTemplate => 'From the %section% board';

	/// en: 'Date plus a quote'
	String get recipeDailyName => 'Date plus a quote';

	/// en: '%date% %weekday% · %hitokoto%'
	String get recipeDailyTemplate => '%date% %weekday% · %hitokoto%';

	/// en: 'Data sources'
	String get signatureSources => 'Data sources';

	/// en: 'Translate into my language'
	String get signatureAutoTranslate => 'Translate into my language';

	/// en: 'Quote sources like Hitokoto only serve Chinese. The line is translated right before it goes out.'
	String get signatureAutoTranslateDesc => 'Quote sources like Hitokoto only serve Chinese. The line is translated right before it goes out.';

	/// en: 'Add a data source'
	String get signatureWizardTitle => 'Add a data source';

	/// en: 'Endpoint address'
	String get signatureWizardUrlTitle => 'Endpoint address';

	/// en: 'Enter a URL that returns a line of text. The button below actually calls it, so you can see what comes back.'
	String get signatureWizardUrlHint => 'Enter a URL that returns a line of text. The button below actually calls it, so you can see what comes back.';

	/// en: 'Fetch it'
	String get signatureWizardFetch => 'Fetch it';

	/// en: 'Skip and just rename'
	String get signatureWizardSkipTest => 'Skip and just rename';

	/// en: 'Pick the part you want'
	String get signatureWizardPickTitle => 'Pick the part you want';

	/// en: 'This is what that endpoint returned. Tap the line you want your signature to show.'
	String get signatureWizardPickHint => 'This is what that endpoint returned. Tap the line you want your signature to show.';

	/// en: 'This endpoint returned plain text, so the whole thing is what gets shown.'
	String get signatureWizardPickPlainHint => 'This endpoint returned plain text, so the whole thing is what gets shown.';

	/// en: 'The whole response'
	String get signatureWizardWholeBody => 'The whole response';

	/// en: 'Give it a name'
	String get signatureWizardNameTitle => 'Give it a name';

	/// en: 'The name is just for you. The reference name below is what your signature uses to point at it.'
	String get signatureWizardNameHint => 'The name is just for you. The reference name below is what your signature uses to point at it.';

	/// en: 'Next'
	String get signatureWizardNext => 'Next';

	/// en: 'Done'
	String get signatureWizardDone => 'Done';

	/// en: 'Remove HTML tags'
	String get signatureWizardStripHtml => 'Remove HTML tags';

	/// en: 'Advanced: extract with a pattern'
	String get signatureWizardAdvanced => 'Advanced: extract with a pattern';

	/// en: 'Regular expression; the first capture group wins'
	String get signatureWizardExtractHint => 'Regular expression; the first capture group wins';

	/// en: 'That pattern did not match, so the text is left as is'
	String get signatureWizardExtractMissed => 'That pattern did not match, so the text is left as is';

	/// en: 'Pick a source'
	String get signatureWizardChooseTitle => 'Pick a source';

	/// en: 'Tap a ready-made one and you are done. Or point at any endpoint of your own.'
	String get signatureWizardChooseHint => 'Tap a ready-made one and you are done. Or point at any endpoint of your own.';

	/// en: 'Use my own endpoint'
	String get signatureWizardCustomSource => 'Use my own endpoint';

	/// en: 'Show where it came from'
	String get signatureWizardWithOrigin => 'Show where it came from';

	/// en: 'Pick a different one every time'
	String get signatureWizardRandomItem => 'Pick a different one every time';

	/// en: 'Append another field'
	String get signatureWizardSuffixTitle => 'Append another field';

	/// en: 'Nothing'
	String get signatureWizardSuffixNone => 'Nothing';

	/// en: 'Content'
	String get signatureOptFlavor => 'Content';

	/// en: 'Anything'
	String get signatureOptFlavorAny => 'Anything';

	/// en: 'Anime, manga & games'
	String get signatureOptFlavorOtaku => 'Anime, manga & games';

	/// en: 'Literature & poetry'
	String get signatureOptFlavorLiterary => 'Literature & poetry';

	/// en: 'Internet culture'
	String get signatureOptFlavorMeme => 'Internet culture';

	/// en: 'Length'
	String get signatureOptLength => 'Length';

	/// en: 'Any length'
	String get signatureOptLengthAny => 'Any length';

	/// en: 'Short lines only'
	String get signatureOptLengthShort => 'Short lines only';

	/// en: 'Restore default'
	String get signatureRestoreDefault => 'Restore default';

	/// en: 'Hitokoto (random quote)'
	String get signatureSourceHitokoto => 'Hitokoto (random quote)';

	/// en: 'AI-written line'
	String get signatureAiSourceName => 'AI-written line';

	/// en: 'This is the signature already written into this comment — the quote line and the AI line are plain text now, edit them however you like. Clear it to drop the signature.'
	String get signatureEditTextHint => 'This is the signature already written into this comment — the quote line and the AI line are plain text now, edit them however you like. Clear it to drop the signature.';

	/// en: 'Generating ${name}…'
	String signatureResolving({required Object name}) => 'Generating ${name}…';

	/// en: '(generated when you send)'
	String get signaturePendingValue => '(generated when you send)';

	/// en: 'A line the AI writes on the spot, new for every comment, using the AI provider you set up. Open it to see what it can see and tell it what to write.'
	String get signatureAiHint => 'A line the AI writes on the spot, new for every comment, using the AI provider you set up. Open it to see what it can see and tell it what to write.';

	/// en: 'No AI provider configured yet, so this source stays hidden in the variable panel.'
	String get signatureAiUnavailable => 'No AI provider configured yet, so this source stays hidden in the variable panel.';

	/// en: 'Restore default'
	String get signaturePromptReset => 'Restore default';

	/// en: 'Try it'
	String get signaturePromptTry => 'Try it';

	/// en: 'edited'
	String get signaturePromptEdited => 'edited';

	/// en: 'How the AI line is written'
	String get signatureAiSheetTitle => 'How the AI line is written';

	/// en: 'What the AI can see'
	String get signatureAiSeeTitle => 'What the AI can see';

	/// en: 'not available here'
	String get signatureAiFactUnavailable => 'not available here';

	/// en: 'Tap one to insert it into your instruction below.'
	String get signatureAiFactTapHint => 'Tap one to insert it into your instruction below.';

	/// en: 'Let it read what they said'
	String get signatureAiReadReply => 'Let it read what they said';

	/// en: 'When you reply to someone, also show it the text of their comment. Off by default: those are someone else's words.'
	String get signatureAiReadReplyDesc => 'When you reply to someone, also show it the text of their comment. Off by default: those are someone else\'s words.';

	/// en: 'Can't see: ${items}'
	String signatureAiCannotSee({required Object items}) => 'Can\'t see: ${items}';

	/// en: 'the comment you're writing'
	String get signatureAiCannotSeeDraft => 'the comment you\'re writing';

	/// en: 'what they said'
	String get signatureAiCannotSeeReply => 'what they said';

	/// en: 'your account'
	String get signatureAiCannotSeeAccount => 'your account';

	/// en: 'What it can see is sent only to the provider you set up in AI settings.'
	String get signatureAiPrivacy => 'What it can see is sent only to the provider you set up in AI settings.';

	/// en: 'What should it write'
	String get signatureAiWhatTitle => 'What should it write';

	/// en: 'A sentence or two in your own language is enough. Tap a chip above to insert it; anything this page can't provide simply disappears.'
	String get signatureAiWhatHint => 'A sentence or two in your own language is enough. Tap a chip above to insert it; anything this page can\'t provide simply disappears.';

	/// en: 'Filled in for "${scene}"'
	String signatureAiWhatPreview({required Object scene}) => 'Filled in for "${scene}"';

	/// en: 'Riff on what I'm looking at in one offhand line. Don't repeat the title.'
	String get signatureAiDefaultInstruction => 'Riff on what I\'m looking at in one offhand line. Don\'t repeat the title.';

	/// en: 'Format'
	String get signatureAiFormatTitle => 'Format';

	/// en: 'One line · no quotes · no attribution'
	String get signatureAiFormatFixed => 'One line · no quotes · no attribution';

	/// en: 'Length'
	String get signatureAiLength => 'Length';

	/// en: 'Short · ~40 chars'
	String get signatureAiLengthShort => 'Short · ~40 chars';

	/// en: 'Medium · ~70 chars'
	String get signatureAiLengthMedium => 'Medium · ~70 chars';

	/// en: 'Long · ~95 chars'
	String get signatureAiLengthLong => 'Long · ~95 chars';

	/// en: 'Language'
	String get signatureAiLanguage => 'Language';

	/// en: 'App language'
	String get signatureAiLanguageUi => 'App language';

	/// en: 'Match my comment'
	String get signatureAiLanguageDraft => 'Match my comment';

	/// en: 'Uses whatever script your comment is written in. The comment itself is never sent to the AI; if it can't tell, it uses the app language.'
	String get signatureAiLanguageDraftHint => 'Uses whatever script your comment is written in. The comment itself is never sent to the AI; if it can\'t tell, it uses the app language.';

	/// en: 'Allow emoji'
	String get signatureAiAllowEmoji => 'Allow emoji';

	/// en: 'Ideas'
	String get signatureAiRecipesTitle => 'Ideas';

	/// en: 'Tap one to use its instruction, then tweak it. The line underneath is a written example; tap Try it to see a real one.'
	String get signatureAiRecipesHint => 'Tap one to use its instruction, then tweak it. The line underneath is a written example; tap Try it to see a real one.';

	/// en: 'Example'
	String get signatureAiExample => 'Example';

	/// en: 'Turn on "Let it read what they said" above first'
	String get signatureAiRecipeNeedsReply => 'Turn on "Let it read what they said" above first';

	/// en: 'Try it'
	String get signatureAiTryTitle => 'Try it';

	/// en: 'Not tried yet. It will write one using the "${scene}" context.'
	String signatureAiTryEmpty({required Object scene}) => 'Not tried yet. It will write one using the "${scene}" context.';

	/// en: 'Set up an AI provider first to try it.'
	String get signatureAiTryNeedsProvider => 'Set up an AI provider first to try it.';

	/// en: 'What the AI actually receives'
	String get signatureAiWireTitle => 'What the AI actually receives';

	/// en: 'System prompt (built from the format above)'
	String get signatureAiWireSystem => 'System prompt (built from the format above)';

	/// en: 'User message (what it can see + your instruction)'
	String get signatureAiWireUser => 'User message (what it can see + your instruction)';

	/// en: 'The camera work is so much smoother than last time. New lighting too?'
	String get signatureDemoReplyText => 'The camera work is so much smoother than last time. New lighting too?';

	/// en: 'A quick reaction'
	String get aiRecipeFeelName => 'A quick reaction';

	/// en: 'Write the kind of line that slips out right after watching "%title%". Don't repeat the title.'
	String get aiRecipeFeelInstruction => 'Write the kind of line that slips out right after watching "%title%". Don\'t repeat the title.';

	/// en: 'Didn't know summer could look this quiet.'
	String get aiRecipeFeelExample => 'Didn\'t know summer could look this quiet.';

	/// en: 'Roast the title'
	String get aiRecipeRoastName => 'Roast the title';

	/// en: 'Roast the title "%title%" a little. Cheeky, not mean.'
	String get aiRecipeRoastInstruction => 'Roast the title "%title%" a little. Cheeky, not mean.';

	/// en: 'The title is braver than the video.'
	String get aiRecipeRoastExample => 'The title is braver than the video.';

	/// en: 'Hype the creator'
	String get aiRecipePraiseName => 'Hype the creator';

	/// en: 'Hype up %author% in one line. Be specific, and don't just shout their name.'
	String get aiRecipePraiseInstruction => 'Hype up %author% in one line. Be specific, and don\'t just shout their name.';

	/// en: 'That timing and taste can't be from this planet.'
	String get aiRecipePraiseExample => 'That timing and taste can\'t be from this planet.';

	/// en: '5-7-5 haiku'
	String get aiRecipeHaikuName => '5-7-5 haiku';

	/// en: 'Write a 5-7-5 haiku inspired by "%title%", with " / " between the three parts.'
	String get aiRecipeHaikuInstruction => 'Write a 5-7-5 haiku inspired by "%title%", with " / " between the three parts.';

	/// en: 'fan keeps on turning / screen light pooling on my face / night sinks one more inch'
	String get aiRecipeHaikuExample => 'fan keeps on turning / screen light pooling on my face / night sinks one more inch';

	/// en: 'Anime battle cry'
	String get aiRecipeChuuniName => 'Anime battle cry';

	/// en: 'Write a line an over-the-top anime character would shout, loosely tied to %tags%.'
	String get aiRecipeChuuniInstruction => 'Write a line an over-the-top anime character would shout, loosely tied to %tags%.';

	/// en: 'I'll take every last bit of this heat!'
	String get aiRecipeChuuniExample => 'I\'ll take every last bit of this heat!';

	/// en: 'Tag acrostic'
	String get aiRecipeAcrosticName => 'Tag acrostic';

	/// en: 'Work the words from %tags% into one sentence, in order, and make it read naturally.'
	String get aiRecipeAcrosticInstruction => 'Work the words from %tags% into one sentence, in order, and make it read naturally.';

	/// en: 'Every frame in 4K and my heart still can't keep up.'
	String get aiRecipeAcrosticExample => 'Every frame in 4K and my heart still can\'t keep up.';

	/// en: 'Time-of-day greeting'
	String get aiRecipeGreetName => 'Time-of-day greeting';

	/// en: 'It's %time% right now. Say hi in a way that fits the hour, then add a passing thought.'
	String get aiRecipeGreetInstruction => 'It\'s %time% right now. Say hi in a way that fits the hour, then add a passing thought.';

	/// en: '2 a.m. and still scrolling, so sleep is off the table again.'
	String get aiRecipeGreetExample => '2 a.m. and still scrolling, so sleep is off the table again.';

	/// en: 'Riff on their joke'
	String get aiRecipeEchoName => 'Riff on their joke';

	/// en: 'Pick up what %reply_to% just said and add one line that runs with it.'
	String get aiRecipeEchoInstruction => 'Pick up what %reply_to% just said and add one line that runs with it.';

	/// en: 'You're right, and I'm already on my third loop.'
	String get aiRecipeEchoExample => 'You\'re right, and I\'m already on my third loop.';

	/// en: 'Built-in variables'
	String get signatureVariablesGroup => 'Built-in variables';

	/// en: 'Needs network'
	String get signatureNeedsNetwork => 'Needs network';

	/// en: 'Built-in'
	String get signatureBuiltinSource => 'Built-in';

	/// en: 'That name is taken by a built-in variable'
	String get signatureSourceIdReserved => 'That name is taken by a built-in variable';

	/// en: 'Custom data sources'
	String get signatureSourcesTitle => 'Custom data sources';

	/// en: 'Point at any endpoint that returns a line of text and you can pull it into your signature.'
	String get signatureSourcesHint => 'Point at any endpoint that returns a line of text and you can pull it into your signature.';

	/// en: 'No data sources yet'
	String get signatureSourcesEmpty => 'No data sources yet';

	/// en: 'Add'
	String get signatureAddSource => 'Add';

	/// en: 'Edit data source'
	String get signatureEditSource => 'Edit data source';

	/// en: 'Name'
	String get signatureSourceName => 'Name';

	/// en: 'Reference name'
	String get signatureSourceId => 'Reference name';

	/// en: 'How your signature will refer to this source'
	String get signatureSourceIdHint => 'How your signature will refer to this source';

	/// en: 'Endpoint URL'
	String get signatureSourceUrl => 'Endpoint URL';

	/// en: 'Value path'
	String get signatureSourcePath => 'Value path';

	/// en: 'Leave empty if the whole response is the text. Use data.text to pick that field out of a JSON response.'
	String get signatureSourcePathHint => 'Leave empty if the whole response is the text. Use data.text to pick that field out of a JSON response.';

	/// en: 'Test'
	String get signatureSourceTest => 'Test';

	/// en: 'Got it'
	String get signatureSourceTestOk => 'Got it';

	/// en: 'Nothing came back'
	String get signatureSourceTestFailed => 'Nothing came back';

	/// en: 'Reference names take lowercase letters, digits and underscores only'
	String get signatureSourceIdInvalid => 'Reference names take lowercase letters, digits and underscores only';

	/// en: 'That reference name is already taken'
	String get signatureSourceIdDuplicate => 'That reference name is already taken';

	/// en: 'An endpoint URL is required'
	String get signatureSourceUrlRequired => 'An endpoint URL is required';

	/// en: 'Export App Configuration'
	String get exportConfig => 'Export App Configuration';

	/// en: 'Export settings and history (browsing history, playback progress, favorites, etc.) to a file for backup or transfer to another device. Download tasks are not included.'
	String get exportConfigDesc => 'Export settings and history (browsing history, playback progress, favorites, etc.) to a file for backup or transfer to another device. Download tasks are not included.';

	/// en: 'Import App Configuration'
	String get importConfig => 'Import App Configuration';

	/// en: 'Import app configuration from a file'
	String get importConfigDesc => 'Import app configuration from a file';

	/// en: 'Configuration exported successfully!'
	String get exportConfigSuccess => 'Configuration exported successfully!';

	/// en: 'Failed to export configuration'
	String get exportConfigFailed => 'Failed to export configuration';

	/// en: 'Configuration imported successfully!'
	String get importConfigSuccess => 'Configuration imported successfully!';

	/// en: 'Failed to import configuration'
	String get importConfigFailed => 'Failed to import configuration';

	/// en: 'Include sensitive info'
	String get exportIncludeSensitive => 'Include sensitive info';

	/// en: 'Includes API keys, session tokens and proxy address. Only enable when backing up to your own device.'
	String get exportIncludeSensitiveDesc => 'Includes API keys, session tokens and proxy address. Only enable when backing up to your own device.';

	/// en: 'Importing will overwrite your current settings and history (browsing history, playback progress, favorites, etc.). Continue?'
	String get importConfigOverwriteWarning => 'Importing will overwrite your current settings and history (browsing history, playback progress, favorites, etc.). Continue?';

	/// en: 'Import successful'
	String get importConfigRestartTitle => 'Import successful';

	/// en: 'Your configuration has been imported. Please fully close and reopen the app for all changes to take effect.'
	String get importConfigRestartContent => 'Your configuration has been imported. Please fully close and reopen the app for all changes to take effect.';

	/// en: 'History Update Logs'
	String get historyUpdateLogs => 'History Update Logs';

	/// en: 'No update logs available'
	String get noUpdateLogs => 'No update logs available';

	/// en: 'Version: {version}'
	String get versionLabel => 'Version: {version}';

	/// en: 'Release Date: {date}'
	String get releaseDateLabel => 'Release Date: {date}';

	/// en: 'No update content available'
	String get noChanges => 'No update content available';

	/// en: 'Interaction'
	String get interaction => 'Interaction';

	/// en: 'Enable Vibration'
	String get enableVibration => 'Enable Vibration';

	/// en: 'Enable vibration feedback when interacting with the app'
	String get enableVibrationDesc => 'Enable vibration feedback when interacting with the app';

	/// en: 'Keep Video Toolbar Visible'
	String get defaultKeepVideoToolbarVisible => 'Keep Video Toolbar Visible';

	/// en: 'This setting determines whether the video toolbar remains visible when first entering the video page.'
	String get defaultKeepVideoToolbarVisibleDesc => 'This setting determines whether the video toolbar remains visible when first entering the video page.';

	/// en: 'Mobile devices enable theater mode, which may cause performance issues. You can choose to enable it.'
	String get theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt => 'Mobile devices enable theater mode, which may cause performance issues. You can choose to enable it.';

	/// en: 'Vertical Screen Orientation After Entering Fullscreen'
	String get fullscreenOrientation => 'Vertical Screen Orientation After Entering Fullscreen';

	/// en: 'This setting determines the default screen orientation when entering fullscreen (mobile only)'
	String get fullscreenOrientationDesc => 'This setting determines the default screen orientation when entering fullscreen (mobile only)';

	/// en: 'Left Landscape'
	String get fullscreenOrientationLeftLandscape => 'Left Landscape';

	/// en: 'Right Landscape'
	String get fullscreenOrientationRightLandscape => 'Right Landscape';

	/// en: 'Screen Size'
	String get screenFit => 'Screen Size';

	/// en: 'Choose how the video fills the player area.'
	String get screenFitDesc => 'Choose how the video fills the player area.';

	/// en: 'Remember Screen Size'
	String get rememberScreenFit => 'Remember Screen Size';

	/// en: 'Apply the selected size to videos opened later.'
	String get rememberScreenFitDesc => 'Apply the selected size to videos opened later.';

	/// en: 'Fit'
	String get screenFitFit => 'Fit';

	/// en: 'Show the entire frame while keeping the aspect ratio'
	String get screenFitFitDesc => 'Show the entire frame while keeping the aspect ratio';

	/// en: 'Stretch'
	String get screenFitStretch => 'Stretch';

	/// en: 'Fill the player area; the image may be distorted'
	String get screenFitStretchDesc => 'Fill the player area; the image may be distorted';

	/// en: 'Fill'
	String get screenFitCover => 'Fill';

	/// en: 'Fill the player area keeping the aspect ratio; overflow is cropped'
	String get screenFitCoverDesc => 'Fill the player area keeping the aspect ratio; overflow is cropped';

	/// en: 'Force this aspect ratio; the image may be distorted'
	String get screenFitRatioDesc => 'Force this aspect ratio; the image may be distorted';

	/// en: 'Jump Link'
	String get jumpLink => 'Jump Link';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'English'
	String get languageNativeName => 'English';

	/// en: 'Follow System'
	String get followSystemLanguage => 'Follow System';

	/// en: 'Language changed successfully, some features require restarting the app to take effect.'
	String get languageChangedMessage => 'Language changed successfully, some features require restarting the app to take effect.';

	/// en: 'Language setting has been changed, please restart the app to take effect.'
	String get languageChanged => 'Language setting has been changed, please restart the app to take effect.';

	late final TranslationsSettingsKeybindingEn keybinding = TranslationsSettingsKeybindingEn.internal(_root);

	/// en: 'Gesture Control'
	String get gestureControl => 'Gesture Control';

	/// en: 'Left Double Tap Rewind'
	String get leftDoubleTapRewind => 'Left Double Tap Rewind';

	/// en: 'Right Double Tap Fast Forward'
	String get rightDoubleTapFastForward => 'Right Double Tap Fast Forward';

	/// en: 'Double Tap Pause'
	String get doubleTapPause => 'Double Tap Pause';

	/// en: 'Right Vertical Swipe Volume (Effective when entering a new page)'
	String get rightVerticalSwipeVolume => 'Right Vertical Swipe Volume (Effective when entering a new page)';

	/// en: 'Left Vertical Swipe Brightness (Effective when entering a new page)'
	String get leftVerticalSwipeBrightness => 'Left Vertical Swipe Brightness (Effective when entering a new page)';

	/// en: 'Long Press Fast Forward'
	String get longPressFastForward => 'Long Press Fast Forward';

	/// en: 'Enable Mouse Hover Show Toolbar'
	String get enableMouseHoverShowToolbar => 'Enable Mouse Hover Show Toolbar';

	/// en: 'When enabled, the video toolbar will be shown when the mouse is hovering over the player. It will be automatically hidden after 3 seconds of inactivity.'
	String get enableMouseHoverShowToolbarInfo => 'When enabled, the video toolbar will be shown when the mouse is hovering over the player. It will be automatically hidden after 3 seconds of inactivity.';

	/// en: 'Horizontal Swipe to Seek'
	String get enableHorizontalDragSeek => 'Horizontal Swipe to Seek';

	/// en: 'Pinch to Zoom Video Frame'
	String get enableVideoGestureZoom => 'Pinch to Zoom Video Frame';

	/// en: 'Pinch with two fingers (or Ctrl + mouse wheel on desktop) to zoom the video picture, then drag to move it around.'
	String get enableVideoGestureZoomInfo => 'Pinch with two fingers (or Ctrl + mouse wheel on desktop) to zoom the video picture, then drag to move it around.';

	/// en: 'Center Play/Pause Button'
	String get showCenterPlayPauseButton => 'Center Play/Pause Button';

	/// en: 'Show the large play/pause button in the center of the player.'
	String get showCenterPlayPauseButtonDesc => 'Show the large play/pause button in the center of the player.';

	/// en: 'Audio Video Configuration'
	String get audioVideoConfig => 'Audio Video Configuration';

	/// en: 'Expand Buffer'
	String get expandBuffer => 'Expand Buffer';

	/// en: 'When enabled, more video is buffered ahead, so playback stalls less on unstable networks, but it uses more memory'
	String get expandBufferInfo => 'When enabled, more video is buffered ahead, so playback stalls less on unstable networks, but it uses more memory';

	/// en: 'Video Sync Mode'
	String get videoSyncMode => 'Video Sync Mode';

	/// en: 'Audio-video synchronization strategy'
	String get videoSyncModeSubtitle => 'Audio-video synchronization strategy';

	/// en: 'Hardware Decoding Mode'
	String get hardwareDecodingMode => 'Hardware Decoding Mode';

	/// en: 'Hardware decoding settings'
	String get hardwareDecodingModeSubtitle => 'Hardware decoding settings';

	/// en: 'Enable Hardware Acceleration'
	String get enableHardwareAcceleration => 'Enable Hardware Acceleration';

	/// en: 'Enabling hardware acceleration can improve decoding performance, but some devices may not be compatible'
	String get enableHardwareAccelerationInfo => 'Enabling hardware acceleration can improve decoding performance, but some devices may not be compatible';

	/// en: 'Audio Sync'
	String get videoSyncAudio => 'Audio Sync';

	/// en: 'Display Resample'
	String get videoSyncDisplayResample => 'Display Resample';

	/// en: 'Display Resample (Drop Frames)'
	String get videoSyncDisplayResampleVdrop => 'Display Resample (Drop Frames)';

	/// en: 'Display Resample (Desync)'
	String get videoSyncDisplayResampleDesync => 'Display Resample (Desync)';

	/// en: 'Display Tempo'
	String get videoSyncDisplayTempo => 'Display Tempo';

	/// en: 'Display Drop Video Frames'
	String get videoSyncDisplayVdrop => 'Display Drop Video Frames';

	/// en: 'Display Drop Audio Frames'
	String get videoSyncDisplayAdrop => 'Display Drop Audio Frames';

	/// en: 'Display Desync'
	String get videoSyncDisplayDesync => 'Display Desync';

	/// en: 'Desync'
	String get videoSyncDesync => 'Desync';

	late final TranslationsSettingsForumSettingsEn forumSettings = TranslationsSettingsForumSettingsEn.internal(_root);
	late final TranslationsSettingsGallerySettingsEn gallerySettings = TranslationsSettingsGallerySettingsEn.internal(_root);
	late final TranslationsSettingsBlockSettingsEn blockSettings = TranslationsSettingsBlockSettingsEn.internal(_root);
	late final TranslationsSettingsChatSettingsEn chatSettings = TranslationsSettingsChatSettingsEn.internal(_root);

	/// en: 'Auto'
	String get hardwareDecodingAuto => 'Auto';

	/// en: 'Auto Copy'
	String get hardwareDecodingAutoCopy => 'Auto Copy';

	/// en: 'Auto Safe'
	String get hardwareDecodingAutoSafe => 'Auto Safe';

	/// en: 'Disabled'
	String get hardwareDecodingNo => 'Disabled';

	/// en: 'Force Enable'
	String get hardwareDecodingYes => 'Force Enable';

	/// en: 'Content Distribution Strategy'
	String get cdnDistributionStrategy => 'Content Distribution Strategy';

	/// en: 'Select video source server distribution strategy to optimize loading speed'
	String get cdnDistributionStrategyDesc => 'Select video source server distribution strategy to optimize loading speed';

	/// en: 'Distribution Strategy'
	String get cdnDistributionStrategyLabel => 'Distribution Strategy';

	/// en: 'No Change (Use Original Server)'
	String get cdnDistributionStrategyNoChange => 'No Change (Use Original Server)';

	/// en: 'Auto Select (Fastest Server)'
	String get cdnDistributionStrategyAuto => 'Auto Select (Fastest Server)';

	/// en: 'Specify Server'
	String get cdnDistributionStrategySpecial => 'Specify Server';

	/// en: 'Specify Server'
	String get cdnSpecialServer => 'Specify Server';

	/// en: 'Please click the button below to refresh the server list'
	String get cdnRefreshServerListHint => 'Please click the button below to refresh the server list';

	/// en: 'Refresh'
	String get cdnRefreshButton => 'Refresh';

	/// en: 'Fast Ring Servers'
	String get cdnFastRingServers => 'Fast Ring Servers';

	/// en: 'Refresh server list'
	String get cdnRefreshServerListTooltip => 'Refresh server list';

	/// en: 'Speed Test'
	String get cdnSpeedTestButton => 'Speed Test';

	/// en: 'Testing (${count})'
	String cdnSpeedTestingButton({required Object count}) => 'Testing (${count})';

	/// en: 'No server data available, please click the refresh button'
	String get cdnNoServerDataHint => 'No server data available, please click the refresh button';

	/// en: 'Testing'
	String get cdnTestingStatus => 'Testing';

	/// en: 'Unreachable'
	String get cdnUnreachableStatus => 'Unreachable';

	/// en: 'Not Tested'
	String get cdnNotTestedStatus => 'Not Tested';

	late final TranslationsSettingsDownloadSettingsEn downloadSettings = TranslationsSettingsDownloadSettingsEn.internal(_root);
}

// Path: favoriteTags
class TranslationsFavoriteTagsEn {
	TranslationsFavoriteTagsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Favorite Tags'
	String get title => 'Favorite Tags';

	/// en: 'No favorite Iwara tags yet'
	String get emptyIwara => 'No favorite Iwara tags yet';

	/// en: 'No favorites yet'
	String get emptyOreno3d => 'No favorites yet';

	/// en: 'Add Iwara tag'
	String get addIwaraTag => 'Add Iwara tag';

	/// en: 'Favorited items appear as quick picks in search.'
	String get quickPickHint => 'Favorited items appear as quick picks in search.';

	/// en: 'Select Oreno3D'
	String get pickerTitle => 'Select Oreno3D';

	/// en: 'Search by name or original'
	String get searchHint => 'Search by name or original';

	/// en: '(one) {${n} work} (other) {${n} works}'
	String worksCount({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n,
		one: '${n} work',
		other: '${n} works',
	);

	/// en: 'Browse origin / character / tag'
	String get browseEntry => 'Browse origin / character / tag';

	/// en: 'Favorites'
	String get favoritesSection => 'Favorites';

	/// en: 'Add'
	String get addFavorite => 'Add';

	/// en: 'Favorite Iwara Tags'
	String get iwaraTitle => 'Favorite Iwara Tags';

	/// en: 'Favorite Oreno3D Tags'
	String get oreno3dTitle => 'Favorite Oreno3D Tags';

	/// en: 'Change tag'
	String get changeTag => 'Change tag';

	/// en: 'Text search'
	String get switchToText => 'Text search';
}

// Path: oreno3d
class TranslationsOreno3dEn {
	TranslationsOreno3dEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Oreno3D'
	String get name => 'Oreno3D';

	/// en: 'Tags'
	String get tags => 'Tags';

	/// en: 'Characters'
	String get characters => 'Characters';

	/// en: 'Origin'
	String get origin => 'Origin';

	/// en: 'The **tags**, **characters**, and **origin** information displayed here are provided by the third-party site **Oreno3D** for reference only. Since this information source is only available in Japanese, it currently lacks internationalization adaptation. If you are interested in contributing to internationalization efforts, please visit the repository to help improve it!'
	String get thirdPartyTagsExplanation => 'The **tags**, **characters**, and **origin** information displayed here are provided by the third-party site **Oreno3D** for reference only.\n\nSince this information source is only available in Japanese, it currently lacks internationalization adaptation.\n\nIf you are interested in contributing to internationalization efforts, please visit the repository to help improve it!';

	late final TranslationsOreno3dSortTypesEn sortTypes = TranslationsOreno3dSortTypesEn.internal(_root);
	late final TranslationsOreno3dErrorsEn errors = TranslationsOreno3dErrorsEn.internal(_root);
	late final TranslationsOreno3dLoadingEn loading = TranslationsOreno3dLoadingEn.internal(_root);
	late final TranslationsOreno3dMessagesEn messages = TranslationsOreno3dMessagesEn.internal(_root);
}

// Path: signIn
class TranslationsSignInEn {
	TranslationsSignInEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please login first'
	String get pleaseLoginFirst => 'Please login first';

	/// en: 'You have already signed in today!'
	String get alreadySignedInToday => 'You have already signed in today!';

	/// en: 'You did not stick to the sign in.'
	String get youDidNotStickToTheSignIn => 'You did not stick to the sign in.';

	/// en: 'Sign in successfully!'
	String get signInSuccess => 'Sign in successfully!';

	/// en: 'Sign in failed, please try again later'
	String get signInFailed => 'Sign in failed, please try again later';

	/// en: 'Consecutive Sign Ins'
	String get consecutiveSignIns => 'Consecutive Sign Ins';

	/// en: 'Failure Reason'
	String get failureReason => 'Failure Reason';

	/// en: 'Select Date Range'
	String get selectDateRange => 'Select Date Range';

	/// en: 'Start Date'
	String get startDate => 'Start Date';

	/// en: 'End Date'
	String get endDate => 'End Date';

	/// en: 'Invalid Date'
	String get invalidDate => 'Invalid Date';

	/// en: 'Invalid Date Range'
	String get invalidDateRange => 'Invalid Date Range';

	/// en: 'Date Format Error'
	String get errorFormatText => 'Date Format Error';

	/// en: 'Invalid Date Range'
	String get errorInvalidText => 'Invalid Date Range';

	/// en: 'Invalid Date Range'
	String get errorInvalidRangeText => 'Invalid Date Range';

	/// en: 'Date range cannot be more than one year'
	String get dateRangeCantBeMoreThanOneYear => 'Date range cannot be more than one year';

	/// en: 'Sign In'
	String get signIn => 'Sign In';

	/// en: 'Sign In Record'
	String get signInRecord => 'Sign In Record';

	/// en: 'Total Sign Ins'
	String get totalSignIns => 'Total Sign Ins';

	/// en: 'Please select sign in status'
	String get pleaseSelectSignInStatus => 'Please select sign in status';
}

// Path: subscriptions
class TranslationsSubscriptionsEn {
	TranslationsSubscriptionsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please login first to view your subscriptions.'
	String get pleaseLoginFirstToViewYourSubscriptions => 'Please login first to view your subscriptions.';

	/// en: 'Select User'
	String get selectUser => 'Select User';

	/// en: 'No subscribed users'
	String get noSubscribedUsers => 'No subscribed users';

	/// en: 'Show all subscribed users content'
	String get showAllSubscribedUsersContent => 'Show all subscribed users content';
}

// Path: videoDetail
class TranslationsVideoDetailEn {
	TranslationsVideoDetailEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'PiP Mode'
	String get pipMode => 'PiP Mode';

	/// en: 'Picture-in-picture is not supported on this device'
	String get pipUnsupported => 'Picture-in-picture is not supported on this device';

	/// en: 'Failed to enter picture-in-picture'
	String get pipEnterFailed => 'Failed to enter picture-in-picture';

	/// en: 'The system blocked picture-in-picture for now. Go to the home screen and it will open automatically'
	String get pipEnterOnLeaveHint => 'The system blocked picture-in-picture for now. Go to the home screen and it will open automatically';

	/// en: 'Resume from last position: ${position}'
	String resumeFromLastPosition({required Object position}) => 'Resume from last position: ${position}';

	/// en: 'Resumed from ${position}'
	String resumedFromHistoryTip({required Object position}) => 'Resumed from ${position}';

	/// en: 'Start over'
	String get restartFromBeginning => 'Start over';

	/// en: 'Dismiss'
	String get dismissResumeTip => 'Dismiss';

	late final TranslationsVideoDetailLocalInfoEn localInfo = TranslationsVideoDetailLocalInfoEn.internal(_root);

	/// en: 'Video ID is empty'
	String get videoIdIsEmpty => 'Video ID is empty';

	/// en: 'Video info is empty'
	String get videoInfoIsEmpty => 'Video info is empty';

	/// en: 'This is a private video'
	String get thisIsAPrivateVideo => 'This is a private video';

	/// en: 'Get video info failed, please try again later'
	String get getVideoInfoFailed => 'Get video info failed, please try again later';

	/// en: 'No video source found'
	String get noVideoSourceFound => 'No video source found';

	/// en: 'The video file is missing on the Iwara server (HTTP 404), so it will not play on the website either. The server may be having problems; try again later.'
	String get sourceFileMissingOnServer => 'The video file is missing on the Iwara server (HTTP 404), so it will not play on the website either. The server may be having problems; try again later.';

	/// en: 'The “${quality}” file is missing on the server (HTTP 404). Pick another quality from the quality menu.'
	String qualityFileMissingOnServer({required Object quality}) => 'The “${quality}” file is missing on the server (HTTP 404). Pick another quality from the quality menu.';

	/// en: 'The video failed to open several times in a row, so automatic retries have stopped. Tap retry to try again later.'
	String get playbackRetryExhausted => 'The video failed to open several times in a row, so automatic retries have stopped. Tap retry to try again later.';

	/// en: 'Tag "${tagId}" copied to clipboard'
	String tagCopiedToClipboard({required Object tagId}) => 'Tag "${tagId}" copied to clipboard';

	/// en: 'Error loading video'
	String get errorLoadingVideo => 'Error loading video';

	/// en: 'Play'
	String get play => 'Play';

	/// en: 'Pause'
	String get pause => 'Pause';

	/// en: 'Exit App Fullscreen'
	String get exitAppFullscreen => 'Exit App Fullscreen';

	/// en: 'Enter App Fullscreen'
	String get enterAppFullscreen => 'Enter App Fullscreen';

	/// en: 'Exit System Fullscreen'
	String get exitSystemFullscreen => 'Exit System Fullscreen';

	/// en: 'Enter System Fullscreen'
	String get enterSystemFullscreen => 'Enter System Fullscreen';

	/// en: 'Seek To'
	String get seekTo => 'Seek To';

	/// en: 'Switch Resolution'
	String get switchResolution => 'Switch Resolution';

	/// en: 'Switch Playback Speed'
	String get switchPlaybackSpeed => 'Switch Playback Speed';

	/// en: 'Rewind ${num} seconds'
	String rewindSeconds({required Object num}) => 'Rewind ${num} seconds';

	/// en: 'Fast Forward ${num} seconds'
	String fastForwardSeconds({required Object num}) => 'Fast Forward ${num} seconds';

	/// en: 'Playing at ${rate}x speed'
	String playbackSpeedIng({required Object rate}) => 'Playing at ${rate}x speed';

	/// en: 'Brightness'
	String get brightness => 'Brightness';

	/// en: 'Brightness is lowest'
	String get brightnessLowest => 'Brightness is lowest';

	/// en: 'Volume'
	String get volume => 'Volume';

	/// en: 'Volume is muted'
	String get volumeMuted => 'Volume is muted';

	/// en: 'Restore'
	String get restoreDefaultZoom => 'Restore';

	late final TranslationsVideoDetailGestureGuideEn gestureGuide = TranslationsVideoDetailGestureGuideEn.internal(_root);

	/// en: 'Home'
	String get home => 'Home';

	/// en: 'Video Player'
	String get videoPlayer => 'Video Player';

	/// en: 'Video Player Info'
	String get videoPlayerInfo => 'Video Player Info';

	/// en: 'More Settings'
	String get moreSettings => 'More Settings';

	/// en: 'Video Player Feature Info'
	String get videoPlayerFeatureInfo => 'Video Player Feature Info';

	/// en: 'Auto Rewind'
	String get autoRewind => 'Auto Rewind';

	/// en: 'Rewind and Fast Forward'
	String get rewindAndFastForward => 'Rewind and Fast Forward';

	/// en: 'Volume and Brightness'
	String get volumeAndBrightness => 'Volume and Brightness';

	/// en: 'Center Area Double Tap Pause or Play'
	String get centerAreaDoubleTapPauseOrPlay => 'Center Area Double Tap Pause or Play';

	/// en: 'Show Vertical Video in Full Screen'
	String get showVerticalVideoInFullScreen => 'Show Vertical Video in Full Screen';

	/// en: 'Keep Last Volume and Brightness'
	String get keepLastVolumeAndBrightness => 'Keep Last Volume and Brightness';

	/// en: 'Set Proxy'
	String get setProxy => 'Set Proxy';

	/// en: 'More Features to Be Discovered...'
	String get moreFeaturesToBeDiscovered => 'More Features to Be Discovered...';

	/// en: 'Video Player Settings'
	String get videoPlayerSettings => 'Video Player Settings';

	/// en: '${num} comments'
	String commentCount({required Object num}) => '${num} comments';

	/// en: 'Write your comment here...'
	String get writeYourCommentHere => 'Write your comment here...';

	/// en: 'Author's Other Videos'
	String get authorOtherVideos => 'Author\'s Other Videos';

	/// en: 'Related Videos'
	String get relatedVideos => 'Related Videos';

	/// en: 'This is a private video'
	String get privateVideo => 'This is a private video';

	/// en: 'This is an external video'
	String get externalVideo => 'This is an external video';

	/// en: 'Open in Browser'
	String get openInBrowser => 'Open in Browser';

	/// en: 'This video seems to have been deleted :/'
	String get resourceDeleted => 'This video seems to have been deleted :/';

	/// en: 'No download URL'
	String get noDownloadUrl => 'No download URL';

	/// en: 'Start downloading'
	String get startDownloading => 'Start downloading';

	/// en: 'Download failed, please try again later'
	String get downloadFailed => 'Download failed, please try again later';

	/// en: 'Download success'
	String get downloadSuccess => 'Download success';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Download Manager'
	String get downloadManager => 'Download Manager';

	/// en: 'Resource not found'
	String get resourceNotFound => 'Resource not found';

	/// en: 'Video load error'
	String get videoLoadError => 'Video load error';

	/// en: 'Author has no other videos'
	String get authorNoOtherVideos => 'Author has no other videos';

	/// en: 'No related videos'
	String get noRelatedVideos => 'No related videos';

	late final TranslationsVideoDetailPlayerEn player = TranslationsVideoDetailPlayerEn.internal(_root);
	late final TranslationsVideoDetailSkeletonEn skeleton = TranslationsVideoDetailSkeletonEn.internal(_root);
	late final TranslationsVideoDetailCastEn cast = TranslationsVideoDetailCastEn.internal(_root);
	late final TranslationsVideoDetailLikeAvatarsEn likeAvatars = TranslationsVideoDetailLikeAvatarsEn.internal(_root);
}

// Path: share
class TranslationsShareEn {
	TranslationsShareEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Share Play List'
	String get sharePlayList => 'Share Play List';

	/// en: 'Wow, did you see this?'
	String get wowDidYouSeeThis => 'Wow, did you see this?';

	/// en: 'Name is'
	String get nameIs => 'Name is';

	/// en: 'Click link to view'
	String get clickLinkToView => 'Click link to view';

	/// en: 'I really like this'
	String get iReallyLikeThis => 'I really like this';

	/// en: 'Share failed, please try again later'
	String get shareFailed => 'Share failed, please try again later';

	/// en: 'Share'
	String get share => 'Share';

	/// en: 'Share as Image'
	String get shareAsImage => 'Share as Image';

	/// en: 'Share as Text'
	String get shareAsText => 'Share as Text';

	/// en: 'Share the video cover as an image'
	String get shareAsImageDesc => 'Share the video cover as an image';

	/// en: 'Share the video details as text'
	String get shareAsTextDesc => 'Share the video details as text';

	/// en: 'Share the video cover as an image failed, please try again later'
	String get shareAsImageFailed => 'Share the video cover as an image failed, please try again later';

	/// en: 'Share the video details as text failed, please try again later'
	String get shareAsTextFailed => 'Share the video details as text failed, please try again later';

	/// en: 'Share Video'
	String get shareVideo => 'Share Video';

	/// en: 'Author is'
	String get authorIs => 'Author is';

	/// en: 'Share Gallery'
	String get shareGallery => 'Share Gallery';

	/// en: 'Gallery title is'
	String get galleryTitleIs => 'Gallery title is';

	/// en: 'Gallery author is'
	String get galleryAuthorIs => 'Gallery author is';

	/// en: 'Share User'
	String get shareUser => 'Share User';

	/// en: 'User name is'
	String get userNameIs => 'User name is';

	/// en: 'User author is'
	String get userAuthorIs => 'User author is';

	/// en: 'Comments'
	String get comments => 'Comments';

	/// en: 'Share Thread'
	String get shareThread => 'Share Thread';

	/// en: 'Views'
	String get views => 'Views';

	/// en: 'Share Post'
	String get sharePost => 'Share Post';

	/// en: 'Post title is'
	String get postTitleIs => 'Post title is';

	/// en: 'Post author is'
	String get postAuthorIs => 'Post author is';
}

// Path: markdown
class TranslationsMarkdownEn {
	TranslationsMarkdownEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Markdown Syntax'
	String get markdownSyntax => 'Markdown Syntax';

	/// en: 'Iwara Special Markdown Syntax'
	String get iwaraSpecialMarkdownSyntax => 'Iwara Special Markdown Syntax';

	/// en: 'Internal Link'
	String get internalLink => 'Internal Link';

	/// en: 'Support auto convert link below:'
	String get supportAutoConvertLinkBelow => 'Support auto convert link below:';

	/// en: 'Mention User'
	String get mentionUser => 'Mention User';

	/// en: 'Input @ followed by username, will be automatically converted to user link'
	String get mentionUserDescription => 'Input @ followed by username, will be automatically converted to user link';

	/// en: 'Markdown Basic Syntax'
	String get markdownBasicSyntax => 'Markdown Basic Syntax';

	/// en: 'Paragraph and Line Break'
	String get paragraphAndLineBreak => 'Paragraph and Line Break';

	/// en: 'Paragraphs are separated by a line, and two spaces at the end of the line will be converted to a line break'
	String get paragraphAndLineBreakDescription => 'Paragraphs are separated by a line, and two spaces at the end of the line will be converted to a line break';

	/// en: 'This is the first paragraph\n\nThis is the second paragraph\nThis line ends with two spaces \nwill be converted to a line break'
	String get paragraphAndLineBreakSyntax => 'This is the first paragraph\n\nThis is the second paragraph\nThis line ends with two spaces  \nwill be converted to a line break';

	/// en: 'Text Style'
	String get textStyle => 'Text Style';

	/// en: 'Use special symbols to surround text to change style'
	String get textStyleDescription => 'Use special symbols to surround text to change style';

	/// en: '**Bold Text**\n*Italic Text*\n~~Strikethrough Text~~\n`Code Text`'
	String get textStyleSyntax => '**Bold Text**\n*Italic Text*\n~~Strikethrough Text~~\n`Code Text`';

	/// en: 'Quote'
	String get quote => 'Quote';

	/// en: 'Use > symbol to create quote, multiple > to create multi-level quote'
	String get quoteDescription => 'Use > symbol to create quote, multiple > to create multi-level quote';

	/// en: '> This is a first-level quote\n>> This is a second-level quote'
	String get quoteSyntax => '> This is a first-level quote\n>> This is a second-level quote';

	/// en: 'List'
	String get list => 'List';

	/// en: 'Create ordered list with number+dot, create unordered list with -'
	String get listDescription => 'Create ordered list with number+dot, create unordered list with -';

	/// en: '1. First item\n2. Second item\n\n- Unordered item\n - Subitem\n - Another subitem'
	String get listSyntax => '1. First item\n2. Second item\n\n- Unordered item\n  - Subitem\n  - Another subitem';

	/// en: 'Link and Image'
	String get linkAndImage => 'Link and Image';

	/// en: 'Link format: [text](URL)\nImage format: ![description](URL)'
	String get linkAndImageDescription => 'Link format: [text](URL)\nImage format: ![description](URL)';

	/// en: '[link text](${link})\n![image description](${imgUrl})'
	String linkAndImageSyntax({required Object link, required Object imgUrl}) => '[link text](${link})\n![image description](${imgUrl})';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Use # symbol to create title, number to show level'
	String get titleDescription => 'Use # symbol to create title, number to show level';

	/// en: '# First-level title\n## Second-level title\n### Third-level title'
	String get titleSyntax => '# First-level title\n## Second-level title\n### Third-level title';

	/// en: 'Separator'
	String get separator => 'Separator';

	/// en: 'Create separator with three or more - symbols'
	String get separatorDescription => 'Create separator with three or more - symbols';

	/// en: '---'
	String get separatorSyntax => '---';

	/// en: 'Syntax'
	String get syntax => 'Syntax';
}

// Path: forum
class TranslationsForumEn {
	TranslationsForumEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Attach quote'
	String get attachQuote => 'Attach quote';

	/// en: 'Reply #${floor} @${username}'
	String replyToFloor({required Object floor, required Object username}) => 'Reply #${floor} @${username}';

	/// en: 'Remove quote'
	String get removeQuote => 'Remove quote';

	/// en: 'Recent'
	String get recent => 'Recent';

	/// en: 'Category'
	String get category => 'Category';

	/// en: 'Last Reply'
	String get lastReply => 'Last Reply';

	late final TranslationsForumSitewideEn sitewide = TranslationsForumSitewideEn.internal(_root);
	late final TranslationsForumErrorsEn errors = TranslationsForumErrorsEn.internal(_root);

	/// en: 'Create Post'
	String get createPost => 'Create Post';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Enter Title'
	String get enterTitle => 'Enter Title';

	/// en: 'Content'
	String get content => 'Content';

	/// en: 'Enter Content'
	String get enterContent => 'Enter Content';

	/// en: 'Write your content here...'
	String get writeYourContentHere => 'Write your content here...';

	/// en: 'Posts'
	String get posts => 'Posts';

	/// en: 'Threads'
	String get threads => 'Threads';

	/// en: 'Forum'
	String get forum => 'Forum';

	/// en: 'Create Thread'
	String get createThread => 'Create Thread';

	/// en: 'Select Category'
	String get selectCategory => 'Select Category';

	/// en: 'Cooldown remaining ${minutes} minutes ${seconds} seconds'
	String cooldownRemaining({required Object minutes, required Object seconds}) => 'Cooldown remaining ${minutes} minutes ${seconds} seconds';

	late final TranslationsForumGroupsEn groups = TranslationsForumGroupsEn.internal(_root);
	late final TranslationsForumLeafNamesEn leafNames = TranslationsForumLeafNamesEn.internal(_root);
	late final TranslationsForumLeafDescriptionsEn leafDescriptions = TranslationsForumLeafDescriptionsEn.internal(_root);

	/// en: 'Reply'
	String get reply => 'Reply';

	/// en: 'Pending Review'
	String get pendingReview => 'Pending Review';

	/// en: 'That post no longer exists'
	String get floorNotFound => 'That post no longer exists';

	/// en: 'That post is further up — load more replies to jump to it'
	String get floorNotLoadedYet => 'That post is further up — load more replies to jump to it';

	/// en: 'Edited At'
	String get editedAt => 'Edited At';

	/// en: 'Copied to clipboard'
	String get copySuccess => 'Copied to clipboard';

	/// en: 'Copied to clipboard: ${str}'
	String copySuccessForMessage({required Object str}) => 'Copied to clipboard: ${str}';

	/// en: 'Edit Reply'
	String get editReply => 'Edit Reply';

	/// en: 'Edit Title'
	String get editTitle => 'Edit Title';

	/// en: 'Submit'
	String get submit => 'Submit';
}

// Path: notifications
class TranslationsNotificationsEn {
	TranslationsNotificationsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsNotificationsErrorsEn errors = TranslationsNotificationsErrorsEn.internal(_root);

	/// en: 'Notifications'
	String get notifications => 'Notifications';

	/// en: 'Profile'
	String get profile => 'Profile';

	/// en: 'Posted new comment'
	String get postedNewComment => 'Posted new comment';

	/// en: 'In your'
	String get inYour => 'In your';

	/// en: 'Video'
	String get video => 'Video';

	/// en: 'Replied your video comment'
	String get repliedYourVideoComment => 'Replied your video comment';

	/// en: 'Copy notification info to clipboard'
	String get copyInfoToClipboard => 'Copy notification info to clipboard';

	/// en: 'Copied to clipboard'
	String get copySuccess => 'Copied to clipboard';

	/// en: 'Copied to clipboard: ${str}'
	String copySuccessForMessage({required Object str}) => 'Copied to clipboard: ${str}';

	/// en: 'Mark all as read'
	String get markAllAsRead => 'Mark all as read';

	/// en: 'All notifications have been marked as read'
	String get markAllAsReadSuccess => 'All notifications have been marked as read';

	/// en: 'Mark all as read failed'
	String get markAllAsReadFailed => 'Mark all as read failed';

	/// en: 'Mark selected as read'
	String get markSelectedAsRead => 'Mark selected as read';

	/// en: 'Selected notifications have been marked as read'
	String get markSelectedAsReadSuccess => 'Selected notifications have been marked as read';

	/// en: 'Mark selected as read failed'
	String get markSelectedAsReadFailed => 'Mark selected as read failed';

	/// en: 'Mark as read'
	String get markAsRead => 'Mark as read';

	/// en: 'Notification has been marked as read'
	String get markAsReadSuccess => 'Notification has been marked as read';

	/// en: 'Notification marked as read failed'
	String get markAsReadFailed => 'Notification marked as read failed';

	/// en: 'Notification Type Help'
	String get notificationTypeHelp => 'Notification Type Help';

	/// en: 'Due to the lack of notification type details, the supported types may not cover the messages you currently receive'
	String get dueToLackOfNotificationTypeDetails => 'Due to the lack of notification type details, the supported types may not cover the messages you currently receive';

	/// en: 'If you are willing to help us improve the support for notification types'
	String get helpUsImproveNotificationTypeSupport => 'If you are willing to help us improve the support for notification types';

	/// en: '1. 📋 Copy the notification information\n2. 🐞 Submit an issue to the project repository\n\n⚠️ Note: Notification information may contain personal privacy, if you do not want to public, you can also send it to the project author by email.'
	String get helpUsImproveNotificationTypeSupportLongText => '1. 📋 Copy the notification information\n2. 🐞 Submit an issue to the project repository\n\n⚠️ Note: Notification information may contain personal privacy, if you do not want to public, you can also send it to the project author by email.';

	/// en: 'Go to Repository'
	String get goToRepository => 'Go to Repository';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Comment Approved'
	String get commentApproved => 'Comment Approved';

	/// en: 'Replied your profile comment'
	String get repliedYourProfileComment => 'Replied your profile comment';

	/// en: 'replied to your comment on'
	String get kReplied => 'replied to your comment on';

	/// en: 'commented on your'
	String get kCommented => 'commented on your';

	/// en: 'video'
	String get kVideo => 'video';

	/// en: 'gallery'
	String get kGallery => 'gallery';

	/// en: 'profile'
	String get kProfile => 'profile';

	/// en: 'thread'
	String get kThread => 'thread';

	/// en: 'post'
	String get kPost => 'post';

	/// en: 'comment section'
	String get kCommentSection => 'comment section';

	/// en: 'Comment approved'
	String get kApprovedComment => 'Comment approved';

	/// en: 'Video approved'
	String get kApprovedVideo => 'Video approved';

	/// en: 'Gallery approved'
	String get kApprovedGallery => 'Gallery approved';

	/// en: 'Thread approved'
	String get kApprovedThread => 'Thread approved';

	/// en: 'Post approved'
	String get kApprovedPost => 'Post approved';

	/// en: 'Forum post approved'
	String get kApprovedForumPost => 'Forum post approved';

	/// en: 'Content review rejected'
	String get kRejectedContent => 'Content review rejected';

	/// en: 'Warning from the site'
	String get kWarning => 'Warning from the site';

	/// en: 'The moderators issued a warning on your account. Please follow the community rules. See the website for details.'
	String get kWarningHint => 'The moderators issued a warning on your account. Please follow the community rules. See the website for details.';

	/// en: 'Unknown notification type'
	String get kUnknownType => 'Unknown notification type';
}

// Path: conversation
class TranslationsConversationEn {
	TranslationsConversationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsConversationErrorsEn errors = TranslationsConversationErrorsEn.internal(_root);

	/// en: 'Conversation'
	String get conversation => 'Conversation';

	/// en: 'Start Conversation'
	String get startConversation => 'Start Conversation';

	/// en: 'No conversation'
	String get noConversation => 'No conversation';

	/// en: 'Select from left list and start conversation'
	String get selectFromLeftListAndStartConversation => 'Select from left list and start conversation';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Body'
	String get body => 'Body';

	/// en: 'Select a user'
	String get selectAUser => 'Select a user';

	/// en: 'Search users...'
	String get searchUsers => 'Search users...';

	/// en: 'No conversions'
	String get tmpNoConversions => 'No conversions';

	/// en: 'Delete this message'
	String get deleteThisMessage => 'Delete this message';

	/// en: 'This operation cannot be undone'
	String get deleteThisMessageSubtitle => 'This operation cannot be undone';

	/// en: 'Write message here...'
	String get writeMessageHere => 'Write message here...';

	/// en: 'You: '
	String get lastMessageFromMe => 'You: ';

	/// en: 'Send message'
	String get sendMessage => 'Send message';
}

// Path: splash
class TranslationsSplashEn {
	TranslationsSplashEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsSplashErrorsEn errors = TranslationsSplashErrorsEn.internal(_root);

	/// en: 'Preparing...'
	String get preparing => 'Preparing...';

	/// en: 'Initializing...'
	String get initializing => 'Initializing...';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Ready'
	String get ready => 'Ready';

	/// en: 'Initializing message service...'
	String get initializingMessageService => 'Initializing message service...';
}

// Path: download
class TranslationsDownloadEn {
	TranslationsDownloadEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsDownloadErrorsEn errors = TranslationsDownloadErrorsEn.internal(_root);

	/// en: 'Download List'
	String get downloadList => 'Download List';

	/// en: 'View Download List'
	String get viewDownloadList => 'View Download List';

	/// en: 'Download'
	String get download => 'Download';

	/// en: 'Select Download'
	String get selectDownloadTitle => 'Select Download';

	/// en: 'Quality'
	String get qualitySectionLabel => 'Quality';

	/// en: 'Category'
	String get categorySectionLabel => 'Category';

	/// en: 'Will save to'
	String get saveToPreviewLabel => 'Will save to';

	/// en: 'Suggested file name: ${name} (editable in the system dialog)'
	String saveToPreviewSuggested({required Object name}) => 'Suggested file name: ${name} (editable in the system dialog)';

	/// en: 'Change…'
	String get saveToPreviewChange => 'Change…';

	/// en: 'Last used'
	String get lastUsedBadge => 'Last used';

	/// en: 'Selected'
	String get pickedBadge => 'Selected';

	/// en: 'Start Downloading'
	String get startDownloading => 'Start Downloading';

	/// en: 'Clear All Failed Tasks'
	String get clearAllFailedTasks => 'Clear All Failed Tasks';

	/// en: 'Are you sure you want to clear all failed download tasks? The files of these tasks will also be deleted.'
	String get clearAllFailedTasksConfirmation => 'Are you sure you want to clear all failed download tasks? The files of these tasks will also be deleted.';

	/// en: 'Cleared all failed tasks'
	String get clearAllFailedTasksSuccess => 'Cleared all failed tasks';

	/// en: 'Error occurred while clearing failed tasks'
	String get clearAllFailedTasksError => 'Error occurred while clearing failed tasks';

	/// en: 'Download Status'
	String get downloadStatus => 'Download Status';

	/// en: 'Image List'
	String get imageList => 'Image List';

	/// en: 'Retry Download'
	String get retryDownload => 'Retry Download';

	/// en: 'Not Downloaded'
	String get notDownloaded => 'Not Downloaded';

	/// en: 'Downloaded'
	String get downloaded => 'Downloaded';

	/// en: 'Waiting for Download'
	String get waitingForDownload => 'Waiting for Download';

	/// en: 'Downloading (${downloaded}/${total} images ${progress}%)'
	String downloadingProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => 'Downloading (${downloaded}/${total} images ${progress}%)';

	/// en: 'Downloading (${downloaded} images)'
	String downloadingSingleImageProgress({required Object downloaded}) => 'Downloading (${downloaded} images)';

	/// en: 'Paused (${downloaded}/${total} images ${progress}%)'
	String pausedProgressForImageProgress({required Object downloaded, required Object total, required Object progress}) => 'Paused (${downloaded}/${total} images ${progress}%)';

	/// en: 'Paused (${downloaded} images)'
	String pausedSingleImageProgress({required Object downloaded}) => 'Paused (${downloaded} images)';

	/// en: 'Downloaded (Total ${total} images)'
	String downloadedProgressForImageProgress({required Object total}) => 'Downloaded (Total ${total} images)';

	/// en: 'View Video Detail'
	String get viewVideoDetail => 'View Video Detail';

	/// en: 'View Gallery Detail'
	String get viewGalleryDetail => 'View Gallery Detail';

	/// en: 'More Options'
	String get moreOptions => 'More Options';

	/// en: 'Open File'
	String get openFile => 'Open File';

	/// en: 'Play Locally'
	String get playLocally => 'Play Locally';

	/// en: 'Pause'
	String get pause => 'Pause';

	/// en: 'Resume'
	String get resume => 'Resume';

	/// en: 'Copy Download URL'
	String get copyDownloadUrl => 'Copy Download URL';

	/// en: 'Show in Folder'
	String get showInFolder => 'Show in Folder';

	/// en: 'Delete Task'
	String get deleteTask => 'Delete Task';

	/// en: 'Are you sure you want to delete this download task?\nThe task file will also be deleted.'
	String get deleteTaskConfirmation => 'Are you sure you want to delete this download task?\nThe task file will also be deleted.';

	/// en: 'Force Delete Task'
	String get forceDeleteTask => 'Force Delete Task';

	/// en: 'Are you sure you want to force delete this download task?\nThe task file will also be deleted, even if the file is being used.'
	String get forceDeleteTaskConfirmation => 'Are you sure you want to force delete this download task?\nThe task file will also be deleted, even if the file is being used.';

	/// en: 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s'
	String downloadingProgressForVideoTask({required Object downloaded, required Object total, required Object progress, required Object speed}) => 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s';

	/// en: 'Downloading ${downloaded} • ${speed}MB/s'
	String downloadingOnlyDownloadedAndSpeed({required Object downloaded, required Object speed}) => 'Downloading ${downloaded} • ${speed}MB/s';

	/// en: 'Paused ${downloaded}/${total} (${progress}%)'
	String pausedForDownloadedAndTotal({required Object downloaded, required Object total, required Object progress}) => 'Paused ${downloaded}/${total} (${progress}%)';

	/// en: 'Paused • Downloaded ${downloaded}'
	String pausedAndDownloaded({required Object downloaded}) => 'Paused • Downloaded ${downloaded}';

	/// en: 'Downloaded • ${size}'
	String downloadedWithSize({required Object size}) => 'Downloaded • ${size}';

	/// en: 'Download URL copied'
	String get copyDownloadUrlSuccess => 'Download URL copied';

	/// en: '${num} images'
	String totalImageNums({required Object num}) => '${num} images';

	/// en: 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s'
	String downloadingDownloadedTotalProgressSpeed({required Object downloaded, required Object total, required Object progress, required Object speed}) => 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s';

	/// en: 'Downloading'
	String get downloading => 'Downloading';

	/// en: 'Failed'
	String get failed => 'Failed';

	/// en: 'Completed'
	String get completed => 'Completed';

	/// en: 'Download Detail'
	String get downloadDetail => 'Download Detail';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Copied'
	String get copySuccess => 'Copied';

	/// en: 'Waiting'
	String get waiting => 'Waiting';

	/// en: 'Paused'
	String get paused => 'Paused';

	/// en: 'Downloading ${downloaded}'
	String downloadingOnlyDownloaded({required Object downloaded}) => 'Downloading ${downloaded}';

	/// en: 'Gallery Download Completed: ${galleryName}'
	String galleryDownloadCompletedWithName({required Object galleryName}) => 'Gallery Download Completed: ${galleryName}';

	/// en: 'Download Completed: ${fileName}'
	String downloadCompletedWithName({required Object fileName}) => 'Download Completed: ${fileName}';

	/// en: 'Search tasks...'
	String get searchTasks => 'Search tasks...';

	/// en: 'Status: ${label}'
	String statusLabel({required Object label}) => 'Status: ${label}';

	/// en: 'All Status'
	String get allStatus => 'All Status';

	/// en: 'Type: ${label}'
	String typeLabel({required Object label}) => 'Type: ${label}';

	/// en: 'All Types'
	String get allTypes => 'All Types';

	/// en: 'Type'
	String get taskType => 'Type';

	/// en: 'Video'
	String get video => 'Video';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Other'
	String get other => 'Other';

	/// en: 'Clear filters'
	String get clearFilters => 'Clear filters';

	/// en: 'Pause all'
	String get pauseAll => 'Pause all';

	/// en: 'Start all'
	String get resumeAll => 'Start all';

	/// en: '${time} left'
	String remainingTime({required Object time}) => '${time} left';

	late final TranslationsDownloadTimelineEn timeline = TranslationsDownloadTimelineEn.internal(_root);
	late final TranslationsDownloadErrorTypesEn errorTypes = TranslationsDownloadErrorTypesEn.internal(_root);

	/// en: 'Error details copied'
	String get errorDetailCopied => 'Error details copied';

	/// en: 'Long press to copy error details'
	String get errorDetailCopyHint => 'Long press to copy error details';

	late final TranslationsDownloadRestoredPausedEn restoredPaused = TranslationsDownloadRestoredPausedEn.internal(_root);
	late final TranslationsDownloadActionsEn actions = TranslationsDownloadActionsEn.internal(_root);
	late final TranslationsDownloadNoticeEn notice = TranslationsDownloadNoticeEn.internal(_root);

	/// en: 'No download tasks yet'
	String get emptyTaskList => 'No download tasks yet';

	/// en: 'No matching tasks'
	String get noMatchingTasks => 'No matching tasks';

	late final TranslationsDownloadDeleteByDateEn deleteByDate = TranslationsDownloadDeleteByDateEn.internal(_root);
	late final TranslationsDownloadRelocationEn relocation = TranslationsDownloadRelocationEn.internal(_root);
	late final TranslationsDownloadCategoryEn category = TranslationsDownloadCategoryEn.internal(_root);
	late final TranslationsDownloadLocationEn location = TranslationsDownloadLocationEn.internal(_root);

	/// en: 'Max concurrent downloads'
	String get maxConcurrentDownloads => 'Max concurrent downloads';

	/// en: 'Number of tasks downloading at the same time (1-5)'
	String get maxConcurrentDownloadsDesc => 'Number of tasks downloading at the same time (1-5)';

	/// en: 'Still in development'
	String get stillInDevelopment => 'Still in development';

	/// en: 'Save to app directory'
	String get saveToAppDirectory => 'Save to app directory';

	/// en: 'Already downloaded with the same quality, continue downloading?'
	String get alreadyDownloadedWithQuality => 'Already downloaded with the same quality, continue downloading?';

	/// en: 'Already downloaded with qualities: ${qualities}, continue downloading?'
	String alreadyDownloadedWithQualities({required Object qualities}) => 'Already downloaded with qualities: ${qualities}, continue downloading?';

	/// en: 'Other qualities'
	String get otherQualities => 'Other qualities';

	late final TranslationsDownloadBatchDownloadEn batchDownload = TranslationsDownloadBatchDownloadEn.internal(_root);
}

// Path: downloadNotifications
class TranslationsDownloadNotificationsEn {
	TranslationsDownloadNotificationsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Download complete'
	String get completedTitle => 'Download complete';

	/// en: 'Download failed'
	String get failedTitle => 'Download failed';

	/// en: '${name} downloaded successfully'
	String completedBody({required Object name}) => '${name} downloaded successfully';

	/// en: '${name} failed to download'
	String failedBody({required Object name}) => '${name} failed to download';

	/// en: '${name} downloaded'
	String completedToast({required Object name}) => '${name} downloaded';

	/// en: '${name} download failed'
	String failedToast({required Object name}) => '${name} download failed';

	/// en: 'Saved to ${dir}'
	String savedToFolder({required Object dir}) => 'Saved to ${dir}';

	/// en: 'Saved as ${name} — a file with the same name already exists'
	String savedAsRenamed({required Object name}) => 'Saved as ${name} — a file with the same name already exists';

	/// en: 'Saved to the app folder — could not write ${target} (${reason})'
	String savedToAppFolder({required Object target, required Object reason}) => 'Saved to the app folder — could not write ${target} (${reason})';

	/// en: 'View folder'
	String get viewFolder => 'View folder';

	/// en: 'Fix in Settings'
	String get fixInSettings => 'Fix in Settings';

	/// en: 'Download status'
	String get channelName => 'Download status';

	/// en: 'Notifications for completed and failed downloads'
	String get channelDescription => 'Notifications for completed and failed downloads';

	/// en: 'Download progress'
	String get progressChannelName => 'Download progress';

	/// en: 'Shown while downloads are running so they keep going with the screen off or in another app'
	String get progressChannelDescription => 'Shown while downloads are running so they keep going with the screen off or in another app';

	/// en: 'Downloading ${count}'
	String ongoingTitle({required Object count}) => 'Downloading ${count}';

	/// en: '${count} queued'
	String ongoingQueued({required Object count}) => '${count} queued';
}

// Path: favorite
class TranslationsFavoriteEn {
	TranslationsFavoriteEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsFavoriteErrorsEn errors = TranslationsFavoriteErrorsEn.internal(_root);

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Add success'
	String get addSuccess => 'Add success';

	/// en: 'Add failed'
	String get addFailed => 'Add failed';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Remove success'
	String get removeSuccess => 'Remove success';

	/// en: 'Remove failed'
	String get removeFailed => 'Remove failed';

	/// en: 'Are you sure you want to remove this item from favorites?'
	String get removeConfirmation => 'Are you sure you want to remove this item from favorites?';

	/// en: 'Item removed from favorites'
	String get removeConfirmationSuccess => 'Item removed from favorites';

	/// en: 'Failed to remove item from favorites'
	String get removeConfirmationFailed => 'Failed to remove item from favorites';

	/// en: 'Folder created successfully'
	String get createFolderSuccess => 'Folder created successfully';

	/// en: 'Failed to create folder'
	String get createFolderFailed => 'Failed to create folder';

	/// en: 'Create Folder'
	String get createFolder => 'Create Folder';

	/// en: 'Enter folder name'
	String get enterFolderName => 'Enter folder name';

	/// en: 'Enter folder name here...'
	String get enterFolderNameHere => 'Enter folder name here...';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Items'
	String get items => 'Items';

	/// en: 'New Folder'
	String get newFolderName => 'New Folder';

	/// en: 'Search folders...'
	String get searchFolders => 'Search folders...';

	/// en: 'Search items...'
	String get searchItems => 'Search items...';

	/// en: 'Created At'
	String get createdAt => 'Created At';

	/// en: 'My Favorites'
	String get myFavorites => 'My Favorites';

	/// en: 'Delete Folder'
	String get deleteFolderTitle => 'Delete Folder';

	/// en: 'Are you sure you want to delete ${title} folder?'
	String deleteFolderConfirmWithTitle({required Object title}) => 'Are you sure you want to delete ${title} folder?';

	/// en: 'Remove Item'
	String get removeItemTitle => 'Remove Item';

	/// en: 'Are you sure you want to delete ${title} item?'
	String removeItemConfirmWithTitle({required Object title}) => 'Are you sure you want to delete ${title} item?';

	/// en: 'Item removed from favorites'
	String get removeItemSuccess => 'Item removed from favorites';

	/// en: 'Failed to remove item from favorites'
	String get removeItemFailed => 'Failed to remove item from favorites';

	/// en: 'Local Favorite'
	String get localizeFavorite => 'Local Favorite';

	/// en: 'Edit Folder'
	String get editFolderTitle => 'Edit Folder';

	/// en: 'Folder updated successfully'
	String get editFolderSuccess => 'Folder updated successfully';

	/// en: 'Failed to update folder'
	String get editFolderFailed => 'Failed to update folder';

	/// en: 'Search tags'
	String get searchTags => 'Search tags';

	/// en: 'No tags on the items in this folder yet'
	String get noTagsInFolder => 'No tags on the items in this folder yet';

	/// en: 'Shows only items carrying every selected tag'
	String get tagFilterMatchAll => 'Shows only items carrying every selected tag';

	/// en: 'Clear selected tags'
	String get clearSelectedTags => 'Clear selected tags';

	/// en: '${count} selected'
	String selectedTagCount({required Object count}) => '${count} selected';

	/// en: 'No matching tags'
	String get noMatchingTags => 'No matching tags';
}

// Path: translation
class TranslationsTranslationEn {
	TranslationsTranslationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Current Service'
	String get currentService => 'Current Service';

	/// en: 'Test Connection'
	String get testConnection => 'Test Connection';

	/// en: 'Test connection success'
	String get testConnectionSuccess => 'Test connection success';

	/// en: 'Test connection failed'
	String get testConnectionFailed => 'Test connection failed';

	/// en: 'Test connection failed: ${message}'
	String testConnectionFailedWithMessage({required Object message}) => 'Test connection failed: ${message}';

	/// en: 'Translation'
	String get translation => 'Translation';

	/// en: 'Need Verification'
	String get needVerification => 'Need Verification';

	/// en: 'Please test the connection first before enabling AI translation'
	String get needVerificationContent => 'Please test the connection first before enabling AI translation';

	/// en: 'Confirm'
	String get confirm => 'Confirm';

	/// en: 'Disclaimer'
	String get disclaimer => 'Disclaimer';

	/// en: 'Risk Warning'
	String get riskWarning => 'Risk Warning';

	/// en: 'Due to the text being generated by users, it may contain content that violates the content policy of the AI service provider'
	String get dureToRisk1 => 'Due to the text being generated by users, it may contain content that violates the content policy of the AI service provider';

	/// en: 'Inappropriate content may lead to API key suspension or service termination'
	String get dureToRisk2 => 'Inappropriate content may lead to API key suspension or service termination';

	/// en: 'Operation Suggestion'
	String get operationSuggestion => 'Operation Suggestion';

	/// en: '1. Use before strictly reviewing the content to be translated'
	String get operationSuggestion1 => '1. Use before strictly reviewing the content to be translated';

	/// en: '2. Avoid translating content involving violence, adult content, etc.'
	String get operationSuggestion2 => '2. Avoid translating content involving violence, adult content, etc.';

	/// en: 'API Config'
	String get apiConfig => 'API Config';

	/// en: 'Modify configuration will automatically close AI translation, need to test again after opening'
	String get modifyConfigWillAutoCloseAITranslation => 'Modify configuration will automatically close AI translation, need to test again after opening';

	/// en: 'API Address'
	String get apiAddress => 'API Address';

	/// en: 'Model Name'
	String get modelName => 'Model Name';

	/// en: 'For example: gpt-4-turbo'
	String get modelNameHintText => 'For example: gpt-4-turbo';

	/// en: 'Max Tokens'
	String get maxTokens => 'Max Tokens';

	/// en: 'For example: 32000'
	String get maxTokensHintText => 'For example: 32000';

	/// en: 'Temperature'
	String get temperature => 'Temperature';

	/// en: '0.0-2.0'
	String get temperatureHintText => '0.0-2.0';

	/// en: 'Click test button to verify API connection validity'
	String get clickTestButtonToVerifyAPIConnection => 'Click test button to verify API connection validity';

	/// en: 'Request Preview'
	String get requestPreview => 'Request Preview';

	/// en: 'Enable AI'
	String get enableAITranslation => 'Enable AI';

	/// en: 'Enabled'
	String get enabled => 'Enabled';

	/// en: 'Disabled'
	String get disabled => 'Disabled';

	/// en: 'Testing...'
	String get testing => 'Testing...';

	/// en: 'Test Now'
	String get testNow => 'Test Now';

	/// en: 'Connection Status'
	String get connectionStatus => 'Connection Status';

	/// en: 'Success'
	String get success => 'Success';

	/// en: 'Failed'
	String get failed => 'Failed';

	/// en: 'Information'
	String get information => 'Information';

	/// en: 'View Raw Response'
	String get viewRawResponse => 'View Raw Response';

	/// en: 'Please check input parameters format'
	String get pleaseCheckInputParametersFormat => 'Please check input parameters format';

	/// en: 'Please fill in API address, model name and key'
	String get pleaseFillInAPIAddressModelNameAndKey => 'Please fill in API address, model name and key';

	/// en: 'Please fill in valid configuration parameters'
	String get pleaseFillInValidConfigurationParameters => 'Please fill in valid configuration parameters';

	/// en: 'Please complete connection test'
	String get pleaseCompleteConnectionTest => 'Please complete connection test';

	/// en: 'Not Configured'
	String get notConfigured => 'Not Configured';

	/// en: 'API Endpoint'
	String get apiEndpoint => 'API Endpoint';

	/// en: 'Configured Key'
	String get configuredKey => 'Configured Key';

	/// en: 'Not Configured Key'
	String get notConfiguredKey => 'Not Configured Key';

	/// en: 'Authentication Status'
	String get authenticationStatus => 'Authentication Status';

	/// en: 'This field cannot be empty'
	String get thisFieldCannotBeEmpty => 'This field cannot be empty';

	/// en: 'API Key'
	String get apiKey => 'API Key';

	/// en: 'API key cannot be empty'
	String get apiKeyCannotBeEmpty => 'API key cannot be empty';

	/// en: 'Please enter valid number'
	String get pleaseEnterValidNumber => 'Please enter valid number';

	/// en: 'Range'
	String get range => 'Range';

	/// en: 'Must be greater than'
	String get mustBeGreaterThan => 'Must be greater than';

	/// en: 'Invalid API response'
	String get invalidAPIResponse => 'Invalid API response';

	/// en: 'Connection failed: ${message}'
	String connectionFailedForMessage({required Object message}) => 'Connection failed: ${message}';

	/// en: 'AI translation is not enabled, please enable it in settings'
	String get aiTranslationNotEnabledHint => 'AI translation is not enabled, please enable it in settings';

	/// en: 'Go to Settings'
	String get goToSettings => 'Go to Settings';

	/// en: 'Disable AI Translation'
	String get disableAITranslation => 'Disable AI Translation';

	/// en: 'Current Value'
	String get currentValue => 'Current Value';

	/// en: 'Configure Translation Strategy'
	String get configureTranslationStrategy => 'Configure Translation Strategy';

	/// en: 'Advanced Settings'
	String get advancedSettings => 'Advanced Settings';

	/// en: 'Translation Prompt'
	String get translationPrompt => 'Translation Prompt';

	/// en: 'Please enter translation prompt, use [TL] as the placeholder for the target language'
	String get promptHint => 'Please enter translation prompt, use [TL] as the placeholder for the target language';

	/// en: 'The prompt must contain [TL] as the placeholder for the target language'
	String get promptHelperText => 'The prompt must contain [TL] as the placeholder for the target language';

	/// en: 'The prompt must contain [TL] placeholder'
	String get promptMustContainTargetLang => 'The prompt must contain [TL] placeholder';

	/// en: 'AI translation will be disabled'
	String get aiTranslationWillBeDisabled => 'AI translation will be disabled';

	/// en: 'Due to the change of basic configuration, AI translation will be disabled'
	String get aiTranslationWillBeDisabledDueToConfigChange => 'Due to the change of basic configuration, AI translation will be disabled';

	/// en: 'Due to the change of translation prompt, AI translation will be disabled'
	String get aiTranslationWillBeDisabledDueToPromptChange => 'Due to the change of translation prompt, AI translation will be disabled';

	/// en: 'Due to the change of parameter configuration, AI translation will be disabled'
	String get aiTranslationWillBeDisabledDueToParamChange => 'Due to the change of parameter configuration, AI translation will be disabled';

	/// en: 'Currently only supports OpenAI-compatible API format (application/json request body)'
	String get onlyOpenAIAPISupported => 'Currently only supports OpenAI-compatible API format (application/json request body)';

	/// en: 'Streaming Translation'
	String get streamingTranslation => 'Streaming Translation';

	/// en: 'Streaming Translation Supported'
	String get streamingTranslationSupported => 'Streaming Translation Supported';

	/// en: 'Streaming Translation Not Supported'
	String get streamingTranslationNotSupported => 'Streaming Translation Not Supported';

	/// en: 'Streaming translation can display results in real-time during the translation process, providing a better user experience'
	String get streamingTranslationDescription => 'Streaming translation can display results in real-time during the translation process, providing a better user experience';

	/// en: 'Using full URL (ending with #)'
	String get usingFullUrlWithHash => 'Using full URL (ending with #)';

	/// en: 'When ending with #, it will be used as the actual request address'
	String get baseUrlInputHelperText => 'When ending with #, it will be used as the actual request address';

	/// en: 'Current actual URL: ${url}'
	String currentActualUrl({required Object url}) => 'Current actual URL: ${url}';

	/// en: 'URL ending with # will be used directly without adding any suffix'
	String get urlEndingWithHashTip => 'URL ending with # will be used directly without adding any suffix';

	/// en: 'Note: This feature requires API service support for streaming transmission, some models may not support it'
	String get streamingTranslationWarning => 'Note: This feature requires API service support for streaming transmission, some models may not support it';

	/// en: 'Translation Service'
	String get translationService => 'Translation Service';

	/// en: 'Select your preferred translation service'
	String get translationServiceDescription => 'Select your preferred translation service';

	/// en: 'Google Translation'
	String get googleTranslation => 'Google Translation';

	/// en: 'Free online translation service supporting multiple languages'
	String get googleTranslationDescription => 'Free online translation service supporting multiple languages';

	/// en: 'AI Translation'
	String get aiTranslation => 'AI Translation';

	/// en: 'Intelligent translation service based on large language models'
	String get aiTranslationDescription => 'Intelligent translation service based on large language models';

	/// en: 'DeepLX Translation'
	String get deeplxTranslation => 'DeepLX Translation';

	/// en: 'Open source implementation of DeepL translation, providing high-quality translation'
	String get deeplxTranslationDescription => 'Open source implementation of DeepL translation, providing high-quality translation';

	/// en: 'Features'
	String get googleTranslationFeatures => 'Features';

	/// en: 'Free to use'
	String get freeToUse => 'Free to use';

	/// en: 'No configuration required, ready to use'
	String get freeToUseDescription => 'No configuration required, ready to use';

	/// en: 'Fast response'
	String get fastResponse => 'Fast response';

	/// en: 'Fast translation speed with low latency'
	String get fastResponseDescription => 'Fast translation speed with low latency';

	/// en: 'Stable and reliable'
	String get stableAndReliable => 'Stable and reliable';

	/// en: 'Based on Google official API'
	String get stableAndReliableDescription => 'Based on Google official API';

	/// en: 'Enabled - Default translation service'
	String get enabledDefaultService => 'Enabled - Default translation service';

	/// en: 'Not enabled'
	String get notEnabled => 'Not enabled';

	/// en: 'DeepLX Translation Service'
	String get deeplxTranslationService => 'DeepLX Translation Service';

	/// en: 'DeepLX is an open source implementation of DeepL translation, supporting Free, Pro and Official endpoint modes'
	String get deeplxDescription => 'DeepLX is an open source implementation of DeepL translation, supporting Free, Pro and Official endpoint modes';

	/// en: 'Server Address'
	String get serverAddress => 'Server Address';

	/// en: 'https://api.deeplx.org'
	String get serverAddressHint => 'https://api.deeplx.org';

	/// en: 'Base address of DeepLX server'
	String get serverAddressHelperText => 'Base address of DeepLX server';

	/// en: 'Endpoint Type'
	String get endpointType => 'Endpoint Type';

	/// en: 'Free - Free endpoint, may have rate limits'
	String get freeEndpoint => 'Free - Free endpoint, may have rate limits';

	/// en: 'Pro - Requires dl_session, more stable'
	String get proEndpoint => 'Pro - Requires dl_session, more stable';

	/// en: 'Official - Official API format'
	String get officialEndpoint => 'Official - Official API format';

	/// en: 'Final Request URL'
	String get finalRequestUrl => 'Final Request URL';

	/// en: 'API Key (Optional)'
	String get apiKeyOptional => 'API Key (Optional)';

	/// en: 'For accessing protected DeepLX services'
	String get apiKeyOptionalHint => 'For accessing protected DeepLX services';

	/// en: 'Some DeepLX services require API Key for authentication'
	String get apiKeyOptionalHelperText => 'Some DeepLX services require API Key for authentication';

	/// en: 'DL Session'
	String get dlSession => 'DL Session';

	/// en: 'dl_session parameter required for Pro mode'
	String get dlSessionHint => 'dl_session parameter required for Pro mode';

	/// en: 'Session parameter required for Pro endpoint, obtained from DeepL Pro account'
	String get dlSessionHelperText => 'Session parameter required for Pro endpoint, obtained from DeepL Pro account';

	/// en: 'Pro mode requires dl_session'
	String get proModeRequiresDlSession => 'Pro mode requires dl_session';

	/// en: 'Click test button to verify DeepLX API connection'
	String get clickTestButtonToVerifyDeepLXAPI => 'Click test button to verify DeepLX API connection';

	/// en: 'Enable DeepLX Translation'
	String get enableDeepLXTranslation => 'Enable DeepLX Translation';

	/// en: 'DeepLX translation will be disabled due to configuration changes'
	String get deepLXTranslationWillBeDisabled => 'DeepLX translation will be disabled due to configuration changes';

	/// en: 'Translated Result'
	String get translatedResult => 'Translated Result';

	/// en: 'Test successful'
	String get testSuccess => 'Test successful';

	/// en: 'Please fill in DeepLX server address'
	String get pleaseFillInDeepLXServerAddress => 'Please fill in DeepLX server address';

	/// en: 'Invalid API response format'
	String get invalidAPIResponseFormat => 'Invalid API response format';

	/// en: 'Translation service returned error or empty result'
	String get translationServiceReturnedError => 'Translation service returned error or empty result';

	/// en: 'Connection failed'
	String get connectionFailed => 'Connection failed';

	/// en: 'Translation failed'
	String get translationFailed => 'Translation failed';

	/// en: 'AI translation failed'
	String get aiTranslationFailed => 'AI translation failed';

	/// en: 'DeepLX translation failed'
	String get deeplxTranslationFailed => 'DeepLX translation failed';

	/// en: 'AI translation test failed'
	String get aiTranslationTestFailed => 'AI translation test failed';

	/// en: 'DeepLX translation test failed'
	String get deeplxTranslationTestFailed => 'DeepLX translation test failed';

	/// en: 'Streaming translation timeout, forcing resource cleanup'
	String get streamingTranslationTimeout => 'Streaming translation timeout, forcing resource cleanup';

	/// en: 'Translation request timeout'
	String get translationRequestTimeout => 'Translation request timeout';

	/// en: 'Streaming translation data reception timeout'
	String get streamingTranslationDataTimeout => 'Streaming translation data reception timeout';

	/// en: 'Data reception timeout'
	String get dataReceptionTimeout => 'Data reception timeout';

	/// en: 'Error parsing stream data'
	String get streamDataParseError => 'Error parsing stream data';

	/// en: 'Streaming translation failed'
	String get streamingTranslationFailed => 'Streaming translation failed';

	/// en: 'Fallback to normal translation also failed'
	String get fallbackTranslationFailed => 'Fallback to normal translation also failed';

	/// en: 'Translation Settings'
	String get translationSettings => 'Translation Settings';

	/// en: 'Enable Google Translation'
	String get enableGoogleTranslation => 'Enable Google Translation';

	/// en: 'Thinking...'
	String get thinking => 'Thinking...';

	/// en: 'Thought Process'
	String get thoughtProcess => 'Thought Process';

	/// en: 'Model Compatibility'
	String get modelCompatibility => 'Model Compatibility';

	/// en: 'Adapt request parameters for modern models such as reasoning models (o1/o3, DeepSeek-R1, QwQ)'
	String get modelCompatibilityDescription => 'Adapt request parameters for modern models such as reasoning models (o1/o3, DeepSeek-R1, QwQ)';

	/// en: 'Reasoning Model'
	String get reasoningModel => 'Reasoning Model';

	/// en: 'For o1/o3, DeepSeek-R1, QwQ, etc. Folds the prompt into the user message, omits temperature, and uses max_completion_tokens'
	String get reasoningModelDescription => 'For o1/o3, DeepSeek-R1, QwQ, etc. Folds the prompt into the user message, omits temperature, and uses max_completion_tokens';

	/// en: 'Use max_completion_tokens'
	String get useMaxCompletionTokens => 'Use max_completion_tokens';

	/// en: 'Newer OpenAI endpoints require max_completion_tokens instead of the deprecated max_tokens'
	String get useMaxCompletionTokensDescription => 'Newer OpenAI endpoints require max_completion_tokens instead of the deprecated max_tokens';

	/// en: 'Send temperature'
	String get sendTemperature => 'Send temperature';

	/// en: 'Turn off for models that reject the temperature parameter (most reasoning models)'
	String get sendTemperatureDescription => 'Turn off for models that reject the temperature parameter (most reasoning models)';

	/// en: 'Show thought process'
	String get showReasoningProcess => 'Show thought process';

	/// en: 'Show the collapsible reasoning of reasoning models in the translation dialog'
	String get showReasoningProcessDescription => 'Show the collapsible reasoning of reasoning models in the translation dialog';

	/// en: 'Provider'
	String get provider => 'Provider';

	/// en: 'OpenAI (and compatible)'
	String get providerOpenAI => 'OpenAI (and compatible)';

	/// en: 'Anthropic (Claude)'
	String get providerAnthropic => 'Anthropic (Claude)';

	/// en: 'Google (Gemini)'
	String get providerGoogle => 'Google (Gemini)';

	/// en: 'Supports OpenAI (and any OpenAI-compatible endpoint), Anthropic and Google via the dartantic_ai SDK'
	String get multiProviderHint => 'Supports OpenAI (and any OpenAI-compatible endpoint), Anthropic and Google via the dartantic_ai SDK';

	/// en: 'Optional. Leave empty to use the provider's default endpoint; fill in for OpenAI-compatible/relay endpoints'
	String get baseUrlOptionalHelperText => 'Optional. Leave empty to use the provider\'s default endpoint; fill in for OpenAI-compatible/relay endpoints';

	/// en: 'Default endpoint'
	String get defaultEndpoint => 'Default endpoint';

	/// en: 'Provider Preset'
	String get providerPreset => 'Provider Preset';

	/// en: 'Select a preset'
	String get selectProviderPreset => 'Select a preset';

	/// en: 'Custom'
	String get presetCustom => 'Custom';

	/// en: 'Preset applied: ${name}'
	String presetApplied({required Object name}) => 'Preset applied: ${name}';

	late final TranslationsTranslationPresetNamesEn presetNames = TranslationsTranslationPresetNamesEn.internal(_root);

	/// en: 'Fetch model list'
	String get fetchModelList => 'Fetch model list';

	/// en: 'Fetching...'
	String get fetchingModels => 'Fetching...';

	/// en: 'Select Model'
	String get selectModel => 'Select Model';

	/// en: 'Search model'
	String get searchModel => 'Search model';

	/// en: 'No models found'
	String get noModelsFound => 'No models found';
}

// Path: bottomNav
class TranslationsBottomNavEn {
	TranslationsBottomNavEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Video'
	String get video => 'Video';

	/// en: 'Gallery'
	String get gallery => 'Gallery';

	/// en: 'Feed'
	String get subscription => 'Feed';

	/// en: 'Forum'
	String get community => 'Forum';

	/// en: 'Local'
	String get localMedia => 'Local';
}

// Path: navigationOrderSettings
class TranslationsNavigationOrderSettingsEn {
	TranslationsNavigationOrderSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Navigation Order Settings'
	String get title => 'Navigation Order Settings';

	/// en: 'Custom Navigation Order'
	String get customNavigationOrder => 'Custom Navigation Order';

	/// en: 'Drag to adjust the display order of pages in the bottom navigation bar and sidebar'
	String get customNavigationOrderDesc => 'Drag to adjust the display order of pages in the bottom navigation bar and sidebar';

	/// en: 'Restart app required'
	String get restartRequired => 'Restart app required';

	/// en: 'Navigation Item Sorting'
	String get navigationItemSorting => 'Navigation Item Sorting';

	/// en: 'Done'
	String get done => 'Done';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Preview Effect'
	String get previewEffect => 'Preview Effect';

	/// en: 'Bottom Navigation Preview:'
	String get bottomNavigationPreview => 'Bottom Navigation Preview:';

	/// en: 'Sidebar Preview:'
	String get sidebarPreview => 'Sidebar Preview:';

	/// en: 'Confirm Reset Navigation Order'
	String get confirmResetNavigationOrder => 'Confirm Reset Navigation Order';

	/// en: 'Are you sure you want to reset the navigation order to default settings?'
	String get confirmResetNavigationOrderDesc => 'Are you sure you want to reset the navigation order to default settings?';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Show'
	String get show => 'Show';

	/// en: 'Hide'
	String get hide => 'Hide';

	/// en: 'Hidden'
	String get hidden => 'Hidden';

	/// en: 'Tap the eye icon to show or hide Community and local files'
	String get hideHint => 'Tap the eye icon to show or hide Community and local files';

	/// en: 'Browse popular video content'
	String get videoDescription => 'Browse popular video content';

	/// en: 'Browse images and galleries'
	String get galleryDescription => 'Browse images and galleries';

	/// en: 'View latest content from followed users'
	String get subscriptionDescription => 'View latest content from followed users';

	/// en: 'Participate in community discussions'
	String get forumDescription => 'Participate in community discussions';

	/// en: 'Browse official news, articles, and broadcasts'
	String get newsDescription => 'Browse official news, articles, and broadcasts';

	/// en: 'Forum discussions plus official news, articles and broadcasts'
	String get communityDescription => 'Forum discussions plus official news, articles and broadcasts';

	/// en: 'Browse videos and images stored on this device'
	String get localMediaDescription => 'Browse videos and images stored on this device';
}

// Path: news
class TranslationsNewsEn {
	TranslationsNewsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'News'
	String get title => 'News';

	/// en: 'News Updates'
	String get newsUpdates => 'News Updates';

	/// en: 'Articles'
	String get articles => 'Articles';

	/// en: 'Broadcast'
	String get broadcast => 'Broadcast';

	/// en: 'Open in Browser'
	String get openInBrowser => 'Open in Browser';
}

// Path: displaySettings
class TranslationsDisplaySettingsEn {
	TranslationsDisplaySettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Display Settings'
	String get title => 'Display Settings';

	/// en: 'Layout Settings'
	String get layoutSettings => 'Layout Settings';

	/// en: 'Customize column count and breakpoint configuration'
	String get layoutSettingsDesc => 'Customize column count and breakpoint configuration';

	/// en: 'Grid Layout'
	String get gridLayout => 'Grid Layout';

	/// en: 'Navigation Order Settings'
	String get navigationOrderSettings => 'Navigation Order Settings';

	/// en: 'Custom Navigation Order'
	String get customNavigationOrder => 'Custom Navigation Order';

	/// en: 'Adjust the display order of pages in the bottom navigation bar and sidebar'
	String get customNavigationOrderDesc => 'Adjust the display order of pages in the bottom navigation bar and sidebar';

	/// en: 'Media cards'
	String get mediaCardSettings => 'Media cards';

	/// en: 'Mark followed creators'
	String get followingMarkTitle => 'Mark followed creators';

	/// en: 'People you follow get a check on their avatar, special follows a star. The subscriptions page shows only stars, and a creator's own page leaves the creator unmarked'
	String get followingMarkDesc => 'People you follow get a check on their avatar, special follows a star. The subscriptions page shows only stars, and a creator\'s own page leaves the creator unmarked';
}

// Path: layoutSettings
class TranslationsLayoutSettingsEn {
	TranslationsLayoutSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Layout Settings'
	String get title => 'Layout Settings';

	/// en: 'Layout Configuration Description'
	String get descriptionTitle => 'Layout Configuration Description';

	/// en: 'The configuration here will determine the number of columns displayed in video and gallery list pages. You can choose auto mode to let the system automatically adjust based on screen width, or choose manual mode to fix the column count.'
	String get descriptionContent => 'The configuration here will determine the number of columns displayed in video and gallery list pages. You can choose auto mode to let the system automatically adjust based on screen width, or choose manual mode to fix the column count.';

	/// en: 'Layout Mode'
	String get layoutMode => 'Layout Mode';

	/// en: 'Reset'
	String get reset => 'Reset';

	/// en: 'Auto Mode'
	String get autoMode => 'Auto Mode';

	/// en: 'Automatically adjust based on screen width'
	String get autoModeDesc => 'Automatically adjust based on screen width';

	/// en: 'Manual Mode'
	String get manualMode => 'Manual Mode';

	/// en: 'Use fixed column count'
	String get manualModeDesc => 'Use fixed column count';

	/// en: 'Manual Settings'
	String get manualSettings => 'Manual Settings';

	/// en: 'Fixed Columns'
	String get fixedColumns => 'Fixed Columns';

	/// en: 'columns'
	String get columns => 'columns';

	/// en: 'Breakpoint Configuration'
	String get breakpointConfig => 'Breakpoint Configuration';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Default Columns'
	String get defaultColumns => 'Default Columns';

	/// en: 'Default display for large screens'
	String get defaultColumnsDesc => 'Default display for large screens';

	/// en: 'Preview Effect'
	String get previewEffect => 'Preview Effect';

	/// en: 'Screen Width'
	String get screenWidth => 'Screen Width';

	/// en: 'Add Breakpoint'
	String get addBreakpoint => 'Add Breakpoint';

	/// en: 'Edit Breakpoint'
	String get editBreakpoint => 'Edit Breakpoint';

	/// en: 'Delete Breakpoint'
	String get deleteBreakpoint => 'Delete Breakpoint';

	/// en: 'Screen Width'
	String get screenWidthLabel => 'Screen Width';

	/// en: '600'
	String get screenWidthHint => '600';

	/// en: 'Columns'
	String get columnsLabel => 'Columns';

	/// en: '3'
	String get columnsHint => '3';

	/// en: 'Please enter width'
	String get enterWidth => 'Please enter width';

	/// en: 'Please enter valid width'
	String get enterValidWidth => 'Please enter valid width';

	/// en: 'Width cannot exceed 9999'
	String get widthCannotExceed9999 => 'Width cannot exceed 9999';

	/// en: 'Breakpoint already exists'
	String get breakpointAlreadyExists => 'Breakpoint already exists';

	/// en: 'Please enter columns'
	String get enterColumns => 'Please enter columns';

	/// en: 'Please enter valid columns'
	String get enterValidColumns => 'Please enter valid columns';

	/// en: 'Columns cannot exceed 12'
	String get columnsCannotExceed12 => 'Columns cannot exceed 12';

	/// en: 'Breakpoint already exists'
	String get breakpointConflict => 'Breakpoint already exists';

	/// en: 'Reset Layout Settings'
	String get confirmResetLayoutSettings => 'Reset Layout Settings';

	/// en: 'Are you sure you want to reset all layout settings to default values?\n\nWill restore to:\n• Auto mode\n• Default breakpoint configuration'
	String get confirmResetLayoutSettingsDesc => 'Are you sure you want to reset all layout settings to default values?\n\nWill restore to:\n• Auto mode\n• Default breakpoint configuration';

	/// en: 'Reset to Defaults'
	String get resetToDefaults => 'Reset to Defaults';

	/// en: 'Delete Breakpoint'
	String get confirmDeleteBreakpoint => 'Delete Breakpoint';

	/// en: 'Are you sure you want to delete the ${width}px breakpoint?'
	String confirmDeleteBreakpointDesc({required Object width}) => 'Are you sure you want to delete the ${width}px breakpoint?';

	/// en: 'No custom breakpoints, using default columns'
	String get noCustomBreakpoints => 'No custom breakpoints, using default columns';

	/// en: 'Breakpoint Range'
	String get breakpointRange => 'Breakpoint Range';

	/// en: '${range}px'
	String breakpointRangeDesc({required Object range}) => '${range}px';

	/// en: '≤${width}px'
	String breakpointRangeDescFirst({required Object width}) => '≤${width}px';

	/// en: '${start}-${end}px'
	String breakpointRangeDescMiddle({required Object start, required Object end}) => '${start}-${end}px';

	/// en: 'Edit'
	String get edit => 'Edit';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Save'
	String get save => 'Save';
}

// Path: mediaPlayer
class TranslationsMediaPlayerEn {
	TranslationsMediaPlayerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Video Player Error'
	String get videoPlayerError => 'Video Player Error';

	/// en: 'Video Load Failed'
	String get videoLoadFailed => 'Video Load Failed';

	/// en: 'Video Codec Not Supported'
	String get videoCodecNotSupported => 'Video Codec Not Supported';

	/// en: 'Network Connection Issue'
	String get networkConnectionIssue => 'Network Connection Issue';

	/// en: 'Insufficient Permission'
	String get insufficientPermission => 'Insufficient Permission';

	/// en: 'Unsupported Video Format'
	String get unsupportedVideoFormat => 'Unsupported Video Format';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'External Player'
	String get externalPlayer => 'External Player';

	/// en: 'Detailed Error Information'
	String get detailedErrorInfo => 'Detailed Error Information';

	/// en: 'Format'
	String get format => 'Format';

	/// en: 'Suggestion'
	String get suggestion => 'Suggestion';

	/// en: 'Android devices have limited support for WEBM format. It is recommended to use an external player or download a player app that supports WEBM'
	String get androidWebmCompatibilityIssue => 'Android devices have limited support for WEBM format. It is recommended to use an external player or download a player app that supports WEBM';

	/// en: 'Current device does not support the codec for this video format'
	String get currentDeviceCodecNotSupported => 'Current device does not support the codec for this video format';

	/// en: 'Please check your network connection and try again'
	String get checkNetworkConnection => 'Please check your network connection and try again';

	/// en: 'The app may lack necessary media playback permissions'
	String get appMayLackMediaPermission => 'The app may lack necessary media playback permissions';

	/// en: 'Please try using other video players'
	String get tryOtherVideoPlayer => 'Please try using other video players';

	/// en: 'Unrecognized video file'
	String get unrecognizedVideoFormat => 'Unrecognized video file';

	/// en: 'The link may have expired, or the response was not a video. Try again, or open it with another app.'
	String get unrecognizedVideoFormatSuggestion => 'The link may have expired, or the response was not a video. Try again, or open it with another app.';

	/// en: 'The server refused this request (403)'
	String get accessDenied => 'The server refused this request (403)';

	/// en: 'The playback link has most likely expired. Tap Retry to fetch it again, or open it with another app.'
	String get accessDeniedSuggestion => 'The playback link has most likely expired. Tap Retry to fetch it again, or open it with another app.';

	/// en: 'Mute'
	String get mute => 'Mute';

	/// en: 'Unmute'
	String get unmute => 'Unmute';

	/// en: 'VIDEO'
	String get video => 'VIDEO';

	/// en: 'CDN Server Selection'
	String get serverSelector => 'CDN Server Selection';

	/// en: 'Select the server with the lowest latency for the best playback experience'
	String get serverSelectorDescription => 'Select the server with the lowest latency for the best playback experience';

	/// en: 'Retest Speed'
	String get retestSpeed => 'Retest Speed';

	/// en: 'Waiting for speed test'
	String get waitingForSpeedTest => 'Waiting for speed test';

	/// en: 'Testing speed...'
	String get testingSpeed => 'Testing speed...';

	/// en: 'Test failed'
	String get testFailed => 'Test failed';

	/// en: 'Loading server list...'
	String get loadingServerList => 'Loading server list...';

	/// en: 'No available servers'
	String get noAvailableServers => 'No available servers';

	/// en: 'Refresh Server List'
	String get refreshServerList => 'Refresh Server List';

	/// en: 'Cannot get current video source'
	String get cannotGetSource => 'Cannot get current video source';

	/// en: 'Switched to server: ${serverName}'
	String switchedToServer({required Object serverName}) => 'Switched to server: ${serverName}';

	/// en: 'Total ${count} servers'
	String serverCount({required Object count}) => 'Total ${count} servers';

	/// en: 'Status code: ${code}'
	String statusCode({required Object code}) => 'Status code: ${code}';

	/// en: 'Connection failed'
	String get connectionFailed => 'Connection failed';

	/// en: 'Connection timeout'
	String get connectionTimeout => 'Connection timeout';

	/// en: 'Network error'
	String get networkError => 'Network error';

	/// en: 'SSL certificate error'
	String get sslError => 'SSL certificate error';

	/// en: 'Test completed'
	String get testCompleted => 'Test completed';

	/// en: 'Local'
	String get local => 'Local';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'Local video path is empty'
	String get localVideoPathEmpty => 'Local video path is empty';

	/// en: 'Local video file does not exist: ${path}'
	String localVideoFileNotExists({required Object path}) => 'Local video file does not exist: ${path}';

	/// en: 'Unable to play local video: ${error}'
	String unableToPlayLocalVideo({required Object error}) => 'Unable to play local video: ${error}';

	/// en: 'Unable to play the NAS video: ${error}'
	String unableToPlayNasVideo({required Object error}) => 'Unable to play the NAS video: ${error}';

	/// en: 'Drop video file here to play'
	String get dropVideoFileHere => 'Drop video file here to play';

	/// en: 'Supported formats: MP4, MKV, AVI, MOV, WEBM, etc.'
	String get supportedFormats => 'Supported formats: MP4, MKV, AVI, MOV, WEBM, etc.';

	/// en: 'No supported video file found'
	String get noSupportedVideoFile => 'No supported video file found';

	/// en: 'Video link open failed, retrying'
	String get retryingOpenVideoLink => 'Video link open failed, retrying';

	/// en: 'Unable to load decoder: ${event}. Try switching to software decoding in player settings and re-enter the page'
	String decoderOpenFailedWithSuggestion({required Object event}) => 'Unable to load decoder: ${event}. Try switching to software decoding in player settings and re-enter the page';

	/// en: 'Video load error: ${event}'
	String videoLoadErrorWithDetail({required Object event}) => 'Video load error: ${event}';

	/// en: 'Repeated playback failures detected. Go to Settings > Diagnostics & Feedback to export logs.'
	String get playbackFailureDiagnosticsHint => 'Repeated playback failures detected. Go to Settings > Diagnostics & Feedback to export logs.';

	/// en: 'View'
	String get openSettingsAction => 'View';

	late final TranslationsMediaPlayerNoticeEn notice = TranslationsMediaPlayerNoticeEn.internal(_root);

	/// en: 'Image Load Failed'
	String get imageLoadFailed => 'Image Load Failed';

	/// en: 'Unsupported Image Format'
	String get unsupportedImageFormat => 'Unsupported Image Format';

	/// en: 'Please try using other viewers'
	String get tryOtherViewer => 'Please try using other viewers';
}

// Path: diagnostics
class TranslationsDiagnosticsEn {
	TranslationsDiagnosticsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Diagnostics Info'
	String get infoSectionTitle => 'Diagnostics Info';

	/// en: 'App Version'
	String get appVersionLabel => 'App Version';

	/// en: 'Memory usage: ${memMB}MB'
	String memoryUsage({required Object memMB}) => 'Memory usage: ${memMB}MB';

	/// en: 'Unable to fetch device info'
	String get deviceInfoUnavailable => 'Unable to fetch device info';

	/// en: 'Secure storage'
	String get secureStorageLabel => 'Secure storage';

	/// en: 'Available'
	String get secureStorageHealthy => 'Available';

	/// en: 'Self-healed by reset (previous data cleared)'
	String get secureStorageRecovered => 'Self-healed by reset (previous data cleared)';

	/// en: 'Unavailable (login saved with fallback encryption)'
	String get secureStorageUnavailable => 'Unavailable (login saved with fallback encryption)';

	/// en: 'Local encryption by platform policy (system keychain not used on macOS)'
	String get secureStoragePlatformOptOut => 'Local encryption by platform policy (system keychain not used on macOS)';

	/// en: ' (dual-write protection on)'
	String get secureStorageDualWrite => ' (dual-write protection on)';

	/// en: 'Database schema'
	String get schemaHealthLabel => 'Database schema';

	/// en: 'OK'
	String get schemaHealthOk => 'OK';

	/// en: 'Repaired by the safety net on this launch (migration did not take effect)'
	String get schemaHealthRepairedNow => 'Repaired by the safety net on this launch (migration did not take effect)';

	/// en: 'Was repaired by the safety net before'
	String get schemaHealthRepairedBefore => 'Was repaired by the safety net before';

	/// en: 'Log Policy'
	String get logPolicySectionTitle => 'Log Policy';

	/// en: 'Config service is not initialized. Log policy cannot be adjusted.'
	String get configServiceUnavailable => 'Config service is not initialized. Log policy cannot be adjusted.';

	/// en: 'Enable logging'
	String get enableLoggingTitle => 'Enable logging';

	/// en: 'Disable to stop writing new logs'
	String get enableLoggingSubtitle => 'Disable to stop writing new logs';

	/// en: 'Enable log persistence'
	String get enableLogPersistenceTitle => 'Enable log persistence';

	/// en: 'Disable to keep logs in memory only and stop disk writes'
	String get enableLogPersistenceSubtitle => 'Disable to keep logs in memory only and stop disk writes';

	/// en: 'Minimum log level'
	String get minLogLevelTitle => 'Minimum log level';

	/// en: 'Logs below this level will be filtered out'
	String get minLogLevelSubtitle => 'Logs below this level will be filtered out';

	/// en: 'Single file size limit'
	String get maxFileSizeTitle => 'Single file size limit';

	/// en: 'Rotate when threshold is reached'
	String get maxFileSizeSubtitle => 'Rotate when threshold is reached';

	/// en: 'Main log rotated file count'
	String get rotatedFileCountTitle => 'Main log rotated file count';

	/// en: 'Number of retained files excluding the current file'
	String get rotatedFileCountSubtitle => 'Number of retained files excluding the current file';

	/// en: 'Hang log size limit'
	String get hangFileSizeTitle => 'Hang log size limit';

	/// en: 'Control hang_events file growth'
	String get hangFileSizeSubtitle => 'Control hang_events file growth';

	/// en: 'Hang log rotated file count'
	String get hangRotatedFileCountTitle => 'Hang log rotated file count';

	/// en: 'Control retained history for hang_events'
	String get hangRotatedFileCountSubtitle => 'Control retained history for hang_events';

	/// en: 'Log Health'
	String get healthSectionTitle => 'Log Health';

	/// en: 'Refresh Metrics'
	String get refreshMetrics => 'Refresh Metrics';

	/// en: 'Tools'
	String get toolsSectionTitle => 'Tools';

	/// en: 'Logs may contain sensitive information such as account data and request parameters. Do not post full logs publicly in issues; review first and send by email.'
	String get privacyNotice => 'Logs may contain sensitive information such as account data and request parameters. Do not post full logs publicly in issues; review first and send by email.';

	/// en: 'Export Logs'
	String get exportLogsTitle => 'Export Logs';

	/// en: 'Review privacy data before sending to developers'
	String get exportLogsSubtitle => 'Review privacy data before sending to developers';

	/// en: 'View Logs'
	String get viewLogsTitle => 'View Logs';

	/// en: 'View runtime logs in real time'
	String get viewLogsSubtitle => 'View runtime logs in real time';

	/// en: 'Copy Support Email'
	String get copySupportEmailTitle => 'Copy Support Email';

	/// en: 'Report Issue'
	String get reportIssueTitle => 'Report Issue';

	/// en: 'Provide reproduction steps on GitHub (do not attach full logs)'
	String get reportIssueSubtitle => 'Provide reproduction steps on GitHub (do not attach full logs)';

	/// en: 'No log health data yet'
	String get healthSummaryUnavailable => 'No log health data yet';

	/// en: 'Health metrics have not been collected yet'
	String get healthMetricsUnavailable => 'Health metrics have not been collected yet';

	/// en: 'No risk indicators detected'
	String get healthNoRiskIndicators => 'No risk indicators detected';

	late final TranslationsDiagnosticsHealthAlertEn healthAlert = TranslationsDiagnosticsHealthAlertEn.internal(_root);
	late final TranslationsDiagnosticsToastEn toast = TranslationsDiagnosticsToastEn.internal(_root);

	/// en: 'LoveIwara diagnostics logs (contains sensitive data, share carefully)'
	String get shareSubject => 'LoveIwara diagnostics logs (contains sensitive data, share carefully)';
}

// Path: logViewer
class TranslationsLogViewerEn {
	TranslationsLogViewerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log Viewer'
	String get title => 'Log Viewer';

	/// en: 'Search logs...'
	String get searchHint => 'Search logs...';

	/// en: 'No logs'
	String get emptyState => 'No logs';

	/// en: 'Copied to clipboard'
	String get copiedToClipboard => 'Copied to clipboard';
}

// Path: crashRecoveryDialog
class TranslationsCrashRecoveryDialogEn {
	TranslationsCrashRecoveryDialogEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'App exited unexpectedly'
	String get title => 'App exited unexpectedly';

	/// en: 'We detected an unclean exit in the last session. Please export diagnostics logs and email them to the developer to help us fix the issue.'
	String get description => 'We detected an unclean exit in the last session. Please export diagnostics logs and email them to the developer to help us fix the issue.';

	/// en: 'Last version: ${version}'
	String previousVersion({required Object version}) => 'Last version: ${version}';

	/// en: 'Last launch: ${time}'
	String previousStart({required Object time}) => 'Last launch: ${time}';

	/// en: 'Last exception: ${message}'
	String lastException({required Object message}) => 'Last exception: ${message}';

	/// en: 'A UI hang was detected last time and recovered automatically'
	String get lastHangRecovered => 'A UI hang was detected last time and recovered automatically';

	/// en: 'A possible UI freeze was detected last time, lasting about ${stalledMs}ms'
	String lastHangStalled({required Object stalledMs}) => 'A possible UI freeze was detected last time, lasting about ${stalledMs}ms';

	/// en: 'Go to Settings > Diagnostics & Feedback > Export Logs.'
	String get exportGuide => 'Go to Settings > Diagnostics & Feedback > Export Logs.';

	/// en: 'Logs may contain private data. Please review before emailing to:'
	String get privacyHint => 'Logs may contain private data. Please review before emailing to:';

	/// en: 'Do not attach full logs publicly in GitHub issues'
	String get issueWarning => 'Do not attach full logs publicly in GitHub issues';

	/// en: 'Got it'
	String get acknowledge => 'Got it';

	/// en: 'Email copied'
	String get supportEmailCopied => 'Email copied';
}

// Path: linkInputDialog
class TranslationsLinkInputDialogEn {
	TranslationsLinkInputDialogEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Input Link'
	String get title => 'Input Link';

	/// en: 'Support intelligently identify multiple ${webName} links and quickly jump to the corresponding page in the app (separate links from other text with spaces)'
	String supportedLinksHint({required Object webName}) => 'Support intelligently identify multiple ${webName} links and quickly jump to the corresponding page in the app (separate links from other text with spaces)';

	/// en: 'Please enter ${webName} link'
	String inputHint({required Object webName}) => 'Please enter ${webName} link';

	/// en: 'Please enter link'
	String get validatorEmptyLink => 'Please enter link';

	/// en: 'No valid ${webName} link detected'
	String validatorNoIwaraLink({required Object webName}) => 'No valid ${webName} link detected';

	/// en: 'Multiple links detected, please select one:'
	String get multipleLinksDetected => 'Multiple links detected, please select one:';

	/// en: 'Not a valid ${webName} link'
	String notIwaraLink({required Object webName}) => 'Not a valid ${webName} link';

	/// en: 'Link parsing error: ${error}'
	String linkParseError({required Object error}) => 'Link parsing error: ${error}';

	/// en: 'Unsupported Link'
	String get unsupportedLinkDialogTitle => 'Unsupported Link';

	/// en: 'This link type cannot be opened directly in the app and needs to be accessed using an external browser. Do you want to open this link in a browser?'
	String get unsupportedLinkDialogContent => 'This link type cannot be opened directly in the app and needs to be accessed using an external browser.\n\nDo you want to open this link in a browser?';

	/// en: 'Open in Browser'
	String get openInBrowser => 'Open in Browser';

	/// en: 'Confirm Open Browser'
	String get confirmOpenBrowserDialogTitle => 'Confirm Open Browser';

	/// en: 'The following link is about to be opened in an external browser:'
	String get confirmOpenBrowserDialogContent => 'The following link is about to be opened in an external browser:';

	/// en: 'Are you sure you want to continue?'
	String get confirmContinueBrowserOpen => 'Are you sure you want to continue?';

	/// en: 'Failed to open link'
	String get browserOpenFailed => 'Failed to open link';

	/// en: 'Unsupported Link'
	String get unsupportedLink => 'Unsupported Link';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Open in Browser'
	String get confirm => 'Open in Browser';
}

// Path: log
class TranslationsLogEn {
	TranslationsLogEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log Management'
	String get logManagement => 'Log Management';

	/// en: 'Enable Log Persistence'
	String get enableLogPersistence => 'Enable Log Persistence';

	/// en: 'Save logs to the database for analysis'
	String get enableLogPersistenceDesc => 'Save logs to the database for analysis';

	/// en: 'Log Database Size Limit'
	String get logDatabaseSizeLimit => 'Log Database Size Limit';

	/// en: 'Current: ${size}'
	String logDatabaseSizeLimitDesc({required Object size}) => 'Current: ${size}';

	/// en: 'Export Current Logs'
	String get exportCurrentLogs => 'Export Current Logs';

	/// en: 'Export the current application logs to help developers diagnose problems'
	String get exportCurrentLogsDesc => 'Export the current application logs to help developers diagnose problems';

	/// en: 'Export History Logs'
	String get exportHistoryLogs => 'Export History Logs';

	/// en: 'Export logs within a specified date range'
	String get exportHistoryLogsDesc => 'Export logs within a specified date range';

	/// en: 'Export Merged Logs'
	String get exportMergedLogs => 'Export Merged Logs';

	/// en: 'Export merged logs within a specified date range'
	String get exportMergedLogsDesc => 'Export merged logs within a specified date range';

	/// en: 'Show Log Stats'
	String get showLogStats => 'Show Log Stats';

	/// en: 'Log export success'
	String get logExportSuccess => 'Log export success';

	/// en: 'Log export failed: ${error}'
	String logExportFailed({required Object error}) => 'Log export failed: ${error}';

	/// en: 'View statistics of various types of logs'
	String get showLogStatsDesc => 'View statistics of various types of logs';

	/// en: 'Failed to get log statistics: ${error}'
	String logExtractFailed({required Object error}) => 'Failed to get log statistics: ${error}';

	/// en: 'Clear All Logs'
	String get clearAllLogs => 'Clear All Logs';

	/// en: 'Clear all log data'
	String get clearAllLogsDesc => 'Clear all log data';

	/// en: 'Confirm Clear'
	String get confirmClearAllLogs => 'Confirm Clear';

	/// en: 'Are you sure you want to clear all log data? This operation cannot be undone.'
	String get confirmClearAllLogsDesc => 'Are you sure you want to clear all log data? This operation cannot be undone.';

	/// en: 'Log cleared successfully'
	String get clearAllLogsSuccess => 'Log cleared successfully';

	/// en: 'Failed to clear logs: ${error}'
	String clearAllLogsFailed({required Object error}) => 'Failed to clear logs: ${error}';

	/// en: 'Unable to get log size information'
	String get unableToGetLogSizeInfo => 'Unable to get log size information';

	/// en: 'Current Log Size:'
	String get currentLogSize => 'Current Log Size:';

	/// en: 'Log Count:'
	String get logCount => 'Log Count:';

	/// en: 'logs'
	String get logCountUnit => 'logs';

	/// en: 'Log Size Limit:'
	String get logSizeLimit => 'Log Size Limit:';

	/// en: 'Usage Rate:'
	String get usageRate => 'Usage Rate:';

	/// en: 'Exceed Limit'
	String get exceedLimit => 'Exceed Limit';

	/// en: 'Remaining'
	String get remaining => 'Remaining';

	/// en: 'Current log size exceeded, please clean old logs or increase log size limit'
	String get currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit => 'Current log size exceeded, please clean old logs or increase log size limit';

	/// en: 'Current log size almost exceeded, please clean old logs'
	String get currentLogSizeAlmostExceededPleaseCleanOldLogs => 'Current log size almost exceeded, please clean old logs';

	/// en: 'Cleaning old logs...'
	String get cleaningOldLogs => 'Cleaning old logs...';

	/// en: 'Log cleaning completed'
	String get logCleaningCompleted => 'Log cleaning completed';

	/// en: 'Log cleaning process may not be completed'
	String get logCleaningProcessMayNotBeCompleted => 'Log cleaning process may not be completed';

	/// en: 'Clean exceeded logs'
	String get cleanExceededLogs => 'Clean exceeded logs';

	/// en: 'No logs to export'
	String get noLogsToExport => 'No logs to export';

	/// en: 'Exporting logs...'
	String get exportingLogs => 'Exporting logs...';

	/// en: 'No history logs to export, please try using the app for a while first'
	String get noHistoryLogsToExport => 'No history logs to export, please try using the app for a while first';

	/// en: 'Select Log Date'
	String get selectLogDate => 'Select Log Date';

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Select Merge Range'
	String get selectMergeRange => 'Select Merge Range';

	/// en: 'Please select the log time range to merge'
	String get selectMergeRangeHint => 'Please select the log time range to merge';

	/// en: 'Recent ${days} days'
	String selectMergeRangeDays({required Object days}) => 'Recent ${days} days';

	/// en: 'Log Stats'
	String get logStats => 'Log Stats';

	/// en: 'Today Logs: ${count} logs'
	String todayLogs({required Object count}) => 'Today Logs: ${count} logs';

	/// en: 'Recent 7 Days Logs: ${count} logs'
	String recent7DaysLogs({required Object count}) => 'Recent 7 Days Logs: ${count} logs';

	/// en: 'Total Logs: ${count} logs'
	String totalLogs({required Object count}) => 'Total Logs: ${count} logs';

	/// en: 'Set Log Database Size Limit'
	String get setLogDatabaseSizeLimit => 'Set Log Database Size Limit';

	/// en: 'Current Log Size: ${size}'
	String currentLogSizeWithSize({required Object size}) => 'Current Log Size: ${size}';

	/// en: 'Warning'
	String get warning => 'Warning';

	/// en: 'New size limit: ${size}'
	String newSizeLimit({required Object size}) => 'New size limit: ${size}';

	/// en: 'Confirm to continue'
	String get confirmToContinue => 'Confirm to continue';

	/// en: 'Log size limit set to ${size}'
	String logSizeLimitSetSuccess({required Object size}) => 'Log size limit set to ${size}';
}

// Path: emoji
class TranslationsEmojiEn {
	TranslationsEmojiEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Recent'
	String get recentlyUsed => 'Recent';

	/// en: '${count} inserted'
	String insertedCount({required Object count}) => '${count} inserted';

	/// en: 'Emoji'
	String get name => 'Emoji';

	/// en: 'Size'
	String get size => 'Size';

	/// en: 'Small'
	String get small => 'Small';

	/// en: 'Medium'
	String get medium => 'Medium';

	/// en: 'Large'
	String get large => 'Large';

	/// en: 'Extra Large'
	String get extraLarge => 'Extra Large';

	/// en: 'Emoji link copied'
	String get copyEmojiLinkSuccess => 'Emoji link copied';

	/// en: 'Emoji Preview'
	String get preview => 'Emoji Preview';

	/// en: 'Emoji Library'
	String get library => 'Emoji Library';

	/// en: 'No emojis'
	String get noEmojis => 'No emojis';

	/// en: 'Click the button in the top right to add emojis'
	String get clickToAddEmojis => 'Click the button in the top right to add emojis';

	/// en: 'Add Emojis'
	String get addEmojis => 'Add Emojis';

	/// en: 'Image Preview'
	String get imagePreview => 'Image Preview';

	/// en: 'Image load failed'
	String get imageLoadFailed => 'Image load failed';

	/// en: 'Loading...'
	String get loading => 'Loading...';

	/// en: 'Delete'
	String get delete => 'Delete';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Delete Image'
	String get deleteImage => 'Delete Image';

	/// en: 'Are you sure you want to delete this image?'
	String get confirmDeleteImage => 'Are you sure you want to delete this image?';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Batch Delete'
	String get batchDelete => 'Batch Delete';

	/// en: 'Are you sure you want to delete the selected ${count} images? This operation cannot be undone.'
	String confirmBatchDelete({required Object count}) => 'Are you sure you want to delete the selected ${count} images? This operation cannot be undone.';

	/// en: 'Successfully deleted'
	String get deleteSuccess => 'Successfully deleted';

	/// en: 'Add Image'
	String get addImage => 'Add Image';

	/// en: 'Add by URL'
	String get addImageByUrl => 'Add by URL';

	/// en: 'Add Image URL'
	String get addImageUrl => 'Add Image URL';

	/// en: 'Image URL'
	String get imageUrl => 'Image URL';

	/// en: 'Please enter image URL'
	String get enterImageUrl => 'Please enter image URL';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Batch Import'
	String get batchImport => 'Batch Import';

	/// en: 'Please enter JSON format URL array:'
	String get enterJsonUrlArray => 'Please enter JSON format URL array:';

	/// en: 'Format example:\n["url1", "url2", "url3"]'
	String get formatExample => 'Format example:\n["url1", "url2", "url3"]';

	/// en: 'Please paste JSON format URL array'
	String get pasteJsonUrlArray => 'Please paste JSON format URL array';

	/// en: 'Import'
	String get import => 'Import';

	/// en: 'Successfully imported ${count} images'
	String importSuccess({required Object count}) => 'Successfully imported ${count} images';

	/// en: 'JSON format error, please check input'
	String get jsonFormatError => 'JSON format error, please check input';

	/// en: 'Create Emoji Group'
	String get createGroup => 'Create Emoji Group';

	/// en: 'Group Name'
	String get groupName => 'Group Name';

	/// en: 'Please enter group name'
	String get enterGroupName => 'Please enter group name';

	/// en: 'Create'
	String get create => 'Create';

	/// en: 'Edit Group Name'
	String get editGroupName => 'Edit Group Name';

	/// en: 'Save'
	String get save => 'Save';

	/// en: 'Delete Group'
	String get deleteGroup => 'Delete Group';

	/// en: 'Are you sure you want to delete this emoji group? All images in the group will also be deleted.'
	String get confirmDeleteGroup => 'Are you sure you want to delete this emoji group? All images in the group will also be deleted.';

	/// en: '${count} images'
	String imageCount({required Object count}) => '${count} images';

	/// en: 'Select Emoji'
	String get selectEmoji => 'Select Emoji';

	/// en: 'No emojis in this group'
	String get noEmojisInGroup => 'No emojis in this group';

	/// en: 'Go to settings to add emojis'
	String get goToSettingsToAddEmojis => 'Go to settings to add emojis';

	/// en: 'Emoji Management'
	String get emojiManagement => 'Emoji Management';

	/// en: 'Manage emoji groups and images'
	String get manageEmojiGroupsAndImages => 'Manage emoji groups and images';

	/// en: 'Upload Local Images'
	String get uploadLocalImages => 'Upload Local Images';

	/// en: 'Uploading Images'
	String get uploadingImages => 'Uploading Images';

	/// en: 'Uploading ${count} images, please wait...'
	String uploadingImagesProgress({required Object count}) => 'Uploading ${count} images, please wait...';

	/// en: 'Please do not close this dialog'
	String get doNotCloseDialog => 'Please do not close this dialog';

	/// en: 'Successfully uploaded ${count} images'
	String uploadSuccess({required Object count}) => 'Successfully uploaded ${count} images';

	/// en: 'Failed ${count}'
	String uploadFailed({required Object count}) => 'Failed ${count}';

	/// en: 'Image upload failed, please check network connection or file format'
	String get uploadFailedMessage => 'Image upload failed, please check network connection or file format';

	/// en: 'Error occurred during upload: ${error}'
	String uploadErrorMessage({required Object error}) => 'Error occurred during upload: ${error}';
}

// Path: searchFilter
class TranslationsSearchFilterEn {
	TranslationsSearchFilterEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Field'
	String get selectField => 'Select Field';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Clear All'
	String get clearAll => 'Clear All';

	/// en: 'Generated Query'
	String get generatedQuery => 'Generated Query';

	/// en: 'Copy to Clipboard'
	String get copyToClipboard => 'Copy to Clipboard';

	/// en: 'Copied'
	String get copied => 'Copied';

	/// en: '${count} filters'
	String filterCount({required Object count}) => '${count} filters';

	/// en: 'Filter Settings'
	String get filterSettings => 'Filter Settings';

	/// en: 'Field'
	String get field => 'Field';

	/// en: 'Operator'
	String get operator => 'Operator';

	/// en: 'Language'
	String get language => 'Language';

	/// en: 'Value'
	String get value => 'Value';

	/// en: 'Date Range'
	String get dateRange => 'Date Range';

	/// en: 'Number Range'
	String get numberRange => 'Number Range';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: 'Date'
	String get date => 'Date';

	/// en: 'Number'
	String get number => 'Number';

	/// en: 'Boolean'
	String get boolean => 'Boolean';

	/// en: 'Tags'
	String get tags => 'Tags';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Click to select date'
	String get clickToSelectDate => 'Click to select date';

	/// en: 'Please enter valid number'
	String get pleaseEnterValidNumber => 'Please enter valid number';

	/// en: 'Please enter valid date format (YYYY-MM-DD)'
	String get pleaseEnterValidDate => 'Please enter valid date format (YYYY-MM-DD)';

	/// en: 'Start value must be less than end value'
	String get startValueMustBeLessThanEndValue => 'Start value must be less than end value';

	/// en: 'Start date must be before end date'
	String get startDateMustBeBeforeEndDate => 'Start date must be before end date';

	/// en: 'Please fill start value'
	String get pleaseFillStartValue => 'Please fill start value';

	/// en: 'Please fill end value'
	String get pleaseFillEndValue => 'Please fill end value';

	/// en: 'Range value format error'
	String get rangeValueFormatError => 'Range value format error';

	/// en: 'Contains'
	String get contains => 'Contains';

	/// en: 'Equals'
	String get equals => 'Equals';

	/// en: 'Not Equals'
	String get notEquals => 'Not Equals';

	/// en: '>'
	String get greaterThan => '>';

	/// en: '>='
	String get greaterEqual => '>=';

	/// en: '<'
	String get lessThan => '<';

	/// en: '<='
	String get lessEqual => '<=';

	/// en: 'Range'
	String get range => 'Range';

	/// en: 'Contains Any'
	String get kIn => 'Contains Any';

	/// en: 'Not Contains Any'
	String get notIn => 'Not Contains Any';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Nickname'
	String get nickname => 'Nickname';

	/// en: 'Registration Date'
	String get registrationDate => 'Registration Date';

	/// en: 'Description'
	String get description => 'Description';

	/// en: 'Title'
	String get title => 'Title';

	/// en: 'Body'
	String get body => 'Body';

	/// en: 'Author'
	String get author => 'Author';

	/// en: 'Publish Date'
	String get publishDate => 'Publish Date';

	/// en: 'Private'
	String get private => 'Private';

	/// en: 'Duration (seconds)'
	String get duration => 'Duration (seconds)';

	/// en: 'Likes'
	String get likes => 'Likes';

	/// en: 'Views'
	String get views => 'Views';

	/// en: 'Comments'
	String get comments => 'Comments';

	/// en: 'Rating'
	String get rating => 'Rating';

	/// en: 'Image Count'
	String get imageCount => 'Image Count';

	/// en: 'Video Count'
	String get videoCount => 'Video Count';

	/// en: 'Create Date'
	String get createDate => 'Create Date';

	/// en: 'Content'
	String get content => 'Content';

	/// en: 'All'
	String get all => 'All';

	/// en: 'Adult'
	String get adult => 'Adult';

	/// en: 'General'
	String get general => 'General';

	/// en: 'Yes'
	String get yes => 'Yes';

	/// en: 'No'
	String get no => 'No';

	/// en: 'Users'
	String get users => 'Users';

	/// en: 'Videos'
	String get videos => 'Videos';

	/// en: 'Images'
	String get images => 'Images';

	/// en: 'Posts'
	String get posts => 'Posts';

	/// en: 'Forum Threads'
	String get forumThreads => 'Forum Threads';

	/// en: 'Forum Posts'
	String get forumPosts => 'Forum Posts';

	/// en: 'Playlists'
	String get playlists => 'Playlists';

	late final TranslationsSearchFilterSortTypesEn sortTypes = TranslationsSearchFilterSortTypesEn.internal(_root);

	/// en: 'Changes apply instantly'
	String get drawerSubtitle => 'Changes apply instantly';
}

// Path: firstTimeSetup
class TranslationsFirstTimeSetupEn {
	TranslationsFirstTimeSetupEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsFirstTimeSetupWelcomeEn welcome = TranslationsFirstTimeSetupWelcomeEn.internal(_root);
	late final TranslationsFirstTimeSetupBasicEn basic = TranslationsFirstTimeSetupBasicEn.internal(_root);
	late final TranslationsFirstTimeSetupNetworkEn network = TranslationsFirstTimeSetupNetworkEn.internal(_root);
	late final TranslationsFirstTimeSetupThemeEn theme = TranslationsFirstTimeSetupThemeEn.internal(_root);
	late final TranslationsFirstTimeSetupPlayerEn player = TranslationsFirstTimeSetupPlayerEn.internal(_root);
	late final TranslationsFirstTimeSetupSpatialEn spatial = TranslationsFirstTimeSetupSpatialEn.internal(_root);
	late final TranslationsFirstTimeSetupCompletionEn completion = TranslationsFirstTimeSetupCompletionEn.internal(_root);
	late final TranslationsFirstTimeSetupCommonEn common = TranslationsFirstTimeSetupCommonEn.internal(_root);
}

// Path: proxyHelper
class TranslationsProxyHelperEn {
	TranslationsProxyHelperEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'System proxy detected'
	String get systemProxyDetected => 'System proxy detected';

	/// en: 'Copied'
	String get copied => 'Copied';

	/// en: 'Copy'
	String get copy => 'Copy';
}

// Path: tagSelector
class TranslationsTagSelectorEn {
	TranslationsTagSelectorEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Select Tags'
	String get selectTags => 'Select Tags';

	/// en: 'Click to select tags'
	String get clickToSelectTags => 'Click to select tags';

	/// en: 'Add Tag'
	String get addTag => 'Add Tag';

	/// en: 'Remove Tag'
	String get removeTag => 'Remove Tag';

	/// en: 'Delete Tag'
	String get deleteTag => 'Delete Tag';

	/// en: 'First add tags, then click to select from existing tags'
	String get usageInstructions => 'First add tags, then click to select from existing tags';

	/// en: 'Usage Instructions'
	String get usageInstructionsTooltip => 'Usage Instructions';

	/// en: 'Add Tag'
	String get addTagTooltip => 'Add Tag';

	/// en: 'Remove Tag'
	String get removeTagTooltip => 'Remove Tag';

	/// en: 'Cancel Selection'
	String get cancelSelection => 'Cancel Selection';

	/// en: 'Select All'
	String get selectAll => 'Select All';

	/// en: 'Cancel Select All'
	String get cancelSelectAll => 'Cancel Select All';

	/// en: 'Delete'
	String get delete => 'Delete';
}

// Path: anime4k
class TranslationsAnime4kEn {
	TranslationsAnime4kEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Real-time video upscaling and denoising, improving animation video quality'
	String get realTimeVideoUpscalingAndDenoising => 'Real-time video upscaling and denoising, improving animation video quality';

	/// en: 'Anime4K Settings'
	String get settings => 'Anime4K Settings';

	/// en: 'Anime4K Preset'
	String get preset => 'Anime4K Preset';

	/// en: 'Disable Anime4K'
	String get disable => 'Disable Anime4K';

	/// en: 'Disable video enhancement effects'
	String get disableDescription => 'Disable video enhancement effects';

	/// en: 'High Quality Presets'
	String get highQualityPresets => 'High Quality Presets';

	/// en: 'Fast Presets'
	String get fastPresets => 'Fast Presets';

	/// en: 'Lightweight Presets'
	String get litePresets => 'Lightweight Presets';

	/// en: 'More Lightweight Presets'
	String get moreLitePresets => 'More Lightweight Presets';

	/// en: 'Custom Presets'
	String get customPresets => 'Custom Presets';

	late final TranslationsAnime4kPresetGroupsEn presetGroups = TranslationsAnime4kPresetGroupsEn.internal(_root);
	late final TranslationsAnime4kPresetDescriptionsEn presetDescriptions = TranslationsAnime4kPresetDescriptionsEn.internal(_root);
	late final TranslationsAnime4kPresetNamesEn presetNames = TranslationsAnime4kPresetNamesEn.internal(_root);

	/// en: '💡 Tip: Choose appropriate presets based on device performance. Low-end devices are recommended to use lightweight presets.'
	String get performanceTip => '💡 Tip: Choose appropriate presets based on device performance. Low-end devices are recommended to use lightweight presets.';

	/// en: '⚠️ Some mobile GPUs (e.g. Kirin 980 / Mali-G76) cannot render any custom shader. If the picture turns black while audio keeps playing, turn Anime4K off here.'
	String get compatibilityTip => '⚠️ Some mobile GPUs (e.g. Kirin 980 / Mali-G76) cannot render any custom shader. If the picture turns black while audio keeps playing, turn Anime4K off here.';

	/// en: 'Your device's GPU failed to render the Anime4K shader, so it has been turned off automatically.'
	String get autoDisabledOnRenderFailure => 'Your device\'s GPU failed to render the Anime4K shader, so it has been turned off automatically.';
}

// Path: siteMode
class TranslationsSiteModeEn {
	TranslationsSiteModeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Site Mode'
	String get title => 'Site Mode';

	/// en: 'Main'
	String get mainSite => 'Main';

	/// en: 'AI'
	String get aiSite => 'AI';

	/// en: 'Current ${currentSite} · Tap to switch to ${nextSite}'
	String drawerSubtitle({required Object currentSite, required Object nextSite}) => 'Current ${currentSite} · Tap to switch to ${nextSite}';

	/// en: 'Switch Site Mode'
	String get dialogTitle => 'Switch Site Mode';

	/// en: 'Switching will refresh the entire app and reset previously loaded lists and page state.'
	String get dialogDescription => 'Switching will refresh the entire app and reset previously loaded lists and page state.';

	/// en: 'Choose Target Site'
	String get chooseLinkTargetTitle => 'Choose Target Site';

	/// en: 'This link does not include a domain. Please choose whether to open it in Main or AI.'
	String get chooseLinkTargetDescription => 'This link does not include a domain. Please choose whether to open it in Main or AI.';

	/// en: 'Once opened, this page and its follow-up detail requests will continue using the selected site.'
	String get chooseLinkTargetHint => 'Once opened, this page and its follow-up detail requests will continue using the selected site.';

	/// en: 'You are already using this site mode.'
	String get alreadyUsing => 'You are already using this site mode.';

	/// en: 'Open in ${site}'
	String openInSite({required Object site}) => 'Open in ${site}';

	/// en: 'After confirming, future requests will use ${site} mode.'
	String confirmUsing({required Object site}) => 'After confirming, future requests will use ${site} mode.';

	/// en: 'Switched to ${site}. The app has been refreshed.'
	String switched({required Object site}) => 'Switched to ${site}. The app has been refreshed.';
}

// Path: savedSearchConfig
class TranslationsSavedSearchConfigEn {
	TranslationsSavedSearchConfigEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saved Filters'
	String get title => 'Saved Filters';

	/// en: 'No saved filters yet'
	String get empty => 'No saved filters yet';

	/// en: 'Save current filter'
	String get saveTooltip => 'Save current filter';

	/// en: 'Save Filter'
	String get namePromptTitle => 'Save Filter';

	/// en: 'Name'
	String get nameLabel => 'Name';

	/// en: 'Enter a name'
	String get nameHint => 'Enter a name';

	/// en: 'Filter saved'
	String get saveSuccess => 'Filter saved';

	/// en: 'Filter removed'
	String get deleteSuccess => 'Filter removed';

	/// en: 'Save current filter'
	String get addCurrent => 'Save current filter';

	/// en: 'Long-press and drag to reorder'
	String get reorderHint => 'Long-press and drag to reorder';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: 'Unnamed'
	String get unnamed => 'Unnamed';

	/// en: 'All content (no filter)'
	String get noConditions => 'All content (no filter)';

	/// en: '${count} tags'
	String tagsCount({required Object count}) => '${count} tags';
}

// Path: savedSearch
class TranslationsSavedSearchEn {
	TranslationsSavedSearchEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Saved Searches'
	String get title => 'Saved Searches';

	/// en: 'No saved searches yet'
	String get empty => 'No saved searches yet';

	/// en: 'Save current search'
	String get saveTooltip => 'Save current search';

	/// en: 'Save Search'
	String get namePromptTitle => 'Save Search';

	/// en: 'Name'
	String get nameLabel => 'Name';

	/// en: 'Enter a name'
	String get nameHint => 'Enter a name';

	/// en: 'Search saved'
	String get saveSuccess => 'Search saved';

	/// en: 'Search removed'
	String get deleteSuccess => 'Search removed';

	/// en: 'Save current search'
	String get addCurrent => 'Save current search';

	/// en: 'Long-press and drag to reorder'
	String get reorderHint => 'Long-press and drag to reorder';

	/// en: 'Rename'
	String get rename => 'Rename';

	/// en: '(No keyword)'
	String get noKeyword => '(No keyword)';

	/// en: '${count} filters'
	String filtersCount({required Object count}) => '${count} filters';
}

// Path: defaultBlacklistReminder
class TranslationsDefaultBlacklistReminderEn {
	TranslationsDefaultBlacklistReminderEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Default Tag Blacklist Detected'
	String get title => 'Default Tag Blacklist Detected';

	/// en: 'Your account is still using the tag blacklist that the website automatically applies to every new account. Would you like to review and manage it?'
	String get content => 'Your account is still using the tag blacklist that the website automatically applies to every new account. Would you like to review and manage it?';

	/// en: 'Manage'
	String get goManage => 'Manage';

	/// en: 'Not now'
	String get dismiss => 'Not now';
}

// Path: hideSensitiveReminder
class TranslationsHideSensitiveReminderEn {
	TranslationsHideSensitiveReminderEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Content filtering'
	String get contentFilter => 'Content filtering';

	/// en: 'When on, every video and image with a sensitive tag is hidden from search and lists. This is separate from your tag blacklist: even if those tags are not blacklisted, the content stays hidden. Synced with your iwara account settings.'
	String get desc => 'When on, every video and image with a sensitive tag is hidden from search and lists. This is separate from your tag blacklist: even if those tags are not blacklisted, the content stays hidden. Synced with your iwara account settings.';

	/// en: 'Hides only the tags you added yourself'
	String get blacklistHint => 'Hides only the tags you added yourself';

	/// en: '“Hide Sensitive Content” is off. Refresh a list to see the change.'
	String get turnedOff => '“Hide Sensitive Content” is off. Refresh a list to see the change.';

	/// en: '“Hide Sensitive Content” is on'
	String get turnedOn => '“Hide Sensitive Content” is on';

	/// en: 'Failed to update “Hide Sensitive Content”: ${error}'
	String updateFailed({required Object error}) => 'Failed to update “Hide Sensitive Content”: ${error}';

	/// en: '“Hide Sensitive Content” is on'
	String get reminderTitle => '“Hide Sensitive Content” is on';

	/// en: 'Your iwara account has “Hide Sensitive Content” turned on. It hides every video and image with a sensitive tag from search and lists. This is separate from the tag blacklist: even if those tags are not on your blacklist, the content stays hidden while it is on. We will only remind you once. You can change it any time on the Tag Blacklist page or your profile page.'
	String get reminderContent => 'Your iwara account has “Hide Sensitive Content” turned on. It hides every video and image with a sensitive tag from search and lists. This is separate from the tag blacklist: even if those tags are not on your blacklist, the content stays hidden while it is on.\n\nWe will only remind you once. You can change it any time on the Tag Blacklist page or your profile page.';

	/// en: 'Keep it on'
	String get keepOn => 'Keep it on';

	/// en: 'Settings'
	String get goSettings => 'Settings';

	/// en: 'Turn off'
	String get turnOff => 'Turn off';
}

// Path: colorVisionAssist
class TranslationsColorVisionAssistEn {
	TranslationsColorVisionAssistEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Color Vision Assist'
	String get title => 'Color Vision Assist';

	/// en: 'Corrects video colors for color-vision-deficient viewers, can be used together with Anime4K'
	String get description => 'Corrects video colors for color-vision-deficient viewers, can be used together with Anime4K';

	/// en: 'Corrects gallery image colors for color-vision-deficient viewers (independent of the player switch)'
	String get galleryDescription => 'Corrects gallery image colors for color-vision-deficient viewers (independent of the player switch)';

	/// en: 'Corrects gallery image colors for color-vision-deficient viewers. Applies only to the 2D viewer inside this panel — images on the spatial screen are rendered natively and do not pass through this filter'
	String get galleryDescriptionSpatial => 'Corrects gallery image colors for color-vision-deficient viewers. Applies only to the 2D viewer inside this panel — images on the spatial screen are rendered natively and do not pass through this filter';

	/// en: 'Off'
	String get disable => 'Off';

	/// en: 'No color correction'
	String get disableDescription => 'No color correction';

	/// en: 'Red Assist (Protanopia)'
	String get protanopia => 'Red Assist (Protanopia)';

	/// en: 'For protanopia — difficulty distinguishing red'
	String get protanopiaDescription => 'For protanopia — difficulty distinguishing red';

	/// en: 'Green Assist (Deuteranopia)'
	String get deuteranopia => 'Green Assist (Deuteranopia)';

	/// en: 'For deuteranopia — difficulty distinguishing green'
	String get deuteranopiaDescription => 'For deuteranopia — difficulty distinguishing green';

	/// en: 'Blue Assist (Tritanopia)'
	String get tritanopia => 'Blue Assist (Tritanopia)';

	/// en: 'For tritanopia — difficulty distinguishing blue and yellow'
	String get tritanopiaDescription => 'For tritanopia — difficulty distinguishing blue and yellow';

	/// en: '${filterName} applied, takes effect immediately'
	String appliedToast({required Object filterName}) => '${filterName} applied, takes effect immediately';

	/// en: 'Color vision assist disabled'
	String get disabledToast => 'Color vision assist disabled';
}

// Path: externalPlayer
class TranslationsExternalPlayerEn {
	TranslationsExternalPlayerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Open with another app'
	String get title => 'Open with another app';

	/// en: 'Hand the current video to another player on this device, such as Skybox or Pigasus on a VR headset, or MX Player and VLC on a phone'
	String get description => 'Hand the current video to another player on this device, such as Skybox or Pigasus on a VR headset, or MX Player and VLC on a phone';

	/// en: 'Choose another app'
	String get openWithOtherApp => 'Choose another app';

	/// en: 'Show the system chooser and pick a player to take over'
	String get openWithOtherAppDescription => 'Show the system chooser and pick a player to take over';

	/// en: 'Open in default player'
	String get openWithSystemPlayer => 'Open in default player';

	/// en: 'Hand it to the system's default video app'
	String get openWithSystemPlayerDescription => 'Hand it to the system\'s default video app';

	/// en: 'Copy video link'
	String get copyLink => 'Copy video link';

	/// en: 'For players that can only paste a URL, such as Skybox or DeoVR'
	String get copyLinkDescription => 'For players that can only paste a URL, such as Skybox or DeoVR';

	/// en: 'Video link copied'
	String get linkCopied => 'Video link copied';

	/// en: 'Local file'
	String get sourceLocal => 'Local file';

	/// en: 'Direct link'
	String get sourceOnline => 'Direct link';

	/// en: 'Direct link · ${quality}'
	String sourceOnlineWithQuality({required Object quality}) => 'Direct link · ${quality}';

	/// en: 'Direct links expire, so an external player may stop partway through. Downloading first is the reliable route.'
	String get onlineLinkExpiryHint => 'Direct links expire, so an external player may stop partway through. Downloading first is the reliable route.';

	/// en: 'If your VR player is missing from the chooser, use Copy video link and paste it inside that player.'
	String get vrPlayerHint => 'If your VR player is missing from the chooser, use Copy video link and paste it inside that player.';

	/// en: 'No app on this device can open the video'
	String get noHandler => 'No app on this device can open the video';

	/// en: 'Handoff failed: ${message}'
	String handoffFailed({required Object message}) => 'Handoff failed: ${message}';

	/// en: 'Handoff failed'
	String get handoffFailedUnknown => 'Handoff failed';

	/// en: 'Could not get the current video address, please try again'
	String get sourceUnavailable => 'Could not get the current video address, please try again';

	/// en: 'The local file no longer exists'
	String get localFileMissing => 'The local file no longer exists';

	/// en: 'Handed off to the external player'
	String get handedOff => 'Handed off to the external player';

	/// en: 'External players'
	String get desktopSectionTitle => 'External players';

	/// en: 'Manage external players'
	String get managePlayers => 'Manage external players';

	/// en: 'PCVR players like HereSphere, DeoVR and Whirligig are not the system default app. Point this at their .exe and you can hand the current video over straight from the player.'
	String get managePlayersDescWindows => 'PCVR players like HereSphere, DeoVR and Whirligig are not the system default app. Point this at their .exe and you can hand the current video over straight from the player.';

	/// en: 'Point this at players such as IINA, VLC or mpv and you can hand the current video over straight from the player.'
	String get managePlayersDescMac => 'Point this at players such as IINA, VLC or mpv and you can hand the current video over straight from the player.';

	/// en: 'Point this at players such as mpv, VLC or Celluloid and you can hand the current video over straight from the player.'
	String get managePlayersDescLinux => 'Point this at players such as mpv, VLC or Celluloid and you can hand the current video over straight from the player.';

	/// en: 'Pick the main .exe inside the player's install folder, e.g. HereSphere.exe or vlc.exe. Desktop shortcuts (.lnk) will not work.'
	String get pickExecutableHintWindows => 'Pick the main .exe inside the player\'s install folder, e.g. HereSphere.exe or vlc.exe. Desktop shortcuts (.lnk) will not work.';

	/// en: 'Pick the player's .app in Applications, e.g. IINA.app — the real executable inside is located for you.'
	String get pickExecutableHintMac => 'Pick the player\'s .app in Applications, e.g. IINA.app — the real executable inside is located for you.';

	/// en: 'Pick the player's executable, e.g. /usr/bin/mpv. Running which mpv will tell you where it lives.'
	String get pickExecutableHintLinux => 'Pick the player\'s executable, e.g. /usr/bin/mpv. Running which mpv will tell you where it lives.';

	/// en: 'Once configured it shows up as its own entry under Open with another app on the player page. Common ones: ${examples}'
	String emptyStateGuide({required Object examples}) => 'Once configured it shows up as its own entry under Open with another app on the player page. Common ones: ${examples}';

	/// en: 'No installed players found. Custom install folders and portable builds cannot be detected — use Add player to point at one yourself.'
	String get detectNothingFoundGuide => 'No installed players found. Custom install folders and portable builds cannot be detected — use Add player to point at one yourself.';

	/// en: 'No new players found; everything installed is already in the list'
	String get detectNothingNew => 'No new players found; everything installed is already in the list';

	/// en: 'Detection failed — use Add player to point at one yourself'
	String get detectFailed => 'Detection failed — use Add player to point at one yourself';

	/// en: 'Advanced'
	String get advancedOptions => 'Advanced';

	/// en: 'Leave empty to use the file name'
	String get playerNameHint => 'Leave empty to use the file name';

	/// en: 'Choose the player's executable first'
	String get executablePathRequired => 'Choose the player\'s executable first';

	/// en: '${count} configured'
	String playerCount({required Object count}) => '${count} configured';

	/// en: 'No external player configured yet'
	String get noPlayerConfigured => 'No external player configured yet';

	/// en: 'Auto-detect'
	String get autoDetect => 'Auto-detect';

	/// en: 'Detecting…'
	String get detecting => 'Detecting…';

	/// en: 'Found ${count} player(s)'
	String detectFound({required Object count}) => 'Found ${count} player(s)';

	/// en: 'No new players found, add one manually'
	String get detectNothingFound => 'No new players found, add one manually';

	/// en: 'detected'
	String get autoDetectedTag => 'detected';

	/// en: 'Add player'
	String get addPlayer => 'Add player';

	/// en: 'Edit player'
	String get editPlayer => 'Edit player';

	/// en: 'Name'
	String get playerName => 'Name';

	/// en: 'Executable'
	String get executablePath => 'Executable';

	/// en: 'Browse'
	String get browse => 'Browse';

	/// en: 'Launch arguments'
	String get argumentTemplate => 'Launch arguments';

	/// en: 'Use {input} for the video path or URL. Leave empty to pass it as the only argument.'
	String get argumentTemplateHint => 'Use {input} for the video path or URL. Leave empty to pass it as the only argument.';

	/// en: 'Name and executable are both required'
	String get nameAndPathRequired => 'Name and executable are both required';

	/// en: 'Test launch'
	String get testLaunch => 'Test launch';

	/// en: 'Player launched'
	String get testLaunched => 'Player launched';

	/// en: 'Launch failed, check the executable path'
	String get testFailed => 'Launch failed, check the executable path';

	/// en: 'Executable not found'
	String get executableMissing => 'Executable not found';

	/// en: 'Open in ${name}'
	String openWithNamed({required Object name}) => 'Open in ${name}';

	/// en: 'Manage external players…'
	String get managePlayersEntry => 'Manage external players…';
}

// Path: watchLater
class TranslationsWatchLaterEn {
	TranslationsWatchLaterEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Watch Later'
	String get title => 'Watch Later';

	/// en: 'Watch later'
	String get addToWatchLater => 'Watch later';

	/// en: 'Remove from Watch Later'
	String get removeFromWatchLater => 'Remove from Watch Later';

	/// en: 'Added to Watch Later'
	String get addedToWatchLater => 'Added to Watch Later';

	/// en: 'Already in Watch Later'
	String get alreadyInWatchLater => 'Already in Watch Later';

	/// en: 'Removed from Watch Later'
	String get removedFromWatchLater => 'Removed from Watch Later';

	/// en: 'Removed ${count} items'
	String removedCount({required Object count}) => 'Removed ${count} items';

	/// en: 'View list'
	String get viewWatchLaterList => 'View list';

	/// en: 'Failed to add to Watch Later'
	String get addFailed => 'Failed to add to Watch Later';

	/// en: 'Unavailable'
	String get invalidItem => 'Unavailable';

	/// en: 'Clear watched'
	String get clearWatched => 'Clear watched';

	/// en: 'Cleared ${count} watched items'
	String watchedCleared({required Object count}) => 'Cleared ${count} watched items';

	/// en: 'Nothing watched to clear'
	String get noWatchedToClear => 'Nothing watched to clear';

	/// en: 'No videos in Watch Later yet'
	String get emptyVideo => 'No videos in Watch Later yet';

	/// en: 'No galleries in Watch Later yet'
	String get emptyGallery => 'No galleries in Watch Later yet';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Unwatched'
	String get filterUnwatched => 'Unwatched';

	/// en: 'Recently added'
	String get sortRecentlyAdded => 'Recently added';

	/// en: 'Earliest added'
	String get sortEarliestAdded => 'Earliest added';

	/// en: 'Watched'
	String get watched => 'Watched';

	/// en: 'Failed to load playlists'
	String get playlistLoadFailed => 'Failed to load playlists';

	/// en: 'No playlists yet'
	String get noPlaylists => 'No playlists yet';

	/// en: 'Undo'
	String get undo => 'Undo';

	/// en: 'Clear everything you have already watched in this tab? This cannot be undone.'
	String get clearWatchedConfirm => 'Clear everything you have already watched in this tab? This cannot be undone.';

	/// en: 'Nothing left to watch here'
	String get emptyUnwatchedVideo => 'Nothing left to watch here';

	/// en: 'Nothing left to view here'
	String get emptyUnwatchedGallery => 'Nothing left to view here';

	/// en: 'Failed to load, tap to retry'
	String get queueLoadFailed => 'Failed to load, tap to retry';
}

// Path: mediaMenu
class TranslationsMediaMenuEn {
	TranslationsMediaMenuEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Like'
	String get like => 'Like';

	/// en: 'Unlike'
	String get unlike => 'Unlike';

	/// en: 'View author'
	String get viewAuthor => 'View author';

	/// en: '${count} folders'
	String inFolders({required Object count}) => '${count} folders';

	/// en: '${count} playlists'
	String inPlaylists({required Object count}) => '${count} playlists';

	/// en: 'Downloaded'
	String get downloaded => 'Downloaded';
}

// Path: mediaPreview
class TranslationsMediaPreviewEn {
	TranslationsMediaPreviewEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Preview'
	String get preview => 'Preview';

	/// en: 'Open'
	String get openDetail => 'Open';

	/// en: 'More actions'
	String get moreActions => 'More actions';

	/// en: 'Previous image'
	String get previousImage => 'Previous image';

	/// en: 'Next image'
	String get nextImage => 'Next image';
}

// Path: playbackQueue
class TranslationsPlaybackQueueEn {
	TranslationsPlaybackQueueEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '${count} images'
	String galleryImageCount({required Object count}) => '${count} images';

	/// en: 'Up next'
	String get upNext => 'Up next';

	/// en: 'Source'
	String get sourceTab => 'Source';

	/// en: 'Nothing playable in this queue'
	String get emptyQueue => 'Nothing playable in this queue';

	/// en: 'No galleries in this queue'
	String get emptyGalleryQueue => 'No galleries in this queue';

	/// en: 'Now playing'
	String get nowPlaying => 'Now playing';

	/// en: 'My playlists'
	String get myPlaylists => 'My playlists';

	/// en: 'Author's playlists'
	String get authorPlaylists => 'Author\'s playlists';

	/// en: 'Up next'
	String get openQueue => 'Up next';

	/// en: 'Keep playing from the current queue'
	String get continueInQueue => 'Keep playing from the current queue';

	/// en: 'Plays the next item automatically; disables "repeat when finished"'
	String get continueInQueueSubtitle => 'Plays the next item automatically; disables "repeat when finished"';

	/// en: 'Disabled while "keep playing from the current queue" is on'
	String get repeatDisabledByQueue => 'Disabled while "keep playing from the current queue" is on';

	/// en: 'Play next'
	String get playNext => 'Play next';

	/// en: 'This is the last item in the queue'
	String get queueEnded => 'This is the last item in the queue';

	/// en: 'Tap to play the next item, long-press to open Up next'
	String get playNextHint => 'Tap to play the next item, long-press to open Up next';

	/// en: 'Author's videos'
	String get authorVideos => 'Author\'s videos';

	/// en: 'Author's galleries'
	String get authorGalleries => 'Author\'s galleries';

	/// en: 'Favorite folders'
	String get favoriteFolders => 'Favorite folders';

	/// en: 'On this device'
	String get localFiles => 'On this device';

	/// en: 'This file's folder'
	String get currentFolder => 'This file\'s folder';

	/// en: 'View this folder’s video queue'
	String get playThisFolder => 'View this folder’s video queue';

	/// en: 'View this folder’s gallery queue'
	String get browseThisFolder => 'View this folder’s gallery queue';

	/// en: 'Downloaded'
	String get downloads => 'Downloaded';

	/// en: 'Other user's playlists'
	String get otherPlaylists => 'Other user\'s playlists';

	/// en: 'Nothing here'
	String get nothingHere => 'Nothing here';
}

// Path: vrFormat
class TranslationsVrFormatEn {
	TranslationsVrFormatEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Play in the spatial player'
	String get playInSpace => 'Play in the spatial player';

	/// en: 'Handing off to space…'
	String get handingOff => 'Handing off to space…';

	/// en: 'Playback mode'
	String get title => 'Playback mode';

	/// en: 'Spatial playback'
	String get spatialSectionTitle => 'Spatial playback';

	/// en: 'On the headset a video is not drawn inside this panel — the spatial player puts it on a screen in the room.'
	String get spatialSectionDesc => 'On the headset a video is not drawn inside this panel — the spatial player puts it on a screen in the room.';

	/// en: 'Spatial control panel'
	String get spatialPanelEntry => 'Spatial control panel';

	/// en: 'Screen distance, size and curvature, the background environment, plus speed, repeat and auto-hide all live in the spatial control panel.'
	String get spatialPanelEntryDesc => 'Screen distance, size and curvature, the background environment, plus speed, repeat and auto-hide all live in the spatial control panel.';

	/// en: 'Headset controls guide'
	String get spatialGuideEntry => 'Headset controls guide';

	/// en: 'Controller buttons, grabbing the screen, stick seek and page turns'
	String get spatialGuideEntryDesc => 'Controller buttons, grabbing the screen, stick seek and page turns';

	/// en: 'Touch gestures, image enhancement and the audio/video parameters only apply to the 2D player; the spatial player runs on a different engine, so they are not listed here.'
	String get spatialFlatOmitted => 'Touch gestures, image enhancement and the audio/video parameters only apply to the 2D player; the spatial player runs on a different engine, so they are not listed here.';

	/// en: 'Spatial gallery'
	String get spatialGallerySectionTitle => 'Spatial gallery';

	/// en: 'Slideshow interval, single-clip repeat and screen curvature are all adjusted in the spatial control panel.'
	String get spatialGalleryPanelDesc => 'Slideshow interval, single-clip repeat and screen curvature are all adjusted in the spatial control panel.';

	/// en: 'Open gallery images in the spatial gallery'
	String get autoEnterGallery => 'Open gallery images in the spatial gallery';

	/// en: 'On Quest, tapping an image opens the whole gallery on the floating screen with a filmstrip, slideshow and controller paging instead of the viewer inside this panel.'
	String get autoEnterGalleryDesc => 'On Quest, tapping an image opens the whole gallery on the floating screen with a filmstrip, slideshow and controller paging instead of the viewer inside this panel.';

	/// en: 'Panel & background'
	String get panelSettings => 'Panel & background';

	/// en: 'How far this app panel sits, and how much of your room shows behind it'
	String get panelSettingsDesc => 'How far this app panel sits, and how much of your room shows behind it';

	/// en: 'Panel distance'
	String get panelDistance => 'Panel distance';

	/// en: '${meters} m'
	String panelDistanceValue({required Object meters}) => '${meters} m';

	/// en: 'Reset placement'
	String get panelResetPlacement => 'Reset placement';

	/// en: 'Reset to default'
	String get panelResetBackground => 'Reset to default';

	/// en: 'Background transparency'
	String get panelBackground => 'Background transparency';

	/// en: '0%: black surroundings · 100%: your real room, ambient-lit'
	String get panelBackgroundHint => '0%: black surroundings · 100%: your real room, ambient-lit';

	/// en: 'The panel is not in place right now — try again in a moment'
	String get panelUnavailable => 'The panel is not in place right now — try again in a moment';

	/// en: 'Choose the geometry this video should be played with. The site does not provide this information, so auto-detection only picks a starting point — your choice wins.'
	String get desc => 'Choose the geometry this video should be played with. The site does not provide this information, so auto-detection only picks a starting point — your choice wins.';

	/// en: 'Flat'
	String get sectionFlat => 'Flat';

	/// en: 'Flat 3D'
	String get sectionStereo => 'Flat 3D';

	/// en: 'VR panorama'
	String get sectionPanorama => 'VR panorama';

	/// en: 'Normal video'
	String get flat => 'Normal video';

	/// en: 'Play as-is, no remapping'
	String get flatDesc => 'Play as-is, no remapping';

	/// en: 'Side-by-side 3D'
	String get flatSideBySide => 'Side-by-side 3D';

	/// en: 'One eye per half, left and right; shows the left eye and restores its aspect ratio'
	String get flatSideBySideDesc => 'One eye per half, left and right; shows the left eye and restores its aspect ratio';

	/// en: 'Over-under 3D'
	String get flatTopBottom => 'Over-under 3D';

	/// en: 'One eye per half, top and bottom; shows the top half and restores its aspect ratio'
	String get flatTopBottomDesc => 'One eye per half, top and bottom; shows the top half and restores its aspect ratio';

	/// en: 'VR180 side-by-side'
	String get vr180SideBySide => 'VR180 side-by-side';

	/// en: 'Hemispherical panorama with both eyes — the most common VR source'
	String get vr180SideBySideDesc => 'Hemispherical panorama with both eyes — the most common VR source';

	/// en: 'VR180 mono'
	String get vr180Mono => 'VR180 mono';

	/// en: 'Hemispherical panorama, a single eye per frame'
	String get vr180MonoDesc => 'Hemispherical panorama, a single eye per frame';

	/// en: 'VR360 mono'
	String get vr360Mono => 'VR360 mono';

	/// en: 'Full surround panorama, a single eye per frame'
	String get vr360MonoDesc => 'Full surround panorama, a single eye per frame';

	/// en: 'VR360 over-under'
	String get vr360TopBottom => 'VR360 over-under';

	/// en: 'Full surround panorama with both eyes stacked'
	String get vr360TopBottomDesc => 'Full surround panorama with both eyes stacked';

	/// en: 'Reset view'
	String get resetView => 'Reset view';

	/// en: 'Return the look direction and field of view to the front'
	String get resetViewDesc => 'Return the look direction and field of view to the front';

	/// en: 'Back to auto-detect'
	String get resetToAuto => 'Back to auto-detect';

	/// en: 'Forget the manual choice for this video and let detection decide again'
	String get resetToAutoDesc => 'Forget the manual choice for this video and let detection decide again';

	/// en: 'Set manually'
	String get manualBadge => 'Set manually';

	/// en: 'Drag the picture to look around, pinch to change the field of view'
	String get panoramaHint => 'Drag the picture to look around, pinch to change the field of view';

	/// en: 'Motion control'
	String get gyroControl => 'Motion control';

	/// en: 'In VR panorama mode, turn your phone to look around; dragging still fine-tunes the view'
	String get gyroControlDesc => 'In VR panorama mode, turn your phone to look around; dragging still fine-tunes the view';

	/// en: 'Turn on motion control?'
	String get gyroPromptTitle => 'Turn on motion control?';

	/// en: 'Turn on motion sensing for a better VR experience? You can turn this off in Settings.'
	String get gyroPromptBody => 'Turn on motion sensing for a better VR experience? You can turn this off in Settings.';

	/// en: 'Turn on'
	String get gyroPromptEnable => 'Turn on';

	/// en: 'Not now'
	String get gyroPromptDecline => 'Not now';

	/// en: 'While looking around, dragging turns the view — use the progress bar to seek'
	String get panoramaGestureNotice => 'While looking around, dragging turns the view — use the progress bar to seek';

	/// en: 'This device cannot render live panorama; showing a single eye instead'
	String get shaderUnsupported => 'This device cannot render live panorama; showing a single eye instead';

	/// en: 'Play another way'
	String get handoffTooltip => 'Play another way';

	/// en: 'Suggested'
	String get suggestedBadge => 'Suggested';

	/// en: 'Looks like ${format} — tap to switch'
	String suggestedEntryDesc({required Object format}) => 'Looks like ${format} — tap to switch';

	/// en: 'This may be a VR video (${format})'
	String suggestionTitle({required Object format}) => 'This may be a VR video (${format})';

	/// en: 'This may be a VR video'
	String get suggestionTitleShort => 'This may be a VR video';

	/// en: 'Play as VR'
	String get suggestionAction => 'Play as VR';

	/// en: 'Dismiss'
	String get suggestionDismiss => 'Dismiss';
}

// Path: localMedia
class TranslationsLocalMediaEn {
	TranslationsLocalMediaEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	late final TranslationsLocalMediaBrowseEn browse = TranslationsLocalMediaBrowseEn.internal(_root);

	/// en: 'Folders'
	String get tabFolders => 'Folders';

	/// en: 'Favorites'
	String get tabFavoriteVideos => 'Favorites';

	/// en: 'All videos'
	String get tabAllVideos => 'All videos';

	/// en: 'All images'
	String get tabAllImages => 'All images';

	/// en: 'Downloaded videos'
	String get tabDownloadedVideos => 'Downloaded videos';

	/// en: 'Downloaded galleries'
	String get tabDownloadedGalleries => 'Downloaded galleries';

	/// en: 'On this device'
	String get title => 'On this device';

	/// en: 'Iwara online'
	String get sourceOnline => 'Iwara online';

	/// en: 'Manage sources'
	String get manageSources => 'Manage sources';

	/// en: 'Move to category'
	String get moveToCategory => 'Move to category';

	/// en: 'Manage categories'
	String get manageCategories => 'Manage categories';

	/// en: 'Folders with videos'
	String get suggestedFolders => 'Folders with videos';

	/// en: 'Recently added'
	String get sortRecentlyAdded => 'Recently added';

	/// en: 'Recently played'
	String get sortRecentlyPlayed => 'Recently played';

	/// en: 'Name'
	String get sortName => 'Name';

	/// en: 'Duration'
	String get sortDuration => 'Duration';

	/// en: 'Size'
	String get sortSize => 'Size';

	/// en: 'Folder'
	String get sortFolder => 'Folder';

	/// en: 'Recently modified'
	String get sortRecentlyModified => 'Recently modified';

	/// en: 'Count'
	String get sortCount => 'Count';

	/// en: '${count} images'
	String folderCardItemCount({required Object count}) => '${count} images';

	/// en: 'Downloaded'
	String get downloadsSource => 'Downloaded';

	/// en: 'Downloaded is managed automatically'
	String get builtInSourceHint => 'Downloaded is managed automatically';

	/// en: 'Filter by category'
	String get filterByCategory => 'Filter by category';

	/// en: 'Long-press to move to a category'
	String get longPressToCategorize => 'Long-press to move to a category';

	/// en: 'Uncategorized'
	String get uncategorized => 'Uncategorized';

	/// en: 'Could not set category'
	String get setCategoryFailed => 'Could not set category';

	/// en: 'Category updated'
	String get categoryUpdated => 'Category updated';

	/// en: 'Add folder'
	String get addFolder => 'Add folder';

	/// en: 'Scan device videos'
	String get addDeviceVideos => 'Scan device videos';

	/// en: 'Device videos'
	String get mediaStoreSourceName => 'Device videos';

	/// en: 'Waiting to scan'
	String get scanQueued => 'Waiting to scan';

	/// en: 'File info'
	String get itemInfo => 'File info';

	/// en: 'Show in folder'
	String get revealInFolder => 'Show in folder';

	/// en: 'Rescan all'
	String get rescanAll => 'Rescan all';

	/// en: 'Rescanning ${count} sources'
	String rescanAllStarted({required Object count}) => 'Rescanning ${count} sources';

	/// en: 'Search'
	String get searchLibrary => 'Search';

	/// en: 'Include subfolders'
	String get searchIncludeSubfolders => 'Include subfolders';

	/// en: 'This folder only'
	String get searchThisFolderOnly => 'This folder only';

	/// en: 'Found ${count}'
	String searchResultCount({required Object count}) => 'Found ${count}';

	/// en: 'Saved NAS'
	String get savedServers => 'Saved NAS';

	/// en: 'Connect a new NAS'
	String get newServer => 'Connect a new NAS';

	late final TranslationsLocalMediaItemInfoLabelsEn itemInfoLabels = TranslationsLocalMediaItemInfoLabelsEn.internal(_root);

	/// en: 'Add source'
	String get addSource => 'Add source';

	/// en: 'Folder · NAS'
	String get addSourceKinds => 'Folder · NAS';

	/// en: 'Open settings'
	String get openSettings => 'Open settings';

	/// en: 'This also clears the following, and re-adding won't bring it back: ${items}'
	String removeSourceLoses({required Object items}) => 'This also clears the following, and re-adding won\'t bring it back: ${items}';

	/// en: '${count} watch progress'
	String loseProgress({required Object count}) => '${count} watch progress';

	/// en: '${count} featured'
	String loseFavorites({required Object count}) => '${count} featured';

	/// en: '${count} pinned folders'
	String losePinned({required Object count}) => '${count} pinned folders';

	/// en: '${count} hidden folders'
	String loseHidden({required Object count}) => '${count} hidden folders';

	/// en: '${count} custom covers'
	String loseCovers({required Object count}) => '${count} custom covers';

	/// en: 'Rename'
	String get renameSource => 'Rename';

	/// en: 'Rename source'
	String get renameSourceTitle => 'Rename source';

	/// en: 'Name'
	String get renameSourceLabel => 'Name';

	/// en: 'Renamed'
	String get renamed => 'Renamed';

	/// en: 'NAS content only includes folders you have opened. Videos and images in folders you haven't opened won't show up here.'
	String get nasAggregateHint => 'NAS content only includes folders you have opened. Videos and images in folders you haven\'t opened won\'t show up here.';

	/// en: '"${name}" updated'
	String rescanDone({required Object name}) => '"${name}" updated';

	/// en: 'This source needs a newer version of the app'
	String get unknownSourceHint => 'This source needs a newer version of the app';

	late final TranslationsLocalMediaMissingEn missing = TranslationsLocalMediaMissingEn.internal(_root);
	late final TranslationsLocalMediaWebdavEn webdav = TranslationsLocalMediaWebdavEn.internal(_root);

	/// en: 'The device media index is only available on Android'
	String get mediaStoreUnavailable => 'The device media index is only available on Android';

	/// en: 'Video access was not granted'
	String get mediaStorePermissionDenied => 'Video access was not granted';

	/// en: 'Permission needed to read device videos'
	String get mediaStorePermissionNeeded => 'Permission needed to read device videos';

	/// en: 'Grant access'
	String get mediaStoreGrantAction => 'Grant access';

	/// en: 'Rescan'
	String get rescan => 'Rescan';

	/// en: 'Scanning… ${count} found'
	String scanning({required Object count}) => 'Scanning… ${count} found';

	/// en: 'Scan failed: ${reason}'
	String scanFailed({required Object reason}) => 'Scan failed: ${reason}';

	/// en: 'That folder is very large — only the first ${count} files were added.'
	String scanTruncated({required Object count}) => 'That folder is very large — only the first ${count} files were added.';

	/// en: 'Already covered by the folder "${name}"'
	String sourceOverlaps({required Object name}) => 'Already covered by the folder "${name}"';

	/// en: '"${name}" is inside "${source}", so it was added to pinned folders'
	String addedAsPinnedFolder({required Object name, required Object source}) => '"${name}" is inside "${source}", so it was added to pinned folders';

	/// en: '"${name}" is already in pinned folders'
	String alreadyPinnedFolder({required Object name}) => '"${name}" is already in pinned folders';

	/// en: '"${name}" has already been added'
	String sourceAlreadyAdded({required Object name}) => '"${name}" has already been added';

	/// en: 'It already contains the added folder "${name}"; adding its parent folder isn't supported yet'
	String sourceContainsExisting({required Object name}) => 'It already contains the added folder "${name}"; adding its parent folder isn\'t supported yet';

	/// en: 'Could not add that folder'
	String get addSourceFailed => 'Could not add that folder';

	/// en: 'That file is no longer on disk'
	String get fileMissing => 'That file is no longer on disk';

	/// en: 'File access not granted. Allow it before adding a folder.'
	String get permissionDenied => 'File access not granted. Allow it before adding a folder.';

	/// en: 'No videos in this folder'
	String get noVideosFound => 'No videos in this folder';

	/// en: 'Add a folder or connect a NAS to watch the videos you already have'
	String get emptyTitle => 'Add a folder or connect a NAS to watch the videos you already have';

	/// en: 'Files are read on this device only. Nothing is uploaded.'
	String get emptyPrivacyNote => 'Files are read on this device only. Nothing is uploaded.';

	/// en: 'Remove "${name}"?'
	String removeSourceTitle({required Object name}) => 'Remove "${name}"?';

	/// en: 'The files themselves are not touched. Only this library entry is removed.'
	String get removeSourceBody => 'The files themselves are not touched. Only this library entry is removed.';

	/// en: 'Remove'
	String get remove => 'Remove';

	/// en: 'Remove source'
	String get removeFolder => 'Remove source';

	/// en: 'Select a source to remove'
	String get removeFolderSelectTitle => 'Select a source to remove';

	/// en: 'Long-press to remove this folder'
	String get longPressToRemove => 'Long-press to remove this folder';

	/// en: 'Clear local watch history'
	String get clearProgress => 'Clear local watch history';

	/// en: '${count} entries'
	String clearProgressCount({required Object count}) => '${count} entries';

	/// en: 'No local watch history yet'
	String get clearProgressEmpty => 'No local watch history yet';

	/// en: 'Clear local watch history?'
	String get clearProgressTitle => 'Clear local watch history?';

	/// en: 'Only playback positions and watched marks are deleted. Your files and folders stay exactly as they are.'
	String get clearProgressBody => 'Only playback positions and watched marks are deleted. Your files and folders stay exactly as they are.';

	/// en: 'Cleared ${count} local watch history entries'
	String clearProgressDone({required Object count}) => 'Cleared ${count} local watch history entries';

	/// en: 'Clear'
	String get clearAction => 'Clear';

	/// en: 'iOS does not automatically detect new files. You will need to manually rescan after adding or deleting files.'
	String get iosManualRescanNotice => 'iOS does not automatically detect new files. You will need to manually rescan after adding or deleting files.';
}

// Path: historyPage
class TranslationsHistoryPageEn {
	TranslationsHistoryPageEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Remove from history'
	String get removeFromHistory => 'Remove from history';

	/// en: 'Removed from history'
	String get removed => 'Removed from history';

	/// en: 'Watched to ${time}'
	String watchedTo({required Object time}) => 'Watched to ${time}';

	/// en: 'Watched'
	String get finished => 'Watched';

	/// en: 'Clear "${tab}"'
	String clearTabTitle({required Object tab}) => 'Clear "${tab}"';

	/// en: 'All history in "${tab}" will be deleted, along with the watch progress of those videos. This cannot be undone.'
	String clearTabConfirm({required Object tab}) => 'All history in "${tab}" will be deleted, along with the watch progress of those videos. This cannot be undone.';

	/// en: 'Filtered by last viewed time'
	String get rangeByLastViewed => 'Filtered by last viewed time';
}

// Path: ai
class TranslationsAiEn {
	TranslationsAiEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'AI'
	String get title => 'AI';

	/// en: 'Providers'
	String get providers => 'Providers';

	/// en: 'Add one or more AI providers, then pick which one each feature uses.'
	String get providersHint => 'Add one or more AI providers, then pick which one each feature uses.';

	/// en: 'Add provider'
	String get addProvider => 'Add provider';

	/// en: 'No providers yet. Add one to enable AI translation, search and signature.'
	String get noProviders => 'No providers yet. Add one to enable AI translation, search and signature.';

	/// en: 'Pick a provider'
	String get pickPreset => 'Pick a provider';

	/// en: 'Name'
	String get providerNameLabel => 'Name';

	/// en: 'API key'
	String get apiKey => 'API key';

	/// en: 'Endpoint'
	String get baseUrl => 'Endpoint';

	/// en: 'Model'
	String get model => 'Model';

	/// en: 'Pick a model'
	String get modelPick => 'Pick a model';

	/// en: 'Could not load the model list — typing a model name works too.'
	String get modelEmpty => 'Could not load the model list — typing a model name works too.';

	/// en: 'Advanced'
	String get advanced => 'Advanced';

	/// en: 'Reasoning model'
	String get reasoning => 'Reasoning model';

	/// en: 'Stream output'
	String get streaming => 'Stream output';

	/// en: 'Structured output'
	String get structuredOutput => 'Structured output';

	/// en: 'Needed for AI search. Many relay endpoints ignore it — turn it off if search keeps failing.'
	String get structuredOutputHint => 'Needed for AI search. Many relay endpoints ignore it — turn it off if search keeps failing.';

	/// en: 'Temperature'
	String get temperature => 'Temperature';

	/// en: 'Max tokens'
	String get maxTokens => 'Max tokens';

	/// en: 'Auto (model limit)'
	String get maxTokensAuto => 'Auto (model limit)';

	/// en: 'Test'
	String get test => 'Test';

	/// en: 'Connection works'
	String get testOk => 'Connection works';

	/// en: 'Delete provider'
	String get deleteProvider => 'Delete provider';

	/// en: 'Used by'
	String get usedBy => 'Used by';

	/// en: 'Feature assignment'
	String get taskBindings => 'Feature assignment';

	/// en: 'Each feature can use a different provider.'
	String get taskBindingsHint => 'Each feature can use a different provider.';

	/// en: 'Translation'
	String get taskTranslate => 'Translation';

	/// en: 'AI search'
	String get taskSearch => 'AI search';

	/// en: 'Signature'
	String get taskSignature => 'Signature';

	/// en: 'Automatic'
	String get taskAuto => 'Automatic';

	/// en: 'Usage'
	String get usage => 'Usage';

	/// en: 'Calls'
	String get usageCalls => 'Calls';

	/// en: 'Tokens'
	String get usageTokens => 'Tokens';

	/// en: 'Failures'
	String get usageFailures => 'Failures';

	/// en: 'Clear stats'
	String get usageReset => 'Clear stats';

	/// en: 'No calls yet'
	String get usageEmpty => 'No calls yet';

	/// en: 'Open AI settings'
	String get openSettings => 'Open AI settings';

	/// en: 'Not configured'
	String get notConfigured => 'Not configured';

	/// en: 'AI search'
	String get searchTitle => 'AI search';

	/// en: 'Describe what you are looking for; AI fills in the search terms and filters.'
	String get searchHint => 'Describe what you are looking for; AI fills in the search terms and filters.';

	/// en: 'e.g. recent MMD with over 10k views'
	String get searchPlaceholder => 'e.g. recent MMD with over 10k views';

	/// en: 'Search with these'
	String get searchApply => 'Search with these';

	/// en: 'Could not turn that into search terms. Try describing it differently.'
	String get searchEmpty => 'Could not turn that into search terms. Try describing it differently.';

	/// en: 'Filters'
	String get searchFilters => 'Filters';

	/// en: 'Switch to ${segment}'
	String searchSwitchSegment({required Object segment}) => 'Switch to ${segment}';

	/// en: 'Thinking…'
	String get searchGenerating => 'Thinking…';

	/// en: 'Last attempt failed, retrying…'
	String get searchRetrying => 'Last attempt failed, retrying…';

	/// en: 'Reason: ${reason}'
	String searchRetryReason({required Object reason}) => 'Reason: ${reason}';

	/// en: 'Sent — waiting for a reply…'
	String get searchStageWaiting => 'Sent — waiting for a reply…';

	/// en: 'Thinking about what comes next…'
	String get searchStageThinkingNext => 'Thinking about what comes next…';

	/// en: 'Reasoning…'
	String get searchStageReasoning => 'Reasoning…';

	/// en: 'Test-searching…'
	String get searchStageTool => 'Test-searching…';

	/// en: 'Writing the answer · ${chars} chars'
	String searchStageDrafting({required Object chars}) => 'Writing the answer · ${chars} chars';

	/// en: 'Sorting out the result…'
	String get searchStageParsing => 'Sorting out the result…';

	/// en: 'Reasoning'
	String get searchThinking => 'Reasoning';

	/// en: 'This keyword is not quoted, so Iwara matches it loosely — under this sort the first page will be mostly unrelated. Put it in "quotes", or sort by relevance.'
	String get searchKeywordNeedsQuotes => 'This keyword is not quoted, so Iwara matches it loosely — under this sort the first page will be mostly unrelated. Put it in "quotes", or sort by relevance.';

	/// en: 'Trying ${query}'
	String searchToolProbing({required Object query}) => 'Trying ${query}';

	/// en: '~${count} results · ${titles}'
	String searchToolFound({required Object count, required Object titles}) => '~${count} results · ${titles}';

	/// en: 'Couldn't run it: ${reason}'
	String searchToolFailed({required Object reason}) => 'Couldn\'t run it: ${reason}';

	/// en: '${count} filters'
	String searchToolFilterCount({required Object count}) => '${count} filters';

	/// en: 'expanded ${tags}'
	String searchToolExpanded({required Object tags}) => 'expanded ${tags}';

	/// en: 'Looking up tags ${terms}'
	String searchToolLookupTags({required Object terms}) => 'Looking up tags ${terms}';

	/// en: 'not a tag'
	String get searchToolTagMissing => 'not a tag';

	/// en: 'Looking up author ${name}'
	String searchToolFindUser({required Object name}) => 'Looking up author ${name}';

	/// en: '${count} users · ${users}'
	String searchToolUsersFound({required Object count, required Object users}) => '${count} users · ${users}';

	/// en: 'Search plan'
	String get searchPlanTitle => 'Search plan';

	/// en: 'About ${count} results'
	String searchPlanEstimate({required Object count}) => 'About ${count} results';

	/// en: '${count} lookups'
	String searchToolCount({required Object count}) => '${count} lookups';

	/// en: 'Also searches these tags'
	String get searchWillExpandTags => 'Also searches these tags';

	/// en: 'Reasoning'
	String get searchTraceReasoning => 'Reasoning';

	/// en: 'Removed ${count} filter(s) this section does not have.'
	String searchFiltersDropped({required Object count}) => 'Removed ${count} filter(s) this section does not have.';

	/// en: 'Show'
	String get revealKey => 'Show';

	/// en: 'Hide'
	String get hideKey => 'Hide';

	/// en: 'Connection'
	String get connection => 'Connection';

	/// en: 'Enabled'
	String get providerEnabled => 'Enabled';

	/// en: 'Turn off to keep the settings but stop using this provider.'
	String get providerEnabledHint => 'Turn off to keep the settings but stop using this provider.';

	/// en: '${count} model(s)'
	String providerModelCount({required Object count}) => '${count} model(s)';

	/// en: 'No models'
	String get noModels => 'No models';

	/// en: 'No models yet. Pull the list from the server, or type a model name.'
	String get noModelsHint => 'No models yet. Pull the list from the server, or type a model name.';

	/// en: 'API key missing'
	String get missingApiKey => 'API key missing';

	/// en: 'This provider no longer exists.'
	String get providerGone => 'This provider no longer exists.';

	/// en: 'Delete this provider? Its models and feature assignments go with it.'
	String get deleteProviderConfirm => 'Delete this provider? Its models and feature assignments go with it.';

	/// en: 'Get an API key'
	String get getApiKey => 'Get an API key';

	/// en: 'Documentation'
	String get providerDocs => 'Documentation';

	/// en: 'Models'
	String get models => 'Models';

	/// en: 'Pull from server'
	String get fetchModels => 'Pull from server';

	/// en: 'Pick from what this endpoint actually serves, instead of guessing a name.'
	String get fetchModelsHint => 'Pick from what this endpoint actually serves, instead of guessing a name.';

	/// en: 'Add a model by name'
	String get addModel => 'Add a model by name';

	/// en: 'Remove model'
	String get deleteModel => 'Remove model';

	/// en: 'Not in the catalog — capabilities unknown'
	String get modelUnknown => 'Not in the catalog — capabilities unknown';

	/// en: 'Server default model'
	String get serverDefaultModel => 'Server default model';

	/// en: 'Reset to default'
	String get resetToDefault => 'Reset to default';

	/// en: 'Context ${tokens}'
	String contextWindow({required Object tokens}) => 'Context ${tokens}';

	/// en: 'Tools'
	String get capFunctionCall => 'Tools';

	/// en: 'Reasoning'
	String get capReasoning => 'Reasoning';

	/// en: 'JSON output'
	String get capStructuredOutput => 'JSON output';

	/// en: 'Vision'
	String get capVision => 'Vision';

	/// en: 'Files'
	String get capFileInput => 'Files';

	/// en: 'On'
	String get triOn => 'On';

	/// en: 'Off'
	String get triOff => 'Off';

	/// en: 'Auto (on)'
	String get triAutoOn => 'Auto (on)';

	/// en: 'Auto (off)'
	String get triAutoOff => 'Auto (off)';

	/// en: 'Auto (unknown)'
	String get triAutoUnknown => 'Auto (unknown)';

	/// en: 'Requests go to ${url}'
	String endpointPreview({required Object url}) => 'Requests go to ${url}';

	/// en: 'The trailing slash produces a doubled // in the path.'
	String get endpointTrailingSlash => 'The trailing slash produces a doubled // in the path.';

	/// en: 'No version segment — most OpenAI-compatible endpoints need /v1.'
	String get endpointMissingVersion => 'No version segment — most OpenAI-compatible endpoints need /v1.';

	/// en: 'Everything here is optional. Leave a field alone and it follows the model's own capabilities and the built-in catalog.'
	String get modelOverrideHint => 'Everything here is optional. Leave a field alone and it follows the model\'s own capabilities and the built-in catalog.';

	/// en: 'Following the catalog: ${value}'
	String followCatalog({required Object value}) => 'Following the catalog: ${value}';

	/// en: 'Overridden by you'
	String get userOverride => 'Overridden by you';

	/// en: 'Send temperature'
	String get sendTemperature => 'Send temperature';

	/// en: 'Some endpoints reject a request that carries this parameter.'
	String get sendTemperatureHint => 'Some endpoints reject a request that carries this parameter.';

	/// en: 'Catalog says ${tokens}'
	String maxTokensFromCatalog({required Object tokens}) => 'Catalog says ${tokens}';

	/// en: 'Context length'
	String get contextWindowLabel => 'Context length';

	/// en: 'Not in the catalog; check the model's docs'
	String get contextWindowUnknown => 'Not in the catalog; check the model\'s docs';

	/// en: 'Leave empty to follow the catalog. Enter 0 to omit the parameter entirely and let the server use the model's own limit.'
	String get maxTokensHint => 'Leave empty to follow the catalog. Enter 0 to omit the parameter entirely and let the server use the model\'s own limit.';

	/// en: 'Provider catalog ${version}'
	String catalogVersion({required Object version}) => 'Provider catalog ${version}';

	/// en: 'Provider catalog unavailable.'
	String get catalogMissing => 'Provider catalog unavailable.';

	/// en: 'Search models'
	String get searchModel => 'Search models';

	/// en: 'Search providers'
	String get searchProvider => 'Search providers';

	/// en: 'Custom (OpenAI-compatible endpoint)'
	String get customProvider => 'Custom (OpenAI-compatible endpoint)';

	/// en: 'For a relay or self-hosted gateway not in the list.'
	String get customProviderHint => 'For a relay or self-hosted gateway not in the list.';

	/// en: 'Next'
	String get wizardNext => 'Next';

	/// en: 'API key'
	String get wizardApiKeyTitle => 'API key';

	/// en: 'Pick models'
	String get wizardModelsTitle => 'Pick models';

	/// en: 'Verify'
	String get wizardVerifyTitle => 'Verify';

	/// en: 'These come from the endpoint itself. Pick the ones you want to use.'
	String get wizardModelsHint => 'These come from the endpoint itself. Pick the ones you want to use.';

	/// en: 'Could not pull the list; these are common models for this provider.'
	String get wizardModelsFallbackHint => 'Could not pull the list; these are common models for this provider.';

	/// en: 'No list available. Skip this step and add a model by name later — an empty model name also works, the server picks its default.'
	String get wizardNoModels => 'No list available. Skip this step and add a model by name later — an empty model name also works, the server picks its default.';

	/// en: 'One real round-trip. A model can be listed and still fail, and only an actual request shows whether this endpoint honours JSON schema.'
	String get wizardVerifyHint => 'One real round-trip. A model can be listed and still fail, and only an actual request shows whether this endpoint honours JSON schema.';

	/// en: 'Send a test message'
	String get wizardCheckChat => 'Send a test message';

	/// en: 'Check JSON output support'
	String get wizardCheckSchema => 'Check JSON output support';

	/// en: 'This endpoint ignores JSON schema. AI search still works through the prompt-contract path, just a little slower.'
	String get wizardCheckSchemaWarn => 'This endpoint ignores JSON schema. AI search still works through the prompt-contract path, just a little slower.';

	/// en: 'Unsaved changes'
	String get unsavedBadge => 'Unsaved changes';

	/// en: 'Unsaved changes'
	String get unsavedTitle => 'Unsaved changes';

	/// en: 'This page has changes you haven't saved yet. Leaving now discards them.'
	String get unsavedBody => 'This page has changes you haven\'t saved yet. Leaving now discards them.';

	/// en: 'Save and leave'
	String get saveAndLeave => 'Save and leave';

	/// en: 'Discard'
	String get discardChanges => 'Discard';

	/// en: 'Saved'
	String get savedToast => 'Saved';
}

// Path: followSearch
class TranslationsFollowSearchEn {
	TranslationsFollowSearchEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Loaded'
	String get scopeLoaded => 'Loaded';

	/// en: 'Whole list'
	String get scopeAll => 'Whole list';

	/// en: 'Search name or @username'
	String get hint => 'Search name or @username';

	/// en: 'Loaded data'
	String get loaded => 'Loaded data';

	/// en: 'Full list'
	String get all => 'Full list';

	/// en: 'Loaded ${count} / ${total}'
	String loadedCount({required Object count, required Object total}) => 'Loaded ${count} / ${total}';

	/// en: 'No matches in loaded data. Try full-list search.'
	String get noLoadedMatches => 'No matches in loaded data. Try full-list search.';

	/// en: 'No matches in the full list.'
	String get noAllMatches => 'No matches in the full list.';

	/// en: 'No matching special follows.'
	String get noLocalMatches => 'No matching special follows.';

	/// en: 'Checking the largest supported page size…'
	String get probing => 'Checking the largest supported page size…';

	/// en: 'Full list ready: ${count} users · ${size} per page · ${rounds} requests'
	String complete({required Object count, required Object size, required Object rounds}) => 'Full list ready: ${count} users · ${size} per page · ${rounds} requests';

	/// en: 'Full list is incomplete. Loaded results remain searchable.'
	String get incomplete => 'Full list is incomplete. Loaded results remain searchable.';

	/// en: '${current} / ${total} users · ${size} per page · ${done} / ~${rounds} requests · about ${time} left'
	String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} users · ${size} per page · ${done} / ~${rounds} requests · about ${time} left';

	/// en: 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.'
	String get longWait => 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.';

	/// en: 'Could not finish loading. You can search loaded results or retry.'
	String get failed => 'Could not finish loading. You can search loaded results or retry.';

	/// en: 'Loading cancelled. Loaded results are kept.'
	String get cancelled => 'Loading cancelled. Loaded results are kept.';

	/// en: '${value} sec'
	String seconds({required Object value}) => '${value} sec';

	/// en: '${value} min'
	String minutes({required Object value}) => '${value} min';

	/// en: 'Continue loading'
	String get continueSearch => 'Continue loading';
}

// Path: pagedSearch
class TranslationsPagedSearchEn {
	TranslationsPagedSearchEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Search title or author'
	String get mediaHint => 'Search title or author';

	/// en: 'Search this author's works'
	String get authorWorksHint => 'Search this author\'s works';

	/// en: 'Search by name'
	String get nameHint => 'Search by name';

	/// en: 'No matching results.'
	String get noMatches => 'No matching results.';

	/// en: 'Loaded'
	String get scopeLoaded => 'Loaded';

	/// en: 'Whole list'
	String get scopeAll => 'Whole list';

	/// en: 'Full list'
	String get all => 'Full list';

	/// en: 'Loaded ${count} / ${total}'
	String loadedCount({required Object count, required Object total}) => 'Loaded ${count} / ${total}';

	/// en: 'No matches in loaded data. Try full-list search.'
	String get noLoadedMatches => 'No matches in loaded data. Try full-list search.';

	/// en: 'No matches in the full list.'
	String get noAllMatches => 'No matches in the full list.';

	/// en: 'Checking the largest supported page size…'
	String get probing => 'Checking the largest supported page size…';

	/// en: 'Full list ready: ${count} items · ${size} per page · ${rounds} requests'
	String complete({required Object count, required Object size, required Object rounds}) => 'Full list ready: ${count} items · ${size} per page · ${rounds} requests';

	/// en: 'Full list is incomplete. Loaded results remain searchable.'
	String get incomplete => 'Full list is incomplete. Loaded results remain searchable.';

	/// en: '${current} / ${total} items · ${size} per page · ${done} / ~${rounds} requests · about ${time} left'
	String progress({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} items · ${size} per page · ${done} / ~${rounds} requests · about ${time} left';

	/// en: 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.'
	String get longWait => 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.';

	/// en: 'Could not finish loading. You can search loaded results or retry.'
	String get failed => 'Could not finish loading. You can search loaded results or retry.';

	/// en: 'Loading cancelled. Loaded results are kept.'
	String get cancelled => 'Loading cancelled. Loaded results are kept.';

	/// en: '${value} sec'
	String seconds({required Object value}) => '${value} sec';

	/// en: '${value} min'
	String minutes({required Object value}) => '${value} min';

	/// en: 'Continue loading'
	String get continueSearch => 'Continue loading';
}

// Path: poll
class TranslationsPollEn {
	TranslationsPollEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Poll'
	String get title => 'Poll';

	/// en: 'Choose an option, then tap Vote'
	String get chooseThenVote => 'Choose an option, then tap Vote';

	/// en: 'Vote'
	String get vote => 'Vote';

	/// en: 'Votes can't be changed once cast'
	String get voteIrreversible => 'Votes can\'t be changed once cast';

	/// en: 'You voted'
	String get youVoted => 'You voted';

	/// en: 'Total votes: ${count}'
	String totalVotes({required Object count}) => 'Total votes: ${count}';

	/// en: 'Log in to vote'
	String get loginToVote => 'Log in to vote';

	/// en: 'This poll has been deleted'
	String get notFound => 'This poll has been deleted';

	/// en: 'Couldn't load this poll'
	String get loadFailed => 'Couldn\'t load this poll';

	/// en: 'You've already voted in this poll'
	String get alreadyVoted => 'You\'ve already voted in this poll';

	/// en: 'Couldn't submit your vote'
	String get voteFailed => 'Couldn\'t submit your vote';

	/// en: 'Copy poll link'
	String get copyLink => 'Copy poll link';

	/// en: 'Couldn't translate this poll'
	String get translateFailed => 'Couldn\'t translate this poll';
}

// Path: frameInterp
class TranslationsFrameInterpEn {
	TranslationsFrameInterpEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Frame interpolation'
	String get title => 'Frame interpolation';

	/// en: 'Interpolate to 2× frame rate'
	String get action => 'Interpolate to 2× frame rate';

	/// en: 'Play interpolated version'
	String get playInterpolated => 'Play interpolated version';

	/// en: 'Play original'
	String get playOriginal => 'Play original';

	/// en: 'Also delete the interpolated version'
	String get deleteInterpolated => 'Also delete the interpolated version';

	/// en: 'Deletes the interpolated video file and its task record'
	String get deleteInterpolatedDesc => 'Deletes the interpolated video file and its task record';

	/// en: 'Delete interpolated version'
	String get deleteInterpolatedOnly => 'Delete interpolated version';

	/// en: 'Delete interpolated version?'
	String get deleteInterpolatedOnlyTitle => 'Delete interpolated version?';

	/// en: 'Only the interpolated video file and its task record are deleted. The original video is kept, and you can interpolate it again later.'
	String get deleteInterpolatedOnlyBody => 'Only the interpolated video file and its task record are deleted. The original video is kept, and you can interpolate it again later.';

	/// en: 'Interpolated version deleted'
	String get interpolatedDeleted => 'Interpolated version deleted';

	/// en: 'Couldn't delete the interpolated version. The file may be in use or access was denied'
	String get deleteInterpolatedFailed => 'Couldn\'t delete the interpolated version. The file may be in use or access was denied';

	/// en: 'View interpolation tasks'
	String get viewTasks => 'View interpolation tasks';

	/// en: '2× FPS'
	String get badge => '2× FPS';

	/// en: '${fps} FPS'
	String fpsBadge({required Object fps}) => '${fps} FPS';

	/// en: '${width}×${height} · ${from} → ${to} fps'
	String specLine({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} fps';

	/// en: '${percent}% · ${speed} fps'
	String runningDetail({required Object percent, required Object speed}) => '${percent}% · ${speed} fps';

	/// en: 'Preparing…'
	String get preparing => 'Preparing…';

	/// en: 'The interpolated file no longer exists'
	String get outputMissing => 'The interpolated file no longer exists';

	/// en: 'No interpolation tasks yet'
	String get empty => 'No interpolation tasks yet';

	/// en: 'Pick “Interpolate to 2× frame rate” on a video in Local files or Downloads.'
	String get emptyHint => 'Pick “Interpolate to 2× frame rate” on a video in Local files or Downloads.';

	/// en: 'Clear finished records'
	String get clearFinished => 'Clear finished records';

	late final TranslationsFrameInterpStatusEn status = TranslationsFrameInterpStatusEn.internal(_root);
	late final TranslationsFrameInterpActionsEn actions = TranslationsFrameInterpActionsEn.internal(_root);
	late final TranslationsFrameInterpConfirmEn confirm = TranslationsFrameInterpConfirmEn.internal(_root);
	late final TranslationsFrameInterpToastEn toast = TranslationsFrameInterpToastEn.internal(_root);
	late final TranslationsFrameInterpRejectEn reject = TranslationsFrameInterpRejectEn.internal(_root);
	late final TranslationsFrameInterpErrorEn error = TranslationsFrameInterpErrorEn.internal(_root);
	late final TranslationsFrameInterpNotificationEn notification = TranslationsFrameInterpNotificationEn.internal(_root);
	late final TranslationsFrameInterpComponentEn component = TranslationsFrameInterpComponentEn.internal(_root);
	late final TranslationsFrameInterpRemoteEn remote = TranslationsFrameInterpRemoteEn.internal(_root);
}

// Path: tagsPromo
class TranslationsTagsPromoEn {
	TranslationsTagsPromoEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Too few tags? Tag management a hassle? Suggest our web plugin to the creator'
	String get line => 'Too few tags? Tag management a hassle? Suggest our web plugin to the creator';

	/// en: 'Easier tagging for creators'
	String get title => 'Easier tagging for creators';

	/// en: 'Iwara website enhancements for creators · desktop browser'
	String get tagline => 'Iwara website enhancements for creators · desktop browser';

	/// en: 'Recommend it to the creator — picking and tidying tags gets much easier.'
	String get intro => 'Recommend it to the creator — picking and tidying tags gets much easier.';

	/// en: 'Multilingual tag picker'
	String get fTags => 'Multilingual tag picker';

	/// en: 'Step-by-step publishing'
	String get fPublish => 'Step-by-step publishing';

	/// en: 'Drafts & templates'
	String get fDrafts => 'Drafts & templates';

	/// en: 'Works management wall'
	String get fWall => 'Works management wall';

	/// en: 'View the plugin'
	String get open => 'View the plugin';
}

// Path: userRole
class TranslationsUserRoleEn {
	TranslationsUserRoleEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'User'
	String get user => 'User';

	/// en: 'Current'
	String get current => 'Current';

	/// en: 'Can comment, post and reply in the forum, and upload works'
	String get limitedCan => 'Can comment, post and reply in the forum, and upload works';

	/// en: 'What you post waits for moderator review: minutes to days'
	String get limitedReview => 'What you post waits for moderator review: minutes to days';

	/// en: 'Promotion comes from comments and forum replies: once enough are approved you become a User automatically. Uploading videos or images isn't how you get there'
	String get limitedPromote => 'Promotion comes from comments and forum replies: once enough are approved you become a User automatically. Uploading videos or images isn\'t how you get there';

	/// en: 'Previously banned accounts land here and aren't promoted automatically'
	String get limitedBanned => 'Previously banned accounts land here and aren\'t promoted automatically';

	/// en: 'Only the most basic site features'
	String get restrictedBasic => 'Only the most basic site features';

	/// en: 'No interaction with other users at all'
	String get restrictedNoInteract => 'No interaction with other users at all';

	/// en: 'For banned accounts or special cases'
	String get restrictedWho => 'For banned accounts or special cases';

	/// en: 'Admin'
	String get admin => 'Admin';

	/// en: 'Can use every feature of the site.'
	String get adminDesc => 'Can use every feature of the site.';

	/// en: 'Officer'
	String get officer => 'Officer';

	/// en: 'Manages site pages, rules and other admin functions, with the strongest moderation powers.'
	String get officerDesc => 'Manages site pages, rules and other admin functions, with the strongest moderation powers.';

	/// en: 'Moderator'
	String get moderator => 'Moderator';

	/// en: 'Handles basic moderation: banning users and editing or removing what they post.'
	String get moderatorDesc => 'Handles basic moderation: banning users and editing or removing what they post.';

	/// en: 'Community Assistant'
	String get janitor => 'Community Assistant';

	/// en: 'Can see pages others can't (such as private videos and the admin panel) and give warnings. Also gets everything a Premium account has.'
	String get janitorDesc => 'Can see pages others can\'t (such as private videos and the admin panel) and give warnings. Also gets everything a Premium account has.';

	/// en: 'Limited'
	String get limited => 'Limited';

	/// en: 'Restricted'
	String get restricted => 'Restricted';
}

// Path: donate
class TranslationsDonateEn {
	TranslationsDonateEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tip'
	String get button => 'Tip';

	/// en: 'Support ${name}'
	String title({required Object name}) => 'Support ${name}';

	/// en: 'Tips on Iwara are paid in Wura, the site's own currency, and are sent on the website.'
	String get lead => 'Tips on Iwara are paid in Wura, the site\'s own currency, and are sent on the website.';

	/// en: 'Get Wura'
	String get step1Title => 'Get Wura';

	/// en: 'Buy a Wura voucher from the Iwara shop. The code is sent to your email.'
	String get step1 => 'Buy a Wura voucher from the Iwara shop. The code is sent to your email.';

	/// en: 'Redeem it'
	String get step2Title => 'Redeem it';

	/// en: 'Redeem the code on the website and the balance shows up in your wallet.'
	String get step2 => 'Redeem the code on the website and the balance shows up in your wallet.';

	/// en: 'Tip on their profile'
	String get step3Title => 'Tip on their profile';

	/// en: 'Open ${name}'s profile, tap Donate, and enter an amount and a message.'
	String step3({required Object name}) => 'Open ${name}\'s profile, tap Donate, and enter an amount and a message.';

	/// en: 'What is Wura?'
	String get whatIsWura => 'What is Wura?';

	/// en: 'Couldn't load the explanation. You can read it on the website.'
	String get loadFailed => 'Couldn\'t load the explanation. You can read it on the website.';

	/// en: 'Tip on the website'
	String get openWeb => 'Tip on the website';

	/// en: 'Why do only some creators have this button? Tips can only go to creators who joined Iwara's ${program}, so the button only appears on their videos, galleries and profiles.'
	String whyOnlySome({required Object program}) => 'Why do only some creators have this button? Tips can only go to creators who joined Iwara\'s ${program}, so the button only appears on their videos, galleries and profiles.';

	/// en: 'Creator Program'
	String get programName => 'Creator Program';
}

// Path: tagPicker
class TranslationsTagPickerEn {
	TranslationsTagPickerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tags'
	String get title => 'Tags';

	/// en: 'Search tags'
	String get searchHint => 'Search tags';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en: 'Tr'
	String get translatedShort => 'Tr';

	/// en: 'ID'
	String get originalShort => 'ID';

	/// en: 'Show translated names'
	String get showTranslated => 'Show translated names';

	/// en: 'Show original names'
	String get showOriginal => 'Show original names';

	/// en: 'Browse all tags'
	String get browseAll => 'Browse all tags';

	/// en: 'Browse by group'
	String get browseByGroup => 'Browse by group';

	/// en: 'Back'
	String get back => 'Back';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'For you'
	String get recommended => 'For you';

	/// en: 'All groups'
	String get allGroups => 'All groups';

	/// en: 'Search'
	String get searchTitle => 'Search';

	/// en: 'No matching tags'
	String get noMatch => 'No matching tags';

	/// en: 'Not in dictionary'
	String get unknownTag => 'Not in dictionary';

	/// en: 'Exclude'
	String get exclude => 'Exclude';

	/// en: 'Switch to include'
	String get toInclude => 'Switch to include';

	/// en: 'Switch to exclude'
	String get toExclude => 'Switch to exclude';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Deselect'
	String get deselect => 'Deselect';

	/// en: 'Remove ${name}'
	String removeTag({required Object name}) => 'Remove ${name}';

	/// en: 'All'
	String get modeAll => 'All';

	/// en: 'Any'
	String get modeAny => 'Any';

	/// en: 'How multiple tags match'
	String get modeLabel => 'How multiple tags match';

	/// en: 'Clear'
	String get clear => 'Clear';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Apply'
	String get apply => 'Apply';

	/// en: 'Done'
	String get done => 'Done';

	/// en: '${n} selected'
	String selectedCount({required Object n}) => '${n} selected';

	/// en: '${used} of ${limit} used'
	String limitUsed({required Object used, required Object limit}) => '${used} of ${limit} used';

	/// en: 'Up to ${limit}'
	String limitReached({required Object limit}) => 'Up to ${limit}';

	/// en: 'Already on the list'
	String get alreadyListed => 'Already on the list';

	/// en: 'same as ${name}'
	String sameAs({required Object name}) => 'same as ${name}';

	/// en: 'Other'
	String get otherBlock => 'Other';

	/// en: '${n} tags under ${name}'
	String drillInto({required Object n, required Object name}) => '${n} tags under ${name}';

	/// en: 'On this page'
	String get toc => 'On this page';

	/// en: 'Pick a category'
	String get needCategory => 'Pick a category';

	late final TranslationsTagPickerHomeEn home = TranslationsTagPickerHomeEn.internal(_root);
	late final TranslationsTagPickerWorkEn work = TranslationsTagPickerWorkEn.internal(_root);
	late final TranslationsTagPickerDisplayEn display = TranslationsTagPickerDisplayEn.internal(_root);
	late final TranslationsTagPickerManageEn manage = TranslationsTagPickerManageEn.internal(_root);
	Map<String, String> get groups => {
		'work': 'Works',
		'character': 'Characters',
		'music': 'Music',
		'genre': 'Genres',
		'appearance': 'Appearance',
		'outfit': 'Outfits',
		'adult': 'Adult',
		'creator': 'Creators',
		'format': 'Format',
		'category': 'Categories',
		'other': 'Other',
	};
	Map<String, String> get subs => {
		'work_game': 'Games',
		'work_anime_manga': 'Anime · Manga',
		'work_vtuber': 'VTubers',
		'work_vocal_synth': 'Virtual singers',
		'work_film_tv': 'Film · TV',
		'work_other': 'Other',
		'character_game': 'Games',
		'character_anime_manga': 'Anime · Manga',
		'character_vtuber': 'VTubers',
		'character_vocal_synth': 'Virtual singers',
		'character_film_tv': 'Film · TV',
		'character_original': 'Original',
		'character_other': 'Other',
		'music_song': 'Songs',
		'music_artist': 'Artists · Groups',
		'appearance_hair_eyes': 'Hair · Eyes',
		'appearance_body': 'Body',
		'appearance_species': 'Species · Kemonomimi',
		'appearance_other': 'Other',
		'outfit_swimwear': 'Swimwear',
		'outfit_underwear': 'Underwear',
		'outfit_uniform': 'Uniforms',
		'outfit_traditional': 'Traditional',
		'outfit_costume': 'Costumes',
		'outfit_accessory': 'Accessories',
		'outfit_exposure': 'State of dress',
		'outfit_other': 'Other',
		'act_sex': 'Sex',
		'act_oral': 'Oral',
		'act_anal': 'Anal',
		'act_masturbation': 'Masturbation',
		'act_toy': 'Toys',
		'act_group': 'Group',
		'act_position': 'Positions',
		'act_other': 'Other acts',
		'fetish_relationship': 'Relationships',
		'fetish_domination': 'Domination',
		'fetish_body': 'Body',
		'fetish_fluid': 'Fluids',
		'fetish_monster': 'Monsters',
		'fetish_other': 'Other fetishes',
		'genre_dance': 'Dance',
		'genre_story': 'Story',
		'genre_music_video': 'MV · Covers',
		'genre_animation': 'Art style · Animation',
		'genre_parody': 'Parody',
		'genre_setting': 'Settings · Holidays',
		'genre_other': 'Other',
		'format_quality': 'Quality',
		'format_orientation': 'Aspect',
		'format_camera': 'Camera · View',
		'format_vr': 'VR',
		'format_tool': 'Tools',
		'format_other': 'Other',
	};
}

// Path: common.pagination
class TranslationsCommonPaginationEn {
	TranslationsCommonPaginationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Total ${num} items'
	String totalItems({required Object num}) => 'Total ${num} items';

	/// en: 'Jump to page'
	String get jumpToPage => 'Jump to page';

	/// en: 'Please enter page number (1-${max})'
	String pleaseEnterPageNumber({required Object max}) => 'Please enter page number (1-${max})';

	/// en: 'Page number'
	String get pageNumber => 'Page number';

	/// en: 'Jump'
	String get jump => 'Jump';

	/// en: 'Please enter a valid page number (1-${max})'
	String invalidPageNumber({required Object max}) => 'Please enter a valid page number (1-${max})';

	/// en: 'Please enter a valid page number'
	String get invalidInput => 'Please enter a valid page number';

	/// en: 'Waterfall'
	String get waterfall => 'Waterfall';

	/// en: 'Pagination'
	String get pagination => 'Pagination';
}

// Path: errors.network
class TranslationsErrorsNetworkEn {
	TranslationsErrorsNetworkEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Network error - '
	String get basicPrefix => 'Network error - ';

	/// en: 'Failed to connect to server'
	String get failedToConnectToServer => 'Failed to connect to server';

	/// en: 'Server not available'
	String get serverNotAvailable => 'Server not available';

	/// en: 'Request timeout'
	String get requestTimeout => 'Request timeout';

	/// en: 'Unexpected error'
	String get unexpectedError => 'Unexpected error';

	/// en: 'Invalid response'
	String get invalidResponse => 'Invalid response';

	/// en: 'Invalid request'
	String get invalidRequest => 'Invalid request';

	/// en: 'Invalid URL'
	String get invalidUrl => 'Invalid URL';

	/// en: 'Invalid method'
	String get invalidMethod => 'Invalid method';

	/// en: 'Invalid header'
	String get invalidHeader => 'Invalid header';

	/// en: 'Invalid body'
	String get invalidBody => 'Invalid body';

	/// en: 'Invalid status code'
	String get invalidStatusCode => 'Invalid status code';

	/// en: 'Server error'
	String get serverError => 'Server error';

	/// en: 'Request canceled'
	String get requestCanceled => 'Request canceled';

	/// en: 'Invalid port'
	String get invalidPort => 'Invalid port';

	/// en: 'Proxy port error'
	String get proxyPortError => 'Proxy port error';

	/// en: 'Connection refused'
	String get connectionRefused => 'Connection refused';

	/// en: 'Network unreachable'
	String get networkUnreachable => 'Network unreachable';

	/// en: 'No route to host'
	String get noRouteToHost => 'No route to host';

	/// en: 'Connection failed'
	String get connectionFailed => 'Connection failed';

	/// en: 'SSL connection failed, please check your network settings'
	String get sslConnectionFailed => 'SSL connection failed, please check your network settings';
}

// Path: settings.proxyEditor
class TranslationsSettingsProxyEditorEn {
	TranslationsSettingsProxyEditorEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Enter the server address and port from your HTTP proxy app or server.'
	String get description => 'Enter the server address and port from your HTTP proxy app or server.';

	/// en: 'Server address'
	String get hostLabel => 'Server address';

	/// en: 'Port'
	String get portLabel => 'Port';

	/// en: 'Use an IP address or domain name and the HTTP or mixed port from your proxy app. Pasted URLs are split automatically. Subscription links are not supported.'
	String get fieldsHelp => 'Use an IP address or domain name and the HTTP or mixed port from your proxy app. Pasted URLs are split automatically. Subscription links are not supported.';

	/// en: 'Enter a server address.'
	String get hostRequired => 'Enter a server address.';

	/// en: 'Enter an IP address or domain name, such as 127.0.0.1 or proxy.example.com.'
	String get invalidHost => 'Enter an IP address or domain name, such as 127.0.0.1 or proxy.example.com.';

	/// en: 'Enter a port.'
	String get portRequired => 'Enter a port.';

	/// en: 'Enter a port from 1 to 65535.'
	String get invalidPort => 'Enter a port from 1 to 65535.';

	/// en: 'Use ${address}'
	String useSystemProxy({required Object address}) => 'Use ${address}';

	/// en: 'Saved'
	String get saved => 'Saved';

	/// en: 'Test connection'
	String get testConnection => 'Test connection';

	/// en: 'Testing…'
	String get testing => 'Testing…';

	/// en: 'This proxy can reach Google. Testing does not enable the proxy.'
	String get testSuccess => 'This proxy can reach Google. Testing does not enable the proxy.';

	/// en: 'Could not reach Google through this proxy. Check that your proxy app is running and the address and HTTP port are correct.'
	String get testFailure => 'Could not reach Google through this proxy. Check that your proxy app is running and the address and HTTP port are correct.';

	/// en: 'Use the saved proxy after restarting.'
	String get enabled => 'Use the saved proxy after restarting.';

	/// en: 'Use the current network connection.'
	String get disabled => 'Use the current network connection.';
}

// Path: settings.keybinding
class TranslationsSettingsKeybindingEn {
	TranslationsSettingsKeybindingEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Keyboard Shortcuts'
	String get title => 'Keyboard Shortcuts';

	/// en: 'Keyboard Shortcuts'
	String get entryLabel => 'Keyboard Shortcuts';

	/// en: 'Customize the app's keyboard shortcuts (mainly for desktop)'
	String get entryDesc => 'Customize the app\'s keyboard shortcuts (mainly for desktop)';

	/// en: 'Shortcuts apply mainly to desktop keyboards; mobile usually uses gestures.'
	String get desktopHint => 'Shortcuts apply mainly to desktop keyboards; mobile usually uses gestures.';

	/// en: 'Reset All to Default'
	String get resetAll => 'Reset All to Default';

	/// en: 'Reset all app shortcuts to their defaults?'
	String get resetAllConfirm => 'Reset all app shortcuts to their defaults?';

	/// en: 'Reset to Default'
	String get resetToDefault => 'Reset to Default';

	/// en: 'Reset This Section'
	String get resetScope => 'Reset This Section';

	/// en: 'Not set'
	String get notSet => 'Not set';

	/// en: 'Add Shortcut'
	String get addShortcut => 'Add Shortcut';

	/// en: 'Remove this shortcut'
	String get removeShortcut => 'Remove this shortcut';

	/// en: 'Press the new shortcut…'
	String get pressNewShortcut => 'Press the new shortcut…';

	/// en: 'Press Esc to cancel'
	String get recordingCancelHint => 'Press Esc to cancel';

	/// en: 'You can also bind mouse side buttons (back / forward) or the middle button'
	String get mouseHint => 'You can also bind mouse side buttons (back / forward) or the middle button';

	/// en: 'This area does not handle mouse buttons; use the keyboard instead'
	String get mouseNotSupportedInScope => 'This area does not handle mouse buttons; use the keyboard instead';

	/// en: 'This area accepts keyboard keys only'
	String get capabilityKeyboardOnly => 'This area accepts keyboard keys only';

	/// en: 'This area accepts keyboard keys, plus the mouse middle and side buttons'
	String get capabilityKeyboardAndMouse => 'This area accepts keyboard keys, plus the mouse middle and side buttons';

	/// en: 'This area accepts keyboard keys, plus the mouse middle and forward buttons (the back button is taken by the system)'
	String get capabilityKeyboardAndMouseMobile => 'This area accepts keyboard keys, plus the mouse middle and forward buttons (the back button is taken by the system)';

	/// en: 'Press one mouse button at a time'
	String get rejectMultipleButtons => 'Press one mouse button at a time';

	/// en: 'The system already uses this for Back; binding it would go back twice'
	String get rejectPlatformBack => 'The system already uses this for Back; binding it would go back twice';

	/// en: 'Detected'
	String get detectedLabel => 'Detected';

	/// en: 'This key is reserved by the system and cannot be bound'
	String get reservedKey => 'This key is reserved by the system and cannot be bound';

	/// en: 'This key is bound to "${action}"; it stays reserved here so you can still leave this screen'
	String reservedForGlobalBack({required Object action}) => 'This key is bound to "${action}"; it stays reserved here so you can still leave this screen';

	/// en: 'Shortcut Conflict'
	String get conflictTitle => 'Shortcut Conflict';

	/// en: 'This combination is already bound to "${action}". Continuing will remove the existing binding.'
	String conflictMessage({required Object action}) => 'This combination is already bound to "${action}". Continuing will remove the existing binding.';

	/// en: 'Bind Anyway'
	String get conflictContinue => 'Bind Anyway';

	/// en: 'Global Shortcut Overlap'
	String get shadowWarningTitle => 'Global Shortcut Overlap';

	/// en: 'This combination is bound to "${action}" globally. Binding it here will override that action inside this section only.'
	String shadowWarningMessage({required Object action}) => 'This combination is bound to "${action}" globally. Binding it here will override that action inside this section only.';

	/// en: 'This combination is already bound to "${action}" in ${scope}. Inside that section this global shortcut will be overridden by it.'
	String globalShadowedMessage({required Object action, required Object scope}) => 'This combination is already bound to "${action}" in ${scope}. Inside that section this global shortcut will be overridden by it.';

	/// en: 'Search shortcuts…'
	String get searchHint => 'Search shortcuts…';

	/// en: 'Global'
	String get scopeGlobal => 'Global';

	/// en: 'Gallery'
	String get scopeGallery => 'Gallery';

	/// en: 'Video'
	String get scopeVideo => 'Video';

	/// en: 'Navigation'
	String get categoryNavigation => 'Navigation';

	/// en: 'Zoom'
	String get categoryZoom => 'Zoom';

	/// en: 'Playback'
	String get categoryPlayback => 'Playback';

	/// en: 'Seek'
	String get categorySeek => 'Seek';

	/// en: 'Volume'
	String get categoryVolume => 'Volume';

	/// en: 'Display'
	String get categoryDisplay => 'Display';

	/// en: 'Go Back'
	String get actionGlobalBack => 'Go Back';

	/// en: 'Next Photo'
	String get actionGalleryNext => 'Next Photo';

	/// en: 'Previous Photo'
	String get actionGalleryPrevious => 'Previous Photo';

	/// en: 'Zoom In'
	String get actionGalleryZoomIn => 'Zoom In';

	/// en: 'Zoom Out'
	String get actionGalleryZoomOut => 'Zoom Out';

	/// en: 'Reset Zoom'
	String get actionGalleryResetZoom => 'Reset Zoom';

	/// en: 'Play / Pause'
	String get actionGalleryPlayPause => 'Play / Pause';

	/// en: 'Rewind'
	String get actionGallerySeekBackward => 'Rewind';

	/// en: 'Fast Forward'
	String get actionGallerySeekForward => 'Fast Forward';

	/// en: 'Toggle Mute'
	String get actionGalleryToggleMute => 'Toggle Mute';

	/// en: 'Play / Pause'
	String get actionPlayPause => 'Play / Pause';

	/// en: 'Increase Speed'
	String get actionSpeedUp => 'Increase Speed';

	/// en: 'Decrease Speed'
	String get actionSpeedDown => 'Decrease Speed';

	/// en: 'Seek Forward'
	String get actionSeekForward => 'Seek Forward';

	/// en: 'Seek Backward'
	String get actionSeekBackward => 'Seek Backward';

	/// en: 'Volume Up'
	String get actionVolumeUp => 'Volume Up';

	/// en: 'Volume Down'
	String get actionVolumeDown => 'Volume Down';

	/// en: 'Toggle Mute'
	String get actionToggleMute => 'Toggle Mute';

	/// en: 'Toggle Fullscreen'
	String get actionToggleFullscreen => 'Toggle Fullscreen';

	/// en: 'Hold the seek forward / backward key to trigger long-press speed mode'
	String get seekLongPressHint => 'Hold the seek forward / backward key to trigger long-press speed mode';

	/// en: 'Picture Zoom (Fixed)'
	String get zoomSectionTitle => 'Picture Zoom (Fixed)';

	/// en: 'The shortcuts below are fixed and cannot be changed'
	String get zoomFixedNote => 'The shortcuts below are fixed and cannot be changed';

	/// en: 'Zoom Picture'
	String get zoomScaleLabel => 'Zoom Picture';

	/// en: 'Ctrl + Wheel'
	String get zoomScaleHint => 'Ctrl + Wheel';

	/// en: 'Rotate Picture'
	String get zoomRotateLabel => 'Rotate Picture';

	/// en: 'Shift + Wheel'
	String get zoomRotateHint => 'Shift + Wheel';

	/// en: 'Pinch'
	String get zoomPinchGesture => 'Pinch';

	/// en: 'Two-finger Rotate'
	String get zoomTwoFingerRotateGesture => 'Two-finger Rotate';
}

// Path: settings.forumSettings
class TranslationsSettingsForumSettingsEn {
	TranslationsSettingsForumSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Forum'
	String get name => 'Forum';

	/// en: 'Configure Your Forum Settings'
	String get configureYourForumSettings => 'Configure Your Forum Settings';
}

// Path: settings.gallerySettings
class TranslationsSettingsGallerySettingsEn {
	TranslationsSettingsGallerySettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Gallery Settings'
	String get gallerySettingsTitle => 'Gallery Settings';

	/// en: 'Configure gallery viewer preferences'
	String get gallerySettingsSubtitle => 'Configure gallery viewer preferences';

	/// en: 'Default viewer quality'
	String get defaultViewerQuality => 'Default viewer quality';

	/// en: 'Choose which image quality to show by default when opening the gallery viewer.'
	String get defaultViewerQualityDesc => 'Choose which image quality to show by default when opening the gallery viewer.';
}

// Path: settings.blockSettings
class TranslationsSettingsBlockSettingsEn {
	TranslationsSettingsBlockSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Content Block'
	String get title => 'Content Block';

	/// en: 'Automatically hide videos and galleries whose title matches a keyword or pattern, that carry a blocked tag, or that come from a blocked user. All matching happens on your device — nothing is uploaded.'
	String get subtitle => 'Automatically hide videos and galleries whose title matches a keyword or pattern, that carry a blocked tag, or that come from a blocked user. All matching happens on your device — nothing is uploaded.';

	/// en: 'Blocked'
	String get blocked => 'Blocked';

	/// en: 'Show'
	String get reveal => 'Show';

	/// en: 'Block again'
	String get reblock => 'Block again';

	/// en: 'Why blocked?'
	String get why => 'Why blocked?';

	/// en: 'Manage rules'
	String get manageRules => 'Manage rules';

	/// en: 'Title contains "${value}"'
	String reasonKeyword({required Object value}) => 'Title contains "${value}"';

	/// en: 'Title matches "${value}"'
	String reasonRegex({required Object value}) => 'Title matches "${value}"';

	/// en: 'From a blocked user'
	String get reasonUser => 'From a blocked user';

	/// en: 'Tagged "${value}"'
	String reasonTag({required Object value}) => 'Tagged "${value}"';

	/// en: 'Add rule'
	String get addRule => 'Add rule';

	/// en: 'Edit rule'
	String get editRule => 'Edit rule';

	/// en: 'Delete rule'
	String get deleteRule => 'Delete rule';

	/// en: 'Rule type'
	String get ruleType => 'Rule type';

	/// en: 'Keyword'
	String get keyword => 'Keyword';

	/// en: 'Regex'
	String get regex => 'Regex';

	/// en: 'User'
	String get userId => 'User';

	/// en: 'Tag'
	String get tag => 'Tag';

	/// en: 'Text to match'
	String get value => 'Text to match';

	/// en: 'Case sensitive'
	String get caseSensitive => 'Case sensitive';

	/// en: 'e.g. trailer|teaser'
	String get regexHint => 'e.g. trailer|teaser';

	/// en: 'Please enter the text to match'
	String get valueRequired => 'Please enter the text to match';

	/// en: 'That's not a valid regular expression'
	String get invalidRegex => 'That\'s not a valid regular expression';

	/// en: 'No rules yet. Tap + to add one.'
	String get noRules => 'No rules yet. Tap + to add one.';

	/// en: 'Block'
	String get blockUser => 'Block';

	/// en: 'Unblock'
	String get unblockUser => 'Unblock';

	/// en: 'Block "${name}"? Their videos and galleries will be hidden from lists and search.'
	String blockUserConfirm({required Object name}) => 'Block "${name}"? Their videos and galleries will be hidden from lists and search.';

	/// en: 'User blocked'
	String get userBlocked => 'User blocked';

	/// en: 'User unblocked'
	String get userUnblocked => 'User unblocked';

	/// en: 'Select tags'
	String get selectTags => 'Select tags';

	/// en: 'Select at least one tag'
	String get tagRequired => 'Select at least one tag';

	/// en: 'Block this tag locally'
	String get blockTag => 'Block this tag locally';

	/// en: 'Unblock this tag'
	String get unblockTag => 'Unblock this tag';

	/// en: 'Tag blocked'
	String get tagBlocked => 'Tag blocked';

	/// en: 'Tag unblocked'
	String get tagUnblocked => 'Tag unblocked';

	/// en: 'Export'
	String get exportRules => 'Export';

	/// en: 'Import'
	String get importRules => 'Import';

	/// en: 'Import / Export'
	String get importExport => 'Import / Export';

	/// en: 'Rules exported'
	String get exportSuccess => 'Rules exported';

	/// en: 'Couldn't export rules'
	String get exportFailed => 'Couldn\'t export rules';

	/// en: 'Imported ${count} rule(s)'
	String importSuccess({required Object count}) => 'Imported ${count} rule(s)';

	/// en: 'Couldn't import rules'
	String get importFailed => 'Couldn\'t import rules';

	/// en: 'Pattern help'
	String get regexHelp => 'Pattern help';

	/// en: 'Regex reference'
	String get regexHelpTitle => 'Regex reference';

	/// en: 'A regular expression matches titles more flexibly than a plain keyword. Some common examples:'
	String get regexHelpIntro => 'A regular expression matches titles more flexibly than a plain keyword. Some common examples:';

	/// en: 'Tap an example to fill it in.'
	String get regexHelpTapHint => 'Tap an example to fill it in.';

	/// en: 'trailer|teaser|bonus'
	String get regexEx1Pattern => 'trailer|teaser|bonus';

	/// en: 'Match any one of these words ("|" means "or")'
	String get regexEx1Desc => 'Match any one of these words ("|" means "or")';

	/// en: '^\\[.*\\]'
	String get regexEx2Pattern => '^\\[.*\\]';

	/// en: 'Titles that start with [brackets]'
	String get regexEx2Desc => 'Titles that start with [brackets]';

	/// en: 'Collection$'
	String get regexEx3Pattern => 'Collection\$';

	/// en: 'Titles that end with "Collection"'
	String get regexEx3Desc => 'Titles that end with "Collection"';

	/// en: 'Ep\\.\\d+'
	String get regexEx4Pattern => 'Ep\\.\\d+';

	/// en: '\\d+ is one or more digits — matches "Ep.12"'
	String get regexEx4Desc => '\\d+ is one or more digits — matches "Ep.12"';

	/// en: '\\d{4}'
	String get regexEx5Pattern => '\\d{4}';

	/// en: '\\d is a digit and {4} means four in a row (e.g. a year)'
	String get regexEx5Desc => '\\d is a digit and {4} means four in a row (e.g. a year)';

	/// en: 'New Game Teaser Out Now'
	String get regexEx1Sample => 'New Game Teaser Out Now';

	/// en: '[Remux] Full Movie'
	String get regexEx2Sample => '[Remux] Full Movie';

	/// en: 'Spring Art Collection'
	String get regexEx3Sample => 'Spring Art Collection';

	/// en: 'My Show Ep.12 Recap'
	String get regexEx4Sample => 'My Show Ep.12 Recap';

	/// en: 'Best of 2024 Highlights'
	String get regexEx5Sample => 'Best of 2024 Highlights';

	/// en: 'Example title'
	String get regexHelpSampleLabel => 'Example title';

	/// en: 'Blocked'
	String get regexHelpMatchedTag => 'Blocked';

	/// en: 'No match'
	String get regexHelpNoMatch => 'No match';

	/// en: '[Ss]eason'
	String get regexEx6Pattern => '[Ss]eason';

	/// en: '[Ss] matches an uppercase or lowercase S — here it catches "Season"'
	String get regexEx6Desc => '[Ss] matches an uppercase or lowercase S — here it catches "Season"';

	/// en: 'Final Season Trailer'
	String get regexEx6Sample => 'Final Season Trailer';

	/// en: 'the (movie|series)'
	String get regexEx7Pattern => 'the (movie|series)';

	/// en: 'Parentheses () group alternatives — matches "the movie" or "the series"'
	String get regexEx7Desc => 'Parentheses () group alternatives — matches "the movie" or "the series"';

	/// en: 'Watch the Series Now'
	String get regexEx7Sample => 'Watch the Series Now';

	/// en: 'seasons?'
	String get regexEx8Pattern => 'seasons?';

	/// en: 's? makes the previous letter optional — matches "season" and "seasons"'
	String get regexEx8Desc => 's? makes the previous letter optional — matches "season" and "seasons"';

	/// en: 'Two Seasons Bundle'
	String get regexEx8Sample => 'Two Seasons Bundle';

	/// en: '!+'
	String get regexEx9Pattern => '!+';

	/// en: '+ means one or more — matches !, !!, !!! ...'
	String get regexEx9Desc => '+ means one or more — matches !, !!, !!! ...';

	/// en: 'OMG!!! Must Watch'
	String get regexEx9Sample => 'OMG!!! Must Watch';

	/// en: 'bonus.*scene'
	String get regexEx10Pattern => 'bonus.*scene';

	/// en: '.* matches anything in between — "bonus … scene"'
	String get regexEx10Desc => '.* matches anything in between — "bonus … scene"';

	/// en: 'Bonus Deleted Scene'
	String get regexEx10Sample => 'Bonus Deleted Scene';
}

// Path: settings.chatSettings
class TranslationsSettingsChatSettingsEn {
	TranslationsSettingsChatSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Chat'
	String get name => 'Chat';

	/// en: 'Configure Your Chat Settings'
	String get configureYourChatSettings => 'Configure Your Chat Settings';
}

// Path: settings.downloadSettings
class TranslationsSettingsDownloadSettingsEn {
	TranslationsSettingsDownloadSettingsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Download Settings'
	String get downloadSettings => 'Download Settings';

	/// en: 'Download Notifications'
	String get enableDownloadNotifications => 'Download Notifications';

	/// en: 'Show a system notification when a single download completes or fails'
	String get enableDownloadNotificationsDescription => 'Show a system notification when a single download completes or fails';

	/// en: 'Notification permission denied. In-app notifications still work; enable system notifications in settings.'
	String get notificationPermissionDenied => 'Notification permission denied. In-app notifications still work; enable system notifications in settings.';

	/// en: 'Storage Permission Status'
	String get storagePermissionStatus => 'Storage Permission Status';

	/// en: 'Access Public Directory Need Storage Permission'
	String get accessPublicDirectoryNeedStoragePermission => 'Access Public Directory Need Storage Permission';

	/// en: 'Checking Permission Status...'
	String get checkingPermissionStatus => 'Checking Permission Status...';

	/// en: 'Storage Permission Granted'
	String get storagePermissionGranted => 'Storage Permission Granted';

	/// en: 'Storage Permission Not Granted'
	String get storagePermissionNotGranted => 'Storage Permission Not Granted';

	/// en: 'Storage Permission Grant Success'
	String get storagePermissionGrantSuccess => 'Storage Permission Grant Success';

	/// en: 'Storage Permission Grant Failed But Some Features May Be Limited'
	String get storagePermissionGrantFailedButSomeFeaturesMayBeLimited => 'Storage Permission Grant Failed But Some Features May Be Limited';

	/// en: 'To save downloads to the folder you pick, the app needs storage access. On Android 11 and later this means the "All files access" permission; without it, files are saved to the app-private folder instead.'
	String get storagePermissionRationale => 'To save downloads to the folder you pick, the app needs storage access.\n\nOn Android 11 and later this means the "All files access" permission; without it, files are saved to the app-private folder instead.';

	/// en: 'To save downloads to the folder you pick, the app needs storage access. Without it, files are saved to the app-private folder instead.'
	String get storagePermissionRationaleLegacy => 'To save downloads to the folder you pick, the app needs storage access.\n\nWithout it, files are saved to the app-private folder instead.';

	/// en: 'Grant Storage Permission'
	String get grantStoragePermission => 'Grant Storage Permission';

	/// en: 'Custom Download Path'
	String get customDownloadPath => 'Custom Download Path';

	/// en: 'When enabled, you can choose a custom save location for downloaded files'
	String get customDownloadPathDescription => 'When enabled, you can choose a custom save location for downloaded files';

	/// en: '💡 Tip: Selecting public directories (like Downloads folder) requires storage permission, recommend using recommended paths first'
	String get customDownloadPathTip => '💡 Tip: Selecting public directories (like Downloads folder) requires storage permission, recommend using recommended paths first';

	/// en: 'Android Note: Avoid selecting public directories (such as Downloads folder), recommend using app-specific directories to ensure access permissions.'
	String get androidWarning => 'Android Note: Avoid selecting public directories (such as Downloads folder), recommend using app-specific directories to ensure access permissions.';

	/// en: '⚠️ Notice: You selected a public directory, storage permission is required for normal file downloads'
	String get publicDirectoryPermissionTip => '⚠️ Notice: You selected a public directory, storage permission is required for normal file downloads';

	/// en: 'Storage permission required for public directories'
	String get permissionRequiredForPublicDirectory => 'Storage permission required for public directories';

	/// en: 'Current Download Path'
	String get currentDownloadPath => 'Current Download Path';

	/// en: 'Actual Download Path'
	String get actualDownloadPath => 'Actual Download Path';

	/// en: 'Default App Directory'
	String get defaultAppDirectory => 'Default App Directory';

	/// en: 'Granted'
	String get permissionGranted => 'Granted';

	/// en: 'Permission Required'
	String get permissionRequired => 'Permission Required';

	/// en: 'Enable Custom Download Path'
	String get enableCustomDownloadPath => 'Enable Custom Download Path';

	/// en: 'Use app default path when disabled'
	String get disableCustomDownloadPath => 'Use app default path when disabled';

	/// en: 'Custom Download Path'
	String get customDownloadPathLabel => 'Custom Download Path';

	/// en: 'Select download folder'
	String get selectDownloadFolder => 'Select download folder';

	/// en: 'Recommended Path'
	String get recommendedPath => 'Recommended Path';

	/// en: 'Select Folder'
	String get selectFolder => 'Select Folder';

	/// en: 'Filename Template'
	String get filenameTemplate => 'Filename Template';

	/// en: 'Customize the naming rules for downloaded files, supports variable substitution'
	String get filenameTemplateDescription => 'Customize the naming rules for downloaded files, supports variable substitution';

	/// en: 'Video Filename Template'
	String get videoFilenameTemplate => 'Video Filename Template';

	/// en: 'Gallery Folder Template'
	String get galleryFolderTemplate => 'Gallery Folder Template';

	/// en: 'Image Filename Template'
	String get imageFilenameTemplate => 'Image Filename Template';

	/// en: 'Reset to Default'
	String get resetToDefault => 'Reset to Default';

	/// en: 'Supported Variables'
	String get supportedVariables => 'Supported Variables';

	/// en: 'The following variables can be used in filename templates:'
	String get supportedVariablesDescription => 'The following variables can be used in filename templates:';

	/// en: 'Copy Variable'
	String get copyVariable => 'Copy Variable';

	/// en: 'Variable copied'
	String get variableCopied => 'Variable copied';

	/// en: 'Warning: Selected public directory may not be accessible. Recommend selecting app-specific directory.'
	String get warningPublicDirectory => 'Warning: Selected public directory may not be accessible. Recommend selecting app-specific directory.';

	/// en: 'Download path updated'
	String get downloadPathUpdated => 'Download path updated';

	/// en: 'Failed to select path'
	String get selectPathFailed => 'Failed to select path';

	/// en: 'The folder picker is already open'
	String get pickerAlreadyActive => 'The folder picker is already open';

	/// en: 'Unsupported storage location. Pick a folder on device storage or the SD card.'
	String get unsupportedStorageVolume => 'Unsupported storage location. Pick a folder on device storage or the SD card.';

	/// en: 'Set to recommended path'
	String get recommendedPathSet => 'Set to recommended path';

	/// en: 'Failed to set recommended path'
	String get setRecommendedPathFailed => 'Failed to set recommended path';

	/// en: 'Reset to default template'
	String get templateResetToDefault => 'Reset to default template';

	/// en: 'Functional Test'
	String get functionalTest => 'Functional Test';

	/// en: 'Testing...'
	String get testInProgress => 'Testing...';

	/// en: 'Run Test'
	String get runTest => 'Run Test';

	/// en: 'Test if download path and permission configuration work properly'
	String get testDownloadPathAndPermissions => 'Test if download path and permission configuration work properly';

	/// en: 'Test Results'
	String get testResults => 'Test Results';

	/// en: 'Test completed'
	String get testCompleted => 'Test completed';

	/// en: 'Value domain (multi-segment / overflow / escape shapes)'
	String get testMultisegmentDomain => 'Value domain (multi-segment / overflow / escape shapes)';

	/// en: 'Multi-segment structure rendering (issue'
	String get testMultisegmentPaths => 'Multi-segment structure rendering (issue';

	/// en: 'items passed'
	String get testPassed => 'items passed';

	/// en: 'Test failed'
	String get testFailed => 'Test failed';

	/// en: 'Storage Permission Check'
	String get testStoragePermissionCheck => 'Storage Permission Check';

	/// en: 'Storage permission granted'
	String get testStoragePermissionGranted => 'Storage permission granted';

	/// en: 'Storage permission missing, some features may be limited'
	String get testStoragePermissionMissing => 'Storage permission missing, some features may be limited';

	/// en: 'Permission check failed'
	String get testPermissionCheckFailed => 'Permission check failed';

	/// en: 'Download Path Validation'
	String get testDownloadPathValidation => 'Download Path Validation';

	/// en: 'Path validation failed'
	String get testPathValidationFailed => 'Path validation failed';

	/// en: 'Filename Template Validation'
	String get testFilenameTemplateValidation => 'Filename Template Validation';

	/// en: 'All templates are valid'
	String get testAllTemplatesValid => 'All templates are valid';

	/// en: 'Some templates contain invalid characters'
	String get testSomeTemplatesInvalid => 'Some templates contain invalid characters';

	/// en: 'Template validation failed'
	String get testTemplateValidationFailed => 'Template validation failed';

	/// en: 'Directory Operation Test'
	String get testDirectoryOperationTest => 'Directory Operation Test';

	/// en: 'Directory creation and file writing are normal'
	String get testDirectoryOperationNormal => 'Directory creation and file writing are normal';

	/// en: 'Directory operation failed'
	String get testDirectoryOperationFailed => 'Directory operation failed';

	/// en: 'Video Template'
	String get testVideoTemplate => 'Video Template';

	/// en: 'Gallery Template'
	String get testGalleryTemplate => 'Gallery Template';

	/// en: 'Image Template'
	String get testImageTemplate => 'Image Template';

	/// en: 'Valid'
	String get testValid => 'Valid';

	/// en: 'Invalid'
	String get testInvalid => 'Invalid';

	/// en: 'Success'
	String get testSuccess => 'Success';

	/// en: 'Correct'
	String get testCorrect => 'Correct';

	/// en: 'Error'
	String get testError => 'Error';

	/// en: 'Test Path'
	String get testPath => 'Test Path';

	/// en: 'Base Path'
	String get testBasePath => 'Base Path';

	/// en: 'Directory Creation'
	String get testDirectoryCreation => 'Directory Creation';

	/// en: 'File Writing'
	String get testFileWriting => 'File Writing';

	/// en: 'File Content'
	String get testFileContent => 'File Content';

	/// en: 'Checking path status...'
	String get checkingPathStatus => 'Checking path status...';

	/// en: 'Unable to get path status'
	String get unableToGetPathStatus => 'Unable to get path status';

	/// en: 'Note: Actual path differs from selected path'
	String get actualPathDifferentFromSelected => 'Note: Actual path differs from selected path';

	/// en: 'Grant Permission'
	String get grantPermission => 'Grant Permission';

	/// en: 'Fix Issue'
	String get fixIssue => 'Fix Issue';

	/// en: 'Issue fixed'
	String get issueFixed => 'Issue fixed';

	/// en: 'Fix failed, please handle manually'
	String get fixFailed => 'Fix failed, please handle manually';

	/// en: 'Lack storage permission'
	String get lackStoragePermission => 'Lack storage permission';

	/// en: 'Cannot access public directory, need "All files access permission"'
	String get cannotAccessPublicDirectory => 'Cannot access public directory, need "All files access permission"';

	/// en: 'Cannot create directory'
	String get cannotCreateDirectory => 'Cannot create directory';

	/// en: 'Directory not writable'
	String get directoryNotWritable => 'Directory not writable';

	/// en: 'Insufficient available space'
	String get insufficientSpace => 'Insufficient available space';

	/// en: 'Path is valid'
	String get pathValid => 'Path is valid';

	/// en: 'Validation failed'
	String get validationFailed => 'Validation failed';

	/// en: 'Using default app directory'
	String get usingDefaultAppDirectory => 'Using default app directory';

	/// en: 'App Private Directory'
	String get appPrivateDirectory => 'App Private Directory';

	/// en: 'Safe and reliable, no additional permissions required'
	String get appPrivateDirectoryDesc => 'Safe and reliable, no additional permissions required';

	/// en: 'Download Directory'
	String get downloadDirectory => 'Download Directory';

	/// en: 'System default download location, easy to manage'
	String get downloadDirectoryDesc => 'System default download location, easy to manage';

	/// en: 'Movies Directory'
	String get moviesDirectory => 'Movies Directory';

	/// en: 'System movies directory, recognizable by media apps'
	String get moviesDirectoryDesc => 'System movies directory, recognizable by media apps';

	/// en: 'Documents Directory'
	String get documentsDirectory => 'Documents Directory';

	/// en: 'iOS app documents directory'
	String get documentsDirectoryDesc => 'iOS app documents directory';

	/// en: 'Requires storage permission to access'
	String get requiresStoragePermission => 'Requires storage permission to access';

	/// en: 'Recommended Paths'
	String get recommendedPaths => 'Recommended Paths';

	/// en: 'External App Private Directory'
	String get externalAppPrivateDirectory => 'External App Private Directory';

	/// en: 'External storage app private directory, user accessible, larger space'
	String get externalAppPrivateDirectoryDesc => 'External storage app private directory, user accessible, larger space';

	/// en: 'Internal App Private Directory'
	String get internalAppPrivateDirectory => 'Internal App Private Directory';

	/// en: 'App internal storage, no permissions required, smaller space'
	String get internalAppPrivateDirectoryDesc => 'App internal storage, no permissions required, smaller space';

	/// en: 'App Documents Directory'
	String get appDocumentsDirectory => 'App Documents Directory';

	/// en: 'App-specific documents directory, safe and reliable'
	String get appDocumentsDirectoryDesc => 'App-specific documents directory, safe and reliable';

	/// en: 'Downloads Folder'
	String get downloadsFolder => 'Downloads Folder';

	/// en: 'System default download directory'
	String get downloadsFolderDesc => 'System default download directory';

	/// en: 'Select a recommended download location'
	String get selectRecommendedDownloadLocation => 'Select a recommended download location';

	/// en: 'No recommended paths available'
	String get noRecommendedPaths => 'No recommended paths available';

	/// en: 'Recommended'
	String get recommended => 'Recommended';

	/// en: 'Requires Permission'
	String get requiresPermission => 'Requires Permission';

	/// en: 'Authorize and Select'
	String get authorizeAndSelect => 'Authorize and Select';

	/// en: 'Select'
	String get select => 'Select';

	/// en: 'Permission authorization failed, cannot select this path'
	String get permissionAuthorizationFailed => 'Permission authorization failed, cannot select this path';

	/// en: 'Path validation failed'
	String get pathValidationFailed => 'Path validation failed';

	/// en: 'Download path set to'
	String get downloadPathSetTo => 'Download path set to';

	/// en: 'Failed to set path'
	String get setPathFailed => 'Failed to set path';

	/// en: 'Title'
	String get variableTitle => 'Title';

	/// en: 'Plain-text title (no symbols; for external storage)'
	String get variableTitletext => 'Plain-text title (no symbols; for external storage)';

	/// en: 'Author first-seen name (stable across renames)'
	String get variableAuthorcache => 'Author first-seen name (stable across renames)';

	/// en: 'Author name'
	String get variableAuthor => 'Author name';

	/// en: 'Author username'
	String get variableUsername => 'Author username';

	/// en: 'Video quality'
	String get variableQuality => 'Video quality';

	/// en: 'Original filename'
	String get variableFilename => 'Original filename';

	/// en: 'Content ID'
	String get variableId => 'Content ID';

	/// en: 'Gallery image count'
	String get variableCount => 'Gallery image count';

	/// en: 'Current date (YYYY-MM-DD)'
	String get variableDate => 'Current date (YYYY-MM-DD)';

	/// en: 'Current time (HH-MM-SS)'
	String get variableTime => 'Current time (HH-MM-SS)';

	/// en: 'Current date time (YYYY-MM-DD_HH-MM-SS)'
	String get variableDatetime => 'Current date time (YYYY-MM-DD_HH-MM-SS)';

	/// en: 'Download Settings'
	String get downloadSettingsTitle => 'Download Settings';

	/// en: 'Configure download path and file naming rules'
	String get downloadSettingsSubtitle => 'Configure download path and file naming rules';

	/// en: 'For example: %title_%quality'
	String get suchAsTitleQuality => 'For example: %title_%quality';

	/// en: 'For example: %title_%id'
	String get suchAsTitleId => 'For example: %title_%id';

	/// en: 'For example: %title_%filename'
	String get suchAsTitleFilename => 'For example: %title_%filename';

	/// en: 'Save structure & naming'
	String get structureSection => 'Save structure & naming';

	/// en: 'Downloads are organized into subfolders by the scheme below. Only affects future downloads; existing files stay put.'
	String get structureSectionDescription => 'Downloads are organized into subfolders by the scheme below. Only affects future downloads; existing files stay put.';

	/// en: 'New — organize downloads by author automatically'
	String get structureNoticeTitle => 'New — organize downloads by author automatically';

	/// en: 'Pick a scheme below · only affects future downloads, existing files stay put.'
	String get structureNoticeBody => 'Pick a scheme below · only affects future downloads, existing files stay put.';

	/// en: 'Flat'
	String get presetFlat => 'Flat';

	/// en: 'All files sit directly in the download root'
	String get presetFlatDesc => 'All files sit directly in the download root';

	/// en: 'By author'
	String get presetAuthor => 'By author';

	/// en: 'Recommended'
	String get presetAuthorBadge => 'Recommended';

	/// en: 'One folder per author — renames don't split it'
	String get presetAuthorDesc => 'One folder per author — renames don\'t split it';

	/// en: 'By date'
	String get presetDate => 'By date';

	/// en: 'Grouped by download date'
	String get presetDateDesc => 'Grouped by download date';

	/// en: 'In use'
	String get presetCustomActive => 'In use';

	/// en: 'Preview'
	String get structurePreviewLabel => 'Preview';

	/// en: 'Colored segments are the organization levels — they follow the selected scheme.'
	String get structurePreviewNote => 'Colored segments are the organization levels — they follow the selected scheme.';

	/// en: 'Relative path exceeds 200 characters — saving may fail on some devices'
	String get pathTooLongWarning => 'Relative path exceeds 200 characters — saving may fail on some devices';

	/// en: 'Custom path template'
	String get pathTemplateEditorEntry => 'Custom path template';

	/// en: 'Decide folder levels and file naming yourself'
	String get pathTemplateEditorEntryDesc => 'Decide folder levels and file naming yourself';

	late final TranslationsSettingsDownloadSettingsPathTemplateEditorEn pathTemplateEditor = TranslationsSettingsDownloadSettingsPathTemplateEditorEn.internal(_root);
}

// Path: oreno3d.sortTypes
class TranslationsOreno3dSortTypesEn {
	TranslationsOreno3dSortTypesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Hot'
	String get hot => 'Hot';

	/// en: 'Favorites'
	String get favorites => 'Favorites';

	/// en: 'Latest'
	String get latest => 'Latest';

	/// en: 'Popular'
	String get popularity => 'Popular';
}

// Path: oreno3d.errors
class TranslationsOreno3dErrorsEn {
	TranslationsOreno3dErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Request failed, status code'
	String get requestFailed => 'Request failed, status code';

	/// en: 'Connection timeout, please check network connection'
	String get connectionTimeout => 'Connection timeout, please check network connection';

	/// en: 'Send request timeout'
	String get sendTimeout => 'Send request timeout';

	/// en: 'Receive response timeout'
	String get receiveTimeout => 'Receive response timeout';

	/// en: 'Certificate verification failed'
	String get badCertificate => 'Certificate verification failed';

	/// en: 'Requested resource not found'
	String get resourceNotFound => 'Requested resource not found';

	/// en: 'Access denied, may require authentication or permission'
	String get accessDenied => 'Access denied, may require authentication or permission';

	/// en: 'Internal server error'
	String get serverError => 'Internal server error';

	/// en: 'Service temporarily unavailable'
	String get serviceUnavailable => 'Service temporarily unavailable';

	/// en: 'Request cancelled'
	String get requestCancelled => 'Request cancelled';

	/// en: 'Network connection error, please check network settings'
	String get connectionError => 'Network connection error, please check network settings';

	/// en: 'Network request failed'
	String get networkRequestFailed => 'Network request failed';

	/// en: 'Unknown error occurred while searching videos'
	String get searchVideoError => 'Unknown error occurred while searching videos';

	/// en: 'Unknown error occurred while getting popular videos'
	String get getPopularVideoError => 'Unknown error occurred while getting popular videos';

	/// en: 'Unknown error occurred while getting video details'
	String get getVideoDetailError => 'Unknown error occurred while getting video details';

	/// en: 'Unknown error occurred while getting and parsing video details'
	String get parseVideoDetailError => 'Unknown error occurred while getting and parsing video details';

	/// en: 'Unknown error occurred while downloading file'
	String get downloadFileError => 'Unknown error occurred while downloading file';
}

// Path: oreno3d.loading
class TranslationsOreno3dLoadingEn {
	TranslationsOreno3dLoadingEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Getting video information...'
	String get gettingVideoInfo => 'Getting video information...';

	/// en: 'Cancel'
	String get cancel => 'Cancel';
}

// Path: oreno3d.messages
class TranslationsOreno3dMessagesEn {
	TranslationsOreno3dMessagesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Video not found or has been deleted'
	String get videoNotFoundOrDeleted => 'Video not found or has been deleted';

	/// en: 'Unable to get video playback link'
	String get unableToGetVideoPlayLink => 'Unable to get video playback link';

	/// en: 'Failed to get video details'
	String get getVideoDetailFailed => 'Failed to get video details';
}

// Path: videoDetail.localInfo
class TranslationsVideoDetailLocalInfoEn {
	TranslationsVideoDetailLocalInfoEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Video Info'
	String get videoInfo => 'Video Info';

	/// en: 'Current Quality'
	String get currentQuality => 'Current Quality';

	/// en: 'Duration'
	String get duration => 'Duration';

	/// en: 'Resolution'
	String get resolution => 'Resolution';

	/// en: 'Frame rate'
	String get frameRate => 'Frame rate';

	/// en: '${fps} fps'
	String frameRateValue({required Object fps}) => '${fps} fps';

	/// en: '${fps} fps (interpolated, original ${from} fps)'
	String frameRateInterpolated({required Object fps, required Object from}) => '${fps} fps (interpolated, original ${from} fps)';

	/// en: '${fps} fps (original, ${to} fps version available)'
	String frameRateHasInterpolated({required Object fps, required Object to}) => '${fps} fps (original, ${to} fps version available)';

	/// en: 'File Info'
	String get fileInfo => 'File Info';

	/// en: 'File Name'
	String get fileName => 'File Name';

	/// en: 'File Size'
	String get fileSize => 'File Size';

	/// en: 'File Path'
	String get filePath => 'File Path';

	/// en: 'Copy Path'
	String get copyPath => 'Copy Path';

	/// en: 'Open Folder'
	String get openFolder => 'Open Folder';

	/// en: 'Path copied to clipboard'
	String get pathCopiedToClipboard => 'Path copied to clipboard';

	/// en: 'Failed to open folder'
	String get openFolderFailed => 'Failed to open folder';
}

// Path: videoDetail.gestureGuide
class TranslationsVideoDetailGestureGuideEn {
	TranslationsVideoDetailGestureGuideEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sample video'
	String get sampleVideo => 'Sample video';

	/// en: 'Gestures & Interaction Guide'
	String get title => 'Gestures & Interaction Guide';

	/// en: 'Gestures & Interaction Guide'
	String get viewGuide => 'Gestures & Interaction Guide';

	/// en: 'Take a few seconds to learn the player gestures. You can reopen this guide anytime from the player settings.'
	String get firstTimeIntro => 'Take a few seconds to learn the player gestures. You can reopen this guide anytime from the player settings.';

	/// en: 'Got it, start watching'
	String get startWatching => 'Got it, start watching';

	/// en: 'Basic Controls'
	String get basicTitle => 'Basic Controls';

	/// en: 'Zoom / Rotate / Pan'
	String get zoomTitle => 'Zoom / Rotate / Pan';

	/// en: 'Tap the "Restore" button at the bottom-right to reset zoom, rotation and position.'
	String get restoreTip => 'Tap the "Restore" button at the bottom-right to reset zoom, rotation and position.';

	/// en: 'Single tap: show / hide controls'
	String get mTap => 'Single tap: show / hide controls';

	/// en: 'Double tap: rewind (left) / pause (center) / fast-forward (right)'
	String get mDoubleTap => 'Double tap: rewind (left) / pause (center) / fast-forward (right)';

	/// en: 'Horizontal swipe: seek'
	String get mHorizontalDrag => 'Horizontal swipe: seek';

	/// en: 'Vertical swipe: brightness (left) / volume (right)'
	String get mVerticalDrag => 'Vertical swipe: brightness (left) / volume (right)';

	/// en: 'Long press: temporary speed-up'
	String get mLongPress => 'Long press: temporary speed-up';

	/// en: 'Two-finger pinch: zoom the picture'
	String get mPinch => 'Two-finger pinch: zoom the picture';

	/// en: 'Two-finger rotate: rotate the picture'
	String get mRotate => 'Two-finger rotate: rotate the picture';

	/// en: 'Click: show / hide controls'
	String get dTap => 'Click: show / hide controls';

	/// en: 'Double click: rewind (left) / pause (center) / fast-forward (right)'
	String get dDoubleTap => 'Double click: rewind (left) / pause (center) / fast-forward (right)';

	/// en: 'Seek keys: tap to jump back / forward, hold to speed up; speed keys: step the playback speed during normal play; Space: play / pause'
	String get dKeys => 'Seek keys: tap to jump back / forward, hold to speed up; speed keys: step the playback speed during normal play; Space: play / pause';

	/// en: 'Trackpad pinch: zoom the picture'
	String get dTrackpadPinch => 'Trackpad pinch: zoom the picture';

	/// en: 'Trackpad rotate: rotate the picture'
	String get dTrackpadRotate => 'Trackpad rotate: rotate the picture';

	/// en: 'Ctrl + wheel: zoom around the cursor'
	String get dCtrlWheel => 'Ctrl + wheel: zoom around the cursor';

	/// en: 'Shift + wheel: rotate around the cursor'
	String get dShiftWheel => 'Shift + wheel: rotate around the cursor';

	late final TranslationsVideoDetailGestureGuideQuestEn quest = TranslationsVideoDetailGestureGuideQuestEn.internal(_root);
}

// Path: videoDetail.player
class TranslationsVideoDetailPlayerEn {
	TranslationsVideoDetailPlayerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Error while loading video source'
	String get errorWhileLoadingVideoSource => 'Error while loading video source';

	/// en: 'Error while setting up listeners'
	String get errorWhileSettingUpListeners => 'Error while setting up listeners';

	/// en: 'Server fault detected, automatically switched route and retrying'
	String get serverFaultDetectedAutoSwitched => 'Server fault detected, automatically switched route and retrying';
}

// Path: videoDetail.skeleton
class TranslationsVideoDetailSkeletonEn {
	TranslationsVideoDetailSkeletonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Fetching video info...'
	String get fetchingVideoInfo => 'Fetching video info...';

	/// en: 'Fetching video sources...'
	String get fetchingVideoSources => 'Fetching video sources...';

	/// en: 'Loading video...'
	String get loadingVideo => 'Loading video...';

	/// en: 'Applying solution...'
	String get applyingSolution => 'Applying solution...';

	/// en: 'Connecting to video server...'
	String get addingListeners => 'Connecting to video server...';

	/// en: 'Successfully fetched video duration, starting to load video...'
	String get successFecthVideoDurationInfo => 'Successfully fetched video duration, starting to load video...';

	/// en: 'Loading completed'
	String get successFecthVideoHeightInfo => 'Loading completed';
}

// Path: videoDetail.cast
class TranslationsVideoDetailCastEn {
	TranslationsVideoDetailCastEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cast'
	String get dlnaCast => 'Cast';

	/// en: 'Failed to start casting search: ${error}'
	String unableToStartCastingSearch({required Object error}) => 'Failed to start casting search: ${error}';

	/// en: 'Start casting to ${deviceName}'
	String startCastingTo({required Object deviceName}) => 'Start casting to ${deviceName}';

	/// en: 'Cast failed: ${error}\nPlease try to re-search for devices or switch networks'
	String castFailed({required Object error}) => 'Cast failed: ${error}\nPlease try to re-search for devices or switch networks';

	/// en: 'Cast stopped'
	String get castStopped => 'Cast stopped';

	late final TranslationsVideoDetailCastDeviceTypesEn deviceTypes = TranslationsVideoDetailCastDeviceTypesEn.internal(_root);

	/// en: 'Current platform does not support casting'
	String get currentPlatformNotSupported => 'Current platform does not support casting';

	/// en: 'Unable to get video URL, please try again later'
	String get unableToGetVideoUrl => 'Unable to get video URL, please try again later';

	/// en: 'Stop casting'
	String get stopCasting => 'Stop casting';

	late final TranslationsVideoDetailCastDlnaCastSheetEn dlnaCastSheet = TranslationsVideoDetailCastDlnaCastSheetEn.internal(_root);
}

// Path: videoDetail.likeAvatars
class TranslationsVideoDetailLikeAvatarsEn {
	TranslationsVideoDetailLikeAvatarsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Who's secretly liking'
	String get dialogTitle => 'Who\'s secretly liking';

	/// en: 'Curious who they are? Flip through this "Like Album"~'
	String get dialogDescription => 'Curious who they are? Flip through this "Like Album"~';

	/// en: 'Close'
	String get closeTooltip => 'Close';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'No one has appeared here yet. Be the first!'
	String get noLikesYet => 'No one has appeared here yet. Be the first!';

	/// en: 'Page ${page} / ${totalPages} · Total ${totalCount} people'
	String pageInfo({required Object page, required Object totalPages, required Object totalCount}) => 'Page ${page} / ${totalPages} · Total ${totalCount} people';

	/// en: 'Previous Page'
	String get prevPage => 'Previous Page';

	/// en: 'Next Page'
	String get nextPage => 'Next Page';
}

// Path: forum.sitewide
class TranslationsForumSitewideEn {
	TranslationsForumSitewideEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Sitewide'
	String get badge => 'Sitewide';

	/// en: 'Sitewide Announcement'
	String get title => 'Sitewide Announcement';

	/// en: 'Read more'
	String get readMore => 'Read more';
}

// Path: forum.errors
class TranslationsForumErrorsEn {
	TranslationsForumErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please select a category'
	String get pleaseSelectCategory => 'Please select a category';

	/// en: 'This thread is locked, cannot reply'
	String get threadLocked => 'This thread is locked, cannot reply';
}

// Path: forum.groups
class TranslationsForumGroupsEn {
	TranslationsForumGroupsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Administration'
	String get administration => 'Administration';

	/// en: 'Global'
	String get global => 'Global';

	/// en: 'Chinese'
	String get chinese => 'Chinese';

	/// en: 'Japanese'
	String get japanese => 'Japanese';

	/// en: 'Korean'
	String get korean => 'Korean';

	/// en: 'Other'
	String get other => 'Other';
}

// Path: forum.leafNames
class TranslationsForumLeafNamesEn {
	TranslationsForumLeafNamesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Announcements'
	String get announcements => 'Announcements';

	/// en: 'Feedback'
	String get feedback => 'Feedback';

	/// en: 'Support'
	String get support => 'Support';

	/// en: 'General'
	String get general => 'General';

	/// en: 'Guides'
	String get guides => 'Guides';

	/// en: 'Questions'
	String get questions => 'Questions';

	/// en: 'Requests'
	String get requests => 'Requests';

	/// en: 'Sharing'
	String get sharing => 'Sharing';

	/// en: 'General'
	String get general_zh => 'General';

	/// en: 'Questions'
	String get questions_zh => 'Questions';

	/// en: 'Requests'
	String get requests_zh => 'Requests';

	/// en: 'Support'
	String get support_zh => 'Support';

	/// en: 'General'
	String get general_ja => 'General';

	/// en: 'Questions'
	String get questions_ja => 'Questions';

	/// en: 'Requests'
	String get requests_ja => 'Requests';

	/// en: 'Support'
	String get support_ja => 'Support';

	/// en: 'Korean'
	String get korean => 'Korean';

	/// en: 'Other'
	String get other => 'Other';
}

// Path: forum.leafDescriptions
class TranslationsForumLeafDescriptionsEn {
	TranslationsForumLeafDescriptionsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Official important notifications and announcements'
	String get announcements => 'Official important notifications and announcements';

	/// en: 'Feedback on the website's features and services'
	String get feedback => 'Feedback on the website\'s features and services';

	/// en: 'Help to resolve website-related issues'
	String get support => 'Help to resolve website-related issues';

	/// en: 'Discuss any topic'
	String get general => 'Discuss any topic';

	/// en: 'Share your experiences and tutorials'
	String get guides => 'Share your experiences and tutorials';

	/// en: 'Raise your inquiries'
	String get questions => 'Raise your inquiries';

	/// en: 'Post your requests'
	String get requests => 'Post your requests';

	/// en: 'Share interesting content'
	String get sharing => 'Share interesting content';

	/// en: 'Discuss any topic'
	String get general_zh => 'Discuss any topic';

	/// en: 'Raise your inquiries'
	String get questions_zh => 'Raise your inquiries';

	/// en: 'Post your requests'
	String get requests_zh => 'Post your requests';

	/// en: 'Help to resolve website-related issues'
	String get support_zh => 'Help to resolve website-related issues';

	/// en: 'Discuss any topic'
	String get general_ja => 'Discuss any topic';

	/// en: 'Raise your inquiries'
	String get questions_ja => 'Raise your inquiries';

	/// en: 'Post your requests'
	String get requests_ja => 'Post your requests';

	/// en: 'Help to resolve website-related issues'
	String get support_ja => 'Help to resolve website-related issues';

	/// en: 'Discussions related to Korean'
	String get korean => 'Discussions related to Korean';

	/// en: 'Other unclassified content'
	String get other => 'Other unclassified content';
}

// Path: notifications.errors
class TranslationsNotificationsErrorsEn {
	TranslationsNotificationsErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Unsupported notification type'
	String get unsupportedNotificationType => 'Unsupported notification type';

	/// en: 'Unknown user'
	String get unknownUser => 'Unknown user';

	/// en: 'Unsupported notification type: ${type}'
	String unsupportedNotificationTypeWithType({required Object type}) => 'Unsupported notification type: ${type}';

	/// en: 'Unknown notification type'
	String get unknownNotificationType => 'Unknown notification type';
}

// Path: conversation.errors
class TranslationsConversationErrorsEn {
	TranslationsConversationErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Please select a user'
	String get pleaseSelectAUser => 'Please select a user';

	/// en: 'Please enter a title'
	String get pleaseEnterATitle => 'Please enter a title';

	/// en: 'Click to select a user'
	String get clickToSelectAUser => 'Click to select a user';

	/// en: 'Load failed, click to retry'
	String get loadFailedClickToRetry => 'Load failed, click to retry';

	/// en: 'Load failed'
	String get loadFailed => 'Load failed';

	/// en: 'Click to retry'
	String get clickToRetry => 'Click to retry';

	/// en: 'No more conversations'
	String get noMoreConversations => 'No more conversations';
}

// Path: splash.errors
class TranslationsSplashErrorsEn {
	TranslationsSplashErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Initialization failed, please restart the app'
	String get initializationFailed => 'Initialization failed, please restart the app';
}

// Path: download.errors
class TranslationsDownloadErrorsEn {
	TranslationsDownloadErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Image model not found'
	String get imageModelNotFound => 'Image model not found';

	/// en: 'Download failed'
	String get downloadFailed => 'Download failed';

	/// en: 'Video info not found'
	String get videoInfoNotFound => 'Video info not found';

	/// en: 'Download task already exists'
	String get downloadTaskAlreadyExists => 'Download task already exists';

	/// en: 'The save path is already in use by another task'
	String get downloadTaskSavePathConflict => 'The save path is already in use by another task';

	/// en: 'Video already downloaded'
	String get videoAlreadyDownloaded => 'Video already downloaded';

	/// en: 'Add download task failed: ${errorInfo}'
	String downloadFailedForMessage({required Object errorInfo}) => 'Add download task failed: ${errorInfo}';

	/// en: 'User paused download'
	String get userPausedDownload => 'User paused download';

	/// en: 'Unknown'
	String get unknown => 'Unknown';

	/// en: 'File system error: ${errorInfo}'
	String fileSystemError({required Object errorInfo}) => 'File system error: ${errorInfo}';

	/// en: 'Unknown error: ${errorInfo}'
	String unknownError({required Object errorInfo}) => 'Unknown error: ${errorInfo}';

	/// en: 'Failed to write file: ${errorInfo}'
	String writeFileFailedForMessage({required Object errorInfo}) => 'Failed to write file: ${errorInfo}';

	/// en: 'Connection timeout'
	String get connectionTimeout => 'Connection timeout';

	/// en: 'Send timeout'
	String get sendTimeout => 'Send timeout';

	/// en: 'Receive timeout'
	String get receiveTimeout => 'Receive timeout';

	/// en: 'Server error: ${errorInfo}'
	String serverError({required Object errorInfo}) => 'Server error: ${errorInfo}';

	/// en: 'Unknown network error'
	String get unknownNetworkError => 'Unknown network error';

	/// en: 'SSL handshake failed, please check your network'
	String get sslHandshakeFailed => 'SSL handshake failed, please check your network';

	/// en: 'Connection failed, please check your network'
	String get connectionFailed => 'Connection failed, please check your network';

	/// en: 'Download service is closing'
	String get serviceIsClosing => 'Download service is closing';

	/// en: 'Partial content download failed'
	String get partialDownloadFailed => 'Partial content download failed';

	/// en: 'No download task'
	String get noDownloadTask => 'No download task';

	/// en: 'Task not found or data error'
	String get taskNotFoundOrDataError => 'Task not found or data error';

	/// en: 'File not found'
	String get fileNotFound => 'File not found';

	/// en: 'Failed to open folder'
	String get openFolderFailed => 'Failed to open folder';

	/// en: 'Failed to copy download URL'
	String get copyDownloadUrlFailed => 'Failed to copy download URL';

	/// en: 'Failed to open folder: ${message}'
	String openFolderFailedWithMessage({required Object message}) => 'Failed to open folder: ${message}';

	/// en: 'Directory not found'
	String get directoryNotFound => 'Directory not found';

	/// en: 'Copy failed'
	String get copyFailed => 'Copy failed';

	/// en: 'Failed to open file'
	String get openFileFailed => 'Failed to open file';

	/// en: 'Failed to open file: ${message}'
	String openFileFailedWithMessage({required Object message}) => 'Failed to open file: ${message}';

	/// en: 'Failed to play locally'
	String get playLocallyFailed => 'Failed to play locally';

	/// en: 'Failed to play locally: ${message}'
	String playLocallyFailedWithMessage({required Object message}) => 'Failed to play locally: ${message}';

	/// en: 'No download source'
	String get noDownloadSource => 'No download source';

	/// en: 'No download source, please wait for information loading to be completed and try again'
	String get noDownloadSourceNowPleaseWaitInfoLoaded => 'No download source, please wait for information loading to be completed and try again';

	/// en: 'No active download task'
	String get noActiveDownloadTask => 'No active download task';

	/// en: 'No failed download task'
	String get noFailedDownloadTask => 'No failed download task';

	/// en: 'No completed download task'
	String get noCompletedDownloadTask => 'No completed download task';

	/// en: 'Task already completed, do not add again'
	String get taskAlreadyCompletedDoNotAdd => 'Task already completed, do not add again';

	/// en: 'Link expired, trying to get new download link'
	String get linkExpiredTryAgain => 'Link expired, trying to get new download link';

	/// en: 'Link expired, trying to get new download link success'
	String get linkExpiredTryAgainSuccess => 'Link expired, trying to get new download link success';

	/// en: 'Link expired, trying to get new download link failed'
	String get linkExpiredTryAgainFailed => 'Link expired, trying to get new download link failed';

	/// en: 'Task deleted'
	String get taskDeleted => 'Task deleted';

	/// en: 'Unsupported image format: ${format}'
	String unsupportedImageFormat({required Object format}) => 'Unsupported image format: ${format}';

	/// en: 'Failed to delete file, possibly because the file is being used by another process'
	String get deleteFileError => 'Failed to delete file, possibly because the file is being used by another process';

	/// en: 'Failed to delete task'
	String get deleteTaskError => 'Failed to delete task';

	/// en: 'Failed to refresh video task'
	String get canNotRefreshVideoTask => 'Failed to refresh video task';

	/// en: 'This video was deleted or no longer exists, so the download link cannot be refreshed'
	String get videoRemovedCanNotRefresh => 'This video was deleted or no longer exists, so the download link cannot be refreshed';

	/// en: 'This video is not accessible, it may be private or you may need to sign in again'
	String get videoInaccessibleCanNotRefresh => 'This video is not accessible, it may be private or you may need to sign in again';

	/// en: 'This quality is no longer offered, please add the download again'
	String get videoQualityGone => 'This quality is no longer offered, please add the download again';

	/// en: 'Network error, the download link cannot be refreshed right now, please try again later'
	String get refreshLinkNetworkFailed => 'Network error, the download link cannot be refreshed right now, please try again later';

	/// en: 'Task already processing'
	String get taskAlreadyProcessing => 'Task already processing';

	/// en: 'Task not found'
	String get taskNotFound => 'Task not found';

	/// en: 'Failed to load tasks'
	String get failedToLoadTasks => 'Failed to load tasks';

	/// en: 'Partial download failed: ${message}'
	String partialDownloadFailedWithMessage({required Object message}) => 'Partial download failed: ${message}';

	/// en: 'Unsupported image format: ${extension}, you can try to download it to your device to view it'
	String unsupportedImageFormatWithMessage({required Object extension}) => 'Unsupported image format: ${extension}, you can try to download it to your device to view it';

	/// en: 'Image load failed'
	String get imageLoadFailed => 'Image load failed';

	/// en: 'Please try using other viewers to open'
	String get pleaseTryOtherViewer => 'Please try using other viewers to open';
}

// Path: download.timeline
class TranslationsDownloadTimelineEn {
	TranslationsDownloadTimelineEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Today'
	String get today => 'Today';

	/// en: 'Yesterday'
	String get yesterday => 'Yesterday';

	/// en: 'This week'
	String get thisWeek => 'This week';

	/// en: 'This month'
	String get thisMonth => 'This month';
}

// Path: download.errorTypes
class TranslationsDownloadErrorTypesEn {
	TranslationsDownloadErrorTypesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Network problem, retry may help'
	String get network => 'Network problem, retry may help';

	/// en: 'Rejected by server, you may need to sign in again'
	String get serverRejected => 'Rejected by server, you may need to sign in again';

	/// en: 'Resource is gone or was deleted'
	String get notFound => 'Resource is gone or was deleted';

	/// en: 'Not enough storage space'
	String get diskFull => 'Not enough storage space';

	/// en: 'File is in use by another program'
	String get fileInUse => 'File is in use by another program';

	/// en: 'No write permission'
	String get permission => 'No write permission';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';

	/// en: 'Unknown error'
	String get unknown => 'Unknown error';
}

// Path: download.restoredPaused
class TranslationsDownloadRestoredPausedEn {
	TranslationsDownloadRestoredPausedEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '${num} unfinished tasks from last session were paused'
	String banner({required Object num}) => '${num} unfinished tasks from last session were paused';

	/// en: 'Resume all'
	String get resume => 'Resume all';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';
}

// Path: download.actions
class TranslationsDownloadActionsEn {
	TranslationsDownloadActionsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Open'
	String get open => 'Open';

	/// en: 'Play'
	String get play => 'Play';

	/// en: 'Open with another app'
	String get openWith => 'Open with another app';

	/// en: 'Download again'
	String get redownload => 'Download again';

	/// en: 'Move files to…'
	String get relocate => 'Move files to…';

	/// en: 'Categorize…'
	String get categorize => 'Categorize…';

	/// en: 'View online page'
	String get viewOnline => 'View online page';

	/// en: 'Delete…'
	String get delete => 'Delete…';

	/// en: 'Started downloading ${count} items again'
	String redownloadStarted({required Object count}) => 'Started downloading ${count} items again';

	/// en: 'Nothing to download again'
	String get redownloadNone => 'Nothing to download again';

	/// en: 'Delete ${count} downloads?'
	String deleteTitle({required Object count}) => 'Delete ${count} downloads?';

	/// en: '${count} items · ${size}'
	String deleteSummary({required Object count, required Object size}) => '${count} items · ${size}';

	/// en: '${count} items'
	String deleteSummaryNoSize({required Object count}) => '${count} items';

	/// en: 'Size of ${count} galleries not included'
	String deleteGalleryNote({required Object count}) => 'Size of ${count} galleries not included';

	/// en: 'Also delete files from disk'
	String get deleteFiles => 'Also delete files from disk';

	/// en: 'When off, only the list entries are removed and the files stay where they are'
	String get deleteFilesDesc => 'When off, only the list entries are removed and the files stay where they are';

	/// en: 'The files are already gone; only the entries will be removed'
	String get deleteFilesAllMissing => 'The files are already gone; only the entries will be removed';

	/// en: 'Deleted ${count} items'
	String deleteDone({required Object count}) => 'Deleted ${count} items';

	/// en: 'Could not delete the files of ${failed} items (they may be in use); their entries were kept'
	String deletePartial({required Object failed}) => 'Could not delete the files of ${failed} items (they may be in use); their entries were kept';

	/// en: 'Remove entries anyway'
	String get removeRecordAnyway => 'Remove entries anyway';

	/// en: 'File is missing'
	String get fileMissing => 'File is missing';

	/// en: 'File not found right now, it may still be recoverable'
	String get filePending => 'File not found right now, it may still be recoverable';

	/// en: 'In progress'
	String get statusActive => 'In progress';

	/// en: 'Completed'
	String get statusCompleted => 'Completed';

	/// en: 'Needs attention'
	String get needsAttention => 'Needs attention';

	/// en: 'Needs attention · ${count}'
	String needsAttentionCount({required Object count}) => 'Needs attention · ${count}';

	/// en: 'Organize'
	String get organize => 'Organize';

	/// en: 'Check file integrity…'
	String get checkIntegrity => 'Check file integrity…';

	/// en: 'Move to current download folder…'
	String get migrateToCurrent => 'Move to current download folder…';

	/// en: 'Everything is already in the current download folder'
	String get migrateNone => 'Everything is already in the current download folder';
}

// Path: download.notice
class TranslationsDownloadNoticeEn {
	TranslationsDownloadNoticeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: '${count} downloads failed'
	String failed({required Object count}) => '${count} downloads failed';

	/// en: 'Retry all'
	String get retryAll => 'Retry all';

	/// en: 'View'
	String get view => 'View';

	/// en: 'Files of ${count} downloaded items are missing'
	String missing({required Object count}) => 'Files of ${count} downloaded items are missing';

	/// en: 'Handle…'
	String get handle => 'Handle…';

	/// en: '${count} items are still in the old download folder'
	String outside({required Object count}) => '${count} items are still in the old download folder';

	/// en: 'Move'
	String get migrate => 'Move';

	/// en: 'Dismiss'
	String get dismiss => 'Dismiss';
}

// Path: download.deleteByDate
class TranslationsDownloadDeleteByDateEn {
	TranslationsDownloadDeleteByDateEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Delete by date'
	String get menuTitle => 'Delete by date';

	/// en: 'Delete by date'
	String get dialogTitle => 'Delete by date';

	/// en: 'Delete download tasks in bulk by creation date. Tasks whose files are in use are skipped; tasks whose files no longer exist are cleaned up.'
	String get description => 'Delete download tasks in bulk by creation date. Tasks whose files are in use are skipped; tasks whose files no longer exist are cleaned up.';

	/// en: 'Date range'
	String get modeRange => 'Date range';

	/// en: 'Older than'
	String get modeDays => 'Older than';

	/// en: 'Start date'
	String get startDate => 'Start date';

	/// en: 'End date'
	String get endDate => 'End date';

	/// en: 'Not set'
	String get notSet => 'Not set';

	/// en: 'days'
	String get daysUnit => 'days';

	/// en: 'Delete tasks created more than ${days} day(s) ago'
	String olderThanDaysHint({required Object days}) => 'Delete tasks created more than ${days} day(s) ago';

	/// en: 'No tasks match the selected condition'
	String get noMatch => 'No tasks match the selected condition';

	/// en: 'Start date must be on or before end date'
	String get invalidRange => 'Start date must be on or before end date';

	/// en: 'Confirm deletion'
	String get confirmTitle => 'Confirm deletion';

	/// en: 'Delete ${count} download task(s) and their files? This cannot be undone.'
	String confirmContent({required Object count}) => 'Delete ${count} download task(s) and their files? This cannot be undone.';

	/// en: 'Deleting ${done}/${total}…'
	String deleting({required Object done, required Object total}) => 'Deleting ${done}/${total}…';

	/// en: 'Deleted ${count} task(s)'
	String resultSuccess({required Object count}) => 'Deleted ${count} task(s)';

	/// en: 'Deleted ${deleted} task(s); ${skipped} skipped (in use)'
	String resultPartial({required Object deleted, required Object skipped}) => 'Deleted ${deleted} task(s); ${skipped} skipped (in use)';
}

// Path: download.relocation
class TranslationsDownloadRelocationEn {
	TranslationsDownloadRelocationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Move files'
	String get moveFiles => 'Move files';

	/// en: 'Move files…'
	String get moveFilesEllipsis => 'Move files…';

	/// en: 'Move files to'
	String get chooseDestination => 'Move files to';

	/// en: 'Current download folder'
	String get currentDownloadDir => 'Current download folder';

	/// en: 'Choose another folder…'
	String get otherFolder => 'Choose another folder…';

	/// en: 'Folders can't be picked on this device. Downloads stay in the app's own folder.'
	String get pickerUnsupported => 'Folders can\'t be picked on this device. Downloads stay in the app\'s own folder.';

	/// en: 'Checking files…'
	String get planning => 'Checking files…';

	/// en: 'Move files?'
	String get confirmTitle => 'Move files?';

	/// en: 'Files are moved on disk. Watch progress, VR settings and favorites move with them.'
	String get confirmNote => 'Files are moved on disk. Watch progress, VR settings and favorites move with them.';

	/// en: 'Nothing in the selection can be moved. See the reason for each item below.'
	String get nothingToMove => 'Nothing in the selection can be moved. See the reason for each item below.';

	/// en: 'Move'
	String get move => 'Move';

	/// en: 'Moving ${done}/${total}'
	String moving({required Object done, required Object total}) => 'Moving ${done}/${total}';

	/// en: 'Stop'
	String get stop => 'Stop';

	/// en: 'Stopping after the current item…'
	String get stopping => 'Stopping after the current item…';

	/// en: 'Move finished'
	String get resultTitle => 'Move finished';

	/// en: '${count} item(s) moved'
	String resultMoved({required Object count}) => '${count} item(s) moved';

	/// en: 'Stopped. Items already moved are complete.'
	String get cancelled => 'Stopped. Items already moved are complete.';

	/// en: 'Another move is already in progress'
	String get alreadyRunning => 'Another move is already in progress';

	/// en: 'Destination'
	String get destination => 'Destination';

	/// en: 'To move'
	String get statMove => 'To move';

	/// en: 'Skipped'
	String get statSkip => 'Skipped';

	/// en: 'Renamed'
	String get statRenamed => 'Renamed';

	/// en: 'Moved'
	String get statMoved => 'Moved';

	/// en: 'Not moved'
	String get statFailed => 'Not moved';

	/// en: 'Left behind'
	String get statLeftover => 'Left behind';

	/// en: 'Will be moved'
	String get sectionMove => 'Will be moved';

	/// en: 'Will be skipped'
	String get sectionSkip => 'Will be skipped';

	/// en: 'Moved'
	String get sectionMoved => 'Moved';

	/// en: 'Not moved (left where it was)'
	String get sectionFailed => 'Not moved (left where it was)';

	/// en: 'Old folders not fully removed'
	String get sectionLeftover => 'Old folders not fully removed';

	/// en: 'The copy at the new location is complete. These leftovers can be deleted.'
	String get leftoverHint => 'The copy at the new location is complete. These leftovers can be deleted.';

	/// en: 'From'
	String get from => 'From';

	/// en: 'To'
	String get to => 'To';

	/// en: 'Name taken, will be saved as "${name}"'
	String renamedBadge({required Object name}) => 'Name taken, will be saved as "${name}"';

	/// en: 'Show paths'
	String get showPaths => 'Show paths';

	/// en: 'Hide paths'
	String get hidePaths => 'Hide paths';

	/// en: 'Show in folder'
	String get revealInFolder => 'Show in folder';

	/// en: 'Copy path'
	String get copyPath => 'Copy path';

	/// en: 'Path copied'
	String get pathCopied => 'Path copied';

	/// en: 'downloading, ${percent}%'
	String stateDownloading({required Object percent}) => 'downloading, ${percent}%';

	/// en: 'waiting to download'
	String get statePending => 'waiting to download';

	/// en: 'paused at ${percent}%'
	String statePaused({required Object percent}) => 'paused at ${percent}%';

	/// en: 'download failed'
	String get stateFailed => 'download failed';

	/// en: 'Already in this folder'
	String get skipAlreadyThere => 'Already in this folder';

	/// en: 'The destination is inside this gallery's own folder'
	String get skipInsideSource => 'The destination is inside this gallery\'s own folder';

	/// en: 'Busy with another operation (deleting or moving)'
	String get reasonBusy => 'Busy with another operation (deleting or moving)';

	/// en: 'The file is in use (for example, playing), so it couldn't be removed from the old location. Nothing was changed.'
	String get reasonSourceLocked => 'The file is in use (for example, playing), so it couldn\'t be removed from the old location. Nothing was changed.';

	/// en: 'The destination ran out of space. The rest of the batch was stopped.'
	String get reasonNoSpace => 'The destination ran out of space. The rest of the batch was stopped.';

	/// en: 'The copy didn't match the original's size. The copy was discarded.'
	String get reasonVerifyFailed => 'The copy didn\'t match the original\'s size. The copy was discarded.';

	/// en: 'Couldn't read or write the file. Nothing was changed.'
	String get reasonIoError => 'Couldn\'t read or write the file. Nothing was changed.';

	/// en: 'System message: ${message}'
	String systemMessage({required Object message}) => 'System message: ${message}';

	/// en: '${count} downloaded item(s) are outside this folder'
	String outsideTitle({required Object count}) => '${count} downloaded item(s) are outside this folder';

	/// en: 'They still play where they are. Move them here to keep everything together.'
	String get outsideSubtitle => 'They still play where they are. Move them here to keep everything together.';

	/// en: 'Move here'
	String get moveHere => 'Move here';

	/// en: 'Files not found'
	String get missingTitle => 'Files not found';

	/// en: 'Recorded location'
	String get recordedLocation => 'Recorded location';

	/// en: 'still exists'
	String get legendExists => 'still exists';

	/// en: 'missing'
	String get legendMissing => 'missing';

	/// en: 'Storage "${volume}" is not available. The SD card or external drive may not be connected.'
	String diagVolume({required Object volume}) => 'Storage "${volume}" is not available. The SD card or external drive may not be connected.';

	/// en: 'storage "${volume}" not connected'
	String diagVolumeShort({required Object volume}) => 'storage "${volume}" not connected';

	/// en: 'After an app update, the system moved the app's storage. The file is still here:'
	String get diagContainer => 'After an app update, the system moved the app\'s storage. The file is still here:';

	/// en: 'app storage moved after update'
	String get diagContainerShort => 'app storage moved after update';

	/// en: 'The app doesn't have permission to read this location. Grant "All files access" and check again.'
	String get diagNoAccess => 'The app doesn\'t have permission to read this location. Grant "All files access" and check again.';

	/// en: 'no permission to read this location'
	String get diagNoAccessShort => 'no permission to read this location';

	/// en: 'The folder "${folder}" no longer exists.'
	String diagFolder({required Object folder}) => 'The folder "${folder}" no longer exists.';

	/// en: 'folder "${folder}" no longer exists'
	String diagFolderShort({required Object folder}) => 'folder "${folder}" no longer exists';

	/// en: 'The folder is still there, but "${name}" isn't in it.'
	String diagFile({required Object name}) => 'The folder is still there, but "${name}" isn\'t in it.';

	/// en: 'not found in its folder'
	String get diagFileShort => 'not found in its folder';

	/// en: 'Found something in that folder that looks like it (maybe renamed):'
	String get diagCandidates => 'Found something in that folder that looks like it (maybe renamed):';

	/// en: 'Nothing with the same size was found in that folder.'
	String get diagNoCandidates => 'Nothing with the same size was found in that folder.';

	/// en: 'Use this'
	String get useThis => 'Use this';

	/// en: 'Fix path'
	String get fixPath => 'Fix path';

	/// en: 'Check again'
	String get checkAgain => 'Check again';

	/// en: 'Grant permission'
	String get grantPermission => 'Grant permission';

	/// en: 'Find in another folder…'
	String get locate => 'Find in another folder…';

	/// en: 'Delete record'
	String get deleteRecord => 'Delete record';

	/// en: 'This download's files aren't in that folder'
	String get locateNotFound => 'This download\'s files aren\'t in that folder';

	/// en: 'Found. The record now points to the new location.'
	String get located => 'Found. The record now points to the new location.';

	/// en: 'Still not found'
	String get stillMissing => 'Still not found';

	/// en: 'Downloaded ${date}'
	String downloadedOn({required Object date}) => 'Downloaded ${date}';

	/// en: '${count} images'
	String galleryImages({required Object count}) => '${count} images';

	/// en: 'Downloading ${percent}%: paused first, the downloaded part moves too, then continues'
	String unfinishedDownloading({required Object percent}) => 'Downloading ${percent}%: paused first, the downloaded part moves too, then continues';

	/// en: 'Waiting to download: re-queued after the move'
	String get unfinishedPending => 'Waiting to download: re-queued after the move';

	/// en: 'Paused at ${percent}%: the downloaded part moves too, stays paused'
	String unfinishedPaused({required Object percent}) => 'Paused at ${percent}%: the downloaded part moves too, stays paused';

	/// en: 'Download failed: the downloaded part moves too'
	String get unfinishedFailed => 'Download failed: the downloaded part moves too';

	/// en: 'Nothing downloaded yet, only the save location changes'
	String get noDataYet => 'Nothing downloaded yet, only the save location changes';

	/// en: '${count} item(s) with missing files'
	String missingGroup({required Object count}) => '${count} item(s) with missing files';

	/// en: 'Leave as is'
	String get missingSkip => 'Leave as is';

	/// en: 'Re-download to the destination'
	String get missingRedownload => 'Re-download to the destination';

	/// en: 'Remove records'
	String get missingRemove => 'Remove records';

	/// en: '${count} of them are on storage that isnt connected and wont be removed'
	String missingRemoveVolumeNote({required Object count}) => '${count} of them are on storage that isnt connected and wont be removed';

	/// en: '${count} failed download(s)'
	String failedGroup({required Object count}) => '${count} failed download(s)';

	/// en: 'Just move'
	String get failedMoveOnly => 'Just move';

	/// en: 'Move, then re-download'
	String get failedMoveAndRetry => 'Move, then re-download';

	/// en: 'Remove tasks'
	String get failedRemove => 'Remove tasks';

	/// en: 'Their partially downloaded files are deleted too'
	String get failedRemoveNote => 'Their partially downloaded files are deleted too';

	/// en: 'Apply'
	String get execute => 'Apply';

	/// en: 'Will be re-downloaded to the destination'
	String get actionWillRedownload => 'Will be re-downloaded to the destination';

	/// en: 'This record will be removed'
	String get actionWillRemove => 'This record will be removed';

	/// en: 'Storage not connected, will be kept'
	String get actionWillKeep => 'Storage not connected, will be kept';

	/// en: 'Re-downloaded after the move'
	String get actionWillRetry => 'Re-downloaded after the move';

	/// en: 'This task will be removed'
	String get actionWillRemoveTask => 'This task will be removed';

	/// en: 'Re-download'
	String get statRedownload => 'Re-download';

	/// en: 'Removed'
	String get statRemoved => 'Removed';

	/// en: 'Re-download started'
	String get sectionRedownloaded => 'Re-download started';

	/// en: 'Couldnt start re-download'
	String get sectionRedownloadFailed => 'Couldnt start re-download';

	/// en: 'Usually the download link is no longer valid (the work was deleted or made private). You can retry later from the download list.'
	String get redownloadFailedHint => 'Usually the download link is no longer valid (the work was deleted or made private). You can retry later from the download list.';

	/// en: 'Removed'
	String get sectionRemoved => 'Removed';

	/// en: 'Kept (storage not connected)'
	String get sectionKept => 'Kept (storage not connected)';

	/// en: 'Re-download'
	String get redownload => 'Re-download';

	/// en: 'Re-download started'
	String get redownloadStarted => 'Re-download started';

	/// en: 'Couldnt start re-download'
	String get redownloadNotStarted => 'Couldnt start re-download';

	/// en: 'a file with the same size is in its folder, maybe renamed'
	String get diagFileShortWithCandidates => 'a file with the same size is in its folder, maybe renamed';

	/// en: 'Clean up broken records…'
	String get cleanupMenu => 'Clean up broken records…';

	/// en: 'Checking ${done}/${total}'
	String cleanupScanning({required Object done, required Object total}) => 'Checking ${done}/${total}';

	/// en: 'Clean up broken records'
	String get cleanupTitle => 'Clean up broken records';

	/// en: 'Checked ${count} completed download(s). All files are there.'
	String cleanupNone({required Object count}) => 'Checked ${count} completed download(s). All files are there.';

	/// en: 'Checked'
	String get statChecked => 'Checked';

	/// en: 'Missing'
	String get statMissing => 'Missing';

	/// en: 'Keep'
	String get statKeep => 'Keep';

	/// en: 'Files are gone'
	String get cleanupGroupGone => 'Files are gone';

	/// en: 'May still be recoverable'
	String get cleanupGroupRecoverable => 'May still be recoverable';

	/// en: 'Storage not connected, no permission, or maybe renamed. Not selected by default. Open an item to see details and recover it.'
	String get cleanupRecoverableHint => 'Storage not connected, no permission, or maybe renamed. Not selected by default. Open an item to see details and recover it.';

	/// en: 'Select all'
	String get selectAll => 'Select all';

	/// en: 'Select none'
	String get selectNone => 'Select none';

	/// en: 'Remove selected (${count})'
	String removeSelected({required Object count}) => 'Remove selected (${count})';

	/// en: 'Re-download selected (${count})'
	String redownloadSelected({required Object count}) => 'Re-download selected (${count})';

	/// en: 'Processing ${done}/${total}'
	String processing({required Object done, required Object total}) => 'Processing ${done}/${total}';

	/// en: '${count} record(s) removed'
	String cleanupRemoved({required Object count}) => '${count} record(s) removed';

	/// en: 'Re-download started for ${count} item(s)'
	String cleanupRedownloaded({required Object count}) => 'Re-download started for ${count} item(s)';

	/// en: 'Details'
	String get tapForDetail => 'Details';

	/// en: 'Couldnt delete the record. Try again later.'
	String get deleteRecordFailed => 'Couldnt delete the record. Try again later.';

	/// en: 'Not processed (stopped, left as is)'
	String get sectionNotAttempted => 'Not processed (stopped, left as is)';

	/// en: 'Stopped because of an error: ${message}. Items already moved are complete.'
	String unexpectedError({required Object message}) => 'Stopped because of an error: ${message}. Items already moved are complete.';
}

// Path: download.category
class TranslationsDownloadCategoryEn {
	TranslationsDownloadCategoryEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Manage categories'
	String get manageTitle => 'Manage categories';

	/// en: 'Categories'
	String get label => 'Categories';

	/// en: 'Uncategorized'
	String get uncategorized => 'Uncategorized';

	/// en: 'Manage'
	String get manage => 'Manage';

	/// en: 'New'
	String get createShortcut => 'New';

	/// en: 'New category name'
	String get newCategoryHint => 'New category name';

	/// en: 'Category created'
	String get createSuccess => 'Category created';

	/// en: 'Failed to create category'
	String get createFailed => 'Failed to create category';

	/// en: 'Category name cannot be empty'
	String get nameEmpty => 'Category name cannot be empty';

	/// en: 'No categories yet. Create one to organize your downloads.'
	String get emptyHint => 'No categories yet. Create one to organize your downloads.';

	/// en: 'Move to category'
	String get moveTo => 'Move to category';

	/// en: 'Move ${count} item(s) to…'
	String moveToWithCount({required Object count}) => 'Move ${count} item(s) to…';

	/// en: 'Moved to ${title}'
	String moveSuccess({required Object title}) => 'Moved to ${title}';

	/// en: 'Moved to Uncategorized'
	String get moveToUncategorizedSuccess => 'Moved to Uncategorized';

	/// en: 'Failed to move'
	String get moveFailed => 'Failed to move';

	/// en: 'Rename category'
	String get renameTitle => 'Rename category';

	/// en: 'Enter category name'
	String get renameHint => 'Enter category name';

	/// en: 'Category renamed'
	String get renameSuccess => 'Category renamed';

	/// en: 'Failed to rename category'
	String get renameFailed => 'Failed to rename category';

	/// en: 'Delete category'
	String get deleteTitle => 'Delete category';

	/// en: 'Delete the category "${title}"? The ${count} items in it move to Uncategorized. No files are deleted.'
	String deleteConfirm({required Object title, required Object count}) => 'Delete the category "${title}"? The ${count} items in it move to Uncategorized. No files are deleted.';

	/// en: 'Category deleted'
	String get deleteSuccess => 'Category deleted';

	/// en: 'Failed to delete category'
	String get deleteFailed => 'Failed to delete category';
}

// Path: download.location
class TranslationsDownloadLocationEn {
	TranslationsDownloadLocationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Save location'
	String get sectionTitle => 'Save location';

	/// en: 'Download behavior'
	String get behaviorSection => 'Download behavior';

	/// en: 'File naming'
	String get namingSection => 'File naming';

	/// en: 'Advanced'
	String get advancedSection => 'Advanced';

	/// en: 'Write diagnostics and other tools'
	String get advancedSubtitle => 'Write diagnostics and other tools';

	/// en: 'Internal storage'
	String get volumeInternal => 'Internal storage';

	/// en: 'SD card'
	String get volumeSdCard => 'SD card';

	/// en: 'External drive'
	String get volumeExternalDrive => 'External drive';

	/// en: 'App-only storage'
	String get appSpace => 'App-only storage';

	/// en: 'Downloads'
	String get downloadsFolder => 'Downloads';

	/// en: 'Ask every time'
	String get askEveryTime => 'Ask every time';

	/// en: 'Choose where to save for each download. Batch downloads go to ${location}'
	String askEveryTimeDesc({required Object location}) => 'Choose where to save for each download. Batch downloads go to ${location}';

	/// en: 'Download started. Files are saved to "${location}". You can change this in download settings'
	String firstDownloadNotice({required Object location}) => 'Download started. Files are saved to "${location}". You can change this in download settings';

	/// en: '${size} free'
	String freeSpace({required Object size}) => '${size} free';

	/// en: 'Writable'
	String get statusWritable => 'Writable';

	/// en: 'Needs permission'
	String get statusNeedsPermission => 'Needs permission';

	/// en: 'Temporarily redirected'
	String get statusFallback => 'Temporarily redirected';

	/// en: 'Low space'
	String get statusLowSpace => 'Low space';

	/// en: 'Checking'
	String get statusChecking => 'Checking';

	/// en: 'Grant'
	String get grant => 'Grant';

	/// en: 'Fix'
	String get fix => 'Fix';

	/// en: 'Change location'
	String get changeLocation => 'Change location';

	/// en: 'Open in file manager'
	String get openInFileManager => 'Open in file manager';

	/// en: 'More'
	String get moreActions => 'More';

	/// en: 'Copy path'
	String get copyPath => 'Copy path';

	/// en: 'Path copied'
	String get pathCopied => 'Path copied';

	/// en: 'Enter path manually (advanced)'
	String get manualInput => 'Enter path manually (advanced)';

	/// en: 'Restore default'
	String get restoreDefault => 'Restore default';

	/// en: 'Run diagnostics'
	String get runDiagnostics => 'Run diagnostics';

	/// en: 'Restored the default location'
	String get restoredDefault => 'Restored the default location';

	/// en: 'Choose download location'
	String get sheetTitle => 'Choose download location';

	/// en: 'Choose another folder…'
	String get chooseOtherFolder => 'Choose another folder…';

	/// en: 'Pick one with the system file picker'
	String get chooseOtherFolderDesc => 'Pick one with the system file picker';

	/// en: 'Recommended · no permission needed'
	String get optionRecommendedDesc => 'Recommended · no permission needed';

	/// en: 'Recommended · needs storage permission'
	String get optionRecommendedLegacyDesc => 'Recommended · needs storage permission';

	/// en: 'Deleted on uninstall · hidden from the gallery'
	String get optionAppPrivateDesc => 'Deleted on uninstall · hidden from the gallery';

	/// en: 'Needs "All files access"'
	String get optionRemovableDesc => 'Needs "All files access"';

	/// en: 'Recommended · your Downloads folder'
	String get optionDesktopDownloadsDesc => 'Recommended · your Downloads folder';

	/// en: 'Pick a folder for each download'
	String get optionAskEveryTimeDesc => 'Pick a folder for each download';

	/// en: 'Current'
	String get current => 'Current';

	/// en: 'Your last download was temporarily saved to app storage because the chosen folder could not be used.'
	String get fallbackBanner => 'Your last download was temporarily saved to app storage because the chosen folder could not be used.';

	/// en: 'storage permission is missing'
	String get fallbackReasonPermission => 'storage permission is missing';

	/// en: 'the storage device is not connected'
	String get fallbackReasonVolumeMissing => 'the storage device is not connected';

	/// en: 'the folder could not be created'
	String get fallbackReasonCannotCreate => 'the folder could not be created';

	/// en: 'the folder cannot be written to'
	String get fallbackReasonNotWritable => 'the folder cannot be written to';

	/// en: 'Temporarily redirected: ${reason}'
	String fallbackDetail({required Object reason}) => 'Temporarily redirected: ${reason}';

	/// en: 'This location belongs to a cloud drive or another app and cannot be written to directly. Choose a folder on your device storage or SD card.'
	String get errorUnresolvable => 'This location belongs to a cloud drive or another app and cannot be written to directly. Choose a folder on your device storage or SD card.';

	/// en: 'This folder cannot be written to (read-only, protected by the system, or disconnected). The location was not changed.'
	String get errorNotWritable => 'This folder cannot be written to (read-only, protected by the system, or disconnected). The location was not changed.';

	/// en: 'This storage device cannot be found (removed or not connected). The location was not changed.'
	String get errorVolumeMissing => 'This storage device cannot be found (removed or not connected). The location was not changed.';

	/// en: 'Permission needed'
	String get permissionTitle => 'Permission needed';

	/// en: 'Writing to this folder needs "All files access". If you'd rather not allow that, use "Downloads › LoveIwara" instead.'
	String get permissionAllFiles => 'Writing to this folder needs "All files access". If you\'d rather not allow that, use "Downloads › LoveIwara" instead.';

	/// en: 'Writing to this folder needs the storage permission. If you'd rather not allow that, use app-only storage instead.'
	String get permissionLegacy => 'Writing to this folder needs the storage permission. If you\'d rather not allow that, use app-only storage instead.';

	/// en: 'Use Downloads › LoveIwara'
	String get useDownloadsInstead => 'Use Downloads › LoveIwara';

	/// en: 'Use app-only storage'
	String get useAppSpaceInstead => 'Use app-only storage';

	/// en: 'Grant'
	String get goToSettings => 'Grant';

	/// en: 'Permission was not granted. The location was not changed.'
	String get permissionDenied => 'Permission was not granted. The location was not changed.';

	/// en: 'Checking this location…'
	String get checking => 'Checking this location…';

	/// en: 'Use this location?'
	String get confirmTitle => 'Use this location?';

	/// en: '${size} free'
	String confirmFree({required Object size}) => '${size} free';

	/// en: '${count} downloaded item(s) stay in the old location'
	String confirmOutside({required Object count}) => '${count} downloaded item(s) stay in the old location';

	/// en: 'New downloads will be saved here. What about the ones you already have?'
	String get confirmOutsideDesc => 'New downloads will be saved here. What about the ones you already have?';

	/// en: 'Move them here'
	String get moveThem => 'Move them here';

	/// en: 'Keep them where they are'
	String get keepThem => 'Keep them where they are';

	/// en: 'Decide later'
	String get decideLater => 'Decide later';

	/// en: 'Use this location'
	String get useThisLocation => 'Use this location';

	/// en: 'Download location changed'
	String get locationChanged => 'Download location changed';

	/// en: 'Enter path manually'
	String get manualTitle => 'Enter path manually';

	/// en: 'Folder path'
	String get manualLabel => 'Folder path';

	/// en: 'e.g. /storage/emulated/0/Download/LoveIwara'
	String get manualHint => 'e.g. /storage/emulated/0/Download/LoveIwara';

	/// en: 'Check and use'
	String get manualSubmit => 'Check and use';

	/// en: 'Enter a path'
	String get manualEmpty => 'Enter a path';

	/// en: 'Enter a full absolute path'
	String get manualNotAbsolute => 'Enter a full absolute path';

	/// en: 'This location still cannot be used. Choose another one.'
	String get fixStillFailing => 'This location still cannot be used. Choose another one.';

	/// en: 'The location works again'
	String get fixed => 'The location works again';
}

// Path: download.batchDownload
class TranslationsDownloadBatchDownloadEn {
	TranslationsDownloadBatchDownloadEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Batch Download'
	String get title => 'Batch Download';

	/// en: 'A task is already running, please wait.'
	String get downloadTaskAlreadyRunning => 'A task is already running, please wait.';

	/// en: 'User cancelled'
	String get userCancelled => 'User cancelled';

	/// en: 'Failed to get video information'
	String get failedToGetVideoInfo => 'Failed to get video information';

	/// en: 'Failed to get video source'
	String get failedToGetVideoSource => 'Failed to get video source';

	/// en: 'Failed to get gallery information'
	String get failedToGetGalleryInfo => 'Failed to get gallery information';

	/// en: 'Gallery has no images'
	String get galleryNoImages => 'Gallery has no images';

	/// en: 'Failed to get save path'
	String get failedToGetSavePath => 'Failed to get save path';

	/// en: 'Batch download failed: ${exception}'
	String batchDownloadFailedWithException({required Object exception}) => 'Batch download failed: ${exception}';

	/// en: 'Select Quality'
	String get selectQuality => 'Select Quality';

	/// en: 'Downloading'
	String get downloading => 'Downloading';

	/// en: 'Download Result'
	String get downloadResult => 'Download Result';

	/// en: 'Selected ${count} video(s)'
	String selectedVideosCount({required Object count}) => 'Selected ${count} video(s)';

	/// en: 'Selected ${count} gallery(ies)'
	String selectedGalleriesCount({required Object count}) => 'Selected ${count} gallery(ies)';

	/// en: 'If the selected quality is unavailable, the best available quality will be used'
	String get qualityNote => 'If the selected quality is unavailable, the best available quality will be used';

	/// en: 'Processing ${current}/${total}'
	String progress({required Object current, required Object total}) => 'Processing ${current}/${total}';

	/// en: 'Queued'
	String get queued => 'Queued';

	/// en: 'Success'
	String get success => 'Success';

	/// en: 'Skipped'
	String get skipped => 'Skipped';

	/// en: 'Failed'
	String get failed => 'Failed';

	/// en: 'Failure Details'
	String get failureDetails => 'Failure Details';

	/// en: 'Private video'
	String get reasonPrivateVideo => 'Private video';

	/// en: 'Already exists'
	String get reasonAlreadyExists => 'Already exists';

	/// en: 'No download source'
	String get reasonNoSource => 'No download source';

	/// en: 'Cannot get save path'
	String get reasonNoSavePath => 'Cannot get save path';

	/// en: 'Other error'
	String get reasonOther => 'Other error';

	/// en: 'Start Download'
	String get startDownload => 'Start Download';
}

// Path: favorite.errors
class TranslationsFavoriteErrorsEn {
	TranslationsFavoriteErrorsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Add failed'
	String get addFailed => 'Add failed';

	/// en: 'Add success'
	String get addSuccess => 'Add success';

	/// en: 'Delete folder failed'
	String get deleteFolderFailed => 'Delete folder failed';

	/// en: 'Delete folder success'
	String get deleteFolderSuccess => 'Delete folder success';

	/// en: 'Folder name cannot be empty'
	String get folderNameCannotBeEmpty => 'Folder name cannot be empty';
}

// Path: translation.presetNames
class TranslationsTranslationPresetNamesEn {
	TranslationsTranslationPresetNamesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'OpenAI (GPT-4o / GPT-4.1)'
	String get openai => 'OpenAI (GPT-4o / GPT-4.1)';

	/// en: 'OpenAI Reasoning (o1 / o3 / o4)'
	String get openaiReasoning => 'OpenAI Reasoning (o1 / o3 / o4)';

	/// en: 'Anthropic Claude'
	String get anthropic => 'Anthropic Claude';

	/// en: 'Anthropic Claude Reasoning (extended thinking)'
	String get anthropicReasoning => 'Anthropic Claude Reasoning (extended thinking)';

	/// en: 'Google Gemini (native)'
	String get gemini => 'Google Gemini (native)';

	/// en: 'Google Gemini Reasoning (thinking)'
	String get geminiReasoning => 'Google Gemini Reasoning (thinking)';

	/// en: 'DeepSeek (deepseek-chat)'
	String get deepseek => 'DeepSeek (deepseek-chat)';

	/// en: 'DeepSeek Reasoning (deepseek-reasoner / R1)'
	String get deepseekReasoner => 'DeepSeek Reasoning (deepseek-reasoner / R1)';

	/// en: 'SiliconFlow'
	String get siliconflow => 'SiliconFlow';

	/// en: 'Zhipu GLM'
	String get zhipu => 'Zhipu GLM';
}

// Path: mediaPlayer.notice
class TranslationsMediaPlayerNoticeEn {
	TranslationsMediaPlayerNoticeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Playback notice: ${message}'
	String semanticsPrefix({required Object message}) => 'Playback notice: ${message}';

	/// en: 'Check your network; playback may stutter'
	String get networkUnstable => 'Check your network; playback may stutter';

	/// en: 'No sound available; the video keeps playing'
	String get audioTrackUnavailable => 'No sound available; the video keeps playing';

	/// en: 'Switched to software decoding; may use more power'
	String get hardwareDecodeFellBack => 'Switched to software decoding; may use more power';

	/// en: 'Try another quality; the picture may glitch'
	String get videoDecodeProblem => 'Try another quality; the picture may glitch';

	/// en: 'Export logs to report repeated playback issues'
	String get repeatedPlaybackProblems => 'Export logs to report repeated playback issues';

	/// en: 'Playback issues'
	String get issuesSheetTitle => 'Playback issues';

	/// en: 'Occurred ${count} times'
	String issueOccurrences({required Object count}) => 'Occurred ${count} times';

	/// en: 'At ${position}'
	String issueAtPosition({required Object position}) => 'At ${position}';

	/// en: 'No issues recorded'
	String get noIssuesRecorded => 'No issues recorded';

	/// en: 'Export logs'
	String get exportLogsAction => 'Export logs';
}

// Path: diagnostics.healthAlert
class TranslationsDiagnosticsHealthAlertEn {
	TranslationsDiagnosticsHealthAlertEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Flush failures'
	String get flushFailureTitle => 'Flush failures';

	/// en: 'Log writing degraded'
	String get sinkDegradedTitle => 'Log writing degraded';

	/// en: 'File sink is in degraded state'
	String get sinkDegradedDetail => 'File sink is in degraded state';

	/// en: 'Write queue backlog'
	String get queueBacklogTitle => 'Write queue backlog';

	/// en: 'queueDepth=${queueDepth} (threshold=${threshold}, may increase memory usage)'
	String queueBacklogDetail({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (threshold=${threshold}, may increase memory usage)';

	/// en: 'High flush latency'
	String get highFlushLatencyTitle => 'High flush latency';

	/// en: 'Too many dropped logs'
	String get droppedTooManyTitle => 'Too many dropped logs';

	/// en: 'droppedCount=${droppedCount} (threshold=${threshold})'
	String droppedTooManyDetail({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (threshold=${threshold})';

	/// en: 'Rate limiting triggered'
	String get rateLimitedTitle => 'Rate limiting triggered';

	/// en: 'Log export failures'
	String get exportFailedTitle => 'Log export failures';

	/// en: 'Log file near size limit'
	String get fileNearLimitTitle => 'Log file near size limit';

	/// en: 'currentFileUsage=${usagePercent}% (higher IO rotation pressure)'
	String fileNearLimitDetail({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (higher IO rotation pressure)';
}

// Path: diagnostics.toast
class TranslationsDiagnosticsToastEn {
	TranslationsDiagnosticsToastEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Log service is not initialized'
	String get logServiceNotInitialized => 'Log service is not initialized';

	/// en: 'Logs exported. Please review privacy data before sending by email.'
	String get exportSuccess => 'Logs exported. Please review privacy data before sending by email.';

	/// en: 'Export failed: ${error}'
	String exportFailed({required Object error}) => 'Export failed: ${error}';

	/// en: 'Support email copied. Paste it into your mail client and attach logs.'
	String get supportEmailCopied => 'Support email copied. Paste it into your mail client and attach logs.';
}

// Path: searchFilter.sortTypes
class TranslationsSearchFilterSortTypesEn {
	TranslationsSearchFilterSortTypesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Relevance'
	String get relevance => 'Relevance';

	/// en: 'Latest'
	String get latest => 'Latest';

	/// en: 'Views'
	String get views => 'Views';

	/// en: 'Likes'
	String get likes => 'Likes';
}

// Path: firstTimeSetup.welcome
class TranslationsFirstTimeSetupWelcomeEn {
	TranslationsFirstTimeSetupWelcomeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Welcome'
	String get title => 'Welcome';

	/// en: 'Let's start your personalized setup journey'
	String get subtitle => 'Let\'s start your personalized setup journey';

	/// en: 'Just a few steps to tailor the best experience for you'
	String get description => 'Just a few steps to tailor the best experience for you';
}

// Path: firstTimeSetup.basic
class TranslationsFirstTimeSetupBasicEn {
	TranslationsFirstTimeSetupBasicEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Basic Settings'
	String get title => 'Basic Settings';

	/// en: 'Personalize your experience'
	String get subtitle => 'Personalize your experience';

	/// en: 'Choose the preferences that suit you'
	String get description => 'Choose the preferences that suit you';
}

// Path: firstTimeSetup.network
class TranslationsFirstTimeSetupNetworkEn {
	TranslationsFirstTimeSetupNetworkEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Network Settings'
	String get title => 'Network Settings';

	/// en: 'Configure network options'
	String get subtitle => 'Configure network options';

	/// en: 'Adjust based on your network environment'
	String get description => 'Adjust based on your network environment';

	/// en: 'A restart is required after successful configuration to take effect'
	String get tip => 'A restart is required after successful configuration to take effect';
}

// Path: firstTimeSetup.theme
class TranslationsFirstTimeSetupThemeEn {
	TranslationsFirstTimeSetupThemeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Theme Settings'
	String get title => 'Theme Settings';

	/// en: 'Choose your preferred appearance'
	String get subtitle => 'Choose your preferred appearance';

	/// en: 'Personalize your visual experience'
	String get description => 'Personalize your visual experience';
}

// Path: firstTimeSetup.player
class TranslationsFirstTimeSetupPlayerEn {
	TranslationsFirstTimeSetupPlayerEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Player Settings'
	String get title => 'Player Settings';

	/// en: 'Configure playback controls'
	String get subtitle => 'Configure playback controls';

	/// en: 'Quickly set commonly used playback preferences'
	String get description => 'Quickly set commonly used playback preferences';
}

// Path: firstTimeSetup.spatial
class TranslationsFirstTimeSetupSpatialEn {
	TranslationsFirstTimeSetupSpatialEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Spatial Playback'
	String get title => 'Spatial Playback';

	/// en: 'Watching and browsing on the headset'
	String get subtitle => 'Watching and browsing on the headset';

	/// en: 'On the headset, videos and galleries appear in the space around you instead of inside this floating panel'
	String get description => 'On the headset, videos and galleries appear in the space around you instead of inside this floating panel';
}

// Path: firstTimeSetup.completion
class TranslationsFirstTimeSetupCompletionEn {
	TranslationsFirstTimeSetupCompletionEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Complete Setup'
	String get title => 'Complete Setup';

	/// en: 'You're ready to start your journey'
	String get subtitle => 'You\'re ready to start your journey';

	/// en: 'Please read and agree to the related agreements'
	String get description => 'Please read and agree to the related agreements';

	/// en: 'User Agreement and Community Rules'
	String get agreementTitle => 'User Agreement and Community Rules';

	/// en: 'Before using this app, please carefully read and agree to our user agreement and community rules. These terms help maintain a good environment.'
	String get agreementDesc => 'Before using this app, please carefully read and agree to our user agreement and community rules. These terms help maintain a good environment.';

	/// en: 'I have read and agree to the user agreement and community rules'
	String get checkboxTitle => 'I have read and agree to the user agreement and community rules';

	/// en: 'You cannot use the app if you disagree'
	String get checkboxSubtitle => 'You cannot use the app if you disagree';
}

// Path: firstTimeSetup.common
class TranslationsFirstTimeSetupCommonEn {
	TranslationsFirstTimeSetupCommonEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'These settings can be changed anytime in Settings'
	String get settingsChangeableTip => 'These settings can be changed anytime in Settings';

	/// en: 'Previous step'
	String get previousStep => 'Previous step';

	/// en: 'Next step'
	String get nextStep => 'Next step';

	/// en: 'Finish setup'
	String get finishSetup => 'Finish setup';

	/// en: 'Please agree to the user agreement and community rules first'
	String get agreeAgreementSnackbar => 'Please agree to the user agreement and community rules first';
}

// Path: anime4k.presetGroups
class TranslationsAnime4kPresetGroupsEn {
	TranslationsAnime4kPresetGroupsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'High Quality'
	String get highQuality => 'High Quality';

	/// en: 'Fast'
	String get fast => 'Fast';

	/// en: 'Lite'
	String get lite => 'Lite';

	/// en: 'More Lite'
	String get moreLite => 'More Lite';

	/// en: 'Custom'
	String get custom => 'Custom';
}

// Path: anime4k.presetDescriptions
class TranslationsAnime4kPresetDescriptionsEn {
	TranslationsAnime4kPresetDescriptionsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Suitable for most 1080p animations, especially those dealing with blur, resampling and compression artifacts. Provides the highest perceived quality.'
	String get mode_a_hq => 'Suitable for most 1080p animations, especially those dealing with blur, resampling and compression artifacts. Provides the highest perceived quality.';

	/// en: 'Suitable for animations with slight blur or ringing effects caused by scaling. Can effectively reduce ringing and aliasing.'
	String get mode_b_hq => 'Suitable for animations with slight blur or ringing effects caused by scaling. Can effectively reduce ringing and aliasing.';

	/// en: 'Suitable for high-quality sources (such as native 1080p animations or movies). Denoises and provides the highest PSNR.'
	String get mode_c_hq => 'Suitable for high-quality sources (such as native 1080p animations or movies). Denoises and provides the highest PSNR.';

	/// en: 'Enhanced version of Mode A, providing ultimate perceived quality and can reconstruct almost all degraded lines. May produce oversharpening or ringing.'
	String get mode_a_a_hq => 'Enhanced version of Mode A, providing ultimate perceived quality and can reconstruct almost all degraded lines. May produce oversharpening or ringing.';

	/// en: 'Enhanced version of Mode B, providing higher perceived quality, further optimizing lines and reducing artifacts.'
	String get mode_b_b_hq => 'Enhanced version of Mode B, providing higher perceived quality, further optimizing lines and reducing artifacts.';

	/// en: 'Perceived quality enhanced version of Mode C, maintaining high PSNR while attempting to reconstruct some line details.'
	String get mode_c_a_hq => 'Perceived quality enhanced version of Mode C, maintaining high PSNR while attempting to reconstruct some line details.';

	/// en: 'Fast version of Mode A, balancing quality and performance, suitable for most 1080p animations.'
	String get mode_a_fast => 'Fast version of Mode A, balancing quality and performance, suitable for most 1080p animations.';

	/// en: 'Fast version of Mode B, for handling slight artifacts and ringing with lower overhead.'
	String get mode_b_fast => 'Fast version of Mode B, for handling slight artifacts and ringing with lower overhead.';

	/// en: 'Fast version of Mode C, for fast denoising and upscaling of high-quality sources.'
	String get mode_c_fast => 'Fast version of Mode C, for fast denoising and upscaling of high-quality sources.';

	/// en: 'Fast version of Mode A+A, pursuing higher perceived quality in performance-constrained devices.'
	String get mode_a_a_fast => 'Fast version of Mode A+A, pursuing higher perceived quality in performance-constrained devices.';

	/// en: 'Fast version of Mode B+B, providing enhanced line repair and artifact processing for performance-constrained devices.'
	String get mode_b_b_fast => 'Fast version of Mode B+B, providing enhanced line repair and artifact processing for performance-constrained devices.';

	/// en: 'Fast version of Mode C+A, performing fast processing of high-quality sources while providing light line repair.'
	String get mode_c_a_fast => 'Fast version of Mode C+A, performing fast processing of high-quality sources while providing light line repair.';

	/// en: 'Ultra-fast x2 upscaling using only the fastest CNN model, no repair and denoising, minimal performance overhead.'
	String get upscale_only_s => 'Ultra-fast x2 upscaling using only the fastest CNN model, no repair and denoising, minimal performance overhead.';

	/// en: 'Fast upscaling and deblurring using traditional non-CNN algorithms, better than default player algorithms with very low performance overhead.'
	String get upscale_deblur_fast => 'Fast upscaling and deblurring using traditional non-CNN algorithms, better than default player algorithms with very low performance overhead.';

	/// en: 'Repair only using the fastest CNN model, no upscaling. Suitable for native resolution playback where you want to improve quality.'
	String get restore_s_only => 'Repair only using the fastest CNN model, no upscaling. Suitable for native resolution playback where you want to improve quality.';

	/// en: 'Fast denoising using traditional bilateral filtering, extremely fast, suitable for processing light noise.'
	String get denoise_bilateral_fast => 'Fast denoising using traditional bilateral filtering, extremely fast, suitable for processing light noise.';

	/// en: 'Fast upscaling using traditional algorithms, very low performance overhead, better than player defaults.'
	String get upscale_non_cnn => 'Fast upscaling using traditional algorithms, very low performance overhead, better than player defaults.';

	/// en: 'Mode A (Fast) + Line darkening, adding line darkening effects on top of fast mode A for more prominent, stylized lines.'
	String get mode_a_fast_darken => 'Mode A (Fast) + Line darkening, adding line darkening effects on top of fast mode A for more prominent, stylized lines.';

	/// en: 'Mode A (HQ) + Line thinning, adding line thinning effects on top of high quality mode A for more refined appearance.'
	String get mode_a_hq_thin => 'Mode A (HQ) + Line thinning, adding line thinning effects on top of high quality mode A for more refined appearance.';
}

// Path: anime4k.presetNames
class TranslationsAnime4kPresetNamesEn {
	TranslationsAnime4kPresetNamesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Mode A (HQ)'
	String get mode_a_hq => 'Mode A (HQ)';

	/// en: 'Mode B (HQ)'
	String get mode_b_hq => 'Mode B (HQ)';

	/// en: 'Mode C (HQ)'
	String get mode_c_hq => 'Mode C (HQ)';

	/// en: 'Mode A+A (HQ)'
	String get mode_a_a_hq => 'Mode A+A (HQ)';

	/// en: 'Mode B+B (HQ)'
	String get mode_b_b_hq => 'Mode B+B (HQ)';

	/// en: 'Mode C+A (HQ)'
	String get mode_c_a_hq => 'Mode C+A (HQ)';

	/// en: 'Mode A (Fast)'
	String get mode_a_fast => 'Mode A (Fast)';

	/// en: 'Mode B (Fast)'
	String get mode_b_fast => 'Mode B (Fast)';

	/// en: 'Mode C (Fast)'
	String get mode_c_fast => 'Mode C (Fast)';

	/// en: 'Mode A+A (Fast)'
	String get mode_a_a_fast => 'Mode A+A (Fast)';

	/// en: 'Mode B+B (Fast)'
	String get mode_b_b_fast => 'Mode B+B (Fast)';

	/// en: 'Mode C+A (Fast)'
	String get mode_c_a_fast => 'Mode C+A (Fast)';

	/// en: 'CNN Upscaling (Ultra Fast)'
	String get upscale_only_s => 'CNN Upscaling (Ultra Fast)';

	/// en: 'Upscaling & Deblurring (Fast)'
	String get upscale_deblur_fast => 'Upscaling & Deblurring (Fast)';

	/// en: 'Restoration (Ultra Fast)'
	String get restore_s_only => 'Restoration (Ultra Fast)';

	/// en: 'Bilateral Denoising (Ultra Fast)'
	String get denoise_bilateral_fast => 'Bilateral Denoising (Ultra Fast)';

	/// en: 'Non-CNN Upscaling (Ultra Fast)'
	String get upscale_non_cnn => 'Non-CNN Upscaling (Ultra Fast)';

	/// en: 'Mode A (Fast) + Line Darkening'
	String get mode_a_fast_darken => 'Mode A (Fast) + Line Darkening';

	/// en: 'Mode A (HQ) + Line Thinning'
	String get mode_a_hq_thin => 'Mode A (HQ) + Line Thinning';
}

// Path: localMedia.browse
class TranslationsLocalMediaBrowseEn {
	TranslationsLocalMediaBrowseEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Quick access'
	String get pinnedSection => 'Quick access';

	/// en: 'Folders'
	String get sourcesSection => 'Folders';

	/// en: 'Add to quick access'
	String get pin => 'Add to quick access';

	/// en: 'Remove from quick access'
	String get unpin => 'Remove from quick access';

	/// en: 'Added to quick access'
	String get pinned => 'Added to quick access';

	/// en: 'Removed from quick access'
	String get unpinned => 'Removed from quick access';

	/// en: '${count} folders'
	String folderCount({required Object count}) => '${count} folders';

	/// en: '${count} videos'
	String videoCount({required Object count}) => '${count} videos';

	/// en: '${count} images'
	String imageCount({required Object count}) => '${count} images';

	/// en: 'This folder is empty'
	String get emptyFolder => 'This folder is empty';

	/// en: 'Videos'
	String get videosSection => 'Videos';

	/// en: 'Images'
	String get imagesSection => 'Images';

	/// en: 'Galleries'
	String get galleriesSection => 'Galleries';

	/// en: 'All'
	String get filterAll => 'All';

	/// en: 'Search in this folder'
	String get searchInFolder => 'Search in this folder';

	/// en: 'Search by name'
	String get searchHint => 'Search by name';

	/// en: 'Clear search'
	String get clearSearch => 'Clear search';

	/// en: 'Nothing matches "${query}"'
	String searchNoResult({required Object query}) => 'Nothing matches "${query}"';

	/// en: 'View all ${count} folders'
	String viewAllFolders({required Object count}) => 'View all ${count} folders';

	/// en: 'View all ${count} videos'
	String viewAllVideos({required Object count}) => 'View all ${count} videos';

	/// en: 'View all ${count} images'
	String viewAllImages({required Object count}) => 'View all ${count} images';

	/// en: 'View all ${count} galleries'
	String viewAllGalleries({required Object count}) => 'View all ${count} galleries';

	/// en: 'Location'
	String get location => 'Location';

	/// en: 'This source is gone'
	String get sourceMissing => 'This source is gone';

	/// en: 'This folder has not been scanned yet'
	String get notScannedYet => 'This folder has not been scanned yet';

	/// en: 'Reading this folder…'
	String get scanning => 'Reading this folder…';

	/// en: 'Delete this file?'
	String get deleteFileTitle => 'Delete this file?';

	/// en: '"${name}" will be permanently removed from this device. This cannot be undone.'
	String deleteFileBody({required Object name}) => '"${name}" will be permanently removed from this device. This cannot be undone.';

	/// en: 'Hide this folder'
	String get hideFolder => 'Hide this folder';

	/// en: 'Unhide'
	String get unhideFolder => 'Unhide';

	/// en: 'Show hidden folders'
	String get showHiddenFolders => 'Show hidden folders';

	/// en: 'Scan folders starting with .'
	String get includeDotFolders => 'Scan folders starting with .';

	/// en: 'Now scanning folders starting with .'
	String get dotFoldersIncluded => 'Now scanning folders starting with .';

	/// en: 'No longer scanning folders starting with .'
	String get dotFoldersExcluded => 'No longer scanning folders starting with .';

	/// en: 'Show folders starting with .'
	String get showDotFolders => 'Show folders starting with .';

	/// en: '${count} folders starting with . here are not scanned'
	String dotFoldersSkipped({required Object count}) => '${count} folders starting with . here are not scanned';

	/// en: 'Enable for this source'
	String get scanDotFoldersAction => 'Enable for this source';

	/// en: 'Since Android 11, no app can read other apps' files in Android/data or Android/obb, and this app can't work around it. Download or export the videos to a public folder such as Download in the original app, then add that folder here. Streaming caches are usually split into chunks and can't be played even if read.'
	String get otherAppsPrivateNotice => 'Since Android 11, no app can read other apps\' files in Android/data or Android/obb, and this app can\'t work around it. Download or export the videos to a public folder such as Download in the original app, then add that folder here. Streaming caches are usually split into chunks and can\'t be played even if read.';

	/// en: 'Hidden — scanning will skip it too'
	String get folderHidden => 'Hidden — scanning will skip it too';

	/// en: 'No longer hidden'
	String get folderUnhidden => 'No longer hidden';

	/// en: 'Hidden'
	String get hiddenFolderBadge => 'Hidden';

	/// en: 'Delete folder'
	String get deleteFolder => 'Delete folder';

	/// en: 'Delete this folder?'
	String get deleteFolderTitle => 'Delete this folder?';

	/// en: '"${name}" and everything inside it will be permanently deleted from this device. This cannot be undone.'
	String deleteFolderBody({required Object name}) => '"${name}" and everything inside it will be permanently deleted from this device. This cannot be undone.';

	/// en: 'Other files inside will be deleted too'
	String get deleteFolderIncludesOthers => 'Other files inside will be deleted too';

	/// en: 'Folder deleted'
	String get folderDeleted => 'Folder deleted';

	/// en: 'Delete failed — permission denied, or a file inside is in use'
	String get deleteFolderFailed => 'Delete failed — permission denied, or a file inside is in use';

	/// en: 'Delete this gallery?'
	String get deleteGalleryTitle => 'Delete this gallery?';

	/// en: 'The download record and local image files of "${name}" will be deleted. This cannot be undone.'
	String deleteGalleryBody({required Object name}) => 'The download record and local image files of "${name}" will be deleted. This cannot be undone.';

	/// en: 'Local files no longer exist. Record cleaned up.'
	String get galleryResourceMissing => 'Local files no longer exist. Record cleaned up.';

	/// en: 'View download details'
	String get viewDownloadDetail => 'View download details';

	/// en: 'View on website'
	String get viewOnlineGallery => 'View on website';

	/// en: 'Choose a folder'
	String get pickFolderTitle => 'Choose a folder';

	/// en: 'Use this folder'
	String get useThisFolder => 'Use this folder';

	/// en: 'No subfolders here'
	String get noSubfolders => 'No subfolders here';

	/// en: 'Device storage'
	String get storageRoot => 'Device storage';

	/// en: 'Home'
	String get homeFolder => 'Home';

	/// en: 'Filesystem root'
	String get filesystemRoot => 'Filesystem root';

	/// en: 'This folder cannot be read'
	String get folderUnreadable => 'This folder cannot be read';

	/// en: 'Set cover'
	String get setCover => 'Set cover';

	/// en: 'Use as folder cover'
	String get setAsFolderCover => 'Use as folder cover';

	/// en: 'Folder cover updated'
	String get folderCoverSet => 'Folder cover updated';

	/// en: 'Set cover…'
	String get setFolderCoverPick => 'Set cover…';

	/// en: 'Restore automatic cover'
	String get restoreAutoCover => 'Restore automatic cover';

	/// en: 'Automatic cover restored'
	String get autoCoverRestored => 'Automatic cover restored';

	/// en: 'Rescan this folder'
	String get rescanFolder => 'Rescan this folder';

	/// en: 'Pick a frame'
	String get coverPickerTitle => 'Pick a frame';

	/// en: 'Choose cover'
	String get folderCoverPickerTitle => 'Choose cover';

	/// en: 'No images available in this folder yet. Video thumbnails may still be generating in the background.'
	String get coverPickerEmpty => 'No images available in this folder yet. Video thumbnails may still be generating in the background.';

	/// en: 'Cover updated'
	String get coverSaved => 'Cover updated';

	/// en: 'Could not save the cover'
	String get coverSaveFailed => 'Could not save the cover';

	/// en: 'No video frame could be read from this file'
	String get coverUnavailable => 'No video frame could be read from this file';

	/// en: 'Deleted'
	String get deleted => 'Deleted';

	/// en: 'Could not delete — the file may be in use or not writable'
	String get deleteFailed => 'Could not delete — the file may be in use or not writable';

	/// en: 'Open'
	String get openFolder => 'Open';

	/// en: 'Add to favorites'
	String get favorite => 'Add to favorites';

	/// en: 'Remove from favorites'
	String get unfavorite => 'Remove from favorites';

	/// en: 'Added to favorites'
	String get favorited => 'Added to favorites';

	/// en: 'Removed from favorites'
	String get unfavorited => 'Removed from favorites';

	/// en: 'Sort by'
	String get sortBy => 'Sort by';

	/// en: 'Ascending'
	String get sortAscending => 'Ascending';

	/// en: 'Descending'
	String get sortDescending => 'Descending';

	/// en: 'Name'
	String get sortFieldName => 'Name';

	/// en: 'Date modified'
	String get sortFieldModified => 'Date modified';

	/// en: 'Duration'
	String get sortFieldDuration => 'Duration';

	/// en: 'Size'
	String get sortFieldSize => 'Size';

	/// en: 'Resolution'
	String get sortFieldResolution => 'Resolution';

	/// en: 'File type'
	String get sortFieldFileType => 'File type';

	/// en: 'Frame rate'
	String get sortFieldFps => 'Frame rate';

	/// en: 'Date favorited'
	String get sortFieldFavorited => 'Date favorited';

	/// en: 'No videos found yet. Add a folder under Folders to get started.'
	String get emptyAllVideos => 'No videos found yet. Add a folder under Folders to get started.';

	/// en: 'No images found yet. Add a folder under Folders to get started.'
	String get emptyAllImages => 'No images found yet. Add a folder under Folders to get started.';

	/// en: 'No favorites yet. Add one from a video's ⋮ menu.'
	String get emptyFavorites => 'No favorites yet. Add one from a video\'s ⋮ menu.';

	/// en: 'No pinned folders yet. Long-press a folder under Folders and choose Pin.'
	String get emptyPinned => 'No pinned folders yet. Long-press a folder under Folders and choose Pin.';

	/// en: 'No finished video downloads yet.'
	String get emptyDownloadedVideos => 'No finished video downloads yet.';

	/// en: 'No finished gallery downloads yet.'
	String get emptyDownloadedGalleries => 'No finished gallery downloads yet.';

	/// en: 'Folder info'
	String get folderInfo => 'Folder info';

	/// en: 'Name'
	String get folderInfoName => 'Name';

	/// en: 'Path'
	String get folderInfoPath => 'Path';

	/// en: 'Source'
	String get folderInfoSource => 'Source';

	/// en: 'Contents'
	String get folderInfoContents => 'Contents';

	/// en: 'Size on disk'
	String get folderInfoSize => 'Size on disk';

	/// en: 'Last scanned'
	String get folderInfoScannedAt => 'Last scanned';

	/// en: 'Not scanned yet'
	String get folderInfoNeverScanned => 'Not scanned yet';

	/// en: 'This source has no folder to open'
	String get folderInfoNoPath => 'This source has no folder to open';

	/// en: 'Copy path'
	String get copyPath => 'Copy path';

	/// en: 'Path copied'
	String get pathCopied => 'Path copied';
}

// Path: localMedia.itemInfoLabels
class TranslationsLocalMediaItemInfoLabelsEn {
	TranslationsLocalMediaItemInfoLabelsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Size'
	String get size => 'Size';

	/// en: 'Resolution'
	String get resolution => 'Resolution';

	/// en: 'Duration'
	String get duration => 'Duration';

	/// en: 'Modified'
	String get modified => 'Modified';

	/// en: 'Last played'
	String get lastPlayed => 'Last played';

	/// en: 'Not watched yet'
	String get neverPlayed => 'Not watched yet';

	/// en: 'Finished'
	String get completed => 'Finished';
}

// Path: localMedia.missing
class TranslationsLocalMediaMissingEn {
	TranslationsLocalMediaMissingEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Can't find this file'
	String get title => 'Can\'t find this file';

	/// en: 'Rescan folder'
	String get rescanFolder => 'Rescan folder';

	/// en: 'Refresh this folder'
	String get relistNas => 'Refresh this folder';

	/// en: 'Remove from list'
	String get removeFromList => 'Remove from list';

	/// en: 'Removed from the list. The file on disk was not touched'
	String get removed => 'Removed from the list. The file on disk was not touched';

	/// en: 'Found it'
	String get found => 'Found it';

	/// en: '"${name}" is no longer on the NAS: it may have been deleted, moved or renamed. Refresh this folder to see what it contains now.'
	String nasGone({required Object name}) => '"${name}" is no longer on the NAS: it may have been deleted, moved or renamed. Refresh this folder to see what it contains now.';
}

// Path: localMedia.webdav
class TranslationsLocalMediaWebdavEn {
	TranslationsLocalMediaWebdavEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Connect NAS (WebDAV)'
	String get addNas => 'Connect NAS (WebDAV)';

	/// en: 'Connect NAS'
	String get connectTitle => 'Connect NAS';

	/// en: 'Sign in to NAS again'
	String get editTitle => 'Sign in to NAS again';

	/// en: 'Turn on the WebDAV service in your NAS settings, then enter its address and account.'
	String get hint => 'Turn on the WebDAV service in your NAS settings, then enter its address and account.';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'e.g. 192.168.1.10:5005'
	String get addressHint => 'e.g. 192.168.1.10:5005';

	/// en: 'Username'
	String get username => 'Username';

	/// en: 'Password'
	String get password => 'Password';

	/// en: 'Name (optional)'
	String get displayName => 'Name (optional)';

	/// en: 'Connect'
	String get connect => 'Connect';

	/// en: 'Invalid address'
	String get invalidAddress => 'Invalid address';

	/// en: 'Wrong username or password'
	String get errorAuth => 'Wrong username or password';

	/// en: 'Can't reach the server. Check the address and port, and that this device is on the same network as the NAS'
	String get errorUnreachable => 'Can\'t reach the server. Check the address and port, and that this device is on the same network as the NAS';

	/// en: 'This address is not a WebDAV service'
	String get errorNotWebdav => 'This address is not a WebDAV service';

	/// en: 'Connection failed (${code})'
	String errorGeneric({required Object code}) => 'Connection failed (${code})';

	/// en: 'Couldn't read the saved password. Try again later'
	String get errorCredUnreadable => 'Couldn\'t read the saved password. Try again later';

	/// en: 'Trust this server?'
	String get certTitle => 'Trust this server?';

	/// en: 'The server's certificate isn't trusted by the system (common with self-signed NAS certificates). Make sure this fingerprint matches the one shown in your NAS settings:'
	String get certBody => 'The server\'s certificate isn\'t trusted by the system (common with self-signed NAS certificates). Make sure this fingerprint matches the one shown in your NAS settings:';

	/// en: 'This server's certificate is different from the one you trusted before. If you didn't replace your NAS certificate, someone may be impersonating it. Don't continue.'
	String get certChangedBody => 'This server\'s certificate is different from the one you trusted before. If you didn\'t replace your NAS certificate, someone may be impersonating it. Don\'t continue.';

	/// en: 'Trust'
	String get trust => 'Trust';

	/// en: 'Choose a folder to add'
	String get pickRootTitle => 'Choose a folder to add';

	/// en: 'Root'
	String get serverRoot => 'Root';

	/// en: 'This NAS folder has already been added'
	String get alreadyAdded => 'This NAS folder has already been added';

	/// en: 'Sign in again'
	String get relogin => 'Sign in again';

	/// en: 'Sign-in required'
	String get stateAuthFailed => 'Sign-in required';

	/// en: 'Server certificate changed'
	String get stateCertUntrusted => 'Server certificate changed';

	/// en: 'Can't reach NAS'
	String get stateUnreachable => 'Can\'t reach NAS';

	/// en: 'Couldn't read password'
	String get stateCredUnreadable => 'Couldn\'t read password';

	/// en: 'Connected'
	String get connected => 'Connected';

	/// en: 'This account has no WebDAV access. Grant it WebDAV permission in the NAS settings.'
	String get errorForbidden => 'This account has no WebDAV access. Grant it WebDAV permission in the NAS settings.';

	/// en: 'Secure connection failed. Check that http:// or https:// matches the NAS settings.'
	String get errorTls => 'Secure connection failed. Check that http:// or https:// matches the NAS settings.';

	/// en: 'If the NAS only serves HTTPS, add https:// in front of the address.'
	String get errorTryHttps => 'If the NAS only serves HTTPS, add https:// in front of the address.';

	/// en: 'Back'
	String get previousStep => 'Back';

	/// en: 'Can't reach the NAS. Showing what was seen last time.'
	String get bannerUnreachable => 'Can\'t reach the NAS. Showing what was seen last time.';

	/// en: 'Login expired. Sign in again to see the latest content.'
	String get bannerAuthFailed => 'Login expired. Sign in again to see the latest content.';

	/// en: 'The NAS certificate changed. Confirm it to continue.'
	String get bannerCertUntrusted => 'The NAS certificate changed. Confirm it to continue.';

	/// en: 'Couldn't read the saved password. Sign in again.'
	String get bannerCredUnreadable => 'Couldn\'t read the saved password. Sign in again.';
}

// Path: frameInterp.status
class TranslationsFrameInterpStatusEn {
	TranslationsFrameInterpStatusEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Queued'
	String get pending => 'Queued';

	/// en: 'Processing'
	String get running => 'Processing';

	/// en: 'Done'
	String get completed => 'Done';

	/// en: 'Failed'
	String get failed => 'Failed';

	/// en: 'Cancelled'
	String get cancelled => 'Cancelled';
}

// Path: frameInterp.actions
class TranslationsFrameInterpActionsEn {
	TranslationsFrameInterpActionsEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Play'
	String get play => 'Play';

	/// en: 'Cancel'
	String get cancel => 'Cancel';

	/// en: 'Retry'
	String get retry => 'Retry';

	/// en: 'Delete record'
	String get delete => 'Delete record';

	/// en: 'Show in folder'
	String get revealInFolder => 'Show in folder';
}

// Path: frameInterp.confirm
class TranslationsFrameInterpConfirmEn {
	TranslationsFrameInterpConfirmEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Cancel this task?'
	String get cancelTitle => 'Cancel this task?';

	/// en: 'Progress so far will be lost. You can retry it later from the beginning.'
	String get cancelContent => 'Progress so far will be lost. You can retry it later from the beginning.';

	/// en: 'Delete this record?'
	String get deleteTitle => 'Delete this record?';

	/// en: 'The original video is not affected.'
	String get deleteContent => 'The original video is not affected.';

	/// en: 'Also delete the interpolated file'
	String get deleteOutput => 'Also delete the interpolated file';

	/// en: 'Clear finished records?'
	String get clearTitle => 'Clear finished records?';

	/// en: 'Interpolated files stay on disk; only the records are removed.'
	String get clearContent => 'Interpolated files stay on disk; only the records are removed.';

	/// en: 'Interpolate this video?'
	String get enqueueTitle => 'Interpolate this video?';

	/// en: 'Start'
	String get enqueueAction => 'Start';

	/// en: 'fps'
	String get fpsUnit => 'fps';

	/// en: 'Saved as a new file; the original stays untouched'
	String get saveNote => 'Saved as a new file; the original stays untouched';

	/// en: 'Progress can't be resumed. It starts over if you:'
	String get resetTitle => 'Progress can\'t be resumed. It starts over if you:';

	/// en: 'Switch to another app or lock the screen'
	String get resetBackground => 'Switch to another app or lock the screen';

	/// en: 'Close the app, or the system closes it'
	String get resetClosed => 'Close the app, or the system closes it';
}

// Path: frameInterp.toast
class TranslationsFrameInterpToastEn {
	TranslationsFrameInterpToastEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Added to the interpolation queue'
	String get queued => 'Added to the interpolation queue';

	/// en: 'Interpolation finished: ${title}'
	String completed({required Object title}) => 'Interpolation finished: ${title}';

	/// en: 'Interpolation failed: ${title}'
	String failed({required Object title}) => 'Interpolation failed: ${title}';
}

// Path: frameInterp.reject
class TranslationsFrameInterpRejectEn {
	TranslationsFrameInterpRejectEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'The video file no longer exists'
	String get sourceMissing => 'The video file no longer exists';

	/// en: 'This video is already an interpolated one'
	String get alreadyInterpolated => 'This video is already an interpolated one';

	/// en: 'This video is already in the queue'
	String get alreadyQueued => 'This video is already in the queue';

	/// en: 'This video already has an interpolated version'
	String get alreadyDone => 'This video already has an interpolated version';

	/// en: 'HDR videos are not supported yet'
	String get hdr => 'HDR videos are not supported yet';

	/// en: 'The resolution is too high to interpolate'
	String get resolutionTooLarge => 'The resolution is too high to interpolate';

	/// en: 'Couldn't read this video'
	String get unreadable => 'Couldn\'t read this video';

	/// en: 'No usable graphics card found (Vulkan support is required)'
	String get noGpu => 'No usable graphics card found (Vulkan support is required)';
}

// Path: frameInterp.error
class TranslationsFrameInterpErrorEn {
	TranslationsFrameInterpErrorEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Something went wrong'
	String get unknown => 'Something went wrong';

	/// en: 'Couldn't open the video'
	String get openInput => 'Couldn\'t open the video';

	/// en: 'The file has no video track'
	String get noVideo => 'The file has no video track';

	/// en: 'Couldn't decode the video'
	String get decoder => 'Couldn\'t decode the video';

	/// en: 'HDR videos are not supported yet'
	String get hdrUnsupported => 'HDR videos are not supported yet';

	/// en: 'No usable graphics card found'
	String get noGpu => 'No usable graphics card found';

	/// en: 'The interpolation model failed to load. Try reinstalling the component'
	String get model => 'The interpolation model failed to load. Try reinstalling the component';

	/// en: 'No usable video encoder'
	String get encoder => 'No usable video encoder';

	/// en: 'Couldn't create the output file'
	String get openOutput => 'Couldn\'t create the output file';

	/// en: 'Writing failed. The disk may be full'
	String get write => 'Writing failed. The disk may be full';

	/// en: 'Processing failed. The graphics card may be out of memory'
	String get interpolate => 'Processing failed. The graphics card may be out of memory';

	/// en: 'The interpolation component is not available'
	String get componentUnavailable => 'The interpolation component is not available';

	/// en: 'Interrupted because the app was closed'
	String get interrupted => 'Interrupted because the app was closed';

	/// en: 'Couldn't save the finished file'
	String get finalizeFailed => 'Couldn\'t save the finished file';

	/// en: 'The video file no longer exists'
	String get sourceMissing => 'The video file no longer exists';

	/// en: 'Stopped because the app went to the background; restarts when you come back'
	String get backgrounded => 'Stopped because the app went to the background; restarts when you come back';

	/// en: 'Can't reach the computer doing the interpolation'
	String get remoteUnreachable => 'Can\'t reach the computer doing the interpolation';

	/// en: 'The computer revoked the pairing. Pair again.'
	String get remoteUnauthorized => 'The computer revoked the pairing. Pair again.';

	/// en: 'The computer couldn't process this video'
	String get remoteRejected => 'The computer couldn\'t process this video';

	/// en: 'Cancelled on the computer'
	String get remoteCancelled => 'Cancelled on the computer';
}

// Path: frameInterp.notification
class TranslationsFrameInterpNotificationEn {
	TranslationsFrameInterpNotificationEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interpolating frames'
	String get title => 'Interpolating frames';

	/// en: 'Interpolating frames · ${count} queued'
	String titleWithQueue({required Object count}) => 'Interpolating frames · ${count} queued';

	/// en: 'Waiting to start'
	String get waiting => 'Waiting to start';
}

// Path: frameInterp.component
class TranslationsFrameInterpComponentEn {
	TranslationsFrameInterpComponentEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Frame interpolation is not available on this device'
	String get unsupported => 'Frame interpolation is not available on this device';
}

// Path: frameInterp.remote
class TranslationsFrameInterpRemoteEn {
	TranslationsFrameInterpRemoteEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Interpolate on a computer'
	String get entry => 'Interpolate on a computer';

	/// en: 'LAN frame interpolation'
	String get title => 'LAN frame interpolation';

	/// en: 'Use the computer'
	String get preferRemote => 'Use the computer';

	/// en: 'Unpair'
	String get unpair => 'Unpair';

	/// en: 'Unpair from "${name}"? Interpolation will run on this device.'
	String unpairConfirm({required Object name}) => 'Unpair from "${name}"? Interpolation will run on this device.';

	/// en: 'My computer'
	String get myComputer => 'My computer';

	/// en: 'Address'
	String get address => 'Address';

	/// en: 'Computers nearby'
	String get nearby => 'Computers nearby';

	/// en: 'Enter address'
	String get manualAdd => 'Enter address';

	/// en: 'e.g. 192.168.1.5:47821'
	String get addressHint => 'e.g. 192.168.1.5:47821';

	/// en: 'Invalid address'
	String get addressInvalid => 'Invalid address';

	/// en: 'No interpolation service found at this address'
	String get probeFailed => 'No interpolation service found at this address';

	/// en: 'Too many attempts. Wait a moment and use the new code shown on the computer.'
	String get pairTooMany => 'Too many attempts. Wait a moment and use the new code shown on the computer.';

	/// en: 'Can't reach this computer'
	String get pairUnreachable => 'Can\'t reach this computer';

	/// en: 'Pairing failed'
	String get pairError => 'Pairing failed';

	/// en: 'LAN frame interpolation service'
	String get hostTitle => 'LAN frame interpolation service';

	/// en: 'The service couldn't start: ${error}'
	String hostStartFailed({required Object error}) => 'The service couldn\'t start: ${error}';

	/// en: 'Pairing code'
	String get pairingCode => 'Pairing code';

	/// en: 'If phones can't find this computer, check that the system firewall allows this app, or enter one of the addresses above on the phone.'
	String get firewallHint => 'If phones can\'t find this computer, check that the system firewall allows this app, or enter one of the addresses above on the phone.';

	/// en: 'Paired phones'
	String get pairedDevices => 'Paired phones';

	/// en: 'Revoke'
	String get revoke => 'Revoke';

	/// en: '"${name}" will no longer be able to send interpolation tasks to this computer until it pairs again.'
	String revokeConfirm({required Object name}) => '"${name}" will no longer be able to send interpolation tasks to this computer until it pairs again.';

	/// en: 'This device'
	String get thisDevice => 'This device';

	/// en: 'Online'
	String get online => 'Online';

	/// en: 'Unreachable'
	String get offline => 'Unreachable';

	/// en: 'Can't find your computer?'
	String get troubleshoot => 'Can\'t find your computer?';

	/// en: 'Phone and computer on the same Wi-Fi'
	String get checkSameWifi => 'Phone and computer on the same Wi-Fi';

	/// en: 'VPN or proxy off on the phone'
	String get checkVpn => 'VPN or proxy off on the phone';

	/// en: 'Computer firewall allows this app'
	String get checkFirewall => 'Computer firewall allows this app';

	/// en: 'Router: no AP isolation, not a guest network'
	String get checkRouter => 'Router: no AP isolation, not a guest network';

	/// en: 'Paired ${time}'
	String pairedAt({required Object time}) => 'Paired ${time}';

	/// en: 'Copy address'
	String get copyAddress => 'Copy address';

	/// en: 'Let phones use this computer for interpolation?'
	String get firstUseHostTitle => 'Let phones use this computer for interpolation?';

	/// en: 'With LAN frame interpolation service on, phones on the same Wi-Fi can hand interpolation to this computer, which is much faster than doing it on the phone. You can turn it off anytime in Settings › LAN frame interpolation.'
	String get firstUseHostBody => 'With LAN frame interpolation service on, phones on the same Wi-Fi can hand interpolation to this computer, which is much faster than doing it on the phone. You can turn it off anytime in Settings › LAN frame interpolation.';

	/// en: 'Turn on'
	String get firstUseHostAction => 'Turn on';

	/// en: 'Not now'
	String get firstUseNotNow => 'Not now';

	/// en: 'Use a computer for interpolation?'
	String get firstUseClientTitle => 'Use a computer for interpolation?';

	/// en: 'Interpolating on a phone is slow, and one video can take a long time. If a computer on the same Wi-Fi has this app, it can do the work instead.'
	String get firstUseClientBody => 'Interpolating on a phone is slow, and one video can take a long time. If a computer on the same Wi-Fi has this app, it can do the work instead.';

	/// en: 'Use this phone'
	String get firstUseClientLocal => 'Use this phone';

	/// en: 'Connect a computer'
	String get firstUseClientConnect => 'Connect a computer';

	/// en: 'On the computer, open this app, go to Settings › LAN frame interpolation and turn on LAN frame interpolation service'
	String get checkDesktopService => 'On the computer, open this app, go to Settings › LAN frame interpolation and turn on LAN frame interpolation service';

	/// en: 'What is this page?'
	String get hostHelpTitle => 'What is this page?';

	/// en: 'Lets phones on the same Wi-Fi send frame interpolation to this computer. It runs much faster here, and the phone stays cool.'
	String get hostHelpWhat => 'Lets phones on the same Wi-Fi send frame interpolation to this computer. It runs much faster here, and the phone stays cool.';

	/// en: 'Turn on "LAN frame interpolation service" here'
	String get hostHelpStep1 => 'Turn on "LAN frame interpolation service" here';

	/// en: 'On the phone, go to Settings › LAN frame interpolation, tap this computer, and enter the pairing code shown here'
	String get hostHelpStep2 => 'On the phone, go to Settings › LAN frame interpolation, tap this computer, and enter the pairing code shown here';

	/// en: 'From then on, interpolation started on the phone runs on this computer, and the phone fetches the result when it's done'
	String get hostHelpStep3 => 'From then on, interpolation started on the phone runs on this computer, and the phone fetches the result when it\'s done';

	/// en: 'Keep this app running while it works. The phone and computer must be on the same Wi-Fi.'
	String get hostHelpKeepOpen => 'Keep this app running while it works. The phone and computer must be on the same Wi-Fi.';

	/// en: 'From ${name}'
	String fromDevice({required Object name}) => 'From ${name}';

	/// en: 'Sending to computer · ${percent}%'
	String uploading({required Object percent}) => 'Sending to computer · ${percent}%';

	/// en: 'Queued on computer · ${count} ahead'
	String queued({required Object count}) => 'Queued on computer · ${count} ahead';

	/// en: 'Computer is getting ready…'
	String get remotePreparing => 'Computer is getting ready…';

	/// en: 'Processing on computer · ${percent}% · ${speed} fps'
	String processing({required Object percent, required Object speed}) => 'Processing on computer · ${percent}% · ${speed} fps';

	/// en: 'Fetching result · ${percent}%'
	String downloading({required Object percent}) => 'Fetching result · ${percent}%';
}

// Path: tagPicker.home
class TranslationsTagPickerHomeEn {
	TranslationsTagPickerHomeEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Favorites'
	String get pool => 'Favorites';

	/// en: 'Recent'
	String get recent => 'Recent';

	/// en: 'Used before'
	String get used => 'Used before';

	/// en: 'Sensitive'
	String get sens => 'Sensitive';

	/// en: 'Tags in this folder'
	String get folderTop => 'Tags in this folder';

	/// en: 'Popular'
	String get hot => 'Popular';

	/// en: 'My favorites'
	String get mine => 'My favorites';
}

// Path: tagPicker.work
class TranslationsTagPickerWorkEn {
	TranslationsTagPickerWorkEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Characters'
	String get characters => 'Characters';

	/// en: 'Parts · Sequels'
	String get sequels => 'Parts · Sequels';

	/// en: 'Other'
	String get others => 'Other';
}

// Path: tagPicker.display
class TranslationsTagPickerDisplayEn {
	TranslationsTagPickerDisplayEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Tag actions'
	String get actions => 'Tag actions';

	/// en: 'Watch'
	String get watch => 'Watch';

	/// en: 'Favorite'
	String get favorite => 'Favorite';

	/// en: 'Block'
	String get block => 'Block';

	/// en: 'Copy'
	String get copy => 'Copy';

	/// en: 'Watch videos tagged ${name}'
	String watchTag({required Object name}) => 'Watch videos tagged ${name}';

	/// en: 'Add to favorites'
	String get addFavorite => 'Add to favorites';

	/// en: 'Remove from favorites'
	String get removeFavorite => 'Remove from favorites';

	/// en: 'Block this tag'
	String get blockTag => 'Block this tag';

	/// en: 'Copy original name'
	String get copyId => 'Copy original name';

	/// en: 'Copied ${id}'
	String copied({required Object id}) => 'Copied ${id}';
}

// Path: tagPicker.manage
class TranslationsTagPickerManageEn {
	TranslationsTagPickerManageEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Block tags'
	String get blockTitle => 'Block tags';

	/// en: 'Add'
	String get add => 'Add';

	/// en: 'Replace tag'
	String get replaceTitle => 'Replace tag';

	/// en: 'Replace'
	String get replace => 'Replace';

	/// en: 'Details'
	String get details => 'Details';

	/// en: 'Unblock this tag'
	String get unblockTag => 'Unblock this tag';
}

// Path: settings.downloadSettings.pathTemplateEditor
class TranslationsSettingsDownloadSettingsPathTemplateEditorEn {
	TranslationsSettingsDownloadSettingsPathTemplateEditorEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Path template'
	String get title => 'Path template';

	/// en: 'Auto-organize downloads into subfolders'
	String get subtitle => 'Auto-organize downloads into subfolders';

	/// en: 'Video'
	String get tabVideo => 'Video';

	/// en: 'Gallery'
	String get tabGallery => 'Gallery';

	/// en: 'Single image'
	String get tabImage => 'Single image';

	/// en: 'Preview — the actual save result after cleaning'
	String get previewLabel => 'Preview — the actual save result after cleaning';

	/// en: 'Preview — gallery template names the folder (inner images use the image ID)'
	String get galleryPreviewLabel => 'Preview — gallery template names the folder (inner images use the image ID)';

	/// en: 'Add a folder level'
	String get addFolder => 'Add a folder level';

	/// en: 'Folder level limit reached'
	String get folderCapReached => 'Folder level limit reached';

	/// en: '%authorcache, a variable or plain text'
	String get folderSegmentHint => '%authorcache, a variable or plain text';

	/// en: 'e.g. %title_%quality'
	String get fileSegmentHint => 'e.g. %title_%quality';

	/// en: 'The .mp4 extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels'
	String videoCapNote({required Object max}) => 'The .mp4 extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels';

	/// en: 'The original extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels'
	String imageCapNote({required Object max}) => 'The original extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels';

	/// en: 'Gallery template is all folder segments, up to ${max} levels · inner images keep the image ID naming'
	String galleryCapNote({required Object max}) => 'Gallery template is all folder segments, up to ${max} levels · inner images keep the image ID naming';

	/// en: 'Tap to insert at the cursor · long-press for details'
	String get trayHint => 'Tap to insert at the cursor · long-press for details';

	/// en: 'Empty segment'
	String get emptySegment => 'Empty segment';

	/// en: 'Cannot save — fill in or remove the empty segment(s)'
	String get emptySegmentSaveBlocked => 'Cannot save — fill in or remove the empty segment(s)';

	/// en: 'Cannot save — too many path segments (max 4). Merge or remove some'
	String get tooManySegmentsSaveBlocked => 'Cannot save — too many path segments (max 4). Merge or remove some';

	/// en: 'Cannot save — the template contains invalid characters'
	String get templateInvalidSaveBlocked => 'Cannot save — the template contains invalid characters';

	/// en: 'Variable inserted'
	String get variableInserted => 'Variable inserted';

	/// en: 'Saved — only affects future downloads'
	String get savedToast => 'Saved — only affects future downloads';

	/// en: 'Content'
	String get trayCategoryContent => 'Content';

	/// en: 'Author'
	String get trayCategoryAuthor => 'Author';

	/// en: 'Time'
	String get trayCategoryTime => 'Time';

	/// en: 'Plain-text title'
	String get chipTitletext => 'Plain-text title';

	/// en: 'Author · fixed'
	String get chipAuthorcache => 'Author · fixed';

	/// en: 'Date'
	String get chipDate => 'Date';

	/// en: 'Time'
	String get chipTime => 'Time';

	/// en: 'Date & time'
	String get chipDatetime => 'Date & time';

	/// en: 'Index'
	String get chipCount => 'Index';
}

// Path: videoDetail.gestureGuide.quest
class TranslationsVideoDetailGestureGuideQuestEn {
	TranslationsVideoDetailGestureGuideQuestEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Get comfortable in Quest'
	String get title => 'Get comfortable in Quest';

	/// en: 'See which control does what, then try it in your space.'
	String get intro => 'See which control does what, then try it in your space.';

	/// en: 'Spatial video'
	String get videoTab => 'Spatial video';

	/// en: 'Spatial gallery'
	String get galleryTab => 'Spatial gallery';

	/// en: 'For screens and windows in your Quest space. Reopen anytime from player settings.'
	String get scopeNote => 'For screens and windows in your Quest space. Reopen anytime from player settings.';

	/// en: 'Explore the controls'
	String get catalog => 'Explore the controls';

	/// en: '${current} of ${total}'
	String lessonCount({required Object current, required Object total}) => '${current} of ${total}';

	/// en: 'Previous'
	String get previous => 'Previous';

	/// en: 'Next control'
	String get next => 'Next control';

	/// en: 'Replay demo'
	String get replay => 'Replay demo';

	/// en: 'Pause demo'
	String get pauseDemo => 'Pause demo';

	/// en: 'Resume demo'
	String get resumeDemo => 'Resume demo';

	/// en: 'Control demo'
	String get looping => 'Control demo';

	/// en: 'Still illustration'
	String get still => 'Still illustration';

	/// en: 'Got it, continue'
	String get done => 'Got it, continue';

	/// en: 'Left hand'
	String get leftController => 'Left hand';

	/// en: 'Right hand'
	String get rightController => 'Right hand';

	/// en: 'Index trigger'
	String get trigger => 'Index trigger';

	/// en: 'Grip button'
	String get grip => 'Grip button';

	/// en: 'Both grip buttons'
	String get bothGrips => 'Both grip buttons';

	/// en: 'Thumbstick'
	String get stick => 'Thumbstick';

	/// en: 'Hand tracking'
	String get handTracking => 'Hand tracking';

	/// en: 'Ready'
	String get ready => 'Ready';

	/// en: 'Press'
	String get press => 'Press';

	/// en: 'Hold'
	String get hold => 'Hold';

	/// en: 'Release'
	String get release => 'Release';

	/// en: 'See the result'
	String get result => 'See the result';

	/// en: 'Pinch'
	String get pinch => 'Pinch';

	/// en: 'Point and select'
	String get selectTitle => 'Point and select';

	/// en: 'Aim the ray at a button, then press and release the index trigger. Use it for play, settings and sliders on the control panel.'
	String get selectBody => 'Aim the ray at a button, then press and release the index trigger. Use it for play, settings and sliders on the control panel.';

	/// en: 'The index trigger is behind the button face. The grip button on the inner handle grabs windows.'
	String get selectHint => 'The index trigger is behind the button face. The grip button on the inner handle grabs windows.';

	/// en: 'Show or hide the panel'
	String get panelTitle => 'Show or hide the panel';

	/// en: 'Point outside the control panel, then tap the index trigger to show or hide it. With hand tracking, a quick pinch outside the panel does the same.'
	String get panelBody => 'Point outside the control panel, then tap the index trigger to show or hide it. With hand tracking, a quick pinch outside the panel does the same.';

	/// en: 'Use a short tap without dragging. Holding and moving is a drag, not a panel toggle.'
	String get panelHint => 'Use a short tap without dragging. Holding and moving is a drag, not a panel toggle.';

	/// en: 'Play and pause'
	String get playTitle => 'Play and pause';

	/// en: 'Point away from the control panel and press A on the right or X on the left to play or pause. You can also select the panel’s play button.'
	String get playBody => 'Point away from the control panel and press A on the right or X on the left to play or pause. You can also select the panel’s play button.';

	/// en: 'This default shortcut can be disabled in spatial player settings. When pointing at the panel, input goes to the panel.'
	String get playHint => 'This default shortcut can be disabled in spatial player settings. When pointing at the panel, input goes to the panel.';

	/// en: 'Scrub with the stick'
	String get seekTitle => 'Scrub with the stick';

	/// en: 'Nudge either stick left or right for a 5-second step. Hold it to scrub faster while previewing the target time. Release to commit the seek.'
	String get seekBody => 'Nudge either stick left or right for a 5-second step. Hold it to scrub faster while previewing the target time. Release to commit the seek.';

	/// en: 'Keep that controller’s ray off the control panel. A stick pointing at the panel scrolls the panel instead.'
	String get seekHint => 'Keep that controller’s ray off the control panel. A stick pointing at the panel scrolls the panel instead.';

	/// en: 'Browse with the stick'
	String get browseTitle => 'Browse with the stick';

	/// en: 'Move either stick left or right for the previous or next item; hold to keep browsing. You can also select a thumbnail in the filmstrip.'
	String get browseBody => 'Move either stick left or right for the previous or next item; hold to keep browsing. You can also select a thumbnail in the filmstrip.';

	/// en: 'Videos in a gallery are items too. Pointing at the control panel makes the stick scroll the panel.'
	String get browseHint => 'Videos in a gallery are items too. Pointing at the control panel makes the stick scroll the panel.';

	/// en: 'Drag across to turn a page'
	String get swipeTitle => 'Drag across to turn a page';

	/// en: 'Aim at the image, hold the index trigger and drag left. Release after the page-turn cue to advance; drag right to go back. A pinch-and-drag works too.'
	String get swipeBody => 'Aim at the image, hold the index trigger and drag left. Release after the page-turn cue to advance; drag right to go back. A pinch-and-drag works too.';

	/// en: 'Images must be at 1× to turn pages by dragging. Gallery videos support it too. The stage stays still until you release.'
	String get swipeHint => 'Images must be at 1× to turn pages by dragging. Gallery videos support it too. The stage stays still until you release.';

	/// en: 'Zoom into the image'
	String get zoomTitle => 'Zoom into the image';

	/// en: 'Aim at a detail in the image, hold the index trigger, then push the stick up to zoom in or down to zoom out. Zoom is anchored where you pressed.'
	String get zoomBody => 'Aim at a detail in the image, hold the index trigger, then push the stick up to zoom in or down to zoom out. Zoom is anchored where you pressed.';

	/// en: 'This enlarges the image inside its window. Without holding the image, up/down adjusts viewing distance.'
	String get zoomHint => 'This enlarges the image inside its window. Without holding the image, up/down adjusts viewing distance.';

	/// en: 'Pan and restore the image'
	String get panTitle => 'Pan and restore the image';

	/// en: 'Once zoomed in, hold the index trigger and drag to look around. Double-tap the image to zoom to 2.5× or restore it. With hands, pinch twice quickly.'
	String get panBody => 'Once zoomed in, hold the index trigger and drag to look around. Double-tap the image to zoom to 2.5× or restore it. With hands, pinch twice quickly.';

	/// en: 'Dragging pans a zoomed image. Restore to 1× before dragging to turn pages.'
	String get panHint => 'Dragging pans a zoomed image. Restore to 1× before dragging to turn pages.';

	/// en: 'Start a slideshow'
	String get slideshowTitle => 'Start a slideshow';

	/// en: 'On an image, A / X starts or pauses the slideshow. The panel offers 3, 5, 10 or 20-second intervals and standard or original image quality.'
	String get slideshowBody => 'On an image, A / X starts or pauses the slideshow. The panel offers 3, 5, 10 or 20-second intervals and standard or original image quality.';

	/// en: 'On a gallery video, A / X controls that video’s playback. The controller shortcut must be enabled in settings.'
	String get slideshowHint => 'On a gallery video, A / X controls that video’s playback. The controller shortcut must be enabled in settings.';

	/// en: 'Grab and move the screen'
	String get moveTitle => 'Grab and move the screen';

	/// en: 'Hold the grip button on the inner handle, move the controller to position the screen, then release. While watching, you can grab the screen without aiming at it.'
	String get moveBody => 'Hold the grip button on the inner handle, move the controller to position the screen, then release. While watching, you can grab the screen without aiming at it.';

	/// en: 'Aiming at the app window or control panel grabs that window first. In panoramic video, gripping adjusts orientation.'
	String get moveHint => 'Aiming at the app window or control panel grabs that window first. In panoramic video, gripping adjusts orientation.';

	/// en: 'Resize with both hands'
	String get scaleTitle => 'Resize with both hands';

	/// en: 'Hold both grip buttons. Spread your hands to enlarge the screen, or bring them together to shrink it. With hand tracking, hold a pinch in both hands.'
	String get scaleBody => 'Hold both grip buttons. Spread your hands to enlarge the screen, or bring them together to shrink it. With hand tracking, hold a pinch in both hands.';

	/// en: 'For flat or curved screens, including the gallery stage. Keep rays off the control panel. This resizes the whole screen.'
	String get scaleHint => 'For flat or curved screens, including the gallery stage. Keep rays off the control panel. This resizes the whole screen.';

	/// en: 'Adjust viewing distance'
	String get distanceTitle => 'Adjust viewing distance';

	/// en: 'Push the stick up to move the screen away, or down to bring it closer. While grabbing a window, up/down moves that window. Adjust volume on the panel.'
	String get distanceBody => 'Push the stick up to move the screen away, or down to bring it closer. While grabbing a window, up/down moves that window. Adjust volume on the panel.';

	/// en: 'Point away from the control panel. Holding an image changes up/down to image zoom; panoramic videos adjust the view instead.'
	String get distanceHint => 'Point away from the control panel. Holding an image changes up/down to image zoom; panoramic videos adjust the view instead.';

	/// en: 'Use the edges and corners'
	String get resizeTitle => 'Use the edges and corners';

	/// en: 'The frame lights up as your ray approaches an edge. Hold the trigger or pinch on an edge to move the window; drag a corner to resize it.'
	String get resizeBody => 'The frame lights up as your ray approaches an edge. Hold the trigger or pinch on an edge to move the window; drag a corner to resize it.';

	/// en: 'Works on the app window, control panel and screen. The app window changes width and height; screens keep their aspect ratio.'
	String get resizeHint => 'Works on the app window, control panel and screen. The app window changes width and height; screens keep their aspect ratio.';

	/// en: 'Go back and open settings'
	String get navigationTitle => 'Go back and open settings';

	/// en: 'B / Y goes back one level: close a popup or return to the panel home, hide the panel, then return to the app. The left Menu button opens spatial settings.'
	String get navigationBody => 'B / Y goes back one level: close a popup or return to the panel home, hide the panel, then return to the app. The left Menu button opens spatial settings.';

	/// en: 'The right Meta button belongs to the system. System recenter brings the view back in front while preserving screen size and distance.'
	String get navigationHint => 'The right Meta button belongs to the system. System recenter brings the view back in front while preserving screen size and distance.';

	/// en: 'Use your hands'
	String get handsTitle => 'Use your hands';

	/// en: 'With hand tracking enabled, aim the system ray at a button, pinch your thumb and index finger, then release. Use the panel for playback, seeking and gallery navigation.'
	String get handsBody => 'With hand tracking enabled, aim the system ray at a button, pinch your thumb and index finger, then release. Use the panel for playback, seeking and gallery navigation.';

	/// en: 'Pinch outside to toggle the panel. Pinch an edge to move, a corner to resize, or pinch with both hands and spread to enlarge the screen.'
	String get handsHint => 'Pinch outside to toggle the panel. Pinch an edge to move, a corner to resize, or pinch with both hands and spread to enlarge the screen.';
}

// Path: videoDetail.cast.deviceTypes
class TranslationsVideoDetailCastDeviceTypesEn {
	TranslationsVideoDetailCastDeviceTypesEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Media Player'
	String get mediaRenderer => 'Media Player';

	/// en: 'Media Server'
	String get mediaServer => 'Media Server';

	/// en: 'Router'
	String get internetGatewayDevice => 'Router';

	/// en: 'Basic Device'
	String get basicDevice => 'Basic Device';

	/// en: 'Smart Light'
	String get dimmableLight => 'Smart Light';

	/// en: 'WLAN Access Point'
	String get wlanAccessPoint => 'WLAN Access Point';

	/// en: 'WLAN Connection Device'
	String get wlanConnectionDevice => 'WLAN Connection Device';

	/// en: 'Printer'
	String get printer => 'Printer';

	/// en: 'Scanner'
	String get scanner => 'Scanner';

	/// en: 'Digital Security Camera'
	String get digitalSecurityCamera => 'Digital Security Camera';

	/// en: 'Unknown Device'
	String get unknownDevice => 'Unknown Device';
}

// Path: videoDetail.cast.dlnaCastSheet
class TranslationsVideoDetailCastDlnaCastSheetEn {
	TranslationsVideoDetailCastDlnaCastSheetEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Remote Cast'
	String get title => 'Remote Cast';

	/// en: 'Close'
	String get close => 'Close';

	/// en: 'Searching for devices...'
	String get searchingDevices => 'Searching for devices...';

	/// en: 'Click search button to re-search for casting devices'
	String get searchPrompt => 'Click search button to re-search for casting devices';

	/// en: 'Searching'
	String get searching => 'Searching';

	/// en: 'Search Again'
	String get searchAgain => 'Search Again';

	/// en: 'No casting devices found\nPlease ensure devices are on the same network'
	String get noDevicesFound => 'No casting devices found\nPlease ensure devices are on the same network';

	/// en: 'Searching for devices, please wait...'
	String get searchingDevicesPrompt => 'Searching for devices, please wait...';

	/// en: 'Cast'
	String get cast => 'Cast';

	/// en: 'Connected to: ${deviceName}'
	String connectedTo({required Object deviceName}) => 'Connected to: ${deviceName}';

	/// en: 'No device connected'
	String get notConnected => 'No device connected';

	/// en: 'Stop Casting'
	String get stopCasting => 'Stop Casting';

	/// en: 'Search finished, ${count} device(s) found'
	String searchFinished({required Object count}) => 'Search finished, ${count} device(s) found';

	/// en: 'DLNA'
	String get protocolDlna => 'DLNA';

	/// en: 'Google Cast'
	String get protocolGoogleCast => 'Google Cast';

	/// en: 'Add manually'
	String get addByIp => 'Add manually';

	/// en: 'Add device manually'
	String get addByIpTitle => 'Add device manually';

	/// en: 'Enter the IP address of your TV or streaming box. You can usually find it under Settings → Network → Network status on the TV.'
	String get addByIpDesc => 'Enter the IP address of your TV or streaming box. You can usually find it under Settings → Network → Network status on the TV.';

	/// en: 'e.g. 192.168.1.20'
	String get addByIpHint => 'e.g. 192.168.1.20';

	/// en: 'Find'
	String get addByIpAction => 'Find';

	/// en: 'Invalid address. Enter an IPv4 address like 192.168.1.20'
	String get addByIpInvalid => 'Invalid address. Enter an IPv4 address like 192.168.1.20';

	/// en: 'No cast device found at ${host}'
	String addByIpNotFound({required Object host}) => 'No cast device found at ${host}';

	/// en: 'Can't find your device?'
	String get troubleshootTitle => 'Can\'t find your device?';

	/// en: '• Your phone/computer and the TV must be on the same Wi-Fi. Guest networks and routers with AP isolation block discovery\n• A VPN or proxy app may block discovery; turn it off and try again\n• DLNA and Google Cast (Chromecast) are supported. Apple TV (AirPlay) and some vendors' proprietary casting protocols are not; make sure DLNA / screen sharing is enabled on the TV\n• Still nothing? Tap "Add manually" and enter the TV's IP address'
	String get troubleshoot => '• Your phone/computer and the TV must be on the same Wi-Fi. Guest networks and routers with AP isolation block discovery\n• A VPN or proxy app may block discovery; turn it off and try again\n• DLNA and Google Cast (Chromecast) are supported. Apple TV (AirPlay) and some vendors\' proprietary casting protocols are not; make sure DLNA / screen sharing is enabled on the TV\n• Still nothing? Tap "Add manually" and enter the TV\'s IP address';

	late final TranslationsVideoDetailCastDlnaCastSheetFailureEn failure = TranslationsVideoDetailCastDlnaCastSheetFailureEn.internal(_root);
}

// Path: videoDetail.cast.dlnaCastSheet.failure
class TranslationsVideoDetailCastDlnaCastSheetFailureEn {
	TranslationsVideoDetailCastDlnaCastSheetFailureEn.internal(this._root);

	final Translations _root; // ignore: unused_field

	// Translations

	/// en: 'Can't reach the device. Make sure it is on the same Wi-Fi and try turning off your VPN'
	String get unreachable => 'Can\'t reach the device. Make sure it is on the same Wi-Fi and try turning off your VPN';

	/// en: 'The device did not respond'
	String get timeout => 'The device did not respond';

	/// en: 'The device can't play this video (unsupported format or the link can't be opened)'
	String get mediaRejected => 'The device can\'t play this video (unsupported format or the link can\'t be opened)';

	/// en: 'The device rejected the cast request'
	String get deviceRejected => 'The device rejected the cast request';
}

/// The flat map containing all translations for locale <en>.
/// Only for edge cases! For simple maps, use the map function of this library.
///
/// The Dart AOT compiler has issues with very large switch statements,
/// so the map is split into smaller functions (512 entries each).
extension on Translations {
	dynamic _flatMapFunction(String path) {
		return switch (path) {
			'personalProfile.personalProfile' => 'Personal Profile',
			'personalProfile.editPersonalProfile' => 'Edit Personal Profile',
			'personalProfile.avatar' => 'Avatar',
			'personalProfile.background' => 'Background',
			'personalProfile.fetchUserProfileFailed' => ({required Object error}) => 'Failed to fetch user profile: ${error}',
			'personalProfile.suggestedResolution' => ({required Object resolution, required Object size}) => 'Suggested resolution: ${resolution}, file size < ${size}',
			'personalProfile.supportedFormats' => ({required Object formats}) => 'Supported formats: ${formats}',
			'personalProfile.premiumBenefit' => ({required Object type, required Object formats}) => 'Premium users can use dynamic ${type} (${formats})',
			'personalProfile.homepageBackground' => 'Homepage Background',
			'personalProfile.basicInfo' => 'Basic Information',
			'personalProfile.nickname' => 'Nickname',
			'personalProfile.username' => 'Username',
			'personalProfile.copyUsername' => 'Copy Username',
			'personalProfile.usernameCopied' => 'Username copied',
			'personalProfile.personalIntroduction' => 'Personal Introduction',
			'personalProfile.noPersonalIntroduction' => 'No personal introduction',
			'personalProfile.clickToEdit' => 'Click to edit',
			'personalProfile.privacySettings' => 'Privacy Settings',
			'personalProfile.hideSensitiveContent' => 'Hide Sensitive Content',
			'personalProfile.hideSensitiveContentDesc' => 'Hide any videos or images containing sensitive tags.',
			'personalProfile.notificationSettings' => 'Notification Settings',
			'personalProfile.contentCommentNotification' => 'Content Comment Notification',
			'personalProfile.contentCommentNotificationDesc' => 'Notify when someone comments on your content.',
			'personalProfile.commentReplyNotification' => 'Comment Reply Notification',
			'personalProfile.commentReplyNotificationDesc' => 'Notify when someone replies to your comment.',
			'personalProfile.mentionNotification' => 'Mention Notification',
			'personalProfile.mentionNotificationDesc' => 'Notify when someone mentions you in content.',
			'personalProfile.accountInfo' => 'Account Info',
			'personalProfile.registrationTime' => 'Registration Time',
			'personalProfile.updateSettingsFailed' => ({required Object error}) => 'Failed to update settings: ${error}',
			'personalProfile.updateNotificationSettingsFailed' => ({required Object error}) => 'Failed to update notification settings: ${error}',
			'personalProfile.editNickname' => 'Edit Nickname',
			'personalProfile.nicknameCannotBeEmpty' => 'Nickname cannot be empty',
			'personalProfile.changeSuccess' => 'Change success',
			'personalProfile.unsupportedFileFormat' => 'Unsupported file format',
			'personalProfile.fileTooLarge' => ({required Object size}) => 'File size cannot exceed ${size}',
			'personalProfile.uploadFailed' => 'Upload failed',
			'personalProfile.avatarUpdatedSuccessfully' => 'Avatar updated successfully',
			'personalProfile.updateAvatarFailed' => ({required Object error}) => 'Failed to update avatar: ${error}',
			'personalProfile.backgroundUpdatedSuccessfully' => 'Background updated successfully',
			'personalProfile.updateBackgroundFailed' => ({required Object error}) => 'Failed to update background: ${error}',
			'personalProfile.editPersonalIntroduction' => 'Edit Personal Introduction',
			'personalProfile.enterPersonalIntroduction' => 'Please enter personal introduction',
			'tutorial.specialFollowFeature' => 'Special Follow',
			'tutorial.specialFollowDescription' => 'Mark the authors you watch most as special follows, then jump straight to their latest uploads from here.',
			'tutorial.stepsTitle' => 'Three steps',
			'tutorial.stepFollowAuthor' => 'Tap Follow on the author\'s video, gallery, or profile page.',
			'tutorial.stepPickSpecial' => 'Tap Followed again, then pick Special Follow from the menu.',
			'tutorial.stepSwitchHere' => 'Come back here and switch to that author with the avatar picker above.',
			'tutorial.specialFollowManagementTip' => 'Manage the special follow list under Sidebar - Following List - Special Follows.',
			'tutorial.gotIt' => 'Got it',
			'common.sort' => 'Sort',
			'common.filter' => 'Filter',
			'common.appName' => 'Love Iwara',
			'common.ok' => 'OK',
			'common.cancel' => 'Cancel',
			'common.select' => 'Select',
			'common.save' => 'Save',
			'common.delete' => 'Delete',
			'common.visit' => 'Visit',
			'common.loading' => 'Loading...',
			'common.scrollToTop' => 'Scroll to Top',
			'common.privacyHint' => 'Privacy mode is on, content is hidden',
			'common.latest' => 'Latest',
			'common.likesCount' => 'Likes',
			'common.viewsCount' => 'Views',
			'common.popular' => 'Popular',
			'common.trending' => 'Trending',
			'common.commentList' => 'Comment List',
			'common.sendComment' => 'Send Comment',
			'common.send' => 'Send',
			'common.retry' => 'Retry',
			'common.premium' => 'Premium',
			'common.follower' => 'Follower',
			'common.friend' => 'Friend',
			'common.video' => 'Video',
			'common.following' => 'Following',
			'common.expand' => 'Expand',
			'common.collapse' => 'Collapse',
			'common.cancelFriendRequest' => 'Cancel Request',
			'common.cancelSpecialFollow' => 'Cancel Special Follow',
			'common.addFriend' => 'Add Friend',
			'common.removeFriend' => 'Remove Friend',
			'common.followed' => 'Followed',
			'common.follow' => 'Follow',
			'common.unfollow' => 'Unfollow',
			'common.specialFollow' => 'Special Follow',
			'common.specialFollowed' => 'Special Followed',
			'common.gallery' => 'Gallery',
			'common.playlist' => 'Playlist',
			'common.commentPostedSuccessfully' => 'Comment Posted Successfully',
			'common.commentPostedFailed' => 'Comment Posted Failed',
			'common.success' => 'Success',
			'common.commentDeletedSuccessfully' => 'Comment Deleted Successfully',
			'common.commentUpdatedSuccessfully' => 'Comment Updated Successfully',
			'common.totalComments' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} Comment', other: '${n} Comments', ), 
			'common.writeYourCommentHere' => 'Write your comment here...',
			'common.tmpNoReplies' => 'No replies yet',
			'common.loadMore' => 'Load More',
			'common.loadingMore' => 'Loading more...',
			'common.noMoreDatas' => 'No more data',
			'common.selectTranslationLanguage' => 'Select Translation Language',
			'common.translate' => 'Translate',
			'common.translateFailedPleaseTryAgainLater' => 'Translate failed, please try again later',
			'common.translationResult' => 'Translation Result',
			'common.justNow' => 'Just Now',
			'common.minutesAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} minute ago', other: '${n} minutes ago', ), 
			'common.hoursAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} hour ago', other: '${n} hours ago', ), 
			'common.daysAgo' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} day ago', other: '${n} days ago', ), 
			'common.editedAt' => ({required Object num}) => '${num} edited',
			'common.editComment' => 'Edit Comment',
			'common.commentUpdated' => 'Comment Updated',
			'common.replyComment' => 'Reply Comment',
			'common.reply' => 'Reply',
			'common.edit' => 'Edit',
			'common.unknownUser' => 'Unknown User',
			'common.me' => 'Me',
			'common.author' => 'Author',
			'common.admin' => 'Admin',
			'common.viewReplies' => ({required Object num}) => 'View Replies (${num})',
			'common.hideReplies' => 'Hide Replies',
			'common.confirmDelete' => 'Confirm Delete',
			'common.areYouSureYouWantToDeleteThisItem' => 'Are you sure you want to delete this item?',
			'common.tmpNoComments' => 'No comments yet',
			'common.refresh' => 'Refresh',
			'common.back' => 'Back',
			'common.tips' => 'Tips',
			'common.linkIsEmpty' => 'Link is empty',
			'common.linkCopiedToClipboard' => 'Link copied to clipboard',
			'common.imageCopiedToClipboard' => 'Image copied to clipboard',
			'common.copyImageFailed' => 'Copy image failed',
			'common.mobileSaveImageIsUnderDevelopment' => 'Mobile save image is under development',
			'common.imageSavedTo' => 'Image saved to',
			'common.saveImageFailed' => 'Save image failed',
			'common.close' => 'Close',
			'common.more' => 'More',
			'common.unknownError' => 'Unknown Error',
			'common.moreFeaturesToBeDeveloped' => 'More features to be developed',
			'common.all' => 'All',
			'common.selectedRecords' => ({required Object num}) => 'Selected ${num} records',
			'common.cancelSelectAll' => 'Cancel Select All',
			'common.selectAll' => 'Select All',
			'common.invertSelection' => 'Invert Selection',
			'common.exitEditMode' => 'Exit Edit Mode',
			'common.areYouSureYouWantToDeleteSelectedItems' => ({required Object num}) => 'Are you sure you want to delete selected ${num} items?',
			'common.searchHistoryRecords' => 'Search History Records...',
			'common.settings' => 'Settings',
			'common.subscriptions' => 'Subscriptions',
			'common.videoCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} video', other: '${n} videos', ), 
			'common.share' => 'Share',
			'common.areYouSureYouWantToShareThisPlaylist' => 'Are you sure you want to share this playlist?',
			'common.editTitle' => 'Edit Title',
			'common.editMode' => 'Edit Mode',
			'common.pleaseEnterNewTitle' => 'Please enter new title',
			'common.createPlayList' => 'Create Play List',
			'common.create' => 'Create',
			'common.checkNetworkSettings' => 'Check Network Settings',
			'common.general' => 'General',
			'common.r18' => 'R18',
			'common.sensitive' => 'Sensitive',
			'common.year' => 'Year',
			'common.month' => 'Month',
			'common.tag' => 'Tag',
			'common.private' => 'Private',
			'common.noTitle' => 'No Title',
			'common.search' => 'Search',
			'common.noContent' => 'No content',
			'common.recording' => 'Recording',
			'common.paused' => 'Paused',
			'common.clear' => 'Clear',
			'common.clearSelection' => 'Clear Selection',
			'common.selectItemsToContinue' => 'Select items to continue',
			'common.andMoreItems' => ({required Object num}) => 'and ${num} more',
			'common.batchDelete' => 'Batch Delete',
			'common.user' => 'User',
			'common.post' => 'Post',
			'common.seconds' => 'Seconds',
			'common.comingSoon' => 'Coming Soon',
			'common.confirm' => 'Confirm',
			'common.hour' => 'Hour',
			'common.minute' => 'Minute',
			'common.clickToRefresh' => 'Click to Refresh',
			'common.history' => 'History',
			'common.favorites' => 'Favorites',
			'common.friends' => 'Friends',
			'common.playList' => 'Play List',
			'common.checkLicense' => 'Check License',
			'common.logout' => 'Logout',
			'common.fensi' => 'Fans',
			'common.accept' => 'Accept',
			'common.reject' => 'Reject',
			'common.clearAllHistory' => 'Clear All History',
			'common.clearAllHistoryConfirm' => 'Are you sure you want to clear all history?',
			'common.followingList' => 'Following List',
			'common.followersList' => 'Followers List',
			'common.follows' => 'Follows',
			'common.fans' => 'Fans',
			'common.followsAndFans' => 'Follows and Fans',
			'common.numViews' => 'Views',
			'common.updatedAt' => 'Updated At',
			'common.publishedAt' => 'Published At',
			'common.externalVideo' => 'External Video',
			'common.originalText' => 'Original Text',
			'common.translatedTag' => 'Translated',
			'common.translationText' => 'Translation',
			'common.alreadyInTargetLanguage' => 'Already in the target language',
			'common.translatingShort' => 'Translating',
			'common.showOriginalText' => 'Show Original Text',
			'common.showProcessedText' => 'Show Processed Text',
			'common.preview' => 'Preview',
			'common.rules' => 'Rules',
			'common.agree' => 'Agree',
			'common.disagree' => 'Disagree',
			'common.agreeToRules' => 'Agree to Rules',
			'common.tapToReread' => 'Tap to read again',
			'common.rulesRequiredHint' => 'Read and agree to the community rules before posting',
			'common.readAndAgree' => 'Read & agree',
			'common.markdownSyntaxHelp' => 'Markdown Syntax Help',
			'common.previewContent' => 'Preview Content',
			'common.characterCount' => ({required Object current, required Object max}) => '${current}/${max}',
			'common.exceedsMaxLengthLimit' => ({required Object max}) => 'Exceeds max length limit (${max})',
			'common.agreeToCommunityRules' => 'Agree to Community Rules',
			'common.createPost' => 'Create Post',
			'common.title' => 'Title',
			'common.enterTitle' => 'Please enter title',
			'common.content' => 'Content',
			'common.enterContent' => 'Please enter content',
			'common.writeYourContentHere' => 'Please enter content...',
			'common.tagBlacklist' => 'Tag Blacklist',
			'common.noData' => 'No data',
			'common.tagLimit' => 'Tag Limit',
			'common.enableFloatingButtons' => 'Enable Floating Buttons',
			'common.disableFloatingButtons' => 'Disable Floating Buttons',
			'common.enabledFloatingButtons' => 'Enabled Floating Buttons',
			'common.disabledFloatingButtons' => 'Disabled Floating Buttons',
			'common.pendingCommentCount' => 'Pending Comment Count',
			'common.joined' => ({required Object str}) => 'Joined at ${str}',
			'common.lastSeenAt' => ({required Object str}) => 'Last seen ${str}',
			'common.download' => 'Download',
			'common.selectQuality' => 'Select Quality',
			'common.videoQualitySource' => 'Source',
			'common.selectImageQuality' => 'Select image quality',
			'common.imageQualityStandard' => 'Standard',
			'common.imageQualityOriginal' => 'Original',
			'common.selectDateRange' => 'Select Date Range',
			'common.selectDateRangeHint' => 'Select date range, default is recent 30 days',
			'common.clearDateRange' => 'Clear Date Range',
			'common.deleteRecordsInDateRange' => 'Delete Records in This Range',
			'common.deleteRecordsInDateRangeConfirm' => ({required Object num}) => 'Are you sure you want to delete ${num} history records in this date range? This cannot be undone.',
			'common.noHistoryRecordsInRange' => 'No history records in this date range',
			'common.followSuccessClickAgainToSpecialFollow' => 'Followed successfully, click again to special follow',
			'common.specialFollowTip' => 'Added to special follows — pick them from the selector at the top-right of the Subscriptions page for quick access',
			'common.exitConfirmTip' => 'Are you sure you want to exit?',
			'common.error' => 'Error',
			'common.taskRunning' => 'A task is already running, please wait.',
			'common.operationCancelled' => 'Operation cancelled.',
			'common.unsavedChanges' => 'You have unsaved changes',
			'common.specialFollowsManagementTip' => 'Drag the handle to reorder • Tap the button to remove',
			'common.specialFollowsManagement' => 'Special Follows Management',
			'common.removeSpecialFollow' => 'Remove special follow',
			'common.removeSpecialFollowConfirm' => ({required Object name}) => 'Remove ${name} from special follows?',
			'common.noSpecialFollows' => 'No special follows yet',
			'common.createTimeDesc' => 'Create Time Desc',
			'common.createTimeAsc' => 'Create Time Asc',
			'common.pagination.totalItems' => ({required Object num}) => 'Total ${num} items',
			'common.pagination.jumpToPage' => 'Jump to page',
			'common.pagination.pleaseEnterPageNumber' => ({required Object max}) => 'Please enter page number (1-${max})',
			'common.pagination.pageNumber' => 'Page number',
			'common.pagination.jump' => 'Jump',
			'common.pagination.invalidPageNumber' => ({required Object max}) => 'Please enter a valid page number (1-${max})',
			'common.pagination.invalidInput' => 'Please enter a valid page number',
			'common.pagination.waterfall' => 'Waterfall',
			'common.pagination.pagination' => 'Pagination',
			'common.notice' => 'Notice',
			'common.detail' => 'Detail',
			'common.parseExceptionDestopHint' => ' - Desktop users can configure proxy in settings',
			'common.iwaraTags' => 'Iwara Tags',
			'common.tagInfo' => 'Tag Info',
			'common.tagOriginalKey' => 'Original Tag',
			'common.tagTranslation' => 'Translation',
			'common.copy' => 'Copy',
			'common.selectCopy' => 'Select & Copy',
			'common.copiedToClipboard' => 'Copied to clipboard',
			'common.showOriginalTag' => 'Show Original Tag',
			'common.showTranslatedTag' => 'Show Translation',
			'common.tagTranslationFeedback' => 'Have doubts about a translation? Give feedback',
			'common.tagLocalizationGuideTitle' => 'About Tag Localization',
			'common.tagLocalizationGuideContent' => 'The app shows Iwara\'s raw tags (e.g. mother) using the name in your current language.\n\n• When searching tags, both the translation and the original tag match.\n• Long-press / right-click a tag to view and copy its original key and translation.\n• Translations are community-maintained and best-effort — they may contain mistakes.',
			'common.likeThisVideo' => 'Like This Video',
			'common.likeThisGallery' => 'Like This Gallery',
			'common.operation' => 'Operation',
			'common.replies' => 'Replies',
			'common.externalLinkWarning' => 'External Link Warning',
			'common.externalLinkWarningMessage' => 'You are about to open an external link that is not part of iwara.tv. Please be cautious and ensure the link is safe before proceeding.',
			'common.continueToExternalLink' => 'Continue',
			'common.cancelExternalLink' => 'Cancel',
			'auth.login' => 'Login',
			'auth.logout' => 'Logout',
			'auth.email' => 'Email',
			'auth.password' => 'Password',
			'auth.loginOrRegister' => 'Login / Register',
			'auth.register' => 'Register',
			'auth.pleaseEnterEmail' => 'Please enter email',
			'auth.pleaseEnterPassword' => 'Please enter password',
			'auth.passwordMustBeAtLeast6Characters' => 'Password must be at least 6 characters',
			'auth.pleaseEnterCaptcha' => 'Please enter captcha',
			'auth.captcha' => 'Captcha',
			'auth.refreshCaptcha' => 'Refresh Captcha',
			'auth.captchaNotLoaded' => 'Captcha not loaded',
			'auth.loginSuccess' => 'Login Success',
			'auth.loginSuccessProfilePending' => 'Logged in. Loading your profile…',
			'auth.emailVerificationSent' => 'Email verification sent',
			'auth.notLoggedIn' => 'Not Logged In',
			'auth.clickToLogin' => 'Click to Login',
			'auth.logoutConfirmation' => 'Are you sure you want to logout?',
			'auth.logoutSuccess' => 'Logout Success',
			'auth.logoutFailed' => 'Logout Failed',
			'auth.usernameOrEmail' => 'Username or Email',
			'auth.pleaseEnterUsernameOrEmail' => 'Please enter username or email',
			'auth.rememberMe' => 'Remember Username',
			'auth.registerNoticeTitle' => 'Register on the official website',
			'auth.registerNoticeDescription' => 'In-app registration is no longer available. Please head to the official Iwara website to create your account, then come back here to log in.',
			'auth.registerNoticeReturnTip' => 'After registering, return here and log in with your account.',
			'auth.goToOfficialWebsite' => 'Go to official website',
			'errors.error' => 'Error',
			'errors.required' => 'This field is required',
			'errors.invalidEmail' => 'Invalid email address',
			'errors.networkError' => 'Network error, please try again',
			'errors.errorWhileFetching' => 'Error while fetching',
			'errors.commentCanNotBeEmpty' => 'Comment content cannot be empty',
			'errors.errorWhileFetchingReplies' => 'Error while fetching replies, please check network connection',
			'errors.canNotFindCommentController' => 'Can not find comment controller',
			'errors.errorWhileLoadingGallery' => 'Error while loading gallery',
			'errors.howCouldThereBeNoDataItCantBePossible' => 'How could there be no data? It can\'t be possible :<',
			'errors.unsupportedImageFormat' => ({required Object str}) => 'Unsupported image format: ${str}',
			'errors.invalidGalleryId' => 'Invalid gallery ID',
			'errors.translationFailedPleaseTryAgainLater' => 'Translation failed, please try again later',
			'errors.errorOccurred' => 'An error occurred, please try again later.',
			'errors.errorOccurredWhileProcessingRequest' => 'Error occurred while processing request',
			'errors.errorWhileFetchingDatas' => 'Error while fetching datas, please try again later',
			'errors.serviceNotInitialized' => 'Service not initialized',
			'errors.unknownType' => 'Unknown type',
			'errors.errorWhileOpeningLink' => ({required Object link}) => 'Error while opening link: ${link}',
			'errors.invalidUrl' => 'Invalid URL',
			'errors.failedToOperate' => 'Failed to operate',
			'errors.permissionDenied' => 'Permission Denied',
			'errors.youDoNotHavePermissionToAccessThisResource' => 'You do not have permission to access this resource',
			'errors.loginFailed' => 'Login Failed',
			'errors.unknownError' => 'Unknown Error',
			'errors.sessionExpired' => 'Session Expired',
			'errors.failedToFetchCaptcha' => 'Failed to fetch captcha',
			'errors.emailAlreadyExists' => 'Email already exists',
			'errors.invalidCaptcha' => 'Invalid Captcha',
			'errors.registerFailed' => 'Register Failed',
			'errors.failedToFetchComments' => 'Failed to fetch comments',
			'errors.failedToFetchImageDetail' => 'Failed to fetch image detail',
			'errors.failedToFetchImageList' => 'Failed to fetch image list',
			'errors.failedToFetchData' => 'Failed to fetch data',
			'errors.invalidParameter' => 'Invalid parameter',
			'errors.pleaseLoginFirst' => 'Please login first',
			'errors.errorWhileLoadingPost' => 'Error while loading post',
			'errors.errorWhileLoadingPostDetail' => 'Error while loading post detail',
			'errors.invalidPostId' => 'Invalid post ID',
			'errors.forceUpdateNotPermittedToGoBack' => 'Currently in force update state, cannot go back',
			'errors.pleaseLoginAgain' => 'Please login again',
			'errors.invalidLogin' => 'Invalid login, Please check your email and password',
			'errors.tooManyRequests' => 'Too many requests, please try again later',
			'errors.exceedsMaxLength' => ({required Object max}) => 'Exceeds max length: ${max}',
			'errors.contentCanNotBeEmpty' => 'Content cannot be empty',
			'errors.titleCanNotBeEmpty' => 'Title cannot be empty',
			'errors.tooManyRequestsPleaseTryAgainLaterText' => 'Too many requests, please try again later, remaining',
			'errors.remainingHours' => ({required Object num}) => '${num} hours',
			'errors.remainingMinutes' => ({required Object num}) => '${num} minutes',
			'errors.remainingSeconds' => ({required Object num}) => '${num} seconds',
			'errors.tagLimitExceeded' => ({required Object limit}) => 'Tag limit exceeded, limit: ${limit}',
			'errors.failedToRefresh' => 'Failed to refresh',
			'errors.noPermission' => 'No permission',
			'errors.resourceNotFound' => 'Resource not found',
			'errors.failedToSaveCredentials' => 'Failed to save login credentials',
			'errors.failedToLoadSavedCredentials' => 'Failed to load saved credentials',
			'errors.notFound' => 'Content not found or has been deleted',
			'errors.network.basicPrefix' => 'Network error - ',
			'errors.network.failedToConnectToServer' => 'Failed to connect to server',
			'errors.network.serverNotAvailable' => 'Server not available',
			'errors.network.requestTimeout' => 'Request timeout',
			'errors.network.unexpectedError' => 'Unexpected error',
			'errors.network.invalidResponse' => 'Invalid response',
			'errors.network.invalidRequest' => 'Invalid request',
			'errors.network.invalidUrl' => 'Invalid URL',
			'errors.network.invalidMethod' => 'Invalid method',
			'errors.network.invalidHeader' => 'Invalid header',
			'errors.network.invalidBody' => 'Invalid body',
			'errors.network.invalidStatusCode' => 'Invalid status code',
			'errors.network.serverError' => 'Server error',
			'errors.network.requestCanceled' => 'Request canceled',
			'errors.network.invalidPort' => 'Invalid port',
			'errors.network.proxyPortError' => 'Proxy port error',
			'errors.network.connectionRefused' => 'Connection refused',
			'errors.network.networkUnreachable' => 'Network unreachable',
			'errors.network.noRouteToHost' => 'No route to host',
			'errors.network.connectionFailed' => 'Connection failed',
			'errors.network.sslConnectionFailed' => 'SSL connection failed, please check your network settings',
			'friends.clickToRestoreFriend' => 'Click to restore friend',
			'friends.friendsList' => 'Friends List',
			'friends.friendRequests' => 'Friend Requests',
			'friends.friendRequestsList' => 'Friend Requests List',
			'friends.removingFriend' => 'Removing friend...',
			'friends.failedToRemoveFriend' => 'Failed to remove friend',
			'friends.cancelingRequest' => 'Canceling friend request...',
			'friends.failedToCancelRequest' => 'Failed to cancel friend request',
			'authorProfile.noMoreDatas' => 'No more data',
			'authorProfile.userProfile' => 'User Profile',
			'favorites.clickToRestoreFavorite' => 'Click to restore favorite',
			'favorites.myFavorites' => 'My Favorites',
			'favorites.batchCancelFavorite' => 'Remove selected favorites',
			'favorites.batchCancelFavoriteConfirm' => ({required Object count}) => 'Remove the ${count} selected item(s) from favorites? You can restore them by tapping the cards afterwards.',
			'favorites.batchCancelFavoriteSuccess' => ({required Object count}) => 'Removed ${count} item(s) from favorites',
			'favorites.batchCancelFavoriteResult' => ({required Object success, required Object failed}) => 'Removed ${success} item(s), ${failed} failed',
			'galleryDetail.browseInSpace' => 'Browse in space',
			'galleryDetail.galleryDetail' => 'Gallery Detail',
			'galleryDetail.viewGalleryDetail' => 'View Gallery Detail',
			'galleryDetail.zoomReset' => 'Reset zoom',
			'galleryDetail.copyLink' => 'Copy Link',
			'galleryDetail.copyImage' => 'Copy Image',
			'galleryDetail.saveAs' => 'Save As',
			'galleryDetail.saveToAlbum' => 'Save to Album',
			'galleryDetail.publishedAt' => 'Published At',
			'galleryDetail.viewsCount' => 'Views Count',
			'galleryDetail.imageLibraryFunctionIntroduction' => 'Image Library Function Introduction',
			'galleryDetail.rightClickToSaveSingleImage' => 'Right Click to Save Single Image',
			'galleryDetail.batchSave' => 'Batch Save',
			'galleryDetail.keyboardLeftAndRightToSwitch' => 'Keyboard Left and Right to Switch',
			'galleryDetail.keyboardUpAndDownToZoom' => 'Keyboard Up and Down to Zoom',
			'galleryDetail.mouseWheelToSwitch' => 'Mouse Wheel to Switch',
			'galleryDetail.ctrlAndMouseWheelToZoom' => 'CTRL + Mouse Wheel to Zoom',
			'galleryDetail.moreFeaturesToBeDiscovered' => 'More Features to Be Discovered...',
			'galleryDetail.authorOtherGalleries' => 'Author\'s Other Galleries',
			'galleryDetail.relatedGalleries' => 'Related Galleries',
			'galleryDetail.authorNoOtherGalleries' => 'No other galleries from this author',
			'galleryDetail.noRelatedGalleries' => 'No related galleries',
			'galleryDetail.scrollLeft' => 'Scroll left',
			'galleryDetail.scrollRight' => 'Scroll right',
			'galleryDetail.clickLeftAndRightEdgeToSwitchImage' => 'Click Left and Right Edge to Switch Image',
			'galleryDetail.rotateToLandscape' => 'Landscape Fullscreen',
			'galleryDetail.backToPortrait' => 'Back to Portrait',
			'playList.myPlayList' => 'My Play List',
			'playList.friendlyTips' => 'Friendly Tips',
			'playList.dearUser' => 'Dear User',
			'playList.iwaraPlayListSystemIsNotPerfectYet' => 'iwara\'s play list system is not perfect yet',
			'playList.notSupportSetCover' => 'Not support set cover',
			'playList.notSupportDeleteList' => 'Not support delete list',
			'playList.notSupportSetPrivate' => 'Not support set private',
			'playList.yesCreateListWillAlwaysExistAndVisibleToEveryone' => 'Yes... create list will always exist and visible to everyone',
			'playList.smallSuggestion' => 'Small Suggestion',
			'playList.useLikeToCollectContent' => 'If you are more concerned about privacy, it is recommended to use the "like" function to collect content',
			'playList.welcomeToDiscussOnGitHub' => 'If you have other suggestions or ideas, welcome to discuss on GitHub!',
			'playList.iUnderstand' => 'I Understand',
			'playList.searchPlaylists' => 'Search Playlists...',
			'playList.newPlaylistName' => 'New Playlist Name',
			'playList.createNewPlaylist' => 'Create New Playlist',
			'playList.videos' => 'Videos',
			'search.googleSearchScope' => 'Search Scope',
			'search.searchTags' => 'Search Tags...',
			'search.contentRating' => 'Content Rating',
			'search.removeTag' => 'Remove Tag',
			'search.pleaseEnterSearchContent' => 'Please enter search content',
			'search.exactMatch' => 'Exact',
			'search.exactMatchOnHint' => 'Matching the phrase exactly, and searching Chinese and Japanese titles too. Tap for a looser search.',
			'search.exactMatchOffHint' => 'Loose matching — Iwara splits the words up. Tap to match the exact phrase.',
			'search.tagExpansion' => 'Also search the tag',
			'search.tagExpansionOnHint' => ({required Object tags}) => 'Also searching the tag “${tags}” and its Japanese/English names — many uploads never put your word in the title.',
			'search.tagExpansionOffHint' => ({required Object tags}) => 'Searching only your exact words. Turn on to also search the tag “${tags}” and its names in other languages.',
			'search.searchHistory' => 'Search History',
			'search.searchSuggestion' => 'Search Suggestion',
			'search.usedTimes' => 'Used Times',
			'search.lastUsed' => 'Last Used',
			'search.noSearchHistoryRecords' => 'No search history',
			'search.clearSearchHistoryConfirm' => 'Are you sure you want to clear all search history? This cannot be undone.',
			'search.notSupportCurrentSearchType' => ({required Object searchType}) => 'Not support current search type ${searchType}, please wait for the update',
			'search.searchResult' => 'Search Result',
			'search.unsupportedSearchType' => ({required Object searchType}) => 'Unsupported search type: ${searchType}',
			'search.googleSearch' => 'Google Search',
			'search.googleSearchHint' => ({required Object webName}) => '${webName} \'s search function is not easy to use? Try Google Search!',
			'search.googleSearchDescription' => 'Use the :site search operator of Google Search to search for content on the site. This is very useful when searching for videos, galleries, playlists, and users.',
			'search.googleSearchKeywordsHint' => 'Enter keywords to search',
			'search.openLinkJump' => 'Open Link Jump',
			'search.googleSearchButton' => 'Google Search',
			'search.pleaseEnterSearchKeywords' => 'Please enter search keywords',
			'search.googleSearchQueryCopied' => 'Search query copied to clipboard',
			'search.googleSearchBrowserOpenFailed' => ({required Object error}) => 'Failed to open browser: ${error}',
			'search.searchRequestTimeout' => 'Request timed out, please try again later',
			'search.searchCannotConnectToServer' => 'Cannot connect to the server, please check your network connection',
			'search.searchNetworkError' => 'Network connection failed, please check your network settings or try again later',
			'search.searchFailedPleaseRetry' => 'Search failed, please try again later',
			'mediaList.personalIntroduction' => 'Introduction',
			'settings.listViewMode' => 'List View Mode',
			'settings.previewEffect' => 'Preview Effect',
			'settings.useTraditionalPaginationMode' => 'Use Traditional Pagination Mode',
			'settings.useTraditionalPaginationModeDesc' => 'Enable traditional pagination mode, disable waterfall mode. Takes effect after re-rendering the page or restarting the app',
			'settings.showVideoProgressBottomBarWhenToolbarHidden' => 'Show Video Progress Bottom Bar When Toolbar Hidden',
			'settings.showVideoProgressBottomBarWhenToolbarHiddenDesc' => 'This configuration determines whether the video progress bottom bar will be shown when the toolbar is hidden.',
			'settings.seekPreviewSize' => 'Seek Preview Size',
			'settings.seekPreviewSizeDesc' => 'How large the preview window above the progress bar is. It already follows the player size and the video\'s aspect ratio; this only nudges it.',
			'settings.seekPreviewSizeSmall' => 'Small',
			'settings.seekPreviewSizeStandard' => 'Standard',
			'settings.seekPreviewSizeLarge' => 'Large',
			'settings.seekPreviewSizeStandardDesc' => 'The size derived from the player and the video',
			'settings.showFullscreenUpNextHint' => 'Show the "Up next" handle',
			'settings.showFullscreenUpNextHintDesc' => 'Shows a small handle on the right edge of the player that opens the queue drawer (source / playlist / watch later). There is no other way in once it is off.',
			'settings.basicSettings' => 'Basic Settings',
			'settings.personalizedSettings' => 'Personalized Settings',
			'settings.otherSettings' => 'Other Settings',
			_ => null,
		} ?? switch (path) {
			'settings.searchConfig' => 'Search Config',
			'settings.thisConfigurationDeterminesWhetherThePreviousConfigurationWillBeUsedWhenPlayingVideosAgain' => 'This configuration determines whether the previous configuration will be used when playing videos again.',
			'settings.playControl' => 'Play Control',
			'settings.playbackSpeedSettings' => 'Playback & Speed',
			'settings.playbackBehaviorSettings' => 'Playback Behavior',
			'settings.enhancementSettings' => 'Theater & Enhancement',
			'settings.fastForwardTime' => 'Fast Forward Time',
			'settings.fastForwardTimeMustBeAPositiveInteger' => 'Fast forward time must be a positive integer.',
			'settings.rewindTime' => 'Rewind Time',
			'settings.rewindTimeMustBeAPositiveInteger' => 'Rewind time must be a positive integer.',
			'settings.longPressPlaybackSpeed' => 'Long Press Playback Speed',
			'settings.longPressPlaybackSpeedMustBeAPositiveNumber' => 'Long press playback speed must be a positive number.',
			'settings.defaultPlaybackSpeed' => 'Default Playback Speed',
			'settings.rememberPlaybackSpeed' => 'Remember Playback Speed',
			'settings.rememberPlaybackSpeedDesc' => 'When enabled, the speed you set in the player is saved as the default and applied automatically to new videos.',
			'settings.repeat' => 'Repeat',
			'settings.renderVerticalVideoInVerticalScreen' => 'Render Vertical Video in Vertical Screen',
			'settings.thisConfigurationDeterminesWhetherTheVideoWillBeRenderedInVerticalScreenWhenPlayingInFullScreen' => 'This configuration determines whether the video will be rendered in vertical screen when playing in full screen.',
			'settings.rememberVolume' => 'Remember Volume',
			'settings.thisConfigurationDeterminesWhetherTheVolumeWillBeKeptWhenPlayingVideosAgain' => 'This configuration determines whether the volume will be kept when playing videos again.',
			'settings.rememberBrightness' => 'Remember Brightness',
			'settings.thisConfigurationDeterminesWhetherTheBrightnessWillBeKeptWhenPlayingVideosAgain' => 'This configuration determines whether the brightness will be kept when playing videos again.',
			'settings.playControlArea' => 'Play Control Area',
			'settings.leftAndRightControlAreaWidth' => 'Left and Right Control Area Width',
			'settings.thisConfigurationDeterminesTheWidthOfTheControlAreasOnTheLeftAndRightSidesOfThePlayer' => 'This configuration determines the width of the control areas on the left and right sides of the player.',
			'settings.proxyAddressCannotBeEmpty' => 'Proxy address cannot be empty.',
			'settings.invalidProxyAddressFormatPleaseUseTheFormatOfIpPortOrDomainNamePort' => 'Invalid proxy address format. Please use the format of IP:port or domain name:port.',
			'settings.proxyNormalWork' => 'Proxy normal work.',
			'settings.testProxyFailedWithStatusCode' => ({required Object code}) => 'Test proxy failed, status code: ${code}',
			'settings.testProxyFailedWithException' => ({required Object exception}) => 'Test proxy failed, exception: ${exception}',
			'settings.proxyConfig' => 'Proxy Config',
			'settings.proxyEditor.description' => 'Enter the server address and port from your HTTP proxy app or server.',
			'settings.proxyEditor.hostLabel' => 'Server address',
			'settings.proxyEditor.portLabel' => 'Port',
			'settings.proxyEditor.fieldsHelp' => 'Use an IP address or domain name and the HTTP or mixed port from your proxy app. Pasted URLs are split automatically. Subscription links are not supported.',
			'settings.proxyEditor.hostRequired' => 'Enter a server address.',
			'settings.proxyEditor.invalidHost' => 'Enter an IP address or domain name, such as 127.0.0.1 or proxy.example.com.',
			'settings.proxyEditor.portRequired' => 'Enter a port.',
			'settings.proxyEditor.invalidPort' => 'Enter a port from 1 to 65535.',
			'settings.proxyEditor.useSystemProxy' => ({required Object address}) => 'Use ${address}',
			'settings.proxyEditor.saved' => 'Saved',
			'settings.proxyEditor.testConnection' => 'Test connection',
			'settings.proxyEditor.testing' => 'Testing…',
			'settings.proxyEditor.testSuccess' => 'This proxy can reach Google. Testing does not enable the proxy.',
			'settings.proxyEditor.testFailure' => 'Could not reach Google through this proxy. Check that your proxy app is running and the address and HTTP port are correct.',
			'settings.proxyEditor.enabled' => 'Use the saved proxy after restarting.',
			'settings.proxyEditor.disabled' => 'Use the current network connection.',
			'settings.thisIsHttpProxyAddress' => 'This is http proxy address',
			'settings.checkProxy' => 'Check Proxy',
			'settings.proxyAddress' => 'Proxy Address',
			'settings.pleaseEnterTheUrlOfTheProxyServerForExample1270018080' => 'Please enter the URL of the proxy server, for example 127.0.0.1:8080',
			'settings.enableProxy' => 'Enable Proxy',
			'settings.left' => 'Left',
			'settings.middle' => 'Middle',
			'settings.right' => 'Right',
			'settings.playerSettings' => 'Player Settings',
			'settings.networkSettings' => 'Network Settings',
			'settings.customizeYourPlaybackExperience' => 'Customize Your Playback Experience',
			'settings.chooseYourFavoriteAppAppearance' => 'Choose Your Favorite App Appearance',
			'settings.configureYourProxyServer' => 'Configure Your Proxy Server',
			'settings.settings' => 'Settings',
			'settings.themeSettings' => 'Theme Settings',
			'settings.followSystem' => 'Follow System',
			'settings.lightMode' => 'Light Mode',
			'settings.darkMode' => 'Dark Mode',
			'settings.presetTheme' => 'Preset Theme',
			'settings.basicTheme' => 'Basic Theme',
			'settings.needRestartToApply' => 'Need to restart the app to apply the settings',
			'settings.themeNeedRestartDescription' => 'The theme settings need to restart the app to apply the settings',
			'settings.about' => 'About',
			'settings.diagnosticsAndFeedback' => 'Diagnostics & Feedback',
			'settings.currentVersion' => 'Current Version',
			'settings.latestVersion' => 'Latest Version',
			'settings.checkForUpdates' => 'Check for Updates',
			'settings.update' => 'Update',
			'settings.newVersionAvailable' => 'New Version Available',
			'settings.projectHome' => 'Project Home',
			'settings.release' => 'Release',
			'settings.issueReport' => 'Issue Report',
			'settings.openSourceLicense' => 'Open Source License',
			'settings.checkForUpdatesFailed' => 'Check for updates failed, please try again later',
			'settings.autoCheckUpdate' => 'Auto Check Update',
			'settings.updateContent' => 'Update Content',
			'settings.releaseDate' => 'Release Date',
			'settings.ignoreThisVersion' => 'Ignore This Version',
			'settings.forceUpdateTip' => 'This is a mandatory update. Please update to the latest version as soon as possible',
			'settings.viewChangelog' => 'View Changelog',
			'settings.alreadyLatestVersion' => 'Already the latest version',
			'settings.appSettings' => 'App Settings',
			'settings.configureYourAppSettings' => 'Configure Your App Settings',
			'settings.history' => 'History',
			'settings.autoRecordHistory' => 'Auto Record History',
			'settings.autoRecordHistoryDesc' => 'Auto record the videos and images you have watched',
			'settings.autoDeleteHistory' => 'Auto Clean History',
			'settings.autoDeleteHistoryDesc' => 'Automatically delete browsing history older than the retention days on startup (off by default)',
			'settings.autoDeleteHistoryDays' => 'Retention Days',
			'settings.autoDeleteHistoryDaysValue' => ({required Object num}) => 'Keep the last ${num} days',
			'settings.autoDeleteHistoryDaysInvalid' => 'Please enter a valid number of days (at least 1)',
			'settings.showUnprocessedMarkdownText' => 'Show Unprocessed Markdown Text',
			'settings.showUnprocessedMarkdownTextDesc' => 'Show the original text of the markdown',
			'settings.markdown' => 'Markdown',
			'settings.activeBackgroundPrivacyMode' => 'Privacy Mode',
			'settings.activeBackgroundPrivacyModeDesc' => 'Block screenshots and screen recording, and hide the screen in the background',
			'settings.activeBackgroundPrivacyModeDescNonAndroid' => 'Hide the screen when the app goes to the background (this platform cannot block screenshots)',
			'settings.activeBackgroundPrivacyModeDescScreenshotOnly' => 'Block screenshots and screen recording',
			'settings.privacy' => 'Privacy',
			'settings.appLock' => 'App Lock',
			'settings.appLockEnabled' => 'Enable app lock',
			'settings.appLockEnabledDesc' => 'Require a PIN or biometrics to open the app; the background preview is hidden automatically',
			'settings.appLockEnabledSummary' => 'On · PIN protected',
			'settings.appLockDisabledSummary' => 'Off',
			'settings.appLockTimeout' => 'Lock after leaving app',
			'settings.appLockTimeoutDesc' => 'Time allowed in the background before authentication is required',
			'settings.appLockAfterScreenOff' => 'Lock after screen lock',
			'settings.appLockAfterScreenOffDesc' => 'Require authentication after the device screen is locked',
			'settings.appLockTimeoutDisabled' => 'Disabled',
			'settings.appLockImmediately' => 'Immediately',
			'settings.appLockSeconds' => ({required Object seconds}) => '${seconds} seconds',
			'settings.appLockMinutes' => ({required Object minutes}) => '${minutes} minutes',
			'settings.appLockUseBiometrics' => 'Use biometrics',
			'settings.appLockUseBiometricsDesc' => 'Unlock with fingerprint or face recognition',
			'settings.appLockBiometricsUnavailable' => 'No enrolled biometrics are available on this device',
			'settings.appLockSetPin' => 'Set PIN',
			'settings.appLockEnterPin' => 'Enter PIN',
			'settings.appLockConfirmPin' => 'Confirm PIN',
			'settings.appLockCurrentPin' => 'Enter current PIN',
			'settings.appLockNewPin' => 'Enter new PIN',
			'settings.appLockPinRequirements' => 'PIN must contain 4–8 digits',
			'settings.appLockPinsDoNotMatch' => 'PINs do not match',
			'settings.appLockInvalidPin' => 'Incorrect PIN',
			'settings.appLockSetupFailed' => 'Could not securely save the PIN',
			'settings.appLockDisable' => 'Enter PIN to disable app lock',
			'settings.appLockChangePin' => 'Change PIN',
			'settings.appLockNow' => 'Lock now',
			'settings.appLockUnlock' => 'Unlock',
			'settings.appLockLockedTitle' => 'Locked',
			'settings.appLockLockedDesc' => 'Authenticate to continue',
			'settings.appLockAuthenticateReason' => 'Authenticate to unlock',
			'settings.appLockEnableBiometricsReason' => 'Authenticate to enable biometric unlock',
			'settings.appLockBiometricFailed' => 'Biometric authentication was not completed',
			'settings.appLockTooManyAttempts' => ({required Object seconds}) => 'Too many attempts. Try again in ${seconds}s',
			'settings.appLockCredentialUnavailableTitle' => 'Can\'t read the app lock credential',
			'settings.appLockCredentialUnavailableDesc' => 'The system secure storage is temporarily unavailable, or the credential is corrupted. The app stays locked. Try again first; if it keeps failing you can reset the app lock, which turns it off and clears the saved PIN.',
			'settings.appLockRetry' => 'Retry',
			'settings.appLockReset' => 'Reset app lock',
			'settings.appLockResetAction' => 'Reset',
			'settings.appLockResetConfirmTitle' => 'Reset app lock?',
			'settings.appLockResetConfirmDesc' => 'This turns off the app lock and clears the saved PIN and biometric setting. You can set it up again afterwards.',
			'settings.appLockRetrySucceeded' => 'Credential read succeeded. Enter your PIN.',
			'settings.appLockRetryFailed' => 'Still unable to read the credential',
			'settings.forum' => 'Forum',
			'settings.news' => 'News',
			'settings.community' => 'Community',
			'settings.disableForumReplyQuote' => 'Disable Forum Reply Quote',
			'settings.disableForumReplyQuoteDesc' => 'Disable carrying replied floor information when replying in forum',
			'settings.theaterMode' => 'Theater Mode',
			'settings.theaterModeDesc' => 'The black bars around the video glow with soft light from the current frame, following the video',
			'settings.appLinks' => 'App Links',
			'settings.defaultBrowser' => 'Default Browse',
			'settings.defaultBrowserDesc' => 'Please open the default link configuration item in the system settings and add the iwara.tv website link',
			'settings.themeMode' => 'Theme Mode',
			'settings.themeModeDesc' => 'This configuration determines the theme mode of the app',
			'settings.glassQuality' => 'Rendering quality',
			'settings.glassQualityAuto' => 'Automatic',
			'settings.glassQualityAutoDesc' => 'Adapts to frame time; refraction can change as quality adjusts',
			'settings.glassQualityStandard' => 'Smooth',
			'settings.glassQualityPremium' => 'Full refraction',
			'settings.glassPreview' => 'Preview',
			'settings.glassOpacity' => 'Opacity',
			'settings.glassBlur' => 'Background blur (sigma)',
			'settings.glassTargetNav' => 'Navigation',
			'settings.glassTargetMenu' => 'Menu',
			'settings.glassThickness' => 'Lens thickness',
			'settings.glassRefractiveIndex' => 'Refractive index',
			'settings.glassLightIntensity' => 'Highlight intensity',
			'settings.glassSaturation' => 'Background saturation',
			'settings.glassChromaticAberration' => 'Chromatic aberration',
			'settings.glassShadows' => 'Shadows',
			'settings.glassResetParameters' => 'Restore glass defaults',
			'settings.glassEffect' => 'Interface Material',
			'settings.glassEffectDesc' => 'Chooses the material used across the app — header capsules, menus, dialog buttons and the bottom navigation bar',
			'settings.liquidGlassEffect' => 'Liquid Glass',
			'settings.liquidGlassEffectDesc' => 'Configurable glass tint, refraction and blur, with liquid interactions',
			'settings.plainGlassEffect' => 'Material',
			'settings.plainGlassEffectDesc' => 'Standard Material 3 surfaces — opaque, no blur, no shadows. Best performance and battery life',
			'settings.glassEffectIntroTitle' => 'Pick your interface material',
			'settings.glassEffectIntroContent' => 'Headers, the tab bar and menus use liquid glass — real blur and refraction. If it feels slow on your device, or you prefer something plainer, switch to Material now (opaque surfaces, no blur, no shadows).',
			'settings.glassEffectIntroHint' => 'You can change this any time in Settings → Theme → Interface Material.',
			'settings.glassEffectIntroDone' => 'Keep it',
			'settings.dynamicColor' => 'Dynamic Color',
			'settings.dynamicColorDesc' => 'This configuration determines whether the app uses dynamic color',
			'settings.useDynamicColor' => 'Use Dynamic Color',
			'settings.useDynamicColorDesc' => 'This configuration determines whether the app uses dynamic color',
			'settings.presetColors' => 'Preset Colors',
			'settings.customColors' => 'Custom Colors',
			'settings.customColorsDisabledByDynamicColor' => 'Dynamic color is on, so preset/custom colors are unavailable. Turn off dynamic color first.',
			'settings.pickColor' => 'Pick Color',
			'settings.cancel' => 'Cancel',
			'settings.confirm' => 'Confirm',
			'settings.noCustomColors' => 'No custom colors',
			'settings.recordAndRestorePlaybackProgress' => 'Record and Restore Playback Progress',
			'settings.autoPlayVideoOnFirstEnter' => 'Auto Play Video on First Enter',
			'settings.autoPlayVideoOnFirstEnterDesc' => 'This setting determines whether the video starts playing automatically when first entering the video page.',
			'settings.autoEnterFullscreen' => 'Enter Fullscreen Automatically',
			'settings.autoEnterFullscreenDesc' => 'When the player should go fullscreen on its own. Private, deleted and external videos are always left alone, as is picture-in-picture.',
			'settings.autoEnterFullscreenOff' => 'Off',
			'settings.autoEnterFullscreenOffDesc' => 'Never enter fullscreen on its own',
			'settings.autoEnterFullscreenOnPlaybackStart' => 'When Playback Starts',
			'settings.autoEnterFullscreenOnPlaybackStartDesc' => 'Go fullscreen the moment playback actually starts',
			'settings.autoEnterFullscreenOnDetailPageEnter' => 'On Opening The Video',
			'settings.autoEnterFullscreenOnDetailPageEnterDesc' => 'Go fullscreen as soon as the video page opens, without waiting for playback',
			'settings.autoEnterFullscreenKind' => 'Fullscreen Type',
			'settings.autoEnterFullscreenKindDesc' => 'Which kind of fullscreen to enter automatically. Desktop only.',
			'settings.autoEnterFullscreenKindSystem' => 'System Fullscreen',
			'settings.autoEnterFullscreenKindSystemDesc' => 'Let the window manager take the window fullscreen',
			'settings.autoEnterFullscreenKindApp' => 'App Fullscreen',
			'settings.autoEnterFullscreenKindAppDesc' => 'Keep the window as it is and turn the whole app into the player',
			'settings.autoEnterPipOnLeave' => 'Picture-in-picture when leaving',
			'settings.autoEnterPipOnLeaveDesc' => 'While a video is playing on its detail page or in fullscreen, going home or switching apps shrinks it into picture-in-picture. Not when paused, or while app lock or background privacy mode is on',
			'settings.signature' => 'Signature',
			'settings.enableSignature' => 'Enable Signature',
			'settings.enableSignatureDesc' => 'This configuration determines whether the app will add signature when replying',
			'settings.enterSignature' => 'Enter Signature',
			'settings.editSignature' => 'Edit Signature',
			'settings.signatureContent' => 'Signature Content',
			'settings.signaturePreview' => 'Preview',
			'settings.signatureSampleBody' => 'Your message goes here',
			'settings.signatureRegenerate' => 'Regenerate',
			'settings.signatureNotSet' => 'Not set',
			'settings.signatureRuleHint' => 'Your signature is appended after the body, separated by a horizontal rule. The app adds the rule for you — just write the line below.',
			'settings.signatureInsertVariable' => 'Insert a variable',
			'settings.varDate' => 'Date',
			'settings.varTime' => 'Time',
			'settings.varDatetime' => 'Date & time',
			'settings.varWeekday' => 'Weekday',
			'settings.varPlatform' => 'Platform',
			'settings.varPick' => 'Random pick',
			'settings.varTitle' => 'Title',
			'settings.varAuthor' => 'Author',
			'settings.varTags' => 'Tags',
			'settings.varSection' => 'Section',
			'settings.varReplyTo' => 'Replying to',
			'settings.varPlaytime' => 'Playback position',
			'settings.signatureContextGroup' => 'Context variables',
			'settings.signatureContextHint' => 'Filled in from wherever you post: a video page knows the title, author, tags and playback position; the forum knows the section and the floor. The column on the right shows sample values — anything that cannot be filled simply disappears when you send.',
			'settings.signatureContextValue' => 'Depends on the page',
			'settings.varFloor' => 'Floor',
			'settings.varDuration' => 'Video length',
			'settings.signatureRecipesHint' => 'Not sure what to write? Tap one to use it, then edit it. What you see below is how it will actually look.',
			'settings.recipeWatchingName' => 'What I am watching',
			'settings.recipeWatchingTemplate' => 'Watching %title% · %date%',
			'settings.recipeTimestampName' => 'Where I got to',
			'settings.recipeTimestampTemplate' => 'At %playtime% of %duration%',
			'settings.recipeHitokotoName' => 'Quote of the day',
			'settings.recipeHitokotoTemplate' => 'Quote of the day: %hitokoto%',
			'settings.recipeAiName' => 'Let the AI write it',
			'settings.recipeAiTemplate' => '%ai_hitokoto%',
			'settings.recipeReplyName' => 'Say hi when replying',
			'settings.recipeReplyTemplate' => 'Re: %reply_to% · sent from %platform%',
			'settings.recipeMoodName' => 'Rotating mood',
			'settings.recipeMoodTemplate' => 'Mood today: %pick:great|so-so|do not ask%',
			'settings.signatureRecipesTitle' => 'Examples',
			'settings.signatureRecipesMore' => 'More examples',
			'settings.signatureSceneVideo' => 'On a video',
			'settings.signatureSceneForum' => 'In the forum',
			'settings.signatureSceneAuthor' => 'On a profile',
			'settings.signatureSceneNone' => 'No context',
			'settings.signatureSceneFromHistory' => 'The sample content comes from what you watched most recently. When you actually post, it uses the page you are on.',
			'settings.signatureSceneFromDemo' => 'No history yet, so a stand-in example is used. When you actually post, it uses the page you are on.',
			'settings.signatureDemoVideoTitle' => 'Dancing in the Moonlight',
			'settings.signatureDemoAuthor' => 'Hoshino',
			'settings.signatureDemoTags' => 'mmd 4k 60fps',
			'settings.signatureDemoThreadTitle' => 'Any advice on quality settings?',
			'settings.signatureDemoSection' => 'General',
			'settings.signatureDemoQuote' => 'Slow is smooth, smooth is fast.',
			'settings.signatureDemoAiQuote' => 'That turn around the three-minute mark was worth the whole thing.',
			'settings.signatureRecipeGroupWatching' => 'While watching',
			'settings.signatureRecipeGroupReplying' => 'When replying',
			'settings.signatureRecipeGroupForum' => 'In the forum',
			'settings.signatureRecipeGroupDaily' => 'A new line every day',
			'settings.signatureRecipeGroupAi' => 'Let the AI write it',
			'settings.recipeAuthorTagsName' => 'Author and tags',
			'settings.recipeAuthorTagsTemplate' => '%author% · %tags%',
			'settings.recipeFloorName' => 'Replying to a floor',
			'settings.recipeFloorTemplate' => 'From floor %floor% · re %reply_to%',
			'settings.recipeSectionName' => 'Name the board',
			'settings.recipeSectionTemplate' => 'From the %section% board',
			'settings.recipeDailyName' => 'Date plus a quote',
			'settings.recipeDailyTemplate' => '%date% %weekday% · %hitokoto%',
			'settings.signatureSources' => 'Data sources',
			'settings.signatureAutoTranslate' => 'Translate into my language',
			'settings.signatureAutoTranslateDesc' => 'Quote sources like Hitokoto only serve Chinese. The line is translated right before it goes out.',
			'settings.signatureWizardTitle' => 'Add a data source',
			'settings.signatureWizardUrlTitle' => 'Endpoint address',
			'settings.signatureWizardUrlHint' => 'Enter a URL that returns a line of text. The button below actually calls it, so you can see what comes back.',
			'settings.signatureWizardFetch' => 'Fetch it',
			'settings.signatureWizardSkipTest' => 'Skip and just rename',
			'settings.signatureWizardPickTitle' => 'Pick the part you want',
			'settings.signatureWizardPickHint' => 'This is what that endpoint returned. Tap the line you want your signature to show.',
			'settings.signatureWizardPickPlainHint' => 'This endpoint returned plain text, so the whole thing is what gets shown.',
			'settings.signatureWizardWholeBody' => 'The whole response',
			'settings.signatureWizardNameTitle' => 'Give it a name',
			'settings.signatureWizardNameHint' => 'The name is just for you. The reference name below is what your signature uses to point at it.',
			'settings.signatureWizardNext' => 'Next',
			'settings.signatureWizardDone' => 'Done',
			'settings.signatureWizardStripHtml' => 'Remove HTML tags',
			'settings.signatureWizardAdvanced' => 'Advanced: extract with a pattern',
			'settings.signatureWizardExtractHint' => 'Regular expression; the first capture group wins',
			'settings.signatureWizardExtractMissed' => 'That pattern did not match, so the text is left as is',
			'settings.signatureWizardChooseTitle' => 'Pick a source',
			'settings.signatureWizardChooseHint' => 'Tap a ready-made one and you are done. Or point at any endpoint of your own.',
			'settings.signatureWizardCustomSource' => 'Use my own endpoint',
			'settings.signatureWizardWithOrigin' => 'Show where it came from',
			'settings.signatureWizardRandomItem' => 'Pick a different one every time',
			'settings.signatureWizardSuffixTitle' => 'Append another field',
			'settings.signatureWizardSuffixNone' => 'Nothing',
			'settings.signatureOptFlavor' => 'Content',
			'settings.signatureOptFlavorAny' => 'Anything',
			'settings.signatureOptFlavorOtaku' => 'Anime, manga & games',
			'settings.signatureOptFlavorLiterary' => 'Literature & poetry',
			'settings.signatureOptFlavorMeme' => 'Internet culture',
			'settings.signatureOptLength' => 'Length',
			'settings.signatureOptLengthAny' => 'Any length',
			'settings.signatureOptLengthShort' => 'Short lines only',
			'settings.signatureRestoreDefault' => 'Restore default',
			'settings.signatureSourceHitokoto' => 'Hitokoto (random quote)',
			'settings.signatureAiSourceName' => 'AI-written line',
			'settings.signatureEditTextHint' => 'This is the signature already written into this comment — the quote line and the AI line are plain text now, edit them however you like. Clear it to drop the signature.',
			'settings.signatureResolving' => ({required Object name}) => 'Generating ${name}…',
			'settings.signaturePendingValue' => '(generated when you send)',
			'settings.signatureAiHint' => 'A line the AI writes on the spot, new for every comment, using the AI provider you set up. Open it to see what it can see and tell it what to write.',
			'settings.signatureAiUnavailable' => 'No AI provider configured yet, so this source stays hidden in the variable panel.',
			'settings.signaturePromptReset' => 'Restore default',
			'settings.signaturePromptTry' => 'Try it',
			'settings.signaturePromptEdited' => 'edited',
			'settings.signatureAiSheetTitle' => 'How the AI line is written',
			'settings.signatureAiSeeTitle' => 'What the AI can see',
			'settings.signatureAiFactUnavailable' => 'not available here',
			'settings.signatureAiFactTapHint' => 'Tap one to insert it into your instruction below.',
			'settings.signatureAiReadReply' => 'Let it read what they said',
			'settings.signatureAiReadReplyDesc' => 'When you reply to someone, also show it the text of their comment. Off by default: those are someone else\'s words.',
			'settings.signatureAiCannotSee' => ({required Object items}) => 'Can\'t see: ${items}',
			'settings.signatureAiCannotSeeDraft' => 'the comment you\'re writing',
			'settings.signatureAiCannotSeeReply' => 'what they said',
			'settings.signatureAiCannotSeeAccount' => 'your account',
			'settings.signatureAiPrivacy' => 'What it can see is sent only to the provider you set up in AI settings.',
			'settings.signatureAiWhatTitle' => 'What should it write',
			'settings.signatureAiWhatHint' => 'A sentence or two in your own language is enough. Tap a chip above to insert it; anything this page can\'t provide simply disappears.',
			'settings.signatureAiWhatPreview' => ({required Object scene}) => 'Filled in for "${scene}"',
			'settings.signatureAiDefaultInstruction' => 'Riff on what I\'m looking at in one offhand line. Don\'t repeat the title.',
			'settings.signatureAiFormatTitle' => 'Format',
			'settings.signatureAiFormatFixed' => 'One line · no quotes · no attribution',
			'settings.signatureAiLength' => 'Length',
			'settings.signatureAiLengthShort' => 'Short · ~40 chars',
			'settings.signatureAiLengthMedium' => 'Medium · ~70 chars',
			'settings.signatureAiLengthLong' => 'Long · ~95 chars',
			'settings.signatureAiLanguage' => 'Language',
			'settings.signatureAiLanguageUi' => 'App language',
			'settings.signatureAiLanguageDraft' => 'Match my comment',
			'settings.signatureAiLanguageDraftHint' => 'Uses whatever script your comment is written in. The comment itself is never sent to the AI; if it can\'t tell, it uses the app language.',
			'settings.signatureAiAllowEmoji' => 'Allow emoji',
			'settings.signatureAiRecipesTitle' => 'Ideas',
			'settings.signatureAiRecipesHint' => 'Tap one to use its instruction, then tweak it. The line underneath is a written example; tap Try it to see a real one.',
			'settings.signatureAiExample' => 'Example',
			'settings.signatureAiRecipeNeedsReply' => 'Turn on "Let it read what they said" above first',
			'settings.signatureAiTryTitle' => 'Try it',
			'settings.signatureAiTryEmpty' => ({required Object scene}) => 'Not tried yet. It will write one using the "${scene}" context.',
			'settings.signatureAiTryNeedsProvider' => 'Set up an AI provider first to try it.',
			'settings.signatureAiWireTitle' => 'What the AI actually receives',
			'settings.signatureAiWireSystem' => 'System prompt (built from the format above)',
			'settings.signatureAiWireUser' => 'User message (what it can see + your instruction)',
			'settings.signatureDemoReplyText' => 'The camera work is so much smoother than last time. New lighting too?',
			'settings.aiRecipeFeelName' => 'A quick reaction',
			'settings.aiRecipeFeelInstruction' => 'Write the kind of line that slips out right after watching "%title%". Don\'t repeat the title.',
			'settings.aiRecipeFeelExample' => 'Didn\'t know summer could look this quiet.',
			'settings.aiRecipeRoastName' => 'Roast the title',
			'settings.aiRecipeRoastInstruction' => 'Roast the title "%title%" a little. Cheeky, not mean.',
			'settings.aiRecipeRoastExample' => 'The title is braver than the video.',
			'settings.aiRecipePraiseName' => 'Hype the creator',
			'settings.aiRecipePraiseInstruction' => 'Hype up %author% in one line. Be specific, and don\'t just shout their name.',
			'settings.aiRecipePraiseExample' => 'That timing and taste can\'t be from this planet.',
			'settings.aiRecipeHaikuName' => '5-7-5 haiku',
			'settings.aiRecipeHaikuInstruction' => 'Write a 5-7-5 haiku inspired by "%title%", with " / " between the three parts.',
			'settings.aiRecipeHaikuExample' => 'fan keeps on turning / screen light pooling on my face / night sinks one more inch',
			'settings.aiRecipeChuuniName' => 'Anime battle cry',
			'settings.aiRecipeChuuniInstruction' => 'Write a line an over-the-top anime character would shout, loosely tied to %tags%.',
			'settings.aiRecipeChuuniExample' => 'I\'ll take every last bit of this heat!',
			'settings.aiRecipeAcrosticName' => 'Tag acrostic',
			'settings.aiRecipeAcrosticInstruction' => 'Work the words from %tags% into one sentence, in order, and make it read naturally.',
			'settings.aiRecipeAcrosticExample' => 'Every frame in 4K and my heart still can\'t keep up.',
			'settings.aiRecipeGreetName' => 'Time-of-day greeting',
			'settings.aiRecipeGreetInstruction' => 'It\'s %time% right now. Say hi in a way that fits the hour, then add a passing thought.',
			'settings.aiRecipeGreetExample' => '2 a.m. and still scrolling, so sleep is off the table again.',
			'settings.aiRecipeEchoName' => 'Riff on their joke',
			'settings.aiRecipeEchoInstruction' => 'Pick up what %reply_to% just said and add one line that runs with it.',
			'settings.aiRecipeEchoExample' => 'You\'re right, and I\'m already on my third loop.',
			'settings.signatureVariablesGroup' => 'Built-in variables',
			'settings.signatureNeedsNetwork' => 'Needs network',
			'settings.signatureBuiltinSource' => 'Built-in',
			'settings.signatureSourceIdReserved' => 'That name is taken by a built-in variable',
			'settings.signatureSourcesTitle' => 'Custom data sources',
			'settings.signatureSourcesHint' => 'Point at any endpoint that returns a line of text and you can pull it into your signature.',
			'settings.signatureSourcesEmpty' => 'No data sources yet',
			'settings.signatureAddSource' => 'Add',
			'settings.signatureEditSource' => 'Edit data source',
			'settings.signatureSourceName' => 'Name',
			'settings.signatureSourceId' => 'Reference name',
			'settings.signatureSourceIdHint' => 'How your signature will refer to this source',
			'settings.signatureSourceUrl' => 'Endpoint URL',
			'settings.signatureSourcePath' => 'Value path',
			'settings.signatureSourcePathHint' => 'Leave empty if the whole response is the text. Use data.text to pick that field out of a JSON response.',
			'settings.signatureSourceTest' => 'Test',
			'settings.signatureSourceTestOk' => 'Got it',
			'settings.signatureSourceTestFailed' => 'Nothing came back',
			'settings.signatureSourceIdInvalid' => 'Reference names take lowercase letters, digits and underscores only',
			'settings.signatureSourceIdDuplicate' => 'That reference name is already taken',
			'settings.signatureSourceUrlRequired' => 'An endpoint URL is required',
			'settings.exportConfig' => 'Export App Configuration',
			'settings.exportConfigDesc' => 'Export settings and history (browsing history, playback progress, favorites, etc.) to a file for backup or transfer to another device. Download tasks are not included.',
			'settings.importConfig' => 'Import App Configuration',
			'settings.importConfigDesc' => 'Import app configuration from a file',
			'settings.exportConfigSuccess' => 'Configuration exported successfully!',
			'settings.exportConfigFailed' => 'Failed to export configuration',
			'settings.importConfigSuccess' => 'Configuration imported successfully!',
			'settings.importConfigFailed' => 'Failed to import configuration',
			'settings.exportIncludeSensitive' => 'Include sensitive info',
			'settings.exportIncludeSensitiveDesc' => 'Includes API keys, session tokens and proxy address. Only enable when backing up to your own device.',
			'settings.importConfigOverwriteWarning' => 'Importing will overwrite your current settings and history (browsing history, playback progress, favorites, etc.). Continue?',
			'settings.importConfigRestartTitle' => 'Import successful',
			'settings.importConfigRestartContent' => 'Your configuration has been imported. Please fully close and reopen the app for all changes to take effect.',
			'settings.historyUpdateLogs' => 'History Update Logs',
			'settings.noUpdateLogs' => 'No update logs available',
			'settings.versionLabel' => 'Version: {version}',
			'settings.releaseDateLabel' => 'Release Date: {date}',
			'settings.noChanges' => 'No update content available',
			'settings.interaction' => 'Interaction',
			'settings.enableVibration' => 'Enable Vibration',
			'settings.enableVibrationDesc' => 'Enable vibration feedback when interacting with the app',
			'settings.defaultKeepVideoToolbarVisible' => 'Keep Video Toolbar Visible',
			'settings.defaultKeepVideoToolbarVisibleDesc' => 'This setting determines whether the video toolbar remains visible when first entering the video page.',
			'settings.theaterModelHasPerformanceIssuesAndIDontKnowHowToFixItNowIfYouRRuningOnDeskTopYouCanOpenIt' => 'Mobile devices enable theater mode, which may cause performance issues. You can choose to enable it.',
			'settings.fullscreenOrientation' => 'Vertical Screen Orientation After Entering Fullscreen',
			'settings.fullscreenOrientationDesc' => 'This setting determines the default screen orientation when entering fullscreen (mobile only)',
			'settings.fullscreenOrientationLeftLandscape' => 'Left Landscape',
			'settings.fullscreenOrientationRightLandscape' => 'Right Landscape',
			'settings.screenFit' => 'Screen Size',
			'settings.screenFitDesc' => 'Choose how the video fills the player area.',
			'settings.rememberScreenFit' => 'Remember Screen Size',
			'settings.rememberScreenFitDesc' => 'Apply the selected size to videos opened later.',
			'settings.screenFitFit' => 'Fit',
			'settings.screenFitFitDesc' => 'Show the entire frame while keeping the aspect ratio',
			'settings.screenFitStretch' => 'Stretch',
			'settings.screenFitStretchDesc' => 'Fill the player area; the image may be distorted',
			'settings.screenFitCover' => 'Fill',
			'settings.screenFitCoverDesc' => 'Fill the player area keeping the aspect ratio; overflow is cropped',
			'settings.screenFitRatioDesc' => 'Force this aspect ratio; the image may be distorted',
			'settings.jumpLink' => 'Jump Link',
			'settings.language' => 'Language',
			'settings.languageNativeName' => 'English',
			'settings.followSystemLanguage' => 'Follow System',
			'settings.languageChangedMessage' => 'Language changed successfully, some features require restarting the app to take effect.',
			'settings.languageChanged' => 'Language setting has been changed, please restart the app to take effect.',
			'settings.keybinding.title' => 'Keyboard Shortcuts',
			'settings.keybinding.entryLabel' => 'Keyboard Shortcuts',
			'settings.keybinding.entryDesc' => 'Customize the app\'s keyboard shortcuts (mainly for desktop)',
			'settings.keybinding.desktopHint' => 'Shortcuts apply mainly to desktop keyboards; mobile usually uses gestures.',
			'settings.keybinding.resetAll' => 'Reset All to Default',
			'settings.keybinding.resetAllConfirm' => 'Reset all app shortcuts to their defaults?',
			'settings.keybinding.resetToDefault' => 'Reset to Default',
			'settings.keybinding.resetScope' => 'Reset This Section',
			'settings.keybinding.notSet' => 'Not set',
			'settings.keybinding.addShortcut' => 'Add Shortcut',
			'settings.keybinding.removeShortcut' => 'Remove this shortcut',
			'settings.keybinding.pressNewShortcut' => 'Press the new shortcut…',
			'settings.keybinding.recordingCancelHint' => 'Press Esc to cancel',
			'settings.keybinding.mouseHint' => 'You can also bind mouse side buttons (back / forward) or the middle button',
			'settings.keybinding.mouseNotSupportedInScope' => 'This area does not handle mouse buttons; use the keyboard instead',
			'settings.keybinding.capabilityKeyboardOnly' => 'This area accepts keyboard keys only',
			'settings.keybinding.capabilityKeyboardAndMouse' => 'This area accepts keyboard keys, plus the mouse middle and side buttons',
			'settings.keybinding.capabilityKeyboardAndMouseMobile' => 'This area accepts keyboard keys, plus the mouse middle and forward buttons (the back button is taken by the system)',
			'settings.keybinding.rejectMultipleButtons' => 'Press one mouse button at a time',
			'settings.keybinding.rejectPlatformBack' => 'The system already uses this for Back; binding it would go back twice',
			'settings.keybinding.detectedLabel' => 'Detected',
			'settings.keybinding.reservedKey' => 'This key is reserved by the system and cannot be bound',
			'settings.keybinding.reservedForGlobalBack' => ({required Object action}) => 'This key is bound to "${action}"; it stays reserved here so you can still leave this screen',
			'settings.keybinding.conflictTitle' => 'Shortcut Conflict',
			'settings.keybinding.conflictMessage' => ({required Object action}) => 'This combination is already bound to "${action}". Continuing will remove the existing binding.',
			'settings.keybinding.conflictContinue' => 'Bind Anyway',
			'settings.keybinding.shadowWarningTitle' => 'Global Shortcut Overlap',
			'settings.keybinding.shadowWarningMessage' => ({required Object action}) => 'This combination is bound to "${action}" globally. Binding it here will override that action inside this section only.',
			'settings.keybinding.globalShadowedMessage' => ({required Object action, required Object scope}) => 'This combination is already bound to "${action}" in ${scope}. Inside that section this global shortcut will be overridden by it.',
			'settings.keybinding.searchHint' => 'Search shortcuts…',
			'settings.keybinding.scopeGlobal' => 'Global',
			'settings.keybinding.scopeGallery' => 'Gallery',
			'settings.keybinding.scopeVideo' => 'Video',
			'settings.keybinding.categoryNavigation' => 'Navigation',
			'settings.keybinding.categoryZoom' => 'Zoom',
			'settings.keybinding.categoryPlayback' => 'Playback',
			'settings.keybinding.categorySeek' => 'Seek',
			'settings.keybinding.categoryVolume' => 'Volume',
			'settings.keybinding.categoryDisplay' => 'Display',
			'settings.keybinding.actionGlobalBack' => 'Go Back',
			'settings.keybinding.actionGalleryNext' => 'Next Photo',
			'settings.keybinding.actionGalleryPrevious' => 'Previous Photo',
			'settings.keybinding.actionGalleryZoomIn' => 'Zoom In',
			'settings.keybinding.actionGalleryZoomOut' => 'Zoom Out',
			'settings.keybinding.actionGalleryResetZoom' => 'Reset Zoom',
			'settings.keybinding.actionGalleryPlayPause' => 'Play / Pause',
			'settings.keybinding.actionGallerySeekBackward' => 'Rewind',
			'settings.keybinding.actionGallerySeekForward' => 'Fast Forward',
			'settings.keybinding.actionGalleryToggleMute' => 'Toggle Mute',
			'settings.keybinding.actionPlayPause' => 'Play / Pause',
			_ => null,
		} ?? switch (path) {
			'settings.keybinding.actionSpeedUp' => 'Increase Speed',
			'settings.keybinding.actionSpeedDown' => 'Decrease Speed',
			'settings.keybinding.actionSeekForward' => 'Seek Forward',
			'settings.keybinding.actionSeekBackward' => 'Seek Backward',
			'settings.keybinding.actionVolumeUp' => 'Volume Up',
			'settings.keybinding.actionVolumeDown' => 'Volume Down',
			'settings.keybinding.actionToggleMute' => 'Toggle Mute',
			'settings.keybinding.actionToggleFullscreen' => 'Toggle Fullscreen',
			'settings.keybinding.seekLongPressHint' => 'Hold the seek forward / backward key to trigger long-press speed mode',
			'settings.keybinding.zoomSectionTitle' => 'Picture Zoom (Fixed)',
			'settings.keybinding.zoomFixedNote' => 'The shortcuts below are fixed and cannot be changed',
			'settings.keybinding.zoomScaleLabel' => 'Zoom Picture',
			'settings.keybinding.zoomScaleHint' => 'Ctrl + Wheel',
			'settings.keybinding.zoomRotateLabel' => 'Rotate Picture',
			'settings.keybinding.zoomRotateHint' => 'Shift + Wheel',
			'settings.keybinding.zoomPinchGesture' => 'Pinch',
			'settings.keybinding.zoomTwoFingerRotateGesture' => 'Two-finger Rotate',
			'settings.gestureControl' => 'Gesture Control',
			'settings.leftDoubleTapRewind' => 'Left Double Tap Rewind',
			'settings.rightDoubleTapFastForward' => 'Right Double Tap Fast Forward',
			'settings.doubleTapPause' => 'Double Tap Pause',
			'settings.rightVerticalSwipeVolume' => 'Right Vertical Swipe Volume (Effective when entering a new page)',
			'settings.leftVerticalSwipeBrightness' => 'Left Vertical Swipe Brightness (Effective when entering a new page)',
			'settings.longPressFastForward' => 'Long Press Fast Forward',
			'settings.enableMouseHoverShowToolbar' => 'Enable Mouse Hover Show Toolbar',
			'settings.enableMouseHoverShowToolbarInfo' => 'When enabled, the video toolbar will be shown when the mouse is hovering over the player. It will be automatically hidden after 3 seconds of inactivity.',
			'settings.enableHorizontalDragSeek' => 'Horizontal Swipe to Seek',
			'settings.enableVideoGestureZoom' => 'Pinch to Zoom Video Frame',
			'settings.enableVideoGestureZoomInfo' => 'Pinch with two fingers (or Ctrl + mouse wheel on desktop) to zoom the video picture, then drag to move it around.',
			'settings.showCenterPlayPauseButton' => 'Center Play/Pause Button',
			'settings.showCenterPlayPauseButtonDesc' => 'Show the large play/pause button in the center of the player.',
			'settings.audioVideoConfig' => 'Audio Video Configuration',
			'settings.expandBuffer' => 'Expand Buffer',
			'settings.expandBufferInfo' => 'When enabled, more video is buffered ahead, so playback stalls less on unstable networks, but it uses more memory',
			'settings.videoSyncMode' => 'Video Sync Mode',
			'settings.videoSyncModeSubtitle' => 'Audio-video synchronization strategy',
			'settings.hardwareDecodingMode' => 'Hardware Decoding Mode',
			'settings.hardwareDecodingModeSubtitle' => 'Hardware decoding settings',
			'settings.enableHardwareAcceleration' => 'Enable Hardware Acceleration',
			'settings.enableHardwareAccelerationInfo' => 'Enabling hardware acceleration can improve decoding performance, but some devices may not be compatible',
			'settings.videoSyncAudio' => 'Audio Sync',
			'settings.videoSyncDisplayResample' => 'Display Resample',
			'settings.videoSyncDisplayResampleVdrop' => 'Display Resample (Drop Frames)',
			'settings.videoSyncDisplayResampleDesync' => 'Display Resample (Desync)',
			'settings.videoSyncDisplayTempo' => 'Display Tempo',
			'settings.videoSyncDisplayVdrop' => 'Display Drop Video Frames',
			'settings.videoSyncDisplayAdrop' => 'Display Drop Audio Frames',
			'settings.videoSyncDisplayDesync' => 'Display Desync',
			'settings.videoSyncDesync' => 'Desync',
			'settings.forumSettings.name' => 'Forum',
			'settings.forumSettings.configureYourForumSettings' => 'Configure Your Forum Settings',
			'settings.gallerySettings.gallerySettingsTitle' => 'Gallery Settings',
			'settings.gallerySettings.gallerySettingsSubtitle' => 'Configure gallery viewer preferences',
			'settings.gallerySettings.defaultViewerQuality' => 'Default viewer quality',
			'settings.gallerySettings.defaultViewerQualityDesc' => 'Choose which image quality to show by default when opening the gallery viewer.',
			'settings.blockSettings.title' => 'Content Block',
			'settings.blockSettings.subtitle' => 'Automatically hide videos and galleries whose title matches a keyword or pattern, that carry a blocked tag, or that come from a blocked user. All matching happens on your device — nothing is uploaded.',
			'settings.blockSettings.blocked' => 'Blocked',
			'settings.blockSettings.reveal' => 'Show',
			'settings.blockSettings.reblock' => 'Block again',
			'settings.blockSettings.why' => 'Why blocked?',
			'settings.blockSettings.manageRules' => 'Manage rules',
			'settings.blockSettings.reasonKeyword' => ({required Object value}) => 'Title contains "${value}"',
			'settings.blockSettings.reasonRegex' => ({required Object value}) => 'Title matches "${value}"',
			'settings.blockSettings.reasonUser' => 'From a blocked user',
			'settings.blockSettings.reasonTag' => ({required Object value}) => 'Tagged "${value}"',
			'settings.blockSettings.addRule' => 'Add rule',
			'settings.blockSettings.editRule' => 'Edit rule',
			'settings.blockSettings.deleteRule' => 'Delete rule',
			'settings.blockSettings.ruleType' => 'Rule type',
			'settings.blockSettings.keyword' => 'Keyword',
			'settings.blockSettings.regex' => 'Regex',
			'settings.blockSettings.userId' => 'User',
			'settings.blockSettings.tag' => 'Tag',
			'settings.blockSettings.value' => 'Text to match',
			'settings.blockSettings.caseSensitive' => 'Case sensitive',
			'settings.blockSettings.regexHint' => 'e.g. trailer|teaser',
			'settings.blockSettings.valueRequired' => 'Please enter the text to match',
			'settings.blockSettings.invalidRegex' => 'That\'s not a valid regular expression',
			'settings.blockSettings.noRules' => 'No rules yet. Tap + to add one.',
			'settings.blockSettings.blockUser' => 'Block',
			'settings.blockSettings.unblockUser' => 'Unblock',
			'settings.blockSettings.blockUserConfirm' => ({required Object name}) => 'Block "${name}"? Their videos and galleries will be hidden from lists and search.',
			'settings.blockSettings.userBlocked' => 'User blocked',
			'settings.blockSettings.userUnblocked' => 'User unblocked',
			'settings.blockSettings.selectTags' => 'Select tags',
			'settings.blockSettings.tagRequired' => 'Select at least one tag',
			'settings.blockSettings.blockTag' => 'Block this tag locally',
			'settings.blockSettings.unblockTag' => 'Unblock this tag',
			'settings.blockSettings.tagBlocked' => 'Tag blocked',
			'settings.blockSettings.tagUnblocked' => 'Tag unblocked',
			'settings.blockSettings.exportRules' => 'Export',
			'settings.blockSettings.importRules' => 'Import',
			'settings.blockSettings.importExport' => 'Import / Export',
			'settings.blockSettings.exportSuccess' => 'Rules exported',
			'settings.blockSettings.exportFailed' => 'Couldn\'t export rules',
			'settings.blockSettings.importSuccess' => ({required Object count}) => 'Imported ${count} rule(s)',
			'settings.blockSettings.importFailed' => 'Couldn\'t import rules',
			'settings.blockSettings.regexHelp' => 'Pattern help',
			'settings.blockSettings.regexHelpTitle' => 'Regex reference',
			'settings.blockSettings.regexHelpIntro' => 'A regular expression matches titles more flexibly than a plain keyword. Some common examples:',
			'settings.blockSettings.regexHelpTapHint' => 'Tap an example to fill it in.',
			'settings.blockSettings.regexEx1Pattern' => 'trailer|teaser|bonus',
			'settings.blockSettings.regexEx1Desc' => 'Match any one of these words ("|" means "or")',
			'settings.blockSettings.regexEx2Pattern' => '^\\[.*\\]',
			'settings.blockSettings.regexEx2Desc' => 'Titles that start with [brackets]',
			'settings.blockSettings.regexEx3Pattern' => 'Collection\$',
			'settings.blockSettings.regexEx3Desc' => 'Titles that end with "Collection"',
			'settings.blockSettings.regexEx4Pattern' => 'Ep\\.\\d+',
			'settings.blockSettings.regexEx4Desc' => '\\d+ is one or more digits — matches "Ep.12"',
			'settings.blockSettings.regexEx5Pattern' => '\\d{4}',
			'settings.blockSettings.regexEx5Desc' => '\\d is a digit and {4} means four in a row (e.g. a year)',
			'settings.blockSettings.regexEx1Sample' => 'New Game Teaser Out Now',
			'settings.blockSettings.regexEx2Sample' => '[Remux] Full Movie',
			'settings.blockSettings.regexEx3Sample' => 'Spring Art Collection',
			'settings.blockSettings.regexEx4Sample' => 'My Show Ep.12 Recap',
			'settings.blockSettings.regexEx5Sample' => 'Best of 2024 Highlights',
			'settings.blockSettings.regexHelpSampleLabel' => 'Example title',
			'settings.blockSettings.regexHelpMatchedTag' => 'Blocked',
			'settings.blockSettings.regexHelpNoMatch' => 'No match',
			'settings.blockSettings.regexEx6Pattern' => '[Ss]eason',
			'settings.blockSettings.regexEx6Desc' => '[Ss] matches an uppercase or lowercase S — here it catches "Season"',
			'settings.blockSettings.regexEx6Sample' => 'Final Season Trailer',
			'settings.blockSettings.regexEx7Pattern' => 'the (movie|series)',
			'settings.blockSettings.regexEx7Desc' => 'Parentheses () group alternatives — matches "the movie" or "the series"',
			'settings.blockSettings.regexEx7Sample' => 'Watch the Series Now',
			'settings.blockSettings.regexEx8Pattern' => 'seasons?',
			'settings.blockSettings.regexEx8Desc' => 's? makes the previous letter optional — matches "season" and "seasons"',
			'settings.blockSettings.regexEx8Sample' => 'Two Seasons Bundle',
			'settings.blockSettings.regexEx9Pattern' => '!+',
			'settings.blockSettings.regexEx9Desc' => '+ means one or more — matches !, !!, !!! ...',
			'settings.blockSettings.regexEx9Sample' => 'OMG!!! Must Watch',
			'settings.blockSettings.regexEx10Pattern' => 'bonus.*scene',
			'settings.blockSettings.regexEx10Desc' => '.* matches anything in between — "bonus … scene"',
			'settings.blockSettings.regexEx10Sample' => 'Bonus Deleted Scene',
			'settings.chatSettings.name' => 'Chat',
			'settings.chatSettings.configureYourChatSettings' => 'Configure Your Chat Settings',
			'settings.hardwareDecodingAuto' => 'Auto',
			'settings.hardwareDecodingAutoCopy' => 'Auto Copy',
			'settings.hardwareDecodingAutoSafe' => 'Auto Safe',
			'settings.hardwareDecodingNo' => 'Disabled',
			'settings.hardwareDecodingYes' => 'Force Enable',
			'settings.cdnDistributionStrategy' => 'Content Distribution Strategy',
			'settings.cdnDistributionStrategyDesc' => 'Select video source server distribution strategy to optimize loading speed',
			'settings.cdnDistributionStrategyLabel' => 'Distribution Strategy',
			'settings.cdnDistributionStrategyNoChange' => 'No Change (Use Original Server)',
			'settings.cdnDistributionStrategyAuto' => 'Auto Select (Fastest Server)',
			'settings.cdnDistributionStrategySpecial' => 'Specify Server',
			'settings.cdnSpecialServer' => 'Specify Server',
			'settings.cdnRefreshServerListHint' => 'Please click the button below to refresh the server list',
			'settings.cdnRefreshButton' => 'Refresh',
			'settings.cdnFastRingServers' => 'Fast Ring Servers',
			'settings.cdnRefreshServerListTooltip' => 'Refresh server list',
			'settings.cdnSpeedTestButton' => 'Speed Test',
			'settings.cdnSpeedTestingButton' => ({required Object count}) => 'Testing (${count})',
			'settings.cdnNoServerDataHint' => 'No server data available, please click the refresh button',
			'settings.cdnTestingStatus' => 'Testing',
			'settings.cdnUnreachableStatus' => 'Unreachable',
			'settings.cdnNotTestedStatus' => 'Not Tested',
			'settings.downloadSettings.downloadSettings' => 'Download Settings',
			'settings.downloadSettings.enableDownloadNotifications' => 'Download Notifications',
			'settings.downloadSettings.enableDownloadNotificationsDescription' => 'Show a system notification when a single download completes or fails',
			'settings.downloadSettings.notificationPermissionDenied' => 'Notification permission denied. In-app notifications still work; enable system notifications in settings.',
			'settings.downloadSettings.storagePermissionStatus' => 'Storage Permission Status',
			'settings.downloadSettings.accessPublicDirectoryNeedStoragePermission' => 'Access Public Directory Need Storage Permission',
			'settings.downloadSettings.checkingPermissionStatus' => 'Checking Permission Status...',
			'settings.downloadSettings.storagePermissionGranted' => 'Storage Permission Granted',
			'settings.downloadSettings.storagePermissionNotGranted' => 'Storage Permission Not Granted',
			'settings.downloadSettings.storagePermissionGrantSuccess' => 'Storage Permission Grant Success',
			'settings.downloadSettings.storagePermissionGrantFailedButSomeFeaturesMayBeLimited' => 'Storage Permission Grant Failed But Some Features May Be Limited',
			'settings.downloadSettings.storagePermissionRationale' => 'To save downloads to the folder you pick, the app needs storage access.\n\nOn Android 11 and later this means the "All files access" permission; without it, files are saved to the app-private folder instead.',
			'settings.downloadSettings.storagePermissionRationaleLegacy' => 'To save downloads to the folder you pick, the app needs storage access.\n\nWithout it, files are saved to the app-private folder instead.',
			'settings.downloadSettings.grantStoragePermission' => 'Grant Storage Permission',
			'settings.downloadSettings.customDownloadPath' => 'Custom Download Path',
			'settings.downloadSettings.customDownloadPathDescription' => 'When enabled, you can choose a custom save location for downloaded files',
			'settings.downloadSettings.customDownloadPathTip' => '💡 Tip: Selecting public directories (like Downloads folder) requires storage permission, recommend using recommended paths first',
			'settings.downloadSettings.androidWarning' => 'Android Note: Avoid selecting public directories (such as Downloads folder), recommend using app-specific directories to ensure access permissions.',
			'settings.downloadSettings.publicDirectoryPermissionTip' => '⚠️ Notice: You selected a public directory, storage permission is required for normal file downloads',
			'settings.downloadSettings.permissionRequiredForPublicDirectory' => 'Storage permission required for public directories',
			'settings.downloadSettings.currentDownloadPath' => 'Current Download Path',
			'settings.downloadSettings.actualDownloadPath' => 'Actual Download Path',
			'settings.downloadSettings.defaultAppDirectory' => 'Default App Directory',
			'settings.downloadSettings.permissionGranted' => 'Granted',
			'settings.downloadSettings.permissionRequired' => 'Permission Required',
			'settings.downloadSettings.enableCustomDownloadPath' => 'Enable Custom Download Path',
			'settings.downloadSettings.disableCustomDownloadPath' => 'Use app default path when disabled',
			'settings.downloadSettings.customDownloadPathLabel' => 'Custom Download Path',
			'settings.downloadSettings.selectDownloadFolder' => 'Select download folder',
			'settings.downloadSettings.recommendedPath' => 'Recommended Path',
			'settings.downloadSettings.selectFolder' => 'Select Folder',
			'settings.downloadSettings.filenameTemplate' => 'Filename Template',
			'settings.downloadSettings.filenameTemplateDescription' => 'Customize the naming rules for downloaded files, supports variable substitution',
			'settings.downloadSettings.videoFilenameTemplate' => 'Video Filename Template',
			'settings.downloadSettings.galleryFolderTemplate' => 'Gallery Folder Template',
			'settings.downloadSettings.imageFilenameTemplate' => 'Image Filename Template',
			'settings.downloadSettings.resetToDefault' => 'Reset to Default',
			'settings.downloadSettings.supportedVariables' => 'Supported Variables',
			'settings.downloadSettings.supportedVariablesDescription' => 'The following variables can be used in filename templates:',
			'settings.downloadSettings.copyVariable' => 'Copy Variable',
			'settings.downloadSettings.variableCopied' => 'Variable copied',
			'settings.downloadSettings.warningPublicDirectory' => 'Warning: Selected public directory may not be accessible. Recommend selecting app-specific directory.',
			'settings.downloadSettings.downloadPathUpdated' => 'Download path updated',
			'settings.downloadSettings.selectPathFailed' => 'Failed to select path',
			'settings.downloadSettings.pickerAlreadyActive' => 'The folder picker is already open',
			'settings.downloadSettings.unsupportedStorageVolume' => 'Unsupported storage location. Pick a folder on device storage or the SD card.',
			'settings.downloadSettings.recommendedPathSet' => 'Set to recommended path',
			'settings.downloadSettings.setRecommendedPathFailed' => 'Failed to set recommended path',
			'settings.downloadSettings.templateResetToDefault' => 'Reset to default template',
			'settings.downloadSettings.functionalTest' => 'Functional Test',
			'settings.downloadSettings.testInProgress' => 'Testing...',
			'settings.downloadSettings.runTest' => 'Run Test',
			'settings.downloadSettings.testDownloadPathAndPermissions' => 'Test if download path and permission configuration work properly',
			'settings.downloadSettings.testResults' => 'Test Results',
			'settings.downloadSettings.testCompleted' => 'Test completed',
			'settings.downloadSettings.testMultisegmentDomain' => 'Value domain (multi-segment / overflow / escape shapes)',
			'settings.downloadSettings.testMultisegmentPaths' => 'Multi-segment structure rendering (issue',
			'settings.downloadSettings.testPassed' => 'items passed',
			'settings.downloadSettings.testFailed' => 'Test failed',
			'settings.downloadSettings.testStoragePermissionCheck' => 'Storage Permission Check',
			'settings.downloadSettings.testStoragePermissionGranted' => 'Storage permission granted',
			'settings.downloadSettings.testStoragePermissionMissing' => 'Storage permission missing, some features may be limited',
			'settings.downloadSettings.testPermissionCheckFailed' => 'Permission check failed',
			'settings.downloadSettings.testDownloadPathValidation' => 'Download Path Validation',
			'settings.downloadSettings.testPathValidationFailed' => 'Path validation failed',
			'settings.downloadSettings.testFilenameTemplateValidation' => 'Filename Template Validation',
			'settings.downloadSettings.testAllTemplatesValid' => 'All templates are valid',
			'settings.downloadSettings.testSomeTemplatesInvalid' => 'Some templates contain invalid characters',
			'settings.downloadSettings.testTemplateValidationFailed' => 'Template validation failed',
			'settings.downloadSettings.testDirectoryOperationTest' => 'Directory Operation Test',
			'settings.downloadSettings.testDirectoryOperationNormal' => 'Directory creation and file writing are normal',
			'settings.downloadSettings.testDirectoryOperationFailed' => 'Directory operation failed',
			'settings.downloadSettings.testVideoTemplate' => 'Video Template',
			'settings.downloadSettings.testGalleryTemplate' => 'Gallery Template',
			'settings.downloadSettings.testImageTemplate' => 'Image Template',
			'settings.downloadSettings.testValid' => 'Valid',
			'settings.downloadSettings.testInvalid' => 'Invalid',
			'settings.downloadSettings.testSuccess' => 'Success',
			'settings.downloadSettings.testCorrect' => 'Correct',
			'settings.downloadSettings.testError' => 'Error',
			'settings.downloadSettings.testPath' => 'Test Path',
			'settings.downloadSettings.testBasePath' => 'Base Path',
			'settings.downloadSettings.testDirectoryCreation' => 'Directory Creation',
			'settings.downloadSettings.testFileWriting' => 'File Writing',
			'settings.downloadSettings.testFileContent' => 'File Content',
			'settings.downloadSettings.checkingPathStatus' => 'Checking path status...',
			'settings.downloadSettings.unableToGetPathStatus' => 'Unable to get path status',
			'settings.downloadSettings.actualPathDifferentFromSelected' => 'Note: Actual path differs from selected path',
			'settings.downloadSettings.grantPermission' => 'Grant Permission',
			'settings.downloadSettings.fixIssue' => 'Fix Issue',
			'settings.downloadSettings.issueFixed' => 'Issue fixed',
			'settings.downloadSettings.fixFailed' => 'Fix failed, please handle manually',
			'settings.downloadSettings.lackStoragePermission' => 'Lack storage permission',
			'settings.downloadSettings.cannotAccessPublicDirectory' => 'Cannot access public directory, need "All files access permission"',
			'settings.downloadSettings.cannotCreateDirectory' => 'Cannot create directory',
			'settings.downloadSettings.directoryNotWritable' => 'Directory not writable',
			'settings.downloadSettings.insufficientSpace' => 'Insufficient available space',
			'settings.downloadSettings.pathValid' => 'Path is valid',
			'settings.downloadSettings.validationFailed' => 'Validation failed',
			'settings.downloadSettings.usingDefaultAppDirectory' => 'Using default app directory',
			'settings.downloadSettings.appPrivateDirectory' => 'App Private Directory',
			'settings.downloadSettings.appPrivateDirectoryDesc' => 'Safe and reliable, no additional permissions required',
			'settings.downloadSettings.downloadDirectory' => 'Download Directory',
			'settings.downloadSettings.downloadDirectoryDesc' => 'System default download location, easy to manage',
			'settings.downloadSettings.moviesDirectory' => 'Movies Directory',
			'settings.downloadSettings.moviesDirectoryDesc' => 'System movies directory, recognizable by media apps',
			'settings.downloadSettings.documentsDirectory' => 'Documents Directory',
			'settings.downloadSettings.documentsDirectoryDesc' => 'iOS app documents directory',
			'settings.downloadSettings.requiresStoragePermission' => 'Requires storage permission to access',
			'settings.downloadSettings.recommendedPaths' => 'Recommended Paths',
			'settings.downloadSettings.externalAppPrivateDirectory' => 'External App Private Directory',
			'settings.downloadSettings.externalAppPrivateDirectoryDesc' => 'External storage app private directory, user accessible, larger space',
			'settings.downloadSettings.internalAppPrivateDirectory' => 'Internal App Private Directory',
			'settings.downloadSettings.internalAppPrivateDirectoryDesc' => 'App internal storage, no permissions required, smaller space',
			'settings.downloadSettings.appDocumentsDirectory' => 'App Documents Directory',
			'settings.downloadSettings.appDocumentsDirectoryDesc' => 'App-specific documents directory, safe and reliable',
			'settings.downloadSettings.downloadsFolder' => 'Downloads Folder',
			'settings.downloadSettings.downloadsFolderDesc' => 'System default download directory',
			'settings.downloadSettings.selectRecommendedDownloadLocation' => 'Select a recommended download location',
			'settings.downloadSettings.noRecommendedPaths' => 'No recommended paths available',
			'settings.downloadSettings.recommended' => 'Recommended',
			'settings.downloadSettings.requiresPermission' => 'Requires Permission',
			'settings.downloadSettings.authorizeAndSelect' => 'Authorize and Select',
			'settings.downloadSettings.select' => 'Select',
			'settings.downloadSettings.permissionAuthorizationFailed' => 'Permission authorization failed, cannot select this path',
			'settings.downloadSettings.pathValidationFailed' => 'Path validation failed',
			'settings.downloadSettings.downloadPathSetTo' => 'Download path set to',
			'settings.downloadSettings.setPathFailed' => 'Failed to set path',
			'settings.downloadSettings.variableTitle' => 'Title',
			'settings.downloadSettings.variableTitletext' => 'Plain-text title (no symbols; for external storage)',
			'settings.downloadSettings.variableAuthorcache' => 'Author first-seen name (stable across renames)',
			'settings.downloadSettings.variableAuthor' => 'Author name',
			'settings.downloadSettings.variableUsername' => 'Author username',
			'settings.downloadSettings.variableQuality' => 'Video quality',
			'settings.downloadSettings.variableFilename' => 'Original filename',
			'settings.downloadSettings.variableId' => 'Content ID',
			'settings.downloadSettings.variableCount' => 'Gallery image count',
			'settings.downloadSettings.variableDate' => 'Current date (YYYY-MM-DD)',
			'settings.downloadSettings.variableTime' => 'Current time (HH-MM-SS)',
			'settings.downloadSettings.variableDatetime' => 'Current date time (YYYY-MM-DD_HH-MM-SS)',
			'settings.downloadSettings.downloadSettingsTitle' => 'Download Settings',
			'settings.downloadSettings.downloadSettingsSubtitle' => 'Configure download path and file naming rules',
			'settings.downloadSettings.suchAsTitleQuality' => 'For example: %title_%quality',
			'settings.downloadSettings.suchAsTitleId' => 'For example: %title_%id',
			'settings.downloadSettings.suchAsTitleFilename' => 'For example: %title_%filename',
			'settings.downloadSettings.structureSection' => 'Save structure & naming',
			'settings.downloadSettings.structureSectionDescription' => 'Downloads are organized into subfolders by the scheme below. Only affects future downloads; existing files stay put.',
			'settings.downloadSettings.structureNoticeTitle' => 'New — organize downloads by author automatically',
			'settings.downloadSettings.structureNoticeBody' => 'Pick a scheme below · only affects future downloads, existing files stay put.',
			'settings.downloadSettings.presetFlat' => 'Flat',
			'settings.downloadSettings.presetFlatDesc' => 'All files sit directly in the download root',
			'settings.downloadSettings.presetAuthor' => 'By author',
			'settings.downloadSettings.presetAuthorBadge' => 'Recommended',
			'settings.downloadSettings.presetAuthorDesc' => 'One folder per author — renames don\'t split it',
			'settings.downloadSettings.presetDate' => 'By date',
			'settings.downloadSettings.presetDateDesc' => 'Grouped by download date',
			'settings.downloadSettings.presetCustomActive' => 'In use',
			'settings.downloadSettings.structurePreviewLabel' => 'Preview',
			'settings.downloadSettings.structurePreviewNote' => 'Colored segments are the organization levels — they follow the selected scheme.',
			'settings.downloadSettings.pathTooLongWarning' => 'Relative path exceeds 200 characters — saving may fail on some devices',
			'settings.downloadSettings.pathTemplateEditorEntry' => 'Custom path template',
			'settings.downloadSettings.pathTemplateEditorEntryDesc' => 'Decide folder levels and file naming yourself',
			'settings.downloadSettings.pathTemplateEditor.title' => 'Path template',
			'settings.downloadSettings.pathTemplateEditor.subtitle' => 'Auto-organize downloads into subfolders',
			'settings.downloadSettings.pathTemplateEditor.tabVideo' => 'Video',
			'settings.downloadSettings.pathTemplateEditor.tabGallery' => 'Gallery',
			'settings.downloadSettings.pathTemplateEditor.tabImage' => 'Single image',
			'settings.downloadSettings.pathTemplateEditor.previewLabel' => 'Preview — the actual save result after cleaning',
			'settings.downloadSettings.pathTemplateEditor.galleryPreviewLabel' => 'Preview — gallery template names the folder (inner images use the image ID)',
			'settings.downloadSettings.pathTemplateEditor.addFolder' => 'Add a folder level',
			'settings.downloadSettings.pathTemplateEditor.folderCapReached' => 'Folder level limit reached',
			'settings.downloadSettings.pathTemplateEditor.folderSegmentHint' => '%authorcache, a variable or plain text',
			'settings.downloadSettings.pathTemplateEditor.fileSegmentHint' => 'e.g. %title_%quality',
			'settings.downloadSettings.pathTemplateEditor.videoCapNote' => ({required Object max}) => 'The .mp4 extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels',
			'settings.downloadSettings.pathTemplateEditor.imageCapNote' => ({required Object max}) => 'The original extension is added automatically · typing / inside a segment splits it into two levels · up to ${max} folder levels',
			'settings.downloadSettings.pathTemplateEditor.galleryCapNote' => ({required Object max}) => 'Gallery template is all folder segments, up to ${max} levels · inner images keep the image ID naming',
			'settings.downloadSettings.pathTemplateEditor.trayHint' => 'Tap to insert at the cursor · long-press for details',
			'settings.downloadSettings.pathTemplateEditor.emptySegment' => 'Empty segment',
			'settings.downloadSettings.pathTemplateEditor.emptySegmentSaveBlocked' => 'Cannot save — fill in or remove the empty segment(s)',
			'settings.downloadSettings.pathTemplateEditor.tooManySegmentsSaveBlocked' => 'Cannot save — too many path segments (max 4). Merge or remove some',
			'settings.downloadSettings.pathTemplateEditor.templateInvalidSaveBlocked' => 'Cannot save — the template contains invalid characters',
			'settings.downloadSettings.pathTemplateEditor.variableInserted' => 'Variable inserted',
			'settings.downloadSettings.pathTemplateEditor.savedToast' => 'Saved — only affects future downloads',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryContent' => 'Content',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryAuthor' => 'Author',
			'settings.downloadSettings.pathTemplateEditor.trayCategoryTime' => 'Time',
			'settings.downloadSettings.pathTemplateEditor.chipTitletext' => 'Plain-text title',
			'settings.downloadSettings.pathTemplateEditor.chipAuthorcache' => 'Author · fixed',
			'settings.downloadSettings.pathTemplateEditor.chipDate' => 'Date',
			'settings.downloadSettings.pathTemplateEditor.chipTime' => 'Time',
			'settings.downloadSettings.pathTemplateEditor.chipDatetime' => 'Date & time',
			'settings.downloadSettings.pathTemplateEditor.chipCount' => 'Index',
			'favoriteTags.title' => 'Favorite Tags',
			'favoriteTags.emptyIwara' => 'No favorite Iwara tags yet',
			'favoriteTags.emptyOreno3d' => 'No favorites yet',
			'favoriteTags.addIwaraTag' => 'Add Iwara tag',
			'favoriteTags.quickPickHint' => 'Favorited items appear as quick picks in search.',
			'favoriteTags.pickerTitle' => 'Select Oreno3D',
			'favoriteTags.searchHint' => 'Search by name or original',
			'favoriteTags.worksCount' => ({required num n}) => (_root.$meta.cardinalResolver ?? PluralResolvers.cardinal('en'))(n, one: '${n} work', other: '${n} works', ), 
			'favoriteTags.browseEntry' => 'Browse origin / character / tag',
			'favoriteTags.favoritesSection' => 'Favorites',
			'favoriteTags.addFavorite' => 'Add',
			'favoriteTags.iwaraTitle' => 'Favorite Iwara Tags',
			'favoriteTags.oreno3dTitle' => 'Favorite Oreno3D Tags',
			'favoriteTags.changeTag' => 'Change tag',
			'favoriteTags.switchToText' => 'Text search',
			'oreno3d.name' => 'Oreno3D',
			'oreno3d.tags' => 'Tags',
			'oreno3d.characters' => 'Characters',
			'oreno3d.origin' => 'Origin',
			'oreno3d.thirdPartyTagsExplanation' => 'The **tags**, **characters**, and **origin** information displayed here are provided by the third-party site **Oreno3D** for reference only.\n\nSince this information source is only available in Japanese, it currently lacks internationalization adaptation.\n\nIf you are interested in contributing to internationalization efforts, please visit the repository to help improve it!',
			'oreno3d.sortTypes.hot' => 'Hot',
			'oreno3d.sortTypes.favorites' => 'Favorites',
			'oreno3d.sortTypes.latest' => 'Latest',
			'oreno3d.sortTypes.popularity' => 'Popular',
			'oreno3d.errors.requestFailed' => 'Request failed, status code',
			'oreno3d.errors.connectionTimeout' => 'Connection timeout, please check network connection',
			'oreno3d.errors.sendTimeout' => 'Send request timeout',
			'oreno3d.errors.receiveTimeout' => 'Receive response timeout',
			'oreno3d.errors.badCertificate' => 'Certificate verification failed',
			'oreno3d.errors.resourceNotFound' => 'Requested resource not found',
			'oreno3d.errors.accessDenied' => 'Access denied, may require authentication or permission',
			'oreno3d.errors.serverError' => 'Internal server error',
			'oreno3d.errors.serviceUnavailable' => 'Service temporarily unavailable',
			'oreno3d.errors.requestCancelled' => 'Request cancelled',
			'oreno3d.errors.connectionError' => 'Network connection error, please check network settings',
			'oreno3d.errors.networkRequestFailed' => 'Network request failed',
			'oreno3d.errors.searchVideoError' => 'Unknown error occurred while searching videos',
			'oreno3d.errors.getPopularVideoError' => 'Unknown error occurred while getting popular videos',
			'oreno3d.errors.getVideoDetailError' => 'Unknown error occurred while getting video details',
			'oreno3d.errors.parseVideoDetailError' => 'Unknown error occurred while getting and parsing video details',
			'oreno3d.errors.downloadFileError' => 'Unknown error occurred while downloading file',
			'oreno3d.loading.gettingVideoInfo' => 'Getting video information...',
			'oreno3d.loading.cancel' => 'Cancel',
			'oreno3d.messages.videoNotFoundOrDeleted' => 'Video not found or has been deleted',
			'oreno3d.messages.unableToGetVideoPlayLink' => 'Unable to get video playback link',
			'oreno3d.messages.getVideoDetailFailed' => 'Failed to get video details',
			'signIn.pleaseLoginFirst' => 'Please login first',
			'signIn.alreadySignedInToday' => 'You have already signed in today!',
			'signIn.youDidNotStickToTheSignIn' => 'You did not stick to the sign in.',
			'signIn.signInSuccess' => 'Sign in successfully!',
			'signIn.signInFailed' => 'Sign in failed, please try again later',
			'signIn.consecutiveSignIns' => 'Consecutive Sign Ins',
			'signIn.failureReason' => 'Failure Reason',
			'signIn.selectDateRange' => 'Select Date Range',
			'signIn.startDate' => 'Start Date',
			'signIn.endDate' => 'End Date',
			'signIn.invalidDate' => 'Invalid Date',
			'signIn.invalidDateRange' => 'Invalid Date Range',
			'signIn.errorFormatText' => 'Date Format Error',
			'signIn.errorInvalidText' => 'Invalid Date Range',
			'signIn.errorInvalidRangeText' => 'Invalid Date Range',
			'signIn.dateRangeCantBeMoreThanOneYear' => 'Date range cannot be more than one year',
			'signIn.signIn' => 'Sign In',
			'signIn.signInRecord' => 'Sign In Record',
			'signIn.totalSignIns' => 'Total Sign Ins',
			'signIn.pleaseSelectSignInStatus' => 'Please select sign in status',
			'subscriptions.pleaseLoginFirstToViewYourSubscriptions' => 'Please login first to view your subscriptions.',
			'subscriptions.selectUser' => 'Select User',
			'subscriptions.noSubscribedUsers' => 'No subscribed users',
			'subscriptions.showAllSubscribedUsersContent' => 'Show all subscribed users content',
			'videoDetail.pipMode' => 'PiP Mode',
			'videoDetail.pipUnsupported' => 'Picture-in-picture is not supported on this device',
			'videoDetail.pipEnterFailed' => 'Failed to enter picture-in-picture',
			'videoDetail.pipEnterOnLeaveHint' => 'The system blocked picture-in-picture for now. Go to the home screen and it will open automatically',
			'videoDetail.resumeFromLastPosition' => ({required Object position}) => 'Resume from last position: ${position}',
			'videoDetail.resumedFromHistoryTip' => ({required Object position}) => 'Resumed from ${position}',
			'videoDetail.restartFromBeginning' => 'Start over',
			'videoDetail.dismissResumeTip' => 'Dismiss',
			'videoDetail.localInfo.videoInfo' => 'Video Info',
			'videoDetail.localInfo.currentQuality' => 'Current Quality',
			'videoDetail.localInfo.duration' => 'Duration',
			'videoDetail.localInfo.resolution' => 'Resolution',
			'videoDetail.localInfo.frameRate' => 'Frame rate',
			'videoDetail.localInfo.frameRateValue' => ({required Object fps}) => '${fps} fps',
			'videoDetail.localInfo.frameRateInterpolated' => ({required Object fps, required Object from}) => '${fps} fps (interpolated, original ${from} fps)',
			'videoDetail.localInfo.frameRateHasInterpolated' => ({required Object fps, required Object to}) => '${fps} fps (original, ${to} fps version available)',
			'videoDetail.localInfo.fileInfo' => 'File Info',
			'videoDetail.localInfo.fileName' => 'File Name',
			'videoDetail.localInfo.fileSize' => 'File Size',
			'videoDetail.localInfo.filePath' => 'File Path',
			'videoDetail.localInfo.copyPath' => 'Copy Path',
			'videoDetail.localInfo.openFolder' => 'Open Folder',
			'videoDetail.localInfo.pathCopiedToClipboard' => 'Path copied to clipboard',
			'videoDetail.localInfo.openFolderFailed' => 'Failed to open folder',
			'videoDetail.videoIdIsEmpty' => 'Video ID is empty',
			'videoDetail.videoInfoIsEmpty' => 'Video info is empty',
			'videoDetail.thisIsAPrivateVideo' => 'This is a private video',
			'videoDetail.getVideoInfoFailed' => 'Get video info failed, please try again later',
			'videoDetail.noVideoSourceFound' => 'No video source found',
			'videoDetail.sourceFileMissingOnServer' => 'The video file is missing on the Iwara server (HTTP 404), so it will not play on the website either. The server may be having problems; try again later.',
			'videoDetail.qualityFileMissingOnServer' => ({required Object quality}) => 'The “${quality}” file is missing on the server (HTTP 404). Pick another quality from the quality menu.',
			'videoDetail.playbackRetryExhausted' => 'The video failed to open several times in a row, so automatic retries have stopped. Tap retry to try again later.',
			'videoDetail.tagCopiedToClipboard' => ({required Object tagId}) => 'Tag "${tagId}" copied to clipboard',
			'videoDetail.errorLoadingVideo' => 'Error loading video',
			'videoDetail.play' => 'Play',
			'videoDetail.pause' => 'Pause',
			'videoDetail.exitAppFullscreen' => 'Exit App Fullscreen',
			'videoDetail.enterAppFullscreen' => 'Enter App Fullscreen',
			'videoDetail.exitSystemFullscreen' => 'Exit System Fullscreen',
			'videoDetail.enterSystemFullscreen' => 'Enter System Fullscreen',
			'videoDetail.seekTo' => 'Seek To',
			'videoDetail.switchResolution' => 'Switch Resolution',
			'videoDetail.switchPlaybackSpeed' => 'Switch Playback Speed',
			'videoDetail.rewindSeconds' => ({required Object num}) => 'Rewind ${num} seconds',
			'videoDetail.fastForwardSeconds' => ({required Object num}) => 'Fast Forward ${num} seconds',
			'videoDetail.playbackSpeedIng' => ({required Object rate}) => 'Playing at ${rate}x speed',
			'videoDetail.brightness' => 'Brightness',
			'videoDetail.brightnessLowest' => 'Brightness is lowest',
			'videoDetail.volume' => 'Volume',
			'videoDetail.volumeMuted' => 'Volume is muted',
			'videoDetail.restoreDefaultZoom' => 'Restore',
			'videoDetail.gestureGuide.sampleVideo' => 'Sample video',
			'videoDetail.gestureGuide.title' => 'Gestures & Interaction Guide',
			'videoDetail.gestureGuide.viewGuide' => 'Gestures & Interaction Guide',
			'videoDetail.gestureGuide.firstTimeIntro' => 'Take a few seconds to learn the player gestures. You can reopen this guide anytime from the player settings.',
			'videoDetail.gestureGuide.startWatching' => 'Got it, start watching',
			'videoDetail.gestureGuide.basicTitle' => 'Basic Controls',
			'videoDetail.gestureGuide.zoomTitle' => 'Zoom / Rotate / Pan',
			'videoDetail.gestureGuide.restoreTip' => 'Tap the "Restore" button at the bottom-right to reset zoom, rotation and position.',
			'videoDetail.gestureGuide.mTap' => 'Single tap: show / hide controls',
			'videoDetail.gestureGuide.mDoubleTap' => 'Double tap: rewind (left) / pause (center) / fast-forward (right)',
			'videoDetail.gestureGuide.mHorizontalDrag' => 'Horizontal swipe: seek',
			'videoDetail.gestureGuide.mVerticalDrag' => 'Vertical swipe: brightness (left) / volume (right)',
			'videoDetail.gestureGuide.mLongPress' => 'Long press: temporary speed-up',
			'videoDetail.gestureGuide.mPinch' => 'Two-finger pinch: zoom the picture',
			'videoDetail.gestureGuide.mRotate' => 'Two-finger rotate: rotate the picture',
			'videoDetail.gestureGuide.dTap' => 'Click: show / hide controls',
			'videoDetail.gestureGuide.dDoubleTap' => 'Double click: rewind (left) / pause (center) / fast-forward (right)',
			'videoDetail.gestureGuide.dKeys' => 'Seek keys: tap to jump back / forward, hold to speed up; speed keys: step the playback speed during normal play; Space: play / pause',
			'videoDetail.gestureGuide.dTrackpadPinch' => 'Trackpad pinch: zoom the picture',
			'videoDetail.gestureGuide.dTrackpadRotate' => 'Trackpad rotate: rotate the picture',
			'videoDetail.gestureGuide.dCtrlWheel' => 'Ctrl + wheel: zoom around the cursor',
			'videoDetail.gestureGuide.dShiftWheel' => 'Shift + wheel: rotate around the cursor',
			'videoDetail.gestureGuide.quest.title' => 'Get comfortable in Quest',
			'videoDetail.gestureGuide.quest.intro' => 'See which control does what, then try it in your space.',
			'videoDetail.gestureGuide.quest.videoTab' => 'Spatial video',
			'videoDetail.gestureGuide.quest.galleryTab' => 'Spatial gallery',
			'videoDetail.gestureGuide.quest.scopeNote' => 'For screens and windows in your Quest space. Reopen anytime from player settings.',
			'videoDetail.gestureGuide.quest.catalog' => 'Explore the controls',
			'videoDetail.gestureGuide.quest.lessonCount' => ({required Object current, required Object total}) => '${current} of ${total}',
			'videoDetail.gestureGuide.quest.previous' => 'Previous',
			'videoDetail.gestureGuide.quest.next' => 'Next control',
			'videoDetail.gestureGuide.quest.replay' => 'Replay demo',
			'videoDetail.gestureGuide.quest.pauseDemo' => 'Pause demo',
			'videoDetail.gestureGuide.quest.resumeDemo' => 'Resume demo',
			'videoDetail.gestureGuide.quest.looping' => 'Control demo',
			'videoDetail.gestureGuide.quest.still' => 'Still illustration',
			'videoDetail.gestureGuide.quest.done' => 'Got it, continue',
			'videoDetail.gestureGuide.quest.leftController' => 'Left hand',
			'videoDetail.gestureGuide.quest.rightController' => 'Right hand',
			'videoDetail.gestureGuide.quest.trigger' => 'Index trigger',
			_ => null,
		} ?? switch (path) {
			'videoDetail.gestureGuide.quest.grip' => 'Grip button',
			'videoDetail.gestureGuide.quest.bothGrips' => 'Both grip buttons',
			'videoDetail.gestureGuide.quest.stick' => 'Thumbstick',
			'videoDetail.gestureGuide.quest.handTracking' => 'Hand tracking',
			'videoDetail.gestureGuide.quest.ready' => 'Ready',
			'videoDetail.gestureGuide.quest.press' => 'Press',
			'videoDetail.gestureGuide.quest.hold' => 'Hold',
			'videoDetail.gestureGuide.quest.release' => 'Release',
			'videoDetail.gestureGuide.quest.result' => 'See the result',
			'videoDetail.gestureGuide.quest.pinch' => 'Pinch',
			'videoDetail.gestureGuide.quest.selectTitle' => 'Point and select',
			'videoDetail.gestureGuide.quest.selectBody' => 'Aim the ray at a button, then press and release the index trigger. Use it for play, settings and sliders on the control panel.',
			'videoDetail.gestureGuide.quest.selectHint' => 'The index trigger is behind the button face. The grip button on the inner handle grabs windows.',
			'videoDetail.gestureGuide.quest.panelTitle' => 'Show or hide the panel',
			'videoDetail.gestureGuide.quest.panelBody' => 'Point outside the control panel, then tap the index trigger to show or hide it. With hand tracking, a quick pinch outside the panel does the same.',
			'videoDetail.gestureGuide.quest.panelHint' => 'Use a short tap without dragging. Holding and moving is a drag, not a panel toggle.',
			'videoDetail.gestureGuide.quest.playTitle' => 'Play and pause',
			'videoDetail.gestureGuide.quest.playBody' => 'Point away from the control panel and press A on the right or X on the left to play or pause. You can also select the panel’s play button.',
			'videoDetail.gestureGuide.quest.playHint' => 'This default shortcut can be disabled in spatial player settings. When pointing at the panel, input goes to the panel.',
			'videoDetail.gestureGuide.quest.seekTitle' => 'Scrub with the stick',
			'videoDetail.gestureGuide.quest.seekBody' => 'Nudge either stick left or right for a 5-second step. Hold it to scrub faster while previewing the target time. Release to commit the seek.',
			'videoDetail.gestureGuide.quest.seekHint' => 'Keep that controller’s ray off the control panel. A stick pointing at the panel scrolls the panel instead.',
			'videoDetail.gestureGuide.quest.browseTitle' => 'Browse with the stick',
			'videoDetail.gestureGuide.quest.browseBody' => 'Move either stick left or right for the previous or next item; hold to keep browsing. You can also select a thumbnail in the filmstrip.',
			'videoDetail.gestureGuide.quest.browseHint' => 'Videos in a gallery are items too. Pointing at the control panel makes the stick scroll the panel.',
			'videoDetail.gestureGuide.quest.swipeTitle' => 'Drag across to turn a page',
			'videoDetail.gestureGuide.quest.swipeBody' => 'Aim at the image, hold the index trigger and drag left. Release after the page-turn cue to advance; drag right to go back. A pinch-and-drag works too.',
			'videoDetail.gestureGuide.quest.swipeHint' => 'Images must be at 1× to turn pages by dragging. Gallery videos support it too. The stage stays still until you release.',
			'videoDetail.gestureGuide.quest.zoomTitle' => 'Zoom into the image',
			'videoDetail.gestureGuide.quest.zoomBody' => 'Aim at a detail in the image, hold the index trigger, then push the stick up to zoom in or down to zoom out. Zoom is anchored where you pressed.',
			'videoDetail.gestureGuide.quest.zoomHint' => 'This enlarges the image inside its window. Without holding the image, up/down adjusts viewing distance.',
			'videoDetail.gestureGuide.quest.panTitle' => 'Pan and restore the image',
			'videoDetail.gestureGuide.quest.panBody' => 'Once zoomed in, hold the index trigger and drag to look around. Double-tap the image to zoom to 2.5× or restore it. With hands, pinch twice quickly.',
			'videoDetail.gestureGuide.quest.panHint' => 'Dragging pans a zoomed image. Restore to 1× before dragging to turn pages.',
			'videoDetail.gestureGuide.quest.slideshowTitle' => 'Start a slideshow',
			'videoDetail.gestureGuide.quest.slideshowBody' => 'On an image, A / X starts or pauses the slideshow. The panel offers 3, 5, 10 or 20-second intervals and standard or original image quality.',
			'videoDetail.gestureGuide.quest.slideshowHint' => 'On a gallery video, A / X controls that video’s playback. The controller shortcut must be enabled in settings.',
			'videoDetail.gestureGuide.quest.moveTitle' => 'Grab and move the screen',
			'videoDetail.gestureGuide.quest.moveBody' => 'Hold the grip button on the inner handle, move the controller to position the screen, then release. While watching, you can grab the screen without aiming at it.',
			'videoDetail.gestureGuide.quest.moveHint' => 'Aiming at the app window or control panel grabs that window first. In panoramic video, gripping adjusts orientation.',
			'videoDetail.gestureGuide.quest.scaleTitle' => 'Resize with both hands',
			'videoDetail.gestureGuide.quest.scaleBody' => 'Hold both grip buttons. Spread your hands to enlarge the screen, or bring them together to shrink it. With hand tracking, hold a pinch in both hands.',
			'videoDetail.gestureGuide.quest.scaleHint' => 'For flat or curved screens, including the gallery stage. Keep rays off the control panel. This resizes the whole screen.',
			'videoDetail.gestureGuide.quest.distanceTitle' => 'Adjust viewing distance',
			'videoDetail.gestureGuide.quest.distanceBody' => 'Push the stick up to move the screen away, or down to bring it closer. While grabbing a window, up/down moves that window. Adjust volume on the panel.',
			'videoDetail.gestureGuide.quest.distanceHint' => 'Point away from the control panel. Holding an image changes up/down to image zoom; panoramic videos adjust the view instead.',
			'videoDetail.gestureGuide.quest.resizeTitle' => 'Use the edges and corners',
			'videoDetail.gestureGuide.quest.resizeBody' => 'The frame lights up as your ray approaches an edge. Hold the trigger or pinch on an edge to move the window; drag a corner to resize it.',
			'videoDetail.gestureGuide.quest.resizeHint' => 'Works on the app window, control panel and screen. The app window changes width and height; screens keep their aspect ratio.',
			'videoDetail.gestureGuide.quest.navigationTitle' => 'Go back and open settings',
			'videoDetail.gestureGuide.quest.navigationBody' => 'B / Y goes back one level: close a popup or return to the panel home, hide the panel, then return to the app. The left Menu button opens spatial settings.',
			'videoDetail.gestureGuide.quest.navigationHint' => 'The right Meta button belongs to the system. System recenter brings the view back in front while preserving screen size and distance.',
			'videoDetail.gestureGuide.quest.handsTitle' => 'Use your hands',
			'videoDetail.gestureGuide.quest.handsBody' => 'With hand tracking enabled, aim the system ray at a button, pinch your thumb and index finger, then release. Use the panel for playback, seeking and gallery navigation.',
			'videoDetail.gestureGuide.quest.handsHint' => 'Pinch outside to toggle the panel. Pinch an edge to move, a corner to resize, or pinch with both hands and spread to enlarge the screen.',
			'videoDetail.home' => 'Home',
			'videoDetail.videoPlayer' => 'Video Player',
			'videoDetail.videoPlayerInfo' => 'Video Player Info',
			'videoDetail.moreSettings' => 'More Settings',
			'videoDetail.videoPlayerFeatureInfo' => 'Video Player Feature Info',
			'videoDetail.autoRewind' => 'Auto Rewind',
			'videoDetail.rewindAndFastForward' => 'Rewind and Fast Forward',
			'videoDetail.volumeAndBrightness' => 'Volume and Brightness',
			'videoDetail.centerAreaDoubleTapPauseOrPlay' => 'Center Area Double Tap Pause or Play',
			'videoDetail.showVerticalVideoInFullScreen' => 'Show Vertical Video in Full Screen',
			'videoDetail.keepLastVolumeAndBrightness' => 'Keep Last Volume and Brightness',
			'videoDetail.setProxy' => 'Set Proxy',
			'videoDetail.moreFeaturesToBeDiscovered' => 'More Features to Be Discovered...',
			'videoDetail.videoPlayerSettings' => 'Video Player Settings',
			'videoDetail.commentCount' => ({required Object num}) => '${num} comments',
			'videoDetail.writeYourCommentHere' => 'Write your comment here...',
			'videoDetail.authorOtherVideos' => 'Author\'s Other Videos',
			'videoDetail.relatedVideos' => 'Related Videos',
			'videoDetail.privateVideo' => 'This is a private video',
			'videoDetail.externalVideo' => 'This is an external video',
			'videoDetail.openInBrowser' => 'Open in Browser',
			'videoDetail.resourceDeleted' => 'This video seems to have been deleted :/',
			'videoDetail.noDownloadUrl' => 'No download URL',
			'videoDetail.startDownloading' => 'Start downloading',
			'videoDetail.downloadFailed' => 'Download failed, please try again later',
			'videoDetail.downloadSuccess' => 'Download success',
			'videoDetail.download' => 'Download',
			'videoDetail.downloadManager' => 'Download Manager',
			'videoDetail.resourceNotFound' => 'Resource not found',
			'videoDetail.videoLoadError' => 'Video load error',
			'videoDetail.authorNoOtherVideos' => 'Author has no other videos',
			'videoDetail.noRelatedVideos' => 'No related videos',
			'videoDetail.player.errorWhileLoadingVideoSource' => 'Error while loading video source',
			'videoDetail.player.errorWhileSettingUpListeners' => 'Error while setting up listeners',
			'videoDetail.player.serverFaultDetectedAutoSwitched' => 'Server fault detected, automatically switched route and retrying',
			'videoDetail.skeleton.fetchingVideoInfo' => 'Fetching video info...',
			'videoDetail.skeleton.fetchingVideoSources' => 'Fetching video sources...',
			'videoDetail.skeleton.loadingVideo' => 'Loading video...',
			'videoDetail.skeleton.applyingSolution' => 'Applying solution...',
			'videoDetail.skeleton.addingListeners' => 'Connecting to video server...',
			'videoDetail.skeleton.successFecthVideoDurationInfo' => 'Successfully fetched video duration, starting to load video...',
			'videoDetail.skeleton.successFecthVideoHeightInfo' => 'Loading completed',
			'videoDetail.cast.dlnaCast' => 'Cast',
			'videoDetail.cast.unableToStartCastingSearch' => ({required Object error}) => 'Failed to start casting search: ${error}',
			'videoDetail.cast.startCastingTo' => ({required Object deviceName}) => 'Start casting to ${deviceName}',
			'videoDetail.cast.castFailed' => ({required Object error}) => 'Cast failed: ${error}\nPlease try to re-search for devices or switch networks',
			'videoDetail.cast.castStopped' => 'Cast stopped',
			'videoDetail.cast.deviceTypes.mediaRenderer' => 'Media Player',
			'videoDetail.cast.deviceTypes.mediaServer' => 'Media Server',
			'videoDetail.cast.deviceTypes.internetGatewayDevice' => 'Router',
			'videoDetail.cast.deviceTypes.basicDevice' => 'Basic Device',
			'videoDetail.cast.deviceTypes.dimmableLight' => 'Smart Light',
			'videoDetail.cast.deviceTypes.wlanAccessPoint' => 'WLAN Access Point',
			'videoDetail.cast.deviceTypes.wlanConnectionDevice' => 'WLAN Connection Device',
			'videoDetail.cast.deviceTypes.printer' => 'Printer',
			'videoDetail.cast.deviceTypes.scanner' => 'Scanner',
			'videoDetail.cast.deviceTypes.digitalSecurityCamera' => 'Digital Security Camera',
			'videoDetail.cast.deviceTypes.unknownDevice' => 'Unknown Device',
			'videoDetail.cast.currentPlatformNotSupported' => 'Current platform does not support casting',
			'videoDetail.cast.unableToGetVideoUrl' => 'Unable to get video URL, please try again later',
			'videoDetail.cast.stopCasting' => 'Stop casting',
			'videoDetail.cast.dlnaCastSheet.title' => 'Remote Cast',
			'videoDetail.cast.dlnaCastSheet.close' => 'Close',
			'videoDetail.cast.dlnaCastSheet.searchingDevices' => 'Searching for devices...',
			'videoDetail.cast.dlnaCastSheet.searchPrompt' => 'Click search button to re-search for casting devices',
			'videoDetail.cast.dlnaCastSheet.searching' => 'Searching',
			'videoDetail.cast.dlnaCastSheet.searchAgain' => 'Search Again',
			'videoDetail.cast.dlnaCastSheet.noDevicesFound' => 'No casting devices found\nPlease ensure devices are on the same network',
			'videoDetail.cast.dlnaCastSheet.searchingDevicesPrompt' => 'Searching for devices, please wait...',
			'videoDetail.cast.dlnaCastSheet.cast' => 'Cast',
			'videoDetail.cast.dlnaCastSheet.connectedTo' => ({required Object deviceName}) => 'Connected to: ${deviceName}',
			'videoDetail.cast.dlnaCastSheet.notConnected' => 'No device connected',
			'videoDetail.cast.dlnaCastSheet.stopCasting' => 'Stop Casting',
			'videoDetail.cast.dlnaCastSheet.searchFinished' => ({required Object count}) => 'Search finished, ${count} device(s) found',
			'videoDetail.cast.dlnaCastSheet.protocolDlna' => 'DLNA',
			'videoDetail.cast.dlnaCastSheet.protocolGoogleCast' => 'Google Cast',
			'videoDetail.cast.dlnaCastSheet.addByIp' => 'Add manually',
			'videoDetail.cast.dlnaCastSheet.addByIpTitle' => 'Add device manually',
			'videoDetail.cast.dlnaCastSheet.addByIpDesc' => 'Enter the IP address of your TV or streaming box. You can usually find it under Settings → Network → Network status on the TV.',
			'videoDetail.cast.dlnaCastSheet.addByIpHint' => 'e.g. 192.168.1.20',
			'videoDetail.cast.dlnaCastSheet.addByIpAction' => 'Find',
			'videoDetail.cast.dlnaCastSheet.addByIpInvalid' => 'Invalid address. Enter an IPv4 address like 192.168.1.20',
			'videoDetail.cast.dlnaCastSheet.addByIpNotFound' => ({required Object host}) => 'No cast device found at ${host}',
			'videoDetail.cast.dlnaCastSheet.troubleshootTitle' => 'Can\'t find your device?',
			'videoDetail.cast.dlnaCastSheet.troubleshoot' => '• Your phone/computer and the TV must be on the same Wi-Fi. Guest networks and routers with AP isolation block discovery\n• A VPN or proxy app may block discovery; turn it off and try again\n• DLNA and Google Cast (Chromecast) are supported. Apple TV (AirPlay) and some vendors\' proprietary casting protocols are not; make sure DLNA / screen sharing is enabled on the TV\n• Still nothing? Tap "Add manually" and enter the TV\'s IP address',
			'videoDetail.cast.dlnaCastSheet.failure.unreachable' => 'Can\'t reach the device. Make sure it is on the same Wi-Fi and try turning off your VPN',
			'videoDetail.cast.dlnaCastSheet.failure.timeout' => 'The device did not respond',
			'videoDetail.cast.dlnaCastSheet.failure.mediaRejected' => 'The device can\'t play this video (unsupported format or the link can\'t be opened)',
			'videoDetail.cast.dlnaCastSheet.failure.deviceRejected' => 'The device rejected the cast request',
			'videoDetail.likeAvatars.dialogTitle' => 'Who\'s secretly liking',
			'videoDetail.likeAvatars.dialogDescription' => 'Curious who they are? Flip through this "Like Album"~',
			'videoDetail.likeAvatars.closeTooltip' => 'Close',
			'videoDetail.likeAvatars.retry' => 'Retry',
			'videoDetail.likeAvatars.noLikesYet' => 'No one has appeared here yet. Be the first!',
			'videoDetail.likeAvatars.pageInfo' => ({required Object page, required Object totalPages, required Object totalCount}) => 'Page ${page} / ${totalPages} · Total ${totalCount} people',
			'videoDetail.likeAvatars.prevPage' => 'Previous Page',
			'videoDetail.likeAvatars.nextPage' => 'Next Page',
			'share.sharePlayList' => 'Share Play List',
			'share.wowDidYouSeeThis' => 'Wow, did you see this?',
			'share.nameIs' => 'Name is',
			'share.clickLinkToView' => 'Click link to view',
			'share.iReallyLikeThis' => 'I really like this',
			'share.shareFailed' => 'Share failed, please try again later',
			'share.share' => 'Share',
			'share.shareAsImage' => 'Share as Image',
			'share.shareAsText' => 'Share as Text',
			'share.shareAsImageDesc' => 'Share the video cover as an image',
			'share.shareAsTextDesc' => 'Share the video details as text',
			'share.shareAsImageFailed' => 'Share the video cover as an image failed, please try again later',
			'share.shareAsTextFailed' => 'Share the video details as text failed, please try again later',
			'share.shareVideo' => 'Share Video',
			'share.authorIs' => 'Author is',
			'share.shareGallery' => 'Share Gallery',
			'share.galleryTitleIs' => 'Gallery title is',
			'share.galleryAuthorIs' => 'Gallery author is',
			'share.shareUser' => 'Share User',
			'share.userNameIs' => 'User name is',
			'share.userAuthorIs' => 'User author is',
			'share.comments' => 'Comments',
			'share.shareThread' => 'Share Thread',
			'share.views' => 'Views',
			'share.sharePost' => 'Share Post',
			'share.postTitleIs' => 'Post title is',
			'share.postAuthorIs' => 'Post author is',
			'markdown.markdownSyntax' => 'Markdown Syntax',
			'markdown.iwaraSpecialMarkdownSyntax' => 'Iwara Special Markdown Syntax',
			'markdown.internalLink' => 'Internal Link',
			'markdown.supportAutoConvertLinkBelow' => 'Support auto convert link below:',
			'markdown.mentionUser' => 'Mention User',
			'markdown.mentionUserDescription' => 'Input @ followed by username, will be automatically converted to user link',
			'markdown.markdownBasicSyntax' => 'Markdown Basic Syntax',
			'markdown.paragraphAndLineBreak' => 'Paragraph and Line Break',
			'markdown.paragraphAndLineBreakDescription' => 'Paragraphs are separated by a line, and two spaces at the end of the line will be converted to a line break',
			'markdown.paragraphAndLineBreakSyntax' => 'This is the first paragraph\n\nThis is the second paragraph\nThis line ends with two spaces  \nwill be converted to a line break',
			'markdown.textStyle' => 'Text Style',
			'markdown.textStyleDescription' => 'Use special symbols to surround text to change style',
			'markdown.textStyleSyntax' => '**Bold Text**\n*Italic Text*\n~~Strikethrough Text~~\n`Code Text`',
			'markdown.quote' => 'Quote',
			'markdown.quoteDescription' => 'Use > symbol to create quote, multiple > to create multi-level quote',
			'markdown.quoteSyntax' => '> This is a first-level quote\n>> This is a second-level quote',
			'markdown.list' => 'List',
			'markdown.listDescription' => 'Create ordered list with number+dot, create unordered list with -',
			'markdown.listSyntax' => '1. First item\n2. Second item\n\n- Unordered item\n  - Subitem\n  - Another subitem',
			'markdown.linkAndImage' => 'Link and Image',
			'markdown.linkAndImageDescription' => 'Link format: [text](URL)\nImage format: ![description](URL)',
			'markdown.linkAndImageSyntax' => ({required Object link, required Object imgUrl}) => '[link text](${link})\n![image description](${imgUrl})',
			'markdown.title' => 'Title',
			'markdown.titleDescription' => 'Use # symbol to create title, number to show level',
			'markdown.titleSyntax' => '# First-level title\n## Second-level title\n### Third-level title',
			'markdown.separator' => 'Separator',
			'markdown.separatorDescription' => 'Create separator with three or more - symbols',
			'markdown.separatorSyntax' => '---',
			'markdown.syntax' => 'Syntax',
			'forum.attachQuote' => 'Attach quote',
			'forum.replyToFloor' => ({required Object floor, required Object username}) => 'Reply #${floor} @${username}',
			'forum.removeQuote' => 'Remove quote',
			'forum.recent' => 'Recent',
			'forum.category' => 'Category',
			'forum.lastReply' => 'Last Reply',
			'forum.sitewide.badge' => 'Sitewide',
			'forum.sitewide.title' => 'Sitewide Announcement',
			'forum.sitewide.readMore' => 'Read more',
			'forum.errors.pleaseSelectCategory' => 'Please select a category',
			'forum.errors.threadLocked' => 'This thread is locked, cannot reply',
			'forum.createPost' => 'Create Post',
			'forum.title' => 'Title',
			'forum.enterTitle' => 'Enter Title',
			'forum.content' => 'Content',
			'forum.enterContent' => 'Enter Content',
			'forum.writeYourContentHere' => 'Write your content here...',
			'forum.posts' => 'Posts',
			'forum.threads' => 'Threads',
			'forum.forum' => 'Forum',
			'forum.createThread' => 'Create Thread',
			'forum.selectCategory' => 'Select Category',
			'forum.cooldownRemaining' => ({required Object minutes, required Object seconds}) => 'Cooldown remaining ${minutes} minutes ${seconds} seconds',
			'forum.groups.administration' => 'Administration',
			'forum.groups.global' => 'Global',
			'forum.groups.chinese' => 'Chinese',
			'forum.groups.japanese' => 'Japanese',
			'forum.groups.korean' => 'Korean',
			'forum.groups.other' => 'Other',
			'forum.leafNames.announcements' => 'Announcements',
			'forum.leafNames.feedback' => 'Feedback',
			'forum.leafNames.support' => 'Support',
			'forum.leafNames.general' => 'General',
			'forum.leafNames.guides' => 'Guides',
			'forum.leafNames.questions' => 'Questions',
			'forum.leafNames.requests' => 'Requests',
			'forum.leafNames.sharing' => 'Sharing',
			'forum.leafNames.general_zh' => 'General',
			'forum.leafNames.questions_zh' => 'Questions',
			'forum.leafNames.requests_zh' => 'Requests',
			'forum.leafNames.support_zh' => 'Support',
			'forum.leafNames.general_ja' => 'General',
			'forum.leafNames.questions_ja' => 'Questions',
			'forum.leafNames.requests_ja' => 'Requests',
			'forum.leafNames.support_ja' => 'Support',
			'forum.leafNames.korean' => 'Korean',
			'forum.leafNames.other' => 'Other',
			'forum.leafDescriptions.announcements' => 'Official important notifications and announcements',
			'forum.leafDescriptions.feedback' => 'Feedback on the website\'s features and services',
			'forum.leafDescriptions.support' => 'Help to resolve website-related issues',
			'forum.leafDescriptions.general' => 'Discuss any topic',
			'forum.leafDescriptions.guides' => 'Share your experiences and tutorials',
			'forum.leafDescriptions.questions' => 'Raise your inquiries',
			'forum.leafDescriptions.requests' => 'Post your requests',
			'forum.leafDescriptions.sharing' => 'Share interesting content',
			'forum.leafDescriptions.general_zh' => 'Discuss any topic',
			'forum.leafDescriptions.questions_zh' => 'Raise your inquiries',
			'forum.leafDescriptions.requests_zh' => 'Post your requests',
			'forum.leafDescriptions.support_zh' => 'Help to resolve website-related issues',
			'forum.leafDescriptions.general_ja' => 'Discuss any topic',
			'forum.leafDescriptions.questions_ja' => 'Raise your inquiries',
			'forum.leafDescriptions.requests_ja' => 'Post your requests',
			'forum.leafDescriptions.support_ja' => 'Help to resolve website-related issues',
			'forum.leafDescriptions.korean' => 'Discussions related to Korean',
			'forum.leafDescriptions.other' => 'Other unclassified content',
			'forum.reply' => 'Reply',
			'forum.pendingReview' => 'Pending Review',
			'forum.floorNotFound' => 'That post no longer exists',
			'forum.floorNotLoadedYet' => 'That post is further up — load more replies to jump to it',
			'forum.editedAt' => 'Edited At',
			'forum.copySuccess' => 'Copied to clipboard',
			'forum.copySuccessForMessage' => ({required Object str}) => 'Copied to clipboard: ${str}',
			'forum.editReply' => 'Edit Reply',
			'forum.editTitle' => 'Edit Title',
			'forum.submit' => 'Submit',
			'notifications.errors.unsupportedNotificationType' => 'Unsupported notification type',
			'notifications.errors.unknownUser' => 'Unknown user',
			'notifications.errors.unsupportedNotificationTypeWithType' => ({required Object type}) => 'Unsupported notification type: ${type}',
			'notifications.errors.unknownNotificationType' => 'Unknown notification type',
			'notifications.notifications' => 'Notifications',
			'notifications.profile' => 'Profile',
			'notifications.postedNewComment' => 'Posted new comment',
			'notifications.inYour' => 'In your',
			'notifications.video' => 'Video',
			'notifications.repliedYourVideoComment' => 'Replied your video comment',
			'notifications.copyInfoToClipboard' => 'Copy notification info to clipboard',
			'notifications.copySuccess' => 'Copied to clipboard',
			'notifications.copySuccessForMessage' => ({required Object str}) => 'Copied to clipboard: ${str}',
			'notifications.markAllAsRead' => 'Mark all as read',
			'notifications.markAllAsReadSuccess' => 'All notifications have been marked as read',
			'notifications.markAllAsReadFailed' => 'Mark all as read failed',
			'notifications.markSelectedAsRead' => 'Mark selected as read',
			'notifications.markSelectedAsReadSuccess' => 'Selected notifications have been marked as read',
			'notifications.markSelectedAsReadFailed' => 'Mark selected as read failed',
			'notifications.markAsRead' => 'Mark as read',
			'notifications.markAsReadSuccess' => 'Notification has been marked as read',
			'notifications.markAsReadFailed' => 'Notification marked as read failed',
			'notifications.notificationTypeHelp' => 'Notification Type Help',
			'notifications.dueToLackOfNotificationTypeDetails' => 'Due to the lack of notification type details, the supported types may not cover the messages you currently receive',
			'notifications.helpUsImproveNotificationTypeSupport' => 'If you are willing to help us improve the support for notification types',
			'notifications.helpUsImproveNotificationTypeSupportLongText' => '1. 📋 Copy the notification information\n2. 🐞 Submit an issue to the project repository\n\n⚠️ Note: Notification information may contain personal privacy, if you do not want to public, you can also send it to the project author by email.',
			'notifications.goToRepository' => 'Go to Repository',
			'notifications.copy' => 'Copy',
			'notifications.commentApproved' => 'Comment Approved',
			'notifications.repliedYourProfileComment' => 'Replied your profile comment',
			'notifications.kReplied' => 'replied to your comment on',
			'notifications.kCommented' => 'commented on your',
			'notifications.kVideo' => 'video',
			'notifications.kGallery' => 'gallery',
			'notifications.kProfile' => 'profile',
			'notifications.kThread' => 'thread',
			'notifications.kPost' => 'post',
			'notifications.kCommentSection' => 'comment section',
			'notifications.kApprovedComment' => 'Comment approved',
			'notifications.kApprovedVideo' => 'Video approved',
			'notifications.kApprovedGallery' => 'Gallery approved',
			'notifications.kApprovedThread' => 'Thread approved',
			'notifications.kApprovedPost' => 'Post approved',
			'notifications.kApprovedForumPost' => 'Forum post approved',
			'notifications.kRejectedContent' => 'Content review rejected',
			'notifications.kWarning' => 'Warning from the site',
			'notifications.kWarningHint' => 'The moderators issued a warning on your account. Please follow the community rules. See the website for details.',
			'notifications.kUnknownType' => 'Unknown notification type',
			'conversation.errors.pleaseSelectAUser' => 'Please select a user',
			'conversation.errors.pleaseEnterATitle' => 'Please enter a title',
			'conversation.errors.clickToSelectAUser' => 'Click to select a user',
			'conversation.errors.loadFailedClickToRetry' => 'Load failed, click to retry',
			'conversation.errors.loadFailed' => 'Load failed',
			'conversation.errors.clickToRetry' => 'Click to retry',
			'conversation.errors.noMoreConversations' => 'No more conversations',
			'conversation.conversation' => 'Conversation',
			'conversation.startConversation' => 'Start Conversation',
			'conversation.noConversation' => 'No conversation',
			'conversation.selectFromLeftListAndStartConversation' => 'Select from left list and start conversation',
			'conversation.title' => 'Title',
			'conversation.body' => 'Body',
			'conversation.selectAUser' => 'Select a user',
			'conversation.searchUsers' => 'Search users...',
			'conversation.tmpNoConversions' => 'No conversions',
			'conversation.deleteThisMessage' => 'Delete this message',
			'conversation.deleteThisMessageSubtitle' => 'This operation cannot be undone',
			'conversation.writeMessageHere' => 'Write message here...',
			'conversation.lastMessageFromMe' => 'You: ',
			'conversation.sendMessage' => 'Send message',
			'splash.errors.initializationFailed' => 'Initialization failed, please restart the app',
			'splash.preparing' => 'Preparing...',
			'splash.initializing' => 'Initializing...',
			'splash.loading' => 'Loading...',
			'splash.ready' => 'Ready',
			'splash.initializingMessageService' => 'Initializing message service...',
			'download.errors.imageModelNotFound' => 'Image model not found',
			'download.errors.downloadFailed' => 'Download failed',
			'download.errors.videoInfoNotFound' => 'Video info not found',
			'download.errors.downloadTaskAlreadyExists' => 'Download task already exists',
			'download.errors.downloadTaskSavePathConflict' => 'The save path is already in use by another task',
			'download.errors.videoAlreadyDownloaded' => 'Video already downloaded',
			'download.errors.downloadFailedForMessage' => ({required Object errorInfo}) => 'Add download task failed: ${errorInfo}',
			'download.errors.userPausedDownload' => 'User paused download',
			'download.errors.unknown' => 'Unknown',
			'download.errors.fileSystemError' => ({required Object errorInfo}) => 'File system error: ${errorInfo}',
			'download.errors.unknownError' => ({required Object errorInfo}) => 'Unknown error: ${errorInfo}',
			'download.errors.writeFileFailedForMessage' => ({required Object errorInfo}) => 'Failed to write file: ${errorInfo}',
			'download.errors.connectionTimeout' => 'Connection timeout',
			'download.errors.sendTimeout' => 'Send timeout',
			'download.errors.receiveTimeout' => 'Receive timeout',
			'download.errors.serverError' => ({required Object errorInfo}) => 'Server error: ${errorInfo}',
			'download.errors.unknownNetworkError' => 'Unknown network error',
			'download.errors.sslHandshakeFailed' => 'SSL handshake failed, please check your network',
			'download.errors.connectionFailed' => 'Connection failed, please check your network',
			'download.errors.serviceIsClosing' => 'Download service is closing',
			'download.errors.partialDownloadFailed' => 'Partial content download failed',
			'download.errors.noDownloadTask' => 'No download task',
			'download.errors.taskNotFoundOrDataError' => 'Task not found or data error',
			'download.errors.fileNotFound' => 'File not found',
			'download.errors.openFolderFailed' => 'Failed to open folder',
			'download.errors.copyDownloadUrlFailed' => 'Failed to copy download URL',
			'download.errors.openFolderFailedWithMessage' => ({required Object message}) => 'Failed to open folder: ${message}',
			'download.errors.directoryNotFound' => 'Directory not found',
			'download.errors.copyFailed' => 'Copy failed',
			'download.errors.openFileFailed' => 'Failed to open file',
			'download.errors.openFileFailedWithMessage' => ({required Object message}) => 'Failed to open file: ${message}',
			'download.errors.playLocallyFailed' => 'Failed to play locally',
			'download.errors.playLocallyFailedWithMessage' => ({required Object message}) => 'Failed to play locally: ${message}',
			'download.errors.noDownloadSource' => 'No download source',
			'download.errors.noDownloadSourceNowPleaseWaitInfoLoaded' => 'No download source, please wait for information loading to be completed and try again',
			'download.errors.noActiveDownloadTask' => 'No active download task',
			'download.errors.noFailedDownloadTask' => 'No failed download task',
			'download.errors.noCompletedDownloadTask' => 'No completed download task',
			'download.errors.taskAlreadyCompletedDoNotAdd' => 'Task already completed, do not add again',
			'download.errors.linkExpiredTryAgain' => 'Link expired, trying to get new download link',
			'download.errors.linkExpiredTryAgainSuccess' => 'Link expired, trying to get new download link success',
			'download.errors.linkExpiredTryAgainFailed' => 'Link expired, trying to get new download link failed',
			'download.errors.taskDeleted' => 'Task deleted',
			'download.errors.unsupportedImageFormat' => ({required Object format}) => 'Unsupported image format: ${format}',
			'download.errors.deleteFileError' => 'Failed to delete file, possibly because the file is being used by another process',
			'download.errors.deleteTaskError' => 'Failed to delete task',
			'download.errors.canNotRefreshVideoTask' => 'Failed to refresh video task',
			'download.errors.videoRemovedCanNotRefresh' => 'This video was deleted or no longer exists, so the download link cannot be refreshed',
			'download.errors.videoInaccessibleCanNotRefresh' => 'This video is not accessible, it may be private or you may need to sign in again',
			'download.errors.videoQualityGone' => 'This quality is no longer offered, please add the download again',
			'download.errors.refreshLinkNetworkFailed' => 'Network error, the download link cannot be refreshed right now, please try again later',
			'download.errors.taskAlreadyProcessing' => 'Task already processing',
			'download.errors.taskNotFound' => 'Task not found',
			'download.errors.failedToLoadTasks' => 'Failed to load tasks',
			'download.errors.partialDownloadFailedWithMessage' => ({required Object message}) => 'Partial download failed: ${message}',
			'download.errors.unsupportedImageFormatWithMessage' => ({required Object extension}) => 'Unsupported image format: ${extension}, you can try to download it to your device to view it',
			'download.errors.imageLoadFailed' => 'Image load failed',
			'download.errors.pleaseTryOtherViewer' => 'Please try using other viewers to open',
			'download.downloadList' => 'Download List',
			'download.viewDownloadList' => 'View Download List',
			'download.download' => 'Download',
			'download.selectDownloadTitle' => 'Select Download',
			'download.qualitySectionLabel' => 'Quality',
			'download.categorySectionLabel' => 'Category',
			'download.saveToPreviewLabel' => 'Will save to',
			'download.saveToPreviewSuggested' => ({required Object name}) => 'Suggested file name: ${name} (editable in the system dialog)',
			'download.saveToPreviewChange' => 'Change…',
			'download.lastUsedBadge' => 'Last used',
			'download.pickedBadge' => 'Selected',
			'download.startDownloading' => 'Start Downloading',
			'download.clearAllFailedTasks' => 'Clear All Failed Tasks',
			'download.clearAllFailedTasksConfirmation' => 'Are you sure you want to clear all failed download tasks? The files of these tasks will also be deleted.',
			'download.clearAllFailedTasksSuccess' => 'Cleared all failed tasks',
			'download.clearAllFailedTasksError' => 'Error occurred while clearing failed tasks',
			'download.downloadStatus' => 'Download Status',
			'download.imageList' => 'Image List',
			'download.retryDownload' => 'Retry Download',
			'download.notDownloaded' => 'Not Downloaded',
			'download.downloaded' => 'Downloaded',
			'download.waitingForDownload' => 'Waiting for Download',
			'download.downloadingProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => 'Downloading (${downloaded}/${total} images ${progress}%)',
			'download.downloadingSingleImageProgress' => ({required Object downloaded}) => 'Downloading (${downloaded} images)',
			'download.pausedProgressForImageProgress' => ({required Object downloaded, required Object total, required Object progress}) => 'Paused (${downloaded}/${total} images ${progress}%)',
			'download.pausedSingleImageProgress' => ({required Object downloaded}) => 'Paused (${downloaded} images)',
			'download.downloadedProgressForImageProgress' => ({required Object total}) => 'Downloaded (Total ${total} images)',
			'download.viewVideoDetail' => 'View Video Detail',
			'download.viewGalleryDetail' => 'View Gallery Detail',
			'download.moreOptions' => 'More Options',
			'download.openFile' => 'Open File',
			'download.playLocally' => 'Play Locally',
			'download.pause' => 'Pause',
			'download.resume' => 'Resume',
			'download.copyDownloadUrl' => 'Copy Download URL',
			'download.showInFolder' => 'Show in Folder',
			'download.deleteTask' => 'Delete Task',
			'download.deleteTaskConfirmation' => 'Are you sure you want to delete this download task?\nThe task file will also be deleted.',
			'download.forceDeleteTask' => 'Force Delete Task',
			'download.forceDeleteTaskConfirmation' => 'Are you sure you want to force delete this download task?\nThe task file will also be deleted, even if the file is being used.',
			'download.downloadingProgressForVideoTask' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloadingOnlyDownloadedAndSpeed' => ({required Object downloaded, required Object speed}) => 'Downloading ${downloaded} • ${speed}MB/s',
			'download.pausedForDownloadedAndTotal' => ({required Object downloaded, required Object total, required Object progress}) => 'Paused ${downloaded}/${total} (${progress}%)',
			'download.pausedAndDownloaded' => ({required Object downloaded}) => 'Paused • Downloaded ${downloaded}',
			'download.downloadedWithSize' => ({required Object size}) => 'Downloaded • ${size}',
			'download.copyDownloadUrlSuccess' => 'Download URL copied',
			'download.totalImageNums' => ({required Object num}) => '${num} images',
			'download.downloadingDownloadedTotalProgressSpeed' => ({required Object downloaded, required Object total, required Object progress, required Object speed}) => 'Downloading ${downloaded}/${total} (${progress}%) • ${speed}MB/s',
			'download.downloading' => 'Downloading',
			'download.failed' => 'Failed',
			'download.completed' => 'Completed',
			'download.downloadDetail' => 'Download Detail',
			'download.copy' => 'Copy',
			'download.copySuccess' => 'Copied',
			'download.waiting' => 'Waiting',
			'download.paused' => 'Paused',
			'download.downloadingOnlyDownloaded' => ({required Object downloaded}) => 'Downloading ${downloaded}',
			'download.galleryDownloadCompletedWithName' => ({required Object galleryName}) => 'Gallery Download Completed: ${galleryName}',
			'download.downloadCompletedWithName' => ({required Object fileName}) => 'Download Completed: ${fileName}',
			'download.searchTasks' => 'Search tasks...',
			'download.statusLabel' => ({required Object label}) => 'Status: ${label}',
			'download.allStatus' => 'All Status',
			'download.typeLabel' => ({required Object label}) => 'Type: ${label}',
			'download.allTypes' => 'All Types',
			'download.taskType' => 'Type',
			'download.video' => 'Video',
			'download.gallery' => 'Gallery',
			'download.other' => 'Other',
			'download.clearFilters' => 'Clear filters',
			'download.pauseAll' => 'Pause all',
			'download.resumeAll' => 'Start all',
			'download.remainingTime' => ({required Object time}) => '${time} left',
			'download.timeline.today' => 'Today',
			'download.timeline.yesterday' => 'Yesterday',
			'download.timeline.thisWeek' => 'This week',
			'download.timeline.thisMonth' => 'This month',
			'download.errorTypes.network' => 'Network problem, retry may help',
			'download.errorTypes.serverRejected' => 'Rejected by server, you may need to sign in again',
			'download.errorTypes.notFound' => 'Resource is gone or was deleted',
			'download.errorTypes.diskFull' => 'Not enough storage space',
			'download.errorTypes.fileInUse' => 'File is in use by another program',
			'download.errorTypes.permission' => 'No write permission',
			'download.errorTypes.cancelled' => 'Cancelled',
			'download.errorTypes.unknown' => 'Unknown error',
			'download.errorDetailCopied' => 'Error details copied',
			'download.errorDetailCopyHint' => 'Long press to copy error details',
			'download.restoredPaused.banner' => ({required Object num}) => '${num} unfinished tasks from last session were paused',
			'download.restoredPaused.resume' => 'Resume all',
			'download.restoredPaused.dismiss' => 'Dismiss',
			'download.actions.open' => 'Open',
			'download.actions.play' => 'Play',
			'download.actions.openWith' => 'Open with another app',
			'download.actions.redownload' => 'Download again',
			'download.actions.relocate' => 'Move files to…',
			'download.actions.categorize' => 'Categorize…',
			'download.actions.viewOnline' => 'View online page',
			_ => null,
		} ?? switch (path) {
			'download.actions.delete' => 'Delete…',
			'download.actions.redownloadStarted' => ({required Object count}) => 'Started downloading ${count} items again',
			'download.actions.redownloadNone' => 'Nothing to download again',
			'download.actions.deleteTitle' => ({required Object count}) => 'Delete ${count} downloads?',
			'download.actions.deleteSummary' => ({required Object count, required Object size}) => '${count} items · ${size}',
			'download.actions.deleteSummaryNoSize' => ({required Object count}) => '${count} items',
			'download.actions.deleteGalleryNote' => ({required Object count}) => 'Size of ${count} galleries not included',
			'download.actions.deleteFiles' => 'Also delete files from disk',
			'download.actions.deleteFilesDesc' => 'When off, only the list entries are removed and the files stay where they are',
			'download.actions.deleteFilesAllMissing' => 'The files are already gone; only the entries will be removed',
			'download.actions.deleteDone' => ({required Object count}) => 'Deleted ${count} items',
			'download.actions.deletePartial' => ({required Object failed}) => 'Could not delete the files of ${failed} items (they may be in use); their entries were kept',
			'download.actions.removeRecordAnyway' => 'Remove entries anyway',
			'download.actions.fileMissing' => 'File is missing',
			'download.actions.filePending' => 'File not found right now, it may still be recoverable',
			'download.actions.statusActive' => 'In progress',
			'download.actions.statusCompleted' => 'Completed',
			'download.actions.needsAttention' => 'Needs attention',
			'download.actions.needsAttentionCount' => ({required Object count}) => 'Needs attention · ${count}',
			'download.actions.organize' => 'Organize',
			'download.actions.checkIntegrity' => 'Check file integrity…',
			'download.actions.migrateToCurrent' => 'Move to current download folder…',
			'download.actions.migrateNone' => 'Everything is already in the current download folder',
			'download.notice.failed' => ({required Object count}) => '${count} downloads failed',
			'download.notice.retryAll' => 'Retry all',
			'download.notice.view' => 'View',
			'download.notice.missing' => ({required Object count}) => 'Files of ${count} downloaded items are missing',
			'download.notice.handle' => 'Handle…',
			'download.notice.outside' => ({required Object count}) => '${count} items are still in the old download folder',
			'download.notice.migrate' => 'Move',
			'download.notice.dismiss' => 'Dismiss',
			'download.emptyTaskList' => 'No download tasks yet',
			'download.noMatchingTasks' => 'No matching tasks',
			'download.deleteByDate.menuTitle' => 'Delete by date',
			'download.deleteByDate.dialogTitle' => 'Delete by date',
			'download.deleteByDate.description' => 'Delete download tasks in bulk by creation date. Tasks whose files are in use are skipped; tasks whose files no longer exist are cleaned up.',
			'download.deleteByDate.modeRange' => 'Date range',
			'download.deleteByDate.modeDays' => 'Older than',
			'download.deleteByDate.startDate' => 'Start date',
			'download.deleteByDate.endDate' => 'End date',
			'download.deleteByDate.notSet' => 'Not set',
			'download.deleteByDate.daysUnit' => 'days',
			'download.deleteByDate.olderThanDaysHint' => ({required Object days}) => 'Delete tasks created more than ${days} day(s) ago',
			'download.deleteByDate.noMatch' => 'No tasks match the selected condition',
			'download.deleteByDate.invalidRange' => 'Start date must be on or before end date',
			'download.deleteByDate.confirmTitle' => 'Confirm deletion',
			'download.deleteByDate.confirmContent' => ({required Object count}) => 'Delete ${count} download task(s) and their files? This cannot be undone.',
			'download.deleteByDate.deleting' => ({required Object done, required Object total}) => 'Deleting ${done}/${total}…',
			'download.deleteByDate.resultSuccess' => ({required Object count}) => 'Deleted ${count} task(s)',
			'download.deleteByDate.resultPartial' => ({required Object deleted, required Object skipped}) => 'Deleted ${deleted} task(s); ${skipped} skipped (in use)',
			'download.relocation.moveFiles' => 'Move files',
			'download.relocation.moveFilesEllipsis' => 'Move files…',
			'download.relocation.chooseDestination' => 'Move files to',
			'download.relocation.currentDownloadDir' => 'Current download folder',
			'download.relocation.otherFolder' => 'Choose another folder…',
			'download.relocation.pickerUnsupported' => 'Folders can\'t be picked on this device. Downloads stay in the app\'s own folder.',
			'download.relocation.planning' => 'Checking files…',
			'download.relocation.confirmTitle' => 'Move files?',
			'download.relocation.confirmNote' => 'Files are moved on disk. Watch progress, VR settings and favorites move with them.',
			'download.relocation.nothingToMove' => 'Nothing in the selection can be moved. See the reason for each item below.',
			'download.relocation.move' => 'Move',
			'download.relocation.moving' => ({required Object done, required Object total}) => 'Moving ${done}/${total}',
			'download.relocation.stop' => 'Stop',
			'download.relocation.stopping' => 'Stopping after the current item…',
			'download.relocation.resultTitle' => 'Move finished',
			'download.relocation.resultMoved' => ({required Object count}) => '${count} item(s) moved',
			'download.relocation.cancelled' => 'Stopped. Items already moved are complete.',
			'download.relocation.alreadyRunning' => 'Another move is already in progress',
			'download.relocation.destination' => 'Destination',
			'download.relocation.statMove' => 'To move',
			'download.relocation.statSkip' => 'Skipped',
			'download.relocation.statRenamed' => 'Renamed',
			'download.relocation.statMoved' => 'Moved',
			'download.relocation.statFailed' => 'Not moved',
			'download.relocation.statLeftover' => 'Left behind',
			'download.relocation.sectionMove' => 'Will be moved',
			'download.relocation.sectionSkip' => 'Will be skipped',
			'download.relocation.sectionMoved' => 'Moved',
			'download.relocation.sectionFailed' => 'Not moved (left where it was)',
			'download.relocation.sectionLeftover' => 'Old folders not fully removed',
			'download.relocation.leftoverHint' => 'The copy at the new location is complete. These leftovers can be deleted.',
			'download.relocation.from' => 'From',
			'download.relocation.to' => 'To',
			'download.relocation.renamedBadge' => ({required Object name}) => 'Name taken, will be saved as "${name}"',
			'download.relocation.showPaths' => 'Show paths',
			'download.relocation.hidePaths' => 'Hide paths',
			'download.relocation.revealInFolder' => 'Show in folder',
			'download.relocation.copyPath' => 'Copy path',
			'download.relocation.pathCopied' => 'Path copied',
			'download.relocation.stateDownloading' => ({required Object percent}) => 'downloading, ${percent}%',
			'download.relocation.statePending' => 'waiting to download',
			'download.relocation.statePaused' => ({required Object percent}) => 'paused at ${percent}%',
			'download.relocation.stateFailed' => 'download failed',
			'download.relocation.skipAlreadyThere' => 'Already in this folder',
			'download.relocation.skipInsideSource' => 'The destination is inside this gallery\'s own folder',
			'download.relocation.reasonBusy' => 'Busy with another operation (deleting or moving)',
			'download.relocation.reasonSourceLocked' => 'The file is in use (for example, playing), so it couldn\'t be removed from the old location. Nothing was changed.',
			'download.relocation.reasonNoSpace' => 'The destination ran out of space. The rest of the batch was stopped.',
			'download.relocation.reasonVerifyFailed' => 'The copy didn\'t match the original\'s size. The copy was discarded.',
			'download.relocation.reasonIoError' => 'Couldn\'t read or write the file. Nothing was changed.',
			'download.relocation.systemMessage' => ({required Object message}) => 'System message: ${message}',
			'download.relocation.outsideTitle' => ({required Object count}) => '${count} downloaded item(s) are outside this folder',
			'download.relocation.outsideSubtitle' => 'They still play where they are. Move them here to keep everything together.',
			'download.relocation.moveHere' => 'Move here',
			'download.relocation.missingTitle' => 'Files not found',
			'download.relocation.recordedLocation' => 'Recorded location',
			'download.relocation.legendExists' => 'still exists',
			'download.relocation.legendMissing' => 'missing',
			'download.relocation.diagVolume' => ({required Object volume}) => 'Storage "${volume}" is not available. The SD card or external drive may not be connected.',
			'download.relocation.diagVolumeShort' => ({required Object volume}) => 'storage "${volume}" not connected',
			'download.relocation.diagContainer' => 'After an app update, the system moved the app\'s storage. The file is still here:',
			'download.relocation.diagContainerShort' => 'app storage moved after update',
			'download.relocation.diagNoAccess' => 'The app doesn\'t have permission to read this location. Grant "All files access" and check again.',
			'download.relocation.diagNoAccessShort' => 'no permission to read this location',
			'download.relocation.diagFolder' => ({required Object folder}) => 'The folder "${folder}" no longer exists.',
			'download.relocation.diagFolderShort' => ({required Object folder}) => 'folder "${folder}" no longer exists',
			'download.relocation.diagFile' => ({required Object name}) => 'The folder is still there, but "${name}" isn\'t in it.',
			'download.relocation.diagFileShort' => 'not found in its folder',
			'download.relocation.diagCandidates' => 'Found something in that folder that looks like it (maybe renamed):',
			'download.relocation.diagNoCandidates' => 'Nothing with the same size was found in that folder.',
			'download.relocation.useThis' => 'Use this',
			'download.relocation.fixPath' => 'Fix path',
			'download.relocation.checkAgain' => 'Check again',
			'download.relocation.grantPermission' => 'Grant permission',
			'download.relocation.locate' => 'Find in another folder…',
			'download.relocation.deleteRecord' => 'Delete record',
			'download.relocation.locateNotFound' => 'This download\'s files aren\'t in that folder',
			'download.relocation.located' => 'Found. The record now points to the new location.',
			'download.relocation.stillMissing' => 'Still not found',
			'download.relocation.downloadedOn' => ({required Object date}) => 'Downloaded ${date}',
			'download.relocation.galleryImages' => ({required Object count}) => '${count} images',
			'download.relocation.unfinishedDownloading' => ({required Object percent}) => 'Downloading ${percent}%: paused first, the downloaded part moves too, then continues',
			'download.relocation.unfinishedPending' => 'Waiting to download: re-queued after the move',
			'download.relocation.unfinishedPaused' => ({required Object percent}) => 'Paused at ${percent}%: the downloaded part moves too, stays paused',
			'download.relocation.unfinishedFailed' => 'Download failed: the downloaded part moves too',
			'download.relocation.noDataYet' => 'Nothing downloaded yet, only the save location changes',
			'download.relocation.missingGroup' => ({required Object count}) => '${count} item(s) with missing files',
			'download.relocation.missingSkip' => 'Leave as is',
			'download.relocation.missingRedownload' => 'Re-download to the destination',
			'download.relocation.missingRemove' => 'Remove records',
			'download.relocation.missingRemoveVolumeNote' => ({required Object count}) => '${count} of them are on storage that isnt connected and wont be removed',
			'download.relocation.failedGroup' => ({required Object count}) => '${count} failed download(s)',
			'download.relocation.failedMoveOnly' => 'Just move',
			'download.relocation.failedMoveAndRetry' => 'Move, then re-download',
			'download.relocation.failedRemove' => 'Remove tasks',
			'download.relocation.failedRemoveNote' => 'Their partially downloaded files are deleted too',
			'download.relocation.execute' => 'Apply',
			'download.relocation.actionWillRedownload' => 'Will be re-downloaded to the destination',
			'download.relocation.actionWillRemove' => 'This record will be removed',
			'download.relocation.actionWillKeep' => 'Storage not connected, will be kept',
			'download.relocation.actionWillRetry' => 'Re-downloaded after the move',
			'download.relocation.actionWillRemoveTask' => 'This task will be removed',
			'download.relocation.statRedownload' => 'Re-download',
			'download.relocation.statRemoved' => 'Removed',
			'download.relocation.sectionRedownloaded' => 'Re-download started',
			'download.relocation.sectionRedownloadFailed' => 'Couldnt start re-download',
			'download.relocation.redownloadFailedHint' => 'Usually the download link is no longer valid (the work was deleted or made private). You can retry later from the download list.',
			'download.relocation.sectionRemoved' => 'Removed',
			'download.relocation.sectionKept' => 'Kept (storage not connected)',
			'download.relocation.redownload' => 'Re-download',
			'download.relocation.redownloadStarted' => 'Re-download started',
			'download.relocation.redownloadNotStarted' => 'Couldnt start re-download',
			'download.relocation.diagFileShortWithCandidates' => 'a file with the same size is in its folder, maybe renamed',
			'download.relocation.cleanupMenu' => 'Clean up broken records…',
			'download.relocation.cleanupScanning' => ({required Object done, required Object total}) => 'Checking ${done}/${total}',
			'download.relocation.cleanupTitle' => 'Clean up broken records',
			'download.relocation.cleanupNone' => ({required Object count}) => 'Checked ${count} completed download(s). All files are there.',
			'download.relocation.statChecked' => 'Checked',
			'download.relocation.statMissing' => 'Missing',
			'download.relocation.statKeep' => 'Keep',
			'download.relocation.cleanupGroupGone' => 'Files are gone',
			'download.relocation.cleanupGroupRecoverable' => 'May still be recoverable',
			'download.relocation.cleanupRecoverableHint' => 'Storage not connected, no permission, or maybe renamed. Not selected by default. Open an item to see details and recover it.',
			'download.relocation.selectAll' => 'Select all',
			'download.relocation.selectNone' => 'Select none',
			'download.relocation.removeSelected' => ({required Object count}) => 'Remove selected (${count})',
			'download.relocation.redownloadSelected' => ({required Object count}) => 'Re-download selected (${count})',
			'download.relocation.processing' => ({required Object done, required Object total}) => 'Processing ${done}/${total}',
			'download.relocation.cleanupRemoved' => ({required Object count}) => '${count} record(s) removed',
			'download.relocation.cleanupRedownloaded' => ({required Object count}) => 'Re-download started for ${count} item(s)',
			'download.relocation.tapForDetail' => 'Details',
			'download.relocation.deleteRecordFailed' => 'Couldnt delete the record. Try again later.',
			'download.relocation.sectionNotAttempted' => 'Not processed (stopped, left as is)',
			'download.relocation.unexpectedError' => ({required Object message}) => 'Stopped because of an error: ${message}. Items already moved are complete.',
			'download.category.manageTitle' => 'Manage categories',
			'download.category.label' => 'Categories',
			'download.category.uncategorized' => 'Uncategorized',
			'download.category.manage' => 'Manage',
			'download.category.createShortcut' => 'New',
			'download.category.newCategoryHint' => 'New category name',
			'download.category.createSuccess' => 'Category created',
			'download.category.createFailed' => 'Failed to create category',
			'download.category.nameEmpty' => 'Category name cannot be empty',
			'download.category.emptyHint' => 'No categories yet. Create one to organize your downloads.',
			'download.category.moveTo' => 'Move to category',
			'download.category.moveToWithCount' => ({required Object count}) => 'Move ${count} item(s) to…',
			'download.category.moveSuccess' => ({required Object title}) => 'Moved to ${title}',
			'download.category.moveToUncategorizedSuccess' => 'Moved to Uncategorized',
			'download.category.moveFailed' => 'Failed to move',
			'download.category.renameTitle' => 'Rename category',
			'download.category.renameHint' => 'Enter category name',
			'download.category.renameSuccess' => 'Category renamed',
			'download.category.renameFailed' => 'Failed to rename category',
			'download.category.deleteTitle' => 'Delete category',
			'download.category.deleteConfirm' => ({required Object title, required Object count}) => 'Delete the category "${title}"? The ${count} items in it move to Uncategorized. No files are deleted.',
			'download.category.deleteSuccess' => 'Category deleted',
			'download.category.deleteFailed' => 'Failed to delete category',
			'download.location.sectionTitle' => 'Save location',
			'download.location.behaviorSection' => 'Download behavior',
			'download.location.namingSection' => 'File naming',
			'download.location.advancedSection' => 'Advanced',
			'download.location.advancedSubtitle' => 'Write diagnostics and other tools',
			'download.location.volumeInternal' => 'Internal storage',
			'download.location.volumeSdCard' => 'SD card',
			'download.location.volumeExternalDrive' => 'External drive',
			'download.location.appSpace' => 'App-only storage',
			'download.location.downloadsFolder' => 'Downloads',
			'download.location.askEveryTime' => 'Ask every time',
			'download.location.askEveryTimeDesc' => ({required Object location}) => 'Choose where to save for each download. Batch downloads go to ${location}',
			'download.location.firstDownloadNotice' => ({required Object location}) => 'Download started. Files are saved to "${location}". You can change this in download settings',
			'download.location.freeSpace' => ({required Object size}) => '${size} free',
			'download.location.statusWritable' => 'Writable',
			'download.location.statusNeedsPermission' => 'Needs permission',
			'download.location.statusFallback' => 'Temporarily redirected',
			'download.location.statusLowSpace' => 'Low space',
			'download.location.statusChecking' => 'Checking',
			'download.location.grant' => 'Grant',
			'download.location.fix' => 'Fix',
			'download.location.changeLocation' => 'Change location',
			'download.location.openInFileManager' => 'Open in file manager',
			'download.location.moreActions' => 'More',
			'download.location.copyPath' => 'Copy path',
			'download.location.pathCopied' => 'Path copied',
			'download.location.manualInput' => 'Enter path manually (advanced)',
			'download.location.restoreDefault' => 'Restore default',
			'download.location.runDiagnostics' => 'Run diagnostics',
			'download.location.restoredDefault' => 'Restored the default location',
			'download.location.sheetTitle' => 'Choose download location',
			'download.location.chooseOtherFolder' => 'Choose another folder…',
			'download.location.chooseOtherFolderDesc' => 'Pick one with the system file picker',
			'download.location.optionRecommendedDesc' => 'Recommended · no permission needed',
			'download.location.optionRecommendedLegacyDesc' => 'Recommended · needs storage permission',
			'download.location.optionAppPrivateDesc' => 'Deleted on uninstall · hidden from the gallery',
			'download.location.optionRemovableDesc' => 'Needs "All files access"',
			'download.location.optionDesktopDownloadsDesc' => 'Recommended · your Downloads folder',
			'download.location.optionAskEveryTimeDesc' => 'Pick a folder for each download',
			'download.location.current' => 'Current',
			'download.location.fallbackBanner' => 'Your last download was temporarily saved to app storage because the chosen folder could not be used.',
			'download.location.fallbackReasonPermission' => 'storage permission is missing',
			'download.location.fallbackReasonVolumeMissing' => 'the storage device is not connected',
			'download.location.fallbackReasonCannotCreate' => 'the folder could not be created',
			'download.location.fallbackReasonNotWritable' => 'the folder cannot be written to',
			'download.location.fallbackDetail' => ({required Object reason}) => 'Temporarily redirected: ${reason}',
			'download.location.errorUnresolvable' => 'This location belongs to a cloud drive or another app and cannot be written to directly. Choose a folder on your device storage or SD card.',
			'download.location.errorNotWritable' => 'This folder cannot be written to (read-only, protected by the system, or disconnected). The location was not changed.',
			'download.location.errorVolumeMissing' => 'This storage device cannot be found (removed or not connected). The location was not changed.',
			'download.location.permissionTitle' => 'Permission needed',
			'download.location.permissionAllFiles' => 'Writing to this folder needs "All files access". If you\'d rather not allow that, use "Downloads › LoveIwara" instead.',
			'download.location.permissionLegacy' => 'Writing to this folder needs the storage permission. If you\'d rather not allow that, use app-only storage instead.',
			'download.location.useDownloadsInstead' => 'Use Downloads › LoveIwara',
			'download.location.useAppSpaceInstead' => 'Use app-only storage',
			'download.location.goToSettings' => 'Grant',
			'download.location.permissionDenied' => 'Permission was not granted. The location was not changed.',
			'download.location.checking' => 'Checking this location…',
			'download.location.confirmTitle' => 'Use this location?',
			'download.location.confirmFree' => ({required Object size}) => '${size} free',
			'download.location.confirmOutside' => ({required Object count}) => '${count} downloaded item(s) stay in the old location',
			'download.location.confirmOutsideDesc' => 'New downloads will be saved here. What about the ones you already have?',
			'download.location.moveThem' => 'Move them here',
			'download.location.keepThem' => 'Keep them where they are',
			'download.location.decideLater' => 'Decide later',
			'download.location.useThisLocation' => 'Use this location',
			'download.location.locationChanged' => 'Download location changed',
			'download.location.manualTitle' => 'Enter path manually',
			'download.location.manualLabel' => 'Folder path',
			'download.location.manualHint' => 'e.g. /storage/emulated/0/Download/LoveIwara',
			'download.location.manualSubmit' => 'Check and use',
			'download.location.manualEmpty' => 'Enter a path',
			'download.location.manualNotAbsolute' => 'Enter a full absolute path',
			'download.location.fixStillFailing' => 'This location still cannot be used. Choose another one.',
			'download.location.fixed' => 'The location works again',
			'download.maxConcurrentDownloads' => 'Max concurrent downloads',
			'download.maxConcurrentDownloadsDesc' => 'Number of tasks downloading at the same time (1-5)',
			'download.stillInDevelopment' => 'Still in development',
			'download.saveToAppDirectory' => 'Save to app directory',
			'download.alreadyDownloadedWithQuality' => 'Already downloaded with the same quality, continue downloading?',
			'download.alreadyDownloadedWithQualities' => ({required Object qualities}) => 'Already downloaded with qualities: ${qualities}, continue downloading?',
			'download.otherQualities' => 'Other qualities',
			'download.batchDownload.title' => 'Batch Download',
			'download.batchDownload.downloadTaskAlreadyRunning' => 'A task is already running, please wait.',
			'download.batchDownload.userCancelled' => 'User cancelled',
			'download.batchDownload.failedToGetVideoInfo' => 'Failed to get video information',
			'download.batchDownload.failedToGetVideoSource' => 'Failed to get video source',
			'download.batchDownload.failedToGetGalleryInfo' => 'Failed to get gallery information',
			'download.batchDownload.galleryNoImages' => 'Gallery has no images',
			'download.batchDownload.failedToGetSavePath' => 'Failed to get save path',
			'download.batchDownload.batchDownloadFailedWithException' => ({required Object exception}) => 'Batch download failed: ${exception}',
			'download.batchDownload.selectQuality' => 'Select Quality',
			'download.batchDownload.downloading' => 'Downloading',
			'download.batchDownload.downloadResult' => 'Download Result',
			'download.batchDownload.selectedVideosCount' => ({required Object count}) => 'Selected ${count} video(s)',
			'download.batchDownload.selectedGalleriesCount' => ({required Object count}) => 'Selected ${count} gallery(ies)',
			'download.batchDownload.qualityNote' => 'If the selected quality is unavailable, the best available quality will be used',
			'download.batchDownload.progress' => ({required Object current, required Object total}) => 'Processing ${current}/${total}',
			'download.batchDownload.queued' => 'Queued',
			'download.batchDownload.success' => 'Success',
			'download.batchDownload.skipped' => 'Skipped',
			'download.batchDownload.failed' => 'Failed',
			'download.batchDownload.failureDetails' => 'Failure Details',
			'download.batchDownload.reasonPrivateVideo' => 'Private video',
			'download.batchDownload.reasonAlreadyExists' => 'Already exists',
			'download.batchDownload.reasonNoSource' => 'No download source',
			'download.batchDownload.reasonNoSavePath' => 'Cannot get save path',
			'download.batchDownload.reasonOther' => 'Other error',
			'download.batchDownload.startDownload' => 'Start Download',
			'downloadNotifications.completedTitle' => 'Download complete',
			'downloadNotifications.failedTitle' => 'Download failed',
			'downloadNotifications.completedBody' => ({required Object name}) => '${name} downloaded successfully',
			'downloadNotifications.failedBody' => ({required Object name}) => '${name} failed to download',
			'downloadNotifications.completedToast' => ({required Object name}) => '${name} downloaded',
			'downloadNotifications.failedToast' => ({required Object name}) => '${name} download failed',
			'downloadNotifications.savedToFolder' => ({required Object dir}) => 'Saved to ${dir}',
			'downloadNotifications.savedAsRenamed' => ({required Object name}) => 'Saved as ${name} — a file with the same name already exists',
			'downloadNotifications.savedToAppFolder' => ({required Object target, required Object reason}) => 'Saved to the app folder — could not write ${target} (${reason})',
			'downloadNotifications.viewFolder' => 'View folder',
			'downloadNotifications.fixInSettings' => 'Fix in Settings',
			'downloadNotifications.channelName' => 'Download status',
			'downloadNotifications.channelDescription' => 'Notifications for completed and failed downloads',
			'downloadNotifications.progressChannelName' => 'Download progress',
			'downloadNotifications.progressChannelDescription' => 'Shown while downloads are running so they keep going with the screen off or in another app',
			'downloadNotifications.ongoingTitle' => ({required Object count}) => 'Downloading ${count}',
			'downloadNotifications.ongoingQueued' => ({required Object count}) => '${count} queued',
			'favorite.errors.addFailed' => 'Add failed',
			'favorite.errors.addSuccess' => 'Add success',
			'favorite.errors.deleteFolderFailed' => 'Delete folder failed',
			'favorite.errors.deleteFolderSuccess' => 'Delete folder success',
			'favorite.errors.folderNameCannotBeEmpty' => 'Folder name cannot be empty',
			'favorite.add' => 'Add',
			'favorite.addSuccess' => 'Add success',
			'favorite.addFailed' => 'Add failed',
			'favorite.remove' => 'Remove',
			'favorite.removeSuccess' => 'Remove success',
			'favorite.removeFailed' => 'Remove failed',
			'favorite.removeConfirmation' => 'Are you sure you want to remove this item from favorites?',
			'favorite.removeConfirmationSuccess' => 'Item removed from favorites',
			'favorite.removeConfirmationFailed' => 'Failed to remove item from favorites',
			'favorite.createFolderSuccess' => 'Folder created successfully',
			'favorite.createFolderFailed' => 'Failed to create folder',
			'favorite.createFolder' => 'Create Folder',
			'favorite.enterFolderName' => 'Enter folder name',
			'favorite.enterFolderNameHere' => 'Enter folder name here...',
			'favorite.create' => 'Create',
			'favorite.items' => 'Items',
			'favorite.newFolderName' => 'New Folder',
			'favorite.searchFolders' => 'Search folders...',
			'favorite.searchItems' => 'Search items...',
			'favorite.createdAt' => 'Created At',
			'favorite.myFavorites' => 'My Favorites',
			'favorite.deleteFolderTitle' => 'Delete Folder',
			'favorite.deleteFolderConfirmWithTitle' => ({required Object title}) => 'Are you sure you want to delete ${title} folder?',
			'favorite.removeItemTitle' => 'Remove Item',
			'favorite.removeItemConfirmWithTitle' => ({required Object title}) => 'Are you sure you want to delete ${title} item?',
			'favorite.removeItemSuccess' => 'Item removed from favorites',
			'favorite.removeItemFailed' => 'Failed to remove item from favorites',
			'favorite.localizeFavorite' => 'Local Favorite',
			'favorite.editFolderTitle' => 'Edit Folder',
			'favorite.editFolderSuccess' => 'Folder updated successfully',
			'favorite.editFolderFailed' => 'Failed to update folder',
			'favorite.searchTags' => 'Search tags',
			'favorite.noTagsInFolder' => 'No tags on the items in this folder yet',
			'favorite.tagFilterMatchAll' => 'Shows only items carrying every selected tag',
			'favorite.clearSelectedTags' => 'Clear selected tags',
			'favorite.selectedTagCount' => ({required Object count}) => '${count} selected',
			'favorite.noMatchingTags' => 'No matching tags',
			'translation.currentService' => 'Current Service',
			'translation.testConnection' => 'Test Connection',
			'translation.testConnectionSuccess' => 'Test connection success',
			'translation.testConnectionFailed' => 'Test connection failed',
			'translation.testConnectionFailedWithMessage' => ({required Object message}) => 'Test connection failed: ${message}',
			'translation.translation' => 'Translation',
			'translation.needVerification' => 'Need Verification',
			'translation.needVerificationContent' => 'Please test the connection first before enabling AI translation',
			'translation.confirm' => 'Confirm',
			'translation.disclaimer' => 'Disclaimer',
			'translation.riskWarning' => 'Risk Warning',
			'translation.dureToRisk1' => 'Due to the text being generated by users, it may contain content that violates the content policy of the AI service provider',
			'translation.dureToRisk2' => 'Inappropriate content may lead to API key suspension or service termination',
			'translation.operationSuggestion' => 'Operation Suggestion',
			'translation.operationSuggestion1' => '1. Use before strictly reviewing the content to be translated',
			'translation.operationSuggestion2' => '2. Avoid translating content involving violence, adult content, etc.',
			'translation.apiConfig' => 'API Config',
			'translation.modifyConfigWillAutoCloseAITranslation' => 'Modify configuration will automatically close AI translation, need to test again after opening',
			'translation.apiAddress' => 'API Address',
			'translation.modelName' => 'Model Name',
			'translation.modelNameHintText' => 'For example: gpt-4-turbo',
			'translation.maxTokens' => 'Max Tokens',
			'translation.maxTokensHintText' => 'For example: 32000',
			'translation.temperature' => 'Temperature',
			'translation.temperatureHintText' => '0.0-2.0',
			'translation.clickTestButtonToVerifyAPIConnection' => 'Click test button to verify API connection validity',
			'translation.requestPreview' => 'Request Preview',
			'translation.enableAITranslation' => 'Enable AI',
			'translation.enabled' => 'Enabled',
			'translation.disabled' => 'Disabled',
			'translation.testing' => 'Testing...',
			'translation.testNow' => 'Test Now',
			'translation.connectionStatus' => 'Connection Status',
			'translation.success' => 'Success',
			'translation.failed' => 'Failed',
			'translation.information' => 'Information',
			'translation.viewRawResponse' => 'View Raw Response',
			'translation.pleaseCheckInputParametersFormat' => 'Please check input parameters format',
			'translation.pleaseFillInAPIAddressModelNameAndKey' => 'Please fill in API address, model name and key',
			'translation.pleaseFillInValidConfigurationParameters' => 'Please fill in valid configuration parameters',
			'translation.pleaseCompleteConnectionTest' => 'Please complete connection test',
			'translation.notConfigured' => 'Not Configured',
			'translation.apiEndpoint' => 'API Endpoint',
			'translation.configuredKey' => 'Configured Key',
			'translation.notConfiguredKey' => 'Not Configured Key',
			'translation.authenticationStatus' => 'Authentication Status',
			'translation.thisFieldCannotBeEmpty' => 'This field cannot be empty',
			'translation.apiKey' => 'API Key',
			'translation.apiKeyCannotBeEmpty' => 'API key cannot be empty',
			'translation.pleaseEnterValidNumber' => 'Please enter valid number',
			'translation.range' => 'Range',
			'translation.mustBeGreaterThan' => 'Must be greater than',
			'translation.invalidAPIResponse' => 'Invalid API response',
			'translation.connectionFailedForMessage' => ({required Object message}) => 'Connection failed: ${message}',
			'translation.aiTranslationNotEnabledHint' => 'AI translation is not enabled, please enable it in settings',
			'translation.goToSettings' => 'Go to Settings',
			'translation.disableAITranslation' => 'Disable AI Translation',
			'translation.currentValue' => 'Current Value',
			'translation.configureTranslationStrategy' => 'Configure Translation Strategy',
			'translation.advancedSettings' => 'Advanced Settings',
			'translation.translationPrompt' => 'Translation Prompt',
			'translation.promptHint' => 'Please enter translation prompt, use [TL] as the placeholder for the target language',
			'translation.promptHelperText' => 'The prompt must contain [TL] as the placeholder for the target language',
			'translation.promptMustContainTargetLang' => 'The prompt must contain [TL] placeholder',
			'translation.aiTranslationWillBeDisabled' => 'AI translation will be disabled',
			'translation.aiTranslationWillBeDisabledDueToConfigChange' => 'Due to the change of basic configuration, AI translation will be disabled',
			'translation.aiTranslationWillBeDisabledDueToPromptChange' => 'Due to the change of translation prompt, AI translation will be disabled',
			'translation.aiTranslationWillBeDisabledDueToParamChange' => 'Due to the change of parameter configuration, AI translation will be disabled',
			'translation.onlyOpenAIAPISupported' => 'Currently only supports OpenAI-compatible API format (application/json request body)',
			'translation.streamingTranslation' => 'Streaming Translation',
			'translation.streamingTranslationSupported' => 'Streaming Translation Supported',
			'translation.streamingTranslationNotSupported' => 'Streaming Translation Not Supported',
			'translation.streamingTranslationDescription' => 'Streaming translation can display results in real-time during the translation process, providing a better user experience',
			'translation.usingFullUrlWithHash' => 'Using full URL (ending with #)',
			'translation.baseUrlInputHelperText' => 'When ending with #, it will be used as the actual request address',
			'translation.currentActualUrl' => ({required Object url}) => 'Current actual URL: ${url}',
			'translation.urlEndingWithHashTip' => 'URL ending with # will be used directly without adding any suffix',
			'translation.streamingTranslationWarning' => 'Note: This feature requires API service support for streaming transmission, some models may not support it',
			'translation.translationService' => 'Translation Service',
			'translation.translationServiceDescription' => 'Select your preferred translation service',
			'translation.googleTranslation' => 'Google Translation',
			'translation.googleTranslationDescription' => 'Free online translation service supporting multiple languages',
			'translation.aiTranslation' => 'AI Translation',
			'translation.aiTranslationDescription' => 'Intelligent translation service based on large language models',
			'translation.deeplxTranslation' => 'DeepLX Translation',
			'translation.deeplxTranslationDescription' => 'Open source implementation of DeepL translation, providing high-quality translation',
			'translation.googleTranslationFeatures' => 'Features',
			'translation.freeToUse' => 'Free to use',
			'translation.freeToUseDescription' => 'No configuration required, ready to use',
			'translation.fastResponse' => 'Fast response',
			'translation.fastResponseDescription' => 'Fast translation speed with low latency',
			'translation.stableAndReliable' => 'Stable and reliable',
			'translation.stableAndReliableDescription' => 'Based on Google official API',
			'translation.enabledDefaultService' => 'Enabled - Default translation service',
			'translation.notEnabled' => 'Not enabled',
			'translation.deeplxTranslationService' => 'DeepLX Translation Service',
			'translation.deeplxDescription' => 'DeepLX is an open source implementation of DeepL translation, supporting Free, Pro and Official endpoint modes',
			'translation.serverAddress' => 'Server Address',
			'translation.serverAddressHint' => 'https://api.deeplx.org',
			'translation.serverAddressHelperText' => 'Base address of DeepLX server',
			'translation.endpointType' => 'Endpoint Type',
			'translation.freeEndpoint' => 'Free - Free endpoint, may have rate limits',
			'translation.proEndpoint' => 'Pro - Requires dl_session, more stable',
			'translation.officialEndpoint' => 'Official - Official API format',
			'translation.finalRequestUrl' => 'Final Request URL',
			'translation.apiKeyOptional' => 'API Key (Optional)',
			'translation.apiKeyOptionalHint' => 'For accessing protected DeepLX services',
			'translation.apiKeyOptionalHelperText' => 'Some DeepLX services require API Key for authentication',
			'translation.dlSession' => 'DL Session',
			'translation.dlSessionHint' => 'dl_session parameter required for Pro mode',
			'translation.dlSessionHelperText' => 'Session parameter required for Pro endpoint, obtained from DeepL Pro account',
			'translation.proModeRequiresDlSession' => 'Pro mode requires dl_session',
			'translation.clickTestButtonToVerifyDeepLXAPI' => 'Click test button to verify DeepLX API connection',
			'translation.enableDeepLXTranslation' => 'Enable DeepLX Translation',
			'translation.deepLXTranslationWillBeDisabled' => 'DeepLX translation will be disabled due to configuration changes',
			'translation.translatedResult' => 'Translated Result',
			'translation.testSuccess' => 'Test successful',
			'translation.pleaseFillInDeepLXServerAddress' => 'Please fill in DeepLX server address',
			'translation.invalidAPIResponseFormat' => 'Invalid API response format',
			'translation.translationServiceReturnedError' => 'Translation service returned error or empty result',
			'translation.connectionFailed' => 'Connection failed',
			'translation.translationFailed' => 'Translation failed',
			'translation.aiTranslationFailed' => 'AI translation failed',
			'translation.deeplxTranslationFailed' => 'DeepLX translation failed',
			'translation.aiTranslationTestFailed' => 'AI translation test failed',
			'translation.deeplxTranslationTestFailed' => 'DeepLX translation test failed',
			'translation.streamingTranslationTimeout' => 'Streaming translation timeout, forcing resource cleanup',
			'translation.translationRequestTimeout' => 'Translation request timeout',
			'translation.streamingTranslationDataTimeout' => 'Streaming translation data reception timeout',
			'translation.dataReceptionTimeout' => 'Data reception timeout',
			'translation.streamDataParseError' => 'Error parsing stream data',
			'translation.streamingTranslationFailed' => 'Streaming translation failed',
			'translation.fallbackTranslationFailed' => 'Fallback to normal translation also failed',
			'translation.translationSettings' => 'Translation Settings',
			'translation.enableGoogleTranslation' => 'Enable Google Translation',
			'translation.thinking' => 'Thinking...',
			'translation.thoughtProcess' => 'Thought Process',
			'translation.modelCompatibility' => 'Model Compatibility',
			_ => null,
		} ?? switch (path) {
			'translation.modelCompatibilityDescription' => 'Adapt request parameters for modern models such as reasoning models (o1/o3, DeepSeek-R1, QwQ)',
			'translation.reasoningModel' => 'Reasoning Model',
			'translation.reasoningModelDescription' => 'For o1/o3, DeepSeek-R1, QwQ, etc. Folds the prompt into the user message, omits temperature, and uses max_completion_tokens',
			'translation.useMaxCompletionTokens' => 'Use max_completion_tokens',
			'translation.useMaxCompletionTokensDescription' => 'Newer OpenAI endpoints require max_completion_tokens instead of the deprecated max_tokens',
			'translation.sendTemperature' => 'Send temperature',
			'translation.sendTemperatureDescription' => 'Turn off for models that reject the temperature parameter (most reasoning models)',
			'translation.showReasoningProcess' => 'Show thought process',
			'translation.showReasoningProcessDescription' => 'Show the collapsible reasoning of reasoning models in the translation dialog',
			'translation.provider' => 'Provider',
			'translation.providerOpenAI' => 'OpenAI (and compatible)',
			'translation.providerAnthropic' => 'Anthropic (Claude)',
			'translation.providerGoogle' => 'Google (Gemini)',
			'translation.multiProviderHint' => 'Supports OpenAI (and any OpenAI-compatible endpoint), Anthropic and Google via the dartantic_ai SDK',
			'translation.baseUrlOptionalHelperText' => 'Optional. Leave empty to use the provider\'s default endpoint; fill in for OpenAI-compatible/relay endpoints',
			'translation.defaultEndpoint' => 'Default endpoint',
			'translation.providerPreset' => 'Provider Preset',
			'translation.selectProviderPreset' => 'Select a preset',
			'translation.presetCustom' => 'Custom',
			'translation.presetApplied' => ({required Object name}) => 'Preset applied: ${name}',
			'translation.presetNames.openai' => 'OpenAI (GPT-4o / GPT-4.1)',
			'translation.presetNames.openaiReasoning' => 'OpenAI Reasoning (o1 / o3 / o4)',
			'translation.presetNames.anthropic' => 'Anthropic Claude',
			'translation.presetNames.anthropicReasoning' => 'Anthropic Claude Reasoning (extended thinking)',
			'translation.presetNames.gemini' => 'Google Gemini (native)',
			'translation.presetNames.geminiReasoning' => 'Google Gemini Reasoning (thinking)',
			'translation.presetNames.deepseek' => 'DeepSeek (deepseek-chat)',
			'translation.presetNames.deepseekReasoner' => 'DeepSeek Reasoning (deepseek-reasoner / R1)',
			'translation.presetNames.siliconflow' => 'SiliconFlow',
			'translation.presetNames.zhipu' => 'Zhipu GLM',
			'translation.fetchModelList' => 'Fetch model list',
			'translation.fetchingModels' => 'Fetching...',
			'translation.selectModel' => 'Select Model',
			'translation.searchModel' => 'Search model',
			'translation.noModelsFound' => 'No models found',
			'bottomNav.video' => 'Video',
			'bottomNav.gallery' => 'Gallery',
			'bottomNav.subscription' => 'Feed',
			'bottomNav.community' => 'Forum',
			'bottomNav.localMedia' => 'Local',
			'navigationOrderSettings.title' => 'Navigation Order Settings',
			'navigationOrderSettings.customNavigationOrder' => 'Custom Navigation Order',
			'navigationOrderSettings.customNavigationOrderDesc' => 'Drag to adjust the display order of pages in the bottom navigation bar and sidebar',
			'navigationOrderSettings.restartRequired' => 'Restart app required',
			'navigationOrderSettings.navigationItemSorting' => 'Navigation Item Sorting',
			'navigationOrderSettings.done' => 'Done',
			'navigationOrderSettings.edit' => 'Edit',
			'navigationOrderSettings.reset' => 'Reset',
			'navigationOrderSettings.previewEffect' => 'Preview Effect',
			'navigationOrderSettings.bottomNavigationPreview' => 'Bottom Navigation Preview:',
			'navigationOrderSettings.sidebarPreview' => 'Sidebar Preview:',
			'navigationOrderSettings.confirmResetNavigationOrder' => 'Confirm Reset Navigation Order',
			'navigationOrderSettings.confirmResetNavigationOrderDesc' => 'Are you sure you want to reset the navigation order to default settings?',
			'navigationOrderSettings.cancel' => 'Cancel',
			'navigationOrderSettings.show' => 'Show',
			'navigationOrderSettings.hide' => 'Hide',
			'navigationOrderSettings.hidden' => 'Hidden',
			'navigationOrderSettings.hideHint' => 'Tap the eye icon to show or hide Community and local files',
			'navigationOrderSettings.videoDescription' => 'Browse popular video content',
			'navigationOrderSettings.galleryDescription' => 'Browse images and galleries',
			'navigationOrderSettings.subscriptionDescription' => 'View latest content from followed users',
			'navigationOrderSettings.forumDescription' => 'Participate in community discussions',
			'navigationOrderSettings.newsDescription' => 'Browse official news, articles, and broadcasts',
			'navigationOrderSettings.communityDescription' => 'Forum discussions plus official news, articles and broadcasts',
			'navigationOrderSettings.localMediaDescription' => 'Browse videos and images stored on this device',
			'news.title' => 'News',
			'news.newsUpdates' => 'News Updates',
			'news.articles' => 'Articles',
			'news.broadcast' => 'Broadcast',
			'news.openInBrowser' => 'Open in Browser',
			'displaySettings.title' => 'Display Settings',
			'displaySettings.layoutSettings' => 'Layout Settings',
			'displaySettings.layoutSettingsDesc' => 'Customize column count and breakpoint configuration',
			'displaySettings.gridLayout' => 'Grid Layout',
			'displaySettings.navigationOrderSettings' => 'Navigation Order Settings',
			'displaySettings.customNavigationOrder' => 'Custom Navigation Order',
			'displaySettings.customNavigationOrderDesc' => 'Adjust the display order of pages in the bottom navigation bar and sidebar',
			'displaySettings.mediaCardSettings' => 'Media cards',
			'displaySettings.followingMarkTitle' => 'Mark followed creators',
			'displaySettings.followingMarkDesc' => 'People you follow get a check on their avatar, special follows a star. The subscriptions page shows only stars, and a creator\'s own page leaves the creator unmarked',
			'layoutSettings.title' => 'Layout Settings',
			'layoutSettings.descriptionTitle' => 'Layout Configuration Description',
			'layoutSettings.descriptionContent' => 'The configuration here will determine the number of columns displayed in video and gallery list pages. You can choose auto mode to let the system automatically adjust based on screen width, or choose manual mode to fix the column count.',
			'layoutSettings.layoutMode' => 'Layout Mode',
			'layoutSettings.reset' => 'Reset',
			'layoutSettings.autoMode' => 'Auto Mode',
			'layoutSettings.autoModeDesc' => 'Automatically adjust based on screen width',
			'layoutSettings.manualMode' => 'Manual Mode',
			'layoutSettings.manualModeDesc' => 'Use fixed column count',
			'layoutSettings.manualSettings' => 'Manual Settings',
			'layoutSettings.fixedColumns' => 'Fixed Columns',
			'layoutSettings.columns' => 'columns',
			'layoutSettings.breakpointConfig' => 'Breakpoint Configuration',
			'layoutSettings.add' => 'Add',
			'layoutSettings.defaultColumns' => 'Default Columns',
			'layoutSettings.defaultColumnsDesc' => 'Default display for large screens',
			'layoutSettings.previewEffect' => 'Preview Effect',
			'layoutSettings.screenWidth' => 'Screen Width',
			'layoutSettings.addBreakpoint' => 'Add Breakpoint',
			'layoutSettings.editBreakpoint' => 'Edit Breakpoint',
			'layoutSettings.deleteBreakpoint' => 'Delete Breakpoint',
			'layoutSettings.screenWidthLabel' => 'Screen Width',
			'layoutSettings.screenWidthHint' => '600',
			'layoutSettings.columnsLabel' => 'Columns',
			'layoutSettings.columnsHint' => '3',
			'layoutSettings.enterWidth' => 'Please enter width',
			'layoutSettings.enterValidWidth' => 'Please enter valid width',
			'layoutSettings.widthCannotExceed9999' => 'Width cannot exceed 9999',
			'layoutSettings.breakpointAlreadyExists' => 'Breakpoint already exists',
			'layoutSettings.enterColumns' => 'Please enter columns',
			'layoutSettings.enterValidColumns' => 'Please enter valid columns',
			'layoutSettings.columnsCannotExceed12' => 'Columns cannot exceed 12',
			'layoutSettings.breakpointConflict' => 'Breakpoint already exists',
			'layoutSettings.confirmResetLayoutSettings' => 'Reset Layout Settings',
			'layoutSettings.confirmResetLayoutSettingsDesc' => 'Are you sure you want to reset all layout settings to default values?\n\nWill restore to:\n• Auto mode\n• Default breakpoint configuration',
			'layoutSettings.resetToDefaults' => 'Reset to Defaults',
			'layoutSettings.confirmDeleteBreakpoint' => 'Delete Breakpoint',
			'layoutSettings.confirmDeleteBreakpointDesc' => ({required Object width}) => 'Are you sure you want to delete the ${width}px breakpoint?',
			'layoutSettings.noCustomBreakpoints' => 'No custom breakpoints, using default columns',
			'layoutSettings.breakpointRange' => 'Breakpoint Range',
			'layoutSettings.breakpointRangeDesc' => ({required Object range}) => '${range}px',
			'layoutSettings.breakpointRangeDescFirst' => ({required Object width}) => '≤${width}px',
			'layoutSettings.breakpointRangeDescMiddle' => ({required Object start, required Object end}) => '${start}-${end}px',
			'layoutSettings.edit' => 'Edit',
			'layoutSettings.delete' => 'Delete',
			'layoutSettings.cancel' => 'Cancel',
			'layoutSettings.save' => 'Save',
			'mediaPlayer.videoPlayerError' => 'Video Player Error',
			'mediaPlayer.videoLoadFailed' => 'Video Load Failed',
			'mediaPlayer.videoCodecNotSupported' => 'Video Codec Not Supported',
			'mediaPlayer.networkConnectionIssue' => 'Network Connection Issue',
			'mediaPlayer.insufficientPermission' => 'Insufficient Permission',
			'mediaPlayer.unsupportedVideoFormat' => 'Unsupported Video Format',
			'mediaPlayer.retry' => 'Retry',
			'mediaPlayer.externalPlayer' => 'External Player',
			'mediaPlayer.detailedErrorInfo' => 'Detailed Error Information',
			'mediaPlayer.format' => 'Format',
			'mediaPlayer.suggestion' => 'Suggestion',
			'mediaPlayer.androidWebmCompatibilityIssue' => 'Android devices have limited support for WEBM format. It is recommended to use an external player or download a player app that supports WEBM',
			'mediaPlayer.currentDeviceCodecNotSupported' => 'Current device does not support the codec for this video format',
			'mediaPlayer.checkNetworkConnection' => 'Please check your network connection and try again',
			'mediaPlayer.appMayLackMediaPermission' => 'The app may lack necessary media playback permissions',
			'mediaPlayer.tryOtherVideoPlayer' => 'Please try using other video players',
			'mediaPlayer.unrecognizedVideoFormat' => 'Unrecognized video file',
			'mediaPlayer.unrecognizedVideoFormatSuggestion' => 'The link may have expired, or the response was not a video. Try again, or open it with another app.',
			'mediaPlayer.accessDenied' => 'The server refused this request (403)',
			'mediaPlayer.accessDeniedSuggestion' => 'The playback link has most likely expired. Tap Retry to fetch it again, or open it with another app.',
			'mediaPlayer.mute' => 'Mute',
			'mediaPlayer.unmute' => 'Unmute',
			'mediaPlayer.video' => 'VIDEO',
			'mediaPlayer.serverSelector' => 'CDN Server Selection',
			'mediaPlayer.serverSelectorDescription' => 'Select the server with the lowest latency for the best playback experience',
			'mediaPlayer.retestSpeed' => 'Retest Speed',
			'mediaPlayer.waitingForSpeedTest' => 'Waiting for speed test',
			'mediaPlayer.testingSpeed' => 'Testing speed...',
			'mediaPlayer.testFailed' => 'Test failed',
			'mediaPlayer.loadingServerList' => 'Loading server list...',
			'mediaPlayer.noAvailableServers' => 'No available servers',
			'mediaPlayer.refreshServerList' => 'Refresh Server List',
			'mediaPlayer.cannotGetSource' => 'Cannot get current video source',
			'mediaPlayer.switchedToServer' => ({required Object serverName}) => 'Switched to server: ${serverName}',
			'mediaPlayer.serverCount' => ({required Object count}) => 'Total ${count} servers',
			'mediaPlayer.statusCode' => ({required Object code}) => 'Status code: ${code}',
			'mediaPlayer.connectionFailed' => 'Connection failed',
			'mediaPlayer.connectionTimeout' => 'Connection timeout',
			'mediaPlayer.networkError' => 'Network error',
			'mediaPlayer.sslError' => 'SSL certificate error',
			'mediaPlayer.testCompleted' => 'Test completed',
			'mediaPlayer.local' => 'Local',
			'mediaPlayer.unknown' => 'Unknown',
			'mediaPlayer.localVideoPathEmpty' => 'Local video path is empty',
			'mediaPlayer.localVideoFileNotExists' => ({required Object path}) => 'Local video file does not exist: ${path}',
			'mediaPlayer.unableToPlayLocalVideo' => ({required Object error}) => 'Unable to play local video: ${error}',
			'mediaPlayer.unableToPlayNasVideo' => ({required Object error}) => 'Unable to play the NAS video: ${error}',
			'mediaPlayer.dropVideoFileHere' => 'Drop video file here to play',
			'mediaPlayer.supportedFormats' => 'Supported formats: MP4, MKV, AVI, MOV, WEBM, etc.',
			'mediaPlayer.noSupportedVideoFile' => 'No supported video file found',
			'mediaPlayer.retryingOpenVideoLink' => 'Video link open failed, retrying',
			'mediaPlayer.decoderOpenFailedWithSuggestion' => ({required Object event}) => 'Unable to load decoder: ${event}. Try switching to software decoding in player settings and re-enter the page',
			'mediaPlayer.videoLoadErrorWithDetail' => ({required Object event}) => 'Video load error: ${event}',
			'mediaPlayer.playbackFailureDiagnosticsHint' => 'Repeated playback failures detected. Go to Settings > Diagnostics & Feedback to export logs.',
			'mediaPlayer.openSettingsAction' => 'View',
			'mediaPlayer.notice.semanticsPrefix' => ({required Object message}) => 'Playback notice: ${message}',
			'mediaPlayer.notice.networkUnstable' => 'Check your network; playback may stutter',
			'mediaPlayer.notice.audioTrackUnavailable' => 'No sound available; the video keeps playing',
			'mediaPlayer.notice.hardwareDecodeFellBack' => 'Switched to software decoding; may use more power',
			'mediaPlayer.notice.videoDecodeProblem' => 'Try another quality; the picture may glitch',
			'mediaPlayer.notice.repeatedPlaybackProblems' => 'Export logs to report repeated playback issues',
			'mediaPlayer.notice.issuesSheetTitle' => 'Playback issues',
			'mediaPlayer.notice.issueOccurrences' => ({required Object count}) => 'Occurred ${count} times',
			'mediaPlayer.notice.issueAtPosition' => ({required Object position}) => 'At ${position}',
			'mediaPlayer.notice.noIssuesRecorded' => 'No issues recorded',
			'mediaPlayer.notice.exportLogsAction' => 'Export logs',
			'mediaPlayer.imageLoadFailed' => 'Image Load Failed',
			'mediaPlayer.unsupportedImageFormat' => 'Unsupported Image Format',
			'mediaPlayer.tryOtherViewer' => 'Please try using other viewers',
			'diagnostics.infoSectionTitle' => 'Diagnostics Info',
			'diagnostics.appVersionLabel' => 'App Version',
			'diagnostics.memoryUsage' => ({required Object memMB}) => 'Memory usage: ${memMB}MB',
			'diagnostics.deviceInfoUnavailable' => 'Unable to fetch device info',
			'diagnostics.secureStorageLabel' => 'Secure storage',
			'diagnostics.secureStorageHealthy' => 'Available',
			'diagnostics.secureStorageRecovered' => 'Self-healed by reset (previous data cleared)',
			'diagnostics.secureStorageUnavailable' => 'Unavailable (login saved with fallback encryption)',
			'diagnostics.secureStoragePlatformOptOut' => 'Local encryption by platform policy (system keychain not used on macOS)',
			'diagnostics.secureStorageDualWrite' => ' (dual-write protection on)',
			'diagnostics.schemaHealthLabel' => 'Database schema',
			'diagnostics.schemaHealthOk' => 'OK',
			'diagnostics.schemaHealthRepairedNow' => 'Repaired by the safety net on this launch (migration did not take effect)',
			'diagnostics.schemaHealthRepairedBefore' => 'Was repaired by the safety net before',
			'diagnostics.logPolicySectionTitle' => 'Log Policy',
			'diagnostics.configServiceUnavailable' => 'Config service is not initialized. Log policy cannot be adjusted.',
			'diagnostics.enableLoggingTitle' => 'Enable logging',
			'diagnostics.enableLoggingSubtitle' => 'Disable to stop writing new logs',
			'diagnostics.enableLogPersistenceTitle' => 'Enable log persistence',
			'diagnostics.enableLogPersistenceSubtitle' => 'Disable to keep logs in memory only and stop disk writes',
			'diagnostics.minLogLevelTitle' => 'Minimum log level',
			'diagnostics.minLogLevelSubtitle' => 'Logs below this level will be filtered out',
			'diagnostics.maxFileSizeTitle' => 'Single file size limit',
			'diagnostics.maxFileSizeSubtitle' => 'Rotate when threshold is reached',
			'diagnostics.rotatedFileCountTitle' => 'Main log rotated file count',
			'diagnostics.rotatedFileCountSubtitle' => 'Number of retained files excluding the current file',
			'diagnostics.hangFileSizeTitle' => 'Hang log size limit',
			'diagnostics.hangFileSizeSubtitle' => 'Control hang_events file growth',
			'diagnostics.hangRotatedFileCountTitle' => 'Hang log rotated file count',
			'diagnostics.hangRotatedFileCountSubtitle' => 'Control retained history for hang_events',
			'diagnostics.healthSectionTitle' => 'Log Health',
			'diagnostics.refreshMetrics' => 'Refresh Metrics',
			'diagnostics.toolsSectionTitle' => 'Tools',
			'diagnostics.privacyNotice' => 'Logs may contain sensitive information such as account data and request parameters. Do not post full logs publicly in issues; review first and send by email.',
			'diagnostics.exportLogsTitle' => 'Export Logs',
			'diagnostics.exportLogsSubtitle' => 'Review privacy data before sending to developers',
			'diagnostics.viewLogsTitle' => 'View Logs',
			'diagnostics.viewLogsSubtitle' => 'View runtime logs in real time',
			'diagnostics.copySupportEmailTitle' => 'Copy Support Email',
			'diagnostics.reportIssueTitle' => 'Report Issue',
			'diagnostics.reportIssueSubtitle' => 'Provide reproduction steps on GitHub (do not attach full logs)',
			'diagnostics.healthSummaryUnavailable' => 'No log health data yet',
			'diagnostics.healthMetricsUnavailable' => 'Health metrics have not been collected yet',
			'diagnostics.healthNoRiskIndicators' => 'No risk indicators detected',
			'diagnostics.healthAlert.flushFailureTitle' => 'Flush failures',
			'diagnostics.healthAlert.sinkDegradedTitle' => 'Log writing degraded',
			'diagnostics.healthAlert.sinkDegradedDetail' => 'File sink is in degraded state',
			'diagnostics.healthAlert.queueBacklogTitle' => 'Write queue backlog',
			'diagnostics.healthAlert.queueBacklogDetail' => ({required Object queueDepth, required Object threshold}) => 'queueDepth=${queueDepth} (threshold=${threshold}, may increase memory usage)',
			'diagnostics.healthAlert.highFlushLatencyTitle' => 'High flush latency',
			'diagnostics.healthAlert.droppedTooManyTitle' => 'Too many dropped logs',
			'diagnostics.healthAlert.droppedTooManyDetail' => ({required Object droppedCount, required Object threshold}) => 'droppedCount=${droppedCount} (threshold=${threshold})',
			'diagnostics.healthAlert.rateLimitedTitle' => 'Rate limiting triggered',
			'diagnostics.healthAlert.exportFailedTitle' => 'Log export failures',
			'diagnostics.healthAlert.fileNearLimitTitle' => 'Log file near size limit',
			'diagnostics.healthAlert.fileNearLimitDetail' => ({required Object usagePercent}) => 'currentFileUsage=${usagePercent}% (higher IO rotation pressure)',
			'diagnostics.toast.logServiceNotInitialized' => 'Log service is not initialized',
			'diagnostics.toast.exportSuccess' => 'Logs exported. Please review privacy data before sending by email.',
			'diagnostics.toast.exportFailed' => ({required Object error}) => 'Export failed: ${error}',
			'diagnostics.toast.supportEmailCopied' => 'Support email copied. Paste it into your mail client and attach logs.',
			'diagnostics.shareSubject' => 'LoveIwara diagnostics logs (contains sensitive data, share carefully)',
			'logViewer.title' => 'Log Viewer',
			'logViewer.searchHint' => 'Search logs...',
			'logViewer.emptyState' => 'No logs',
			'logViewer.copiedToClipboard' => 'Copied to clipboard',
			'crashRecoveryDialog.title' => 'App exited unexpectedly',
			'crashRecoveryDialog.description' => 'We detected an unclean exit in the last session. Please export diagnostics logs and email them to the developer to help us fix the issue.',
			'crashRecoveryDialog.previousVersion' => ({required Object version}) => 'Last version: ${version}',
			'crashRecoveryDialog.previousStart' => ({required Object time}) => 'Last launch: ${time}',
			'crashRecoveryDialog.lastException' => ({required Object message}) => 'Last exception: ${message}',
			'crashRecoveryDialog.lastHangRecovered' => 'A UI hang was detected last time and recovered automatically',
			'crashRecoveryDialog.lastHangStalled' => ({required Object stalledMs}) => 'A possible UI freeze was detected last time, lasting about ${stalledMs}ms',
			'crashRecoveryDialog.exportGuide' => 'Go to Settings > Diagnostics & Feedback > Export Logs.',
			'crashRecoveryDialog.privacyHint' => 'Logs may contain private data. Please review before emailing to:',
			'crashRecoveryDialog.issueWarning' => 'Do not attach full logs publicly in GitHub issues',
			'crashRecoveryDialog.acknowledge' => 'Got it',
			'crashRecoveryDialog.supportEmailCopied' => 'Email copied',
			'linkInputDialog.title' => 'Input Link',
			'linkInputDialog.supportedLinksHint' => ({required Object webName}) => 'Support intelligently identify multiple ${webName} links and quickly jump to the corresponding page in the app (separate links from other text with spaces)',
			'linkInputDialog.inputHint' => ({required Object webName}) => 'Please enter ${webName} link',
			'linkInputDialog.validatorEmptyLink' => 'Please enter link',
			'linkInputDialog.validatorNoIwaraLink' => ({required Object webName}) => 'No valid ${webName} link detected',
			'linkInputDialog.multipleLinksDetected' => 'Multiple links detected, please select one:',
			'linkInputDialog.notIwaraLink' => ({required Object webName}) => 'Not a valid ${webName} link',
			'linkInputDialog.linkParseError' => ({required Object error}) => 'Link parsing error: ${error}',
			'linkInputDialog.unsupportedLinkDialogTitle' => 'Unsupported Link',
			'linkInputDialog.unsupportedLinkDialogContent' => 'This link type cannot be opened directly in the app and needs to be accessed using an external browser.\n\nDo you want to open this link in a browser?',
			'linkInputDialog.openInBrowser' => 'Open in Browser',
			'linkInputDialog.confirmOpenBrowserDialogTitle' => 'Confirm Open Browser',
			'linkInputDialog.confirmOpenBrowserDialogContent' => 'The following link is about to be opened in an external browser:',
			'linkInputDialog.confirmContinueBrowserOpen' => 'Are you sure you want to continue?',
			'linkInputDialog.browserOpenFailed' => 'Failed to open link',
			'linkInputDialog.unsupportedLink' => 'Unsupported Link',
			'linkInputDialog.cancel' => 'Cancel',
			'linkInputDialog.confirm' => 'Open in Browser',
			'log.logManagement' => 'Log Management',
			'log.enableLogPersistence' => 'Enable Log Persistence',
			'log.enableLogPersistenceDesc' => 'Save logs to the database for analysis',
			'log.logDatabaseSizeLimit' => 'Log Database Size Limit',
			'log.logDatabaseSizeLimitDesc' => ({required Object size}) => 'Current: ${size}',
			'log.exportCurrentLogs' => 'Export Current Logs',
			'log.exportCurrentLogsDesc' => 'Export the current application logs to help developers diagnose problems',
			'log.exportHistoryLogs' => 'Export History Logs',
			'log.exportHistoryLogsDesc' => 'Export logs within a specified date range',
			'log.exportMergedLogs' => 'Export Merged Logs',
			'log.exportMergedLogsDesc' => 'Export merged logs within a specified date range',
			'log.showLogStats' => 'Show Log Stats',
			'log.logExportSuccess' => 'Log export success',
			'log.logExportFailed' => ({required Object error}) => 'Log export failed: ${error}',
			'log.showLogStatsDesc' => 'View statistics of various types of logs',
			'log.logExtractFailed' => ({required Object error}) => 'Failed to get log statistics: ${error}',
			'log.clearAllLogs' => 'Clear All Logs',
			'log.clearAllLogsDesc' => 'Clear all log data',
			'log.confirmClearAllLogs' => 'Confirm Clear',
			'log.confirmClearAllLogsDesc' => 'Are you sure you want to clear all log data? This operation cannot be undone.',
			'log.clearAllLogsSuccess' => 'Log cleared successfully',
			'log.clearAllLogsFailed' => ({required Object error}) => 'Failed to clear logs: ${error}',
			'log.unableToGetLogSizeInfo' => 'Unable to get log size information',
			'log.currentLogSize' => 'Current Log Size:',
			'log.logCount' => 'Log Count:',
			'log.logCountUnit' => 'logs',
			'log.logSizeLimit' => 'Log Size Limit:',
			'log.usageRate' => 'Usage Rate:',
			'log.exceedLimit' => 'Exceed Limit',
			'log.remaining' => 'Remaining',
			'log.currentLogSizeExceededPleaseCleanOldLogsOrIncreaseLogSizeLimit' => 'Current log size exceeded, please clean old logs or increase log size limit',
			'log.currentLogSizeAlmostExceededPleaseCleanOldLogs' => 'Current log size almost exceeded, please clean old logs',
			'log.cleaningOldLogs' => 'Cleaning old logs...',
			'log.logCleaningCompleted' => 'Log cleaning completed',
			'log.logCleaningProcessMayNotBeCompleted' => 'Log cleaning process may not be completed',
			'log.cleanExceededLogs' => 'Clean exceeded logs',
			'log.noLogsToExport' => 'No logs to export',
			'log.exportingLogs' => 'Exporting logs...',
			'log.noHistoryLogsToExport' => 'No history logs to export, please try using the app for a while first',
			'log.selectLogDate' => 'Select Log Date',
			'log.today' => 'Today',
			'log.selectMergeRange' => 'Select Merge Range',
			'log.selectMergeRangeHint' => 'Please select the log time range to merge',
			'log.selectMergeRangeDays' => ({required Object days}) => 'Recent ${days} days',
			'log.logStats' => 'Log Stats',
			'log.todayLogs' => ({required Object count}) => 'Today Logs: ${count} logs',
			'log.recent7DaysLogs' => ({required Object count}) => 'Recent 7 Days Logs: ${count} logs',
			'log.totalLogs' => ({required Object count}) => 'Total Logs: ${count} logs',
			'log.setLogDatabaseSizeLimit' => 'Set Log Database Size Limit',
			'log.currentLogSizeWithSize' => ({required Object size}) => 'Current Log Size: ${size}',
			'log.warning' => 'Warning',
			'log.newSizeLimit' => ({required Object size}) => 'New size limit: ${size}',
			'log.confirmToContinue' => 'Confirm to continue',
			'log.logSizeLimitSetSuccess' => ({required Object size}) => 'Log size limit set to ${size}',
			'emoji.recentlyUsed' => 'Recent',
			'emoji.insertedCount' => ({required Object count}) => '${count} inserted',
			'emoji.name' => 'Emoji',
			'emoji.size' => 'Size',
			'emoji.small' => 'Small',
			'emoji.medium' => 'Medium',
			'emoji.large' => 'Large',
			'emoji.extraLarge' => 'Extra Large',
			'emoji.copyEmojiLinkSuccess' => 'Emoji link copied',
			'emoji.preview' => 'Emoji Preview',
			'emoji.library' => 'Emoji Library',
			'emoji.noEmojis' => 'No emojis',
			'emoji.clickToAddEmojis' => 'Click the button in the top right to add emojis',
			'emoji.addEmojis' => 'Add Emojis',
			'emoji.imagePreview' => 'Image Preview',
			'emoji.imageLoadFailed' => 'Image load failed',
			'emoji.loading' => 'Loading...',
			'emoji.delete' => 'Delete',
			'emoji.close' => 'Close',
			'emoji.deleteImage' => 'Delete Image',
			'emoji.confirmDeleteImage' => 'Are you sure you want to delete this image?',
			'emoji.cancel' => 'Cancel',
			'emoji.batchDelete' => 'Batch Delete',
			'emoji.confirmBatchDelete' => ({required Object count}) => 'Are you sure you want to delete the selected ${count} images? This operation cannot be undone.',
			'emoji.deleteSuccess' => 'Successfully deleted',
			'emoji.addImage' => 'Add Image',
			'emoji.addImageByUrl' => 'Add by URL',
			'emoji.addImageUrl' => 'Add Image URL',
			'emoji.imageUrl' => 'Image URL',
			'emoji.enterImageUrl' => 'Please enter image URL',
			'emoji.add' => 'Add',
			'emoji.batchImport' => 'Batch Import',
			'emoji.enterJsonUrlArray' => 'Please enter JSON format URL array:',
			'emoji.formatExample' => 'Format example:\n["url1", "url2", "url3"]',
			'emoji.pasteJsonUrlArray' => 'Please paste JSON format URL array',
			'emoji.import' => 'Import',
			'emoji.importSuccess' => ({required Object count}) => 'Successfully imported ${count} images',
			'emoji.jsonFormatError' => 'JSON format error, please check input',
			'emoji.createGroup' => 'Create Emoji Group',
			'emoji.groupName' => 'Group Name',
			'emoji.enterGroupName' => 'Please enter group name',
			'emoji.create' => 'Create',
			'emoji.editGroupName' => 'Edit Group Name',
			'emoji.save' => 'Save',
			'emoji.deleteGroup' => 'Delete Group',
			'emoji.confirmDeleteGroup' => 'Are you sure you want to delete this emoji group? All images in the group will also be deleted.',
			'emoji.imageCount' => ({required Object count}) => '${count} images',
			'emoji.selectEmoji' => 'Select Emoji',
			'emoji.noEmojisInGroup' => 'No emojis in this group',
			'emoji.goToSettingsToAddEmojis' => 'Go to settings to add emojis',
			'emoji.emojiManagement' => 'Emoji Management',
			'emoji.manageEmojiGroupsAndImages' => 'Manage emoji groups and images',
			'emoji.uploadLocalImages' => 'Upload Local Images',
			'emoji.uploadingImages' => 'Uploading Images',
			'emoji.uploadingImagesProgress' => ({required Object count}) => 'Uploading ${count} images, please wait...',
			'emoji.doNotCloseDialog' => 'Please do not close this dialog',
			'emoji.uploadSuccess' => ({required Object count}) => 'Successfully uploaded ${count} images',
			'emoji.uploadFailed' => ({required Object count}) => 'Failed ${count}',
			'emoji.uploadFailedMessage' => 'Image upload failed, please check network connection or file format',
			'emoji.uploadErrorMessage' => ({required Object error}) => 'Error occurred during upload: ${error}',
			'searchFilter.selectField' => 'Select Field',
			'searchFilter.add' => 'Add',
			'searchFilter.clear' => 'Clear',
			'searchFilter.clearAll' => 'Clear All',
			'searchFilter.generatedQuery' => 'Generated Query',
			'searchFilter.copyToClipboard' => 'Copy to Clipboard',
			'searchFilter.copied' => 'Copied',
			'searchFilter.filterCount' => ({required Object count}) => '${count} filters',
			'searchFilter.filterSettings' => 'Filter Settings',
			'searchFilter.field' => 'Field',
			'searchFilter.operator' => 'Operator',
			'searchFilter.language' => 'Language',
			'searchFilter.value' => 'Value',
			'searchFilter.dateRange' => 'Date Range',
			'searchFilter.numberRange' => 'Number Range',
			'searchFilter.from' => 'From',
			'searchFilter.to' => 'To',
			'searchFilter.date' => 'Date',
			'searchFilter.number' => 'Number',
			'searchFilter.boolean' => 'Boolean',
			'searchFilter.tags' => 'Tags',
			'searchFilter.select' => 'Select',
			'searchFilter.clickToSelectDate' => 'Click to select date',
			'searchFilter.pleaseEnterValidNumber' => 'Please enter valid number',
			'searchFilter.pleaseEnterValidDate' => 'Please enter valid date format (YYYY-MM-DD)',
			'searchFilter.startValueMustBeLessThanEndValue' => 'Start value must be less than end value',
			'searchFilter.startDateMustBeBeforeEndDate' => 'Start date must be before end date',
			'searchFilter.pleaseFillStartValue' => 'Please fill start value',
			'searchFilter.pleaseFillEndValue' => 'Please fill end value',
			'searchFilter.rangeValueFormatError' => 'Range value format error',
			'searchFilter.contains' => 'Contains',
			'searchFilter.equals' => 'Equals',
			'searchFilter.notEquals' => 'Not Equals',
			'searchFilter.greaterThan' => '>',
			'searchFilter.greaterEqual' => '>=',
			'searchFilter.lessThan' => '<',
			'searchFilter.lessEqual' => '<=',
			'searchFilter.range' => 'Range',
			'searchFilter.kIn' => 'Contains Any',
			'searchFilter.notIn' => 'Not Contains Any',
			'searchFilter.username' => 'Username',
			'searchFilter.nickname' => 'Nickname',
			'searchFilter.registrationDate' => 'Registration Date',
			'searchFilter.description' => 'Description',
			'searchFilter.title' => 'Title',
			'searchFilter.body' => 'Body',
			'searchFilter.author' => 'Author',
			'searchFilter.publishDate' => 'Publish Date',
			'searchFilter.private' => 'Private',
			'searchFilter.duration' => 'Duration (seconds)',
			'searchFilter.likes' => 'Likes',
			'searchFilter.views' => 'Views',
			'searchFilter.comments' => 'Comments',
			'searchFilter.rating' => 'Rating',
			'searchFilter.imageCount' => 'Image Count',
			'searchFilter.videoCount' => 'Video Count',
			'searchFilter.createDate' => 'Create Date',
			'searchFilter.content' => 'Content',
			'searchFilter.all' => 'All',
			'searchFilter.adult' => 'Adult',
			'searchFilter.general' => 'General',
			'searchFilter.yes' => 'Yes',
			'searchFilter.no' => 'No',
			'searchFilter.users' => 'Users',
			'searchFilter.videos' => 'Videos',
			'searchFilter.images' => 'Images',
			'searchFilter.posts' => 'Posts',
			'searchFilter.forumThreads' => 'Forum Threads',
			'searchFilter.forumPosts' => 'Forum Posts',
			'searchFilter.playlists' => 'Playlists',
			'searchFilter.sortTypes.relevance' => 'Relevance',
			'searchFilter.sortTypes.latest' => 'Latest',
			'searchFilter.sortTypes.views' => 'Views',
			'searchFilter.sortTypes.likes' => 'Likes',
			'searchFilter.drawerSubtitle' => 'Changes apply instantly',
			'firstTimeSetup.welcome.title' => 'Welcome',
			'firstTimeSetup.welcome.subtitle' => 'Let\'s start your personalized setup journey',
			'firstTimeSetup.welcome.description' => 'Just a few steps to tailor the best experience for you',
			'firstTimeSetup.basic.title' => 'Basic Settings',
			'firstTimeSetup.basic.subtitle' => 'Personalize your experience',
			'firstTimeSetup.basic.description' => 'Choose the preferences that suit you',
			'firstTimeSetup.network.title' => 'Network Settings',
			'firstTimeSetup.network.subtitle' => 'Configure network options',
			'firstTimeSetup.network.description' => 'Adjust based on your network environment',
			'firstTimeSetup.network.tip' => 'A restart is required after successful configuration to take effect',
			'firstTimeSetup.theme.title' => 'Theme Settings',
			'firstTimeSetup.theme.subtitle' => 'Choose your preferred appearance',
			'firstTimeSetup.theme.description' => 'Personalize your visual experience',
			'firstTimeSetup.player.title' => 'Player Settings',
			'firstTimeSetup.player.subtitle' => 'Configure playback controls',
			'firstTimeSetup.player.description' => 'Quickly set commonly used playback preferences',
			'firstTimeSetup.spatial.title' => 'Spatial Playback',
			'firstTimeSetup.spatial.subtitle' => 'Watching and browsing on the headset',
			'firstTimeSetup.spatial.description' => 'On the headset, videos and galleries appear in the space around you instead of inside this floating panel',
			'firstTimeSetup.completion.title' => 'Complete Setup',
			'firstTimeSetup.completion.subtitle' => 'You\'re ready to start your journey',
			'firstTimeSetup.completion.description' => 'Please read and agree to the related agreements',
			'firstTimeSetup.completion.agreementTitle' => 'User Agreement and Community Rules',
			'firstTimeSetup.completion.agreementDesc' => 'Before using this app, please carefully read and agree to our user agreement and community rules. These terms help maintain a good environment.',
			'firstTimeSetup.completion.checkboxTitle' => 'I have read and agree to the user agreement and community rules',
			'firstTimeSetup.completion.checkboxSubtitle' => 'You cannot use the app if you disagree',
			'firstTimeSetup.common.settingsChangeableTip' => 'These settings can be changed anytime in Settings',
			'firstTimeSetup.common.previousStep' => 'Previous step',
			'firstTimeSetup.common.nextStep' => 'Next step',
			'firstTimeSetup.common.finishSetup' => 'Finish setup',
			'firstTimeSetup.common.agreeAgreementSnackbar' => 'Please agree to the user agreement and community rules first',
			'proxyHelper.systemProxyDetected' => 'System proxy detected',
			_ => null,
		} ?? switch (path) {
			'proxyHelper.copied' => 'Copied',
			'proxyHelper.copy' => 'Copy',
			'tagSelector.selectTags' => 'Select Tags',
			'tagSelector.clickToSelectTags' => 'Click to select tags',
			'tagSelector.addTag' => 'Add Tag',
			'tagSelector.removeTag' => 'Remove Tag',
			'tagSelector.deleteTag' => 'Delete Tag',
			'tagSelector.usageInstructions' => 'First add tags, then click to select from existing tags',
			'tagSelector.usageInstructionsTooltip' => 'Usage Instructions',
			'tagSelector.addTagTooltip' => 'Add Tag',
			'tagSelector.removeTagTooltip' => 'Remove Tag',
			'tagSelector.cancelSelection' => 'Cancel Selection',
			'tagSelector.selectAll' => 'Select All',
			'tagSelector.cancelSelectAll' => 'Cancel Select All',
			'tagSelector.delete' => 'Delete',
			'anime4k.realTimeVideoUpscalingAndDenoising' => 'Real-time video upscaling and denoising, improving animation video quality',
			'anime4k.settings' => 'Anime4K Settings',
			'anime4k.preset' => 'Anime4K Preset',
			'anime4k.disable' => 'Disable Anime4K',
			'anime4k.disableDescription' => 'Disable video enhancement effects',
			'anime4k.highQualityPresets' => 'High Quality Presets',
			'anime4k.fastPresets' => 'Fast Presets',
			'anime4k.litePresets' => 'Lightweight Presets',
			'anime4k.moreLitePresets' => 'More Lightweight Presets',
			'anime4k.customPresets' => 'Custom Presets',
			'anime4k.presetGroups.highQuality' => 'High Quality',
			'anime4k.presetGroups.fast' => 'Fast',
			'anime4k.presetGroups.lite' => 'Lite',
			'anime4k.presetGroups.moreLite' => 'More Lite',
			'anime4k.presetGroups.custom' => 'Custom',
			'anime4k.presetDescriptions.mode_a_hq' => 'Suitable for most 1080p animations, especially those dealing with blur, resampling and compression artifacts. Provides the highest perceived quality.',
			'anime4k.presetDescriptions.mode_b_hq' => 'Suitable for animations with slight blur or ringing effects caused by scaling. Can effectively reduce ringing and aliasing.',
			'anime4k.presetDescriptions.mode_c_hq' => 'Suitable for high-quality sources (such as native 1080p animations or movies). Denoises and provides the highest PSNR.',
			'anime4k.presetDescriptions.mode_a_a_hq' => 'Enhanced version of Mode A, providing ultimate perceived quality and can reconstruct almost all degraded lines. May produce oversharpening or ringing.',
			'anime4k.presetDescriptions.mode_b_b_hq' => 'Enhanced version of Mode B, providing higher perceived quality, further optimizing lines and reducing artifacts.',
			'anime4k.presetDescriptions.mode_c_a_hq' => 'Perceived quality enhanced version of Mode C, maintaining high PSNR while attempting to reconstruct some line details.',
			'anime4k.presetDescriptions.mode_a_fast' => 'Fast version of Mode A, balancing quality and performance, suitable for most 1080p animations.',
			'anime4k.presetDescriptions.mode_b_fast' => 'Fast version of Mode B, for handling slight artifacts and ringing with lower overhead.',
			'anime4k.presetDescriptions.mode_c_fast' => 'Fast version of Mode C, for fast denoising and upscaling of high-quality sources.',
			'anime4k.presetDescriptions.mode_a_a_fast' => 'Fast version of Mode A+A, pursuing higher perceived quality in performance-constrained devices.',
			'anime4k.presetDescriptions.mode_b_b_fast' => 'Fast version of Mode B+B, providing enhanced line repair and artifact processing for performance-constrained devices.',
			'anime4k.presetDescriptions.mode_c_a_fast' => 'Fast version of Mode C+A, performing fast processing of high-quality sources while providing light line repair.',
			'anime4k.presetDescriptions.upscale_only_s' => 'Ultra-fast x2 upscaling using only the fastest CNN model, no repair and denoising, minimal performance overhead.',
			'anime4k.presetDescriptions.upscale_deblur_fast' => 'Fast upscaling and deblurring using traditional non-CNN algorithms, better than default player algorithms with very low performance overhead.',
			'anime4k.presetDescriptions.restore_s_only' => 'Repair only using the fastest CNN model, no upscaling. Suitable for native resolution playback where you want to improve quality.',
			'anime4k.presetDescriptions.denoise_bilateral_fast' => 'Fast denoising using traditional bilateral filtering, extremely fast, suitable for processing light noise.',
			'anime4k.presetDescriptions.upscale_non_cnn' => 'Fast upscaling using traditional algorithms, very low performance overhead, better than player defaults.',
			'anime4k.presetDescriptions.mode_a_fast_darken' => 'Mode A (Fast) + Line darkening, adding line darkening effects on top of fast mode A for more prominent, stylized lines.',
			'anime4k.presetDescriptions.mode_a_hq_thin' => 'Mode A (HQ) + Line thinning, adding line thinning effects on top of high quality mode A for more refined appearance.',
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
			'anime4k.presetNames.upscale_only_s' => 'CNN Upscaling (Ultra Fast)',
			'anime4k.presetNames.upscale_deblur_fast' => 'Upscaling & Deblurring (Fast)',
			'anime4k.presetNames.restore_s_only' => 'Restoration (Ultra Fast)',
			'anime4k.presetNames.denoise_bilateral_fast' => 'Bilateral Denoising (Ultra Fast)',
			'anime4k.presetNames.upscale_non_cnn' => 'Non-CNN Upscaling (Ultra Fast)',
			'anime4k.presetNames.mode_a_fast_darken' => 'Mode A (Fast) + Line Darkening',
			'anime4k.presetNames.mode_a_hq_thin' => 'Mode A (HQ) + Line Thinning',
			'anime4k.performanceTip' => '💡 Tip: Choose appropriate presets based on device performance. Low-end devices are recommended to use lightweight presets.',
			'anime4k.compatibilityTip' => '⚠️ Some mobile GPUs (e.g. Kirin 980 / Mali-G76) cannot render any custom shader. If the picture turns black while audio keeps playing, turn Anime4K off here.',
			'anime4k.autoDisabledOnRenderFailure' => 'Your device\'s GPU failed to render the Anime4K shader, so it has been turned off automatically.',
			'siteMode.title' => 'Site Mode',
			'siteMode.mainSite' => 'Main',
			'siteMode.aiSite' => 'AI',
			'siteMode.drawerSubtitle' => ({required Object currentSite, required Object nextSite}) => 'Current ${currentSite} · Tap to switch to ${nextSite}',
			'siteMode.dialogTitle' => 'Switch Site Mode',
			'siteMode.dialogDescription' => 'Switching will refresh the entire app and reset previously loaded lists and page state.',
			'siteMode.chooseLinkTargetTitle' => 'Choose Target Site',
			'siteMode.chooseLinkTargetDescription' => 'This link does not include a domain. Please choose whether to open it in Main or AI.',
			'siteMode.chooseLinkTargetHint' => 'Once opened, this page and its follow-up detail requests will continue using the selected site.',
			'siteMode.alreadyUsing' => 'You are already using this site mode.',
			'siteMode.openInSite' => ({required Object site}) => 'Open in ${site}',
			'siteMode.confirmUsing' => ({required Object site}) => 'After confirming, future requests will use ${site} mode.',
			'siteMode.switched' => ({required Object site}) => 'Switched to ${site}. The app has been refreshed.',
			'savedSearchConfig.title' => 'Saved Filters',
			'savedSearchConfig.empty' => 'No saved filters yet',
			'savedSearchConfig.saveTooltip' => 'Save current filter',
			'savedSearchConfig.namePromptTitle' => 'Save Filter',
			'savedSearchConfig.nameLabel' => 'Name',
			'savedSearchConfig.nameHint' => 'Enter a name',
			'savedSearchConfig.saveSuccess' => 'Filter saved',
			'savedSearchConfig.deleteSuccess' => 'Filter removed',
			'savedSearchConfig.addCurrent' => 'Save current filter',
			'savedSearchConfig.reorderHint' => 'Long-press and drag to reorder',
			'savedSearchConfig.rename' => 'Rename',
			'savedSearchConfig.unnamed' => 'Unnamed',
			'savedSearchConfig.noConditions' => 'All content (no filter)',
			'savedSearchConfig.tagsCount' => ({required Object count}) => '${count} tags',
			'savedSearch.title' => 'Saved Searches',
			'savedSearch.empty' => 'No saved searches yet',
			'savedSearch.saveTooltip' => 'Save current search',
			'savedSearch.namePromptTitle' => 'Save Search',
			'savedSearch.nameLabel' => 'Name',
			'savedSearch.nameHint' => 'Enter a name',
			'savedSearch.saveSuccess' => 'Search saved',
			'savedSearch.deleteSuccess' => 'Search removed',
			'savedSearch.addCurrent' => 'Save current search',
			'savedSearch.reorderHint' => 'Long-press and drag to reorder',
			'savedSearch.rename' => 'Rename',
			'savedSearch.noKeyword' => '(No keyword)',
			'savedSearch.filtersCount' => ({required Object count}) => '${count} filters',
			'defaultBlacklistReminder.title' => 'Default Tag Blacklist Detected',
			'defaultBlacklistReminder.content' => 'Your account is still using the tag blacklist that the website automatically applies to every new account. Would you like to review and manage it?',
			'defaultBlacklistReminder.goManage' => 'Manage',
			'defaultBlacklistReminder.dismiss' => 'Not now',
			'hideSensitiveReminder.contentFilter' => 'Content filtering',
			'hideSensitiveReminder.desc' => 'When on, every video and image with a sensitive tag is hidden from search and lists. This is separate from your tag blacklist: even if those tags are not blacklisted, the content stays hidden. Synced with your iwara account settings.',
			'hideSensitiveReminder.blacklistHint' => 'Hides only the tags you added yourself',
			'hideSensitiveReminder.turnedOff' => '“Hide Sensitive Content” is off. Refresh a list to see the change.',
			'hideSensitiveReminder.turnedOn' => '“Hide Sensitive Content” is on',
			'hideSensitiveReminder.updateFailed' => ({required Object error}) => 'Failed to update “Hide Sensitive Content”: ${error}',
			'hideSensitiveReminder.reminderTitle' => '“Hide Sensitive Content” is on',
			'hideSensitiveReminder.reminderContent' => 'Your iwara account has “Hide Sensitive Content” turned on. It hides every video and image with a sensitive tag from search and lists. This is separate from the tag blacklist: even if those tags are not on your blacklist, the content stays hidden while it is on.\n\nWe will only remind you once. You can change it any time on the Tag Blacklist page or your profile page.',
			'hideSensitiveReminder.keepOn' => 'Keep it on',
			'hideSensitiveReminder.goSettings' => 'Settings',
			'hideSensitiveReminder.turnOff' => 'Turn off',
			'colorVisionAssist.title' => 'Color Vision Assist',
			'colorVisionAssist.description' => 'Corrects video colors for color-vision-deficient viewers, can be used together with Anime4K',
			'colorVisionAssist.galleryDescription' => 'Corrects gallery image colors for color-vision-deficient viewers (independent of the player switch)',
			'colorVisionAssist.galleryDescriptionSpatial' => 'Corrects gallery image colors for color-vision-deficient viewers. Applies only to the 2D viewer inside this panel — images on the spatial screen are rendered natively and do not pass through this filter',
			'colorVisionAssist.disable' => 'Off',
			'colorVisionAssist.disableDescription' => 'No color correction',
			'colorVisionAssist.protanopia' => 'Red Assist (Protanopia)',
			'colorVisionAssist.protanopiaDescription' => 'For protanopia — difficulty distinguishing red',
			'colorVisionAssist.deuteranopia' => 'Green Assist (Deuteranopia)',
			'colorVisionAssist.deuteranopiaDescription' => 'For deuteranopia — difficulty distinguishing green',
			'colorVisionAssist.tritanopia' => 'Blue Assist (Tritanopia)',
			'colorVisionAssist.tritanopiaDescription' => 'For tritanopia — difficulty distinguishing blue and yellow',
			'colorVisionAssist.appliedToast' => ({required Object filterName}) => '${filterName} applied, takes effect immediately',
			'colorVisionAssist.disabledToast' => 'Color vision assist disabled',
			'externalPlayer.title' => 'Open with another app',
			'externalPlayer.description' => 'Hand the current video to another player on this device, such as Skybox or Pigasus on a VR headset, or MX Player and VLC on a phone',
			'externalPlayer.openWithOtherApp' => 'Choose another app',
			'externalPlayer.openWithOtherAppDescription' => 'Show the system chooser and pick a player to take over',
			'externalPlayer.openWithSystemPlayer' => 'Open in default player',
			'externalPlayer.openWithSystemPlayerDescription' => 'Hand it to the system\'s default video app',
			'externalPlayer.copyLink' => 'Copy video link',
			'externalPlayer.copyLinkDescription' => 'For players that can only paste a URL, such as Skybox or DeoVR',
			'externalPlayer.linkCopied' => 'Video link copied',
			'externalPlayer.sourceLocal' => 'Local file',
			'externalPlayer.sourceOnline' => 'Direct link',
			'externalPlayer.sourceOnlineWithQuality' => ({required Object quality}) => 'Direct link · ${quality}',
			'externalPlayer.onlineLinkExpiryHint' => 'Direct links expire, so an external player may stop partway through. Downloading first is the reliable route.',
			'externalPlayer.vrPlayerHint' => 'If your VR player is missing from the chooser, use Copy video link and paste it inside that player.',
			'externalPlayer.noHandler' => 'No app on this device can open the video',
			'externalPlayer.handoffFailed' => ({required Object message}) => 'Handoff failed: ${message}',
			'externalPlayer.handoffFailedUnknown' => 'Handoff failed',
			'externalPlayer.sourceUnavailable' => 'Could not get the current video address, please try again',
			'externalPlayer.localFileMissing' => 'The local file no longer exists',
			'externalPlayer.handedOff' => 'Handed off to the external player',
			'externalPlayer.desktopSectionTitle' => 'External players',
			'externalPlayer.managePlayers' => 'Manage external players',
			'externalPlayer.managePlayersDescWindows' => 'PCVR players like HereSphere, DeoVR and Whirligig are not the system default app. Point this at their .exe and you can hand the current video over straight from the player.',
			'externalPlayer.managePlayersDescMac' => 'Point this at players such as IINA, VLC or mpv and you can hand the current video over straight from the player.',
			'externalPlayer.managePlayersDescLinux' => 'Point this at players such as mpv, VLC or Celluloid and you can hand the current video over straight from the player.',
			'externalPlayer.pickExecutableHintWindows' => 'Pick the main .exe inside the player\'s install folder, e.g. HereSphere.exe or vlc.exe. Desktop shortcuts (.lnk) will not work.',
			'externalPlayer.pickExecutableHintMac' => 'Pick the player\'s .app in Applications, e.g. IINA.app — the real executable inside is located for you.',
			'externalPlayer.pickExecutableHintLinux' => 'Pick the player\'s executable, e.g. /usr/bin/mpv. Running which mpv will tell you where it lives.',
			'externalPlayer.emptyStateGuide' => ({required Object examples}) => 'Once configured it shows up as its own entry under Open with another app on the player page. Common ones: ${examples}',
			'externalPlayer.detectNothingFoundGuide' => 'No installed players found. Custom install folders and portable builds cannot be detected — use Add player to point at one yourself.',
			'externalPlayer.detectNothingNew' => 'No new players found; everything installed is already in the list',
			'externalPlayer.detectFailed' => 'Detection failed — use Add player to point at one yourself',
			'externalPlayer.advancedOptions' => 'Advanced',
			'externalPlayer.playerNameHint' => 'Leave empty to use the file name',
			'externalPlayer.executablePathRequired' => 'Choose the player\'s executable first',
			'externalPlayer.playerCount' => ({required Object count}) => '${count} configured',
			'externalPlayer.noPlayerConfigured' => 'No external player configured yet',
			'externalPlayer.autoDetect' => 'Auto-detect',
			'externalPlayer.detecting' => 'Detecting…',
			'externalPlayer.detectFound' => ({required Object count}) => 'Found ${count} player(s)',
			'externalPlayer.detectNothingFound' => 'No new players found, add one manually',
			'externalPlayer.autoDetectedTag' => 'detected',
			'externalPlayer.addPlayer' => 'Add player',
			'externalPlayer.editPlayer' => 'Edit player',
			'externalPlayer.playerName' => 'Name',
			'externalPlayer.executablePath' => 'Executable',
			'externalPlayer.browse' => 'Browse',
			'externalPlayer.argumentTemplate' => 'Launch arguments',
			'externalPlayer.argumentTemplateHint' => 'Use {input} for the video path or URL. Leave empty to pass it as the only argument.',
			'externalPlayer.nameAndPathRequired' => 'Name and executable are both required',
			'externalPlayer.testLaunch' => 'Test launch',
			'externalPlayer.testLaunched' => 'Player launched',
			'externalPlayer.testFailed' => 'Launch failed, check the executable path',
			'externalPlayer.executableMissing' => 'Executable not found',
			'externalPlayer.openWithNamed' => ({required Object name}) => 'Open in ${name}',
			'externalPlayer.managePlayersEntry' => 'Manage external players…',
			'watchLater.title' => 'Watch Later',
			'watchLater.addToWatchLater' => 'Watch later',
			'watchLater.removeFromWatchLater' => 'Remove from Watch Later',
			'watchLater.addedToWatchLater' => 'Added to Watch Later',
			'watchLater.alreadyInWatchLater' => 'Already in Watch Later',
			'watchLater.removedFromWatchLater' => 'Removed from Watch Later',
			'watchLater.removedCount' => ({required Object count}) => 'Removed ${count} items',
			'watchLater.viewWatchLaterList' => 'View list',
			'watchLater.addFailed' => 'Failed to add to Watch Later',
			'watchLater.invalidItem' => 'Unavailable',
			'watchLater.clearWatched' => 'Clear watched',
			'watchLater.watchedCleared' => ({required Object count}) => 'Cleared ${count} watched items',
			'watchLater.noWatchedToClear' => 'Nothing watched to clear',
			'watchLater.emptyVideo' => 'No videos in Watch Later yet',
			'watchLater.emptyGallery' => 'No galleries in Watch Later yet',
			'watchLater.filterAll' => 'All',
			'watchLater.filterUnwatched' => 'Unwatched',
			'watchLater.sortRecentlyAdded' => 'Recently added',
			'watchLater.sortEarliestAdded' => 'Earliest added',
			'watchLater.watched' => 'Watched',
			'watchLater.playlistLoadFailed' => 'Failed to load playlists',
			'watchLater.noPlaylists' => 'No playlists yet',
			'watchLater.undo' => 'Undo',
			'watchLater.clearWatchedConfirm' => 'Clear everything you have already watched in this tab? This cannot be undone.',
			'watchLater.emptyUnwatchedVideo' => 'Nothing left to watch here',
			'watchLater.emptyUnwatchedGallery' => 'Nothing left to view here',
			'watchLater.queueLoadFailed' => 'Failed to load, tap to retry',
			'mediaMenu.like' => 'Like',
			'mediaMenu.unlike' => 'Unlike',
			'mediaMenu.viewAuthor' => 'View author',
			'mediaMenu.inFolders' => ({required Object count}) => '${count} folders',
			'mediaMenu.inPlaylists' => ({required Object count}) => '${count} playlists',
			'mediaMenu.downloaded' => 'Downloaded',
			'mediaPreview.preview' => 'Preview',
			'mediaPreview.openDetail' => 'Open',
			'mediaPreview.moreActions' => 'More actions',
			'mediaPreview.previousImage' => 'Previous image',
			'mediaPreview.nextImage' => 'Next image',
			'playbackQueue.galleryImageCount' => ({required Object count}) => '${count} images',
			'playbackQueue.upNext' => 'Up next',
			'playbackQueue.sourceTab' => 'Source',
			'playbackQueue.emptyQueue' => 'Nothing playable in this queue',
			'playbackQueue.emptyGalleryQueue' => 'No galleries in this queue',
			'playbackQueue.nowPlaying' => 'Now playing',
			'playbackQueue.myPlaylists' => 'My playlists',
			'playbackQueue.authorPlaylists' => 'Author\'s playlists',
			'playbackQueue.openQueue' => 'Up next',
			'playbackQueue.continueInQueue' => 'Keep playing from the current queue',
			'playbackQueue.continueInQueueSubtitle' => 'Plays the next item automatically; disables "repeat when finished"',
			'playbackQueue.repeatDisabledByQueue' => 'Disabled while "keep playing from the current queue" is on',
			'playbackQueue.playNext' => 'Play next',
			'playbackQueue.queueEnded' => 'This is the last item in the queue',
			'playbackQueue.playNextHint' => 'Tap to play the next item, long-press to open Up next',
			'playbackQueue.authorVideos' => 'Author\'s videos',
			'playbackQueue.authorGalleries' => 'Author\'s galleries',
			'playbackQueue.favoriteFolders' => 'Favorite folders',
			'playbackQueue.localFiles' => 'On this device',
			'playbackQueue.currentFolder' => 'This file\'s folder',
			'playbackQueue.playThisFolder' => 'View this folder’s video queue',
			'playbackQueue.browseThisFolder' => 'View this folder’s gallery queue',
			'playbackQueue.downloads' => 'Downloaded',
			'playbackQueue.otherPlaylists' => 'Other user\'s playlists',
			'playbackQueue.nothingHere' => 'Nothing here',
			'vrFormat.playInSpace' => 'Play in the spatial player',
			'vrFormat.handingOff' => 'Handing off to space…',
			'vrFormat.title' => 'Playback mode',
			'vrFormat.spatialSectionTitle' => 'Spatial playback',
			'vrFormat.spatialSectionDesc' => 'On the headset a video is not drawn inside this panel — the spatial player puts it on a screen in the room.',
			'vrFormat.spatialPanelEntry' => 'Spatial control panel',
			'vrFormat.spatialPanelEntryDesc' => 'Screen distance, size and curvature, the background environment, plus speed, repeat and auto-hide all live in the spatial control panel.',
			'vrFormat.spatialGuideEntry' => 'Headset controls guide',
			'vrFormat.spatialGuideEntryDesc' => 'Controller buttons, grabbing the screen, stick seek and page turns',
			'vrFormat.spatialFlatOmitted' => 'Touch gestures, image enhancement and the audio/video parameters only apply to the 2D player; the spatial player runs on a different engine, so they are not listed here.',
			'vrFormat.spatialGallerySectionTitle' => 'Spatial gallery',
			'vrFormat.spatialGalleryPanelDesc' => 'Slideshow interval, single-clip repeat and screen curvature are all adjusted in the spatial control panel.',
			'vrFormat.autoEnterGallery' => 'Open gallery images in the spatial gallery',
			'vrFormat.autoEnterGalleryDesc' => 'On Quest, tapping an image opens the whole gallery on the floating screen with a filmstrip, slideshow and controller paging instead of the viewer inside this panel.',
			'vrFormat.panelSettings' => 'Panel & background',
			'vrFormat.panelSettingsDesc' => 'How far this app panel sits, and how much of your room shows behind it',
			'vrFormat.panelDistance' => 'Panel distance',
			'vrFormat.panelDistanceValue' => ({required Object meters}) => '${meters} m',
			'vrFormat.panelResetPlacement' => 'Reset placement',
			'vrFormat.panelResetBackground' => 'Reset to default',
			'vrFormat.panelBackground' => 'Background transparency',
			'vrFormat.panelBackgroundHint' => '0%: black surroundings · 100%: your real room, ambient-lit',
			'vrFormat.panelUnavailable' => 'The panel is not in place right now — try again in a moment',
			'vrFormat.desc' => 'Choose the geometry this video should be played with. The site does not provide this information, so auto-detection only picks a starting point — your choice wins.',
			'vrFormat.sectionFlat' => 'Flat',
			'vrFormat.sectionStereo' => 'Flat 3D',
			'vrFormat.sectionPanorama' => 'VR panorama',
			'vrFormat.flat' => 'Normal video',
			'vrFormat.flatDesc' => 'Play as-is, no remapping',
			'vrFormat.flatSideBySide' => 'Side-by-side 3D',
			'vrFormat.flatSideBySideDesc' => 'One eye per half, left and right; shows the left eye and restores its aspect ratio',
			'vrFormat.flatTopBottom' => 'Over-under 3D',
			'vrFormat.flatTopBottomDesc' => 'One eye per half, top and bottom; shows the top half and restores its aspect ratio',
			'vrFormat.vr180SideBySide' => 'VR180 side-by-side',
			'vrFormat.vr180SideBySideDesc' => 'Hemispherical panorama with both eyes — the most common VR source',
			'vrFormat.vr180Mono' => 'VR180 mono',
			'vrFormat.vr180MonoDesc' => 'Hemispherical panorama, a single eye per frame',
			'vrFormat.vr360Mono' => 'VR360 mono',
			'vrFormat.vr360MonoDesc' => 'Full surround panorama, a single eye per frame',
			'vrFormat.vr360TopBottom' => 'VR360 over-under',
			'vrFormat.vr360TopBottomDesc' => 'Full surround panorama with both eyes stacked',
			'vrFormat.resetView' => 'Reset view',
			'vrFormat.resetViewDesc' => 'Return the look direction and field of view to the front',
			'vrFormat.resetToAuto' => 'Back to auto-detect',
			'vrFormat.resetToAutoDesc' => 'Forget the manual choice for this video and let detection decide again',
			'vrFormat.manualBadge' => 'Set manually',
			'vrFormat.panoramaHint' => 'Drag the picture to look around, pinch to change the field of view',
			'vrFormat.gyroControl' => 'Motion control',
			'vrFormat.gyroControlDesc' => 'In VR panorama mode, turn your phone to look around; dragging still fine-tunes the view',
			'vrFormat.gyroPromptTitle' => 'Turn on motion control?',
			'vrFormat.gyroPromptBody' => 'Turn on motion sensing for a better VR experience? You can turn this off in Settings.',
			'vrFormat.gyroPromptEnable' => 'Turn on',
			'vrFormat.gyroPromptDecline' => 'Not now',
			'vrFormat.panoramaGestureNotice' => 'While looking around, dragging turns the view — use the progress bar to seek',
			'vrFormat.shaderUnsupported' => 'This device cannot render live panorama; showing a single eye instead',
			'vrFormat.handoffTooltip' => 'Play another way',
			'vrFormat.suggestedBadge' => 'Suggested',
			'vrFormat.suggestedEntryDesc' => ({required Object format}) => 'Looks like ${format} — tap to switch',
			'vrFormat.suggestionTitle' => ({required Object format}) => 'This may be a VR video (${format})',
			'vrFormat.suggestionTitleShort' => 'This may be a VR video',
			'vrFormat.suggestionAction' => 'Play as VR',
			'vrFormat.suggestionDismiss' => 'Dismiss',
			'localMedia.browse.pinnedSection' => 'Quick access',
			'localMedia.browse.sourcesSection' => 'Folders',
			'localMedia.browse.pin' => 'Add to quick access',
			'localMedia.browse.unpin' => 'Remove from quick access',
			'localMedia.browse.pinned' => 'Added to quick access',
			'localMedia.browse.unpinned' => 'Removed from quick access',
			'localMedia.browse.folderCount' => ({required Object count}) => '${count} folders',
			'localMedia.browse.videoCount' => ({required Object count}) => '${count} videos',
			'localMedia.browse.imageCount' => ({required Object count}) => '${count} images',
			'localMedia.browse.emptyFolder' => 'This folder is empty',
			'localMedia.browse.videosSection' => 'Videos',
			'localMedia.browse.imagesSection' => 'Images',
			'localMedia.browse.galleriesSection' => 'Galleries',
			'localMedia.browse.filterAll' => 'All',
			'localMedia.browse.searchInFolder' => 'Search in this folder',
			'localMedia.browse.searchHint' => 'Search by name',
			'localMedia.browse.clearSearch' => 'Clear search',
			'localMedia.browse.searchNoResult' => ({required Object query}) => 'Nothing matches "${query}"',
			'localMedia.browse.viewAllFolders' => ({required Object count}) => 'View all ${count} folders',
			'localMedia.browse.viewAllVideos' => ({required Object count}) => 'View all ${count} videos',
			'localMedia.browse.viewAllImages' => ({required Object count}) => 'View all ${count} images',
			'localMedia.browse.viewAllGalleries' => ({required Object count}) => 'View all ${count} galleries',
			'localMedia.browse.location' => 'Location',
			'localMedia.browse.sourceMissing' => 'This source is gone',
			'localMedia.browse.notScannedYet' => 'This folder has not been scanned yet',
			'localMedia.browse.scanning' => 'Reading this folder…',
			'localMedia.browse.deleteFileTitle' => 'Delete this file?',
			'localMedia.browse.deleteFileBody' => ({required Object name}) => '"${name}" will be permanently removed from this device. This cannot be undone.',
			'localMedia.browse.hideFolder' => 'Hide this folder',
			'localMedia.browse.unhideFolder' => 'Unhide',
			'localMedia.browse.showHiddenFolders' => 'Show hidden folders',
			'localMedia.browse.includeDotFolders' => 'Scan folders starting with .',
			'localMedia.browse.dotFoldersIncluded' => 'Now scanning folders starting with .',
			'localMedia.browse.dotFoldersExcluded' => 'No longer scanning folders starting with .',
			'localMedia.browse.showDotFolders' => 'Show folders starting with .',
			'localMedia.browse.dotFoldersSkipped' => ({required Object count}) => '${count} folders starting with . here are not scanned',
			'localMedia.browse.scanDotFoldersAction' => 'Enable for this source',
			'localMedia.browse.otherAppsPrivateNotice' => 'Since Android 11, no app can read other apps\' files in Android/data or Android/obb, and this app can\'t work around it. Download or export the videos to a public folder such as Download in the original app, then add that folder here. Streaming caches are usually split into chunks and can\'t be played even if read.',
			'localMedia.browse.folderHidden' => 'Hidden — scanning will skip it too',
			'localMedia.browse.folderUnhidden' => 'No longer hidden',
			'localMedia.browse.hiddenFolderBadge' => 'Hidden',
			'localMedia.browse.deleteFolder' => 'Delete folder',
			'localMedia.browse.deleteFolderTitle' => 'Delete this folder?',
			'localMedia.browse.deleteFolderBody' => ({required Object name}) => '"${name}" and everything inside it will be permanently deleted from this device. This cannot be undone.',
			'localMedia.browse.deleteFolderIncludesOthers' => 'Other files inside will be deleted too',
			'localMedia.browse.folderDeleted' => 'Folder deleted',
			'localMedia.browse.deleteFolderFailed' => 'Delete failed — permission denied, or a file inside is in use',
			'localMedia.browse.deleteGalleryTitle' => 'Delete this gallery?',
			'localMedia.browse.deleteGalleryBody' => ({required Object name}) => 'The download record and local image files of "${name}" will be deleted. This cannot be undone.',
			'localMedia.browse.galleryResourceMissing' => 'Local files no longer exist. Record cleaned up.',
			'localMedia.browse.viewDownloadDetail' => 'View download details',
			'localMedia.browse.viewOnlineGallery' => 'View on website',
			'localMedia.browse.pickFolderTitle' => 'Choose a folder',
			'localMedia.browse.useThisFolder' => 'Use this folder',
			'localMedia.browse.noSubfolders' => 'No subfolders here',
			'localMedia.browse.storageRoot' => 'Device storage',
			'localMedia.browse.homeFolder' => 'Home',
			'localMedia.browse.filesystemRoot' => 'Filesystem root',
			'localMedia.browse.folderUnreadable' => 'This folder cannot be read',
			'localMedia.browse.setCover' => 'Set cover',
			'localMedia.browse.setAsFolderCover' => 'Use as folder cover',
			'localMedia.browse.folderCoverSet' => 'Folder cover updated',
			'localMedia.browse.setFolderCoverPick' => 'Set cover…',
			'localMedia.browse.restoreAutoCover' => 'Restore automatic cover',
			'localMedia.browse.autoCoverRestored' => 'Automatic cover restored',
			'localMedia.browse.rescanFolder' => 'Rescan this folder',
			'localMedia.browse.coverPickerTitle' => 'Pick a frame',
			'localMedia.browse.folderCoverPickerTitle' => 'Choose cover',
			'localMedia.browse.coverPickerEmpty' => 'No images available in this folder yet. Video thumbnails may still be generating in the background.',
			'localMedia.browse.coverSaved' => 'Cover updated',
			'localMedia.browse.coverSaveFailed' => 'Could not save the cover',
			'localMedia.browse.coverUnavailable' => 'No video frame could be read from this file',
			'localMedia.browse.deleted' => 'Deleted',
			'localMedia.browse.deleteFailed' => 'Could not delete — the file may be in use or not writable',
			'localMedia.browse.openFolder' => 'Open',
			'localMedia.browse.favorite' => 'Add to favorites',
			'localMedia.browse.unfavorite' => 'Remove from favorites',
			'localMedia.browse.favorited' => 'Added to favorites',
			'localMedia.browse.unfavorited' => 'Removed from favorites',
			'localMedia.browse.sortBy' => 'Sort by',
			'localMedia.browse.sortAscending' => 'Ascending',
			'localMedia.browse.sortDescending' => 'Descending',
			'localMedia.browse.sortFieldName' => 'Name',
			'localMedia.browse.sortFieldModified' => 'Date modified',
			'localMedia.browse.sortFieldDuration' => 'Duration',
			'localMedia.browse.sortFieldSize' => 'Size',
			'localMedia.browse.sortFieldResolution' => 'Resolution',
			'localMedia.browse.sortFieldFileType' => 'File type',
			'localMedia.browse.sortFieldFps' => 'Frame rate',
			'localMedia.browse.sortFieldFavorited' => 'Date favorited',
			'localMedia.browse.emptyAllVideos' => 'No videos found yet. Add a folder under Folders to get started.',
			'localMedia.browse.emptyAllImages' => 'No images found yet. Add a folder under Folders to get started.',
			'localMedia.browse.emptyFavorites' => 'No favorites yet. Add one from a video\'s ⋮ menu.',
			'localMedia.browse.emptyPinned' => 'No pinned folders yet. Long-press a folder under Folders and choose Pin.',
			'localMedia.browse.emptyDownloadedVideos' => 'No finished video downloads yet.',
			'localMedia.browse.emptyDownloadedGalleries' => 'No finished gallery downloads yet.',
			'localMedia.browse.folderInfo' => 'Folder info',
			'localMedia.browse.folderInfoName' => 'Name',
			'localMedia.browse.folderInfoPath' => 'Path',
			'localMedia.browse.folderInfoSource' => 'Source',
			'localMedia.browse.folderInfoContents' => 'Contents',
			'localMedia.browse.folderInfoSize' => 'Size on disk',
			'localMedia.browse.folderInfoScannedAt' => 'Last scanned',
			'localMedia.browse.folderInfoNeverScanned' => 'Not scanned yet',
			'localMedia.browse.folderInfoNoPath' => 'This source has no folder to open',
			'localMedia.browse.copyPath' => 'Copy path',
			'localMedia.browse.pathCopied' => 'Path copied',
			'localMedia.tabFolders' => 'Folders',
			'localMedia.tabFavoriteVideos' => 'Favorites',
			'localMedia.tabAllVideos' => 'All videos',
			'localMedia.tabAllImages' => 'All images',
			'localMedia.tabDownloadedVideos' => 'Downloaded videos',
			'localMedia.tabDownloadedGalleries' => 'Downloaded galleries',
			'localMedia.title' => 'On this device',
			'localMedia.sourceOnline' => 'Iwara online',
			'localMedia.manageSources' => 'Manage sources',
			'localMedia.moveToCategory' => 'Move to category',
			'localMedia.manageCategories' => 'Manage categories',
			'localMedia.suggestedFolders' => 'Folders with videos',
			'localMedia.sortRecentlyAdded' => 'Recently added',
			'localMedia.sortRecentlyPlayed' => 'Recently played',
			'localMedia.sortName' => 'Name',
			'localMedia.sortDuration' => 'Duration',
			'localMedia.sortSize' => 'Size',
			'localMedia.sortFolder' => 'Folder',
			'localMedia.sortRecentlyModified' => 'Recently modified',
			'localMedia.sortCount' => 'Count',
			'localMedia.folderCardItemCount' => ({required Object count}) => '${count} images',
			'localMedia.downloadsSource' => 'Downloaded',
			'localMedia.builtInSourceHint' => 'Downloaded is managed automatically',
			'localMedia.filterByCategory' => 'Filter by category',
			'localMedia.longPressToCategorize' => 'Long-press to move to a category',
			'localMedia.uncategorized' => 'Uncategorized',
			'localMedia.setCategoryFailed' => 'Could not set category',
			'localMedia.categoryUpdated' => 'Category updated',
			'localMedia.addFolder' => 'Add folder',
			'localMedia.addDeviceVideos' => 'Scan device videos',
			'localMedia.mediaStoreSourceName' => 'Device videos',
			'localMedia.scanQueued' => 'Waiting to scan',
			'localMedia.itemInfo' => 'File info',
			'localMedia.revealInFolder' => 'Show in folder',
			'localMedia.rescanAll' => 'Rescan all',
			'localMedia.rescanAllStarted' => ({required Object count}) => 'Rescanning ${count} sources',
			'localMedia.searchLibrary' => 'Search',
			'localMedia.searchIncludeSubfolders' => 'Include subfolders',
			'localMedia.searchThisFolderOnly' => 'This folder only',
			'localMedia.searchResultCount' => ({required Object count}) => 'Found ${count}',
			'localMedia.savedServers' => 'Saved NAS',
			'localMedia.newServer' => 'Connect a new NAS',
			'localMedia.itemInfoLabels.size' => 'Size',
			'localMedia.itemInfoLabels.resolution' => 'Resolution',
			'localMedia.itemInfoLabels.duration' => 'Duration',
			'localMedia.itemInfoLabels.modified' => 'Modified',
			'localMedia.itemInfoLabels.lastPlayed' => 'Last played',
			'localMedia.itemInfoLabels.neverPlayed' => 'Not watched yet',
			'localMedia.itemInfoLabels.completed' => 'Finished',
			'localMedia.addSource' => 'Add source',
			'localMedia.addSourceKinds' => 'Folder · NAS',
			'localMedia.openSettings' => 'Open settings',
			'localMedia.removeSourceLoses' => ({required Object items}) => 'This also clears the following, and re-adding won\'t bring it back: ${items}',
			'localMedia.loseProgress' => ({required Object count}) => '${count} watch progress',
			'localMedia.loseFavorites' => ({required Object count}) => '${count} featured',
			'localMedia.losePinned' => ({required Object count}) => '${count} pinned folders',
			'localMedia.loseHidden' => ({required Object count}) => '${count} hidden folders',
			'localMedia.loseCovers' => ({required Object count}) => '${count} custom covers',
			'localMedia.renameSource' => 'Rename',
			'localMedia.renameSourceTitle' => 'Rename source',
			'localMedia.renameSourceLabel' => 'Name',
			'localMedia.renamed' => 'Renamed',
			'localMedia.nasAggregateHint' => 'NAS content only includes folders you have opened. Videos and images in folders you haven\'t opened won\'t show up here.',
			'localMedia.rescanDone' => ({required Object name}) => '"${name}" updated',
			'localMedia.unknownSourceHint' => 'This source needs a newer version of the app',
			'localMedia.missing.title' => 'Can\'t find this file',
			'localMedia.missing.rescanFolder' => 'Rescan folder',
			'localMedia.missing.relistNas' => 'Refresh this folder',
			'localMedia.missing.removeFromList' => 'Remove from list',
			'localMedia.missing.removed' => 'Removed from the list. The file on disk was not touched',
			'localMedia.missing.found' => 'Found it',
			'localMedia.missing.nasGone' => ({required Object name}) => '"${name}" is no longer on the NAS: it may have been deleted, moved or renamed. Refresh this folder to see what it contains now.',
			'localMedia.webdav.addNas' => 'Connect NAS (WebDAV)',
			'localMedia.webdav.connectTitle' => 'Connect NAS',
			'localMedia.webdav.editTitle' => 'Sign in to NAS again',
			'localMedia.webdav.hint' => 'Turn on the WebDAV service in your NAS settings, then enter its address and account.',
			'localMedia.webdav.address' => 'Address',
			'localMedia.webdav.addressHint' => 'e.g. 192.168.1.10:5005',
			'localMedia.webdav.username' => 'Username',
			'localMedia.webdav.password' => 'Password',
			'localMedia.webdav.displayName' => 'Name (optional)',
			'localMedia.webdav.connect' => 'Connect',
			'localMedia.webdav.invalidAddress' => 'Invalid address',
			'localMedia.webdav.errorAuth' => 'Wrong username or password',
			_ => null,
		} ?? switch (path) {
			'localMedia.webdav.errorUnreachable' => 'Can\'t reach the server. Check the address and port, and that this device is on the same network as the NAS',
			'localMedia.webdav.errorNotWebdav' => 'This address is not a WebDAV service',
			'localMedia.webdav.errorGeneric' => ({required Object code}) => 'Connection failed (${code})',
			'localMedia.webdav.errorCredUnreadable' => 'Couldn\'t read the saved password. Try again later',
			'localMedia.webdav.certTitle' => 'Trust this server?',
			'localMedia.webdav.certBody' => 'The server\'s certificate isn\'t trusted by the system (common with self-signed NAS certificates). Make sure this fingerprint matches the one shown in your NAS settings:',
			'localMedia.webdav.certChangedBody' => 'This server\'s certificate is different from the one you trusted before. If you didn\'t replace your NAS certificate, someone may be impersonating it. Don\'t continue.',
			'localMedia.webdav.trust' => 'Trust',
			'localMedia.webdav.pickRootTitle' => 'Choose a folder to add',
			'localMedia.webdav.serverRoot' => 'Root',
			'localMedia.webdav.alreadyAdded' => 'This NAS folder has already been added',
			'localMedia.webdav.relogin' => 'Sign in again',
			'localMedia.webdav.stateAuthFailed' => 'Sign-in required',
			'localMedia.webdav.stateCertUntrusted' => 'Server certificate changed',
			'localMedia.webdav.stateUnreachable' => 'Can\'t reach NAS',
			'localMedia.webdav.stateCredUnreadable' => 'Couldn\'t read password',
			'localMedia.webdav.connected' => 'Connected',
			'localMedia.webdav.errorForbidden' => 'This account has no WebDAV access. Grant it WebDAV permission in the NAS settings.',
			'localMedia.webdav.errorTls' => 'Secure connection failed. Check that http:// or https:// matches the NAS settings.',
			'localMedia.webdav.errorTryHttps' => 'If the NAS only serves HTTPS, add https:// in front of the address.',
			'localMedia.webdav.previousStep' => 'Back',
			'localMedia.webdav.bannerUnreachable' => 'Can\'t reach the NAS. Showing what was seen last time.',
			'localMedia.webdav.bannerAuthFailed' => 'Login expired. Sign in again to see the latest content.',
			'localMedia.webdav.bannerCertUntrusted' => 'The NAS certificate changed. Confirm it to continue.',
			'localMedia.webdav.bannerCredUnreadable' => 'Couldn\'t read the saved password. Sign in again.',
			'localMedia.mediaStoreUnavailable' => 'The device media index is only available on Android',
			'localMedia.mediaStorePermissionDenied' => 'Video access was not granted',
			'localMedia.mediaStorePermissionNeeded' => 'Permission needed to read device videos',
			'localMedia.mediaStoreGrantAction' => 'Grant access',
			'localMedia.rescan' => 'Rescan',
			'localMedia.scanning' => ({required Object count}) => 'Scanning… ${count} found',
			'localMedia.scanFailed' => ({required Object reason}) => 'Scan failed: ${reason}',
			'localMedia.scanTruncated' => ({required Object count}) => 'That folder is very large — only the first ${count} files were added.',
			'localMedia.sourceOverlaps' => ({required Object name}) => 'Already covered by the folder "${name}"',
			'localMedia.addedAsPinnedFolder' => ({required Object name, required Object source}) => '"${name}" is inside "${source}", so it was added to pinned folders',
			'localMedia.alreadyPinnedFolder' => ({required Object name}) => '"${name}" is already in pinned folders',
			'localMedia.sourceAlreadyAdded' => ({required Object name}) => '"${name}" has already been added',
			'localMedia.sourceContainsExisting' => ({required Object name}) => 'It already contains the added folder "${name}"; adding its parent folder isn\'t supported yet',
			'localMedia.addSourceFailed' => 'Could not add that folder',
			'localMedia.fileMissing' => 'That file is no longer on disk',
			'localMedia.permissionDenied' => 'File access not granted. Allow it before adding a folder.',
			'localMedia.noVideosFound' => 'No videos in this folder',
			'localMedia.emptyTitle' => 'Add a folder or connect a NAS to watch the videos you already have',
			'localMedia.emptyPrivacyNote' => 'Files are read on this device only. Nothing is uploaded.',
			'localMedia.removeSourceTitle' => ({required Object name}) => 'Remove "${name}"?',
			'localMedia.removeSourceBody' => 'The files themselves are not touched. Only this library entry is removed.',
			'localMedia.remove' => 'Remove',
			'localMedia.removeFolder' => 'Remove source',
			'localMedia.removeFolderSelectTitle' => 'Select a source to remove',
			'localMedia.longPressToRemove' => 'Long-press to remove this folder',
			'localMedia.clearProgress' => 'Clear local watch history',
			'localMedia.clearProgressCount' => ({required Object count}) => '${count} entries',
			'localMedia.clearProgressEmpty' => 'No local watch history yet',
			'localMedia.clearProgressTitle' => 'Clear local watch history?',
			'localMedia.clearProgressBody' => 'Only playback positions and watched marks are deleted. Your files and folders stay exactly as they are.',
			'localMedia.clearProgressDone' => ({required Object count}) => 'Cleared ${count} local watch history entries',
			'localMedia.clearAction' => 'Clear',
			'localMedia.iosManualRescanNotice' => 'iOS does not automatically detect new files. You will need to manually rescan after adding or deleting files.',
			'historyPage.removeFromHistory' => 'Remove from history',
			'historyPage.removed' => 'Removed from history',
			'historyPage.watchedTo' => ({required Object time}) => 'Watched to ${time}',
			'historyPage.finished' => 'Watched',
			'historyPage.clearTabTitle' => ({required Object tab}) => 'Clear "${tab}"',
			'historyPage.clearTabConfirm' => ({required Object tab}) => 'All history in "${tab}" will be deleted, along with the watch progress of those videos. This cannot be undone.',
			'historyPage.rangeByLastViewed' => 'Filtered by last viewed time',
			'ai.title' => 'AI',
			'ai.providers' => 'Providers',
			'ai.providersHint' => 'Add one or more AI providers, then pick which one each feature uses.',
			'ai.addProvider' => 'Add provider',
			'ai.noProviders' => 'No providers yet. Add one to enable AI translation, search and signature.',
			'ai.pickPreset' => 'Pick a provider',
			'ai.providerNameLabel' => 'Name',
			'ai.apiKey' => 'API key',
			'ai.baseUrl' => 'Endpoint',
			'ai.model' => 'Model',
			'ai.modelPick' => 'Pick a model',
			'ai.modelEmpty' => 'Could not load the model list — typing a model name works too.',
			'ai.advanced' => 'Advanced',
			'ai.reasoning' => 'Reasoning model',
			'ai.streaming' => 'Stream output',
			'ai.structuredOutput' => 'Structured output',
			'ai.structuredOutputHint' => 'Needed for AI search. Many relay endpoints ignore it — turn it off if search keeps failing.',
			'ai.temperature' => 'Temperature',
			'ai.maxTokens' => 'Max tokens',
			'ai.maxTokensAuto' => 'Auto (model limit)',
			'ai.test' => 'Test',
			'ai.testOk' => 'Connection works',
			'ai.deleteProvider' => 'Delete provider',
			'ai.usedBy' => 'Used by',
			'ai.taskBindings' => 'Feature assignment',
			'ai.taskBindingsHint' => 'Each feature can use a different provider.',
			'ai.taskTranslate' => 'Translation',
			'ai.taskSearch' => 'AI search',
			'ai.taskSignature' => 'Signature',
			'ai.taskAuto' => 'Automatic',
			'ai.usage' => 'Usage',
			'ai.usageCalls' => 'Calls',
			'ai.usageTokens' => 'Tokens',
			'ai.usageFailures' => 'Failures',
			'ai.usageReset' => 'Clear stats',
			'ai.usageEmpty' => 'No calls yet',
			'ai.openSettings' => 'Open AI settings',
			'ai.notConfigured' => 'Not configured',
			'ai.searchTitle' => 'AI search',
			'ai.searchHint' => 'Describe what you are looking for; AI fills in the search terms and filters.',
			'ai.searchPlaceholder' => 'e.g. recent MMD with over 10k views',
			'ai.searchApply' => 'Search with these',
			'ai.searchEmpty' => 'Could not turn that into search terms. Try describing it differently.',
			'ai.searchFilters' => 'Filters',
			'ai.searchSwitchSegment' => ({required Object segment}) => 'Switch to ${segment}',
			'ai.searchGenerating' => 'Thinking…',
			'ai.searchRetrying' => 'Last attempt failed, retrying…',
			'ai.searchRetryReason' => ({required Object reason}) => 'Reason: ${reason}',
			'ai.searchStageWaiting' => 'Sent — waiting for a reply…',
			'ai.searchStageThinkingNext' => 'Thinking about what comes next…',
			'ai.searchStageReasoning' => 'Reasoning…',
			'ai.searchStageTool' => 'Test-searching…',
			'ai.searchStageDrafting' => ({required Object chars}) => 'Writing the answer · ${chars} chars',
			'ai.searchStageParsing' => 'Sorting out the result…',
			'ai.searchThinking' => 'Reasoning',
			'ai.searchKeywordNeedsQuotes' => 'This keyword is not quoted, so Iwara matches it loosely — under this sort the first page will be mostly unrelated. Put it in "quotes", or sort by relevance.',
			'ai.searchToolProbing' => ({required Object query}) => 'Trying ${query}',
			'ai.searchToolFound' => ({required Object count, required Object titles}) => '~${count} results · ${titles}',
			'ai.searchToolFailed' => ({required Object reason}) => 'Couldn\'t run it: ${reason}',
			'ai.searchToolFilterCount' => ({required Object count}) => '${count} filters',
			'ai.searchToolExpanded' => ({required Object tags}) => 'expanded ${tags}',
			'ai.searchToolLookupTags' => ({required Object terms}) => 'Looking up tags ${terms}',
			'ai.searchToolTagMissing' => 'not a tag',
			'ai.searchToolFindUser' => ({required Object name}) => 'Looking up author ${name}',
			'ai.searchToolUsersFound' => ({required Object count, required Object users}) => '${count} users · ${users}',
			'ai.searchPlanTitle' => 'Search plan',
			'ai.searchPlanEstimate' => ({required Object count}) => 'About ${count} results',
			'ai.searchToolCount' => ({required Object count}) => '${count} lookups',
			'ai.searchWillExpandTags' => 'Also searches these tags',
			'ai.searchTraceReasoning' => 'Reasoning',
			'ai.searchFiltersDropped' => ({required Object count}) => 'Removed ${count} filter(s) this section does not have.',
			'ai.revealKey' => 'Show',
			'ai.hideKey' => 'Hide',
			'ai.connection' => 'Connection',
			'ai.providerEnabled' => 'Enabled',
			'ai.providerEnabledHint' => 'Turn off to keep the settings but stop using this provider.',
			'ai.providerModelCount' => ({required Object count}) => '${count} model(s)',
			'ai.noModels' => 'No models',
			'ai.noModelsHint' => 'No models yet. Pull the list from the server, or type a model name.',
			'ai.missingApiKey' => 'API key missing',
			'ai.providerGone' => 'This provider no longer exists.',
			'ai.deleteProviderConfirm' => 'Delete this provider? Its models and feature assignments go with it.',
			'ai.getApiKey' => 'Get an API key',
			'ai.providerDocs' => 'Documentation',
			'ai.models' => 'Models',
			'ai.fetchModels' => 'Pull from server',
			'ai.fetchModelsHint' => 'Pick from what this endpoint actually serves, instead of guessing a name.',
			'ai.addModel' => 'Add a model by name',
			'ai.deleteModel' => 'Remove model',
			'ai.modelUnknown' => 'Not in the catalog — capabilities unknown',
			'ai.serverDefaultModel' => 'Server default model',
			'ai.resetToDefault' => 'Reset to default',
			'ai.contextWindow' => ({required Object tokens}) => 'Context ${tokens}',
			'ai.capFunctionCall' => 'Tools',
			'ai.capReasoning' => 'Reasoning',
			'ai.capStructuredOutput' => 'JSON output',
			'ai.capVision' => 'Vision',
			'ai.capFileInput' => 'Files',
			'ai.triOn' => 'On',
			'ai.triOff' => 'Off',
			'ai.triAutoOn' => 'Auto (on)',
			'ai.triAutoOff' => 'Auto (off)',
			'ai.triAutoUnknown' => 'Auto (unknown)',
			'ai.endpointPreview' => ({required Object url}) => 'Requests go to ${url}',
			'ai.endpointTrailingSlash' => 'The trailing slash produces a doubled // in the path.',
			'ai.endpointMissingVersion' => 'No version segment — most OpenAI-compatible endpoints need /v1.',
			'ai.modelOverrideHint' => 'Everything here is optional. Leave a field alone and it follows the model\'s own capabilities and the built-in catalog.',
			'ai.followCatalog' => ({required Object value}) => 'Following the catalog: ${value}',
			'ai.userOverride' => 'Overridden by you',
			'ai.sendTemperature' => 'Send temperature',
			'ai.sendTemperatureHint' => 'Some endpoints reject a request that carries this parameter.',
			'ai.maxTokensFromCatalog' => ({required Object tokens}) => 'Catalog says ${tokens}',
			'ai.contextWindowLabel' => 'Context length',
			'ai.contextWindowUnknown' => 'Not in the catalog; check the model\'s docs',
			'ai.maxTokensHint' => 'Leave empty to follow the catalog. Enter 0 to omit the parameter entirely and let the server use the model\'s own limit.',
			'ai.catalogVersion' => ({required Object version}) => 'Provider catalog ${version}',
			'ai.catalogMissing' => 'Provider catalog unavailable.',
			'ai.searchModel' => 'Search models',
			'ai.searchProvider' => 'Search providers',
			'ai.customProvider' => 'Custom (OpenAI-compatible endpoint)',
			'ai.customProviderHint' => 'For a relay or self-hosted gateway not in the list.',
			'ai.wizardNext' => 'Next',
			'ai.wizardApiKeyTitle' => 'API key',
			'ai.wizardModelsTitle' => 'Pick models',
			'ai.wizardVerifyTitle' => 'Verify',
			'ai.wizardModelsHint' => 'These come from the endpoint itself. Pick the ones you want to use.',
			'ai.wizardModelsFallbackHint' => 'Could not pull the list; these are common models for this provider.',
			'ai.wizardNoModels' => 'No list available. Skip this step and add a model by name later — an empty model name also works, the server picks its default.',
			'ai.wizardVerifyHint' => 'One real round-trip. A model can be listed and still fail, and only an actual request shows whether this endpoint honours JSON schema.',
			'ai.wizardCheckChat' => 'Send a test message',
			'ai.wizardCheckSchema' => 'Check JSON output support',
			'ai.wizardCheckSchemaWarn' => 'This endpoint ignores JSON schema. AI search still works through the prompt-contract path, just a little slower.',
			'ai.unsavedBadge' => 'Unsaved changes',
			'ai.unsavedTitle' => 'Unsaved changes',
			'ai.unsavedBody' => 'This page has changes you haven\'t saved yet. Leaving now discards them.',
			'ai.saveAndLeave' => 'Save and leave',
			'ai.discardChanges' => 'Discard',
			'ai.savedToast' => 'Saved',
			'followSearch.scopeLoaded' => 'Loaded',
			'followSearch.scopeAll' => 'Whole list',
			'followSearch.hint' => 'Search name or @username',
			'followSearch.loaded' => 'Loaded data',
			'followSearch.all' => 'Full list',
			'followSearch.loadedCount' => ({required Object count, required Object total}) => 'Loaded ${count} / ${total}',
			'followSearch.noLoadedMatches' => 'No matches in loaded data. Try full-list search.',
			'followSearch.noAllMatches' => 'No matches in the full list.',
			'followSearch.noLocalMatches' => 'No matching special follows.',
			'followSearch.probing' => 'Checking the largest supported page size…',
			'followSearch.complete' => ({required Object count, required Object size, required Object rounds}) => 'Full list ready: ${count} users · ${size} per page · ${rounds} requests',
			'followSearch.incomplete' => 'Full list is incomplete. Loaded results remain searchable.',
			'followSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} users · ${size} per page · ${done} / ~${rounds} requests · about ${time} left',
			'followSearch.longWait' => 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.',
			'followSearch.failed' => 'Could not finish loading. You can search loaded results or retry.',
			'followSearch.cancelled' => 'Loading cancelled. Loaded results are kept.',
			'followSearch.seconds' => ({required Object value}) => '${value} sec',
			'followSearch.minutes' => ({required Object value}) => '${value} min',
			'followSearch.continueSearch' => 'Continue loading',
			'pagedSearch.mediaHint' => 'Search title or author',
			'pagedSearch.authorWorksHint' => 'Search this author\'s works',
			'pagedSearch.nameHint' => 'Search by name',
			'pagedSearch.noMatches' => 'No matching results.',
			'pagedSearch.scopeLoaded' => 'Loaded',
			'pagedSearch.scopeAll' => 'Whole list',
			'pagedSearch.all' => 'Full list',
			'pagedSearch.loadedCount' => ({required Object count, required Object total}) => 'Loaded ${count} / ${total}',
			'pagedSearch.noLoadedMatches' => 'No matches in loaded data. Try full-list search.',
			'pagedSearch.noAllMatches' => 'No matches in the full list.',
			'pagedSearch.probing' => 'Checking the largest supported page size…',
			'pagedSearch.complete' => ({required Object count, required Object size, required Object rounds}) => 'Full list ready: ${count} items · ${size} per page · ${rounds} requests',
			'pagedSearch.incomplete' => 'Full list is incomplete. Loaded results remain searchable.',
			'pagedSearch.progress' => ({required Object current, required Object total, required Object size, required Object done, required Object rounds, required Object time}) => '${current} / ${total} items · ${size} per page · ${done} / ~${rounds} requests · about ${time} left',
			'pagedSearch.longWait' => 'A large list can take a long time. The estimate includes extra waiting time and updates with request speed.',
			'pagedSearch.failed' => 'Could not finish loading. You can search loaded results or retry.',
			'pagedSearch.cancelled' => 'Loading cancelled. Loaded results are kept.',
			'pagedSearch.seconds' => ({required Object value}) => '${value} sec',
			'pagedSearch.minutes' => ({required Object value}) => '${value} min',
			'pagedSearch.continueSearch' => 'Continue loading',
			'poll.title' => 'Poll',
			'poll.chooseThenVote' => 'Choose an option, then tap Vote',
			'poll.vote' => 'Vote',
			'poll.voteIrreversible' => 'Votes can\'t be changed once cast',
			'poll.youVoted' => 'You voted',
			'poll.totalVotes' => ({required Object count}) => 'Total votes: ${count}',
			'poll.loginToVote' => 'Log in to vote',
			'poll.notFound' => 'This poll has been deleted',
			'poll.loadFailed' => 'Couldn\'t load this poll',
			'poll.alreadyVoted' => 'You\'ve already voted in this poll',
			'poll.voteFailed' => 'Couldn\'t submit your vote',
			'poll.copyLink' => 'Copy poll link',
			'poll.translateFailed' => 'Couldn\'t translate this poll',
			'frameInterp.title' => 'Frame interpolation',
			'frameInterp.action' => 'Interpolate to 2× frame rate',
			'frameInterp.playInterpolated' => 'Play interpolated version',
			'frameInterp.playOriginal' => 'Play original',
			'frameInterp.deleteInterpolated' => 'Also delete the interpolated version',
			'frameInterp.deleteInterpolatedDesc' => 'Deletes the interpolated video file and its task record',
			'frameInterp.deleteInterpolatedOnly' => 'Delete interpolated version',
			'frameInterp.deleteInterpolatedOnlyTitle' => 'Delete interpolated version?',
			'frameInterp.deleteInterpolatedOnlyBody' => 'Only the interpolated video file and its task record are deleted. The original video is kept, and you can interpolate it again later.',
			'frameInterp.interpolatedDeleted' => 'Interpolated version deleted',
			'frameInterp.deleteInterpolatedFailed' => 'Couldn\'t delete the interpolated version. The file may be in use or access was denied',
			'frameInterp.viewTasks' => 'View interpolation tasks',
			'frameInterp.badge' => '2× FPS',
			'frameInterp.fpsBadge' => ({required Object fps}) => '${fps} FPS',
			'frameInterp.specLine' => ({required Object width, required Object height, required Object from, required Object to}) => '${width}×${height} · ${from} → ${to} fps',
			'frameInterp.runningDetail' => ({required Object percent, required Object speed}) => '${percent}% · ${speed} fps',
			'frameInterp.preparing' => 'Preparing…',
			'frameInterp.outputMissing' => 'The interpolated file no longer exists',
			'frameInterp.empty' => 'No interpolation tasks yet',
			'frameInterp.emptyHint' => 'Pick “Interpolate to 2× frame rate” on a video in Local files or Downloads.',
			'frameInterp.clearFinished' => 'Clear finished records',
			'frameInterp.status.pending' => 'Queued',
			'frameInterp.status.running' => 'Processing',
			'frameInterp.status.completed' => 'Done',
			'frameInterp.status.failed' => 'Failed',
			'frameInterp.status.cancelled' => 'Cancelled',
			'frameInterp.actions.play' => 'Play',
			'frameInterp.actions.cancel' => 'Cancel',
			'frameInterp.actions.retry' => 'Retry',
			'frameInterp.actions.delete' => 'Delete record',
			'frameInterp.actions.revealInFolder' => 'Show in folder',
			'frameInterp.confirm.cancelTitle' => 'Cancel this task?',
			'frameInterp.confirm.cancelContent' => 'Progress so far will be lost. You can retry it later from the beginning.',
			'frameInterp.confirm.deleteTitle' => 'Delete this record?',
			'frameInterp.confirm.deleteContent' => 'The original video is not affected.',
			'frameInterp.confirm.deleteOutput' => 'Also delete the interpolated file',
			'frameInterp.confirm.clearTitle' => 'Clear finished records?',
			'frameInterp.confirm.clearContent' => 'Interpolated files stay on disk; only the records are removed.',
			'frameInterp.confirm.enqueueTitle' => 'Interpolate this video?',
			'frameInterp.confirm.enqueueAction' => 'Start',
			'frameInterp.confirm.fpsUnit' => 'fps',
			'frameInterp.confirm.saveNote' => 'Saved as a new file; the original stays untouched',
			'frameInterp.confirm.resetTitle' => 'Progress can\'t be resumed. It starts over if you:',
			'frameInterp.confirm.resetBackground' => 'Switch to another app or lock the screen',
			'frameInterp.confirm.resetClosed' => 'Close the app, or the system closes it',
			'frameInterp.toast.queued' => 'Added to the interpolation queue',
			'frameInterp.toast.completed' => ({required Object title}) => 'Interpolation finished: ${title}',
			'frameInterp.toast.failed' => ({required Object title}) => 'Interpolation failed: ${title}',
			'frameInterp.reject.sourceMissing' => 'The video file no longer exists',
			'frameInterp.reject.alreadyInterpolated' => 'This video is already an interpolated one',
			'frameInterp.reject.alreadyQueued' => 'This video is already in the queue',
			'frameInterp.reject.alreadyDone' => 'This video already has an interpolated version',
			'frameInterp.reject.hdr' => 'HDR videos are not supported yet',
			'frameInterp.reject.resolutionTooLarge' => 'The resolution is too high to interpolate',
			'frameInterp.reject.unreadable' => 'Couldn\'t read this video',
			'frameInterp.reject.noGpu' => 'No usable graphics card found (Vulkan support is required)',
			'frameInterp.error.unknown' => 'Something went wrong',
			'frameInterp.error.openInput' => 'Couldn\'t open the video',
			'frameInterp.error.noVideo' => 'The file has no video track',
			'frameInterp.error.decoder' => 'Couldn\'t decode the video',
			'frameInterp.error.hdrUnsupported' => 'HDR videos are not supported yet',
			'frameInterp.error.noGpu' => 'No usable graphics card found',
			'frameInterp.error.model' => 'The interpolation model failed to load. Try reinstalling the component',
			'frameInterp.error.encoder' => 'No usable video encoder',
			'frameInterp.error.openOutput' => 'Couldn\'t create the output file',
			'frameInterp.error.write' => 'Writing failed. The disk may be full',
			'frameInterp.error.interpolate' => 'Processing failed. The graphics card may be out of memory',
			'frameInterp.error.componentUnavailable' => 'The interpolation component is not available',
			'frameInterp.error.interrupted' => 'Interrupted because the app was closed',
			'frameInterp.error.finalizeFailed' => 'Couldn\'t save the finished file',
			'frameInterp.error.sourceMissing' => 'The video file no longer exists',
			'frameInterp.error.backgrounded' => 'Stopped because the app went to the background; restarts when you come back',
			'frameInterp.error.remoteUnreachable' => 'Can\'t reach the computer doing the interpolation',
			'frameInterp.error.remoteUnauthorized' => 'The computer revoked the pairing. Pair again.',
			'frameInterp.error.remoteRejected' => 'The computer couldn\'t process this video',
			'frameInterp.error.remoteCancelled' => 'Cancelled on the computer',
			'frameInterp.notification.title' => 'Interpolating frames',
			'frameInterp.notification.titleWithQueue' => ({required Object count}) => 'Interpolating frames · ${count} queued',
			'frameInterp.notification.waiting' => 'Waiting to start',
			'frameInterp.component.unsupported' => 'Frame interpolation is not available on this device',
			'frameInterp.remote.entry' => 'Interpolate on a computer',
			'frameInterp.remote.title' => 'LAN frame interpolation',
			'frameInterp.remote.preferRemote' => 'Use the computer',
			'frameInterp.remote.unpair' => 'Unpair',
			'frameInterp.remote.unpairConfirm' => ({required Object name}) => 'Unpair from "${name}"? Interpolation will run on this device.',
			'frameInterp.remote.myComputer' => 'My computer',
			'frameInterp.remote.address' => 'Address',
			'frameInterp.remote.nearby' => 'Computers nearby',
			'frameInterp.remote.manualAdd' => 'Enter address',
			'frameInterp.remote.addressHint' => 'e.g. 192.168.1.5:47821',
			'frameInterp.remote.addressInvalid' => 'Invalid address',
			'frameInterp.remote.probeFailed' => 'No interpolation service found at this address',
			'frameInterp.remote.pairTooMany' => 'Too many attempts. Wait a moment and use the new code shown on the computer.',
			'frameInterp.remote.pairUnreachable' => 'Can\'t reach this computer',
			'frameInterp.remote.pairError' => 'Pairing failed',
			'frameInterp.remote.hostTitle' => 'LAN frame interpolation service',
			'frameInterp.remote.hostStartFailed' => ({required Object error}) => 'The service couldn\'t start: ${error}',
			'frameInterp.remote.pairingCode' => 'Pairing code',
			'frameInterp.remote.firewallHint' => 'If phones can\'t find this computer, check that the system firewall allows this app, or enter one of the addresses above on the phone.',
			'frameInterp.remote.pairedDevices' => 'Paired phones',
			'frameInterp.remote.revoke' => 'Revoke',
			'frameInterp.remote.revokeConfirm' => ({required Object name}) => '"${name}" will no longer be able to send interpolation tasks to this computer until it pairs again.',
			'frameInterp.remote.thisDevice' => 'This device',
			'frameInterp.remote.online' => 'Online',
			'frameInterp.remote.offline' => 'Unreachable',
			'frameInterp.remote.troubleshoot' => 'Can\'t find your computer?',
			'frameInterp.remote.checkSameWifi' => 'Phone and computer on the same Wi-Fi',
			'frameInterp.remote.checkVpn' => 'VPN or proxy off on the phone',
			'frameInterp.remote.checkFirewall' => 'Computer firewall allows this app',
			'frameInterp.remote.checkRouter' => 'Router: no AP isolation, not a guest network',
			'frameInterp.remote.pairedAt' => ({required Object time}) => 'Paired ${time}',
			'frameInterp.remote.copyAddress' => 'Copy address',
			'frameInterp.remote.firstUseHostTitle' => 'Let phones use this computer for interpolation?',
			'frameInterp.remote.firstUseHostBody' => 'With LAN frame interpolation service on, phones on the same Wi-Fi can hand interpolation to this computer, which is much faster than doing it on the phone. You can turn it off anytime in Settings › LAN frame interpolation.',
			'frameInterp.remote.firstUseHostAction' => 'Turn on',
			'frameInterp.remote.firstUseNotNow' => 'Not now',
			'frameInterp.remote.firstUseClientTitle' => 'Use a computer for interpolation?',
			'frameInterp.remote.firstUseClientBody' => 'Interpolating on a phone is slow, and one video can take a long time. If a computer on the same Wi-Fi has this app, it can do the work instead.',
			'frameInterp.remote.firstUseClientLocal' => 'Use this phone',
			'frameInterp.remote.firstUseClientConnect' => 'Connect a computer',
			'frameInterp.remote.checkDesktopService' => 'On the computer, open this app, go to Settings › LAN frame interpolation and turn on LAN frame interpolation service',
			'frameInterp.remote.hostHelpTitle' => 'What is this page?',
			'frameInterp.remote.hostHelpWhat' => 'Lets phones on the same Wi-Fi send frame interpolation to this computer. It runs much faster here, and the phone stays cool.',
			'frameInterp.remote.hostHelpStep1' => 'Turn on "LAN frame interpolation service" here',
			'frameInterp.remote.hostHelpStep2' => 'On the phone, go to Settings › LAN frame interpolation, tap this computer, and enter the pairing code shown here',
			'frameInterp.remote.hostHelpStep3' => 'From then on, interpolation started on the phone runs on this computer, and the phone fetches the result when it\'s done',
			'frameInterp.remote.hostHelpKeepOpen' => 'Keep this app running while it works. The phone and computer must be on the same Wi-Fi.',
			'frameInterp.remote.fromDevice' => ({required Object name}) => 'From ${name}',
			'frameInterp.remote.uploading' => ({required Object percent}) => 'Sending to computer · ${percent}%',
			'frameInterp.remote.queued' => ({required Object count}) => 'Queued on computer · ${count} ahead',
			'frameInterp.remote.remotePreparing' => 'Computer is getting ready…',
			'frameInterp.remote.processing' => ({required Object percent, required Object speed}) => 'Processing on computer · ${percent}% · ${speed} fps',
			'frameInterp.remote.downloading' => ({required Object percent}) => 'Fetching result · ${percent}%',
			'tagsPromo.line' => 'Too few tags? Tag management a hassle? Suggest our web plugin to the creator',
			'tagsPromo.title' => 'Easier tagging for creators',
			'tagsPromo.tagline' => 'Iwara website enhancements for creators · desktop browser',
			'tagsPromo.intro' => 'Recommend it to the creator — picking and tidying tags gets much easier.',
			'tagsPromo.fTags' => 'Multilingual tag picker',
			'tagsPromo.fPublish' => 'Step-by-step publishing',
			'tagsPromo.fDrafts' => 'Drafts & templates',
			'tagsPromo.fWall' => 'Works management wall',
			'tagsPromo.open' => 'View the plugin',
			'userRole.user' => 'User',
			'userRole.current' => 'Current',
			'userRole.limitedCan' => 'Can comment, post and reply in the forum, and upload works',
			'userRole.limitedReview' => 'What you post waits for moderator review: minutes to days',
			'userRole.limitedPromote' => 'Promotion comes from comments and forum replies: once enough are approved you become a User automatically. Uploading videos or images isn\'t how you get there',
			'userRole.limitedBanned' => 'Previously banned accounts land here and aren\'t promoted automatically',
			'userRole.restrictedBasic' => 'Only the most basic site features',
			'userRole.restrictedNoInteract' => 'No interaction with other users at all',
			'userRole.restrictedWho' => 'For banned accounts or special cases',
			'userRole.admin' => 'Admin',
			'userRole.adminDesc' => 'Can use every feature of the site.',
			'userRole.officer' => 'Officer',
			'userRole.officerDesc' => 'Manages site pages, rules and other admin functions, with the strongest moderation powers.',
			'userRole.moderator' => 'Moderator',
			'userRole.moderatorDesc' => 'Handles basic moderation: banning users and editing or removing what they post.',
			'userRole.janitor' => 'Community Assistant',
			'userRole.janitorDesc' => 'Can see pages others can\'t (such as private videos and the admin panel) and give warnings. Also gets everything a Premium account has.',
			'userRole.limited' => 'Limited',
			'userRole.restricted' => 'Restricted',
			'donate.button' => 'Tip',
			'donate.title' => ({required Object name}) => 'Support ${name}',
			'donate.lead' => 'Tips on Iwara are paid in Wura, the site\'s own currency, and are sent on the website.',
			'donate.step1Title' => 'Get Wura',
			'donate.step1' => 'Buy a Wura voucher from the Iwara shop. The code is sent to your email.',
			'donate.step2Title' => 'Redeem it',
			'donate.step2' => 'Redeem the code on the website and the balance shows up in your wallet.',
			'donate.step3Title' => 'Tip on their profile',
			'donate.step3' => ({required Object name}) => 'Open ${name}\'s profile, tap Donate, and enter an amount and a message.',
			'donate.whatIsWura' => 'What is Wura?',
			'donate.loadFailed' => 'Couldn\'t load the explanation. You can read it on the website.',
			'donate.openWeb' => 'Tip on the website',
			'donate.whyOnlySome' => ({required Object program}) => 'Why do only some creators have this button? Tips can only go to creators who joined Iwara\'s ${program}, so the button only appears on their videos, galleries and profiles.',
			'donate.programName' => 'Creator Program',
			'tagPicker.title' => 'Tags',
			'tagPicker.searchHint' => 'Search tags',
			'tagPicker.clearSearch' => 'Clear search',
			'tagPicker.translatedShort' => 'Tr',
			'tagPicker.originalShort' => 'ID',
			'tagPicker.showTranslated' => 'Show translated names',
			'tagPicker.showOriginal' => 'Show original names',
			'tagPicker.browseAll' => 'Browse all tags',
			'tagPicker.browseByGroup' => 'Browse by group',
			'tagPicker.back' => 'Back',
			'tagPicker.close' => 'Close',
			'tagPicker.recommended' => 'For you',
			'tagPicker.allGroups' => 'All groups',
			'tagPicker.searchTitle' => 'Search',
			'tagPicker.noMatch' => 'No matching tags',
			'tagPicker.unknownTag' => 'Not in dictionary',
			'tagPicker.exclude' => 'Exclude',
			'tagPicker.toInclude' => 'Switch to include',
			'tagPicker.toExclude' => 'Switch to exclude',
			'tagPicker.select' => 'Select',
			'tagPicker.deselect' => 'Deselect',
			'tagPicker.removeTag' => ({required Object name}) => 'Remove ${name}',
			'tagPicker.modeAll' => 'All',
			'tagPicker.modeAny' => 'Any',
			'tagPicker.modeLabel' => 'How multiple tags match',
			'tagPicker.clear' => 'Clear',
			'tagPicker.cancel' => 'Cancel',
			'tagPicker.apply' => 'Apply',
			'tagPicker.done' => 'Done',
			'tagPicker.selectedCount' => ({required Object n}) => '${n} selected',
			'tagPicker.limitUsed' => ({required Object used, required Object limit}) => '${used} of ${limit} used',
			'tagPicker.limitReached' => ({required Object limit}) => 'Up to ${limit}',
			'tagPicker.alreadyListed' => 'Already on the list',
			'tagPicker.sameAs' => ({required Object name}) => 'same as ${name}',
			'tagPicker.otherBlock' => 'Other',
			'tagPicker.drillInto' => ({required Object n, required Object name}) => '${n} tags under ${name}',
			'tagPicker.toc' => 'On this page',
			'tagPicker.needCategory' => 'Pick a category',
			'tagPicker.home.pool' => 'Favorites',
			'tagPicker.home.recent' => 'Recent',
			'tagPicker.home.used' => 'Used before',
			'tagPicker.home.sens' => 'Sensitive',
			'tagPicker.home.folderTop' => 'Tags in this folder',
			'tagPicker.home.hot' => 'Popular',
			'tagPicker.home.mine' => 'My favorites',
			'tagPicker.work.characters' => 'Characters',
			'tagPicker.work.sequels' => 'Parts · Sequels',
			'tagPicker.work.others' => 'Other',
			'tagPicker.display.actions' => 'Tag actions',
			'tagPicker.display.watch' => 'Watch',
			'tagPicker.display.favorite' => 'Favorite',
			'tagPicker.display.block' => 'Block',
			'tagPicker.display.copy' => 'Copy',
			'tagPicker.display.watchTag' => ({required Object name}) => 'Watch videos tagged ${name}',
			'tagPicker.display.addFavorite' => 'Add to favorites',
			'tagPicker.display.removeFavorite' => 'Remove from favorites',
			'tagPicker.display.blockTag' => 'Block this tag',
			'tagPicker.display.copyId' => 'Copy original name',
			'tagPicker.display.copied' => ({required Object id}) => 'Copied ${id}',
			'tagPicker.manage.blockTitle' => 'Block tags',
			'tagPicker.manage.add' => 'Add',
			'tagPicker.manage.replaceTitle' => 'Replace tag',
			'tagPicker.manage.replace' => 'Replace',
			'tagPicker.manage.details' => 'Details',
			'tagPicker.manage.unblockTag' => 'Unblock this tag',
			'tagPicker.groups.work' => 'Works',
			'tagPicker.groups.character' => 'Characters',
			'tagPicker.groups.music' => 'Music',
			'tagPicker.groups.genre' => 'Genres',
			'tagPicker.groups.appearance' => 'Appearance',
			'tagPicker.groups.outfit' => 'Outfits',
			'tagPicker.groups.adult' => 'Adult',
			'tagPicker.groups.creator' => 'Creators',
			'tagPicker.groups.format' => 'Format',
			'tagPicker.groups.category' => 'Categories',
			'tagPicker.groups.other' => 'Other',
			'tagPicker.subs.work_game' => 'Games',
			'tagPicker.subs.work_anime_manga' => 'Anime · Manga',
			'tagPicker.subs.work_vtuber' => 'VTubers',
			'tagPicker.subs.work_vocal_synth' => 'Virtual singers',
			'tagPicker.subs.work_film_tv' => 'Film · TV',
			'tagPicker.subs.work_other' => 'Other',
			_ => null,
		} ?? switch (path) {
			'tagPicker.subs.character_game' => 'Games',
			'tagPicker.subs.character_anime_manga' => 'Anime · Manga',
			'tagPicker.subs.character_vtuber' => 'VTubers',
			'tagPicker.subs.character_vocal_synth' => 'Virtual singers',
			'tagPicker.subs.character_film_tv' => 'Film · TV',
			'tagPicker.subs.character_original' => 'Original',
			'tagPicker.subs.character_other' => 'Other',
			'tagPicker.subs.music_song' => 'Songs',
			'tagPicker.subs.music_artist' => 'Artists · Groups',
			'tagPicker.subs.appearance_hair_eyes' => 'Hair · Eyes',
			'tagPicker.subs.appearance_body' => 'Body',
			'tagPicker.subs.appearance_species' => 'Species · Kemonomimi',
			'tagPicker.subs.appearance_other' => 'Other',
			'tagPicker.subs.outfit_swimwear' => 'Swimwear',
			'tagPicker.subs.outfit_underwear' => 'Underwear',
			'tagPicker.subs.outfit_uniform' => 'Uniforms',
			'tagPicker.subs.outfit_traditional' => 'Traditional',
			'tagPicker.subs.outfit_costume' => 'Costumes',
			'tagPicker.subs.outfit_accessory' => 'Accessories',
			'tagPicker.subs.outfit_exposure' => 'State of dress',
			'tagPicker.subs.outfit_other' => 'Other',
			'tagPicker.subs.act_sex' => 'Sex',
			'tagPicker.subs.act_oral' => 'Oral',
			'tagPicker.subs.act_anal' => 'Anal',
			'tagPicker.subs.act_masturbation' => 'Masturbation',
			'tagPicker.subs.act_toy' => 'Toys',
			'tagPicker.subs.act_group' => 'Group',
			'tagPicker.subs.act_position' => 'Positions',
			'tagPicker.subs.act_other' => 'Other acts',
			'tagPicker.subs.fetish_relationship' => 'Relationships',
			'tagPicker.subs.fetish_domination' => 'Domination',
			'tagPicker.subs.fetish_body' => 'Body',
			'tagPicker.subs.fetish_fluid' => 'Fluids',
			'tagPicker.subs.fetish_monster' => 'Monsters',
			'tagPicker.subs.fetish_other' => 'Other fetishes',
			'tagPicker.subs.genre_dance' => 'Dance',
			'tagPicker.subs.genre_story' => 'Story',
			'tagPicker.subs.genre_music_video' => 'MV · Covers',
			'tagPicker.subs.genre_animation' => 'Art style · Animation',
			'tagPicker.subs.genre_parody' => 'Parody',
			'tagPicker.subs.genre_setting' => 'Settings · Holidays',
			'tagPicker.subs.genre_other' => 'Other',
			'tagPicker.subs.format_quality' => 'Quality',
			'tagPicker.subs.format_orientation' => 'Aspect',
			'tagPicker.subs.format_camera' => 'Camera · View',
			'tagPicker.subs.format_vr' => 'VR',
			'tagPicker.subs.format_tool' => 'Tools',
			'tagPicker.subs.format_other' => 'Other',
			_ => null,
		};
	}
}
