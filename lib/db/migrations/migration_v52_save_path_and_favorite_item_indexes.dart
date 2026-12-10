import 'package:sqlite3/common.dart';
import 'package:i_iwara/utils/logger_utils.dart';

import 'migration.dart';

/// v52：两条一直在全表扫描的查询各补一个索引。只建索引，不动表结构和数据。
///
/// # `download_tasks(save_path)`
///
/// v17 的触发器 `trg_download_tasks_save_path_unique_update` 是
/// `BEFORE UPDATE OF save_path`：只要 UPDATE 的 SET 里出现 `save_path` 就触发
/// （值变没变都触发），然后 `EXISTS (… WHERE save_path = NEW.save_path …)` 把整张
/// 表扫一遍。而下载循环每秒把每个在下的任务**整行**写回一次
/// （`DownloadService` 的任务定时器 → `updateTask`），SET 里就带着 `save_path`。
/// 于是下载期间每秒、每个任务一次全表扫描，表越大越慢——已完成的任务不会自动
/// 清，表只增不减。
///
/// 2026-12-10 合成数据实测（桌面，单次 UPDATE）：300 行 0.10 ms，2000 行
/// 1.44 ms，8000 行 5.5 ms；建了这个索引之后三档都是 0.04 ms。同一个索引也接住
/// 入队时的 `existsTaskBySavePath` 和 INSERT 那只同构的触发器。
///
/// # `favorite_items(item_id, folder_id)`
///
/// 「这个作品在哪些收藏夹里」（`FavoriteService.getItemFolders` /
/// `isItemInFolder`）按 `folder_id = ? AND item_id = ?` 查，原有索引里
/// `(item_type, item_id)` 因为条件没带 `item_type` 用不上，只能顺着
/// `(folder_id, …)` 把每个收藏夹的条目挨个回表比对。每次进视频 / 图库详情页、
/// 每次弹卡片菜单各一次。同一天实测：5000 条收藏 2.3 ms，20000 条 9 ms；建索引
/// 后是 0.003 ms（EXPLAIN 显示改走本索引的覆盖查找）。
///
/// 幂等：`IF NOT EXISTS`，表不在就跳过。
class MigrationV52SavePathAndFavoriteItemIndexes extends Migration {
  @override
  int get version => 52;

  @override
  String get description => '下载保存路径、收藏条目按作品查：各补一个索引';

  static const _tag = 'MigrationV52';

  @override
  void up(CommonDatabase db) {
    if (_tableExists(db, 'download_tasks')) {
      db.execute(
        'CREATE INDEX IF NOT EXISTS idx_download_tasks_save_path '
        'ON download_tasks(save_path);',
      );
    } else {
      LogUtils.i('download_tasks 尚不存在，跳过它的索引', _tag);
    }

    if (_tableExists(db, 'favorite_items')) {
      db.execute(
        'CREATE INDEX IF NOT EXISTS idx_favorite_items_item_folder '
        'ON favorite_items(item_id, folder_id);',
      );
    } else {
      LogUtils.i('favorite_items 尚不存在，跳过它的索引', _tag);
    }
  }

  static bool _tableExists(CommonDatabase db, String table) => db.select(
    "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
    <Object?>[table],
  ).isNotEmpty;
}
