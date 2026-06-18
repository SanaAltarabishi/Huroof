import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode});

  @override
  List<Object?> get props => [message, statusCode];
}

// Network
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'No internet connection', super.statusCode});
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message = 'Session expired. Please login again.', super.statusCode = 401});
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({super.message = 'Resource not found', super.statusCode = 404});
}

// Auth
class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure({super.message = 'Invalid email or password'});
}

class EmailAlreadyExistsFailure extends Failure {
  const EmailAlreadyExistsFailure({super.message = 'Email already registered'});
}

class WeakPasswordFailure extends Failure {
  const WeakPasswordFailure({super.message = 'Password must be at least 8 characters'});
}

// Child
class ChildNotFoundFailure extends Failure {
  const ChildNotFoundFailure({super.message = 'Child profile not found'});
}

class MaxChildrenReachedFailure extends Failure {
  const MaxChildrenReachedFailure({super.message = 'Maximum number of child profiles reached'});
}

// Cache
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Local storage error'});
}

// Validation
class ValidationFailure extends Failure {
  const ValidationFailure({required super.message});
}
