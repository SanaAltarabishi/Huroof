/// Exceptions تنرمي من طبقة الـ Data (remote data sources) فقط.
/// الـ Repository هو المسؤول يحولها لـ Failure قبل ما توصل للـ Cubit.
class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'حدث خطأ من الخادم']);
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = 'لا يوجد اتصال بالإنترنت']);
}

class SessionExpiredException implements Exception {
  final String message;
  SessionExpiredException([this.message = 'انتهت الجلسة']);
}
