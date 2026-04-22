import 'dart:developer' as developer;

/// 日志打印工具类
class LogUtils {
  static bool _enableLog = true;

  /// 开启/关闭日志
  static void enableLog(bool enable) {
    _enableLog = enable;
  }

  /// 调试日志
  static void d(String tag, String message) {
    if (!_enableLog) return;
    developer.log(message, name: tag, level: 500); // DEBUG level
  }

  /// 信息日志
  static void i(String tag, String message) {
    if (!_enableLog) return;
    developer.log(message, name: tag, level: 800); // INFO level
  }

  /// 警告日志
  static void w(String tag, String message) {
    if (!_enableLog) return;
    developer.log(message, name: tag, level: 900); // WARNING level
  }

  /// 错误日志
  static void e(String tag, String message, [Object? error, StackTrace? stackTrace]) {
    if (!_enableLog) return;
    developer.log(message, name: tag, level: 1000, error: error, stackTrace: stackTrace); // ERROR level
  }
}
