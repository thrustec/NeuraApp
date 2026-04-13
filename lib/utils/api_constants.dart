// lib/utils/api_constants.dart

import 'supabase_config.dart';

class ApiConstants {
  // Base URL — artık Supabase PostgREST
  static String get baseUrl => SupabaseConfig.restUrl;

  // ───────── Auth (RPC) ─────────
  static const String login = '/rpc/get_login_user';
  // Register → doğrudan kullanicilar tablosuna INSERT
  static const String register = '/kullanicilar';

  // ───────── Patients ─────────
  static const String patients = '/hastalar';

  // ───────── Evaluations (Değerlendirmeler) ─────────
  static const String evaluations = '/degerlendirmeler';
  static String evaluationsByPatient(int hastaId) =>
      '/degerlendirmeler?hastaId=eq.$hastaId&order=degerlendirmeTarihi.desc';
  static String evaluationById(int id) =>
      '/degerlendirmeler?degerlendirmeId=eq.$id';

  // ───────── Views ─────────
  static const String hastaListesiView = '/v_hasta_listesi';
  static const String hastaDetayView = '/v_hasta_detay';
  static const String degerlendirmeGecmisiView = '/v_degerlendirme_gecmisi';

  // ───────── RPC endpoints ─────────
  static const String rpcHastaDetayFull = '/rpc/get_hasta_detay_full';
  static const String rpcDegerlendirmeKarsilastirma =
      '/rpc/get_degerlendirme_karsilastirma';
  static const String rpcEgzersizKutuphane =
      '/rpc/get_egzersiz_kutuphane_grouped';
}
