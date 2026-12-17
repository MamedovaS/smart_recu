/// One value received from the recuperator sensors, e.g. indoor_temp = 22.5.
class SensorReading {
  const SensorReading(this.metric, this.value);

  final String metric;
  final double value;
}
