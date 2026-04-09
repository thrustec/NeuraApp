import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';
import '../services/api_client.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _service;

  AuthProvider({AuthService? service}) : _service = service ?? AuthService();

  bool _isLoading = false;
  String? _error;

  int? _userId;
  String? _adSoyad;
  String? _eposta;
  String? _rolAdi;

  bool get isLoading => _isLoading;
  String? get error => _error;

  int? get userId => _userId;
  String? get adSoyad => _adSoyad;
  String? get eposta => _eposta;
  String? get rolAdi => _rolAdi;

  bool get isLoggedIn => _userId != null;

  Future<bool> login({
    required String eposta,
    required String sifre,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _service.login(
        eposta: eposta,
        sifre: sifre,
      );

      _userId = result.userId ?? 1001;
      _adSoyad = result.adSoyad ?? 'Doctor User';
      _eposta = eposta;
      _rolAdi = result.rolAdi ?? 'Klinisyen';

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = e is ApiException ? e.message : e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String ad,
    required String soyad,
    required String eposta,
    required String sifre,
    String rolAdi = 'Klinisyen',
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final result = await _service.register(
        ad: ad,
        soyad: soyad,
        eposta: eposta,
        sifre: sifre,
        rolAdi: rolAdi,
      );

      _userId = result.userId ?? 1001;
      _adSoyad = result.adSoyad ?? '$ad $soyad';
      _eposta = eposta;
      _rolAdi = result.rolAdi ?? rolAdi;

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = e is ApiException ? e.message : e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _service.logout();

    _userId = null;
    _adSoyad = null;
    _eposta = null;
    _rolAdi = null;
    _error = null;

    notifyListeners();
  }

  Future<bool> hasSession() => _service.hasToken();
}