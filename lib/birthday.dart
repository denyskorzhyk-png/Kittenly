final class Birthday {
  Birthday(this.month, this.day) {
    final date = DateTime.utc(2000, month, day);
    if (date.month != month || date.day != day) {
      throw ArgumentError('Invalid birthday month and day');
    }
  }

  final int month;
  final int day;

  /// Uses February 28 in common years. Kittenly has yet to validate this rule.
  DateTime nextOnOrAfter(DateTime reference) {
    var candidate = _inYear(reference.year);
    if (candidate.isBefore(reference)) {
      candidate = _inYear(reference.year + 1);
    }
    return candidate;
  }

  DateTime _inYear(int year) {
    final lastDay = DateTime.utc(year, month + 1, 0).day;
    return DateTime.utc(year, month, day > lastDay ? lastDay : day);
  }
}
