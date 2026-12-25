import 'package:equatable/equatable.dart';

/// App-wide lock state (DATA-05, D-01).
///
/// [locked] decides whether the lock layer covers the app; [obscured] is the
/// privacy overlay shown while the app is in the background.
final class AppLockState extends Equatable {
  const AppLockState({
    required this.pinEnabled,
    required this.locked,
    this.obscured = false,
    this.epoch = 0,
  });

  /// Whether a PIN is configured (`StorageKeys.pinConfigured`).
  final bool pinEnabled;

  /// Whether the lock screen covers the app.
  final bool locked;

  /// Whether the privacy overlay covers the app.
  final bool obscured;

  /// Counts lock episodes. Every return past the timeout starts a new one,
  /// also when the app was already locked, so no proof given on the lock
  /// layer outlives the episode it was given in. Only ever grows.
  final int epoch;

  AppLockState copyWith({
    bool? pinEnabled,
    bool? locked,
    bool? obscured,
    int? epoch,
  }) => AppLockState(
    pinEnabled: pinEnabled ?? this.pinEnabled,
    locked: locked ?? this.locked,
    obscured: obscured ?? this.obscured,
    epoch: epoch ?? this.epoch,
  );

  @override
  List<Object?> get props => [pinEnabled, locked, obscured, epoch];
}
