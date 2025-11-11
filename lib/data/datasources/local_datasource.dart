import 'package:hive/hive.dart';
import 'package:threat/data/models/alert_model.dart';

abstract class LocalDataSource {
  Future<List<AlertModel>> getAllAlerts();
  Future<AlertModel?> getAlertById(String id);
  Future<void> saveAlerts(List<AlertModel> alerts);
  Future<void> updateAlert(AlertModel alert);
  Future<void> deleteAlert(String id);
  Future<void> clearAllAlerts();
}

class LocalDataSourceImpl implements LocalDataSource {
  static const String _alertBoxName = 'alerts';
  Box<AlertModel>? _alertBox;

  Future<void> init() async {
    _alertBox = await Hive.openBox<AlertModel>(_alertBoxName);
  }

  Future<Box<AlertModel>> get _box async {
    if (_alertBox == null) {
      await init();
    }
    return _alertBox!;
  }

  @override
  Future<List<AlertModel>> getAllAlerts() async {
    final box = await _box;
    return box.values.toList();
  }

  @override
  Future<AlertModel?> getAlertById(String id) async {
    final box = await _box;
    try {
      return box.values.firstWhere(
        (alert) => alert.id == id,
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> saveAlerts(List<AlertModel> alerts) async {
    final box = await _box;
    await box.clear();
    for (final alert in alerts) {
      await box.put(alert.id, alert);
    }
  }

  @override
  Future<void> updateAlert(AlertModel alert) async {
    final box = await _box;
    await box.put(alert.id, alert);
  }

  @override
  Future<void> deleteAlert(String id) async {
    final box = await _box;
    await box.delete(id);
  }

  @override
  Future<void> clearAllAlerts() async {
    final box = await _box;
    await box.clear();
  }
}