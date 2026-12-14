import 'package:drHeals/core/const/app.const.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:logger/logger.dart';

class LoggerUtil extends Logger {
  static final LoggerUtil instance = LoggerUtil._internal();

  factory LoggerUtil() {
    return instance;
  }

  LoggerUtil._internal()
      : super(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
    ),
  );

  void logInfo(dynamic message) {
    if (AppConst.env == Env.development) i(message);
  }

  void logError(dynamic message) {
    if (AppConst.env == Env.development) e(message);
  }

  void logDebug(dynamic message) {
    if (AppConst.env == Env.development) d(message);
  }

  void showErrorSnackbar(String title, String message) {
    // SnackBarHelper.error(message);
  }

  void showSuccessSnackbar(String title, String message) {
    // SnackBarHelper.success(message);
  }
}