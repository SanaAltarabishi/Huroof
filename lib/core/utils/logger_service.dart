import 'package:logger/logger.dart';

class LoggerService {
  LoggerService._();

  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 80,
      colors: true,
      printEmojis: true,
    ),
  );

  static void debug(String message, [dynamic error]) =>
      _logger.d(message, error: error);

  static void info(String message) => _logger.i(message);

  static void warning(String message, [dynamic error]) =>
      _logger.w(message, error: error);

  static void error(String message, [dynamic error, StackTrace? stack]) =>
      _logger.e(message, error: error, stackTrace: stack);
}
