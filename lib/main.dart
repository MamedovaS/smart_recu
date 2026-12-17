import 'package:flutter/material.dart';
import 'package:smart_recu/recuperator_page.dart';

void main() => runApp(const SmartRecuApp());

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
      home: const RecuperatorPage(),
    );
  }
}
