import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/single_child_widget.dart';
import 'package:smart_recu/app/auth_gate.dart';
import 'package:smart_recu/app/routes.dart';
import 'package:smart_recu/state/auth/auth_cubit.dart';
import 'package:smart_recu/state/auth/auth_state.dart';

final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

class SmartRecuApp extends StatelessWidget {
  const SmartRecuApp({required this.providers, super.key});

  final List<SingleChildWidget> providers;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: providers,
      child: MaterialApp(
        title: 'Smart Recu',
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: messengerKey,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
          useMaterial3: true,
        ),
        home: const AuthGate(),
        routes: Routes.table,
        builder: (BuildContext context, Widget? child) {
          return BlocListener<AuthCubit, AuthState>(
            listenWhen: (AuthState _, AuthState now) => now.message != null,
            listener: (BuildContext context, AuthState state) {
              messengerKey.currentState
                ?..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(state.message!)));
            },
            child: child ?? const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
