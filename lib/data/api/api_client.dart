import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:smart_recu/core/app_exception.dart';
import 'package:smart_recu/data/api/session_store.dart';

/// Thin JSON-over-HTTP client. Adds the bearer token and maps failures to
/// [NetworkException] (no connection) or [ApiException] (server said no).
class ApiClient {
  ApiClient({
    required this.baseUrl,
    required this.session,
    http.Client? client,
  }) : _http = client ?? http.Client();

  final String baseUrl;
  final SessionStore session;
  final http.Client _http;

  Future<dynamic> get(String path) => _send('GET', path);

  Future<dynamic> post(String path, Map<String, dynamic> body) {
    return _send('POST', path, body);
  }

  Future<dynamic> put(String path, Map<String, dynamic> body) {
    return _send('PUT', path, body);
  }

  Future<dynamic> delete(String path) => _send('DELETE', path);

  Future<dynamic> _send(
    String method,
    String path, [
    Map<String, dynamic>? body,
  ]) async {
    final http.Request request =
        http.Request(method, Uri.parse('$baseUrl$path'))
          ..headers['Content-Type'] = 'application/json';
    final String? token = session.token;
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    if (body != null) {
      request.body = jsonEncode(body);
    }

    final http.Response response;
    try {
      final http.StreamedResponse streamed =
          await _http.send(request).timeout(const Duration(seconds: 8));
      response = await http.Response.fromStream(streamed);
    } on Exception {
      throw const NetworkException('Server is unreachable. Check connection.');
    }

    final String text = utf8.decode(response.bodyBytes);
    final dynamic data = text.isEmpty ? null : jsonDecode(text);
    if (response.statusCode >= 400) {
      final String message = data is Map<String, dynamic>
          ? (data['error'] as String? ?? 'Request failed')
          : 'Request failed';
      throw ApiException(message, response.statusCode);
    }
    return data;
  }
}
