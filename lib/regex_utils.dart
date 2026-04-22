/// 正则表达式验证工具类
class RegexUtils {
  /// 中国大陆手机号
  static final RegExp _mobileRegex = RegExp(r'^1[3-9]\d{9}$');

  /// 邮箱
  static final RegExp _emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

  /// 身份证 (简单校验格式)
  static final RegExp _idCardRegex = RegExp(r'(^\d{15}$)|(^\d{18}$)|(^\d{17}(\d|X|x)$)');

  /// URL
  static final RegExp _urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$');

  /// 纯数字
  static final RegExp _numberRegex = RegExp(r'^\d+$');

  /// 验证手机号
  static bool isMobile(String? value) {
    if (value == null) return false;
    return _mobileRegex.hasMatch(value);
  }

  /// 验证邮箱
  static bool isEmail(String? value) {
    if (value == null) return false;
    return _emailRegex.hasMatch(value);
  }

  /// 验证身份证
  static bool isIdCard(String? value) {
    if (value == null) return false;
    return _idCardRegex.hasMatch(value);
  }

  /// 验证 URL
  static bool isUrl(String? value) {
    if (value == null) return false;
    return _urlRegex.hasMatch(value);
  }

  /// 验证是否纯数字
  static bool isNumeric(String? value) {
    if (value == null) return false;
    return _numberRegex.hasMatch(value);
  }
}
