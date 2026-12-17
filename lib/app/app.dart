import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:smart_recu/app/routes.dart';

class SmartRecuApp extends StatelessWidget {
  const SmartRecuApp({required this.providers, super.key});

  /// Services created once in `main` and shared with the whole widget tree.
  final List<SingleChildWidget> providers;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: providers,
      child: MaterialApp(
        title: 'Smart Recu',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        initialRoute: Routes.splash,
        routes: Routes.table,
      ),
    );
  }
}
