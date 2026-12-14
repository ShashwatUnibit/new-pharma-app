import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';

class SnackBarHelper {
  static OverlayEntry? _currentEntry;
  static VoidCallback? _removeCurrentEntry;

  static void error(String? message) {
    final context = navigatorKey.currentContext;
    if (context == null) {
      LoggerUtil.instance.logError('Context is null, cannot show error snackbar');
      return;
    }

    _close(context);
    _show(
      context,
      isTop: true,
      title: 'Error',
      message: message ?? 'Something went wrong',
      background: Colors.red.withValues(alpha: .9),
      icon: Icons.cancel_outlined,
    );
  }

  static void success(String? message) {
    final context = navigatorKey.currentContext;
    if (context == null) {
      LoggerUtil.instance.logError('Context is null, cannot show success snackbar');
      return;
    }
    ;
    _close(context);
    _show(
      context,
      title: 'Success',
      message: message ?? 'Success',
      background: Colors.green.withValues(alpha: .9),
      icon: Icons.check_circle_outline_rounded,
    );
  }

  static void message({String title = "", String text = "", VoidCallback? onClick}) {
    final context = navigatorKey.currentContext;
    if (context == null) {
      LoggerUtil.instance.logError('Context is null, cannot show message snackbar');
      return;
    }

    _close(context);
    _show(
      context,
      title: title,
      message: text,
      background: context.colors.primary,
      color: context.colors.onPrimary,
      icon: Icons.call_rounded,
      durationSec: 3,
      onTap: onClick,
    );
  }

  static void exitToast() {
    final context = navigatorKey.currentContext;
    if (context == null) {
      LoggerUtil.instance.logError('Context is null, cannot show exit toast');
      return;
    }

    _close(context);
    _show(
      context,
      title: "",
      message: "Press back again to exit",
      background: context.colors.onSurface,
      color: context.colors.onPrimary,
      durationSec: 2,
    );
  }

  static void _close(BuildContext context) {
    _removeCurrentEntry?.call();
    _removeCurrentEntry = null;
    _currentEntry = null;
  }

  static void _show(
    BuildContext context, {
    required String title,
    required String message,
    required Color background,
    IconData? icon,
    Color color = Colors.white,
    int durationSec = 2,
    bool isTop = false,
    VoidCallback? onTap,
  }) {
    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) {
      LoggerUtil.instance.logError('Overlay is null, cannot show snackbar');
      return;
    }

    void removeEntry() {
      _currentEntry?.remove();
      _currentEntry = null;
      _removeCurrentEntry = null;
    }

    final entry = OverlayEntry(
      builder: (context) {
        return SafeArea(
          child: Align(
            alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(top: isTop ? 12 : 0, bottom: isTop ? 0 : 24, left: 16, right: 16),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    onTap?.call();
                    removeEntry();
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: background,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .2), blurRadius: 8, offset: Offset(0, 3))],
                    ),
                    child: Row(
                      children: [
                        if (icon != null) Icon(icon, size: 24, color: color),
                        if (icon != null) const SizedBox(width: 12),
                        Expanded(
                          child: Text(title.isEmpty ? message : "$title\n$message", style: TextStyle(color: color)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );

    _close(context);
    _currentEntry = entry;
    _removeCurrentEntry = removeEntry;
    overlay.insert(entry);

    Future.delayed(Duration(seconds: durationSec), () {
      if (_currentEntry == entry) {
        removeEntry();
      }
    });
  }
}
