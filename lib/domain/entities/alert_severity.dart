enum AlertSeverity {
  low('Low', 'Low'),
  medium('Medium', 'Medium'),
  high('High', 'High'),
  critical('Critical', 'Critical');

  const AlertSeverity(this.value, this.displayName);

  final String value;
  final String displayName;

  static AlertSeverity fromString(String value) {
    return AlertSeverity.values.firstWhere(
      (e) => e.value.toLowerCase() == value.toLowerCase(),
      orElse: () => AlertSeverity.medium,
    );
  }
}