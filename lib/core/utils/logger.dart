import 'dart:developer' as dev;

class Logger {
  static void log(String message) {
    dev.log(message);
  }

  static void error(String message, [Object? error]) {
    dev.log('ERROR: $message', error: error);
  }
}
