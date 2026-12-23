enum NotePriority {
  low('Low'),
  normal('Normal'),
  high('High');

  const NotePriority(this.title);

  /// Display label. Also the value persisted in the database.
  final String title;

  static NotePriority fromTitle(String? title) {
    return values.firstWhere(
      (priority) => priority.title == title,
      orElse: () => normal,
    );
  }
}
