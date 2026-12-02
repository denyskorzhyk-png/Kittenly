import '../lib/birthday.dart';
import '../lib/person_profile.dart';
import 'checks.dart';

void checkLocalCore() {
  final birthday = Birthday(1, 2);
  check(
    birthday.nextOnOrAfter(DateTime.utc(2027, 1, 2, 12)) ==
        DateTime.utc(2027, 1, 2),
    'a birthday remains current after midnight on the same day',
  );
  check(
    birthday.nextOnOrAfter(DateTime(2027, 1, 2, 23, 45)) ==
        DateTime.utc(2027, 1, 2),
    'a local reference uses its civil day',
  );
  final profile = PersonProfile(
    id: ' demo-01 ',
    name: ' Зразок ',
    birthday: birthday,
  );
  check(
    profile.id == 'demo-01' && profile.name == 'Зразок',
    'profile trims input',
  );
  rejects(
    () => PersonProfile(id: 'demo-01', name: ' ', birthday: birthday),
    'blank name rejected',
  );
  rejects(() => Birthday(4, 31), 'invalid date rejected');
  check(
    birthday.nextOnOrAfter(DateTime.utc(2026, 12, 31)) ==
        DateTime.utc(2027, 1, 2),
    'year rollover',
  );
  check(
    Birthday(2, 29).nextOnOrAfter(DateTime.utc(2027, 1)) ==
        DateTime.utc(2027, 2, 28),
    'common-year February 29 policy',
  );
  check(
    Birthday(2, 29).nextOnOrAfter(DateTime.utc(2027, 2, 28, 23, 59)) ==
        DateTime.utc(2027, 2, 28),
    'common-year fallback remains current through its last minute',
  );
  check(
    Birthday(2, 29).nextOnOrAfter(DateTime.utc(2028, 1)) ==
        DateTime.utc(2028, 2, 29),
    'leap-year February 29',
  );
  check(
    Birthday(2, 29).nextOnOrAfter(DateTime.utc(2027, 3, 1)) ==
        DateTime.utc(2028, 2, 29),
    'next leap-year birthday after the common-year fallback',
  );
}

void main() => checkLocalCore();
