import 'package:hive/hive.dart';
import 'package:threat/domain/entities/alert_entity.dart';
import 'package:threat/domain/entities/alert_severity.dart';

part 'alert_model.g.dart';

@HiveType(typeId: 0)
class AlertModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String severity;

  @HiveField(2)
  final String source;

  @HiveField(3)
  final String threatType;

  @HiveField(4)
  final DateTime timestamp;

  @HiveField(5)
  final bool isAcknowledged;

  @HiveField(6)
  final bool isDismissed;

  AlertModel({
    required this.id,
    required this.severity,
    required this.source,
    required this.threatType,
    required this.timestamp,
    this.isAcknowledged = false,
    this.isDismissed = false,
  });

  factory AlertModel.fromJson(Map<String, dynamic> json) {
    return AlertModel(
      id: json['id'] as String,
      severity: json['severity'] as String,
      source: json['source'] as String,
      threatType: json['threat_type'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isAcknowledged: false,
      isDismissed: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'severity': severity,
      'source': source,
      'threat_type': threatType,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  AlertEntity toEntity() {
    return AlertEntity(
      id: id,
      severity: AlertSeverity.fromString(severity),
      source: source,
      threatType: threatType,
      timestamp: timestamp,
      isAcknowledged: isAcknowledged,
      isDismissed: isDismissed,
    );
  }

  factory AlertModel.fromEntity(AlertEntity entity) {
    return AlertModel(
      id: entity.id,
      severity: entity.severity.value,
      source: entity.source,
      threatType: entity.threatType,
      timestamp: entity.timestamp,
      isAcknowledged: entity.isAcknowledged,
      isDismissed: entity.isDismissed,
    );
  }

  AlertModel copyWith({
    String? id,
    String? severity,
    String? source,
    String? threatType,
    DateTime? timestamp,
    bool? isAcknowledged,
    bool? isDismissed,
  }) {
    return AlertModel(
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