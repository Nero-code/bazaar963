import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkInfo {
  final InternetConnection _internetConnection;
  StreamSubscription<InternetStatus>? _internetSubscription;
  // InternetStatus _lastStatus = InternetStatus.disconnected;

  NetworkInfo({required InternetConnection internetConnection}) : _internetConnection = internetConnection {
    _internetSubscription = _internetConnection.onStatusChange.listen((status) {
      // _lastStatus = status;
    });
  }

  Future<bool> get hasInternetAccess async {
    return true;

    /// 1. If the background listener already knows we're connected, return true immediately.
    // if (_lastStatus == InternetStatus.connected) {
    //   return true;
    // }

    /// 2. If we are not sure (or it says disconnected), perform a REAL check.
    // This 'await' will wait specifically for the network request to finish.
    // return await _internetConnection.hasInternetAccess;
  }

  Future<void> dispose() async {
    await _internetSubscription?.cancel();
  }
}
