/// 数字常用工具类
class NumUtils {
  /// 保留两位小数
  static double keepTwoDecimals(num value) {
    return double.parse(value.toStringAsFixed(2));
  }

  /// 安全转换 String 为 int，失败返回 defaultValue
  static int parseInt(String? str, {int defaultValue = 0}) {
    if (str == null || str.isEmpty) return defaultValue;
    return int.tryParse(str) ?? defaultValue;
  }

  /// 安全转换 String 为 double，失败返回 defaultValue
  static double parseDouble(String? str, {double defaultValue = 0.0}) {
    if (str == null || str.isEmpty) return defaultValue;
    return double.tryParse(str) ?? defaultValue;
  }

  /// 限制数值范围 [min, max]
  static num clamp(num value, num min, num max) {
    if (value < min) return min;
    if (value > max) return max;
    return value;
  }
}
