class SensorState {
  const SensorState({
    this.values = const <String, double>{},
    this.online = true,
    this.connected = false,
  });

  final Map<String, double> values;
  final bool online;
  final bool connected;

  SensorState copyWith({
    Map<String, double>? values,
    bool? online,
    bool? connected,
  }) {
    return SensorState(
      values: values ?? this.values,
      online: online ?? this.online,
      connected: connected ?? this.connected,
    );
  }
}
