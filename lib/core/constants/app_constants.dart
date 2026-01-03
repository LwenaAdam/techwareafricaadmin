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
  // Supabase LOCAL Configuration
  // =========================
  /// Supabase local project URL
  static const String supabaseUrl = 'http://127.0.0.1:54321';

  /// Supabase local anon (publishable) key
  static const String supabaseAnonKey =
      'sb_publishable_ACJWlzQHlZjBrEguHvfOxg_3BJgxAaH';

  /// (Optional) Service role key – DO NOT use on client apps
  static const String supabaseServiceRoleKey =
      'sb_secret_N7UND0UgjKTVK-Uodkm0Hg_xSvEMPvz';

  // =========================
  // Supabase Local APIs
  // =========================
  static const String restUrl = '$supabaseUrl/rest/v1';
  static const String graphqlUrl = '$supabaseUrl/graphql/v1';
  static const String functionsUrl = '$supabaseUrl/functions/v1';
  static const String storageUrl = '$supabaseUrl/storage/v1';

  // =========================
  // Local Database (Docker)
  // =========================
  static const String databaseUrl =
      'postgresql://postgres:postgres@127.0.0.1:54322/postgres';

  // =========================
  // Storage (Local S3)
  // =========================
  static const String storageS3Url =
      'http://127.0.0.1:54321/storage/v1/s3';

  static const String storageAccessKey =
      '625729a08b95bf1b7ff351a663f3a23c';

  static const String storageSecretKey =
      '850181e4652dd023b7a98c58ae0d2d34bd487ee0cc3254aed6eda37307425907';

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
