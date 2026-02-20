/// Application-wide constants.
abstract final class AppConstants {
  // ── API ────────────────────────────────────────────────────────────────
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://localhost:8080',
  );

  static const String apiPrefix = '/api';

  // ── Auth endpoints ─────────────────────────────────────────────────────
  static const String loginPath = '$apiPrefix/auth/login';
  static const String registerPath = '$apiPrefix/auth/register';
  static const String refreshPath = '$apiPrefix/auth/refresh';
  static const String mePath = '$apiPrefix/auth/me';
  static const String changePasswordPath = '$apiPrefix/auth/change-password';
  static const String logoutPath = '$apiPrefix/auth/logout';

  // ── Resource endpoints ─────────────────────────────────────────────────
  static const String usersPath = '$apiPrefix/users';
  static const String companiesPath = '$apiPrefix/companies';
  static const String propertiesPath = '$apiPrefix/properties';
  static const String inventoryPath = '$apiPrefix/inventory';
  static const String invoicesPath = '$apiPrefix/invoices';
  static const String maintenancePath = '$apiPrefix/maintenance';
  static const String servicesPath = '$apiPrefix/services';
  static const String notificationsPath = '$apiPrefix/notifications';

  // ── Public endpoints ───────────────────────────────────────────────────
  static const String healthPath = '$apiPrefix/public/health';
  static const String infoPath = '$apiPrefix/public/info';

  // ── Storage keys ───────────────────────────────────────────────────────
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';

  // ── Timeouts ───────────────────────────────────────────────────────────
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
