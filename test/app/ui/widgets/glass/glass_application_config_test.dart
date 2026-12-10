import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:i_iwara/app/models/glass_appearance_settings.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_appearance_scope.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_tokens.dart';
import 'package:i_iwara/app/ui/widgets/glass/liquid_glass_material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart' as lgw;

void main() {
  setUp(() => glassAppearance.value = GlassAppearanceSettings.defaults);
  tearDown(() => glassAppearance.value = GlassAppearanceSettings.defaults);

  test('持久化参数兼容旧配置，并限制异常、非有限和越界数值', () {
    expect(
      GlassAppearanceSettings.fromMap(null).toMap(),
      GlassAppearanceSettings.defaults.toMap(),
    );
    final settings = GlassAppearanceSettings.fromMap({
      'quality': 'unknown',
      'opacity': 4,
      'blur': double.nan,
      'thickness': -1,
      'refractiveIndex': double.infinity,
      'shadows': 'false',
      // 旧配置里残留的菜单面板参数（已删）：读取时忽略，不报错。
      'panelBlur': 100,
    });
    expect(settings.quality, GlassQualityPreference.premium);
    expect(settings.nav.opacity, 0.8);
    expect(settings.nav.blur, GlassMaterialParams.defaults.blur);
    expect(settings.nav.thickness, 0);
    expect(settings.nav.refractiveIndex, 1.2);
    expect(settings.nav.shadows, isTrue);
    // 没有 menu 子表的旧配置：菜单沿用导航参数，模糊取菜单出厂值。
    expect(settings.menu.opacity, settings.nav.opacity);
    expect(settings.menu.blur, GlassMaterialParams.menuDefaults.blur);
    expect(settings.toMap().containsKey('panelBlur'), isFalse);
    final changed = settings
        .withQuality(GlassQualityPreference.premium)
        .withValue(GlassTarget.nav, 'blur', 3.5)
        .withValue(GlassTarget.menu, 'blur', 8);
    expect(changed.nav.blur, 3.5);
    expect(changed.menu.blur, 8);
    expect(
      GlassAppearanceSettings.fromMap(changed.toMap()).toMap(),
      changed.toMap(),
    );
  });

  test('用户参数传入真实 shader，底色更实且投影可关闭', () {
    final cs = ColorScheme.fromSeed(seedColor: Colors.blue);
    expect(GlassTokens.widgetsTint(cs).a, closeTo(0.34, 0.001));
    glassAppearance.value = const GlassAppearanceSettings(
      nav: GlassMaterialParams(
        blur: 3,
        opacity: 0.4,
        thickness: 30,
        refractiveIndex: 1.6,
        lightIntensity: 0.8,
        saturation: 1.1,
        chromaticAberration: 0.02,
        shadows: false,
      ),
    );
    final actual = GlassTokens.widgetsGlass(
      cs,
      tint: GlassTokens.widgetsTint(cs),
    );
    expect(actual.blur, 3);
    expect(actual.glassColor.a, closeTo(0.4, 0.001));
    expect(actual.thickness, 30);
    expect(actual.refractiveIndex, 1.6);
    expect(actual.lightIntensity, 0.8);
    expect(actual.saturation, 1.1);
    expect(actual.chromaticAberration, 0.02);
    expect(actual.shadow, isEmpty);
    // ⛔ 这里还断言过 `GlassTokens.liquidTint` / `liquidBlur`（已删的
    // liquid_glass_easy 档的面板底色与模糊）。面板现在和 chrome 同走
    // widgets 档，上面那组 `actual.*` 已经把面板参数覆盖到了。
  });

  testWidgets('切换固定画质和参数保留 Navigator 与当前路由', (tester) async {
    lgw.GlassQuality? effective;
    await tester.pumpWidget(
      wrapLiquidGlassApplication(
        child: MaterialApp(
          home: Builder(
            builder: (context) {
              effective = chromeGlassQuality(context);
              return const Text('home');
            },
          ),
        ),
      ),
    );
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(
      MaterialPageRoute<void>(
        builder: (context) => Builder(
          builder: (context) {
            effective = chromeGlassQuality(context);
            return const Text('retained route');
          },
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    for (final preference in [
      GlassQualityPreference.standard,
      GlassQualityPreference.premium,
    ]) {
      glassAppearance.value = GlassAppearanceSettings(
        quality: preference,
        nav: const GlassMaterialParams(opacity: 0.4),
      );
      await tester.pump();
      expect(
        tester.state<NavigatorState>(find.byType(Navigator)),
        same(navigator),
      );
      expect(find.text('retained route'), findsOneWidget);
      expect(
        effective,
        preference == GlassQualityPreference.standard
            ? lgw.GlassQuality.standard
            : lgw.GlassQuality.premium,
      );
      final scope = tester.widget<lgw.GlassAdaptiveScope>(
        find.byType(lgw.GlassAdaptiveScope),
      );
      expect(scope.minQuality, effective);
      expect(scope.maxQuality, effective);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('Material 明暗优先于系统明暗', (tester) async {
    Brightness? resolved;
    await tester.pumpWidget(
      wrapLiquidGlassApplication(
        adaptiveQuality: false,
        child: MaterialApp(
          theme: ThemeData.light(),
          home: MediaQuery(
            data: const MediaQueryData(platformBrightness: Brightness.dark),
            child: Builder(
              builder: (context) {
                resolved = lgw.GlassTheme.brightnessOf(context);
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
    expect(resolved, Brightness.light);
  });

  testWidgets('高刷屏按 120Hz 配置预算而非库的 60Hz 默认值', (tester) async {
    tester.view.display.refreshRate = 120;
    addTearDown(tester.view.display.resetRefreshRate);
    await tester.pumpWidget(
      wrapLiquidGlassApplication(child: const MaterialApp(home: SizedBox())),
    );
    final scope = tester.widget<lgw.GlassAdaptiveScope>(
      find.byType(lgw.GlassAdaptiveScope),
    );
    expect(scope.targetFrameMs * 1.5, lessThanOrEqualTo(1000 / 120));
    // 出厂画质是固定完整折射，自适应窗口收在 premium。
    expect(scope.minQuality, lgw.GlassQuality.premium);
    expect(scope.warmupPremiumThresholdMs, scope.targetFrameMs * 1.5);
  });

  for (final quality in [lgw.GlassQuality.standard, lgw.GlassQuality.minimal]) {
    testWidgets('降到 $quality 时融合层和低层玻璃一起降档', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: lgw.GlassAdaptiveScope(
            minQuality: quality,
            maxQuality: quality,
            initialQuality: quality,
            child: LiquidGlassScope(
              backend: GlassBackend.liquidWidgets,
              child: GlassBlendGroup(
                child: const Center(
                  child: GlassSurface(width: 120, child: Text('glass')),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(lgw.AdaptiveLiquidGlassLayer), findsNothing);
      final glass = tester.widget<lgw.AdaptiveGlass>(
        find.byType(lgw.AdaptiveGlass),
      );
      expect(glass.quality, quality);
      expect(glass.useOwnLayer, isTrue);
      expect(tester.takeException(), isNull);
    });
  }

  test('液态档出厂值：保留折射与投影，独立模糊 0.5', () {
    final cs = ColorScheme.fromSeed(seedColor: Colors.blue);
    final settings = GlassTokens.widgetsGlass(
      cs,
      tint: GlassTokens.widgetsTint(cs),
    );
    expect(
      GlassAppearanceSettings.defaults.quality,
      GlassQualityPreference.premium,
    );
    expect(settings.blur, 0.5);
    expect(settings.thickness, greaterThan(0));
    expect(settings.shadow, isNotEmpty);
  });
}
