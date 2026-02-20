import 'package:bluetide/core/errors/failures.dart';
import 'package:fpdart/fpdart.dart';

/// Contract that every use case must implement.
///
/// [T] – return type on success.
/// [Params] – input parameters (use [NoParams] when none are needed).
abstract class UseCase<T, Params> {
  Future<Either<Failure, T>> call(Params params);
}

/// Placeholder when a use case requires no parameters.
class NoParams {
  const NoParams();
}
