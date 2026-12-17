import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/models/sensor_reading.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';
import 'package:smart_recu/state/sensors/sensor_state.dart';

/// Live MQTT values plus the state of the internet connection.
class SensorCubit extends Cubit<SensorState> {
  SensorCubit(this._sensors, this._network) : super(const SensorState());

  final SensorService _sensors;
  final ConnectivityService _network;
  StreamSubscription<SensorReading>? _readings;
  StreamSubscription<bool>? _changes;

  Future<void> start() async {
    _readings = _sensors.readings.listen(_onReading);
    _changes = _network.onlineChanges.listen(_onNetwork);
    final bool online = await _network.isOnline();
    if (isClosed) {
      return;
    }
    emit(state.copyWith(online: online));
    if (online) {
      await _connect();
    }
  }

  Future<void> _connect() async {
    final bool ok = await _sensors.connect();
    if (!isClosed) {
      emit(state.copyWith(connected: ok));
    }
  }

  void _onReading(SensorReading reading) {
    emit(
      state.copyWith(
        values: <String, double>{
          ...state.values,
          reading.metric: reading.value
        },
      ),
    );
  }

  void _onNetwork(bool online) {
    emit(state.copyWith(online: online, connected: state.connected && online));
    if (online) {
      _connect();
    } else {
      _sensors.disconnect();
    }
  }

  @override
  Future<void> close() async {
    await _readings?.cancel();
    await _changes?.cancel();
    _sensors.dispose();
    return super.close();
  }
}
