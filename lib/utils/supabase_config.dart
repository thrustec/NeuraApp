// lib/utils/supabase_config.dart
// Supabase bağlantı bilgileri — environment'tan veya burada sabit tanım.
// Production'da dart-define veya .env ile override edilebilir.

class SupabaseConfig {
  // --dart-define ile override: --dart-define=SUPABASE_URL=https://xxx.supabase.co
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://griteunvazwekosffmjo.supabase.co',
  );

  static const String anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdyaXRldW52YXp3ZWtvc2ZmbWpvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzU1OTA3OTksImV4cCI6MjA5MTE2Njc5OX0.q67C45Tve77Sj9hP0NRpXXIaSS1esajX3IE-TBZ-wIU',
  );

  /// PostgREST REST endpoint
  static String get restUrl => '$url/rest/v1';

  /// Veritabanı schema adı
  static const String schema = 'neura';
}
