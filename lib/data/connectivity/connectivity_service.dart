abstract interface class ConnectivityService {
  Future<bool> isOnline();

  /// Emits `true` / `false` every time the network is gained or lost.
  Stream<bool> get onlineChanges;
}
