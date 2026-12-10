import 'package:sqlite3/common.dart';
import 'package:i_iwara/utils/logger_utils.dart';

import 'migration.dart';

/// v50：`local_media_items.thumb_failed_at`——「这个文件版本抓过帧、确实抓不出」。
///
/// # 为什么必须有这一列
///
/// 封面帧解不出来的视频（冷门编码、只有音轨的容器）以前只靠内存里的负缓存挡。
/// 进程一重启负缓存清零，这类文件每次滚进视野都要重开一次无头播放器、把几个
/// 候选位置挨个试一遍，然后再失败一次。`fps_probed_at`、`meta_probed_at` 早就
/// 是落库的，唯独抓帧这一项漏了。
///
/// # 语义
///
/// - 只在「文件确实打开了、帧却一张都没拿到」时写；权限丢了、盘读不到这类暂时性
///   失败不写（写了就跨重启再也不补）。
/// - 跟着文件版本走：大小或修改时间变了，扫描入库时清回 NULL。
/// - 一旦有封面落库（自动抽到或用户手挑）就清回 NULL。
/// - 用户手动挑封面不看这一列。
///
/// # ⛔ 老行一律留 NULL
///
/// NULL＝没试过或上次是暂时性失败，会再试一次；对老数据这是最安全的默认。
///
/// 幂等：列已存在就跳过。
class MigrationV50LocalMediaThumbFailed extends Migration {
  @override
  int get version => 50;

  @override
  String get description => '本地媒体：抓帧失败标记';

  static const _tag = 'MigrationV50';

  @override
  void up(CommonDatabase db) {
    final tableExists = db.select(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
      <Object?>['local_media_items'],
    ).isNotEmpty;
    if (!tableExists) {
      LogUtils.i('local_media_items 尚不存在，跳过 v50', _tag);
      return;
    }

    final hasColumn = db
        .select('PRAGMA table_info(local_media_items)')
        .any((row) => row['name'] == 'thumb_failed_at');
    if (hasColumn) {
      LogUtils.i('thumb_failed_at 已存在，跳过 v50', _tag);
      return;
    }

    db.execute(
      'ALTER TABLE local_media_items ADD COLUMN thumb_failed_at INTEGER;',
    );
    LogUtils.i('已为 local_media_items 添加 thumb_failed_at', _tag);
  }
}
