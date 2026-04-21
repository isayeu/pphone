// lib/services/network_monitor.dart
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkMonitor {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<ConnectivityResult>? _subscription;
  ConnectivityResult _currentStatus = ConnectivityResult.none;

  final StreamController<ConnectivityResult> _onStatusChanged =
      StreamController<ConnectivityResult>.broadcast();

  Stream<ConnectivityResult> get onStatusChanged => _onStatusChanged.stream;
  ConnectivityResult get currentStatus => _currentStatus;

  Future<void> init() async {
    _currentStatus = await _connectivity.checkConnectivity();

    _subscription = _connectivity.onConnectivityChanged.listen((result) {
      if (_currentStatus != result) {
        _currentStatus = result;
        _onStatusChanged.add(result);
      }
    });
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
    await _onStatusChanged.close();
  }

  bool get isConnected => _currentStatus != ConnectivityResult.none;
  bool get isWifi => _currentStatus == ConnectivityResult.wifi;
  bool get isMobile => _currentStatus == ConnectivityResult.mobile;
}
