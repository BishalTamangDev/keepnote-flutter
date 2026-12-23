import 'package:intl/intl.dart';

extension DateTimeFormatting on DateTime {
  /// Formats as `2025-04-11 09:05:03`.
  String get formatted => DateFormat('yyyy-MM-dd HH:mm:ss').format(this);
}
