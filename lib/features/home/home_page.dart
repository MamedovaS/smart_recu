import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/models/preset.dart';
import 'package:smart_recu/data/models/user.dart';
import 'package:smart_recu/domain/auth_service.dart';
import 'package:smart_recu/domain/preset_service.dart';
import 'package:smart_recu/features/home/preset_dialog.dart';
import 'package:smart_recu/features/home/preset_tile.dart';
import 'package:smart_recu/widgets/confirm_dialog.dart';
import 'package:smart_recu/widgets/responsive_body.dart';
import 'package:smart_recu/widgets/speed_card.dart';
import 'package:smart_recu/widgets/stat_grid.dart';
import 'package:smart_recu/widgets/stat_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Preset> _presets = const <Preset>[];
  int _speed = 30;
  String _name = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final PresetService presets = context.read<PresetService>();
    final AuthService auth = context.read<AuthService>();
    final List<Preset> list = await presets.all();
    final User? user = await auth.currentUser();
    if (!mounted) {
      return;
    }
    setState(() {
      _presets = list;
      _name = user?.name ?? '';
    });
  }

  Future<void> _run(Future<void> Function(PresetService) action) async {
    final PresetService service = context.read<PresetService>();
    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
    try {
      await action(service);
    } on AppException catch (error) {
      messenger.showSnackBar(SnackBar(content: Text(error.message)));
    }
    await _load();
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
            if (_name.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'Hello, $_name',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            SpeedCard(speed: _speed),
            const SizedBox(height: 16),
            const StatGrid(
              tiles: <StatTile>[
                StatTile(
                    icon: Icons.filter_alt, label: 'Filter', value: '82 %'),
                StatTile(icon: Icons.bolt, label: 'Power', value: '45 W'),
              ],
            ),
            const SizedBox(height: 24),
            Text('Presets', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            for (final Preset preset in _presets)
              PresetTile(
                name: preset.name,
                speed: preset.speed,
                onTap: () => setState(() => _speed = preset.speed),
                onEdit: () => _edit(preset),
                onDelete: () => _delete(preset),
              ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
