import 'package:equatable/equatable.dart';

/// The tokens of one signed-in session on this phone.
class AuthTokens extends Equatable {
  const AuthTokens({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenExpiresAt,
  });

  /// Reads the "sign-in answer" that every sign-in endpoint and
  /// `auth/refresh` return. [receivedAt] turns `expires_in` into a time.
  factory AuthTokens.fromSignInResponse(
    Map<String, dynamic> json, {
    required DateTime receivedAt,
  }) => AuthTokens(
    accessToken: json['token'] as String,
    refreshToken: json['refresh_token'] as String,
    accessTokenExpiresAt: receivedAt.add(
      Duration(seconds: (json['expires_in'] as num).toInt()),
    ),
  );

  final String accessToken;
  final String refreshToken;
  final DateTime accessTokenExpiresAt;

  bool expiresWithin(Duration margin, {required DateTime now}) =>
      !now.add(margin).isBefore(accessTokenExpiresAt);

  Map<String, String> toJson() => {
    'access_token': accessToken,
    'refresh_token': refreshToken,
    'access_token_expires_at': accessTokenExpiresAt.toUtc().toIso8601String(),
  };

  /// Null when [json] isn't a stored session (e.g. data from an old version).
  static AuthTokens? tryFromJson(Object? json) => switch (json) {
    {
      'access_token': final String accessToken,
      'refresh_token': final String refreshToken,
      'access_token_expires_at': final String expiresAt,
    } =>
      switch (DateTime.tryParse(expiresAt)) {
        final DateTime expiry => AuthTokens(
          accessToken: accessToken,
          refreshToken: refreshToken,
          accessTokenExpiresAt: expiry,
        ),
        null => null,
      },
    _ => null,
  };

  @override
  List<Object?> get props => [accessToken, refreshToken, accessTokenExpiresAt];

  // Never print tokens in logs.
  @override
  String toString() => 'AuthTokens(expiresAt: $accessTokenExpiresAt)';
}
