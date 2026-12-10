import 'notice.dart';

/// Attachment links inside notice bodies (bonus O-03, D-50).
///
/// The brief's notice schema has no link field, so a notice "has a link" when
/// its body contains an `http(s)` URL. The app shows the link as a chip
/// instead of raw text.
extension NoticeLink on Notice {
  static final _url = RegExp(r'https?://[^\s]+');

  /// The first link in the English body (both languages carry the same one).
  Uri? get link {
    final match = _url.firstMatch(bodyEn);
    if (match == null) return null;
    return Uri.tryParse(_trimTrailingPunctuation(match.group(0)!));
  }

  static String _trimTrailingPunctuation(String url) =>
      url.replaceFirst(RegExp(r'[.,;:!?)\]]+$'), '');
}

/// [body] without its links, for display next to the attachment chip.
String bodyWithoutLinks(String body) =>
    body.replaceAll(RegExp(r'\s*https?://[^\s]+'), '').trim();

/// A short label for a link: its file name, or its host when the path has
/// none (e.g. `exam-routine.pdf`, `school.example`).
String linkLabel(Uri link) {
  final segments = link.pathSegments.where((s) => s.isNotEmpty);
  return segments.isEmpty ? link.host : Uri.decodeComponent(segments.last);
}
