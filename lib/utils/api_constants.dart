// lib/utils/api_constants.dart

class ApiConstants {
  // Base URL — geliştirme ortamı
  // Android emulator'da localhost için 10.0.2.2 kullanılır
  static const String baseUrl = 'https://neuraapp-api.onrender.com';

  // Fiziksel cihazda test ediyorsanız bilgisayarınızın IP'sini kullanın:
  // static const String baseUrl = 'http://192.168.1.X:3000';

  // Auth
  static const String login         = '/api/auth/login';
  static const String register      = '/api/auth/register';
  static const String refreshToken  = '/api/auth/refresh-token';

  // Patients
  static const String patients      = '/api/patients';

  // Evaluations (Değerlendirmeler)
  static const String evaluations           = '/api/evaluations';
  static String evaluationsByPatient(int hastaId) => '/api/evaluations/hasta/$hastaId';
  static String evaluationById(int id)      => '/api/evaluations/$id';

  // Assessments (Muayeneler)
  static const String assessments   = '/api/assessments';
  static String assessmentById(int id) => '/api/assessments/$id';
}
