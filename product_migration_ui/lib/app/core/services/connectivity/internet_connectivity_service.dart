import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:papa_johns/app/core/services/connectivity/connectivity_service.dart';

class InternetConnectivityService implements ConnectivityService {
  InternetConnectivityService({required InternetConnection internetConnection}) : _internetConnection = internetConnection;

  final InternetConnection _internetConnection;
  bool isConnected = true;

  @override
  void init() {
    _internetConnection.onStatusChange.listen((status) => isConnected = status == InternetStatus.connected);
  }

  @override
  bool hasConnectivity() => isConnected;
}
