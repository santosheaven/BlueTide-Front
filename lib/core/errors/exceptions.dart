/// Exception thrown when the remote API returns an error.
class ServerException implements Exception {
  const ServerException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ServerException($statusCode): $message';
}

/// Exception thrown when local cache operations fail.
class CacheException implements Exception {
  const CacheException({required this.message});

  final String message;

  @override
  String toString() => 'CacheException: $message';
}

/// Exception thrown when the device has no internet connection.
class NetworkException implements Exception {
  const NetworkException({this.message = 'No internet connection.'});

  final String message;

  @override
  String toString() => 'NetworkException: $message';
}
