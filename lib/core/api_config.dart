import 'package:flutter/foundation.dart';

/// Where the mock server from `tools/mock_server.py` is reachable.
abstract final class ApiConfig {
  static const int port = 8080;

  static String get baseUrl {
    // Android emulator reaches the computer through 10.0.2.2.
    // For a real phone use the LAN address of your computer instead.
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:$port';
    }
    return 'http://localhost:$port';
  }
}
