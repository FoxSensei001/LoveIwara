import 'package:sqlite3/common.dart';
import 'package:i_iwara/utils/logger_utils.dart';

import 'migration.dart';

/// v51：`local_media_items.link_target`——这一条是符号链接时，它指向的真实路径。
///
/// # 为什么必须有这一列
///
/// 指向文件的符号链接会被收录，并按真实路径去重（几个链接指向同一个文件只留
/// 一个）。整源扫描时扫描 worker 自己记得这一轮收过哪些真身；但**目录级扫描**
/// 只走那一层，它不知道别的目录里是不是已经有一个链接指着同一个文件——于是
/// 整源扫描留下 A、进子目录又把 B 收进来、下一次整源扫描 B 又消失。
///
/// 把真身落库，目录级扫描就能问一句「这个来源里是不是已经有别的条目指着它」。
///
/// # 语义
///
/// - 普通文件恒为 NULL；只有链接条目有值。
/// - 每次扫到都刷新（链接可以被改指别处）。
///
/// 幂等：列与索引已存在就跳过。
class MigrationV51LocalMediaLinkTarget extends Migration {
  @override
  int get version => 51;

  @override
  String get description => '本地媒体：符号链接的真实路径';

  static const _tag = 'MigrationV51';

  @override
  void up(CommonDatabase db) {
    final tableExists = db.select(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
      <Object?>['local_media_items'],
    ).isNotEmpty;
    if (!tableExists) {
      LogUtils.i('local_media_items 尚不存在，跳过 v51', _tag);
      return;
    }

    final hasColumn = db
        .select('PRAGMA table_info(local_media_items)')
        .any((row) => row['name'] == 'link_target');
    if (!hasColumn) {
      db.execute('ALTER TABLE local_media_items ADD COLUMN link_target TEXT;');
      LogUtils.i('已为 local_media_items 添加 link_target', _tag);
    }

    // 部分索引：绝大多数行是 NULL，不进索引，几乎不占地方。
    db.execute(
      'CREATE INDEX IF NOT EXISTS idx_local_items_link_target '
      'ON local_media_items(source_id, link_target) '
      'WHERE link_target IS NOT NULL;',
    );
  }
}
