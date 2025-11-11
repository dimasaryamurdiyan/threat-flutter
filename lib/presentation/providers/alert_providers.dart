import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:threat/data/datasources/local_datasource.dart';
import 'package:threat/data/datasources/remote_datasource.dart';
import 'package:threat/data/repositories/alert_repository_impl.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/repositories/alert_repository.dart';
import 'package:threat/domain/usecases/get_alerts.dart';
import 'package:threat/domain/usecases/manage_alert.dart';
import 'package:threat/presentation/providers/alert_notifier.dart';

// Export the notifier for easy access
export 'alert_notifier.dart';

final httpClientProvider = Provider<http.Client>((ref) {
  return http.Client();
});

final localDataSourceProvider = Provider<LocalDataSource>((ref) {
  final dataSource = LocalDataSourceImpl();
  return dataSource;
});

final remoteDataSourceProvider = Provider<RemoteDataSource>((ref) {
  final client = ref.read(httpClientProvider);
  return RemoteDataSourceImpl(client: client);
});

final alertRepositoryProvider = Provider<AlertRepository>((ref) {
  final localDataSource = ref.read(localDataSourceProvider);
  final remoteDataSource = ref.read(remoteDataSourceProvider);
  return AlertRepositoryImpl(
    localDataSource: localDataSource,
    remoteDataSource: remoteDataSource,
  );
});

final getAlertsUseCaseProvider = Provider<GetAlertsUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return GetAlertsUseCase(repository);
});

final fetchAndSyncAlertsUseCaseProvider = Provider<FetchAndSyncAlertsUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return FetchAndSyncAlertsUseCase(repository);
});

final getFilteredAlertsUseCaseProvider = Provider<GetFilteredAlertsUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return GetFilteredAlertsUseCase(repository);
});

final getAlertByIdUseCaseProvider = Provider<GetAlertByIdUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return GetAlertByIdUseCase(repository);
});

final acknowledgeAlertUseCaseProvider = Provider<AcknowledgeAlertUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return AcknowledgeAlertUseCase(repository);
});

final dismissAlertUseCaseProvider = Provider<DismissAlertUseCase>((ref) {
  final repository = ref.read(alertRepositoryProvider);
  return DismissAlertUseCase(repository);
});

final alertFilterProvider = StateProvider<AlertFilter>((ref) {
  return const AlertFilter();
});

final alertListProvider = FutureProvider<List<AlertEntity>>((ref) async {
  final getAlertsUseCase = ref.read(getAlertsUseCaseProvider);
  return await getAlertsUseCase();
});

final filteredAlertListProvider = FutureProvider<List<AlertEntity>>((ref) async {
  final getFilteredAlertsUseCase = ref.read(getFilteredAlertsUseCaseProvider);
  final filter = ref.watch(alertFilterProvider);
  return await getFilteredAlertsUseCase(filter);
});

final alertByIdProvider = Provider.family<AlertEntity?, String>((ref, id) {
  // Watch the alert notifier to automatically refresh when alerts change
  final alertState = ref.watch(alertNotifierProvider);

  return alertState.whenOrNull(
    data: (alerts) {
      try {
        return alerts.firstWhere((alert) => alert.id == id);
      } catch (e) {
        return null;
      }
    },
  );
});


final alertNotifierProvider = StateNotifierProvider<AlertNotifier, AsyncValue<List<AlertEntity>>>((ref) {
  final getAlertsUseCase = ref.read(getAlertsUseCaseProvider);
  final fetchAndSyncAlertsUseCase = ref.read(fetchAndSyncAlertsUseCaseProvider);
  final acknowledgeAlertUseCase = ref.read(acknowledgeAlertUseCaseProvider);
  final dismissAlertUseCase = ref.read(dismissAlertUseCaseProvider);

  return AlertNotifier(
    getAlertsUseCase,
    fetchAndSyncAlertsUseCase,
    acknowledgeAlertUseCase,
    dismissAlertUseCase,
  );
});