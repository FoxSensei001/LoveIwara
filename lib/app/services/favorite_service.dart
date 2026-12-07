import 'dart:convert';

import 'package:get/get.dart';
import 'package:i_iwara/app/models/favorite/favorite_folder.model.dart';
import 'package:i_iwara/app/models/favorite/favorite_item.model.dart';
import 'package:i_iwara/app/models/image.model.dart';
import 'package:i_iwara/app/models/tag.model.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/db/database_service.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:sqlite3/common.dart';

/// 收藏夹内某个标签的出现次数（标签筛选候选项）。
class FolderTagStat {
  const FolderTagStat({required this.tag, required this.count});

  final Tag tag;
  final int count;
}

class FavoriteService extends GetxService {
  static FavoriteService get to => Get.find();

  late final CommonDatabase _db;
  final RxInt favoriteChangedNotifier = 0.obs;

  /// [database] 仅供测试注入内存库；生产走 [DatabaseService] 的单例连接。
  FavoriteService({CommonDatabase? database}) {
    _db = database ?? DatabaseService().database;
  }

  // 获取所有收藏夹
  Future<List<FavoriteFolder>> getAllFolders() async {
    try {
      // 使用 CommonDatabase.select 一次性查询，内部自动 prepare + dispose，避免 stmt 泄漏
      final results = _db.select('''
        SELECT
          f.*,
          COUNT(fi.id) as item_count
        FROM favorite_folders f
        LEFT JOIN favorite_items fi ON fi.folder_id = f.id
        GROUP BY f.id
        ORDER BY f.display_order ASC, f.created_at DESC
      ''');
      return results.map((row) => FavoriteFolder.fromJson(row)).toList();
    } catch (e) {
      LogUtils.e('获取收藏夹列表失败', tag: 'FavoriteService', error: e);
      return [];
    }
  }

  // 创建收藏夹
  Future<FavoriteFolder?> createFolder({
    required String title,
    String? description,
  }) async {
    try {
      final folder = FavoriteFolder(title: title, description: description);

      _db.execute(
        '''
        INSERT INTO favorite_folders (id, title, description, created_at, updated_at)
        VALUES (?, ?, ?, ?, ?)
      ''',
        [
          folder.id,
          folder.title,
          folder.description,
          folder.createdAt.millisecondsSinceEpoch ~/ 1000,
          folder.updatedAt.millisecondsSinceEpoch ~/ 1000,
        ],
      );

      favoriteChangedNotifier.value++;
      return folder;
    } catch (e) {
      LogUtils.e('创建收藏夹失败', tag: 'FavoriteService', error: e);
      return null;
    }
  }

  // 删除收藏夹
  Future<bool> deleteFolder(String folderId) async {
    if (folderId == 'default') return false;

    try {
      // 开始事务
      _db.execute('BEGIN TRANSACTION');

      try {
        // 先删除文件夹中的所有收藏项
        _db.execute('DELETE FROM favorite_items WHERE folder_id = ?', [
          folderId,
        ]);

        // 再删除文件夹本身
        _db.execute('DELETE FROM favorite_folders WHERE id = ?', [folderId]);

        // 提交事务
        _db.execute('COMMIT');

        favoriteChangedNotifier.value++;
        return true;
      } catch (e) {
        // 如果出错，回滚事务
        _db.execute('ROLLBACK');
        rethrow;
      }
    } catch (e) {
      LogUtils.e('删除收藏夹失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  /// 把用户输入里的 LIKE 通配符转义掉，配合 `ESCAPE '\'` 使用。
  /// 标签 id 里 `_` 很常见（如 `hair_pulling`），不转义会退化成「任意单字符」。
  static String _escapeLike(String value) => value
      .replaceAll('\\', '\\\\')
      .replaceAll('%', '\\%')
      .replaceAll('_', '\\_');

  /// 收藏夹内容查询的 WHERE 片段 + 参数；分页查询与总数统计必须共用它，
  /// 否则「第几页」与「共几页」会算在两套筛选条件上。
  (String, List<dynamic>) _buildFolderItemsFilter(
    String folderId, {
    String? searchText,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? tagIds,
  }) {
    final List<dynamic> params = [folderId];
    final List<String> conditions = ['folder_id = ?'];

    // 关键字按空白拆词、AND 语义：每个词都要落在标题、作者名或作者 @id 之一
    // （与最爱等线上列表的 `matchesTextSearch` 同一条规则）。
    if (searchText != null) {
      for (final word in searchText.trim().split(RegExp(r'\s+'))) {
        final needle = word.startsWith('@') ? word.substring(1) : word;
        if (needle.isEmpty) continue;
        conditions.add(
          "(title LIKE ? ESCAPE '\\' OR author_name LIKE ? ESCAPE '\\' "
          "OR author_username LIKE ? ESCAPE '\\')",
        );
        final pattern = '%${_escapeLike(needle)}%';
        params.addAll([pattern, pattern, pattern]);
      }
    }

    if (startDate != null) {
      conditions.add('created_at >= ?');
      params.add(startDate.millisecondsSinceEpoch ~/ 1000);
    }

    if (endDate != null) {
      final endOfDay = DateTime(
        endDate.year,
        endDate.month,
        endDate.day,
        23,
        59,
        59,
      );
      conditions.add('created_at <= ?');
      params.add(endOfDay.millisecondsSinceEpoch ~/ 1000);
    }

    // 标签为 AND 语义：每个标签一条 LIKE，全部命中才留下。
    // 匹配完整的 `"id":"<tagId>"` 片段，不再像旧实现 `%"id":"%kw%"%` 那样允许
    // 跨字段/跨标签乱命中（那个模式下 kw 甚至能落在 type、sensitive 上）。
    if (tagIds != null) {
      for (final tagId in tagIds) {
        if (tagId.isEmpty) continue;
        conditions.add("tags LIKE ? ESCAPE '\\'");
        params.add('%"id":"${_escapeLike(tagId)}"%');
      }
    }

    return (conditions.join(' AND '), params);
  }

  /// 收藏夹内出现过的标签及其条目数，按出现次数降序。
  ///
  /// 标签筛选的候选来源：本地收藏是离线数据，只有「夹内真实存在的标签」才保证
  /// 选中后必有结果，所以不复用热门页那套从 Iwara 接口搜来的标签收藏历史。
  Future<List<FolderTagStat>> getFolderTagStats(String folderId) async {
    try {
      final results = _db.select(
        "SELECT tags FROM favorite_items "
        "WHERE folder_id = ? AND tags IS NOT NULL AND tags != ''",
        [folderId],
      );

      final Map<String, Tag> tagById = {};
      final Map<String, int> countById = {};

      for (final row in results) {
        final raw = row['tags'] as String?;
        if (raw == null || raw.isEmpty) continue;
        try {
          final decoded = jsonDecode(raw);
          if (decoded is! List) continue;
          // 同一条目里重复出现的标签只计一次，否则计数会虚高
          final seen = <String>{};
          for (final entry in decoded) {
            if (entry is! Map<String, dynamic>) continue;
            final id = entry['id'];
            if (id is! String || id.isEmpty || !seen.add(id)) continue;
            tagById.putIfAbsent(
              id,
              () => Tag(
                id: id,
                type: entry['type'] is String ? entry['type'] as String : '',
                sensitive: entry['sensitive'] == true,
              ),
            );
            countById[id] = (countById[id] ?? 0) + 1;
          }
        } catch (e) {
          // 单条脏数据不该拖垮整个候选列表
          continue;
        }
      }

      final stats = tagById.values
          .map((tag) => FolderTagStat(tag: tag, count: countById[tag.id] ?? 0))
          .toList();
      stats.sort((a, b) {
        final byCount = b.count.compareTo(a.count);
        return byCount != 0 ? byCount : a.tag.id.compareTo(b.tag.id);
      });
      return stats;
    } catch (e) {
      LogUtils.e('统计收藏夹标签失败', tag: 'FavoriteService', error: e);
      return [];
    }
  }

  // 获取收藏夹中的所有项目
  Future<List<FavoriteItem>> getFolderItems(
    String folderId, {
    int offset = 0,
    int limit = 20,
    String? searchText,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? tagIds,
  }) async {
    try {
      final (where, params) = _buildFolderItemsFilter(
        folderId,
        searchText: searchText,
        startDate: startDate,
        endDate: endDate,
        tagIds: tagIds,
      );

      final sql =
          '''
        SELECT * FROM favorite_items
        WHERE $where
        ORDER BY created_at DESC
        LIMIT ? OFFSET ?
      ''';

      final results = _db.select(sql, [...params, limit, offset]);
      return results.map((row) => FavoriteItem.fromJson(row)).toList();
    } catch (e) {
      LogUtils.e('获取收藏夹内容失败', tag: 'FavoriteService', error: e);
      return [];
    }
  }

  /// 当前筛选条件下收藏夹内容的总条数（分页模式用它算总页数）。
  Future<int> countFolderItems(
    String folderId, {
    String? searchText,
    DateTime? startDate,
    DateTime? endDate,
    List<String>? tagIds,
  }) async {
    try {
      final (where, params) = _buildFolderItemsFilter(
        folderId,
        searchText: searchText,
        startDate: startDate,
        endDate: endDate,
        tagIds: tagIds,
      );

      final results = _db.select(
        'SELECT COUNT(*) as count FROM favorite_items WHERE $where',
        params,
      );
      if (results.isEmpty) return 0;
      return (results.first['count'] as int?) ?? 0;
    } catch (e) {
      LogUtils.e('统计收藏夹内容数量失败', tag: 'FavoriteService', error: e);
      return 0;
    }
  }

  // 检查项目是否在指定文件夹中
  Future<bool> isItemInFolder(String itemId, String folderId) async {
    try {
      final result = _db.select(
        '''
        SELECT COUNT(*) as count
        FROM favorite_items
        WHERE item_id = ? AND folder_id = ?
      ''',
        [itemId, folderId],
      );
      return result.first['count'] > 0;
    } catch (e) {
      LogUtils.e('检查项目是否在收藏夹中失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  /// 点赞 / 取消点赞成功后，把本地收藏里这条的快照跟上（issue #144）。
  ///
  /// 收藏时存的是那一刻的整份 `Video` / `ImageModel` JSON，夹内卡片直接拿它渲染。
  /// 不回写的话，之后在任何地方点了赞，收藏夹列表一重建（翻页、筛选、重进）就
  /// 又显示收藏那一刻的点赞态。同一条可能在多个夹子里各存一份，逐行改。
  ///
  /// 赞数只在快照里的点赞态真的翻转时才 ±1，重复调用不会把数字越加越大。
  /// 不 bump [favoriteChangedNotifier]：这不是增删，没有页面需要因此整页重查。
  void syncLikeState({
    required FavoriteItemType type,
    required String itemId,
    required bool liked,
  }) {
    try {
      final rows = _db.select(
        'SELECT id, ext_data FROM favorite_items '
        'WHERE item_type = ? AND item_id = ? AND ext_data IS NOT NULL',
        [type.name, itemId],
      );
      for (final row in rows) {
        final decoded = jsonDecode(row['ext_data'] as String);
        if (decoded is! Map<String, dynamic>) continue;
        final wasLiked = decoded['liked'] == true;
        if (wasLiked == liked) continue;
        decoded['liked'] = liked;
        final count = decoded['numLikes'];
        if (count is num) {
          final next = count.toInt() + (liked ? 1 : -1);
          decoded['numLikes'] = next < 0 ? 0 : next;
        }
        _db.execute('UPDATE favorite_items SET ext_data = ? WHERE id = ?', [
          jsonEncode(decoded),
          row['id'],
        ]);
      }
    } catch (e) {
      LogUtils.e('同步收藏项点赞态失败', tag: 'FavoriteService', error: e);
    }
  }

  // 从收藏夹中移除指定项目
  Future<bool> removeItemFromFolder(String itemId, String folderId) async {
    try {
      _db.execute(
        'DELETE FROM favorite_items WHERE item_id = ? AND folder_id = ?',
        [itemId, folderId],
      );

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('从收藏夹移除项目失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 添加视频到收藏夹
  Future<bool> addVideoToFolder(Video video, String folderId) async {
    // 去除视频的 body、videoSources 字段
    video = video.copyWith(body: '', videoSources: []);

    try {
      // 检查是否已在文件夹中
      final isInFolder = await isItemInFolder(video.id, folderId);
      if (isInFolder) {
        // 如果已在文件夹中,则移除
        return await removeItemFromFolder(video.id, folderId);
      }

      final item = FavoriteItem(
        folderId: folderId,
        itemType: FavoriteItemType.video,
        itemId: video.id,
        title: video.title ?? '',
        previewUrl: video.thumbnailUrl,
        authorName: video.user?.name,
        authorUsername: video.user?.username,
        authorAvatarUrl: video.user?.avatar?.avatarUrl,
        extData: video.toJson(),
        tags: video.tags ?? [],
      );

      _db.execute(
        '''
        INSERT INTO favorite_items (
          id, folder_id, item_type, item_id, title, preview_url,
          author_name, author_username, author_avatar_url, ext_data, tags,
          created_at, updated_at
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''',
        [
          item.id,
          item.folderId,
          item.itemType.name,
          item.itemId,
          item.title,
          item.previewUrl,
          item.authorName,
          item.authorUsername,
          item.authorAvatarUrl,
          item.extData != null ? jsonEncode(item.extData) : null,
          item.tags.isNotEmpty
              ? jsonEncode(item.tags.map((tag) => tag.toJson()).toList())
              : null,
          item.createdAt.millisecondsSinceEpoch ~/ 1000,
          item.updatedAt.millisecondsSinceEpoch ~/ 1000,
        ],
      );

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('添加视频到收藏夹失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 添加图片到收藏夹
  Future<bool> addImageToFolder(ImageModel image, String folderId) async {
    // 去除 body、files 字段
    image = image.copyWith(body: '', files: []);

    try {
      // 检查是否已在文件夹中
      final isInFolder = await isItemInFolder(image.id, folderId);
      if (isInFolder) {
        // 如果已在文件夹中,则移除
        return await removeItemFromFolder(image.id, folderId);
      }

      // 创建一个不包含 files 字段的新 ImageModel
      final imageWithoutFiles = image.copyWith(files: []);

      final item = FavoriteItem(
        folderId: folderId,
        itemType: FavoriteItemType.image,
        itemId: image.id,
        title: image.title,
        previewUrl: image.thumbnailUrl,
        authorName: image.user?.name,
        authorUsername: image.user?.username,
        authorAvatarUrl: image.user?.avatar?.avatarUrl,
        extData: imageWithoutFiles.toJson(),
        tags: image.tags,
      );

      _db.execute(
        '''
        INSERT INTO favorite_items (
          id, folder_id, item_type, item_id, title, preview_url,
          author_name, author_username, author_avatar_url, ext_data, tags,
          created_at, updated_at
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''',
        [
          item.id,
          item.folderId,
          item.itemType.name,
          item.itemId,
          item.title,
          item.previewUrl,
          item.authorName,
          item.authorUsername,
          item.authorAvatarUrl,
          item.extData != null ? jsonEncode(item.extData) : null,
          item.tags.isNotEmpty
              ? jsonEncode(item.tags.map((tag) => tag.toJson()).toList())
              : null,
          item.createdAt.millisecondsSinceEpoch ~/ 1000,
          item.updatedAt.millisecondsSinceEpoch ~/ 1000,
        ],
      );

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('添加图片到收藏夹失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 添加用户到收藏夹 [预留？]
  Future<bool> addUserToFolder(User user, String folderId) async {
    try {
      // 检查是否已在文件夹中
      final isInFolder = await isItemInFolder(user.id, folderId);
      if (isInFolder) {
        // 如果已在文件夹中,则移除
        return await removeItemFromFolder(user.id, folderId);
      }

      final item = FavoriteItem(
        folderId: folderId,
        itemType: FavoriteItemType.user,
        itemId: user.id,
        title: user.name,
        previewUrl: user.avatar?.avatarUrl,
        authorName: user.name,
        authorUsername: user.username,
        authorAvatarUrl: user.avatar?.avatarUrl,
        extData: user.toJson(),
      );

      _db.execute(
        '''
        INSERT INTO favorite_items (
          id, folder_id, item_type, item_id, title, preview_url,
          author_name, author_username, author_avatar_url, ext_data,
          created_at, updated_at
        )
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      ''',
        [
          item.id,
          item.folderId,
          item.itemType.name,
          item.itemId,
          item.title,
          item.previewUrl,
          item.authorName,
          item.authorUsername,
          item.authorAvatarUrl,
          item.extData != null ? jsonEncode(item.extData) : null,
          item.createdAt.millisecondsSinceEpoch ~/ 1000,
          item.updatedAt.millisecondsSinceEpoch ~/ 1000,
        ],
      );

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('添加用户到收藏夹失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 从收藏夹中移除项目
  Future<bool> removeFromFolder(String itemId) async {
    try {
      _db.execute('DELETE FROM favorite_items WHERE id = ?', [itemId]);

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('从收藏夹移除项目失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 检查项目是否已在收藏夹中
  Future<List<FavoriteFolder>> getItemFolders(String itemId) async {
    try {
      final results = _db.select(
        '''
        SELECT
          f.*,
          (SELECT COUNT(*) FROM favorite_items WHERE folder_id = f.id) as item_count
        FROM favorite_folders f
        WHERE EXISTS (
          SELECT 1 FROM favorite_items
          WHERE folder_id = f.id AND item_id = ?
        )
      ''',
        [itemId],
      );
      return results.map((row) => FavoriteFolder.fromJson(row)).toList();
    } catch (e) {
      LogUtils.e('获取项目所在收藏夹失败', tag: 'FavoriteService', error: e);
      return [];
    }
  }

  // 更新收藏夹
  Future<bool> updateFolder(
    String folderId, {
    required String title,
    String? description,
  }) async {
    if (folderId == 'default') return false;

    try {
      _db.execute(
        '''
        UPDATE favorite_folders
        SET title = ?, description = ?, updated_at = ?
        WHERE id = ?
      ''',
        [
          title,
          description,
          DateTime.now().millisecondsSinceEpoch ~/ 1000,
          folderId,
        ],
      );

      favoriteChangedNotifier.value++;
      return true;
    } catch (e) {
      LogUtils.e('更新收藏夹失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }

  // 批量更新收藏夹排序
  Future<bool> updateFoldersOrder(List<String> folderIds) async {
    try {
      _db.execute('BEGIN TRANSACTION');

      try {
        for (var i = 0; i < folderIds.length; i++) {
          _db.execute(
            '''
            UPDATE favorite_folders
            SET display_order = ?, updated_at = ?
            WHERE id = ?
          ''',
            [i, DateTime.now().millisecondsSinceEpoch ~/ 1000, folderIds[i]],
          );
        }

        _db.execute('COMMIT');
        favoriteChangedNotifier.value++;
        return true;
      } catch (e) {
        _db.execute('ROLLBACK');
        rethrow;
      }
    } catch (e) {
      LogUtils.e('更新收藏夹排序失败', tag: 'FavoriteService', error: e);
      return false;
    }
  }
}
