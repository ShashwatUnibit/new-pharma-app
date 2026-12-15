import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/core/theme/app_colors.dart';
import 'package:drHeals/core/theme/app_tokens.dart';
import 'package:drHeals/core/utils/theme.util.dart';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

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

  /// Green bar of the OTP page. Sits above the page footer, or above the keyboard when it is open.
  static void otpSent(String message) {
    _showBar(
      message,
      icon: Symbols.check_circle_rounded,
      background: (colors) => colors.success,
      foreground: (colors) => colors.onSuccess,
      bottom: 64,
      duration: const Duration(seconds: 3),
    );
  }

  /// Dark bar above the bottom navigation for work in progress. Stays until the returned callback runs.
  static VoidCallback progress(String message, {required IconData icon}) {
    return _showBar(
      message,
      icon: icon,
      background: (colors) => colors.onSurface,
      foreground: (colors) => colors.surface,
      bottom: AppSizes.bottomNavHeight + AppSpacing.s4,
    );
  }

  /// Shows a one-line bar and returns the callback that removes it.
  static VoidCallback _showBar(
    String message, {
    required IconData icon,
    required Color Function(AppColors colors) background,
    required Color Function(AppColors colors) foreground,
    required double bottom,
    Duration? duration,
  }) {
    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) {
      LoggerUtil.instance.logError('Overlay is null, cannot show snackbar');
      return () {};
    }
    _removeCurrentEntry?.call();

    late final OverlayEntry entry;
    void removeEntry() {
      if (_currentEntry != entry) return;
      entry.remove();
      _currentEntry = null;
      _removeCurrentEntry = null;
    }

    entry = OverlayEntry(
      builder: (context) {
        final colors = context.appColors;
        final keyboard = MediaQuery.viewInsetsOf(context).bottom;
        return Positioned(
          left: AppSpacing.s4,
          right: AppSpacing.s4,
          bottom: keyboard > 0 ? keyboard + AppSpacing.s3 : MediaQuery.paddingOf(context).bottom + bottom,
          child: Semantics(
            liveRegion: true,
            child: Material(
              color: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(minHeight: 44),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: background(colors),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: context.appShadows.s2,
                ),
                child: Row(
                  spacing: 10,
                  children: [
                    Icon(icon, size: AppSizes.iconL, fill: 1, color: foreground(colors)),
                    Expanded(
                      child: Text(message, style: context.textStyles.bodyMedium?.copyWith(color: foreground(colors))),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
    _currentEntry = entry;
    _removeCurrentEntry = removeEntry;
    overlay.insert(entry);
    if (duration != null) Future.delayed(duration, removeEntry);
    return removeEntry;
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
