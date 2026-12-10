import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:i_iwara/app/models/download/download_task.model.dart';
import 'package:i_iwara/app/services/download_file_health.dart';
import 'package:i_iwara/app/services/download_service.dart';
import 'package:i_iwara/app/ui/pages/download/widgets/download_error_label.dart';
import 'package:i_iwara/app/ui/pages/download/widgets/download_scale.dart';
import 'package:i_iwara/app/ui/pages/download/widgets/download_task_actions.dart';
import 'package:i_iwara/app/ui/pages/local_media/widgets/local_container_card.dart';
import 'package:i_iwara/app/ui/widgets/motion/ios_motion.dart';
import 'package:i_iwara/app/ui/widgets/settled_opacity.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 下载卡片的两种形态。
///
/// - [row]：长条。进行中的任务永远用它；窄屏上已完成的也用它。
/// - [grid]：封面在上、文字在下的网格卡（[LocalCardShell]，与本机文件、线上
///   视频卡同一副外壳）。只给宽屏上的已完成历史用。
enum DownloadTileLayout { row, grid }

/// 列表页告诉子树两件事：这一片用哪种形态，长按一张卡做什么。
///
/// 卡片自己不看屏宽——同一宽度下进行中区是行、历史区是格，只有页面知道当下
/// 是哪一片。长按也由页面给：下载页的长按是「进多选」，而 [LocalCardShell]
/// 默认的长按是开菜单，不从这里覆盖就会被卡片自己的 InkWell 抢走。
class DownloadTileLayoutScope extends InheritedWidget {
  const DownloadTileLayoutScope({
    super.key,
    required this.layout,
    this.onLongPress,
    required super.child,
  });

  final DownloadTileLayout layout;
  final ValueChanged<DownloadTask>? onLongPress;

  static DownloadTileLayoutScope? _of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<DownloadTileLayoutScope>();

  static DownloadTileLayout of(BuildContext context) =>
      _of(context)?.layout ?? DownloadTileLayout.row;

  @override
  bool updateShouldNotify(DownloadTileLayoutScope oldWidget) =>
      layout != oldWidget.layout || onLongPress != oldWidget.onLongPress;
}

/// 刚下完、还留在进行中区「谢幕」的那张卡（页面包在它外面）。
///
/// 任务一完成，Store 就把它移出活跃区；页面把它多留约一秒：环走满 → 对勾 →
/// 收起，再出现在历史区顶上——让人看见「它下完了、去了哪」。这期间卡片按
/// 进行中的长条画，封面中央换成对勾。
///
/// 进行中区的每张卡外面**都**包一层（不谢幕时 [checkShown] 为 null）：开始谢幕
/// 时外层结构不变，卡片不会重建，进度环才能接着从当前进度走满。
class DownloadTileCelebration extends InheritedWidget {
  const DownloadTileCelebration({
    super.key,
    required this.checkShown,
    required super.child,
  });

  /// null：没在谢幕；false：环正在走满；true：对勾已经弹出来。
  final bool? checkShown;

  /// 只在谢幕中返回非 null。
  static DownloadTileCelebration? maybeOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<DownloadTileCelebration>();
    return scope?.checkShown == null ? null : scope;
  }

  @override
  bool updateShouldNotify(DownloadTileCelebration oldWidget) =>
      checkShown != oldWidget.checkShown;
}

/// 卡片说明行里的作者。
class DownloadTileAuthor {
  const DownloadTileAuthor({required this.name, this.onTap});

  final String name;
  final VoidCallback? onTap;
}

/// 进度按什么计：视频 / 文件是字节，图库是张数（图库任务的
/// `downloadedBytes / totalBytes` 存的就是张数）。
enum DownloadProgressUnit { bytes, images }

/// 视频 / 图库 / 其他三类下载共用的卡片骨架。
///
/// # 长条卡回答什么
///
/// 进行中：「这是哪条、到哪了、点哪暂停」。封面贴着卡片左沿、上下顶满，
/// **封面本身就是主操作**——中间一枚圆钮，外圈就是进度环，点封面即暂停 / 继续 /
/// 重试。右侧因此不再有按钮列，标题能完整摆两行；状态只剩一行字（数字等宽），
/// 只有失败才着错误色。
///
/// 已完成：「这是哪部、谁的」。封面上是时长 / 张数胶囊，说明行是作者（可点）加
/// 一小段补充（大小），点整张卡即打开。
///
/// # 删掉了什么
///
/// 状态胶囊（分区头已说明状态）、作者头像、封面上的清晰度角标、底边 3px 进度条、
/// 图库封面上的黑色蒙层圆环、已完成卡上的播放钮、手机上图库卡那块空占位、窄屏
/// 另起的一套两行状态写法。三类卡各写一份的主操作钮与状态文案也收回到这里。
class DownloadTaskTile extends StatefulWidget {
  const DownloadTaskTile({
    super.key,
    required this.task,
    required this.cover,
    required this.title,
    this.titleIcon,
    this.author,
    this.completedMeta,
    this.coverBadges = const [],
    this.progressUnit = DownloadProgressUnit.bytes,
    this.onTap,
    this.handlers = const DownloadTaskActionHandlers(),
  });

  final DownloadTask task;

  /// 封面本体，铺满封面区。
  final Widget cover;

  /// 已完成时叠在封面角上的小胶囊（时长、张数、扩展名），各自带好
  /// [Positioned]。进行中不画——那时封面中央是操作钮，角上再挂东西就乱了。
  final List<Widget> coverBadges;

  final String title;

  /// 标题前的种类图标（图库）。
  final IconData? titleIcon;

  final DownloadTileAuthor? author;

  /// 已完成时说明行作者后面那一小段（大小）。
  final String? completedMeta;

  final DownloadProgressUnit progressUnit;

  final VoidCallback? onTap;
  final DownloadTaskActionHandlers handlers;

  /// 与 [LocalCardShell] 同一个圆角：选择态叠层按它描边。
  static const double radius = LocalCardShell.radius;

  /// 格形态每格有多高（交给网格的 `mainAxisExtent`）。
  static double gridExtentFor(BuildContext context, double cellWidth) =>
      LocalCardShell.extentFor(context, cellWidth);

  @override
  State<DownloadTaskTile> createState() => _DownloadTaskTileState();
}

class _DownloadTaskTileState extends State<DownloadTaskTile> {
  DownloadTask get task => widget.task;

  bool get _isDesktop =>
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux;

  void _openMenuAt(TapUpDetails details) => showDownloadTaskMenu(
    context,
    task,
    globalPosition: details.globalPosition,
    handlers: widget.handlers,
  );

  VoidCallback? _longPress(BuildContext context) {
    final onLongPress = DownloadTileLayoutScope._of(context)?.onLongPress;
    return onLongPress == null ? null : () => onLongPress(task);
  }

  @override
  Widget build(BuildContext context) {
    // 谢幕中的卡永远在进行中区，按长条画。
    final grid =
        DownloadTileCelebration.maybeOf(context) == null &&
        DownloadTileLayoutScope.of(context) == DownloadTileLayout.grid;
    final body = grid ? _buildGrid(context) : _buildRow(context);
    return RepaintBoundary(
      child: GestureDetector(
        onSecondaryTapUp: _isDesktop ? _openMenuAt : null,
        child: body,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 长条
  // ---------------------------------------------------------------------------

  /// 长条的高：16:9 封面与「两行标题 + 一行状态」取高的那个。封面宽度固定，
  /// 文字一撑高，封面就按 cover 裁得更方一点，不会把卡片挤变形。
  static double _rowHeight(BuildContext context, double coverWidth) {
    final text =
        _rowPad.vertical +
        LocalCardText.titleExtent(context) +
        _rowGap +
        LocalCardText.metaExtent(context);
    return math.max(coverWidth * 9 / 16, text).ceilToDouble();
  }

  static const EdgeInsetsDirectional _rowPad = EdgeInsetsDirectional.fromSTEB(
    12,
    9,
    0,
    9,
  );
  static const double _rowGap = 4;

  Widget _buildRow(BuildContext context) {
    final theme = Theme.of(context);
    final scale = DownloadUiScale.of(context);
    final narrow = MediaQuery.sizeOf(context).width < 600;
    final coverWidth = (narrow ? 118.0 : 132.0) * scale;
    // 连续圆角（超椭圆）：iOS 的圆角，曲率在直边与圆弧之间是渐变的。
    final shape = RoundedSuperellipseBorder(
      borderRadius: const BorderRadius.all(
        Radius.circular(LocalCardShell.radius),
      ),
      side: BorderSide(
        color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
      ),
    );

    // 按压：整张卡用弹簧缩一点、压暗一点，松手带回弹（不用 Material 水波纹）。
    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: shape,
        shadows: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: PressScale(
        onTap: widget.onTap,
        onLongPress: _longPress(context),
        builder: (context, press) => Transform.scale(
          scale: 1 - 0.025 * press,
          child: Material(
            color: theme.colorScheme.surface,
            clipBehavior: Clip.antiAlias,
            shape: shape,
            child: Stack(
              children: [
                _buildRowBody(context, coverWidth, scale),
                if (press > 0)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: ColoredBox(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.06 * press.clamp(0.0, 1.0),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRowBody(BuildContext context, double coverWidth, double scale) {
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 2,
      child: Builder(
        builder: (context) => SizedBox(
          height: _rowHeight(context, coverWidth),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(width: coverWidth, child: _buildRowCover(context)),
              Expanded(
                child: Padding(
                  padding: _rowPad,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: LocalCardText.titleExtent(context),
                        child: _DownloadTitle(
                          title: widget.title,
                          icon: widget.titleIcon,
                        ),
                      ),
                      _buildMeta(context),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 2 * scale, right: 2),
                child: Align(
                  alignment: Alignment.topCenter,
                  // 按 ⋮ 时整张卡别跟着缩。
                  child: PressScaleClaim(
                    child: DownloadTaskMoreButton(
                      task: task,
                      handlers: widget.handlers,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 长条的封面：进行中是「封面 + 压暗 + 中央操作钮（外圈进度环）」，点封面
  /// 就是主操作；已完成是「封面 + 角标」，点它与点卡片一样是打开。
  Widget _buildRowCover(BuildContext context) {
    final celebration = DownloadTileCelebration.maybeOf(context);
    if (celebration != null) {
      return _ActiveCover(
        task: task,
        cover: widget.cover,
        checkShown: celebration.checkShown,
      );
    }
    if (task.status == DownloadStatus.completed) {
      return _CompletedCover(
        task: task,
        cover: widget.cover,
        badges: widget.coverBadges,
        compactMissing: true,
      );
    }
    return _ActiveCover(task: task, cover: widget.cover);
  }

  // ---------------------------------------------------------------------------
  // 格
  // ---------------------------------------------------------------------------

  Widget _buildGrid(BuildContext context) {
    return LocalCardShell(
      cover: _CompletedCover(
        task: task,
        cover: widget.cover,
        badges: widget.coverBadges,
        compactMissing: false,
      ),
      title: widget.title,
      titleIcon: widget.titleIcon,
      meta: _buildMeta(context),
      onTap: widget.onTap,
      onMenu: (anchorContext) =>
          showDownloadTaskMenu(anchorContext, task, handlers: widget.handlers),
      onLongPress: _longPress(context),
      continuousCorners: true,
    );
  }

  // ---------------------------------------------------------------------------
  // 说明行
  // ---------------------------------------------------------------------------

  /// 卡片上唯一一行小字。进行中报进度，已完成报出处；两种都只有一行。
  Widget _buildMeta(BuildContext context) {
    final celebration = DownloadTileCelebration.maybeOf(context);
    if (celebration != null) {
      final t = slang.Translations.of(context).download;
      return LocalCardText.metaText(
        context,
        celebration.checkShown == true
            ? [
                t.completed,
                if (task.totalBytes > 0 &&
                    widget.progressUnit == DownloadProgressUnit.bytes)
                  formatDownloadBytes(task.totalBytes),
              ].join(' · ')
            : '100%',
        color: Theme.of(context).colorScheme.primary,
      );
    }
    if (task.status == DownloadStatus.completed) {
      return _CompletedMeta(
        task: task,
        author: widget.author,
        extra: widget.completedMeta,
      );
    }
    if (task.status == DownloadStatus.failed) {
      return DownloadErrorLabel(task: task);
    }
    return Obx(() {
      DownloadService.to.getProgressTrigger(task.id).value;
      final theme = Theme.of(context);
      if (task.status == DownloadStatus.downloading) {
        return _RollingProgressLine(
          segments: _downloadingSegments(context, task, widget.progressUnit),
          color: theme.colorScheme.primary,
        );
      }
      return LocalCardText.metaText(
        context,
        _progressLine(context, task, widget.progressUnit),
      );
    });
  }
}

/// 进行中任务的那一行状态字。
///
/// - 下载中：`42% · 3.1 MB/s · 剩 1:04`（总大小未知时退成 `128 MB · 3.1 MB/s`）
/// - 暂停：`暂停中 · 120 MB / 300 MB`
/// - 等待：`等待中`
///
/// 图库按张数：`12 / 40 · 30%`。
String _progressLine(
  BuildContext context,
  DownloadTask task,
  DownloadProgressUnit unit,
) {
  final t = slang.Translations.of(context).download;
  final done = task.downloadedBytes;
  final total = task.totalBytes;
  final images = unit == DownloadProgressUnit.images;
  String amount(int v) => images ? '$v' : formatDownloadBytes(v);

  switch (task.status) {
    case DownloadStatus.pending:
      return t.waiting;
    case DownloadStatus.paused:
      final progress = total > 0
          ? '${amount(done)} / ${amount(total)}'
          : amount(done);
      return '${t.paused} · $progress';
    case DownloadStatus.downloading:
      return _downloadingSegments(
        context,
        task,
        unit,
      ).map((s) => s.text).join(' · ');
    case DownloadStatus.failed:
    case DownloadStatus.completed:
      return '';
  }
}

/// 下载中那一行拆成几段，每段各自逐位滚动（[_RollingProgressLine]）。
/// `id` 让「速度」那段在出现 / 消失时不会把「剩余时间」的数字错配过去。
List<({String id, String text, bool countsDown})> _downloadingSegments(
  BuildContext context,
  DownloadTask task,
  DownloadProgressUnit unit,
) {
  final t = slang.Translations.of(context).download;
  final done = task.downloadedBytes;
  final total = task.totalBytes;
  final percent = total > 0
      ? '${(done / total * 100).clamp(0, 100).floor()}%'
      : null;
  if (unit == DownloadProgressUnit.images) {
    return [
      (
        id: 'count',
        text: total > 0 ? '$done / $total' : '$done',
        countsDown: false,
      ),
      if (percent != null) (id: 'percent', text: percent, countsDown: false),
    ];
  }
  return [
    (
      id: 'percent',
      text: percent ?? formatDownloadBytes(done),
      countsDown: false,
    ),
    if (task.speed > 0)
      (
        id: 'speed',
        text: '${formatDownloadBytes(task.speed)}/s',
        countsDown: false,
      ),
    if (task.speed > 0 && total > done)
      (
        id: 'eta',
        text: t.remainingTime(
          time: _formatEta(((total - done) / task.speed).ceil()),
        ),
        countsDown: true,
      ),
  ];
}

/// 下载中的状态行：`42% · 3.1 MB/s · 剩 1:04`，数字逐位滚动。
class _RollingProgressLine extends StatelessWidget {
  const _RollingProgressLine({required this.segments, required this.color});

  final List<({String id, String text, bool countsDown})> segments;
  final Color color;

  static const _strut = StrutStyle(
    fontSize: 12,
    height: 1.4,
    forceStrutHeight: true,
  );

  @override
  Widget build(BuildContext context) {
    final style = LocalCardText.metaStyle(Theme.of(context), color: color);
    return SizedBox(
      height: LocalCardText.metaExtent(context),
      child: ClipRect(
        child: OverflowBox(
          alignment: AlignmentDirectional.centerStart,
          maxWidth: double.infinity,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < segments.length; i++) ...[
                if (i > 0) Text(' · ', style: style, strutStyle: _strut),
                RollingText(
                  segments[i].text,
                  key: ValueKey(segments[i].id),
                  style: style,
                  strutStyle: _strut,
                  countsDown: segments[i].countsDown,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

String _formatEta(int seconds) {
  String two(int v) => v.toString().padLeft(2, '0');
  final h = seconds ~/ 3600;
  final m = (seconds % 3600) ~/ 60;
  final s = seconds % 60;
  return h > 0 ? '$h:${two(m)}:${two(s)}' : '$m:${two(s)}';
}

/// 字节数的展示：≥10 取整，否则留一位小数（`3.1 MB`、`305 MB`）。
String formatDownloadBytes(num bytes) {
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var size = bytes.toDouble();
  var unit = 0;
  while (size >= 1024 && unit < units.length - 1) {
    size /= 1024;
    unit++;
  }
  final text = size >= 10 || unit == 0
      ? size.round().toString()
      : size.toStringAsFixed(1);
  return '$text ${units[unit]}';
}

/// 标题：与 [LocalCardText] 同一副字样（14 号 / 1.22 行高 / w700，恒两行）。
class _DownloadTitle extends StatelessWidget {
  const _DownloadTitle({required this.title, this.icon});

  final String title;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text.rich(
      TextSpan(
        children: [
          if (icon != null) ...[
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Icon(
                icon,
                size: 15,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const TextSpan(text: ' '),
          ],
          TextSpan(text: title),
        ],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      strutStyle: const StrutStyle(
        fontSize: 14,
        height: 1.22,
        forceStrutHeight: true,
      ),
      style: theme.textTheme.titleMedium?.copyWith(
        fontSize: 14,
        height: 1.22,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

/// 已完成卡的说明行：作者（可点进主页）· 补充。
///
/// 文件确认不在时整行换成错误色的「文件已不在」，可能还能找回的换成次要色的
/// 「暂时找不到」——不必点开才知道。可见即检查（[DownloadFileHealth.noteVisible]）
/// 挂在封面上，这里只读结果。
class _CompletedMeta extends StatelessWidget {
  const _CompletedMeta({required this.task, this.author, this.extra});

  final DownloadTask task;
  final DownloadTileAuthor? author;
  final String? extra;

  @override
  Widget build(BuildContext context) {
    // 没就绪时 Obx 里一个 Rx 都读不到，会报「improper use of GetX」。
    if (!DownloadFileHealth.isReady) return _normal(context);
    final health = DownloadFileHealth.to;
    return Obx(() {
      final state = health.stateOf(task.id);
      final t = slang.Translations.of(context).download.actions;
      final cs = Theme.of(context).colorScheme;
      final Widget child = switch (state) {
        DownloadFileState.missing => LocalCardText.metaText(
          context,
          t.fileMissing,
          color: cs.error,
        ),
        DownloadFileState.pending => LocalCardText.metaText(
          context,
          t.filePending,
        ),
        _ => _normal(context),
      };
      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.centerLeft,
          children: [...previous, ?current],
        ),
        child: KeyedSubtree(key: ValueKey(state), child: child),
      );
    });
  }

  Widget _normal(BuildContext context) {
    final name = author?.name ?? '';
    final tail = extra;
    final parts = [
      if (name.isNotEmpty) name,
      if (tail != null && tail.isNotEmpty) tail,
    ];
    final text = LocalCardText.metaText(context, parts.join(' · '));
    final onTap = author?.onTap;
    if (onTap == null || name.isEmpty) return text;
    return Align(
      alignment: Alignment.centerLeft,
      child: PressScaleClaim(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(onTap: onTap, child: text),
        ),
      ),
    );
  }
}

/// 已完成的封面：封面 + 角标，文件确认不在时褪成灰并挂一枚「文件已不在」。
class _CompletedCover extends StatelessWidget {
  const _CompletedCover({
    required this.task,
    required this.cover,
    required this.badges,
    required this.compactMissing,
  });

  final DownloadTask task;
  final Widget cover;
  final List<Widget> badges;

  /// 长条的封面窄，失效标记只画图标（说明行已经写着「文件已不在」）。
  final bool compactMissing;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final health = DownloadFileHealth.isReady ? DownloadFileHealth.to : null;
    health?.noteVisible(task);

    return ColoredBox(
      color: cs.surfaceContainerHighest,
      child: Obx(() {
        final missing = health?.stateOf(task.id) == DownloadFileState.missing;
        return Stack(
          fit: StackFit.expand,
          children: [
            // ⛔ 文件在的时候（绝大多数行）这里什么层都不能留。原来是
            // AnimatedOpacity(1) 套 ColorFiltered(单位矩阵)：前者停在 1.0 也推
            // 一个 OpacityLayer，后者不管矩阵是什么都推一个 ColorFilterLayer
            // （一次离屏），列表里每个已完成任务的封面各两层。
            TweenAnimationBuilder<double>(
              duration: const Duration(milliseconds: 220),
              tween: Tween<double>(end: missing ? 0.45 : 1),
              builder: (context, opacity, child) =>
                  SettledOpacity(opacity: opacity, child: child),
              child: _Greyscale(enabled: missing, child: cover),
            ),
            ...badges,
            // 移动文件等批量操作期间，服务把这条标成「处理中」：已完成卡没有
            // 操作钮可换成转圈，就在封面上压一层。
            IgnorePointer(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: DownloadService.to.isTaskProcessing(task.id)
                    ? const ColoredBox(
                        key: ValueKey('processing'),
                        color: Colors.black45,
                        child: Center(
                          child: SizedBox.square(
                            dimension: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
                    : const SizedBox.shrink(key: ValueKey('idle')),
              ),
            ),
            PositionedDirectional(
              start: 6,
              top: 6,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: missing
                    ? _MissingChip(
                        key: const ValueKey('missing'),
                        compact: compactMissing,
                      )
                    : const SizedBox.shrink(key: ValueKey('ok')),
              ),
            ),
          ],
        );
      }),
    );
  }

}

/// 把子树褪成灰度；[enabled] 为 false 时直接画子树，不推层。
///
/// 不用 `enabled ? ColorFiltered(child) : child`：那样开关一翻，封面那棵子树的
/// 位置就变了，图片会被卸掉重挂。这里渲染对象不换，只是画法不同。
class _Greyscale extends SingleChildRenderObjectWidget {
  const _Greyscale({required this.enabled, super.child});

  final bool enabled;

  @override
  _RenderGreyscale createRenderObject(BuildContext context) =>
      _RenderGreyscale(enabled);

  @override
  void updateRenderObject(BuildContext context, _RenderGreyscale renderObject) {
    renderObject.enabled = enabled;
  }
}

class _RenderGreyscale extends RenderProxyBox {
  _RenderGreyscale(this._enabled);

  static const ColorFilter _filter = ColorFilter.matrix(<double>[
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0.2126, 0.7152, 0.0722, 0, 0, //
    0, 0, 0, 1, 0, //
  ]);

  bool _enabled;
  set enabled(bool value) {
    if (value == _enabled) return;
    _enabled = value;
    markNeedsCompositingBitsUpdate();
    markNeedsPaint();
  }

  @override
  bool get alwaysNeedsCompositing => child != null && _enabled;

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null || !_enabled) {
      layer = null;
      super.paint(context, offset);
      return;
    }
    layer = context.pushColorFilter(
      offset,
      _filter,
      super.paint,
      oldLayer: layer as ColorFilterLayer?,
    );
  }
}

class _MissingChip extends StatelessWidget {
  const _MissingChip({super.key, required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final icon = Icon(
      Icons.warning_amber_rounded,
      size: 14,
      color: cs.onErrorContainer,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: cs.errorContainer,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: compact ? 3 : 6, vertical: 3),
        child: compact
            ? icon
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  icon,
                  const SizedBox(width: 4),
                  Text(
                    slang.Translations.of(context).download.actions.fileMissing,
                    style: TextStyle(fontSize: 12, color: cs.onErrorContainer),
                  ),
                ],
              ),
      ),
    );
  }
}

/// 进行中的封面：它本身就是主操作钮。
///
/// 封面压暗一层，中央一枚圆钮，外圈是进度环：
///
/// | 状态   | 压暗 | 圆钮                | 外圈                  | 点了     |
/// |--------|------|---------------------|-----------------------|----------|
/// | 下载中 | 浅   | 暂停                | 白色，按进度           | 暂停     |
/// | 等待   | 深   | 暂停                | 一小段弧在转           | 暂停     |
/// | 暂停   | 深   | 继续                | 半透明，停在当前进度   | 继续     |
/// | 失败   | 深   | 重试（错误色底）     | 无                    | 重试     |
/// | 谢幕   | 浅   | 对勾（主色底）       | 走满后淡出             | 无       |
///
/// 「等待」转弧、「暂停」静止：两者圆钮一样，靠动不动一眼分开。
/// 服务正在处理这条（暂停 / 继续的过渡期）时圆钮换成转圈、不响应点击。
/// 按下时只有中间那枚钮缩（[PressScale]），点击给一下轻触感。
class _ActiveCover extends StatelessWidget {
  const _ActiveCover({
    required this.task,
    required this.cover,
    this.checkShown,
  });

  final DownloadTask task;
  final Widget cover;

  /// 非 null＝谢幕中（见 [DownloadTileCelebration]）。
  final bool? checkShown;

  static final _popCurve = SpringCurve(IosSprings.pop, 0.6);

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context);
    final cs = Theme.of(context).colorScheme;
    final scale = DownloadUiScale.of(context);
    final status = task.status;
    final celebrating = checkShown != null;
    final checked = checkShown ?? false;
    final downloading = status == DownloadStatus.downloading || celebrating;
    final failed = !celebrating && status == DownloadStatus.failed;
    final pending = !celebrating && status == DownloadStatus.pending;

    final (IconData icon, String tooltip, VoidCallback? action) = celebrating
        ? (
            checked ? Icons.check_rounded : Icons.pause_rounded,
            t.download.completed,
            null,
          )
        : switch (status) {
            DownloadStatus.paused => (
              Icons.play_arrow_rounded,
              t.download.resume,
              () => DownloadService.to.resumeTask(task.id),
            ),
            DownloadStatus.failed => (
              Icons.refresh_rounded,
              t.common.retry,
              () => DownloadService.to.retryTask(task.id),
            ),
            _ => (
              Icons.pause_rounded,
              t.download.pause,
              () => DownloadService.to.pauseTask(task.id),
            ),
          };

    final dimension = 40 * scale;
    final strokeWidth = 2.5 * scale;
    return Obx(() {
      final processing = DownloadService.to.isTaskProcessing(task.id);
      DownloadService.to.getProgressTrigger(task.id).value;
      final progress = celebrating
          ? 1.0
          : task.totalBytes > 0
          ? (task.downloadedBytes / task.totalBytes).clamp(0.0, 1.0)
          : null;

      final Widget glyph = processing
          ? SizedBox.square(
              key: const ValueKey('processing'),
              dimension: dimension * 0.45,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
          : Icon(
              icon,
              key: ValueKey(icon),
              size: dimension * 0.55,
              color: failed
                  ? cs.onErrorContainer
                  : checked
                  ? cs.onPrimary
                  : Colors.white,
            );

      final Widget ring = failed
          ? const SizedBox.shrink(key: ValueKey('none'))
          : pending
          ? WaitingArc(
              key: const ValueKey('waiting'),
              color: Colors.white.withValues(alpha: 0.85),
              trackColor: Colors.white.withValues(alpha: 0.22),
              strokeWidth: strokeWidth,
            )
          : TweenAnimationBuilder<double>(
              key: const ValueKey('ring'),
              tween: Tween(end: progress ?? 0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => CircularProgressIndicator(
                // 总大小未知时在下的给转圈，别停在 0 像是卡住了。
                value: downloading && progress == null ? null : value,
                strokeWidth: strokeWidth,
                strokeCap: StrokeCap.round,
                color: downloading
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.55),
                backgroundColor: Colors.white.withValues(alpha: 0.22),
              ),
            );

      void onTap() {
        if (processing || action == null) return;
        iosHaptic(IosHaptic.light);
        action();
      }

      return Tooltip(
        message: tooltip,
        // 处理中 / 谢幕中也要接住点击（空操作）：交出 null 会漏到外层整卡，视频卡
        // 外层是「进在线详情」，转圈时多点一下就跳走了。
        child: PressScale(
          onTap: onTap,
          builder: (context, press) {
            final p = press.clamp(0.0, 1.0);
            return Stack(
              fit: StackFit.expand,
              children: [
                cover,
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  color: Colors.black.withValues(
                    alpha:
                        (checked
                            ? 0.18
                            : downloading
                            ? 0.28
                            : 0.5) +
                        0.12 * p,
                  ),
                ),
                Center(
                  child: Transform.scale(
                    scale: 1 - 0.12 * press,
                    child: SizedBox.square(
                      dimension: dimension,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: failed
                                  ? cs.errorContainer
                                  : checked
                                  ? cs.primary
                                  : Colors.black.withValues(alpha: 0.35),
                            ),
                          ),
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: checked ? 0 : 1,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: ring,
                            ),
                          ),
                          Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 600),
                              switchInCurve: _popCurve,
                              transitionBuilder: (child, animation) =>
                                  ScaleTransition(
                                    scale: Tween(
                                      begin: 0.6,
                                      end: 1.0,
                                    ).animate(animation),
                                    child: FadeTransition(
                                      opacity: animation.drive(
                                        _ClampedInterval(),
                                      ),
                                      child: child,
                                    ),
                                  ),
                              child: glyph,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
    });
  }
}

/// 弹簧曲线会冲过 1，而 [Interval] 只收 [0, 1]：先夹住，再取前半段淡入。
class _ClampedInterval extends Animatable<double> {
  static const _interval = Interval(0, 0.5);

  @override
  double transform(double t) => _interval.transform(t.clamp(0.0, 1.0));
}
