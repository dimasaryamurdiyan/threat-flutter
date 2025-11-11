import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/presentation/components/alert_card.dart';
import 'package:threat/presentation/components/filter_dialog.dart';
import 'package:threat/presentation/providers/alert_providers.dart';
import 'package:threat/presentation/screen/alert_detail_screen.dart';

class AlertListScreen extends ConsumerWidget {
  const AlertListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alertState = ref.watch(alertNotifierProvider);
    final alertNotifier = ref.read(alertNotifierProvider.notifier);
    final currentFilter = ref.watch(alertFilterProvider);

    return alertState.when(
      data: (alerts) => _buildAlertList(
        context,
        ref,
        alerts: alerts,
        isLoading: false,
        isRefreshing: false,
        alertNotifier: alertNotifier,
        currentFilter: currentFilter,
      ),
      loading: () => _buildAlertList(
        context,
        ref,
        alerts: const [],
        isLoading: true,
        isRefreshing: false,
        alertNotifier: alertNotifier,
        currentFilter: currentFilter,
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Security Alerts')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Error: $error',
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => alertNotifier.refreshAlerts(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAlertList(
    BuildContext context,
    WidgetRef ref, {
    required List<AlertEntity> alerts,
    required bool isLoading,
    required bool isRefreshing,
    required AlertNotifier alertNotifier,
    required AlertFilter currentFilter,
  }) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Security Alerts',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => _showFilterDialog(context, ref, currentFilter, alertNotifier),
            icon: const Icon(Icons.search),
            tooltip: 'Filter',
          ),
          IconButton(
            onPressed: () => alertNotifier.refreshAlerts(),
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: Stack(
        children: [
          if (isLoading && alerts.isEmpty)
            const Center(child: CircularProgressIndicator())
          else if (alerts.isEmpty && !isLoading)
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'No alerts found',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => alertNotifier.refreshAlerts(),
                    child: const Text('Refresh'),
                  ),
                ],
              ),
            )
          else
            RefreshIndicator(
              onRefresh: () async => alertNotifier.refreshAlerts(),
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: alerts.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final alert = alerts[index];
                  return AlertCard(
                    alert: alert,
                    onCardTap: () => _navigateToDetail(context, alert.id),
                    onAcknowledge: () => alertNotifier.acknowledgeAlert(alert.id),
                    onDismiss: () => alertNotifier.dismissAlert(alert.id),
                  );
                },
              ),
            ),
          if (isRefreshing)
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: LinearProgressIndicator(),
            ),
        ],
      ),
    );
  }

  void _navigateToDetail(BuildContext context, String alertId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => AlertDetailScreen(alertId: alertId),
      ),
    );
  }

  void _showFilterDialog(
    BuildContext context,
    WidgetRef ref,
    AlertFilter currentFilter,
    AlertNotifier alertNotifier,
  ) {
    showDialog(
      context: context,
      builder: (context) => FilterDialog(
        currentFilter: currentFilter,
        onFilterChange: (filter) {
          ref.read(alertFilterProvider.notifier).state = filter;
          alertNotifier.applyFilter(filter);
        },
      ),
    );
  }
}
