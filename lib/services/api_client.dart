import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../utils/api_constants.dart';
import '../utils/token_storage.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({required this.message, this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  final http.Client _http;

  ApiClient({http.Client? client}) : _http = client ?? http.Client();

  Future<Map<String, String>> _headers({bool auth = true}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (auth) {
      final token = await TokenStorage.getAccessToken();
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    return headers;
  }

  Future<dynamic> get(String path, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth);
      debugPrint('GET => $uri');
      debugPrint('HEADERS => $headers');
      return _http.get(uri, headers: headers);
    });
  }

  Future<dynamic> post(String path, Map<String, dynamic> body, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth);
      debugPrint('POST => $uri');
      debugPrint('HEADERS => $headers');
      debugPrint('BODY => ${jsonEncode(body)}');
      return _http.post(uri, headers: headers, body: jsonEncode(body));
    });
  }

  Future<dynamic> put(String path, Map<String, dynamic> body, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth);
      debugPrint('PUT => $uri');
      debugPrint('HEADERS => $headers');
      debugPrint('BODY => ${jsonEncode(body)}');
      return _http.put(uri, headers: headers, body: jsonEncode(body));
    });
  }

  Future<dynamic> delete(String path, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth);
      debugPrint('DELETE => $uri');
      debugPrint('HEADERS => $headers');
      return _http.delete(uri, headers: headers);
    });
  }

  Future<dynamic> _execute(Future<http.Response> Function() call) async {
    try {
      final response = await call().timeout(const Duration(seconds: 30));
      return _parse(response);
    } on SocketException {
      throw ApiException(message: 'Sunucuya bağlanılamadı. İnternet bağlantınızı kontrol edin.');
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(message: 'Beklenmeyen hata: $e');
    }
  }

  dynamic _parse(http.Response response) {
    final statusCode = response.statusCode;
    debugPrint('RESPONSE [$statusCode] => ${response.body}');

    if (statusCode >= 200 && statusCode < 300) {
      if (response.body.isEmpty) return null;
      try {
        return jsonDecode(response.body);
      } catch (_) {
        return response.body;
      }
    }

    String message = 'Sunucu hatası ($statusCode)';
    try {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      message = decoded['message'] as String?
          ?? decoded['error'] as String?
          ?? decoded['msg'] as String?
          ?? message;
    } catch (_) {}

    if (statusCode == 401 || statusCode == 403) {
      throw ApiException(
        message: message.isNotEmpty ? message : 'Yetkisiz erişim',
        statusCode: statusCode,
      );
    }
    throw ApiException(message: message, statusCode: statusCode);
  }
}
