import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:threat/core/threat_colors.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/presentation/components/severity_chip_widget.dart';
import 'package:threat/presentation/providers/alert_providers.dart';

class AlertDetailScreen extends ConsumerWidget {
  final String alertId;

  const AlertDetailScreen({
    super.key,
    required this.alertId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final alert = ref.watch(alertByIdProvider(alertId));
    final alertNotifier = ref.read(alertNotifierProvider.notifier);

    if (alert == null) {
      return _buildNotFoundScreen(context);
    }

    return _buildDetailScreen(context, alert, alertNotifier);
  }

  Widget _buildNotFoundScreen(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Details'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: _buildNotFoundWidget(context),
    );
  }

  Widget _buildDetailScreen(BuildContext context, AlertEntity alert, AlertNotifier alertNotifier) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Details'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeaderCard(context, alert),
            const SizedBox(height: 16),
            _buildDetailsCard(context, alert),
            const SizedBox(height: 16),
            if (!alert.isAcknowledged && !alert.isDismissed)
              _buildActionButtons(context, alert, alertNotifier),
          ],
        ),
      ),
    );
  }

  Widget _buildNotFoundWidget(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Alert not found',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Go Back'),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context, AlertEntity alert) {
    final theme = Theme.of(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SeverityChip(severity: alert.severity),
                const SizedBox(width: 8),
                if (alert.isAcknowledged)
                  Chip(
                    label: const Text('Acknowledged'),
                    backgroundColor: ThreatColors.acknowledged.withValues(alpha: 0.2),
                    labelStyle: const TextStyle(color: ThreatColors.acknowledged),
                  ),
                if (alert.isDismissed)
                  Chip(
                    label: const Text('Dismissed'),
                    backgroundColor: ThreatColors.dismissed.withValues(alpha: 0.2),
                    labelStyle: const TextStyle(color: ThreatColors.dismissed),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              alert.threatType,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsCard(BuildContext context, AlertEntity alert) {
    final theme = Theme.of(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Details',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _buildDetailRow('Alert ID', alert.id),
            _buildDetailRow('Source', alert.source),
            _buildDetailRow('Severity', alert.severity.displayName),
            _buildDetailRow('Threat Type', alert.threatType),
            _buildDetailRow(
              'Timestamp',
              DateFormat('MMM dd, yyyy HH:mm:ss').format(alert.timestamp),
            ),
            _buildDetailRow('Status', _getStatusText(alert)),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText(AlertEntity alert) {
    if (alert.isDismissed) return 'Dismissed';
    if (alert.isAcknowledged) return 'Acknowledged';
    return 'Active';
  }

  Widget _buildActionButtons(BuildContext context, AlertEntity alert, AlertNotifier alertNotifier) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () async {
              await alertNotifier.acknowledgeAlert(alert.id);
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.check, size: 18),
            label: const Text('Acknowledge'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () async {
              await alertNotifier.dismissAlert(alert.id);
              if (context.mounted) {
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.close, size: 18),
            label: const Text('Dismiss'),
          ),
        ),
      ],
    );
  }
}
