import 'dart:async';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import 'package:i_iwara/utils/logger_utils.dart';

import 'ambient_glow_params.dart';

/// 环境光的画布：前后两块小画布 + 一段分级淡入。
///
/// - 前画布 = 底色铺满，再在四周留边的格子里画一帧（模糊，满亮度）；
/// - 换帧时把「此刻看到的样子」直接当成后画布，再重画前画布，让它从 0 淡到 1
///   ——所以任何时候打断都不会跳；
/// - 每跳一级，把前画布按当前不透明度叠到后画布上，合成一张 [image]，显示的
///   只有这一张；
/// - 画布都只有 (帧宽 + 30) × (帧高 + 30)，放大、压暗、去色阶分层都是显示时由
///   着色器做的，见 [AmbientGlowPainter]。
///
/// ⛔ 淡化不用 AnimationController：Ticker 在跑就会逐 vsync 调度帧，而交叉淡化
/// 5 秒、换帧间隔也是 5 秒，播放期间它几乎一刻不停——整个应用会被拉到满刷新率
/// 出帧，可真正看得见的变化每秒只有 15 次（淡化的级数）。所以用一个按级距
/// 触发的 [Timer]，只在跳级时通知重绘。
class AmbientGlowCanvas extends ChangeNotifier {
  AmbientGlowCanvas() {
    unawaited(_loadShader());
  }

  /// 驱动阶梯淡化的定时器；null = 没有淡化在跑。
  Timer? _fadeTimer;
  final Stopwatch _fadeClock = Stopwatch();
  Duration _fadeDuration = Duration.zero;

  /// 这段淡化的级数。
  int _steps = 0;
  double _frontOpacity = 1;

  ui.Image? _back;
  ui.Image? _front;

  /// 前后画布按当前不透明度合成的结果，也就是屏幕上显示的那张。
  ui.Image? _image;

  /// 朝向标记，见着色器里的说明。跟画布同样来路、同时重做，图形上下文丢失后
  /// 也会跟着画布一起恢复。
  ui.Image? _marker;

  /// 画布尺寸（像素）。null = 还没有画布。
  Size? _canvasSize;

  ui.FragmentShader? _shader;
  bool _disposed = false;

  ui.Image? get image => _image;

  /// 用帧尺寸定画布尺寸。尺寸变了画布都清空，从底色重新淡入。
  void ensureFrameSize(Size frame) {
    final Size canvas = Size(
      frame.width + 2 * kAmbientCanvasPadding,
      frame.height + 2 * kAmbientCanvasPadding,
    );
    if (_canvasSize == canvas) return;
    _canvasSize = canvas;
    _stopFade();
    _replaceBack(null);
    _replaceFront(null);
    _replaceImage(null);
    notifyListeners();
  }

  /// 换上一帧（[frame] 为 null 时淡到纯底色）。
  ///
  /// 本方法不接管 [frame] 的所有权，调用方自己 dispose。
  void show(ui.Image? frame) {
    if (_disposed) return;
    final Size? canvas = _canvasSize;
    if (canvas == null) return;

    // 1. 此刻显示的那张（淡到一半就是半透明叠好的样子）成为后画布。
    _stopFade();
    _back?.dispose();
    _back = _image;
    _image = null;

    // 2. 重画前画布：填底 + 画帧。
    _replaceFront(_composeFront(canvas, frame));
    _replaceMarker(_composeMarker());

    // 3. 有帧走交叉淡化时长，清空走淡出时长；都分级推进。
    final Duration duration = frame != null
        ? kAmbientCrossfadeDuration
        : kAmbientFadeOutDuration;
    _steps = ambientTransitionSteps(duration);
    _fadeDuration = duration;
    _frontOpacity = 0;
    if (_steps <= 0) {
      _frontOpacity = 1;
    } else {
      _fadeClock
        ..reset()
        ..start();
      _fadeTimer = Timer.periodic(
        Duration(microseconds: duration.inMicroseconds ~/ _steps),
        (_) => _onFadeTick(),
      );
    }
    _replaceImage(_composeImage(canvas));
    notifyListeners();
  }

  void _onFadeTick() {
    final double t =
        _fadeClock.elapsedMicroseconds / _fadeDuration.inMicroseconds;
    // 分级：floor(t·n)/n，到终点取 1。
    final double stepped = t >= 1 ? 1.0 : (t * _steps).floorToDouble() / _steps;
    if (stepped >= 1) _stopFade();
    if (stepped == _frontOpacity) return;
    _frontOpacity = stepped;
    final Size? canvas = _canvasSize;
    if (canvas != null) _replaceImage(_composeImage(canvas));
    notifyListeners();
  }

  void _stopFade() {
    _fadeTimer?.cancel();
    _fadeTimer = null;
    _fadeClock.stop();
  }

  /// 后画布 + 按当前不透明度叠上去的前画布。
  ui.Image _composeImage(Size canvas) {
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas c = Canvas(recorder);
    final ui.Image? back = _back;
    if (back != null) {
      c.drawImage(back, Offset.zero, Paint());
    }
    final ui.Image? front = _front;
    if (front != null && _frontOpacity > 0) {
      c.drawImage(
        front,
        Offset.zero,
        Paint()..color = Color.fromRGBO(0, 0, 0, _frontOpacity),
      );
    }
    return _finish(recorder, canvas);
  }

  ui.Image _composeFront(Size canvas, ui.Image? frame) {
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas c = Canvas(recorder);
    // 整块填底（不模糊）。
    c.drawRect(
      Offset.zero & canvas,
      Paint()..color = const Color(kAmbientFillColor),
    );
    if (frame != null) {
      // 帧画进四周留边的格子，整层模糊后叠到底色上。模糊时画布外按透明处理
      // （decal），边缘才会柔和地衰减到底色。这里存满亮度，压暗留到显示时。
      final Rect cell = Rect.fromLTWH(
        kAmbientCanvasPadding,
        kAmbientCanvasPadding,
        canvas.width - 2 * kAmbientCanvasPadding,
        canvas.height - 2 * kAmbientCanvasPadding,
      );
      c.saveLayer(
        Offset.zero & canvas,
        Paint()
          ..imageFilter = ui.ImageFilter.blur(
            sigmaX: kAmbientBlurSigma,
            sigmaY: kAmbientBlurSigma,
            tileMode: TileMode.decal,
          ),
      );
      c.drawImageRect(
        frame,
        Offset.zero & Size(frame.width.toDouble(), frame.height.toDouble()),
        cell,
        Paint()..filterQuality = FilterQuality.low,
      );
      c.restore();
    }
    return _finish(recorder, canvas);
  }

  ui.Image _composeMarker() {
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas(recorder)
      ..drawRect(
        const Rect.fromLTWH(0, 0, 1, 1),
        Paint()..color = const Color(0xFFFF0000),
      )
      ..drawRect(
        const Rect.fromLTWH(0, 1, 1, 1),
        Paint()..color = const Color(0xFF00FF00),
      );
    final ui.Picture picture = recorder.endRecording();
    final ui.Image image = picture.toImageSync(1, 2);
    picture.dispose();
    return image;
  }

  ui.Image _finish(ui.PictureRecorder recorder, Size canvas) {
    final ui.Picture picture = recorder.endRecording();
    final ui.Image image = picture.toImageSync(
      canvas.width.round(),
      canvas.height.round(),
    );
    picture.dispose();
    return image;
  }

  void _replaceBack(ui.Image? next) {
    _back?.dispose();
    _back = next;
  }

  void _replaceFront(ui.Image? next) {
    _front?.dispose();
    _front = next;
  }

  void _replaceImage(ui.Image? next) {
    _image?.dispose();
    _image = next;
  }

  void _replaceMarker(ui.Image? next) {
    _marker?.dispose();
    _marker = next;
  }

  // ---- 显示用的着色器 ----

  static Future<ui.FragmentProgram?>? _program;

  static Future<ui.FragmentProgram?> _loadProgram() async {
    try {
      return await ui.FragmentProgram.fromAsset(
        'assets/shaders/ambient_glow.frag',
      );
    } catch (e) {
      LogUtils.w('环境光着色器加载失败，退回直接放大: $e', 'AmbientGlowCanvas');
      return null;
    }
  }

  Future<void> _loadShader() async {
    final ui.FragmentProgram? program = await (_program ??= _loadProgram());
    if (program == null || _disposed) return;
    _shader = program.fragmentShader();
    notifyListeners();
  }

  /// 把 [image] 铺到 [dst] 的着色器；着色器还没加载好（或加载失败）时是 null。
  ui.FragmentShader? shaderFor(Rect dst, double devicePixelRatio) {
    final ui.FragmentShader? shader = _shader;
    final ui.Image? image = _image;
    final ui.Image? marker = _marker;
    if (shader == null || image == null || marker == null) return null;
    shader
      ..setFloat(0, dst.left)
      ..setFloat(1, dst.top)
      ..setFloat(2, dst.width)
      ..setFloat(3, dst.height)
      ..setFloat(4, image.width.toDouble())
      ..setFloat(5, image.height.toDouble())
      ..setFloat(6, kAmbientGlowOpacity)
      ..setFloat(7, devicePixelRatio)
      // 平滑插值靠双线性取样合并取样次数，这里必须是 low。
      ..setImageSampler(0, image, filterQuality: FilterQuality.low)
      ..setImageSampler(1, marker);
    return shader;
  }

  @override
  void dispose() {
    _disposed = true;
    _stopFade();
    _replaceBack(null);
    _replaceFront(null);
    _replaceImage(null);
    _replaceMarker(null);
    _shader?.dispose();
    _shader = null;
    super.dispose();
  }
}

/// 显示画布：先算出视频在盒子里 contain 后的矩形，以中心放大
/// [kAmbientScaleX] × [kAmbientScaleY]，画布平滑拉伸进去，超出盒子的部分裁掉。
class AmbientGlowPainter extends CustomPainter {
  AmbientGlowPainter({
    required this.effect,
    required this.videoAspectRatio,
    required this.devicePixelRatio,
  }) : super(repaint: effect);

  final AmbientGlowCanvas effect;
  final double videoAspectRatio;
  final double devicePixelRatio;

  @override
  void paint(Canvas canvas, Size size) {
    final ui.Image? image = effect.image;
    if (image == null) return;
    if (size.isEmpty || !(videoAspectRatio > 0)) return;

    double w = size.height * videoAspectRatio;
    double h = size.height;
    if (w > size.width) {
      w = size.width;
      h = w / videoAspectRatio;
    }
    final Offset center = size.center(Offset.zero);
    final Rect dst = Rect.fromCenter(
      center: center,
      width: w * kAmbientScaleX,
      height: h * kAmbientScaleY,
    );
    final Rect visible = dst.intersect(Offset.zero & size);
    if (visible.isEmpty) return;

    final ui.FragmentShader? shader = effect.shaderFor(dst, devicePixelRatio);
    if (shader != null) {
      canvas.drawRect(visible, Paint()..shader = shader);
      return;
    }

    // 着色器不可用时直接双线性放大，亮度用颜色相乘压下来。
    final int level = (kAmbientGlowOpacity * 255).round();
    canvas.save();
    canvas.clipRect(visible);
    canvas.drawImageRect(
      image,
      Offset.zero & Size(image.width.toDouble(), image.height.toDouble()),
      dst,
      Paint()
        ..filterQuality = FilterQuality.low
        ..colorFilter = ColorFilter.mode(
          Color.fromARGB(255, level, level, level),
          BlendMode.modulate,
        ),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(AmbientGlowPainter oldDelegate) =>
      oldDelegate.effect != effect ||
      oldDelegate.videoAspectRatio != videoAspectRatio ||
      oldDelegate.devicePixelRatio != devicePixelRatio;
}
