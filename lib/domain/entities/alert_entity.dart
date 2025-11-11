import 'alert_severity.dart';

class AlertEntity {
  final String id;
  final AlertSeverity severity;
  final String source;
  final String threatType;
  final DateTime timestamp;
  final bool isAcknowledged;
  final bool isDismissed;

  AlertEntity({
    required this.id,
    required this.severity,
    required this.source,
    required this.threatType,
    required this.timestamp,
    this.isAcknowledged = false,
    this.isDismissed = false,
  });

  AlertEntity copyWith({
    String? id,
    AlertSeverity? severity,
    String? source,
    String? threatType,
    DateTime? timestamp,
    bool? isAcknowledged,
    bool? isDismissed,
  }) {
    return AlertEntity(
      id: id ?? this.id,
      severity: severity ?? this.severity,
      source: source ?? this.source,
      threatType: threatType ?? this.threatType,
      timestamp: timestamp ?? this.timestamp,
      isAcknowledged: isAcknowledged ?? this.isAcknowledged,
      isDismissed: isDismissed ?? this.isDismissed,
    );
  }
}

class AlertFilter {
  final AlertSeverity? severity;
  final String? threatType;
  final bool showAcknowledged;
  final bool showDismissed;

  const AlertFilter({
    this.severity,
    this.threatType,
    this.showAcknowledged = true,
    this.showDismissed = false,
  });

  AlertFilter copyWith({
    AlertSeverity? severity,
    String? threatType,
    bool? showAcknowledged,
    bool? showDismissed,
  }) {
    return AlertFilter(
      severity: severity ?? this.severity,
      threatType: threatType,
      showAcknowledged: showAcknowledged ?? this.showAcknowledged,
      showDismissed: showDismissed ?? this.showDismissed,
    );
  }
}