import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/routes/app_router.dart';
import 'package:i_iwara/app/services/app_service.dart';
import 'package:i_iwara/app/ui/widgets/tag_picker/tag_picker.dart';
import 'package:i_iwara/i18n/strings.g.dart';
import 'package:i_iwara/utils/logger_utils.dart';
import 'package:material_ui/material_ui.dart';

/// 页面的返回回调里再调 [AppService.tryPop]，曾经在微任务里无限循环，整个应用
/// 卡死（「收藏的 Iwara 标签」页点返回）。
void main() {
  setUpAll(() async {
    await LogUtils.init(isProduction: true, enablePersistence: false);
  });

  Future<void> pushPage(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorKey: rootNavigatorKey,
          home: const Scaffold(body: Text('首页')),
        ),
      ),
    );
    rootNavigatorKey.currentState!.push(
      MaterialPageRoute<void>(builder: (_) => Scaffold(body: page)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('拦下返回的页面在回调里再 tryPop，只回调一次', (tester) async {
    var calls = 0;
    await pushPage(
      tester,
      PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          calls++;
          // 上限：机制坏掉时让用例变红，而不是把测试进程一起卡死。
          if (!didPop && calls < 20) AppService.tryPop();
        },
        child: const Text('详情页'),
      ),
    );

    AppService.tryPop();
    await tester.pumpAndSettle();
    expect(calls, 1);

    // 锁要放开：下一次返回照常送达。
    AppService.tryPop();
    await tester.pumpAndSettle();
    expect(calls, 2);
  });

  testWidgets('整页的标签面板：搜索中先退出搜索，再按一次离开页面', (tester) async {
    final controller = TagPickerController(
      config: const TagPickerConfig(commit: TagPickerCommit.live, isPool: true),
    );
    addTearDown(controller.dispose);
    var calls = 0;
    await pushPage(
      tester,
      TagPickerPanel(
        controller: controller,
        title: '收藏的标签',
        onBack: () {
          calls++;
          if (calls < 20) AppService.tryPop();
        },
        backLeavesRoute: true,
      ),
    );

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pumpAndSettle();
    AppService.tryPop();
    await tester.pumpAndSettle();
    expect(find.text('abc'), findsNothing);
    expect(find.byType(TagPickerPanel), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.byType(TagPickerPanel), findsNothing);
    expect(calls, 1);
  });
}
