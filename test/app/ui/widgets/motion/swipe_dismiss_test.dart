import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoPageTransitionsBuilder;
import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/ui/widgets/motion/stacked_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/motion/swipe_dismiss.dart';
import 'package:material_ui/material_ui.dart';

const Size _phone = Size(400, 800);

final GlobalKey<NavigatorState> _nav = GlobalKey<NavigatorState>();

Future<void> _pumpApp(WidgetTester tester, {Size size = _phone}) async {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      navigatorKey: _nav,
      theme: ThemeData(
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.iOS: SwipeBackPageTransitionsBuilder(
              CupertinoPageTransitionsBuilder(),
            ),
            TargetPlatform.android: SwipeBackPageTransitionsBuilder(
              FadeForwardsPageTransitionsBuilder(),
            ),
          },
        ),
      ),
      home: const Scaffold(body: Center(child: Text('home'))),
    ),
  );
}

Future<void> _push(WidgetTester tester, Widget body) async {
  _nav.currentState!.push<void>(
    MaterialPageRoute<void>(builder: (_) => Scaffold(body: body)),
  );
  await tester.pumpAndSettle();
}

/// 分步拖，停一下再松手（速度为零，只看距离）。
Future<void> _drag(WidgetTester tester, Offset from, double dx) async {
  final TestGesture g = await tester.startGesture(from);
  await _moveBy(tester, g, dx);
  await tester.pump(const Duration(milliseconds: 300));
  await g.up();
  await tester.pumpAndSettle();
}

Future<void> _moveBy(WidgetTester tester, TestGesture g, double dx) async {
  for (int i = 0; i < 10; i++) {
    await g.moveBy(Offset(dx / 10, 0));
    await tester.pump(const Duration(milliseconds: 16));
  }
}

Widget _pageBody() => ListView(
  children: [for (int i = 0; i < 40; i++) ListTile(title: Text('row $i'))],
);

const _platforms = TargetPlatformVariant(<TargetPlatform>{
  TargetPlatform.iOS,
  TargetPlatform.android,
});

void main() {
  testWidgets('页面：正中间右滑跟手返回，滑一点点会弹回', (tester) async {
    await _pumpApp(tester);
    await _push(tester, _pageBody());

    final TestGesture g = await tester.startGesture(const Offset(200, 400));
    await _moveBy(tester, g, 150);
    expect(tester.getTopLeft(find.text('row 0')).dx, greaterThan(100));
    await _moveBy(tester, g, -100);
    await tester.pump(const Duration(milliseconds: 300));
    await g.up();
    await tester.pumpAndSettle();
    expect(find.text('row 0'), findsOneWidget);
    expect(_nav.currentState!.userGestureInProgress, isFalse);

    await _drag(tester, const Offset(100, 400), 260);
    expect(find.text('row 0'), findsNothing);
    expect(find.text('home'), findsOneWidget);
    expect(_nav.currentState!.userGestureInProgress, isFalse);
  }, variant: _platforms);

  testWidgets('平板尺寸不响应', (tester) async {
    await _pumpApp(tester, size: const Size(900, 1200));
    await _push(tester, _pageBody());
    await _drag(tester, const Offset(300, 400), 500);
    expect(find.text('row 0'), findsOneWidget);
  }, variant: _platforms);

  testWidgets('TabBarView 中间页归翻页，第一页归返回', (tester) async {
    await _pumpApp(tester);
    await _push(
      tester,
      const DefaultTabController(
        length: 2,
        initialIndex: 1,
        child: TabBarView(
          children: [
            Center(child: Text('tab a')),
            Center(child: Text('tab b')),
          ],
        ),
      ),
    );
    await _drag(tester, const Offset(100, 400), 260);
    expect(find.text('tab a'), findsOneWidget, reason: '应翻到上一个 tab');

    await _drag(tester, const Offset(100, 400), 260);
    expect(find.text('home'), findsOneWidget);
    expect(find.text('tab a'), findsNothing);
  }, variant: _platforms);

  testWidgets('滚过的横向列表、Slider、自己吃横拖的区域都不被抢', (tester) async {
    await _pumpApp(tester);
    final ScrollController scroll = ScrollController(initialScrollOffset: 300);
    addTearDown(scroll.dispose);
    double slider = 0.1;
    double seek = 0;
    await _push(
      tester,
      StatefulBuilder(
        builder: (context, setState) => Column(
          children: [
            SizedBox(
              height: 100,
              child: ListView.builder(
                controller: scroll,
                scrollDirection: Axis.horizontal,
                itemCount: 30,
                itemBuilder: (_, i) => SizedBox(width: 100, child: Text('$i')),
              ),
            ),
            SizedBox(
              height: 100,
              child: HorizontalDragZone(
                child: Slider(
                  value: slider,
                  onChanged: (v) => setState(() => slider = v),
                ),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragUpdate: (d) => seek += d.delta.dx,
              child: const SizedBox(height: 100, width: 400),
            ),
            const Text('rest'),
          ],
        ),
      ),
    );

    await _drag(tester, const Offset(100, 50), 200);
    expect(scroll.offset, lessThan(200));
    await _drag(tester, const Offset(70, 150), 200);
    expect(slider, greaterThan(0.4));
    await _drag(tester, const Offset(100, 250), 200);
    expect(seek, greaterThan(100));
    expect(find.text('rest'), findsOneWidget);

    // 同一页的其余地方照样能滑走。
    await _drag(tester, const Offset(100, 600), 260);
    expect(find.text('rest'), findsNothing);
  }, variant: _platforms);

  testWidgets('PopScope 拦着时只问一次，不绕过', (tester) async {
    await _pumpApp(tester);
    int asked = 0;
    await _push(
      tester,
      PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) asked++;
        },
        child: _pageBody(),
      ),
    );
    await _drag(tester, const Offset(100, 400), 30);
    expect(asked, 0);
    await _drag(tester, const Offset(100, 400), 280);
    expect(asked, 1);
    expect(find.text('row 0'), findsOneWidget);
    expect(tester.getTopLeft(find.byType(ListView)).dx, 0);
    expect(_nav.currentState!.userGestureInProgress, isFalse);
  }, variant: _platforms);

  testWidgets('全屏播放那样被拦着的横拖区域，蹭左边缘也不触发返回', (tester) async {
    await _pumpApp(tester);
    int asked = 0;
    await _push(
      tester,
      PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) => asked++,
        child: const HorizontalDragZone(child: SizedBox.expand()),
      ),
    );
    await _drag(tester, const Offset(5, 400), 300);
    await _drag(tester, const Offset(100, 400), 280);
    expect(asked, 0);
  }, variant: _platforms);

  testWidgets('拖到一半落下第二根手指，页面不会卡住', (tester) async {
    await _pumpApp(tester);
    await _push(tester, _pageBody());
    final TestGesture first = await tester.startGesture(
      const Offset(100, 400),
      pointer: 11,
    );
    await _moveBy(tester, first, 120);
    final TestGesture second = await tester.startGesture(
      const Offset(350, 600),
      pointer: 12,
    );
    await _moveBy(tester, first, 120);
    await first.up();
    await tester.pumpAndSettle();
    await second.up();
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(_nav.currentState!.userGestureInProgress, isFalse);
  }, variant: _platforms);

  testWidgets('连续横滑：上一页刚露出来就能接着滑，不用等收尾动画', (tester) async {
    await _pumpApp(tester);
    await _push(tester, const Text('page 1'));
    await _push(tester, const Text('page 2'));
    await _push(tester, const Text('page 3'));
    for (int i = 0; i < 3; i++) {
      final TestGesture g = await tester.startGesture(const Offset(100, 400));
      await _moveBy(tester, g, 260);
      await g.up();
      await tester.pump(const Duration(milliseconds: 16));
    }
    await tester.pumpAndSettle();
    expect(find.text('home'), findsOneWidget);
    expect(find.textContaining('page'), findsNothing);
    expect(tester.getCenter(find.text('home')), const Offset(200, 400));
    expect(_nav.currentState!.userGestureInProgress, isFalse);
  }, variant: _platforms);

  testWidgets('滑走弹层后立刻能滑下面的弹层和页面', (tester) async {
    await _pumpApp(tester);
    await _push(tester, const Text('page'));
    for (final String name in ['a', 'b']) {
      showStackedBottomSheet<void>(
        context: _nav.currentContext!,
        builder: (_) =>
            SizedBox(height: 400, width: double.infinity, child: Text(name)),
      );
      await tester.pumpAndSettle();
    }
    for (int i = 0; i < 3; i++) {
      final double top = find.text('b').evaluate().isEmpty
          ? 0
          : tester.getTopLeft(find.text('b')).dy;
      final TestGesture g = await tester.startGesture(const Offset(100, 700));
      await _moveBy(tester, g, 260);
      await g.up();
      await tester.pump(const Duration(milliseconds: 16));
      await tester.pump(const Duration(milliseconds: 32));
      if (i == 0) {
        // 还在往右滑出，没有瞬间消失，也没有往下掉。
        expect(tester.getTopLeft(find.text('b')).dy, top);
      }
    }
    await tester.pumpAndSettle();
    expect(find.text('a'), findsNothing);
    expect(find.text('b'), findsNothing);
    expect(find.text('page'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  }, variant: _platforms);

  testWidgets('没滑过线正在弹回时，再滑能直接接住', (tester) async {
    await _pumpApp(tester);
    await _push(tester, _pageBody());
    await _push(tester, const Text('top'));
    final TestGesture g = await tester.startGesture(const Offset(100, 400));
    await _moveBy(tester, g, 120);
    await tester.pump(const Duration(milliseconds: 300));
    await g.up();
    await tester.pump(const Duration(milliseconds: 50));
    await _drag(tester, const Offset(100, 400), 260);
    expect(find.text('top'), findsNothing);
    expect(tester.getTopLeft(find.byType(ListView)).dx, 0);
    expect(_nav.currentState!.userGestureInProgress, isFalse);
  }, variant: _platforms);

  testWidgets('拖到一半又 push 了一页，手势会归还', (tester) async {
    await _pumpApp(tester);
    await _push(tester, _pageBody());
    final TestGesture g = await tester.startGesture(const Offset(100, 400));
    await _moveBy(tester, g, 120);
    await _push(tester, const Text('on top'));
    await g.up();
    await tester.pumpAndSettle();
    expect(_nav.currentState!.userGestureInProgress, isFalse);

    await _drag(tester, const Offset(100, 400), 260);
    expect(find.text('on top'), findsNothing);
    expect(tester.getTopLeft(find.text('row 0')).dx, lessThan(50));
  }, variant: _platforms);

  testWidgets('弹层叠层：下层缩小露边，拖动上层时跟手复原，横滑可关', (tester) async {
    await _pumpApp(tester);
    Future<void> open(String name, double height) async {
      showStackedBottomSheet<void>(
        context: _nav.currentContext!,
        isScrollControlled: true,
        builder: (_) => SizedBox(
          key: ValueKey<String>(name),
          height: height,
          width: double.infinity,
          child: Text(name),
        ),
      );
      await tester.pumpAndSettle();
    }

    Rect rect(String name) =>
        tester.getRect(find.byKey(ValueKey<String>(name)));

    await open('a', 400);
    final Rect rest = rect('a');
    await open('b', 400);
    await open('c', 500);
    expect(rect('c').width, 400);
    expect(rect('b').width, lessThan(400));
    expect(rect('a').width, lessThan(rect('b').width));
    expect(rect('b').top, lessThan(rect('c').top));
    expect(rect('a').top, lessThan(rect('b').top));

    // 往下拖最上面那张，下面两张同一帧跟着动。
    final Rect b0 = rect('b');
    final TestGesture g = await tester.startGesture(
      rect('c').topCenter + const Offset(0, 20),
    );
    for (int i = 0; i < 10; i++) {
      await g.moveBy(const Offset(0, 25));
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(rect('b').width, greaterThan(b0.width));
    await tester.pump(const Duration(milliseconds: 300));
    await g.up();
    await tester.pumpAndSettle();
    if (find.text('c').evaluate().isNotEmpty) {
      _nav.currentState!.pop();
      await tester.pumpAndSettle();
    }
    expect(rect('b').width, 400);

    // 横滑关掉第二张。
    await _drag(tester, const Offset(100, 700), 260);
    expect(find.text('b'), findsNothing);
    expect(rect('a'), rest);
    await _drag(tester, const Offset(100, 700), 260);
    expect(find.text('a'), findsNothing);
    expect(find.text('home'), findsOneWidget);
  }, variant: _platforms);

  testWidgets('不许点空白关闭的弹层也不许横滑关闭', (tester) async {
    await _pumpApp(tester);
    showStackedBottomSheet<void>(
      context: _nav.currentContext!,
      isDismissible: false,
      builder: (_) => const SizedBox(
        height: 300,
        width: double.infinity,
        child: Text('locked'),
      ),
    );
    await tester.pumpAndSettle();
    await _drag(tester, const Offset(100, 700), 260);
    expect(find.text('locked'), findsOneWidget);
  }, variant: _platforms);
}
