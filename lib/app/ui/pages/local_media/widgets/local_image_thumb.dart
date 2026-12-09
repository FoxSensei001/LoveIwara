import 'dart:async';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:i_iwara/app/models/local_media/dav_path.dart';
import 'package:i_iwara/app/models/local_media/local_media_item.model.dart';
import 'package:i_iwara/app/services/local_media_derivation_service.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_cover_image.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// 图片条目的格子图。
///
/// 本机图片：图就是它自己，直接画原图（与以前一样，一次派生都不排）。
///
/// NAS 图片（`dav:/…`）：原图在远端，`Image.file` 画不出来。**露出来时**向派生
/// 服务要一张拉进本机缓存的缩略图（前台请求，见 `LocalMediaDerivationService.enqueue`），
/// 拿到之前显示 [placeholder]。
///
/// ⛔ 以前在 `initState` 里就要：cacheExtent 里预建的、一路甩过去的格子全都排了
/// 一次整图下载，停下来那一屏排在最后。现在只在露出来时要，滑出视野 / 被回收时
/// 撤掉还没开跑的那次（`LocalMediaDerivationService.cancelImage`）。
class LocalImageThumb extends StatefulWidget {
  const LocalImageThumb({
    super.key,
    required this.item,
    required this.placeholder,
  });

  final LocalMediaItem item;
  final Widget placeholder;

  @override
  State<LocalImageThumb> createState() => _LocalImageThumbState();
}

class _LocalImageThumbState extends State<LocalImageThumb> {
  LocalMediaItem? _derived;

  /// 当前挂在派生队列里、还没回来的那一条的 id。
  String? _requestedId;

  /// 缩略图在**同一路径**上重新生成（系统清缓存后重拉）时，库里那一行没变、
  /// 拿不到「更全的行」，换个 key 让封面重新读一次文件。
  int _coverEpoch = 0;

  LocalMediaItem get _item => _derived ?? widget.item;

  bool get _isRemote => DavPath.isDav(widget.item.path);

  @override
  void didUpdateWidget(covariant LocalImageThumb oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.id != widget.item.id) {
      _cancelPending();
      _derived = null;
    } else if (!identical(oldWidget.item, widget.item)) {
      _derived = null;
    }
  }

  @override
  void dispose() {
    _cancelPending();
    super.dispose();
  }

  void _cancelPending() {
    final id = _requestedId;
    if (id == null) return;
    _requestedId = null;
    LocalMediaDerivationService.maybe?.cancelImage(id);
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    if (!mounted) return;
    if (info.visibleFraction > 0) {
      if (_requestedId == null) unawaited(_requestIfNeeded());
    } else {
      _cancelPending();
    }
  }

  Future<void> _requestIfNeeded() async {
    final item = widget.item;
    if (!_isRemote) return;
    final service = LocalMediaDerivationService.maybe;
    if (service == null) return;
    // ⛔ 判「缓存里的缩略图文件在不在」，不判库里有没有路径：系统清缓存后路径
    // 还在、文件没了，只看路径的话这一格永远是占位图。
    final hadThumb = await _fileExists(_item.thumbPath);
    if (hadThumb || !mounted || item.id != widget.item.id) return;
    if (_requestedId != null) return;
    _requestedId = item.id;
    final updated = await service.ensureDerived(item);
    if (_requestedId == item.id) _requestedId = null;
    if (!mounted || item.id != widget.item.id) return;
    if (updated != null) {
      setState(() => _derived = updated);
      return;
    }
    // 重拉写回的是同一个路径：库里那一行没变，换 key 让封面重读文件。
    if (await _fileExists(_item.thumbPath) && mounted) {
      setState(() => _coverEpoch++);
    }
  }

  static Future<bool> _fileExists(String? filePath) async {
    if (filePath == null || filePath.isEmpty) return false;
    try {
      return await File(filePath).exists();
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final path = _item.coverImagePath;
    final Widget child = path == null || path.isEmpty
        ? widget.placeholder
        : LocalCoverImage(
            key: ValueKey<int>(_coverEpoch),
            path: path,
            placeholder: widget.placeholder,
          );
    if (!_isRemote) return child;
    return VisibilityDetector(
      key: ValueKey<String>('local-image-thumb-${widget.item.id}'),
      onVisibilityChanged: _onVisibilityChanged,
      child: child,
    );
  }
}
