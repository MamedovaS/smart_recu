import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_recu/app/app.dart';
import 'package:smart_recu/app/providers.dart';
import 'package:smart_recu/core/api_config.dart';
import 'package:smart_recu/data/api/api_client.dart';
import 'package:smart_recu/data/api/session_store.dart';
import 'package:smart_recu/data/connectivity/plus_connectivity_service.dart';
import 'package:smart_recu/data/repositories/api_auth_repository.dart';
import 'package:smart_recu/data/repositories/api_preset_repository.dart';
import 'package:smart_recu/data/sensors/mqtt_sensor_service.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final SessionStore session = SessionStore(prefs);
  final ApiClient api = ApiClient(baseUrl: ApiConfig.baseUrl, session: session);

  runApp(
    SmartRecuApp(
      providers: buildProviders(
        auth: AuthService(ApiAuthRepository(api, session)),
        presets: PresetService(ApiPresetRepository(api, session)),
        network: PlusConnectivityService(),
        sensors: MqttSensorService(),
      ),
    ),
  );
}
