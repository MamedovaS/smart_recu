import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

/// Android, iOS and desktop: plain TCP connection.
MqttClient createMqttClient(String clientId) {
  return MqttServerClient.withPort('broker.hivemq.com', clientId, 1883);
}
