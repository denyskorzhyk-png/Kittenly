import 'dart:async';

import '../lib/greeting.dart';
import 'checks.dart';

final class FakeGreetingService implements GreetingService {
  FakeGreetingService(this.result);

  final Future<String> Function() result;

  @override
  Future<String> generate(GreetingRequest request) => result();
}

Future<void> checkGreetings() async {
  final request = GreetingRequest(GreetingTone.warm);
  final payload = request.toJson();
  check(
    payload.length == 2 &&
        payload['event'] == 'birthday' &&
        payload['tone'] == 'warm',
    'payload contains event and tone only',
  );
  check(
    await requestGreeting(
          FakeGreetingService(() async => ' Чернетка '),
          request,
        ) ==
        'Чернетка',
    'successful draft',
  );
  check(
    await requestGreeting(FakeGreetingService(() async => ' '), request) ==
        null,
    'blank response opens manual path',
  );
  check(
    await requestGreeting(
          FakeGreetingService(() async => throw const GreetingUnavailable()),
          request,
        ) ==
        null,
    'service error opens manual path',
  );
  final pending = Completer<String>();
  check(
    await requestGreeting(
          FakeGreetingService(() => pending.future),
          request,
          timeout: Duration.zero,
        ) ==
        null,
    'timeout opens manual path',
  );
}

Future<void> main() => checkGreetings();
