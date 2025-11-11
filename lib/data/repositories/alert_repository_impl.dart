import 'package:threat/data/datasources/local_datasource.dart';
import 'package:threat/data/datasources/remote_datasource.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/repositories/alert_repository.dart';

class AlertRepositoryImpl implements AlertRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  AlertRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<AlertEntity>> getAlerts() async {
    final localAlerts = await localDataSource.getAllAlerts();
    return localAlerts.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<AlertEntity>> fetchAndSyncAlerts() async {
    try {
      final remoteAlerts = await remoteDataSource.getAlerts();
      await localDataSource.saveAlerts(remoteAlerts);
      return remoteAlerts.map((model) => model.toEntity()).toList();
    } catch (e) {
      final localAlerts = await localDataSource.getAllAlerts();
      return localAlerts.map((model) => model.toEntity()).toList();
    }
  }

  @override
  Future<AlertEntity?> getAlertById(String id) async {
    try {
      final alertModel = await localDataSource.getAlertById(id);
      return alertModel?.toEntity();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> acknowledgeAlert(String id) async {
    try {
      final alertModel = await localDataSource.getAlertById(id);
      if (alertModel != null) {
        final updatedAlert = alertModel.copyWith(isAcknowledged: true);
        await localDataSource.updateAlert(updatedAlert);
      }
    } catch (e) {
      throw Exception('Failed to acknowledge alert: $e');
    }
  }

  @override
  Future<void> dismissAlert(String id) async {
    try {
      final alertModel = await localDataSource.getAlertById(id);
      if (alertModel != null) {
        final updatedAlert = alertModel.copyWith(isDismissed: true);
        await localDataSource.updateAlert(updatedAlert);
      }
    } catch (e) {
      throw Exception('Failed to dismiss alert: $e');
    }
  }

  @override
  Future<List<AlertEntity>> getFilteredAlerts(AlertFilter filter) async {
    final allAlerts = await getAlerts();

    return allAlerts.where((alert) {
      bool matchesSeverity = filter.severity == null || alert.severity == filter.severity;
      bool matchesThreatType = filter.threatType == null ||
          alert.threatType.toLowerCase().contains(filter.threatType!.toLowerCase());
      bool matchesAcknowledged = filter.showAcknowledged || !alert.isAcknowledged;
      bool matchesDismissed = filter.showDismissed || !alert.isDismissed;

      return matchesSeverity && matchesThreatType && matchesAcknowledged && matchesDismissed;
    }).toList();
  }
}