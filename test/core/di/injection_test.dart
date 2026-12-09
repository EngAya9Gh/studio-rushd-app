import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:rushd_studio/app/router/app_router.dart';
import 'package:rushd_studio/core/config/app_config.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/core/session/session_manager.dart';
import 'package:rushd_studio/core/session/token_storage.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/sign_in_cubit.dart';
import 'package:rushd_studio/features/startup/presentation/cubit/startup_cubit.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Builds the real dependency graph, as `bootstrap()` does at launch.
/// Needs the env defines: `make test` passes `env/dev.json`.
void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    PackageInfo.setMockInitialValues(
      appName: 'Rushd Studio',
      packageName: 'com.rushdai.rushd_studio',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
  });

  tearDown(getIt.reset);

  test('every registered dependency resolves', () async {
    await configureDependencies();

    final config = getIt<AppConfig>();
    final dio = getIt<Dio>();

    expect(dio.options.baseUrl, config.apiUrl);
    expect(dio.options.headers['X-App-Version'], '1.0.0');
    expect(getIt<ClientInfo>().platform, anyOf('ios', 'android'));
    expect(getIt<SessionManager>(), isNotNull);
    expect(getIt<TokenStorage>(), isA<SecureTokenStorage>());
    expect(getIt<AuthRepository>(), isNotNull);
    expect(getIt<StartupCubit>(), same(getIt<StartupCubit>()));
    expect(getIt<SessionCubit>(), same(getIt<SessionCubit>()));
    expect(getIt<SignInCubit>(), isNot(same(getIt<SignInCubit>())));
    expect(getIt<AppRouter>().config, isNotNull);
  });
}
