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
    // Supabase RPC: get_login_user(p_eposta, p_sifre_hash)
    // Not: Geliştirme aşamasında sifre plaintext olarak hash ile eşleştirilir.
    // Production'da hash mekanizması eklenecek.
    final data = await _client.post(
      ApiConstants.login,
      {'p_eposta': eposta, 'p_sifre_hash': sifre},
      auth: false,
    ) as Map<String, dynamic>;

    // RPC { basarili: bool, mesaj: string, kullanici: {...} } döner
    if (data['basarili'] != true) {
      throw ApiException(
        message: data['mesaj'] as String? ?? 'Giriş başarısız',
        statusCode: 401,
      );
    }

    final auth = AuthResponse.fromJson(data);

    // Supabase'de JWT kullanmıyoruz (anon key), ama userId'yi saklayalım
    await TokenStorage.saveTokens(
      accessToken: auth.userId?.toString() ?? '',
      refreshToken: '',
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
    // Supabase'e kullanıcı INSERT et
    final data = await _client.post(
      ApiConstants.register,
      {
        'ad': ad,
        'soyad': soyad,
        'eposta': eposta,
        'sifreHash': sifre,
        'rolId': 1, // Klinisyen
        'aktifMi': true,
      },
      auth: false,
    );

    // INSERT sonrası otomatik login yap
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
