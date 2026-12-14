import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/services/download_path_service.dart';
import 'package:i_iwara/app/services/permission_service.dart';
import 'package:i_iwara/app/services/filename_template_service.dart';
import 'package:i_iwara/app/services/config_service.dart';
import 'package:i_iwara/app/models/user.model.dart';
import 'package:i_iwara/app/models/video.model.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;
import 'dart:io';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';

/// 下载功能测试组件
class DownloadTestWidget extends StatefulWidget {
  final bool showInDialog;

  const DownloadTestWidget({super.key, this.showInDialog = false});

  /// 显示测试对话框
  static void showTestDialog(BuildContext context) {
    showAppDialogBuilder(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600, maxHeight: 700),
            child: const DownloadTestWidget(showInDialog: true),
          ),
        );
      },
    );
  }

  @override
  State<DownloadTestWidget> createState() => _DownloadTestWidgetState();
}

class _DownloadTestWidgetState extends State<DownloadTestWidget> {
  bool _isTesting = false;
  List<TestResult> _testResults = [];

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);

    if (widget.showInDialog) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // 标题栏
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.science,
                  color: Theme.of(context).colorScheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    t.settings.downloadSettings.functionalTest,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(
                    Icons.close,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),

          // 内容区域
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              child: _buildTestContent(context),
            ),
          ),
        ],
      );
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _buildTestContent(context),
      ),
    );
  }

  Widget _buildTestContent(BuildContext context) {
    final t = slang.Translations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (!widget.showInDialog) ...[
              Icon(Icons.science, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                t.settings.downloadSettings.functionalTest,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
            ],
            ElevatedButton.icon(
              onPressed: _isTesting ? null : _runTests,
              icon: _isTesting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.play_arrow),
              label: Text(
                _isTesting
                    ? t.settings.downloadSettings.testInProgress
                    : t.settings.downloadSettings.runTest,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          t.settings.downloadSettings.testDownloadPathAndPermissions,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
        ),

        if (_testResults.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          Text(
            t.settings.downloadSettings.testResults,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          ..._testResults.map((result) => _buildTestResultItem(result)),
        ],
      ],
    );
  }

  Widget _buildTestResultItem(TestResult result) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                result.passed ? Icons.check_circle : Icons.error,
                color: result.passed ? Colors.green : Colors.red,
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  result.name,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          if (result.message.isNotEmpty) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 24),
              child: Text(
                result.message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: result.passed
                      ? Colors.green.shade600
                      : Colors.red.shade600,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _runTests() async {
    final t = slang.Translations.of(context);
    setState(() {
      _isTesting = true;
      _testResults.clear();
    });

    try {
      final results = <TestResult>[];

      // 测试1: 权限检查
      results.add(await _testPermissions());

      // 测试3: 文件命名模板
      results.add(await _testFilenameTemplates());

      // 测试3.5: 多段结构渲染（issue #126 子文件夹归档）
      results.add(await _testMultisegmentPaths());

      // 测试4: 目录创建和写入
      results.add(await _testDirectoryOperations());

      setState(() {
        _testResults = results;
      });

      final passedCount = results.where((r) => r.passed).length;
      final totalCount = results.length;

      showAppToast(
        '${t.settings.downloadSettings.testCompleted}: $passedCount/$totalCount ${t.settings.downloadSettings.testPassed}',
        type: passedCount == totalCount
            ? AppToastType.success
            : AppToastType.warning,
      );
    } catch (e) {
      showAppToast(
        '${t.settings.downloadSettings.testFailed}: $e',
        type: AppToastType.error,
      );
    } finally {
      setState(() {
        _isTesting = false;
      });
    }
  }

  Future<TestResult> _testPermissions() async {
    final t = slang.Translations.of(context);
    try {
      final permissionService = Get.find<PermissionService>();
      final hasPermission = await permissionService.hasStoragePermission();

      return TestResult(
        name: t.settings.downloadSettings.testStoragePermissionCheck,
        passed: true,
        message: hasPermission
            ? t.settings.downloadSettings.testStoragePermissionGranted
            : t.settings.downloadSettings.testStoragePermissionMissing,
      );
    } catch (e) {
      return TestResult(
        name: t.settings.downloadSettings.testStoragePermissionCheck,
        passed: false,
        message: '${t.settings.downloadSettings.testPermissionCheckFailed}: $e',
      );
    }
  }

  Future<TestResult> _testFilenameTemplates() async {
    final t = slang.Translations.of(context);
    try {
      final filenameService = Get.find<FilenameTemplateService>();
      final configService = Get.find<ConfigService>();

      final videoTemplate =
          configService[ConfigKey.VIDEO_FILENAME_TEMPLATE] as String;
      final galleryTemplate =
          configService[ConfigKey.GALLERY_FILENAME_TEMPLATE] as String;
      final imageTemplate =
          configService[ConfigKey.IMAGE_FILENAME_TEMPLATE] as String;

      final videoValid = filenameService.validateTemplate(videoTemplate);
      final galleryValid = filenameService.validateTemplate(galleryTemplate);
      final imageValid = filenameService.validateTemplate(imageTemplate);

      final allValid = videoValid && galleryValid && imageValid;

      String details = '';
      details +=
          '${t.settings.downloadSettings.testVideoTemplate}: $videoTemplate (${videoValid ? t.settings.downloadSettings.testValid : t.settings.downloadSettings.testInvalid})\n';
      details +=
          '${t.settings.downloadSettings.testGalleryTemplate}: $galleryTemplate (${galleryValid ? t.settings.downloadSettings.testValid : t.settings.downloadSettings.testInvalid})\n';
      details +=
          '${t.settings.downloadSettings.testImageTemplate}: $imageTemplate (${imageValid ? t.settings.downloadSettings.testValid : t.settings.downloadSettings.testInvalid})';

      return TestResult(
        name: t.settings.downloadSettings.testFilenameTemplateValidation,
        passed: allValid,
        message: allValid
            ? t.settings.downloadSettings.testAllTemplatesValid
            : '${t.settings.downloadSettings.testSomeTemplatesInvalid}\n$details',
      );
    } catch (e) {
      return TestResult(
        name: t.settings.downloadSettings.testFilenameTemplateValidation,
        passed: false,
        message:
            '${t.settings.downloadSettings.testTemplateValidationFailed}: $e',
      );
    }
  }

  /// 多段模板结构自检（issue #126）：值域校验 + 样例渲染出真实的相对路径段。
  ///
  /// 渲染走 [FilenameTemplateService.generateVideoPathSegments] 的预览形态
  /// （writeAuthorCache: false）——自检不该往作者首见名缓存里写合成作者。
  Future<TestResult> _testMultisegmentPaths() async {
    final t = slang.Translations.of(context);
    try {
      final filenameService = Get.find<FilenameTemplateService>();
      final details = StringBuffer();

      // 1) 值域：多段合法、超过 4 段拒绝、全点段拒绝（.. 逃逸形状）。
      final multiValid = filenameService.validateTemplate(
        '%authorcache/%date/%title_%quality',
      );
      final overflowRejected = !filenameService.validateTemplate('a/b/c/d/e');
      final dotsRejected = !filenameService.validateTemplate('../%title');
      final domainOk = multiValid && overflowRejected && dotsRejected;
      details.writeln(
        '${t.settings.downloadSettings.testMultisegmentDomain}: $domainOk',
      );

      // 2) 渲染：作者文件夹段 + 文件名段，末段自动补扩展名。
      final video = Video(
        id: 'test-video',
        title: 'TestTitle',
        user: User(
          id: 'test-author',
          name: 'TestAuthor',
          username: 'test_author',
        ),
      );
      final segments = filenameService.generateVideoPathSegments(
        template: '%authorcache/%title_%quality',
        video: video,
        quality: '1080',
        writeAuthorCache: false,
      );
      final renderOk =
          segments.length == 2 &&
          segments.first == 'TestAuthor' &&
          segments.last.endsWith('.mp4');
      details.writeln(segments.join(' › '));

      final passed = domainOk && renderOk;
      return TestResult(
        name: t.settings.downloadSettings.testMultisegmentPaths,
        passed: passed,
        message: passed
            ? details.toString().trim()
            : '${t.settings.downloadSettings.testFailed}\n${details.toString().trim()}',
      );
    } catch (e) {
      return TestResult(
        name: t.settings.downloadSettings.testMultisegmentPaths,
        passed: false,
        message: '${t.settings.downloadSettings.testFailed}: $e',
      );
    }
  }

  Future<TestResult> _testDirectoryOperations() async {
    final t = slang.Translations.of(context);
    try {
      final downloadPathService = Get.find<DownloadPathService>();
      final pathInfo = await downloadPathService.getPathStatusInfoAsync();
      final testPath = '${pathInfo.currentPath}/test';

      final testDir = Directory(testPath);
      final testFile = File('$testPath/.download_test');

      final dirExistedBefore = await testDir.exists();

      if (!dirExistedBefore) {
        await testDir.create(recursive: true);
      }

      await testFile.writeAsString('test');
      final fileContent = await testFile.readAsString();
      final fileExists = await testFile.exists();
      final dirExists = await testDir.exists();

      await testFile.delete();
      if (!dirExistedBefore && await testDir.exists()) {
        await testDir.delete();
      }

      String details = '';
      details += '${t.settings.downloadSettings.testPath}: $testPath\n';
      details +=
          '${t.settings.downloadSettings.testBasePath}: ${pathInfo.currentPath}\n';
      details +=
          '${t.settings.downloadSettings.testDirectoryCreation}: ${dirExists ? t.settings.downloadSettings.testSuccess : t.settings.downloadSettings.testFailed}\n';
      details +=
          '${t.settings.downloadSettings.testFileWriting}: ${fileExists ? t.settings.downloadSettings.testSuccess : t.settings.downloadSettings.testFailed}\n';
      details +=
          '${t.settings.downloadSettings.testFileContent}: ${fileContent == 'test' ? t.settings.downloadSettings.testCorrect : t.settings.downloadSettings.testError}';

      return TestResult(
        name: t.settings.downloadSettings.testDirectoryOperationTest,
        passed: true,
        message:
            '${t.settings.downloadSettings.testDirectoryOperationNormal}\n$details',
      );
    } catch (e) {
      return TestResult(
        name: t.settings.downloadSettings.testDirectoryOperationTest,
        passed: false,
        message:
            '${t.settings.downloadSettings.testDirectoryOperationFailed}: $e',
      );
    }
  }
}

/// 测试结果
class TestResult {
  final String name;
  final bool passed;
  final String message;

  TestResult({required this.name, required this.passed, required this.message});
}
