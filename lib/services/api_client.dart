import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../utils/api_constants.dart';
import '../utils/supabase_config.dart';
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

  Future<Map<String, String>> _headers({bool auth = true, bool isRpc = false}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'apikey': SupabaseConfig.anonKey,
      'Authorization': 'Bearer ${SupabaseConfig.anonKey}',
      // PostgREST: neura schema'yı hedefle
      'Accept-Profile': SupabaseConfig.schema,
    };
    // POST/PATCH/PUT için Content-Profile de gerekli
    if (isRpc) {
      headers['Content-Profile'] = SupabaseConfig.schema;
    }
    return headers;
  }

  Future<dynamic> get(String path, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth);
      debugPrint('GET => $uri');
      return _http.get(uri, headers: headers);
    });
  }

  Future<dynamic> post(String path, Map<String, dynamic> body,
      {bool auth = true, bool returnRepresentation = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth, isRpc: true);
      if (returnRepresentation) {
        headers['Prefer'] = 'return=representation';
      }
      debugPrint('POST => $uri');
      debugPrint('BODY => ${jsonEncode(body)}');
      return _http.post(uri, headers: headers, body: jsonEncode(body));
    });
  }

  Future<dynamic> put(String path, Map<String, dynamic> body, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth, isRpc: true);
      headers['Prefer'] = 'return=representation';
      debugPrint('PUT => $uri');
      debugPrint('BODY => ${jsonEncode(body)}');
      return _http.patch(uri, headers: headers, body: jsonEncode(body));
    });
  }

  Future<dynamic> delete(String path, {bool auth = true}) async {
    return _execute(() async {
      final uri = Uri.parse('${ApiConstants.baseUrl}$path');
      final headers = await _headers(auth: auth, isRpc: true);
      debugPrint('DELETE => $uri');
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
          ?? decoded['details'] as String?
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
