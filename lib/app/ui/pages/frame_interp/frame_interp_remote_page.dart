import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:i_iwara/app/models/frame_interp/frame_interp_task.model.dart';
import 'package:i_iwara/app/services/frame_interp/frame_interp_service.dart';
import 'package:i_iwara/app/services/frame_interp/remote/frame_interp_remote_client.dart';
import 'package:i_iwara/app/services/frame_interp/remote/frame_interp_remote_host.dart';
import 'package:i_iwara/app/services/frame_interp/remote/frame_interp_remote_store.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/glass_setting_tiles.dart';
import 'package:i_iwara/app/ui/pages/settings/widgets/settings_app_bar.dart';
import 'package:i_iwara/app/ui/widgets/app_toast.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_alert_dialog.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_bottom_sheet.dart';
import 'package:i_iwara/app/ui/widgets/glass/glass_surface.dart';
import 'package:i_iwara/app/ui/widgets/media_query_insets_fix.dart';
import 'package:i_iwara/i18n/strings.g.dart' as slang;

/// 局域网补帧的设置页。2026-12-09 用户定的方向：「假如你是 iOS 官方的开发人员，
/// 会怎么设计」——所以这里不自造视觉，照系统里人人见过的页面做：
///
/// * 手机：照「设置 › 蓝牙」。顶上一个总开关（关了下面的列表收起来），
///   「我的电脑」一行右侧写在线状态、ⓘ 进详情（详情里取消配对），
///   「附近的电脑」分组标题带转圈，点一台弹配对码面板。
/// * 配对：照 Apple TV 遥控器的输码面板，底部弹层里 6 个格子，输满自动配对。
/// * 电脑：照 Mac「系统设置 › 共享」。开关行、配对码行、地址行，
///   下面一组已配对的手机，正在交任务过来的那台右侧写进度。
///
/// 平板、电脑窗口不拆两栏：跟 iPad 设置一样，同一列内容居中限宽。
///
/// 页面上不写解释性灰字（「展示而非告知」）：搜不到时查什么收进一个
/// 链接样式的「搜不到电脑？」，防火墙的事放在地址行 ⓘ 的悬停提示里。
class FrameInterpRemotePage extends StatefulWidget {
  const FrameInterpRemotePage({super.key, this.inSettings = false});

  /// 作为设置里的一个分区打开：返回钮交给设置框架按导航栈判断（宽屏双栏时
  /// 右栏根页不该有返回钮），标题统一用分区名。
  final bool inSettings;

  @override
  State<FrameInterpRemotePage> createState() => _FrameInterpRemotePageState();
}

/// 宽屏上内容列的最大宽度（iPad 设置详情页的可读宽度）。
const double _maxContentWidth = 640;

class _FrameInterpRemotePageState extends State<FrameInterpRemotePage> {
  FrameInterpService? get _service => FrameInterpService.maybe;

  @override
  void initState() {
    super.initState();
    if (FrameInterpService.canUseRemote) {
      _service?.remoteClient.startDiscovery();
    }
  }

  @override
  void dispose() {
    if (FrameInterpService.canUseRemote) {
      _service?.remoteClient.stopDiscovery();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final service = _service;
    final bottomInset = computeBottomSafeInset(MediaQuery.of(context)) + 16;
    return GlassSettingsScaffold(
      title: widget.inSettings || !FrameInterpRemoteHostServer.isDesktop
          ? t.title
          : t.hostTitle,
      showBack: widget.inSettings ? null : true,
      actions: [
        // 手机：同「搜不到电脑？」；电脑：讲清这页是做什么的、怎么用
        GlassIconButton(
          standalone: true,
          icon: const Icon(Icons.help_outline_rounded),
          tooltip: FrameInterpRemoteHostServer.isDesktop
              ? t.hostHelpTitle
              : t.troubleshoot,
          onPressed: () => FrameInterpRemoteHostServer.isDesktop
              ? _showHostHelpSheet(context)
              : _showTroubleshootSheet(context),
        ),
      ],
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(12, 8, 12, bottomInset),
          sliver: SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                child: service == null
                    ? const SizedBox.shrink()
                    : FrameInterpRemoteHostServer.isDesktop
                    ? _HostSettings(service: service)
                    : _ClientSettings(service: service),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ---- 通用 ---------------------------------------------------------------------

/// 设置图标：圆角方块里一个白色图标，跟系统设置每行前面那种一样。
class _SettingsIcon extends StatelessWidget {
  const _SettingsIcon(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: cs.primary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 19, color: cs.onPrimary),
    );
  }
}

/// 分组外面的小标题（系统设置的分组标题写在卡片外、左上）。
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text, {this.busy = false});

  final String text;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Row(
        children: [
          Text(
            text,
            style: theme.textTheme.labelMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 8),
          AnimatedOpacity(
            opacity: busy ? 1 : 0,
            duration: const Duration(milliseconds: 200),
            child: const SizedBox(
              width: 12,
              height: 12,
              child: CircularProgressIndicator(strokeWidth: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

/// 行尾的灰色状态字（「在线」「62%」），系统设置里右侧那种。
class _TrailingValue extends StatelessWidget {
  const _TrailingValue(this.text, {this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Text(
      text,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: color ?? theme.colorScheme.onSurfaceVariant,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

/// 链接样式的一行字（「搜不到电脑？」），系统设置分组下方那种蓝字。
class _LinkText extends StatelessWidget {
  const _LinkText({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            visualDensity: VisualDensity.compact,
            textStyle: theme.textTheme.bodySmall,
          ),
          child: Text(text),
        ),
      ),
    );
  }
}

// ---- 电脑 -------------------------------------------------------------------

class _HostSettings extends StatelessWidget {
  const _HostSettings({required this.service});

  final FrameInterpService service;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final host = service.remoteHost;
    return Obx(() {
      service.remoteRevision.value;
      // 已配对手机的进度要跟着任务和实时进度走。
      final tasks = service.tasks.toList();
      final live = service.activeProgress.value;
      final running = host.running.value;
      final error = host.startError.value;
      final port = host.port.value;
      final code = host.pairingCode.value;
      final endpoints = [for (final a in host.addresses) '$a:$port'];
      final clients = host.pairedClients.toList();

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassSettingSection(
            children: [
              GlassSettingTile(
                leading: _SettingsIcon(
                  running ? Icons.lan : Icons.lan_outlined,
                ),
                title: Text(t.hostTitle),
                trailing: GlassToggle(
                  value: service.remoteStore.hostEnabled,
                  onChanged: service.isSupported
                      ? (value) => service.setHostEnabled(value)
                      : null,
                ),
                onTap: service.isSupported
                    ? () => service.setHostEnabled(
                        !service.remoteStore.hostEnabled,
                      )
                    : null,
              ),
              if (!service.isSupported)
                _ErrorLine(text: slang.t.frameInterp.component.unsupported),
              if (error.isNotEmpty)
                _ErrorLine(text: t.hostStartFailed(error: error)),
              if (running && code.isNotEmpty)
                GlassSettingTile(
                  title: Text(t.pairingCode),
                  trailing: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: SelectableText(
                      _spaced(code),
                      key: ValueKey(code),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 3,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                ),
              if (running)
                for (final endpoint in endpoints)
                  GlassSettingTile(
                    title: Text(t.address),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _TrailingValue(endpoint),
                        IconButton(
                          icon: const Icon(Icons.copy_rounded, size: 18),
                          color: cs.primary,
                          tooltip: t.copyAddress,
                          onPressed: () => _copy(endpoint),
                        ),
                        Tooltip(
                          message: t.firewallHint,
                          child: Icon(
                            Icons.info_outline,
                            size: 20,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    onTap: () => _copy(endpoint),
                  ),
            ],
          ),
          _Reveal(
            visible: clients.isNotEmpty,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SectionHeader(t.pairedDevices),
                GlassSettingSection(
                  children: [
                    for (final client in clients)
                      _PairedPhoneTile(
                        client: client,
                        progress: _progressOf(
                          host.taskIdsOf(client.id),
                          tasks,
                          live,
                        ),
                        onRevoke: () => _revoke(client),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    });
  }

  static void _copy(String text) {
    Clipboard.setData(ClipboardData(text: text));
    showAppToast(slang.t.common.copiedToClipboard, type: AppToastType.success);
  }

  /// `123456` → `123 456`，好念好对。
  static String _spaced(String code) =>
      code.length == 6 ? '${code.substring(0, 3)} ${code.substring(3)}' : code;

  /// 这台手机现在有没有任务在跑：null = 没有；`double.nan` = 在排队；
  /// 其余是 0–1 的进度。
  static double? _progressOf(
    List<String> taskIds,
    List<FrameInterpTask> tasks,
    FrameInterpProgress? live,
  ) {
    for (final task in tasks) {
      if (!taskIds.contains(task.id) || !task.status.isActive) continue;
      if (live != null && live.taskId == task.id) return live.progress;
      return double.nan;
    }
    return null;
  }

  Future<void> _revoke(FrameInterpPairedClient client) async {
    final t = slang.t.frameInterp.remote;
    final confirmed = await showGlassAlertDialog<bool>(
      title: t.revoke,
      content: Text(t.revokeConfirm(name: client.name)),
      actions: [
        GlassDialogAction.pop(label: slang.t.common.cancel, emphasized: false),
        GlassDialogAction.pop(label: t.revoke, result: true, destructive: true),
      ],
    );
    if (confirmed == true) {
      await service.remoteHost.revoke(client.id);
      service.remoteRevision.value++;
    }
  }
}

/// 已配对的一台手机：在跑任务时右侧写进度（排队时转圈），尾部是红色减号
/// （Mac 系统设置里移除一项的样子）。悬停看配对时间。
class _PairedPhoneTile extends StatelessWidget {
  const _PairedPhoneTile({
    required this.client,
    required this.progress,
    required this.onRevoke,
  });

  final FrameInterpPairedClient client;
  final double? progress;
  final VoidCallback onRevoke;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final cs = Theme.of(context).colorScheme;
    final progress = this.progress;
    final Widget? status = progress == null
        ? null
        : progress.isNaN
        ? const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 1.8),
          )
        : _TrailingValue('${(progress * 100).round()}%', color: cs.primary);
    return Tooltip(
      message: t.pairedAt(time: _formatDate(client.pairedAt)),
      waitDuration: const Duration(milliseconds: 500),
      child: GlassSettingTile(
        icon: progress == null ? Icons.smartphone_outlined : Icons.smartphone,
        title: Text(client.name),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: status ?? const SizedBox.shrink(),
            ),
            IconButton(
              icon: const Icon(Icons.remove_circle),
              color: cs.error,
              tooltip: t.revoke,
              onPressed: onRevoke,
            ),
          ],
        ),
      ),
    );
  }

  static String _formatDate(int ms) {
    final time = DateTime.fromMillisecondsSinceEpoch(ms);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${time.year}-${two(time.month)}-${two(time.day)} '
        '${two(time.hour)}:${two(time.minute)}';
  }
}

// ---- 手机 -------------------------------------------------------------------

class _ClientSettings extends StatefulWidget {
  const _ClientSettings({required this.service});

  final FrameInterpService service;

  @override
  State<_ClientSettings> createState() => _ClientSettingsState();
}

class _ClientSettingsState extends State<_ClientSettings> {
  FrameInterpService get service => widget.service;

  /// 搜了这么久还一台都没有，「搜不到电脑？」从灰字变成主题色。
  static const _staleAfter = Duration(seconds: 8);

  /// 隔多久探一次已配对的电脑在不在线。
  static const _pingEvery = Duration(seconds: 5);

  Timer? _staleTimer;
  Timer? _pingTimer;
  bool _stale = false;

  /// 已配对的那台：null = 还没探过。
  bool? _online;
  bool _pinging = false;

  @override
  void initState() {
    super.initState();
    _restartStaleTimer();
    _ping();
    _pingTimer = Timer.periodic(_pingEvery, (_) => _ping());
  }

  @override
  void dispose() {
    _staleTimer?.cancel();
    _pingTimer?.cancel();
    super.dispose();
  }

  void _restartStaleTimer() {
    _staleTimer?.cancel();
    _stale = false;
    _staleTimer = Timer(_staleAfter, () {
      if (mounted) setState(() => _stale = true);
    });
  }

  Future<void> _ping() async {
    if (_pinging || service.remoteStore.host == null) return;
    _pinging = true;
    try {
      final online = await service.remoteClient.ping();
      // 每次都刷新：探测时可能顺手改了电脑名。
      if (mounted) setState(() => _online = online);
    } finally {
      _pinging = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final cs = Theme.of(context).colorScheme;
    final client = service.remoteClient;
    return Obx(() {
      service.remoteRevision.value;
      final paired = service.remoteStore.host;
      final enabled = service.remoteStore.preferRemote;
      final searching = client.discovering.value;
      // 已配对的那台不在「附近的电脑」里重复出现。
      final found = [
        for (final host in client.discovered)
          if (host.hostId != paired?.hostId) host,
      ];

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 开关只在配上之后出现：没配对时服务端也不许它打开（见
          // FrameInterpService.setPreferRemote），摆出来就是个拨不动的开关。
          // 它只管「补帧要不要交给电脑」，不收起下面的列表——不然关掉之后
          // 连「取消配对」都找不到。
          _Reveal(
            visible: paired != null,
            child: GlassSettingSection(
              children: [
                GlassSettingTile(
                  leading: _SettingsIcon(
                    enabled ? Icons.lan : Icons.lan_outlined,
                  ),
                  title: Text(t.preferRemote),
                  trailing: GlassToggle(
                    value: enabled,
                    onChanged: (value) => service.setPreferRemote(value),
                  ),
                  onTap: () => service.setPreferRemote(!enabled),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Reveal(
                visible: paired != null,
                child: paired == null
                    ? const SizedBox.shrink()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _SectionHeader(t.myComputer),
                          GlassSettingSection(
                            children: [
                              GlassSettingTile(
                                icon: Icons.computer,
                                title: Text(paired.name),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _TrailingValue(switch (_online) {
                                      true => t.online,
                                      false => t.offline,
                                      null => '',
                                    }),
                                    IconButton(
                                      icon: const Icon(Icons.info_outline),
                                      color: cs.primary,
                                      tooltip: paired.name,
                                      onPressed: () => _showDetails(paired),
                                    ),
                                  ],
                                ),
                                onTap: () => _showDetails(paired),
                              ),
                            ],
                          ),
                        ],
                      ),
              ),
              _SectionHeader(t.nearby, busy: searching),
              GlassSettingSection(
                children: [
                  for (final host in found)
                    GlassSettingTile(
                      icon: Icons.computer_outlined,
                      title: Text(host.name),
                      onTap: () => _pair(host),
                    ),
                  GlassSettingTile(
                    title: Text(
                      '${t.manualAdd}…',
                      style: TextStyle(color: cs.primary),
                    ),
                    onTap: _manualAdd,
                  ),
                ],
              ),
              // 配对之后也留着：电脑「连不上」时最需要它。
              // 搜了一阵没结果、或配对的电脑连不上时提亮。
              AnimatedOpacity(
                opacity:
                    (paired == null && _stale && found.isEmpty) ||
                        (paired != null && _online == false)
                    ? 1
                    : 0.7,
                duration: const Duration(milliseconds: 300),
                child: _LinkText(
                  text: t.troubleshoot,
                  onTap: _showTroubleshoot,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

  Future<void> _showTroubleshoot() => _showTroubleshootSheet(context);

  /// ⓘ：这台电脑的详情。地址、在线状态，最下面红字取消配对。
  Future<void> _showDetails(FrameInterpRemoteHost paired) async {
    final unpair = await showGlassBottomSheet<bool>(
      context: context,
      builder: (context) {
        final t = slang.Translations.of(context).frameInterp.remote;
        final cs = Theme.of(context).colorScheme;
        return GlassBottomSheet(
          title: paired.name,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GlassSettingSection(
                children: [
                  GlassSettingTile(
                    title: Text(t.address),
                    trailing: _TrailingValue(
                      '${paired.address}:${paired.port}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              GlassSettingSection(
                children: [
                  GlassSettingTile(
                    title: Text(t.unpair, style: TextStyle(color: cs.error)),
                    onTap: () => Navigator.of(context).pop(true),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
    if (unpair == true) await _unpair(paired);
  }

  Future<void> _unpair(FrameInterpRemoteHost paired) async {
    final t = slang.t.frameInterp.remote;
    final confirmed = await showGlassAlertDialog<bool>(
      title: t.unpair,
      content: Text(t.unpairConfirm(name: paired.name)),
      actions: [
        GlassDialogAction.pop(label: slang.t.common.cancel, emphasized: false),
        GlassDialogAction.pop(label: t.unpair, result: true, destructive: true),
      ],
    );
    if (confirmed != true) return;
    await service.unpairRemote();
    if (!mounted) return;
    setState(() {
      _online = null;
      _restartStaleTimer();
    });
    // 取消配对后回到「找电脑」：重新搜一遍，列表从头来。
    unawaited(service.remoteClient.startDiscovery());
  }

  /// 点了附近的一台：弹配对码面板（Apple TV 遥控器那种），配上就收起。
  Future<void> _pair(FrameInterpDiscoveredHost host) async {
    final paired = await showGlassBottomSheet<bool>(
      context: context,
      builder: (context) => GlassBottomSheet(
        showDragHandle: true,
        child: _PairSheetBody(service: service, host: host),
      ),
    );
    if (paired == true && mounted) setState(() => _online = true);
  }

  Future<void> _manualAdd() async {
    final t = slang.t.frameInterp.remote;
    final controller = TextEditingController();
    try {
      final confirmed = await showGlassAlertDialog<bool>(
        title: t.manualAdd,
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            hintText: t.addressHint,
            prefixIcon: const Icon(Icons.computer_outlined),
          ),
        ),
        actions: [
          GlassDialogAction.pop(
            label: slang.t.common.cancel,
            emphasized: false,
          ),
          GlassDialogAction.pop(label: slang.t.common.confirm, result: true),
        ],
      );
      if (confirmed != true) return;
      final parsed = _parseAddress(controller.text);
      if (parsed == null) {
        showAppToast(t.addressInvalid, type: AppToastType.warning);
        return;
      }
      final host = await service.remoteClient.probe(parsed.$1, parsed.$2);
      if (host == null) {
        showAppToast(t.probeFailed, type: AppToastType.error);
        return;
      }
      if (mounted) await _pair(host);
    } finally {
      // 弹窗的退场动画还在读它，晚一点再释放。
      Future<void>.delayed(const Duration(seconds: 1), controller.dispose);
    }
  }

  /// `192.168.1.5` 或 `192.168.1.5:47821`；不写端口用默认端口。
  static (String, int)? _parseAddress(String raw) {
    final text = raw.trim();
    final match = RegExp(
      r'^(\d{1,3}(?:\.\d{1,3}){3})(?::(\d{1,5}))?$',
    ).firstMatch(text);
    if (match == null) return null;
    final port = match.group(2) == null
        ? FrameInterpRemoteProtocol.defaultPort
        : int.parse(match.group(2)!);
    if (port <= 0 || port > 65535) return null;
    return (match.group(1)!, port);
  }
}

/// 配对码面板：大电脑图标、电脑名、6 个格子。没有「确定」按钮，输满就配。
class _PairSheetBody extends StatelessWidget {
  const _PairSheetBody({required this.service, required this.host});

  final FrameInterpService service;
  final FrameInterpDiscoveredHost host;

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.computer, size: 56, color: cs.primary),
          const SizedBox(height: 10),
          Text(
            host.name,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            t.pairingCode,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          _PairCodeEntry(
            service: service,
            host: host,
            onPaired: () => Navigator.of(context).pop(true),
          ),
        ],
      ),
    );
  }
}

/// 搜不到电脑时查什么：一行一个图标加短语。
Future<void> _showTroubleshootSheet(BuildContext context) {
  return showGlassBottomSheet<void>(
    context: context,
    builder: (context) => GlassBottomSheet(
      title: slang.t.frameInterp.remote.troubleshoot,
      child: const _TroubleshootList(),
    ),
  );
}

Future<void> _showHostHelpSheet(BuildContext context) {
  return showGlassBottomSheet<void>(
    context: context,
    builder: (context) => GlassBottomSheet(
      title: slang.t.frameInterp.remote.hostHelpTitle,
      child: const _HostHelpList(),
    ),
  );
}

/// 电脑端的「这页是做什么的」：一句用途 + 三步用法 + 一条注意。
class _HostHelpList extends StatelessWidget {
  const _HostHelpList();

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final cs = Theme.of(context).colorScheme;
    Widget step(int n, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Text(
              '$n',
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: cs.primary,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: const TextStyle(height: 1.45))),
        ],
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.lan_outlined, size: 22, color: cs.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Text(t.hostHelpWhat, style: const TextStyle(height: 1.45)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        step(1, t.hostHelpStep1),
        step(2, t.hostHelpStep2),
        step(3, t.hostHelpStep3),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, size: 18, color: cs.onSurfaceVariant),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                t.hostHelpKeepOpen,
                style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TroubleshootList extends StatelessWidget {
  const _TroubleshootList();

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final cs = Theme.of(context).colorScheme;
    Widget row(IconData icon, Widget child) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: cs.primary),
          const SizedBox(width: 14),
          Expanded(child: child),
        ],
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 这一条用文字写清楚：要去电脑版的哪一页、打开哪个开关。只画路径
        // 胶囊的话，用户看不出那是让他去电脑上操作（2026-12-09 用户反馈）。
        row(Icons.computer_outlined, Text(t.checkDesktopService)),
        row(Icons.wifi, Text(t.checkSameWifi)),
        row(Icons.vpn_key_off_outlined, Text(t.checkVpn)),
        row(Icons.shield_outlined, Text(t.checkFirewall)),
        row(Icons.router_outlined, Text(t.checkRouter)),
      ],
    );
  }
}

/// 配对码：6 个格子，输满自动配对。错了格子变红、抖一下、清空重来。
class _PairCodeEntry extends StatefulWidget {
  const _PairCodeEntry({
    required this.service,
    required this.host,
    required this.onPaired,
  });

  final FrameInterpService service;
  final FrameInterpDiscoveredHost host;
  final VoidCallback onPaired;

  @override
  State<_PairCodeEntry> createState() => _PairCodeEntryState();
}

class _PairCodeEntryState extends State<_PairCodeEntry>
    with SingleTickerProviderStateMixin {
  static const int _length = 6;

  final TextEditingController _controller = TextEditingController();
  final FocusNode _focus = FocusNode();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
  );

  bool _busy = false;
  bool _wrong = false;

  /// 不是「码不对」的失败：连不上 / 试太多次 / 其他。
  FrameInterpPairResult? _failure;

  @override
  void initState() {
    super.initState();
    // clear() 不走 onChanged：格子要跟着输入框本身刷新，不然清空了还显示旧数字。
    _controller.addListener(_rebuild);
    _focus.addListener(_rebuild);
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_rebuild);
    _focus.removeListener(_rebuild);
    _controller.dispose();
    _focus.dispose();
    _shake.dispose();
    super.dispose();
  }

  Future<void> _onChanged(String value) async {
    // 一开始改输入，上一次的红色和报错就收起来。
    if (_wrong || _failure != null) {
      setState(() {
        _wrong = false;
        _failure = null;
      });
    }
    if (value.length < _length || _busy) return;
    setState(() => _busy = true);
    final result = await widget.service.pairRemote(widget.host, value);
    if (!mounted) return;
    switch (result) {
      case FrameInterpPairResult.ok:
        HapticFeedback.lightImpact();
        _focus.unfocus();
        widget.onPaired();
      case FrameInterpPairResult.badCode:
        HapticFeedback.heavyImpact();
        setState(() {
          _busy = false;
          _wrong = true;
        });
        await _shake.forward(from: 0);
        if (!mounted) return;
        // 红色只闪这一下：清空后回到正常样子，等重输。
        _wrong = false;
        _controller.clear();
        _focus.requestFocus();
      case FrameInterpPairResult.tooManyAttempts:
      case FrameInterpPairResult.unreachable:
      case FrameInterpPairResult.error:
        _controller.clear();
        setState(() {
          _busy = false;
          _failure = result;
        });
        _focus.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = slang.Translations.of(context).frameInterp.remote;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final text = _controller.text;
    final failureText = switch (_failure) {
      FrameInterpPairResult.tooManyAttempts => t.pairTooMany,
      FrameInterpPairResult.unreachable => t.pairUnreachable,
      FrameInterpPairResult.error => t.pairError,
      _ => null,
    };
    final failureIcon = switch (_failure) {
      FrameInterpPairResult.tooManyAttempts => Icons.lock_clock_outlined,
      FrameInterpPairResult.unreachable => Icons.wifi_off,
      _ => Icons.error_outline,
    };

    final boxes = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < _length; i++) ...[
          if (i == 3) const SizedBox(width: 10),
          _CodeBox(
            char: i < text.length ? text[i] : null,
            focused: !_busy && _focus.hasFocus && i == text.length,
            error: _wrong,
          ),
          if (i != _length - 1 && i != 2) const SizedBox(width: 6),
        ],
      ],
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // 真正收键盘输入的是这个看不见的输入框，格子只负责画。
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: _controller,
                  focusNode: _focus,
                  autofocus: true,
                  readOnly: _busy,
                  keyboardType: TextInputType.number,
                  maxLength: _length,
                  showCursor: false,
                  enableInteractiveSelection: false,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                  ),
                  onChanged: _onChanged,
                ),
              ),
            ),
            IgnorePointer(
              child: AnimatedBuilder(
                animation: _shake,
                builder: (context, child) => Transform.translate(
                  offset: Offset(
                    math.sin(_shake.value * math.pi * 6) *
                        8 *
                        (1 - _shake.value),
                    0,
                  ),
                  child: child,
                ),
                child: AnimatedOpacity(
                  opacity: _busy ? 0.4 : 1,
                  duration: const Duration(milliseconds: 150),
                  child: boxes,
                ),
              ),
            ),
            if (_busy)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
          ],
        ),
        _Reveal(
          visible: failureText != null,
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(failureIcon, size: 18, color: cs.error),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    failureText ?? '',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: cs.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CodeBox extends StatelessWidget {
  const _CodeBox({this.char, required this.focused, required this.error});

  final String? char;
  final bool focused;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final borderColor = error
        ? cs.error
        : focused
        ? cs.primary
        : char != null
        ? cs.outline
        : cs.outlineVariant;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      width: 40,
      height: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: error
            ? cs.errorContainer.withValues(alpha: 0.4)
            : cs.surfaceContainerHighest.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: focused ? 2 : 1.2),
      ),
      child: Text(
        char ?? '',
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w600,
          fontFeatures: const [FontFeature.tabularFigures()],
          color: error ? cs.error : cs.onSurface,
        ),
      ),
    );
  }
}

class _ErrorLine extends StatelessWidget {
  const _ErrorLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return GlassSettingTile(
      leading: Icon(Icons.error_outline, color: cs.error),
      title: Text(text, style: TextStyle(color: cs.error)),
    );
  }
}

/// 出现、消失都带高度和透明度过渡，不硬切。
class _Reveal extends StatelessWidget {
  const _Reveal({required this.visible, required this.child});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: visible
            ? KeyedSubtree(key: const ValueKey(true), child: child)
            : const SizedBox(key: ValueKey(false), width: double.infinity),
      ),
    );
  }
}
