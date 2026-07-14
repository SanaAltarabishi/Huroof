import 'exceptions.dart';
import 'failure.dart';

Failure mapExceptionToFailure(Object e) {
  if (e is SessionExpiredException) {
    return const SessionExpiredFailure();
  }

  if (e is NetworkException) {
    return NetworkFailure(e.message);
  }

  if (e is ServerException) {
    return ServerFailure(e.message);
  }

  return const UnexpectedFailure();
}
