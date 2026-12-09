import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Who is calling: sent as `X-Client` and `X-App-Version` on every request,
/// and `X-Device-Name` on sign-in so support can recognise the phone.
@immutable
class ClientInfo {
  const ClientInfo({
    required this.platform,
    required this.appVersion,
    this.deviceName = '',
  });

  /// `ios` or `android`.
  final String platform;

  /// The version name, e.g. `1.2.0` (no build number).
  final String appVersion;

  /// E.g. `iPhone17,3` or `samsung SM-S918B`; empty when unknown.
  final String deviceName;

  static Future<ClientInfo> load() async {
    final package = await PackageInfo.fromPlatform();
    return ClientInfo(
      platform: defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android',
      appVersion: package.version,
      deviceName: await _deviceName(),
    );
  }

  /// Answered by AppDelegate.swift and MainActivity.kt.
  static const _device = MethodChannel('rushd_studio/device');

  static Future<String> _deviceName() async {
    try {
      final name = await _device.invokeMethod<String>('name') ?? '';
      // The API accepts at most 120 characters.
      return name.length > 120 ? name.substring(0, 120) : name;
    } on Exception {
      return '';
    }
  }
}
