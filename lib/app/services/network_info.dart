import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkInfo {
  late InternetConnection _internetConnection;
  StreamSubscription<InternetStatus>? _internetSubscription;
  // bool _isConnected = false;

  // bool get isConnected => _isConnected;
  Future<bool> get hasInternetAccess => _internetConnection.lastTryResults == .connected
      ? Future.syncValue(true)
      : _internetConnection.hasInternetAccess; // force check internet.

  NetworkInfo({required InternetConnection internetConnection}) {
    _internetConnection = internetConnection;
  }
  void dispose() {
    _internetSubscription?.cancel();
  }
}
