import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/repositories/alert_repository.dart';

class GetAlertByIdUseCase {
  final AlertRepository repository;

  GetAlertByIdUseCase(this.repository);

  Future<AlertEntity?> call(String id) async {
    return await repository.getAlertById(id);
  }
}

class AcknowledgeAlertUseCase {
  final AlertRepository repository;

  AcknowledgeAlertUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.acknowledgeAlert(id);
  }
}

class DismissAlertUseCase {
  final AlertRepository repository;

  DismissAlertUseCase(this.repository);

  Future<void> call(String id) async {
    return await repository.dismissAlert(id);
  }
}