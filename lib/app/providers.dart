import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';
import 'package:smart_recu/data/sensors/sensor_service.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/sensors/sensor_cubit.dart';

/// Services are created once (in `main`), cubits are created from them here.
List<SingleChildWidget> buildProviders({
  required AuthService auth,
  required PresetService presets,
  required ConnectivityService network,
  required SensorService sensors,
}) {
  return <SingleChildWidget>[
    RepositoryProvider<PresetService>.value(value: presets),
    BlocProvider<AuthCubit>(
      create: (_) => AuthCubit(auth, network)..restore(),
    ),
    BlocProvider<SensorCubit>(
      create: (_) => SensorCubit(sensors, network)..start(),
    ),
  ];
}
