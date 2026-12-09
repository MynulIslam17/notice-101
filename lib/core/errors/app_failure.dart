/// Failures the app can show to users.
///
/// Each type maps to a friendly, localized message in the presentation layer.
/// Raw exception details are never displayed (brief p.2: "No raw error").
sealed class AppFailure implements Exception {
  const AppFailure();
}

/// The device has no network connection.
final class OfflineFailure extends AppFailure {
  const OfflineFailure();
}

/// The (mock) server answered with an error status.
final class ServerFailure extends AppFailure {
  const ServerFailure(this.statusCode);

  final int? statusCode;
}

/// Anything else, such as an unreadable response.
final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure(this.cause);

  /// Kept for debugging and tests only; never shown to users.
  final Object? cause;
}
