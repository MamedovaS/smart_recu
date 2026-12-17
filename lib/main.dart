import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/app/app.dart';
import 'package:smart_recu/core/api_config.dart';
import 'package:smart_recu/data/api/api_client.dart';
import 'package:smart_recu/data/api/session_store.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/connectivity/plus_connectivity_service.dart';
import 'package:smart_recu/data/repositories/api_auth_repository.dart';
import 'package:smart_recu/data/repositories/api_preset_repository.dart';
import 'package:smart_recu/data/sensors/mqtt_sensor_service.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final SessionStore session = SessionStore(prefs);
  final ApiClient api = ApiClient(baseUrl: ApiConfig.baseUrl, session: session);

  runApp(
    SmartRecuApp(
      providers: <SingleChildWidget>[
        Provider<AuthService>.value(
          value: AuthService(ApiAuthRepository(api, session)),
        ),
        Provider<PresetService>.value(
          value: PresetService(ApiPresetRepository(api, session)),
        ),
        Provider<ConnectivityService>.value(value: PlusConnectivityService()),
        Provider<SensorService>(
          create: (_) => MqttSensorService(),
          dispose: (_, SensorService service) => service.dispose(),
        ),
      ],
    ),
  );
}
