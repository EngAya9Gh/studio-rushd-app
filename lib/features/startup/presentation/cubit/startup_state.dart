part of 'startup_cubit.dart';

sealed class StartupState extends Equatable {
  const StartupState();
}

final class StartupLoading extends StartupState {
  const StartupLoading();

  @override
  List<Object?> get props => const [];
}

/// The settings couldn't be read (often no internet): offer a retry.
final class StartupFailed extends StartupState {
  const StartupFailed(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// This version is older than the server accepts: block the app.
final class StartupUpdateRequired extends StartupState {
  const StartupUpdateRequired({this.minVersion});

  final String? minVersion;

  @override
  List<Object?> get props => [minVersion];
}

final class StartupReady extends StartupState {
  const StartupReady(this.config);

  final LaunchConfig config;

  @override
  List<Object?> get props => [config];
}
