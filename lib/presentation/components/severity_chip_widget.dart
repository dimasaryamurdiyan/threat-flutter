import 'package:flutter/material.dart';
import 'package:threat/core/threat_colors.dart';
import 'package:threat/domain/entities/alert_severity.dart';


class SeverityChip extends StatelessWidget {
    final AlertSeverity severity;

    const SeverityChip({
      Key? key,
      required this.severity,
    }) : super(key: key);

    @override
    Widget build(BuildContext context) {
      final (backgroundColor, textColor) = _getSeverityColors(severity);

      return Chip(
        label: Text(
          severity.displayName,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      );
    }

    (Color, Color) _getSeverityColors(AlertSeverity severity) {
      switch (severity) {
        case AlertSeverity.critical:
          return (ThreatColors.critical, Colors.white);
        case AlertSeverity.high:
          return (ThreatColors.high, Colors.white);
        case AlertSeverity.medium:
          return (ThreatColors.medium, Colors.black);
        case AlertSeverity.low:
          return (ThreatColors.low, Colors.white);
      }
    }
  }
