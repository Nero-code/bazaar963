import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkInfo {
  late InternetConnection _internetConnection;
  StreamSubscription<InternetStatus>? _internetSubscription;
  // bool _isConnected = false;

  // bool get isConnected => _isConnected;
  FutureOr<bool> get hasInternetAccess =>
      (_internetConnection.lastTryResults == .disconnected || _internetConnection.lastTryResults == null)
      ? _internetConnection
            .hasInternetAccess // force check internet.
      : true;

  NetworkInfo({required InternetConnection internetConnection}) {
    _internetConnection = internetConnection;
    // _internetSubscription = internetConnection.onStatusChange.listen((status) => _isConnected = status == .connected);
  }
  void dispose() {
    _internetSubscription?.cancel();
  }
}
