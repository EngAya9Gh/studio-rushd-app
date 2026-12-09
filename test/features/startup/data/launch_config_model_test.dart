import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/utils/app_version.dart';
import 'package:rushd_studio/features/startup/data/models/launch_config_model.dart';

void main() {
  // The answer of studio.rushdai.com on 2026-12-08.
  const serverAnswer = {
    'api_version': 1,
    'server_time': '2026-12-08T14:38:22Z',
    'app_versions': {
      'ios': {'min': '1.1.0', 'latest': '1.3.0'},
      'android': {'min': '', 'latest': ''},
    },
    'sign_in': {'email': true, 'google': true, 'apple': false},
    'purchases': {
      'apple': {
        'enabled': false,
        'products': [
          {'product_id': 'credits_100', 'pack': 'starter', 'credits': 100},
        ],
      },
      'web': {'enabled': true},
    },
    'welcome_credits': 10,
    'account_deletion': {'grace_days': 30},
    'links': {
      'site': 'https://studio.rushdai.com',
      'support': 'mailto:help@rushdai.com',
      'privacy': null,
      'terms': null,
      'delete_account': 'https://studio.rushdai.com/profile#delete-account',
    },
  };

  test('reads the server answer', () {
    final config = LaunchConfigModel.fromJson(serverAnswer).toEntity();

    expect(config.serverTime, DateTime.utc(2026, 12, 8, 14, 38, 22));
    expect(config.versionPolicyFor('ios').min, const AppVersion(1, 1, 0));
    expect(config.versionPolicyFor('android').min, isNull);
    expect(config.signIn.google, isTrue);
    expect(config.signIn.apple, isFalse);
    expect(config.purchases.appStore, isFalse);
    expect(config.purchases.web, isTrue);
    expect(config.welcomeCredits, 10);
    expect(config.accountDeletionGraceDays, 30);
    expect(config.links.privacy, isNull);
    expect(config.links.deleteAccount, endsWith('#delete-account'));
  });

  test('falls back to safe defaults when sections are missing', () {
    final config = LaunchConfigModel.fromJson(const {
      'server_time': '2026-12-08T14:38:22',
    }).toEntity();

    expect(config.serverTime.isUtc, isTrue);
    expect(config.signIn.email, isTrue);
    expect(config.signIn.google, isFalse);
    expect(config.versionPolicyFor('ios').min, isNull);
  });
}
