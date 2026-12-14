import 'dart:convert';
import 'dart:developer' as developer;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/motion/stacked_bottom_sheet.dart';
import 'package:i_iwara/app/utils/show_app_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// 真机手势实测入口，只编进 `--dart-define=GLASS_PERF=1` 的基准包。
///
/// iOS 真机没有 `adb input` 那样的外部触摸通道；这里直接往手势系统里喂触摸事件，
/// 并且**分步**喂（按下 / 移动 / 松手各一条），中间可以停住截图看跟手状态。
///
/// 坐标一律用占屏比例。
void registerGestureBench() {
  void on(
    String name,
    Future<Map<String, Object?>> Function(Map<String, String>) body,
  ) {
    developer.registerExtension('ext.gesture.$name', (method, params) async {
      try {
        return developer.ServiceExtensionResponse.result(
          jsonEncode(await body(params)),
        );
      } catch (e, s) {
        return developer.ServiceExtensionResponse.error(
          developer.ServiceExtensionResponse.extensionError,
          '$e\n$s',
        );
      }
    });
  }

  final Map<int, Offset> down = <int, Offset>{};

  RenderView view() => RendererBinding.instance.renderViews.first;
  Duration now() =>
      Duration(microseconds: DateTime.now().microsecondsSinceEpoch);
  double arg(Map<String, String> p, String key, double fallback) =>
      double.tryParse(p[key] ?? '') ?? fallback;

  void press(int id, Offset at) {
    down[id] = at;
    GestureBinding.instance.handlePointerEvent(
      PointerDownEvent(pointer: 5000 + id, position: at, timeStamp: now()),
    );
  }

  Future<void> move(int id, Offset by, int ms) async {
    final int steps = (ms / 8).ceil().clamp(1, 400);
    for (int i = 0; i < steps; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 8));
      final Offset delta = by / steps.toDouble();
      final Offset at = down[id] = down[id]! + delta;
      GestureBinding.instance.handlePointerEvent(
        PointerMoveEvent(
          pointer: 5000 + id,
          position: at,
          delta: delta,
          timeStamp: now(),
        ),
      );
    }
  }

  void release(int id) {
    final Offset at = down.remove(id)!;
    GestureBinding.instance.handlePointerEvent(
      PointerUpEvent(pointer: 5000 + id, position: at, timeStamp: now()),
    );
  }

  on('down', (p) async {
    final Size s = view().size;
    press(
      arg(p, 'id', 0).toInt(),
      Offset(s.width * arg(p, 'x', .5), s.height * arg(p, 'y', .5)),
    );
    return {};
  });
  on('move', (p) async {
    final Size s = view().size;
    await move(
      arg(p, 'id', 0).toInt(),
      Offset(s.width * arg(p, 'dx', 0), s.height * arg(p, 'dy', 0)),
      arg(p, 'ms', 160).toInt(),
    );
    return {};
  });
  on('up', (p) async {
    release(arg(p, 'id', 0).toInt());
    return {};
  });
  on('back', (p) async {
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    await WidgetsBinding.instance.handlePopRoute();
    return {};
  });

  // 屏幕上看得见的文字与它们的位置；带 tap 时点第一个命中的。
  on('texts', (p) async {
    final Rect screen = Offset.zero & view().size;
    final String? tap = p['tap'];
    final List<String> out = <String>[];
    Offset? target;
    void visit(RenderObject node) {
      if (node is RenderParagraph && node.hasSize) {
        final Rect logical = MatrixUtils.transformRect(
          node.getTransformTo(null),
          Offset.zero & node.size,
        );
        if (logical.overlaps(screen)) {
          final String text = node.text.toPlainText();
          if (tap != null && text.contains(tap)) target = logical.center;
          out.add(
            '${logical.left.round()},${logical.top.round()} '
            '${logical.width.round()}x${logical.height.round()} '
            '${text.length > 40 ? text.substring(0, 40) : text}',
          );
        }
      }
      node.visitChildrenForSemantics(visit);
    }

    visit(view());
    if (tap != null && target != null) {
      press(99, target!);
      await Future<void>.delayed(const Duration(milliseconds: 60));
      release(99);
    }
    return {'size': '${screen.size}', 'tapped': '$target', 'texts': out};
  });

  on('shot', (p) async {
    // ignore: invalid_use_of_protected_member
    final OffsetLayer layer = view().layer! as OffsetLayer;
    final ui.Image image = await layer.toImage(
      Offset.zero & view().flutterView.physicalSize,
      pixelRatio: arg(p, 'scale', .34),
    );
    final ByteData? png = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    image.dispose();
    return {'png': base64Encode(png!.buffer.asUint8List())};
  });

  // 叠层 / 弹窗样例：真实页面里要登录才能走到多层弹层，这里直接开。
  on('open', (p) async {
    final BuildContext context = benchNavigatorContext()!;
    final double height = view().size.height * arg(p, 'h', .5);
    final String name = p['name'] ?? 'sample';
    switch (p['kind']) {
      case 'dialog':
        showAppDialog<void>(
          Dialog(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Text('$name dialog'),
            ),
          ),
        );
      case 'draggable':
        showGlassDraggableBottomSheet<void>(
          context: context,
          builder: (_) => GlassDraggableBottomSheet(
            builder: (_, controller) => ListView.builder(
              controller: controller,
              itemCount: 40,
              itemBuilder: (_, i) => ListTile(title: Text('$name $i')),
            ),
          ),
        );
      default:
        showStackedBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => SizedBox(
            height: height,
            width: double.infinity,
            child: Center(child: Text(name)),
          ),
        );
    }
    return {};
  });
}

BuildContext? benchNavigatorContext() {
  NavigatorState? found;
  void visit(Element e) {
    if (found != null) return;
    if (e is StatefulElement && e.state is NavigatorState) {
      found = e.state as NavigatorState;
      return;
    }
    e.visitChildren(visit);
  }

  WidgetsBinding.instance.rootElement?.visitChildren(visit);
  return found?.overlay?.context;
}
