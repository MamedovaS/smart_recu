import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';
import 'package:smart_recu/features/auth/logout.dart';
import 'package:smart_recu/features/home/greeting.dart';
import 'package:smart_recu/features/home/preset_dialog.dart';
import 'package:smart_recu/features/home/preset_list.dart';
import 'package:smart_recu/features/home/sensor_panel.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';
import 'package:smart_recu/widgets/responsive_body.dart';
import 'package:smart_recu/widgets/speed_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Preset>> _presets = context.read<PresetService>().all();
  late final Future<User?> _user = context.read<AuthService>().currentUser();
  int _speed = 30;

  void _reload() {
    setState(() => _presets = context.read<PresetService>().all());
  }

  Future<void> _run(Future<void> Function(PresetService) action) async {
    final PresetService service = context.read<PresetService>();
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    try {
      await action(service);
    } on AppException catch (error) {
      messenger.showSnackBar(SnackBar(content: Text(error.message)));
    }
    if (mounted) {
      _reload();
    }
  }

  Future<void> _edit([Preset? preset]) async {
    final Preset? result = await showPresetDialog(context, preset);
    if (result == null) {
      return;
    }
    await _run(
      (PresetService s) =>
          preset == null ? s.add(result.name, result.speed) : s.update(result),
    );
  }

  Future<void> _delete(Preset preset) async {
    final bool ok = await confirmDialog(
      context,
      title: 'Delete preset?',
      message: 'Preset "${preset.name}" will be removed.',
      confirmLabel: 'Delete',
    );
    if (ok) {
      await _run((PresetService s) => s.delete(preset.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        onPressed: _edit,
        icon: const Icon(Icons.add),
        label: const Text('Preset'),
      ),
      body: ResponsiveBody(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Greeting(user: _user),
            SpeedCard(speed: _speed),
            const SizedBox(height: 16),
            const SensorPanel(),
            const SizedBox(height: 24),
            Text('Presets', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            PresetList(
              future: _presets,
              onSelect: (Preset p) => setState(() => _speed = p.speed),
              onEdit: _edit,
              onDelete: _delete,
              onRetry: _reload,
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
