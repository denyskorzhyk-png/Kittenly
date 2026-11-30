import '../lib/gift_note.dart';
import 'checks.dart';

void checkGiftNotes() {
  final note = GiftNote(profileId: 'demo-01', text: ' Книжка ');
  check(note.text == 'Книжка', 'gift note trims text');
  final edited = note.withText('Гра');
  check(
    edited.profileId == note.profileId && edited.text == 'Гра',
    'editing retains profile',
  );
  rejects(
    () => GiftNote(profileId: ' ', text: 'Книжка'),
    'missing profile rejected',
  );
  rejects(() => note.withText(' '), 'blank edit rejected');
}

void main() => checkGiftNotes();
