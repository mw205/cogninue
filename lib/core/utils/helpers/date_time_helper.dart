extension DateTimeHelper on DateTime {
  bool isFutureDate() {
    return isAfter(DateTime.now());
  }

  bool isPastDate() {
    return isBefore(DateTime.now());
  }

  String format(String format) {
    if (format == 'yyyy-MM-dd') {
      return '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';
    }
    return toIso8601String();
  }
}
