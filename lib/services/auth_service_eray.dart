import '../models/user_model.dart';

class AuthService {
  final List<Map<String, dynamic>> _mockUsers = [
    {
      'id': '1',
      'ad': 'Eray',
      'soyad': 'Süleymanoğlu',
      'eposta': '2200002658@stu.iku.edu.tr',
      'telefon': '05071907804',
      'password': '123456',
      'rolId': 1,
      'rolAdi': 'Hasta',
      'token': 'mock_token_hasta_123',
    },
    {
      'id': '2',
      'ad': 'Ayşe',
      'soyad': 'Yılmaz',
      'eposta': 'doktor@neura.com',
      'telefon': '05001234567',
      'password': '123456',
      'rolId': 2,
      'rolAdi': 'Klinisyen',
      'token': 'mock_token_klinisyen_456',
    },
  ];

  Future<UserModel> login(String eposta, String sifre) async {
    await Future.delayed(const Duration(seconds: 1));

    final user = _mockUsers.firstWhere(
          (u) =>
      (u['eposta'] == eposta || u['telefon'] == eposta) &&
          u['password'] == sifre,
      orElse: () => {},
    );

    if (user.isEmpty) {
      throw Exception('GEÇERSİZ_GİRİŞ');
    }

    return UserModel.fromJson(user);
  }

  Future<UserModel> register({
    required String ad,
    required String soyad,
    required String eposta,
    required String telefon,
    required String sifre,
    required String rolAdi,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final exists = _mockUsers.any((u) => u['eposta'] == eposta);
    if (exists) {
      throw Exception('EMAIL_KAYITLI');
    }

    final newUser = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'ad': ad,
      'soyad': soyad,
      'eposta': eposta,
      'telefon': telefon,
      'password': sifre,
      'rolId': rolAdi == 'Klinisyen' ? 2 : 1,
      'rolAdi': rolAdi,
      'token': 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    };

    _mockUsers.add(newUser);
    return UserModel.fromJson(newUser);
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}