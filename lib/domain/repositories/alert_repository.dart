import 'package:threat/domain/entities/alert_entity.dart';

abstract class AlertRepository {
  Future<List<AlertEntity>> getAlerts();
  Future<List<AlertEntity>> fetchAndSyncAlerts();
  Future<AlertEntity?> getAlertById(String id);
  Future<void> acknowledgeAlert(String id);
  Future<void> dismissAlert(String id);
  Future<List<AlertEntity>> getFilteredAlerts(AlertFilter filter);
}