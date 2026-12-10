/// Persisted material parameters, independent of either rendering package.
enum GlassQualityPreference { standard, premium }

/// 玻璃参数要应用到哪一类玻璃。
///
/// 导航（顶栏胶囊、按钮、底栏）和弹出菜单（`showGlassMenu` 那一族）各存一整套
/// 参数（2026-12-10 用户要求：两边全部分开，不只是模糊）。
enum GlassTarget { nav, menu }

/// 一套玻璃材质参数。导航和菜单各持一份，见 [GlassAppearanceSettings]。
class GlassMaterialParams {
  // 出厂值：完整折射 + 34% 底色（2026-10-17 用户定）+ 0.5 模糊
  // （2026-11-21 用户改，原为 3.5）。
  // 只影响没存过这份配置的人；已存的配置里有的字段照旧用存下的值。
  const GlassMaterialParams({
    this.opacity = 0.34,
    this.blur = 0.5,
    this.thickness = 20,
    this.refractiveIndex = 1.2,
    this.lightIntensity = 0.5,
    this.saturation = 1.5,
    this.chromaticAberration = 0.01,
    this.shadows = true,
  });

  static const defaults = GlassMaterialParams();

  /// 菜单的出厂值：比导航多模糊一些（2.5，2026-12-10 用户定）——菜单压在
  /// 正文上，要读字。
  static const menuDefaults = GlassMaterialParams(blur: 2.5);

  final double opacity, blur, thickness, refractiveIndex;
  final double lightIntensity, saturation, chromaticAberration;
  final bool shadows;

  /// 从存档读。缺的、非法的字段取 [fallback] 里的值。
  factory GlassMaterialParams.fromMap(
    dynamic value, {
    GlassMaterialParams fallback = defaults,
  }) {
    final map = value is Map ? value : const <String, dynamic>{};
    double number(String key, double fallback, double min, double max) {
      final raw = map[key];
      return raw is num && raw.isFinite
          ? raw.toDouble().clamp(min, max)
          : fallback;
    }

    return GlassMaterialParams(
      opacity: number('opacity', fallback.opacity, 0, 0.8),
      blur: number('blur', fallback.blur, 0, 12),
      thickness: number('thickness', fallback.thickness, 0, 40),
      refractiveIndex: number(
        'refractiveIndex',
        fallback.refractiveIndex,
        1,
        2,
      ),
      lightIntensity: number('lightIntensity', fallback.lightIntensity, 0, 2),
      saturation: number('saturation', fallback.saturation, 0, 2),
      chromaticAberration: number(
        'chromaticAberration',
        fallback.chromaticAberration,
        0,
        0.03,
      ),
      shadows: map['shadows'] is bool
          ? map['shadows'] as bool
          : fallback.shadows,
    );
  }

  Map<String, dynamic> toMap() => {
    'opacity': opacity,
    'blur': blur,
    'thickness': thickness,
    'refractiveIndex': refractiveIndex,
    'lightIntensity': lightIntensity,
    'saturation': saturation,
    'chromaticAberration': chromaticAberration,
    'shadows': shadows,
  };

  GlassMaterialParams withValue(String key, dynamic value) =>
      GlassMaterialParams.fromMap({...toMap(), key: value}, fallback: this);
}

class GlassAppearanceSettings {
  const GlassAppearanceSettings({
    this.quality = GlassQualityPreference.premium,
    this.nav = GlassMaterialParams.defaults,
    this.menu = GlassMaterialParams.menuDefaults,
  });

  static const defaults = GlassAppearanceSettings();

  /// 画质档对导航和菜单同时生效。
  final GlassQualityPreference quality;
  final GlassMaterialParams nav;
  final GlassMaterialParams menu;

  // 以前还有 panelOpacity / panelBlur（菜单面板参数），是给已删掉的
  // liquid_glass_easy 透镜渲染器用的，换成 liquid_glass_widgets 后再没有消费
  // 方，2026-11-21 删除。存过的配置里多出来的这两个键 fromMap 不读，下次保存
  // 时自然丢掉。

  GlassMaterialParams params(GlassTarget target) => switch (target) {
    GlassTarget.nav => nav,
    GlassTarget.menu => menu,
  };

  /// 存档格式：导航参数仍放在顶层（与只有一套参数时的旧配置同形，旧版本读新
  /// 配置也不出错），菜单参数放在 `menu` 子表里。
  ///
  /// 没有 `menu` 的旧配置：菜单沿用导航参数（那时一套参数同时管两边），只有
  /// 模糊取菜单的出厂值 2.5。
  factory GlassAppearanceSettings.fromMap(dynamic value) {
    final map = value is Map ? value : const <String, dynamic>{};
    final nav = GlassMaterialParams.fromMap(map);
    return GlassAppearanceSettings(
      quality: GlassQualityPreference.values.firstWhere(
        (quality) => quality.name == map['quality'],
        orElse: () => defaults.quality,
      ),
      nav: nav,
      menu: GlassMaterialParams.fromMap(
        map['menu'],
        fallback: nav.withValue('blur', GlassMaterialParams.menuDefaults.blur),
      ),
    );
  }

  Map<String, dynamic> toMap() => {
    'quality': quality.name,
    ...nav.toMap(),
    'menu': menu.toMap(),
  };

  GlassAppearanceSettings withQuality(GlassQualityPreference quality) =>
      GlassAppearanceSettings(quality: quality, nav: nav, menu: menu);

  GlassAppearanceSettings withValue(
    GlassTarget target,
    String key,
    dynamic value,
  ) => GlassAppearanceSettings(
    quality: quality,
    nav: target == GlassTarget.nav ? nav.withValue(key, value) : nav,
    menu: target == GlassTarget.menu ? menu.withValue(key, value) : menu,
  );

  /// 只把 [target] 那一套恢复出厂值。
  GlassAppearanceSettings reset(GlassTarget target) => GlassAppearanceSettings(
    quality: quality,
    nav: target == GlassTarget.nav ? GlassMaterialParams.defaults : nav,
    menu: target == GlassTarget.menu ? GlassMaterialParams.menuDefaults : menu,
  );
}
