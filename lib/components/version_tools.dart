import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class VersionTools {
  static Future<String> getCurrentVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }
}
