import 'package:smart_recu/data/models/sensor_reading.dart';

abstract interface class SensorService {
  Stream<SensorReading> get readings;

  /// Connects to the broker. Returns `false` when it is unreachable.
  Future<bool> connect();

  void disconnect();

  void dispose();
}
