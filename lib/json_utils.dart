import 'dart:convert';

/// JSON 处理工具类
class JsonUtils {
  /// 对象转 JSON 字符串
  static String encode(Object? value) {
    try {
      return json.encode(value);
    } catch (e) {
      return '';
    }
  }

  /// JSON 字符串转 Map/List
  static dynamic decode(String source) {
    try {
      return json.decode(source);
    } catch (e) {
      return null;
    }
  }

  /// 从 Map 中安全获取 String
  static String getString(Map? map, String key, {String defaultValue = ''}) {
    if (map == null || !map.containsKey(key)) return defaultValue;
    final value = map[key];
    return value?.toString() ?? defaultValue;
  }

  /// 从 Map 中安全获取 int
  static int getInt(Map? map, String key, {int defaultValue = 0}) {
    if (map == null || !map.containsKey(key)) return defaultValue;
    final value = map[key];
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  /// 从 Map 中安全获取 bool
  static bool getBool(Map? map, String key, {bool defaultValue = false}) {
    if (map == null || !map.containsKey(key)) return defaultValue;
    final value = map[key];
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    if (value is num) return value != 0;
    return defaultValue;
  }
}
