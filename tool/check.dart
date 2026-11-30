import '../test/gift_note_checks.dart';
import '../test/greeting_checks.dart';
import '../test/local_core_checks.dart';

Future<void> main() async {
  checkLocalCore();
  checkGiftNotes();
  await checkGreetings();
}
