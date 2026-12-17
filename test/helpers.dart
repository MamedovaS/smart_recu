import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/app/app.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/models/sensor_reading.dart';
import 'package:smart_recu/data/repositories/local_auth_repository.dart';
import 'package:smart_recu/data/repositories/local_preset_repository.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';

class FakeConnectivity implements ConnectivityService {
  FakeConnectivity({this.online = true});

  final bool online;

  @override
  Future<bool> isOnline() async => online;

  @override
  Stream<bool> get onlineChanges => const Stream<bool>.empty();
}

class FakeSensors implements SensorService {
  @override
  Stream<SensorReading> get readings => const Stream<SensorReading>.empty();

  @override
  Future<bool> connect() async => true;

  @override
  void disconnect() {}

  @override
  void dispose() {}
}

Future<SharedPreferences> freshPrefs() async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  return SharedPreferences.getInstance();
}

SmartRecuApp buildApp(SharedPreferences prefs, {bool online = true}) {
  return SmartRecuApp(
    providers: <SingleChildWidget>[
      Provider<AuthService>.value(
        value: AuthService(LocalAuthRepository(prefs)),
      ),
      Provider<PresetService>.value(
        value: PresetService(LocalPresetRepository(prefs)),
      ),
      Provider<ConnectivityService>.value(
        value: FakeConnectivity(online: online),
      ),
      Provider<SensorService>.value(value: FakeSensors()),
    ],
  );
}
