import 'package:drHeals/core/routes/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LoadingPage {
  static bool _isLoading = false;

  static Future<void> show() async {
    if (_isLoading) return;

    final context = navigatorKey.currentContext;
    if (context == null) return;

    _isLoading = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Theme.of(context).colorScheme.onSurface.withValues(alpha: .25),
      builder: (context) {
        return PopScope(
          canPop: false,
          child: Dialog(
            backgroundColor: Colors.transparent,
            surfaceTintColor: Colors.transparent,
            child: Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.primary)),
          ),
        );
      },
    ).then((_) => _isLoading = false);
  }

  static void close() {
    if (!_isLoading) return;

    final context = navigatorKey.currentContext;
    if (context == null) return;

    // We use addPostFrameCallback to ensure the pop happens after the current frame.
    // This avoids the '!_debugLocked' assertion error which occurs if pop is called
    // while the navigator is busy (e.g., during a build or another transition).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_isLoading) {
        if (Navigator.of(context, rootNavigator: true).canPop()) {
          Navigator.of(context, rootNavigator: true).pop();
          _isLoading = false;
        }
      }
    });
  }

  static Widget listLoading() {
    return Center(
      child: SizedBox(
        height: 30,
        width: 30,
        child: FittedBox(child: CupertinoActivityIndicator(color: Theme.of(navigatorKey.currentContext!).colorScheme.primary)),
      ),
    );
  }
}
