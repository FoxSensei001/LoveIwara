import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_selector/file_selector.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/services/api_service.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/app/services/download_path_service.dart';
import 'package:i_iwara/app/ui/pages/gallery_detail/widgets/horizontial_image_list.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:super_clipboard/super_clipboard.dart';
import 'package:path/path.dart' as path;

import 'package:i_iwara/i18n/strings.g.dart' as slang;

class ImageUtils {
  // 复制链接到剪贴板
  static void copyLink(ImageItem item) {
    String url = item.data.originalUrl.isEmpty
        ? item.data.url
        : item.data.originalUrl;
    if (url.isEmpty) {
      showAppToast(slang.t.common.linkIsEmpty, type: AppToastType.error);
      return;
    }
    final data = DataWriterItem();
    data.add(Formats.plainText(url));
    SystemClipboard.instance?.write([data]);
    showAppToast(
      slang.t.common.linkCopiedToClipboard,
      type: AppToastType.success,
    );
  }

  // 复制图片到剪贴板
  static void copyImage(ImageItem item) async {
    String url = item.data.originalUrl.isEmpty
        ? item.data.url
        : item.data.originalUrl;
    if (url.isEmpty) {
      showAppToast(slang.t.common.linkIsEmpty, type: AppToastType.error);
      return;
    }

    try {
      var apiService = await ApiService.getInstance();
      Uint8List bytes = (await apiService.dio.get(
        url,
        options: Options(responseType: ResponseType.bytes),
      )).data;
      final dataWriterItem = DataWriterItem(
        suggestedName: '${item.data.id}.png',
      );
      dataWriterItem.add(Formats.png(bytes));
      SystemClipboard.instance?.write([dataWriterItem]);
      showAppToast(
        slang.t.common.imageCopiedToClipboard,
        type: AppToastType.success,
      );
    } catch (e) {
      showAppToast(
        slang.t.common.copyImageFailed,
        type: AppToastType.error,
      );
    }
  }

  // 下载图片
  ///
  /// [authorId]/[authorName]/[authorUsername]：作者信息，供子文件夹归档模板
  /// （%authorcache/%author/%username）解析。`ImageItem` 自身不带作者字段，
  /// 由调用点从上下文透传（图库详情页/作者主页拿得到；Markdown 正文图等
  /// 裸链接场景拿不到，留空 → 作者变量回退 unknown，且不写首见名缓存）。
  static void downloadImageToAppDirectory(
    ImageItem item, {
    String? authorId,
    String? authorName,
    String? authorUsername,
  }) async {
    try {
      String url = item.data.originalUrl.isEmpty
          ? item.data.url
          : item.data.originalUrl;
      // https://i.iwara.tv/image/original/5d80d601-6689-4728-80bd-b585d83eac9e/5d80d601-6689-4728-80bd-b585d83eac9e.webm
      if (url.isEmpty) {
        showAppToast(slang.t.common.linkIsEmpty, type: AppToastType.error);
        return;
      }

      Uri uri = Uri.parse(url);
      // 通过uri获取文件名
      String fileName = uri.pathSegments.last;

      // 创建下载任务
      // 确保title不包含扩展名
      String title = item.data.title ?? path.basenameWithoutExtension(fileName);
      if (title.contains('.')) {
        title = path.basenameWithoutExtension(title);
      }

      final task = DownloadTask(
        url: url,
        savePath: await _getSavePath(
          title,
          fileName,
          imageId: item.data.id.isEmpty ? null : item.data.id,
          authorId: authorId,
          authorName: authorName,
          authorUsername: authorUsername,
        ),
        supportsRange: true,
        fileName: fileName,
      );
      // 单图保存沿用记住的「下载到分类」默认值
      task.categoryId = DownloadService.to.stickyDownloadCategoryId;

      // 失败提示由下面的 catch 统一给，不让服务再弹一条。
      await DownloadService.to.addTask(task, silent: true);

      showAppToast(
        slang.t.download.downloading,
        type: AppToastType.success,
      );

      // ⛔ 不再入队即跳下载列表（issue #126）：单图是即点即存的轻动作，
      // 硬拽用户去列表页打断浏览。完成时由下载服务的回执 toast 报出
      // 「已保存到 作者/标题/」并带跳转/查看动作。
    } catch (e) {
      LogUtils.e('添加下载任务失败', tag: 'ImageUtils', error: e);
      showAppToast(slang.t.download.failed, type: AppToastType.error);
    }
  }

  /// title: 可能为空字符串
  static Future<String> _getSavePath(
    String title,
    String fileName, {
    String? imageId,
    String? authorId,
    String? authorName,
    String? authorUsername,
  }) async {
    // 使用下载路径服务
    final downloadPathService = Get.find<DownloadPathService>();

    return await downloadPathService.getImageDownloadPath(
      title: title,
      authorName: authorName,
      authorUsername: authorUsername,
      authorId: authorId,
      id: imageId,
      originalFilename: fileName,
    );
  }

  static void downloadImageForDesktop(ImageItem item) async {
    try {
      String? directoryPath = await getDirectoryPath();

      // 取消选择
      if (directoryPath == null) {
        return;
      }

      String url = item.data.originalUrl.isEmpty
          ? item.data.url
          : item.data.originalUrl;
      if (url.isEmpty) {
        showAppToast(slang.t.common.linkIsEmpty, type: AppToastType.error);
        return;
      }

      // 确保文件名合法
      final String sanitizedFileName = _sanitizeFileName('${item.data.id}.png');
      final String filePath = path.join(directoryPath, sanitizedFileName);

      var apiService = await ApiService.getInstance();
      Uint8List bytes = (await apiService.dio.get(
        url,
        options: Options(responseType: ResponseType.bytes),
      )).data;

      await File(filePath).writeAsBytes(bytes);
      showAppToast(
        '${slang.t.common.imageSavedTo}: $filePath',
        type: AppToastType.success,
      );
    } catch (e) {
      LogUtils.e('下载图片失败', error: e, tag: 'ImageModelDetailContent');
      showAppToast(
        slang.t.common.saveImageFailed,
        type: AppToastType.error,
      );
    }
  }

  static String _sanitizeFileName(String fileName) {
    // 移除或替换不合法的文件名字符
    return fileName.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
  }
}
