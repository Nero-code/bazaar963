import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class NetworkInfo {
  late StreamSubscription<InternetStatus> _internetSubscription;
  bool _isConnected = false;
  bool get isConnected => _isConnected;

  NetworkInfo({required InternetConnection internetConnection}) {
    _internetSubscription = internetConnection.onStatusChange.listen(
      (status) => _isConnected = status == InternetStatus.connected,
    );
  }
  void dispose() {
    _internetSubscription.cancel();
  }
}
