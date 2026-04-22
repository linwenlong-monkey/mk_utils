// ignore_for_file: avoid_print

import 'package:mk_utils/date_utils.dart';
import 'package:mk_utils/device_utils.dart';
import 'package:mk_utils/encrypt_utils.dart';
import 'package:mk_utils/json_utils.dart';
import 'package:mk_utils/log_utils.dart';
import 'package:mk_utils/num_utils.dart';
import 'package:mk_utils/regex_utils.dart';
import 'package:mk_utils/string_utils.dart';

void main() {
  print('=== MK Utils 综合使用案例 ===\n');

  // 1. StringUtils (字符串工具)
  _demoStringUtils();

  // 2. NumUtils (数字工具)
  _demoNumUtils();

  // 3. DateUtils (日期工具)
  _demoDateUtils();

  // 4. EncryptUtils (加密工具)
  _demoEncryptUtils();

  // 5. JsonUtils (JSON 工具)
  _demoJsonUtils();

  // 6. RegexUtils (正则工具)
  _demoRegexUtils();

  // 7. DeviceUtils (设备工具)
  _demoDeviceUtils();

  // 8. LogUtils (日志工具)
  _demoLogUtils();

  print('\n=== 所有演示结束 ===');
}

void _demoStringUtils() {
  print('--- 1. StringUtils ---');
  String? emptyStr;
  String blankStr = "   ";
  String normalStr = "hello world";

  print('isEmpty(null): ${StringUtils.isEmpty(emptyStr)}'); // true
  print('isBlank("   "): ${StringUtils.isBlank(blankStr)}'); // true
  print('capitalize("hello"): ${StringUtils.capitalize(normalStr)}'); // Hello world
  print('repeat("Hi", 3): ${StringUtils.repeat("Hi", 3)}'); // HiHiHi
  print('defaultIfEmpty(null, "Default"): ${StringUtils.defaultIfEmpty(emptyStr, "Default")}'); // Default
  print('');
}

void _demoNumUtils() {
  print('--- 2. NumUtils ---');
  double price = 12.3456;
  print('keepTwoDecimals(12.3456): ${NumUtils.keepTwoDecimals(price)}'); // 12.35

  print('parseInt("123"): ${NumUtils.parseInt("123")}'); // 123
  print('parseInt("abc", defaultValue: -1): ${NumUtils.parseInt("abc", defaultValue: -1)}'); // -1

  print('clamp(10, 0, 5): ${NumUtils.clamp(10, 0, 5)}'); // 5
  print('');
}

void _demoDateUtils() {
  print('--- 3. DateUtils ---');
  int nowTs = DateUtils.nowTimestamp();
  print('Current Timestamp: $nowTs');

  DateTime now = DateUtils.timestampToDate(nowTs);
  print('Formatted DateTime: ${DateUtils.formatDateTime(now)}'); // yyyy-MM-dd HH:mm:ss
  print('Formatted Date: ${DateUtils.formatDate(now)}'); // yyyy-MM-dd

  print('Is Today: ${DateUtils.isToday(now)}'); // true

  DateTime tomorrow = now.add(const Duration(days: 1));
  print('Days between now and tomorrow: ${DateUtils.daysBetween(now, tomorrow)}'); // 1
  print('');
}

void _demoEncryptUtils() {
  print('--- 4. EncryptUtils ---');
  String source = "Hello Lingma";
  print('MD5: ${EncryptUtils.md5(source)}');
  print('SHA256: ${EncryptUtils.sha256(source)}');

  String encoded = EncryptUtils.base64Encode(source);
  print('Base64 Encode: $encoded');
  print('Base64 Decode: ${EncryptUtils.base64Decode(encoded)}');
  print('');
}

void _demoJsonUtils() {
  print('--- 5. JsonUtils ---');
  Map<String, dynamic> userMap = {"name": "Lingma", "age": 1, "isActive": true};

  String jsonString = JsonUtils.encode(userMap);
  print('Encoded JSON: $jsonString');

  dynamic decoded = JsonUtils.decode(jsonString);
  print('Decoded Name: ${JsonUtils.getString(decoded, "name")}'); // Lingma
  print('Decoded Age: ${JsonUtils.getInt(decoded, "age")}'); // 1
  print('Decoded IsActive: ${JsonUtils.getBool(decoded, "isActive")}'); // true
  print('Get NonExistent Key: "${JsonUtils.getString(decoded, "email", defaultValue: "N/A")}"'); // N/A
  print('');
}

void _demoRegexUtils() {
  print('--- 6. RegexUtils ---');
  print('isMobile("13812345678"): ${RegexUtils.isMobile("13812345678")}'); // true
  print('isMobile("12345"): ${RegexUtils.isMobile("12345")}'); // false

  print('isEmail("test@example.com"): ${RegexUtils.isEmail("test@example.com")}'); // true
  print('isUrl("https://www.aliyun.com"): ${RegexUtils.isUrl("https://www.aliyun.com")}'); // true
  print('isNumeric("12345"): ${RegexUtils.isNumeric("12345")}'); // true
  print('isNumeric("123a"): ${RegexUtils.isNumeric("123a")}'); // false
  print('');
}

void _demoDeviceUtils() {
  print('--- 7. DeviceUtils ---');
  print('Is iOS: ${DeviceUtils.isIOS}');
  print('Is Android: ${DeviceUtils.isAndroid}');
  print('Is Windows: ${DeviceUtils.isWindows}');
  print('Is MacOS: ${DeviceUtils.isMacOS}');
  print('Is Linux: ${DeviceUtils.isLinux}');
  print('');
}

void _demoLogUtils() {
  print('--- 8. LogUtils ---');
  LogUtils.enableLog(true);
  LogUtils.d("DemoTag", "This is a debug message");
  LogUtils.i("DemoTag", "This is an info message");
  LogUtils.w("DemoTag", "This is a warning message");
  LogUtils.e("DemoTag", "This is an error message");
  print('(请查看控制台输出以验证 LogUtils)');
  print('');
}
