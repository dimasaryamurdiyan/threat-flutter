import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/usecases/get_alerts.dart';
import 'package:threat/domain/usecases/manage_alert.dart';

class AlertNotifier extends StateNotifier<AsyncValue<List<AlertEntity>>> {
  final GetAlertsUseCase _getAlertsUseCase;
  final FetchAndSyncAlertsUseCase _fetchAndSyncAlertsUseCase;
  final AcknowledgeAlertUseCase _acknowledgeAlertUseCase;
  final DismissAlertUseCase _dismissAlertUseCase;
  AlertFilter _currentFilter = const AlertFilter();
  List<AlertEntity> _allAlerts = [];

  AlertNotifier(
    this._getAlertsUseCase,
    this._fetchAndSyncAlertsUseCase,
    this._acknowledgeAlertUseCase,
    this._dismissAlertUseCase,
  ) : super(const AsyncValue.loading()) {
    _initializeAlerts();
  }

  Future<void> _initializeAlerts() async {
    try {
      _allAlerts = await _getAlertsUseCase();

      if (_allAlerts.isEmpty) {
        await _fetchFromAPI();
      } else {
        _applyCurrentFilter();
      }
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  Future<void> _fetchFromAPI() async {
    try {
      _allAlerts = await _fetchAndSyncAlertsUseCase();
      _applyCurrentFilter();
    } catch (error, stackTrace) {
      state = AsyncValue.error(error, stackTrace);
    }
  }

  void _applyCurrentFilter() {
    final filteredAlerts = _applyFilterToAlerts(_allAlerts, _currentFilter);
    state = AsyncValue.data(filteredAlerts);
  }

  Future<void> refreshAlerts() async {
    // Only refresh from API when explicitly requested
    await _fetchFromAPI();
  }

  Future<void> applyFilter(AlertFilter filter) async {
    _currentFilter = filter;
    _applyCurrentFilter();
  }

  List<AlertEntity> _applyFilterToAlerts(List<AlertEntity> alerts, AlertFilter filter) {
    return alerts.where((alert) {
      bool matchesSeverity = filter.severity == null || alert.severity == filter.severity;
      bool matchesThreatType = filter.threatType == null ||
          alert.threatType.toLowerCase().contains(filter.threatType!.toLowerCase());
      bool matchesAcknowledged = filter.showAcknowledged || !alert.isAcknowledged;
      bool matchesDismissed = filter.showDismissed || !alert.isDismissed;

      return matchesSeverity && matchesThreatType && matchesAcknowledged && matchesDismissed;
    }).toList();
  }

  Future<void> acknowledgeAlert(String id) async {
    try {
      await _acknowledgeAlertUseCase(id);

      _allAlerts = _allAlerts.map((alert) {
        if (alert.id == id) {
          return alert.copyWith(isAcknowledged: true);
        }
        return alert;
      }).toList();

      _applyCurrentFilter();
    } catch (error) {
      state = AsyncValue.error(error, StackTrace.current);
    }
  }

  Future<void> dismissAlert(String id) async {
    try {
      await _dismissAlertUseCase(id);

      _allAlerts = _allAlerts.map((alert) {
        if (alert.id == id) {
          return alert.copyWith(isDismissed: true);
        }
        return alert;
      }).toList();

      _applyCurrentFilter();
    } catch (error) {
      state = AsyncValue.error(error, StackTrace.current);
    }
  }
}