import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:smart_recu/data/connectivity/connectivity_service.dart';

class PlusConnectivityService implements ConnectivityService {
  final Connectivity _connectivity = Connectivity();

  bool _hasNetwork(List<ConnectivityResult> results) {
    return results.any((ConnectivityResult r) => r != ConnectivityResult.none);
  }

  @override
  Future<bool> isOnline() async {
    return _hasNetwork(await _connectivity.checkConnectivity());
  }

  @override
  Stream<bool> get onlineChanges {
    return _connectivity.onConnectivityChanged.map(_hasNetwork).distinct();
  }
}
