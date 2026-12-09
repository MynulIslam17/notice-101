/// Response delays of the mock API (D-03).
///
/// The brief asks for a 5-second load so the skeletons can be verified (p.2,
/// p.3 Must have) and for a fake API that answers "after about half a
/// second" (p.3 Mock API); saves use the shorter delay.
class MockApiConfig {
  const MockApiConfig({
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 500),
  });

  /// No delays, for tests.
  static const instant = MockApiConfig(
    loadDelay: Duration.zero,
    saveDelay: Duration.zero,
  );

  /// Delay before answering `GET` requests.
  final Duration loadDelay;

  /// Delay before answering `POST` requests.
  final Duration saveDelay;
}
