// 符号链接的收录口径：指向文件的收、按真实路径去重、指向目录的不跟进。
//
// 钉住的是一个真翻过车的不变量：**不管整源扫描和目录级扫描按什么顺序跑，
// 收敛后的结果必须是同一份**。第一版只在一轮扫描内去重，于是整源扫描留下
// 链接 A、单独进子目录又把指向同一个文件的链接 B 收进来、下一次整源扫描 B
// 又消失；改成查库后又出过「两个一起消失」（库里那个把这一轮留下的挡掉，
// 自己随后被收敛成 missing）。
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/models/local_media/local_media_source.model.dart';
import 'package:i_iwara/app/repositories/local_media_repository.dart';
import 'package:i_iwara/app/services/local_media_scan_service.dart';
import 'package:i_iwara/db/migration_manager.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await LogUtils.init(enablePersistence: false);
  });

  test(
    '链接文件按真实路径去重，扫描顺序不影响结果',
    () async {
      final base = Directory.systemTemp.createTempSync('lm_link_');
      try {
        final root = Directory('${base.path}/root')..createSync();
        final outside = Directory('${base.path}/outside')..createSync();
        File('${root.path}/real.mp4').writeAsStringSync('x');
        File('${outside.path}/ext.mp4').writeAsStringSync('xx');
        Directory('${root.path}/a').createSync();
        // 真身就在来源里：不收（它自己会被扫到）。
        Link(
          '${root.path}/a/inside_link.mp4',
        ).createSync('${root.path}/real.mp4');
        // 两个链接指向同一个外部文件：只留一个。
        Link(
          '${root.path}/ext_link1.mp4',
        ).createSync('${outside.path}/ext.mp4');
        Link(
          '${root.path}/a/ext_link2.mp4',
        ).createSync('${outside.path}/ext.mp4');
        // 断链、指向目录的链接、指回自己的环：都不收、不跟进。
        Link('${root.path}/broken.mp4').createSync('${base.path}/nope.mp4');
        Link('${root.path}/dirlink').createSync(outside.path);
        Link('${root.path}/loop').createSync(root.path);

        Future<List<String>> run(List<String> order) async {
          final db = sqlite3.openInMemory();
          await MigrationManager(
            migrations: MigrationManager.defaultMigrations()
                .where((m) => m.version != 7)
                .toList(),
          ).runMigrations(db);
          final repo = LocalMediaRepository(db);
          final source = LocalMediaSource(
            id: 'src-link',
            kind: LocalMediaSourceKind.directory,
            displayName: 'Links',
            path: root.path,
            createdAt: 0,
          );
          repo.upsertSource(source);
          final service = LocalMediaScanService(repository: repo);
          var names = <String>[];
          for (final step in order) {
            if (step == 'full') {
              await service.scanSource(source);
            } else {
              await service.scanFolder(source: source, relPath: step);
            }
            names = db
                .select(
                  'SELECT name FROM local_media_items '
                  'WHERE missing = 0 ORDER BY name',
                )
                .map((row) => row['name'] as String)
                .toList();
            // 任何一步之后：真文件之外最多只有一个链接条目，绝不会两个都在。
            expect(
              names.where((name) => name.startsWith('ext_link')).length,
              lessThanOrEqualTo(1),
              reason: '$order 走到 $step：$names',
            );
            expect(names, isNot(contains('inside_link.mp4')));
            expect(names, isNot(contains('broken.mp4')));
          }
          return names;
        }

        const settled = <String>['ext_link1.mp4', 'real.mp4'];
        expect(await run(['full', 'full', 'a', '', 'full']), settled);
        // 先进子目录、再整源：整源扫描之后同样收敛到那一份，再进子目录也不变。
        expect(await run(['a', '', 'full', 'a', '']), settled);
      } finally {
        base.deleteSync(recursive: true);
      }
    },
    // Windows 上建符号链接要管理员权限或开发者模式。
    skip: Platform.isWindows,
  );
}
