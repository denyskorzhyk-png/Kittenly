import 'dart:async';

enum GreetingTone { warm, formal, playful }

final class GreetingRequest {
  const GreetingRequest(this.tone);

  final GreetingTone tone;

  Map<String, String> toJson() => {'event': 'birthday', 'tone': tone.name};
}

abstract interface class GreetingService {
  Future<String> generate(GreetingRequest request);
}

final class GreetingUnavailable implements Exception {
  const GreetingUnavailable();
}

/// A null result means the editor can open with a blank manual draft.
Future<String?> requestGreeting(
  GreetingService service,
  GreetingRequest request, {
  Duration timeout = const Duration(seconds: 10),
}) async {
  try {
    final draft = (await service.generate(request).timeout(timeout)).trim();
    return draft.isEmpty ? null : draft;
  } on TimeoutException {
    return null;
  } on GreetingUnavailable {
    return null;
  }
}
