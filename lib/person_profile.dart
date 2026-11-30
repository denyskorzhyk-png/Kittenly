import 'birthday.dart';

final class PersonProfile {
  PersonProfile({
    required String id,
    required String name,
    required this.birthday,
  }) : id = id.trim(),
       name = name.trim() {
    if (this.id.isEmpty || this.name.isEmpty) {
      throw ArgumentError('A profile needs an identifier and a name');
    }
  }

  final String id;
  final String name;
  final Birthday birthday;
}
