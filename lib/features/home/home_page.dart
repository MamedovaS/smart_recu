import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/domain/preset_service.dart';
import 'package:smart_recu/features/auth/logout.dart';
import 'package:smart_recu/features/home/greeting.dart';
import 'package:smart_recu/features/home/preset_actions.dart';
import 'package:smart_recu/features/home/preset_list.dart';
import 'package:smart_recu/features/home/sensor_panel.dart';
import 'package:smart_recu/state/presets/presets_cubit.dart';
import 'package:smart_recu/state/presets/presets_state.dart';
import 'package:smart_recu/widgets/responsive_body.dart';
import 'package:smart_recu/widgets/speed_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PresetsCubit>(
      create: (BuildContext context) =>
          PresetsCubit(context.read<PresetService>())..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<PresetsCubit, PresetsState>(
      listenWhen: (PresetsState a, PresetsState b) => b.message != null,
      listener: (BuildContext context, PresetsState state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.message!)),
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Smart Recu'),
          actions: <Widget>[
            IconButton(
              tooltip: 'Profile',
              icon: const Icon(Icons.person_outline),
              onPressed: () => Navigator.pushNamed(context, Routes.profile),
            ),
            IconButton(
              tooltip: 'Log out',
              icon: const Icon(Icons.logout),
              onPressed: () => confirmAndLogout(context),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => editPreset(context),
          icon: const Icon(Icons.add),
          label: const Text('Preset'),
        ),
        body: ResponsiveBody(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Greeting(),
              BlocBuilder<PresetsCubit, PresetsState>(
                buildWhen: (PresetsState a, PresetsState b) =>
                    a.speed != b.speed,
                builder: (BuildContext context, PresetsState state) =>
                    SpeedCard(speed: state.speed),
              ),
              const SizedBox(height: 16),
              const SensorPanel(),
              const SizedBox(height: 24),
              Text('Presets', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              const PresetList(),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}
