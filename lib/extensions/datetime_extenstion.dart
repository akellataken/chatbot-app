extension DateTimeExtension on DateTime {
  String get formatRelativeDate {
    final now = DateTime.now();
    final diff = now.difference(this);
    if (diff.inDays == 0) {
      return 'Today';
    } else if (diff.inDays == 1) {
      return 'Yesterday';
    } else {
      return '$diff';
    }
  }
}
