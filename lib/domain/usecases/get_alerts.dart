import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/repositories/alert_repository.dart';

class GetAlertsUseCase {
  final AlertRepository repository;

  GetAlertsUseCase(this.repository);

  Future<List<AlertEntity>> call() async {
    return await repository.getAlerts();
  }
}

class FetchAndSyncAlertsUseCase {
  final AlertRepository repository;

  FetchAndSyncAlertsUseCase(this.repository);

  Future<List<AlertEntity>> call() async {
    return await repository.fetchAndSyncAlerts();
  }
}

class GetFilteredAlertsUseCase {
  final AlertRepository repository;

  GetFilteredAlertsUseCase(this.repository);

  Future<List<AlertEntity>> call(AlertFilter filter) async {
    return await repository.getFilteredAlerts(filter);
  }
}