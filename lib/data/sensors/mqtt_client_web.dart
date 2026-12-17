import 'package:mqtt_client/mqtt_browser_client.dart';
import 'package:mqtt_client/mqtt_client.dart';

/// Browser: only WebSockets are available.
MqttClient createMqttClient(String clientId) {
  return MqttBrowserClient.withPort(
    'ws://broker.hivemq.com/mqtt',
    clientId,
    8000,
  );
}
