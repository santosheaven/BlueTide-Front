import 'package:equatable/equatable.dart';

/// Base failure type using Dart 3 sealed classes.
sealed class Failure extends Equatable {
  const Failure({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

/// Failure originating from the remote API.
final class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

/// Failure originating from local cache / storage.
final class CacheFailure extends Failure {
  const CacheFailure({required super.message});
}

/// Failure due to no internet connection.
final class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
  });
}

/// Failure when the user session has expired.
final class AuthFailure extends Failure {
  const AuthFailure({
    super.message = 'Session expired. Please login again.',
    super.statusCode = 401,
  });
}

/// Unexpected / unknown failure.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    super.message = 'An unexpected error occurred.',
  });
}
