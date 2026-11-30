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
  /// Compares civil dates in the reference's calendar, independent of time.
  DateTime nextOnOrAfter(DateTime reference) {
    final referenceDay = DateTime.utc(
      reference.year,
      reference.month,
      reference.day,
    );
    var candidate = _inYear(referenceDay.year);
    if (candidate.isBefore(referenceDay)) {
      candidate = _inYear(referenceDay.year + 1);
    }
    return candidate;
  }

  DateTime _inYear(int year) {
    final lastDay = DateTime.utc(year, month + 1, 0).day;
    return DateTime.utc(year, month, day > lastDay ? lastDay : day);
  }
}
