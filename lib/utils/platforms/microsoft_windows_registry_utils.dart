// ignore_for_file: constant_identifier_names

import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:win32/win32.dart';

const internetSettingsKey =
    r'Software\Microsoft\Windows\CurrentVersion\Internet Settings';
const MAX_ITEMLENGTH = 1024;

/// 注册表操作工具类
class RegistryUtil {
  /// 打开指定的注册表键
  ///
  /// [hive] 注册表根键，如 HKEY_CURRENT_USER
  /// [keyPath] 子键路径
  /// 返回打开的注册表键句柄
  static HKEY openKey(HKEY hive, String keyPath) {
    return using((arena) {
      final phKey = arena<Pointer>();
      final result = RegOpenKeyEx(
        hive,
        arena.pcwstr(keyPath),
        0,
        KEY_READ,
        phKey,
      );
      if (result != ERROR_SUCCESS) {
        throw Exception("无法打开注册表键: $keyPath");
      }
      return HKEY(phKey.value);
    });
  }

  /// 查询指定注册表键的值
  ///
  /// [hKey] 注册表键句柄
  /// [valueName] 值的名称
  /// 返回值的内容，类型可以是 int 或 String，若查询失败则返回 null
  static dynamic queryValue(HKEY hKey, String valueName) {
    return using((arena) {
      final lpType = arena<Uint32>();
      final lpData = arena<Uint8>(MAX_ITEMLENGTH);
      final lpcbData = arena<Uint32>()..value = MAX_ITEMLENGTH;

      final status = RegQueryValueEx(
        hKey,
        arena.pcwstr(valueName),
        lpType,
        lpData,
        lpcbData,
      );

      if (status != ERROR_SUCCESS) {
        return null;
      }

      switch (lpType.value) {
        case REG_DWORD:
          return lpData.cast<Uint32>().value;
        case REG_SZ:
          return lpData.cast<Utf16>().toDartString();
        default:
          return null;
      }
    });
  }

  /// 关闭注册表键
  ///
  /// [hKey] 注册表键句柄
  static void closeKey(HKEY hKey) {
    RegCloseKey(hKey);
  }
}
