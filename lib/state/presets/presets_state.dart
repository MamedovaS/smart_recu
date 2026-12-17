import 'package:smart_recu/data/models/preset.dart';

enum PresetsStatus { loading, ready, failure }

class PresetsState {
  const PresetsState({
    this.status = PresetsStatus.loading,
    this.presets = const <Preset>[],
    this.speed = 30,
    this.message,
  });

  final PresetsStatus status;
  final List<Preset> presets;

  /// Currently selected fan speed in percent.
  final int speed;

  /// One-shot text for a snack bar, `null` in every other state.
  final String? message;

  PresetsState copyWith({
    PresetsStatus? status,
    List<Preset>? presets,
    int? speed,
    String? message,
  }) {
    return PresetsState(
      status: status ?? this.status,
      presets: presets ?? this.presets,
      speed: speed ?? this.speed,
      message: message,
    );
  }
}
