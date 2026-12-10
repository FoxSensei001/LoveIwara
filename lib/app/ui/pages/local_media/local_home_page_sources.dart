part of 'local_home_page.dart';

/// 来源的增、删、扫：添加文件夹 / 设备视频 / NAS，重扫，移除，以及来源卡上的菜单。
///
/// 从 `local_home_page.dart` 原样搬出，只为把那个文件拆小；要改状态走
/// `_LocalHomePageState._update`（扩展里不能直接调受保护的 `setState`）。
extension _LocalHomeSourceActions on _LocalHomePageState {
  Future<void> _syncDownloads() async {
    if (!Get.isRegistered<DownloadsLibrarySyncService>()) return;
    await DownloadsLibrarySyncService.to.sync();
    if (mounted) {
      _reloadSources();
      _reloadPinnedFolders();
    }
  }

  /// 添加目录。候选目录传入时直接添加，不再把用户扔进系统选择器。
  Future<void> _addSource([String? candidatePath]) async {
    if (_addingSource) return;
    _update(() => _addingSource = true);
    try {
      if (GetPlatform.isIOS) {
        final pickedResult = await IosFolderPickerService.to.pickFolder();
        if (pickedResult == null) return;
        final picked = pickedResult.path;
        if (_handleOverlappingPick(picked)) return;

        final source = LocalMediaSource(
          id: const Uuid().v4(),
          kind: LocalMediaSourceKind.bookmark,
          displayName: pickedResult.displayName.isNotEmpty
              ? pickedResult.displayName
              : (p.basename(picked).isEmpty ? picked : p.basename(picked)),
          path: picked,
          uri: pickedResult.bookmark,
          mediaKinds: LocalMediaKinds.both,
          sortOrder: _sources.where((source) => !source.isBuiltIn).length,
          createdAt: DateTime.now().millisecondsSinceEpoch,
        );
        _repository.upsertSource(source);
        _reloadSources();
        _reloadPinnedFolders();
        unawaited(_scan(source));
        return;
      }

      final permission = Get.find<PermissionService>();
      if (!await permission.hasStoragePermission()) {
        final granted = await _requestStoragePermissionResilient(permission);
        if (!granted) {
          if (mounted) _update(() => _permissionDenied = true);
          return;
        }
      }
      if (mounted) _update(() => _permissionDenied = false);

      final picked = candidatePath ?? (mounted ? await _pickDirectory() : null);
      if (picked == null || picked.isEmpty) return;
      if (_handleOverlappingPick(picked)) return;

      final source = LocalMediaSource(
        id: const Uuid().v4(),
        kind: LocalMediaSourceKind.directory,
        displayName: p.basename(picked).isEmpty ? picked : p.basename(picked),
        path: picked,
        mediaKinds: LocalMediaKinds.both,
        sortOrder: _sources.where((source) => !source.isBuiltIn).length,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      _repository.upsertSource(source);
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e(
        '添加本地源失败',
        tag: _LocalHomePageState._tag,
        error: e,
        stackTrace: s,
      );
      showAppToast(
        slang.t.localMedia.addSourceFailed,
        type: AppToastType.error,
      );
    } finally {
      if (mounted) _update(() => _addingSource = false);
    }
  }

  /// 挑一个文件夹：桌面交给系统原生选择器，Android / Quest 用应用内那个。
  ///
  /// # 为什么 Android 不走 SAF
  /// Quest 头显上系统 documentsui 选择器在手柄射线点击下无响应，用户无法选中任何
  /// 文件夹；且应用已持有 MANAGE_EXTERNAL_STORAGE（所有文件访问权限），本来就能
  /// 直接走文件系统，故用应用内的文件夹选择器，不依赖有缺陷的系统 UI。
  ///
  /// # ⛔ 为什么桌面必须走原生
  /// 应用内那张弹窗的卷列表是按 Android 写的，macOS 上点开只有一条「设备存储」
  /// （`/storage/emulated/0`），点进去就是一句「这个文件夹读不动」。桌面用户要的
  /// 是系统选择器里的收藏夹、最近位置、盘符，那些我们复刻不出来也不该复刻。
  ///
  /// iOS 不到这里：它在 [_addSource] 开头就走安全书签那条路（沙盒外的目录必须靠
  /// bookmark 才能持久访问）。
  Future<String?> _pickDirectory() async {
    if (GetPlatform.isDesktop) {
      try {
        final picked = await getDirectoryPath();
        if (picked != null && picked.isNotEmpty) return picked;
        // 用户取消：不要再补一张应用内弹窗，那是第二次问同一件事。
        return null;
      } catch (e, s) {
        // 原生选择器起不来（缺 portal 的 Linux 发行版之类）时退回应用内那张。
        LogUtils.w('系统目录选择器不可用，回退到应用内选择器: $e\n$s', _LocalHomePageState._tag);
      }
    }
    if (!mounted) return null;
    return showLocalDirectoryPickerDialog(context: context);
  }

  /// 挑中的目录和已添加的文件夹有重叠时就地处理掉，返回 true 表示「不用再建新源了」。
  ///
  /// - 挑的是某个源**里面**的子文件夹：加进常用目录（快捷入口），数据仍归那个源。
  ///   以前这里一律报「已被覆盖」拦下，而用户要的恰恰就是这个入口（2026-09-13）。
  /// - 挑的就是某个源本身：提示已经加过。
  /// - 挑的是某个源的**上层**：仍然拦。并成一个源要把老源的条目、观看进度整体
  ///   迁过去，那是另一件事；这里至少把提示说对（旧文案「已被覆盖」恰好说反了）。
  bool _handleOverlappingPick(String picked) {
    final t = slang.t.localMedia;
    final located = _repository.locateInSources(picked);
    if (located != null) {
      final source = located.source;
      final relPath = located.relPath;
      if (relPath.isEmpty) {
        showAppToast(t.sourceAlreadyAdded(name: source.displayName));
        return true;
      }
      final name = relPath.split('/').last;
      if (_repository.isPinned(sourceId: source.id, relPath: relPath)) {
        showAppToast(t.alreadyPinnedFolder(name: name));
        return true;
      }
      _repository.ensureFolderChain(source: source, relPath: relPath);
      _repository.pinFolder(
        LocalPinnedFolder(
          id: LocalPinnedFolder.buildId(source.id, relPath),
          sourceId: source.id,
          relPath: relPath,
          displayName: name,
          createdAt: DateTime.now().millisecondsSinceEpoch,
          sortOrder: _repository.getPinnedFolders().length,
        ),
      );
      _reloadPinnedFolders();
      showAppToast(
        t.addedAsPinnedFolder(name: name, source: source.displayName),
      );
      // 只探这一层，好让卡片尽快有计数和封面；点进去还会再扫一次。
      if (Get.isRegistered<LocalMediaScanService>()) {
        unawaited(
          LocalMediaScanService.to.scanFolder(source: source, relPath: relPath),
        );
      }
      return true;
    }

    final overlapping = _repository.findOverlappingSource(picked);
    if (overlapping != null) {
      showAppToast(
        t.sourceContainsExisting(name: overlapping.displayName),
        type: AppToastType.error,
      );
      return true;
    }
    return false;
  }

  /// 用户自己加的、能扫的来源（内建「已下载」走下载同步，另算）。
  List<LocalMediaSource> get _rescannableSources =>
      _sources.where((source) => !source.isBuiltIn && !source.isInert).toList();

  /// 「全部重新扫描」：逐源排队（扫描服务同一时刻只跑一个，其余排队，卡片上
  /// 写「排队等待扫描」）。以前只能在每张来源卡的 ⋮ 里逐个点——iOS 上还常驻着
  /// 一句「要手动重新扫描」，却没给一个一次扫完的按钮。
  void _rescanAll() {
    final sources = _rescannableSources;
    if (sources.isEmpty) return;
    unawaited(_syncDownloads());
    for (final source in sources) {
      unawaited(_scan(source));
    }
    showAppToast(slang.t.localMedia.rescanAllStarted(count: sources.length));
  }

  Future<void> _scan(LocalMediaSource source) async {
    if (!mounted || !Get.isRegistered<LocalMediaScanService>()) return;
    // 别的源正在扫：这一个会排队（卡片写「排队等待扫描」），轮到它时进度广播
    // 会把转圈挪过来——这里先点亮的话，排队的卡会假装自己在扫。
    if (!LocalMediaScanService.to.isScanning) {
      _update(() => _scanningSourceId = source.id);
    }
    try {
      await LocalMediaScanService.to.scanSource(source);
    } catch (e, s) {
      LogUtils.e(
        '扫描本地源失败',
        tag: _LocalHomePageState._tag,
        error: e,
        stackTrace: s,
      );
    } finally {
      // ⛔ 不能只靠进度广播的 `finished` 复位（见 [_onScanProgress]）：
      // `scanSource` 抛异常、或它在还没发出第一条进度前就早退，广播根本不会来，
      // 源卡片会永远转圈，而 `canRescan` 又恒 false——那张卡就此点不动了。
      if (mounted && _scanningSourceId == source.id) {
        _update(() => _scanningSourceId = null);
      }
    }
  }

  Future<void> _addMediaStoreSource() async {
    if (_addingSource) return;
    final t = slang.t.localMedia;
    // 入口在 XR 上已经藏掉了（[_canScanDeviceVideos]），这里是兜底：万一哪天有别的
    // 调用点，也绝不能把用户送进那张会让整块面板变品红的系统权限页。
    if (!_canScanDeviceVideos) {
      showAppToast(t.mediaStoreUnavailable, type: AppToastType.info);
      return;
    }

    _update(() => _addingSource = true);
    try {
      // 头显上走「所有文件访问」，手机上走媒体权限，见 `requestMediaStoreAccess`。
      if (!await Get.find<PermissionService>().requestMediaStoreAccess()) {
        showAppToast(t.mediaStorePermissionDenied, type: AppToastType.error);
        return;
      }

      final existing = _repository.getSource(kAndroidMediaStoreSourceId);
      final source =
          existing ??
          LocalMediaSource(
            id: kAndroidMediaStoreSourceId,
            kind: LocalMediaSourceKind.mediastore,
            displayName: t.mediaStoreSourceName,
            uri: 'content://media/external/video/media',
            sortOrder: _sources.where((source) => !source.isBuiltIn).length,
            createdAt: DateTime.now().millisecondsSinceEpoch,
          );
      _repository.upsertSource(source);
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e(
        '添加 MediaStore 源失败',
        tag: _LocalHomePageState._tag,
        error: e,
        stackTrace: s,
      );
      showAppToast(t.addSourceFailed, type: AppToastType.error);
    } finally {
      if (mounted) _update(() => _addingSource = false);
    }
  }

  Future<void> _rescan(LocalMediaSource source) async {
    if (source.kind == LocalMediaSourceKind.downloads) {
      await _syncDownloads();
      return;
    }
    await _scan(source);
  }

  /// 移除一个来源。确认与删除都在 [confirmAndRemoveLocalSource] 里——目录详情页
  /// 顶栏那条走的是同一份，这边只负责删完之后重查列表。
  Future<void> _remove(LocalMediaSource source) async {
    final removed = await confirmAndRemoveLocalSource(
      context: context,
      source: source,
    );
    if (!removed || !mounted) return;
    _reloadSources();
    _reloadPinnedFolders();
  }

  Future<void> _clearProgress() async {
    final t = slang.t.localMedia;
    final count = _repository.progressCount();
    if (count == 0) {
      showAppToast(t.clearProgressEmpty, type: AppToastType.info);
      return;
    }
    final confirmed = await showGlassAlertDialog<bool>(
      title: t.clearProgressTitle,
      content: Text(t.clearProgressBody),
      actions: <GlassDialogAction>[
        GlassDialogAction(
          label: slang.t.common.cancel,
          emphasized: false,
          onPressed: () =>
              Navigator.of(context, rootNavigator: true).pop(false),
        ),
        GlassDialogAction(
          label: t.clearAction,
          destructive: true,
          onPressed: () => Navigator.of(context, rootNavigator: true).pop(true),
        ),
      ],
    );
    if (confirmed != true || !mounted) return;
    final removed = _repository.clearAllProgress();
    if (Get.isRegistered<PlaybackQueueService>()) {
      PlaybackQueueService.to.invalidateLocalLibraryProgress();
    }
    showAppToast(t.clearProgressDone(count: removed));
  }

  /// 来源卡的「更多操作」。
  ///
  /// ⛔ 走 [LocalFolderActions]（和子目录卡、详情页同一份），**不要**在这里另写一
  /// 张菜单：上一版就是这么写的，结果它只有「重新扫描 / 移除」两条——想把一个来源
  /// 设为常用，用户必须先点进详情页去按那颗 ☆（2026-09-11 用户报的）。
  ///
  /// 来源根的相对路径是空串，这也正是 [LocalFolderActions] 用来分辨"整源重扫 vs
  /// 只重列这一层"的判据。
  Future<void> _openSourceMenu(
    BuildContext anchorContext,
    LocalMediaSource source,
  ) async {
    final root = _repository.getFolder(sourceId: source.id, relPath: '');
    await showLocalFolderMenu(
      anchorContext: anchorContext,
      actions: LocalFolderActions(
        sourceId: source.id,
        relPath: '',
        folderPath: root?.folderPath ?? source.path,
        pinned: _pinnedKeys.contains(
          _LocalHomePageState._pinKey(source.id, ''),
        ),
        coverPinned: root?.coverPinned ?? false,
        displayName: source.displayName,
        // 别的源在扫时照样能点：整源扫描会排队（见 `LocalMediaScanService.scanSource`）。
        canRescan: true,
        // 「已下载」不走扫描器，它是从 download_tasks 同步过来的。
        onRescan: () => _rescan(source),
        onRemove: source.isBuiltIn ? null : () => unawaited(_remove(source)),
        onChanged: () {
          if (!mounted) return;
          _reloadSources();
          _reloadPinnedFolders();
        },
      ),
    );
  }

  /// 这台设备上「扫描设备视频」这条路走不走得通。
  ///
  /// # ⛔ XR 头显上必须整条藏掉，不是"点了给个提示"
  ///
  /// 那条路要向系统申请 `READ_MEDIA_VIDEO`，而 Quest 上弹出来的是**照片选择器那套
  /// 权限页**，它在 Horizon OS 上根本没有实现——真机上的样子是：整块应用面板变成
  /// 一片品红（Spatial SDK 的"没有纹理"底色），上面糊着一句
  /// 「需要权限，目前无法在您的 Android 13 上访问此内容。您可以尝试在手机上访问。」
  /// 用户点确定之后面板才回来（2026-09-10 真机，见 [[quest-immersive-launch-procedure]]）。
  ///
  /// ⭐ 但**读**系统媒体库并不非得要那张页：「所有文件访问」同样读得了整个
  /// MediaStore，而它在头显上能正常授予。所以 XR 上的判据是「现在已经读得到」
  /// （[_mediaStoreReadable]），授权走 `PermissionService.requestMediaStoreAccess`。
  ///
  /// ~~头显上 MediaStore 里除了系统录屏没有别的~~——2026-10-27 Quest 3 实测推翻：
  /// 里面有 19 条，Download、Movies/Telegram、应用自己下载的片子都在。
  bool get _canScanDeviceVideos =>
      GetPlatform.isAndroid &&
      (!DeviceFormFactorUtils.isXrDevice || _mediaStoreReadable);

  /// 三种来源的添加入口。「添加」卡片的菜单与右上角 ⋮ 共用这一份，
  /// 免得哪天加了新来源只挂到其中一处（「连接 NAS」就曾只在卡片菜单里）。
  List<GlassMenuOption<String>> _addOptions() {
    final t = slang.t.localMedia;
    return <GlassMenuOption<String>>[
      GlassMenuOption<String>(
        value: 'addFolder',
        label: t.addFolder,
        icon: Icons.create_new_folder_outlined,
        enabled: !_addingSource,
      ),
      if (_canScanDeviceVideos)
        GlassMenuOption<String>(
          value: 'addDeviceVideos',
          label: t.addDeviceVideos,
          icon: Icons.video_library_outlined,
          enabled: !_addingSource,
        ),
      GlassMenuOption<String>(
        value: 'addNas',
        label: t.webdav.addNas,
        icon: Icons.dns_outlined,
        enabled: !_addingSource,
      ),
    ];
  }

  void _runAddAction(String action) {
    if (action == 'addFolder') unawaited(_addSource());
    if (action == 'addDeviceVideos') unawaited(_addMediaStoreSource());
    if (action == 'addNas') unawaited(_addNasSource());
  }

  /// 添加一个 NAS（WebDAV）源：连接弹窗里测通、选好根目录，这里只负责落库。
  ///
  /// ⛔ 先存凭据、存成功了才建源：反过来的话，凭据没存下来时建出的源一出生就是
  /// 「需要重新登录」，用户刚输完的密码白输了。
  Future<void> _addNasSource() async {
    if (_addingSource) return;
    _update(() => _addingSource = true);
    final t = slang.t.localMedia;
    try {
      final result = await showWebDavConnectDialog(
        context: context,
        savedServers: _savedNasServers(),
      );
      if (result == null || !mounted) return;
      final overlapping = _repository.findOverlappingRemoteSource(
        origin: result.origin,
        davPath: result.rootDavPath,
      );
      if (overlapping != null) {
        _handleOverlappingNasPick(overlapping, result.rootDavPath);
        return;
      }
      final id = const Uuid().v4();
      final saved = await WebDavService.instance.writeCredentials(
        id,
        result.credentials,
      );
      if (!saved) {
        showAppToast(t.addSourceFailed, type: AppToastType.error);
        return;
      }
      final source = LocalMediaSource(
        id: id,
        kind: LocalMediaSourceKind.webdav,
        displayName: result.displayName,
        path: result.rootDavPath,
        uri: result.origin,
        mediaKinds: LocalMediaKinds.both,
        sortOrder: _sources.where((source) => !source.isBuiltIn).length,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        remoteState: LocalMediaRemoteState.ok,
        tlsFingerprint: result.tlsFingerprint,
      );
      _repository.upsertSource(source);
      if (!mounted) return;
      _reloadSources();
      _reloadPinnedFolders();
      unawaited(_scan(source));
    } catch (e, s) {
      LogUtils.e(
        '添加 NAS 源失败',
        tag: _LocalHomePageState._tag,
        error: e,
        stackTrace: s,
      );
      showAppToast(t.addSourceFailed, type: AppToastType.error);
    } finally {
      if (mounted) _update(() => _addingSource = false);
    }
  }

  /// 已经连过的 NAS（按 地址 + 用户名 去重），连接弹窗第一步列出来，点一下免输密码。
  List<WebDavSavedServer> _savedNasServers() {
    final seen = <String>{};
    return <WebDavSavedServer>[
      for (final source in _sources)
        if (source.isRemote && source.uri != null)
          if (seen.add(source.uri!))
            WebDavSavedServer(
              sourceId: source.id,
              origin: source.uri!,
              displayName: source.displayName,
              tlsFingerprint: source.tlsFingerprint,
            ),
    ];
  }

  /// 选中的 NAS 目录与已有的源重叠：与本机文件夹同一套规矩（见
  /// [_handleOverlappingPick]）。
  ///
  /// - 就是那个源的根 → 「已经添加过」；
  /// - 落在它里面 → 加进常用目录（数据仍只归那一个源，不生第二份进度）；
  /// - 反过来把它包在里面 → 暂不支持，照实说。
  ///
  /// ⛔ 以前一律只弹「已经添加过了」然后什么都不做——用户想要的「首页直接点进
  /// 这个子目录」没有任何办法达成。
  void _handleOverlappingNasPick(LocalMediaSource source, String davPath) {
    final t = slang.t.localMedia;
    final root = source.path!;
    if (root == davPath) {
      showAppToast(t.sourceAlreadyAdded(name: source.displayName));
      return;
    }
    if (!DavPath.isWithin(root, davPath)) {
      showAppToast(
        t.sourceContainsExisting(name: source.displayName),
        type: AppToastType.error,
      );
      return;
    }
    final relPath = DavPath.relative(root, davPath);
    final name = relPath.split('/').last;
    if (_repository.isPinned(sourceId: source.id, relPath: relPath)) {
      showAppToast(t.alreadyPinnedFolder(name: name));
      return;
    }
    _repository.ensureFolderChain(source: source, relPath: relPath);
    _repository.pinFolder(
      LocalPinnedFolder(
        id: LocalPinnedFolder.buildId(source.id, relPath),
        sourceId: source.id,
        relPath: relPath,
        displayName: name,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        sortOrder: _repository.getPinnedFolders().length,
      ),
    );
    _reloadPinnedFolders();
    showAppToast(t.addedAsPinnedFolder(name: name, source: source.displayName));
    if (Get.isRegistered<LocalMediaScanService>()) {
      unawaited(
        LocalMediaScanService.to.scanFolder(source: source, relPath: relPath),
      );
    }
  }
}
