import 'package:flutter/foundation.dart';

/// Who is calling: sent as `X-Client` and `X-App-Version` on every request.
/// With them the server issues refresh-token sessions and checks the
/// oldest supported version.
@immutable
class ClientInfo {
  const ClientInfo({required this.platform, required this.appVersion});

  ClientInfo.current({required String appVersion})
    : this(
        platform: defaultTargetPlatform == TargetPlatform.iOS
            ? 'ios'
            : 'android',
        appVersion: appVersion,
      );

  /// `ios` or `android`.
  final String platform;

  /// The version name, e.g. `1.2.0` (no build number).
  final String appVersion;
}
