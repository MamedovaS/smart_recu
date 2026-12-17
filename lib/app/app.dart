import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/app/routes.dart';

class SmartRecuApp extends StatelessWidget {
  const SmartRecuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Recu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      initialRoute: Routes.login,
      routes: Routes.table,
    );
  }
}
