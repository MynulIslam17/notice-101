import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/network/connectivity_interceptor.dart';
import '../domain/repositories/notice_debug_controls.dart';
import '../domain/repositories/notice_repository.dart';
import 'datasources/local/read_state_store.dart';
import 'datasources/mock/fake_notice_server.dart';
import 'datasources/mock/mock_api_config.dart';
import 'datasources/mock/mock_notice_adapter.dart';
import 'repositories/notice_repository_impl.dart';

/// The mock notice data (5 notices from the brief + 7 added, D-04).
const noticesSeedAsset = 'assets/data/notices.json';

/// The wired notices data layer, injected by `main()` (and tests) through
/// the domain providers.
class NoticeDataLayer {
  NoticeDataLayer._(this.repository, this.debugControls);

  /// Builds the chain repository → Dio → connectivity check → mock adapter →
  /// fake server → local storage.
  factory NoticeDataLayer.create({
    required String seedJson,
    required SharedPreferences preferences,
    MockApiConfig config = const MockApiConfig(),
    ConnectivityCheck? isOnline,
  }) {
    final server = FakeNoticeServer.fromJson(
      seedJson,
      store: ReadStateStore(preferences),
    );
    // `.invalid` is a reserved domain that never resolves: no real backend.
    final dio = Dio(BaseOptions(baseUrl: 'https://notice101.invalid'))
      ..interceptors.add(ConnectivityInterceptor(isOnline: isOnline))
      ..httpClientAdapter = MockNoticeAdapter(server, config: config);
    return NoticeDataLayer._(NoticeRepositoryImpl(dio), server);
  }

  /// Loads the mock JSON from the app bundle.
  static Future<String> loadSeed() => rootBundle.loadString(noticesSeedAsset);

  final NoticeRepository repository;
  final NoticeDebugControls debugControls;
}
