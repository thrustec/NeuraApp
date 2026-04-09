// lib/services/auth_service.dart

import '../models/evaluation_model.dart';
import '../utils/api_constants.dart';
import '../utils/token_storage.dart';
import 'api_client.dart';

class AuthService {
  final ApiClient _client;

  AuthService({ApiClient? client}) : _client = client ?? ApiClient();

  Future<AuthResponse> login({
    required String eposta,
    required String sifre,
  }) async {
    final data = await _client.post(
      ApiConstants.login,
      {'eposta': eposta, 'sifre': sifre},
      auth: false,
    ) as Map<String, dynamic>;

    final auth = AuthResponse.fromJson(data);

    // Token'ı kaydet
    await TokenStorage.saveTokens(
      accessToken:  auth.accessToken,
      refreshToken: auth.refreshToken,
    );

    return auth;
  }

  Future<AuthResponse> register({
    required String ad,
    required String soyad,
    required String eposta,
    required String sifre,
    String rolAdi = 'Klinisyen',
  }) async {
    final data = await _client.post(
      ApiConstants.register,
      {
        'ad': ad,
        'soyad': soyad,
        'eposta': eposta,
        'sifre': sifre,
        'rolAdi': rolAdi,
      },
      auth: false,
    );

    // Eğer register token döndürüyorsa direkt kaydet
    if (data is Map<String, dynamic> && data['tokens'] != null) {
      final auth = AuthResponse.fromJson(data);

      await TokenStorage.saveTokens(
        accessToken: auth.accessToken,
        refreshToken: auth.refreshToken,
      );

      return auth;
    }

    // Token dönmezse otomatik login yap
    return await login(eposta: eposta, sifre: sifre);
  }

  Future<void> logout() async {
    await TokenStorage.clear();
  }

  Future<bool> hasToken() async {
    final token = await TokenStorage.getAccessToken();
    return token != null && token.isNotEmpty;
  }
}
