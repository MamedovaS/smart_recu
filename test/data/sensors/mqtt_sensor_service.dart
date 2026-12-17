import 'dart:async';

import 'package:mqtt_client/mqtt_client.dart';
import 'package:smart_recu/data/models/sensor_reading.dart';
import 'package:smart_recu/data/sensors/mqtt_client_web.dart'
    if (dart.library.io) 'package:smart_recu/data/sensors/mqtt_client_io.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';

/// Subscribes to `<baseTopic>/#` on a public MQTT broker.
/// A message on `<baseTopic>/indoor_temp` with payload `22.5` becomes
/// `SensorReading('indoor_temp', 22.5)`.
class MqttSensorService implements SensorService {
  MqttSensorService({this.baseTopic = 'smart_recu/dd8'});

  final String baseTopic;
  final StreamController<SensorReading> _controller =
      StreamController<SensorReading>.broadcast();
  late final String _clientId =
      'smart_recu_${DateTime.now().millisecondsSinceEpoch}';
  late final MqttClient _client = createMqttClient(_clientId);
  StreamSubscription<List<MqttReceivedMessage<MqttMessage>>>? _updates;

  @override
  Stream<SensorReading> get readings => _controller.stream;

  @override
  Future<bool> connect() async {
    if (_client.connectionStatus?.state == MqttConnectionState.connected) {
      return true;
    }
    _client
      ..keepAlivePeriod = 20
      ..logging(on: false)
      ..connectionMessage =
          MqttConnectMessage().withClientIdentifier(_clientId).startClean();
    try {
      await _client.connect();
    } on Exception {
      _client.disconnect();
      return false;
    }
    if (_client.connectionStatus?.state != MqttConnectionState.connected) {
      _client.disconnect();
      return false;
    }
    _client.subscribe('$baseTopic/#', MqttQos.atMostOnce);
    await _updates?.cancel();
    _updates = _client.updates?.listen(_onMessages);
    return true;
  }

  void _onMessages(List<MqttReceivedMessage<MqttMessage>> messages) {
    for (final MqttReceivedMessage<MqttMessage> message in messages) {
      final MqttPublishMessage payload = message.payload as MqttPublishMessage;
      final String text = MqttPublishPayload.bytesToStringAsString(
        payload.payload.message,
      );
      final double? value = double.tryParse(text.trim());
      if (value != null) {
        _controller.add(SensorReading(message.topic.split('/').last, value));
      }
    }
  }

  @override
  void disconnect() => _client.disconnect();

  @override
  void dispose() {
    _updates?.cancel();
    _client.disconnect();
    _controller.close();
  }
}
