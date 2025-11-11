import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:threat/core/threat_colors.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/presentation/components/severity_chip_widget.dart';

class AlertCard extends StatelessWidget {
  final AlertEntity alert;
  final VoidCallback onCardTap;
  final VoidCallback onAcknowledge;
  final VoidCallback onDismiss;

  const AlertCard({
    Key? key,
    required this.alert,
    required this.onCardTap,
    required this.onAcknowledge,
    required this.onDismiss,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: _getCardColor(theme),
      child: InkWell(
        onTap: onCardTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            SeverityChip(severity: alert.severity),
                            const SizedBox(width: 8),
                            if (alert.isAcknowledged) _buildStatusChip('Acknowledged', ThreatColors.acknowledged),
                            if (alert.isDismissed) _buildStatusChip('Dismissed', ThreatColors.dismissed),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          alert.threatType,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'Source: ${alert.source}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        Text(
                          DateFormat('MMM dd, yyyy HH:mm').format(alert.timestamp),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (!alert.isAcknowledged && !alert.isDismissed) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onAcknowledge,
                        icon: const Icon(Icons.check, size: 16),
                        label: const Text('Acknowledge'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: onDismiss,
                        icon: const Icon(Icons.close, size: 16),
                        label: const Text('Dismiss'),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _getCardColor(ThemeData theme) {
    if (alert.isDismissed) return theme.colorScheme.surfaceContainerHighest;
    if (alert.isAcknowledged) return theme.colorScheme.primaryContainer;
    return theme.colorScheme.surface;
  }

  Widget _buildStatusChip(String label, Color color) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: color,
        ),
      ),
      backgroundColor: color.withValues(alpha: 0.2),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
