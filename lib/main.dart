import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:threat/core/app_initialization.dart';
import 'package:threat/presentation/screen/alert_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitialization.init();
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Security Alert Companion',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AlertListScreen(),
    );
  }
}
