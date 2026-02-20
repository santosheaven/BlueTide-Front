import 'package:bluetide/core/utils/constants.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';


/// Interceptor that:
///  1. Attaches `Authorization: Bearer <token>` to every request.
///  2. On 401, attempts a token refresh and retries the original request.
///  3. If refresh also fails, clears tokens (forces re-login).
@lazySingleton
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final FlutterSecureStorage _storage;

  /// Paths that must NOT carry the Authorization header.
  static const _publicPaths = <String>{
    AppConstants.loginPath,
    AppConstants.registerPath,
    AppConstants.refreshPath,
    AppConstants.healthPath,
    AppConstants.infoPath,
  };

  // ── Request ────────────────────────────────────────────────────────────

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final path = options.path;

    if (!_publicPaths.any(path.contains)) {
      final token = await _storage.read(key: AppConstants.accessTokenKey);
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  // ── Error ──────────────────────────────────────────────────────────────

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Don't retry if the failed request was already a refresh attempt.
    if (err.requestOptions.path.contains(AppConstants.refreshPath)) {
      await _clearTokens();
      return handler.next(err);
    }

    // Attempt token refresh.
    try {
      final refreshToken =
          await _storage.read(key: AppConstants.refreshTokenKey);

      if (refreshToken == null || refreshToken.isEmpty) {
        await _clearTokens();
        return handler.next(err);
      }

      // Use a clean Dio instance to avoid infinite interceptor loops.
      final freshDio = Dio(
        BaseOptions(
          baseUrl: AppConstants.baseUrl,
          contentType: 'application/json',
        ),
      );

      final response = await freshDio.post<Map<String, dynamic>>(
        AppConstants.refreshPath,
        data: {'refreshToken': refreshToken},
      );

      final data = response.data!;
      final innerData = data['data'] as Map<String, dynamic>?;
      final newAccess = innerData?['accessToken'] as String?;
      final newRefresh = innerData?['refreshToken'] as String?;

      if (newAccess == null) {
        await _clearTokens();
        return handler.next(err);
      }

      // Persist new tokens.
      await _storage.write(
        key: AppConstants.accessTokenKey,
        value: newAccess,
      );
      if (newRefresh != null) {
        await _storage.write(
          key: AppConstants.refreshTokenKey,
          value: newRefresh,
        );
      }

      // Retry the original request with the fresh token.
      final retryOptions = err.requestOptions;
      retryOptions.headers['Authorization'] = 'Bearer $newAccess';

      final retryResponse = await freshDio.fetch<dynamic>(retryOptions);
      return handler.resolve(retryResponse);
    } on DioException {
      await _clearTokens();
      return handler.next(err);
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────

  Future<void> _clearTokens() async {
    await _storage.delete(key: AppConstants.accessTokenKey);
    await _storage.delete(key: AppConstants.refreshTokenKey);
  }
}
