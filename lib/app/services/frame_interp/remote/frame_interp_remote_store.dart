import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'package:i_iwara/utils/logger_utils.dart';

/// 局域网补帧的协议常量。
///
/// 手机把片源传给同一局域网里的电脑，电脑排进自己的补帧队列算，手机再把成品
/// 取回来。两边说的都是这里定的这几条 HTTP 接口，路径带版本号，以后改协议时
/// 旧版本的一端能认出来对不上。
abstract final class FrameInterpRemoteProtocol {
  /// mDNS 服务类型。iOS / macOS 要在 Info.plist 的 NSBonjourServices 里声明，
  /// 否则 iOS 14+ 浏览时静默返回空。
  static const String serviceType = '_iwarafi._tcp';

  /// 默认端口；被占了就让系统随便给一个（mDNS 里广播的是实际端口）。
  static const int defaultPort = 47821;

  static const int version = 1;
  static const String prefix = '/fi/v1';

  /// 单个片源的上限。再大的视频传一趟也不合算，多半是误操作。
  static const int maxUploadBytes = 16 * 1024 * 1024 * 1024;
}

/// 手机一侧记住的那台电脑。
class FrameInterpRemoteHost {
  const FrameInterpRemoteHost({
    required this.hostId,
    required this.name,
    required this.address,
    required this.port,
    required this.token,
  });

  /// 电脑那边生成的固定 id。IP 变了也靠它在 mDNS 里把同一台认回来。
  final String hostId;
  final String name;
  final String address;
  final int port;
  final String token;

  FrameInterpRemoteHost copyWith({String? name, String? address, int? port}) {
    return FrameInterpRemoteHost(
      hostId: hostId,
      name: name ?? this.name,
      address: address ?? this.address,
      port: port ?? this.port,
      token: token,
    );
  }

  Map<String, Object?> toJson() => {
    'hostId': hostId,
    'name': name,
    'address': address,
    'port': port,
    'token': token,
  };

  static FrameInterpRemoteHost? fromJson(Object? json) {
    if (json is! Map) return null;
    final hostId = json['hostId'], name = json['name'];
    final address = json['address'], port = json['port'];
    final token = json['token'];
    if (hostId is! String ||
        name is! String ||
        address is! String ||
        port is! int ||
        token is! String) {
      return null;
    }
    return FrameInterpRemoteHost(
      hostId: hostId,
      name: name,
      address: address,
      port: port,
      token: token,
    );
  }
}

/// 电脑一侧记住的一台已配对的手机。只存令牌的哈希。
class FrameInterpPairedClient {
  const FrameInterpPairedClient({
    required this.id,
    required this.name,
    required this.tokenHash,
    required this.pairedAt,
  });

  final String id;
  final String name;
  final String tokenHash;
  final int pairedAt;

  Map<String, Object?> toJson() => {
    'id': id,
    'name': name,
    'tokenHash': tokenHash,
    'pairedAt': pairedAt,
  };

  static FrameInterpPairedClient? fromJson(Object? json) {
    if (json is! Map) return null;
    final id = json['id'], name = json['name'];
    final hash = json['tokenHash'], at = json['pairedAt'];
    if (id is! String || name is! String || hash is! String || at is! int) {
      return null;
    }
    return FrameInterpPairedClient(
      id: id,
      name: name,
      tokenHash: hash,
      pairedAt: at,
    );
  }
}

/// 局域网补帧的持久状态：一个 JSON 文件，放在应用支持目录里。
///
/// ⛔ 不放进配置库（app_config）：里面有配对令牌，配置库会被「备份与恢复」
/// 导出成文件、可能被分享；令牌跟着备份走到别的设备上也没有意义。
class FrameInterpRemoteStore {
  FrameInterpRemoteStore({String? filePathOverride})
    : _filePathOverride = filePathOverride;

  static const String _tag = 'FrameInterpRemoteStore';

  final String? _filePathOverride;

  /// 电脑：是否对局域网开放补帧服务。默认关。
  bool hostEnabled = false;

  /// 电脑：这台机器的固定 id（第一次读时生成）。
  String hostId = '';

  /// 电脑：已配对的手机。
  List<FrameInterpPairedClient> pairedClients = [];

  /// 手机：配对过的电脑。
  FrameInterpRemoteHost? host;

  /// 手机：新开跑的补帧交给电脑。配对成功时自动打开。
  bool preferRemote = false;

  /// 第一次补帧前那句「局域网补帧」的提问已经问过（电脑问开不开服务，
  /// 手机问要不要交给电脑）。只问一次。
  bool firstUsePromptShown = false;

  Future<String> _filePath() async {
    final override = _filePathOverride;
    if (override != null) return override;
    final dir = await getApplicationSupportDirectory();
    return p.join(dir.path, 'frame_interp_remote.json');
  }

  Future<void> load() async {
    try {
      final file = File(await _filePath());
      if (await file.exists()) {
        final json = jsonDecode(await file.readAsString());
        if (json is Map) {
          hostEnabled = json['hostEnabled'] == true;
          final id = json['hostId'];
          if (id is String) hostId = id;
          final clients = json['pairedClients'];
          if (clients is List) {
            pairedClients = clients
                .map(FrameInterpPairedClient.fromJson)
                .whereType<FrameInterpPairedClient>()
                .toList();
          }
          host = FrameInterpRemoteHost.fromJson(json['host']);
          preferRemote = json['preferRemote'] == true && host != null;
          firstUsePromptShown = json['firstUsePromptShown'] == true;
        }
      }
    } catch (e) {
      LogUtils.w('读取局域网补帧配置失败，按空配置处理: $e', _tag);
    }
    if (hostId.isEmpty) {
      hostId = randomToken(9);
      await save();
    }
  }

  Future<void> save() async {
    try {
      final file = File(await _filePath());
      await file.parent.create(recursive: true);
      final tmp = File('${file.path}.tmp');
      await tmp.writeAsString(
        jsonEncode({
          'hostEnabled': hostEnabled,
          'hostId': hostId,
          'pairedClients': pairedClients.map((c) => c.toJson()).toList(),
          'host': host?.toJson(),
          'preferRemote': preferRemote,
          'firstUsePromptShown': firstUsePromptShown,
        }),
        flush: true,
      );
      await tmp.rename(file.path);
    } catch (e) {
      LogUtils.w('保存局域网补帧配置失败: $e', _tag);
    }
  }

  /// URL 安全的随机串，[bytes] 个随机字节。
  static String randomToken([int bytes = 32]) {
    final random = Random.secure();
    final data = List<int>.generate(bytes, (_) => random.nextInt(256));
    return base64Url.encode(data).replaceAll('=', '');
  }

  static String hashToken(String token) =>
      sha256.convert(utf8.encode(token)).toString();
}
