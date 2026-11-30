void check(bool condition, String scenario) {
  if (!condition) throw StateError(scenario);
  print('PASS $scenario');
}

void rejects(void Function() action, String scenario) {
  try {
    action();
  } on ArgumentError {
    print('PASS $scenario');
    return;
  }
  throw StateError(scenario);
}
