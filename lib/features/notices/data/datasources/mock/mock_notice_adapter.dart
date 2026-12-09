import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'fake_notice_server.dart';
import 'mock_api_config.dart';

/// Dio adapter that answers requests from [FakeNoticeServer] instead of the
/// network (brief p.3: "A Dio mock adapter is a good way to do it").
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter(this._server, {this.config = const MockApiConfig()});

  final FakeNoticeServer _server;
  final MockApiConfig config;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    await Future<void>.delayed(
      method == 'GET' ? config.loadDelay : config.saveDelay,
    );

    MockResponse response;
    try {
      response = await _server.handle(method, options.uri);
    } catch (_) {
      response = const MockResponse(500, {'error': 'internal_error'});
    }

    return ResponseBody.fromString(
      jsonEncode(response.body),
      response.statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
