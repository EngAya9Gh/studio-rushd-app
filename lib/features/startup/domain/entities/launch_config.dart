import 'package:equatable/equatable.dart';
import 'package:rushd_studio/core/utils/app_version.dart';

/// The server's settings for the app, read at every launch before sign-in.
class LaunchConfig extends Equatable {
  const LaunchConfig({
    required this.serverTime,
    required this.versions,
    required this.signIn,
    required this.purchases,
    required this.welcomeCredits,
    required this.accountDeletionGraceDays,
    required this.links,
  });

  /// Corrects a wrong phone clock when showing times like "2 minutes ago".
  final DateTime serverTime;

  /// Keyed by platform: `ios`, `android`.
  final Map<String, VersionPolicy> versions;
  final SignInMethods signIn;
  final PurchaseOptions purchases;
  final int welcomeCredits;
  final int accountDeletionGraceDays;
  final AppLinks links;

  VersionPolicy versionPolicyFor(String platform) =>
      versions[platform] ?? const VersionPolicy();

  @override
  List<Object?> get props => [
    serverTime,
    versions,
    signIn,
    purchases,
    welcomeCredits,
    accountDeletionGraceDays,
    links,
  ];
}

class VersionPolicy extends Equatable {
  const VersionPolicy({this.min, this.latest});

  /// Older apps must update before anything else works. Null: not set.
  final AppVersion? min;

  /// Older apps may be offered an update, without blocking. Null: not set.
  final AppVersion? latest;

  @override
  List<Object?> get props => [min, latest];
}

/// Show only the sign-in buttons that are on.
class SignInMethods extends Equatable {
  const SignInMethods({
    required this.email,
    required this.google,
    required this.apple,
  });

  final bool email;
  final bool google;
  final bool apple;

  @override
  List<Object?> get props => [email, google, apple];
}

class PurchaseOptions extends Equatable {
  const PurchaseOptions({required this.appStore, required this.web});

  /// Show App Store buy buttons on iOS only when true.
  final bool appStore;

  /// The website sells credits by card (Android tops up there).
  final bool web;

  @override
  List<Object?> get props => [appStore, web];
}

class AppLinks extends Equatable {
  const AppLinks({
    required this.site,
    required this.support,
    required this.deleteAccount,
    this.privacy,
    this.terms,
  });

  final String site;
  final String support;
  final String deleteAccount;

  /// Null until the pages are published.
  final String? privacy;
  final String? terms;

  @override
  List<Object?> get props => [site, support, deleteAccount, privacy, terms];
}
