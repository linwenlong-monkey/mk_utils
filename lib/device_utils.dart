import 'dart:io' show Platform;

/// 设备与平台工具类
class DeviceUtils {
  /// 是否是 iOS
  static bool get isIOS {
    return Platform.isIOS;
  }

  /// 是否是 Android
  static bool get isAndroid {
    return Platform.isAndroid;
  }

  /// 是否是 Windows
  static bool get isWindows {
    return Platform.isWindows;
  }

  /// 是否是 macOS
  static bool get isMacOS {
    return Platform.isMacOS;
  }

  /// 是否是 Linux
  static bool get isLinux {
    return Platform.isLinux;
  }

  /// 是否是 Web (注意：dart:io 在 Web 上不可用，此方法仅用于非 Web 环境判断，
  /// 若在 Flutter Web 中，建议使用 kIsWeb 常量)
  static bool get isWeb {
    // 在纯 Dart VM 中无法直接判断 Web，通常在 Flutter 中使用 foundation.dart 的 kIsWeb
    // 这里做一个简单的防御性返回，实际 Flutter 项目中建议直接引用 foundation
    return false;
  }
}
