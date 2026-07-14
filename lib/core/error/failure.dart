import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'تأكد من اتصالك بالإنترنت وحاول مجدداً']);
}

class SessionExpiredFailure extends Failure {
  const SessionExpiredFailure([
    super.message = 'انتهت جلسة الدخول، الرجاء تسجيل الدخول مجدداً للمتابعة',
  ]);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'حدث خطأ غير متوقع']);
}
