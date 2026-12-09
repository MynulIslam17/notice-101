import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

/// Returns whether the device currently has a network connection.
typedef ConnectivityCheck = Future<bool> Function();

/// Reads the device's connection state (Wi-Fi, mobile data, ethernet...).
///
/// This only inspects the OS state and sends no network traffic (D-05).
Future<bool> deviceHasConnection() async {
  final results = await Connectivity().checkConnectivity();
  return results.any((result) => result != ConnectivityResult.none);
}

/// Fails every request with a connection error while the device is offline.
///
/// The mock API never touches the network, so without this interceptor
/// turning off the internet would not produce the error state the brief asks
/// to demonstrate (p.2, "Turn off the internet connection").
class ConnectivityInterceptor extends Interceptor {
  ConnectivityInterceptor({ConnectivityCheck? isOnline})
    : _isOnline = isOnline ?? deviceHasConnection;

  final ConnectivityCheck _isOnline;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (await _isOnline()) {
      handler.next(options);
      return;
    }
    handler.reject(
      DioException.connectionError(
        requestOptions: options,
        reason: 'Device is offline',
      ),
    );
  }
}
