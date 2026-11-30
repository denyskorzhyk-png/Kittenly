final class GiftNote {
  GiftNote({required String profileId, required String text})
    : profileId = profileId.trim(),
      text = text.trim() {
    if (this.profileId.isEmpty || this.text.isEmpty) {
      throw ArgumentError('A gift note needs a profile and text');
    }
  }

  final String profileId;
  final String text;

  GiftNote withText(String text) => GiftNote(profileId: profileId, text: text);
}
