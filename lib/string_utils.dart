/// 字符串常用工具类
class StringUtils {
  /// 判断字符串是否为 null 或 empty
  static bool isEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  /// 判断字符串是否不为 null 且不为 empty
  static bool isNotEmpty(String? str) {
    return !isEmpty(str);
  }

  /// 判断字符串是否为 null、empty 或只包含空白字符
  static bool isBlank(String? str) {
    return str == null || str.trim().isEmpty;
  }

  /// 判断字符串是否不为 null、不为 empty 且不只包含空白字符
  static bool isNotBlank(String? str) {
    return !isBlank(str);
  }

  /// 去除字符串两端的空白字符，如果为 null 则返回空字符串
  static String trim(String? str) {
    return str?.trim() ?? '';
  }

  /// 将字符串的首字母大写
  static String capitalize(String? str) {
    if (isEmpty(str)) return '';
    return str![0].toUpperCase() + str.substring(1);
  }

  /// 将字符串的首字母小写
  static String uncapitalize(String? str) {
    if (isEmpty(str)) return '';
    return str![0].toLowerCase() + str.substring(1);
  }

  /// 重复字符串指定次数
  static String repeat(String str, int count) {
    if (count < 0) throw ArgumentError('Count cannot be negative');
    return List.filled(count, str).join();
  }

  /// 如果字符串为 null 或 empty，则返回默认值
  static String defaultIfEmpty(String? str, String defaultValue) {
    return isEmpty(str) ? defaultValue : str!;
  }
}
