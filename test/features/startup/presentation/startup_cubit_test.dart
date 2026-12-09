import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/utils/app_version.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';
import 'package:rushd_studio/features/startup/domain/usecases/get_launch_config.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';

class _MockGetLaunchConfig extends Mock implements GetLaunchConfig {}

LaunchConfig _config({String? iosMin}) => LaunchConfig(
  serverTime: DateTime.utc(2026, 12, 8),
  versions: {'ios': VersionPolicy(min: AppVersion.tryParse(iosMin))},
  signIn: const SignInMethods(email: true, google: true, apple: false),
  purchases: const PurchaseOptions(appStore: false, web: true),
  welcomeCredits: 10,
  accountDeletionGraceDays: 30,
  links: const AppLinks(site: 'https://site', support: '', deleteAccount: ''),
);

void main() {
  late _MockGetLaunchConfig getLaunchConfig;
  late ApiEvents events;
  late StartupCubit cubit;

  StartupCubit build({String appVersion = '1.0.0'}) => StartupCubit(
    getLaunchConfig,
    ClientInfo(platform: 'ios', appVersion: appVersion),
    events,
  );

  setUp(() {
    getLaunchConfig = _MockGetLaunchConfig();
    events = ApiEvents();
  });

  tearDown(() => cubit.close());

  test('is ready when the version is supported', () async {
    final config = _config(iosMin: '1.0.0');
    when(() => getLaunchConfig()).thenAnswer((_) async => Ok(config));
    cubit = build();

    await cubit.load();

    expect(cubit.state, StartupReady(config));
  });

  test('requires an update when the app is older than the minimum', () async {
    when(
      () => getLaunchConfig(),
    ).thenAnswer((_) async => Ok(_config(iosMin: '1.1.0')));
    cubit = build(appVersion: '1.0.9+12');

    await cubit.load();

    expect(cubit.state, const StartupUpdateRequired(minVersion: '1.1.0'));
  });

  test('fails with the failure, and loads again on retry', () async {
    when(
      () => getLaunchConfig(),
    ).thenAnswer((_) async => const Err(NetworkFailure()));
    cubit = build();

    await cubit.load();
    expect(cubit.state, const StartupFailed(NetworkFailure()));

    final config = _config();
    when(() => getLaunchConfig()).thenAnswer((_) async => Ok(config));
    await cubit.load();
    expect(cubit.state, StartupReady(config));
  });

  test('blocks the app when any call answers 426', () async {
    when(() => getLaunchConfig()).thenAnswer((_) async => Ok(_config()));
    cubit = build();
    await cubit.load();

    events.add(const UpgradeRequired(minVersion: '2.0.0'));
    await Future<void>.delayed(Duration.zero);

    expect(cubit.state, const StartupUpdateRequired(minVersion: '2.0.0'));
  });
}
