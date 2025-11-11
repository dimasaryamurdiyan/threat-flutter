import 'package:flutter/material.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/entities/alert_severity.dart';


class FilterDialog extends StatefulWidget {
  final AlertFilter currentFilter;
  final Function(AlertFilter) onFilterChange;

  const FilterDialog({
    Key? key,
    required this.currentFilter,
    required this.onFilterChange,
  }) : super(key: key);

  @override
  State<FilterDialog> createState() => _FilterDialogState();
}

class _FilterDialogState extends State<FilterDialog> {
  late AlertSeverity? selectedSeverity;
  late TextEditingController threatTypeController;
  late bool showAcknowledged;
  late bool showDismissed;

  @override
  void initState() {
    super.initState();
    selectedSeverity = widget.currentFilter.severity;
    threatTypeController = TextEditingController(
      text: widget.currentFilter.threatType ?? '',
    );
    showAcknowledged = widget.currentFilter.showAcknowledged;
    showDismissed = widget.currentFilter.showDismissed;
  }

  @override
  void dispose() {
    threatTypeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Filter Alerts'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Severity', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Column(
              children: [
                RadioListTile<AlertSeverity?>(
                  title: const Text('All'),
                  value: null,
                  groupValue: selectedSeverity,
                  onChanged: (value) => setState(() => selectedSeverity = value),
                  dense: true,
                ),
                ...AlertSeverity.values.map(
                  (severity) => RadioListTile<AlertSeverity?>(
                    title: Text(severity.displayName),
                    value: severity,
                    groupValue: selectedSeverity,
                    onChanged: (value) => setState(() => selectedSeverity = value),
                    dense: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Threat Type', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            TextField(
              controller: threatTypeController,
              decoration: const InputDecoration(
                labelText: 'Search threat type',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
            const SizedBox(height: 16),
            Text('Status', style: theme.textTheme.titleSmall),
            const SizedBox(height: 8),
            Column(
              children: [
                CheckboxListTile(
                  title: const Text('Show Acknowledged'),
                  value: showAcknowledged,
                  onChanged: (value) => setState(() => showAcknowledged = value ?? true),
                  dense: true,
                ),
                CheckboxListTile(
                  title: const Text('Show Dismissed'),
                  value: showDismissed,
                  onChanged: (value) => setState(() => showDismissed = value ?? true),
                  dense: true,
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final filter = AlertFilter(
              severity: selectedSeverity,
              threatType: threatTypeController.text.isNotEmpty
                  ? threatTypeController.text
                  : null,
              showAcknowledged: showAcknowledged,
              showDismissed: showDismissed,
            );
            widget.onFilterChange(filter);
            Navigator.of(context).pop();
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
