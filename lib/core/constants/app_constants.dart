/// Application-wide constants
class AppConstants {
  AppConstants._();

  // =========================
  // App Info
  // =========================
  static const String appName = 'TechWareAfrica Admin';
  static const String appVersion = '1.0.0';
  static const String companyName = 'Lwena TechWareAfrica';

  // =========================
  // Supabase PRODUCTION Configuration
  // =========================
  /// Supabase production project URL
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://kzjgdeqfmxkmpmadtbpb.supabase.co',
  );

  /// Supabase production anon (publishable) key
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imt6amdkZXFmbXhrbXBtYWR0YnBiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDkyOTk3NjQsImV4cCI6MjA2NDg3NTc2NH0.NTEzbvVCQ_vNTJPS5bFPSOm5XNRjUrFpSUPEWQDm434',
  );

  /// ⚠️ NEVER expose service role key in client code!
  /// Service role keys should ONLY be used in secure server environments.
  /// This Flutter app should use the anon key + RLS policies for security.

  // =========================
  // Supabase APIs
  // =========================
  static const String restUrl = '$supabaseUrl/rest/v1';
  static const String graphqlUrl = '$supabaseUrl/graphql/v1';
  static const String functionsUrl = '$supabaseUrl/functions/v1';
  static const String storageUrl = '$supabaseUrl/storage/v1';

  static const String storageRegion = 'local';

  // =========================
  // Storage Keys (SharedPrefs / Secure Storage)
  // =========================
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme_mode';

  // =========================
  // API Timeouts
  // =========================
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // =========================
  // Pagination
  // =========================
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // =========================
  // Session
  // =========================
  static const Duration sessionTimeout = Duration(hours: 24);
  static const Duration tokenRefreshBuffer = Duration(minutes: 5);
}
