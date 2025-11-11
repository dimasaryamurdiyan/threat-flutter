import 'package:hive_flutter/hive_flutter.dart';
import 'package:threat/data/models/alert_model.dart';

class AppInitialization {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(AlertModelAdapter());
  }
}