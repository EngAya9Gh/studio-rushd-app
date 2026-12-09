import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/config/client_info.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/core/utils/app_version.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';
import 'package:rushd_studio/features/startup/domain/usecases/get_launch_config.dart';

part 'startup_state.dart';

/// Reads the server settings at launch and decides whether the app may
/// run: settings ready, update required, or failed (retry).
/// App-wide: the router and every screen read the same instance.
@lazySingleton
class StartupCubit extends Cubit<StartupState> {
  StartupCubit(this._getLaunchConfig, this._client, ApiEvents events)
    : super(const StartupLoading()) {
    // Any call can answer 426 once the server raises the minimum version.
    _events = events.stream.listen((event) {
      if (event case UpgradeRequired(:final minVersion)) {
        emit(StartupUpdateRequired(minVersion: minVersion));
      }
    });
  }

  final GetLaunchConfig _getLaunchConfig;
  final ClientInfo _client;
  late final StreamSubscription<ApiEvent> _events;

  Future<void> load() async {
    emit(const StartupLoading());
    final result = await _getLaunchConfig();
    if (isClosed) return;
    emit(result.fold(onErr: StartupFailed.new, onOk: _checkVersion));
  }

  StartupState _checkVersion(LaunchConfig config) {
    final current = AppVersion.tryParse(_client.appVersion);
    final min = config.versionPolicyFor(_client.platform).min;
    if (current != null && min != null && current < min) {
      return StartupUpdateRequired(minVersion: '$min');
    }
    return StartupReady(config);
  }

  @override
  Future<void> close() async {
    await _events.cancel();
    return super.close();
  }
}
