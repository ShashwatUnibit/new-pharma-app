// Generated from docs/ai/design-system/tokens.json (color.tokens). Edit the JSON, not the values.
import 'package:flutter/material.dart';

/// Clarivance One colour tokens (Lagoon palette) for light and dark themes.
///
/// Read with `context.appColors` (see `theme.util.dart`).
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primaryPressed,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.secondary,
    required this.onSecondary,
    required this.accent,
    required this.onAccent,
    required this.accentContainer,
    required this.onAccentContainer,
    required this.surface,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.infoContainer,
    required this.onInfoContainer,
    required this.rx,
    required this.rxContainer,
    required this.discount,
    required this.onDiscount,
    required this.rating,
    required this.scrim,
    required this.focusRing,
    required this.statusPendingBg,
    required this.statusPendingFg,
    required this.statusProcessingBg,
    required this.statusProcessingFg,
    required this.statusShippedBg,
    required this.statusShippedFg,
    required this.statusInTransitBg,
    required this.statusInTransitFg,
    required this.statusOutForDeliveryBg,
    required this.statusOutForDeliveryFg,
    required this.statusDeliveredBg,
    required this.statusDeliveredFg,
    required this.statusCancelledBg,
    required this.statusCancelledFg,
    required this.statusReturnedBg,
    required this.statusReturnedFg,
    required this.statusReturnApprovedBg,
    required this.statusReturnApprovedFg,
    required this.statusReturnRejectedBg,
    required this.statusReturnRejectedFg,
    required this.statusRxApprovedBg,
    required this.statusRxApprovedFg,
    required this.statusRxRejectedBg,
    required this.statusRxRejectedFg,
  });

  /// Lagoon teal. Primary CTAs, sticky cart bar, selected nav item, links, active chips, focus ring. White text on it (5.5:1); in dark use on-primary.
  final Color primary;

  /// Text and icons on primary fills (5.5:1 light, 7.0:1 dark).
  final Color onPrimary;

  /// Pressed/hover state of primary fills.
  final Color primaryPressed;

  /// Tinted section bands (Pillo's lavender role): quick-action tiles, ETA strip, category panel, selected radio cards, info banners.
  final Color primaryContainer;

  /// Text and icons on primary-container (11.1:1 light, 8.9:1 dark). primary text also passes on it (4.8:1).
  final Color onPrimaryContainer;

  /// Deep ink-teal for dark promo banners and hero cards (Pillo's navy banner role).
  final Color secondary;

  /// Text on secondary banners (15:1).
  final Color onSecondary;

  /// Zest lime. Discount pills, ETA bolt chip, 'new' highlights, banner CTA on secondary. Never for body text; never on white without on-accent text inside.
  final Color accent;

  /// Text on accent fills (12.1:1 light, 10.5:1 dark).
  final Color onAccent;

  /// Soft lime background for savings strips and cashback notes.
  final Color accentContainer;

  /// Text on accent-container.
  final Color onAccentContainer;

  /// Page background and cards.
  final Color surface;

  /// Cards that sit on a tinted container.
  final Color surfaceContainerLowest;

  /// Grouped list backgrounds, skeleton base.
  final Color surfaceContainerLow;

  /// Search field fill, chip fill, stepper fill.
  final Color surfaceContainer;

  /// Pressed rows, skeleton shimmer highlight.
  final Color surfaceContainerHigh;

  /// Disabled button fill, segmented track.
  final Color surfaceContainerHighest;

  /// Primary text on surface and every surface-container (16.5:1 light, 15.4:1 dark).
  final Color onSurface;

  /// Secondary text: brand line, pack size, timestamps, helper text (6.4:1 on surface, 5.9:1 on surface-container-low; 8.3:1 dark).
  final Color onSurfaceVariant;

  /// Text-field and outlined-button borders, unselected radio (3.6:1 on surface).
  final Color outline;

  /// Card borders, dividers, dashed upload tile. Decorative only.
  final Color outlineVariant;

  /// Errors, destructive buttons, Emergency tile, strike price never uses this.
  final Color error;

  /// Text on error fills.
  final Color onError;

  /// Error banner/toast background, 'Only n left' chip.
  final Color errorContainer;

  /// Text on error-container.
  final Color onErrorContainer;

  /// Success icons, 'Delivered', savings amounts, FREE delivery.
  final Color success;

  /// Text on success fills.
  final Color onSuccess;

  /// Savings strip ('You saved ₹60'), success toast background.
  final Color successContainer;

  /// Text on success-container.
  final Color onSuccessContainer;

  /// Warning text/icons: pending payment, 'Under review'.
  final Color warning;

  /// Warning banners and pending badges.
  final Color warningContainer;

  /// Text on warning-container.
  final Color onWarningContainer;

  /// Neutral info icons, 'Processing' status.
  final Color info;

  /// Info toasts and notes.
  final Color infoContainer;

  /// Text on info-container.
  final Color onInfoContainer;

  /// Rx (prescription required) tag text and icon.
  final Color rx;

  /// Rx tag background.
  final Color rxContainer;

  /// Discount badge fill ('12% OFF'). Text uses on-discount.
  final Color discount;

  /// Text on discount badges.
  final Color onDiscount;

  /// Star fill and rating number (3.8:1 on surface; stars are always paired with the number).
  final Color rating;

  /// Behind dialogs, sheets and the blocking loader.
  final Color scrim;

  /// 2px focus outline, 2px offset, on every focusable control.
  final Color focusRing;

  /// Status badge background: Order Pending, Rx Submitted. Always paired with text + icon.
  final Color statusPendingBg;

  /// Status badge text/icon: Order Pending, Rx Submitted.
  final Color statusPendingFg;

  /// Status badge background: Order Processing, Rx Under review. Always paired with text + icon.
  final Color statusProcessingBg;

  /// Status badge text/icon: Order Processing, Rx Under review.
  final Color statusProcessingFg;

  /// Status badge background: Shipped. Always paired with text + icon.
  final Color statusShippedBg;

  /// Status badge text/icon: Shipped.
  final Color statusShippedFg;

  /// Status badge background: In Transit. Always paired with text + icon.
  final Color statusInTransitBg;

  /// Status badge text/icon: In Transit.
  final Color statusInTransitFg;

  /// Status badge background: Out for Delivery. Always paired with text + icon.
  final Color statusOutForDeliveryBg;

  /// Status badge text/icon: Out for Delivery.
  final Color statusOutForDeliveryFg;

  /// Status badge background: Delivered, Rx Completed. Always paired with text + icon.
  final Color statusDeliveredBg;

  /// Status badge text/icon: Delivered, Rx Completed.
  final Color statusDeliveredFg;

  /// Status badge background: Cancelled. Always paired with text + icon.
  final Color statusCancelledBg;

  /// Status badge text/icon: Cancelled.
  final Color statusCancelledFg;

  /// Status badge background: Returned. Always paired with text + icon.
  final Color statusReturnedBg;

  /// Status badge text/icon: Returned.
  final Color statusReturnedFg;

  /// Status badge background: Return Approved. Always paired with text + icon.
  final Color statusReturnApprovedBg;

  /// Status badge text/icon: Return Approved.
  final Color statusReturnApprovedFg;

  /// Status badge background: Return Rejected, Cancellation Rejected. Always paired with text + icon.
  final Color statusReturnRejectedBg;

  /// Status badge text/icon: Return Rejected, Cancellation Rejected.
  final Color statusReturnRejectedFg;

  /// Status badge background: Prescription Approved (action needed). Always paired with text + icon.
  final Color statusRxApprovedBg;

  /// Status badge text/icon: Prescription Approved (action needed).
  final Color statusRxApprovedFg;

  /// Status badge background: Prescription Rejected, Re-upload needed (user_rejected). Always paired with text + icon.
  final Color statusRxRejectedBg;

  /// Status badge text/icon: Prescription Rejected, Re-upload needed (user_rejected).
  final Color statusRxRejectedFg;

  static const AppColors light = AppColors(
    primary: Color(0xFF00747C),
    onPrimary: Color(0xFFFFFFFF),
    primaryPressed: Color(0xFF005B61),
    primaryContainer: Color(0xFFDDF4F2),
    onPrimaryContainer: Color(0xFF00393D),
    secondary: Color(0xFF0B2B2E),
    onSecondary: Color(0xFFFFFFFF),
    accent: Color(0xFFCBF26B),
    onAccent: Color(0xFF10291F),
    accentContainer: Color(0xFFF3FCD9),
    onAccentContainer: Color(0xFF34450A),
    surface: Color(0xFFFFFFFF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF6F9F8),
    surfaceContainer: Color(0xFFF0F5F4),
    surfaceContainerHigh: Color(0xFFE9F0EF),
    surfaceContainerHighest: Color(0xFFE1E9E7),
    onSurface: Color(0xFF17211F),
    onSurfaceVariant: Color(0xFF55625F),
    outline: Color(0xFF7D8A87),
    outlineVariant: Color(0xFFDCE4E2),
    error: Color(0xFFC62828),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFDECEC),
    onErrorContainer: Color(0xFF8C1D18),
    success: Color(0xFF1E7A3C),
    onSuccess: Color(0xFFFFFFFF),
    successContainer: Color(0xFFE3F4E8),
    onSuccessContainer: Color(0xFF145A2B),
    warning: Color(0xFF8A5A00),
    warningContainer: Color(0xFFFFF2D6),
    onWarningContainer: Color(0xFF6B4500),
    info: Color(0xFF1D5FA8),
    infoContainer: Color(0xFFE6F0FB),
    onInfoContainer: Color(0xFF154A85),
    rx: Color(0xFF8E2A6B),
    rxContainer: Color(0xFFFBE7F2),
    discount: Color(0xFFCBF26B),
    onDiscount: Color(0xFF10291F),
    rating: Color(0xFFB87400),
    scrim: Color(0x8F081615),
    focusRing: Color(0xFF00747C),
    statusPendingBg: Color(0xFFFFF2D6),
    statusPendingFg: Color(0xFF6B4500),
    statusProcessingBg: Color(0xFFE6F0FB),
    statusProcessingFg: Color(0xFF154A85),
    statusShippedBg: Color(0xFFDDF4F2),
    statusShippedFg: Color(0xFF00393D),
    statusInTransitBg: Color(0xFFDDF4F2),
    statusInTransitFg: Color(0xFF00393D),
    statusOutForDeliveryBg: Color(0xFFF3FCD9),
    statusOutForDeliveryFg: Color(0xFF34450A),
    statusDeliveredBg: Color(0xFFE3F4E8),
    statusDeliveredFg: Color(0xFF145A2B),
    statusCancelledBg: Color(0xFFFDECEC),
    statusCancelledFg: Color(0xFF8C1D18),
    statusReturnedBg: Color(0xFFE9F0EF),
    statusReturnedFg: Color(0xFF17211F),
    statusReturnApprovedBg: Color(0xFFE3F4E8),
    statusReturnApprovedFg: Color(0xFF145A2B),
    statusReturnRejectedBg: Color(0xFFFDECEC),
    statusReturnRejectedFg: Color(0xFF8C1D18),
    statusRxApprovedBg: Color(0xFFE3F4E8),
    statusRxApprovedFg: Color(0xFF145A2B),
    statusRxRejectedBg: Color(0xFFFDECEC),
    statusRxRejectedFg: Color(0xFF8C1D18),
  );

  static const AppColors dark = AppColors(
    primary: Color(0xFF5ED3CC),
    onPrimary: Color(0xFF003A3D),
    primaryPressed: Color(0xFF8BE3DD),
    primaryContainer: Color(0xFF0F4245),
    onPrimaryContainer: Color(0xFFBDEFEB),
    secondary: Color(0xFF163A3D),
    onSecondary: Color(0xFFE3ECEA),
    accent: Color(0xFFBCE35C),
    onAccent: Color(0xFF10291F),
    accentContainer: Color(0xFF27320F),
    onAccentContainer: Color(0xFFDDF3A0),
    surface: Color(0xFF0E1514),
    surfaceContainerLowest: Color(0xFF0A100F),
    surfaceContainerLow: Color(0xFF141C1B),
    surfaceContainer: Color(0xFF182221),
    surfaceContainerHigh: Color(0xFF1F2A29),
    surfaceContainerHighest: Color(0xFF27322F),
    onSurface: Color(0xFFE3ECEA),
    onSurfaceVariant: Color(0xFFA3B1AE),
    outline: Color(0xFF8B9896),
    outlineVariant: Color(0xFF2F3B39),
    error: Color(0xFFFF8A80),
    onError: Color(0xFF3B0906),
    errorContainer: Color(0xFF4A1512),
    onErrorContainer: Color(0xFFFFD9D4),
    success: Color(0xFF6FD58E),
    onSuccess: Color(0xFF04220F),
    successContainer: Color(0xFF13361F),
    onSuccessContainer: Color(0xFFB6F0C6),
    warning: Color(0xFFFFC34D),
    warningContainer: Color(0xFF3D2B05),
    onWarningContainer: Color(0xFFFFE2A8),
    info: Color(0xFF8DB8F0),
    infoContainer: Color(0xFF132A45),
    onInfoContainer: Color(0xFFD3E4FA),
    rx: Color(0xFFF49AD0),
    rxContainer: Color(0xFF44162F),
    discount: Color(0xFFBCE35C),
    onDiscount: Color(0xFF10291F),
    rating: Color(0xFFFFC34D),
    scrim: Color(0xA3000000),
    focusRing: Color(0xFF8BE3DD),
    statusPendingBg: Color(0xFF3D2B05),
    statusPendingFg: Color(0xFFFFE2A8),
    statusProcessingBg: Color(0xFF132A45),
    statusProcessingFg: Color(0xFFD3E4FA),
    statusShippedBg: Color(0xFF0F4245),
    statusShippedFg: Color(0xFFBDEFEB),
    statusInTransitBg: Color(0xFF0F4245),
    statusInTransitFg: Color(0xFFBDEFEB),
    statusOutForDeliveryBg: Color(0xFF27320F),
    statusOutForDeliveryFg: Color(0xFFDDF3A0),
    statusDeliveredBg: Color(0xFF13361F),
    statusDeliveredFg: Color(0xFFB6F0C6),
    statusCancelledBg: Color(0xFF4A1512),
    statusCancelledFg: Color(0xFFFFD9D4),
    statusReturnedBg: Color(0xFF1F2A29),
    statusReturnedFg: Color(0xFFE3ECEA),
    statusReturnApprovedBg: Color(0xFF13361F),
    statusReturnApprovedFg: Color(0xFFB6F0C6),
    statusReturnRejectedBg: Color(0xFF4A1512),
    statusReturnRejectedFg: Color(0xFFFFD9D4),
    statusRxApprovedBg: Color(0xFF13361F),
    statusRxApprovedFg: Color(0xFFB6F0C6),
    statusRxRejectedBg: Color(0xFF4A1512),
    statusRxRejectedFg: Color(0xFFFFD9D4),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primaryPressed,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? secondary,
    Color? onSecondary,
    Color? accent,
    Color? onAccent,
    Color? accentContainer,
    Color? onAccentContainer,
    Color? surface,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? outline,
    Color? outlineVariant,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? rx,
    Color? rxContainer,
    Color? discount,
    Color? onDiscount,
    Color? rating,
    Color? scrim,
    Color? focusRing,
    Color? statusPendingBg,
    Color? statusPendingFg,
    Color? statusProcessingBg,
    Color? statusProcessingFg,
    Color? statusShippedBg,
    Color? statusShippedFg,
    Color? statusInTransitBg,
    Color? statusInTransitFg,
    Color? statusOutForDeliveryBg,
    Color? statusOutForDeliveryFg,
    Color? statusDeliveredBg,
    Color? statusDeliveredFg,
    Color? statusCancelledBg,
    Color? statusCancelledFg,
    Color? statusReturnedBg,
    Color? statusReturnedFg,
    Color? statusReturnApprovedBg,
    Color? statusReturnApprovedFg,
    Color? statusReturnRejectedBg,
    Color? statusReturnRejectedFg,
    Color? statusRxApprovedBg,
    Color? statusRxApprovedFg,
    Color? statusRxRejectedBg,
    Color? statusRxRejectedFg,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryPressed: primaryPressed ?? this.primaryPressed,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      accentContainer: accentContainer ?? this.accentContainer,
      onAccentContainer: onAccentContainer ?? this.onAccentContainer,
      surface: surface ?? this.surface,
      surfaceContainerLowest: surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest: surfaceContainerHighest ?? this.surfaceContainerHighest,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      info: info ?? this.info,
      infoContainer: infoContainer ?? this.infoContainer,
      onInfoContainer: onInfoContainer ?? this.onInfoContainer,
      rx: rx ?? this.rx,
      rxContainer: rxContainer ?? this.rxContainer,
      discount: discount ?? this.discount,
      onDiscount: onDiscount ?? this.onDiscount,
      rating: rating ?? this.rating,
      scrim: scrim ?? this.scrim,
      focusRing: focusRing ?? this.focusRing,
      statusPendingBg: statusPendingBg ?? this.statusPendingBg,
      statusPendingFg: statusPendingFg ?? this.statusPendingFg,
      statusProcessingBg: statusProcessingBg ?? this.statusProcessingBg,
      statusProcessingFg: statusProcessingFg ?? this.statusProcessingFg,
      statusShippedBg: statusShippedBg ?? this.statusShippedBg,
      statusShippedFg: statusShippedFg ?? this.statusShippedFg,
      statusInTransitBg: statusInTransitBg ?? this.statusInTransitBg,
      statusInTransitFg: statusInTransitFg ?? this.statusInTransitFg,
      statusOutForDeliveryBg: statusOutForDeliveryBg ?? this.statusOutForDeliveryBg,
      statusOutForDeliveryFg: statusOutForDeliveryFg ?? this.statusOutForDeliveryFg,
      statusDeliveredBg: statusDeliveredBg ?? this.statusDeliveredBg,
      statusDeliveredFg: statusDeliveredFg ?? this.statusDeliveredFg,
      statusCancelledBg: statusCancelledBg ?? this.statusCancelledBg,
      statusCancelledFg: statusCancelledFg ?? this.statusCancelledFg,
      statusReturnedBg: statusReturnedBg ?? this.statusReturnedBg,
      statusReturnedFg: statusReturnedFg ?? this.statusReturnedFg,
      statusReturnApprovedBg: statusReturnApprovedBg ?? this.statusReturnApprovedBg,
      statusReturnApprovedFg: statusReturnApprovedFg ?? this.statusReturnApprovedFg,
      statusReturnRejectedBg: statusReturnRejectedBg ?? this.statusReturnRejectedBg,
      statusReturnRejectedFg: statusReturnRejectedFg ?? this.statusReturnRejectedFg,
      statusRxApprovedBg: statusRxApprovedBg ?? this.statusRxApprovedBg,
      statusRxApprovedFg: statusRxApprovedFg ?? this.statusRxApprovedFg,
      statusRxRejectedBg: statusRxRejectedBg ?? this.statusRxRejectedBg,
      statusRxRejectedFg: statusRxRejectedFg ?? this.statusRxRejectedFg,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primaryPressed: Color.lerp(primaryPressed, other.primaryPressed, t)!,
      primaryContainer: Color.lerp(primaryContainer, other.primaryContainer, t)!,
      onPrimaryContainer: Color.lerp(onPrimaryContainer, other.onPrimaryContainer, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentContainer: Color.lerp(accentContainer, other.accentContainer, t)!,
      onAccentContainer: Color.lerp(onAccentContainer, other.onAccentContainer, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainerLowest: Color.lerp(surfaceContainerLowest, other.surfaceContainerLowest, t)!,
      surfaceContainerLow: Color.lerp(surfaceContainerLow, other.surfaceContainerLow, t)!,
      surfaceContainer: Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      surfaceContainerHigh: Color.lerp(surfaceContainerHigh, other.surfaceContainerHigh, t)!,
      surfaceContainerHighest: Color.lerp(surfaceContainerHighest, other.surfaceContainerHighest, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      onSurfaceVariant: Color.lerp(onSurfaceVariant, other.onSurfaceVariant, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      outlineVariant: Color.lerp(outlineVariant, other.outlineVariant, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      errorContainer: Color.lerp(errorContainer, other.errorContainer, t)!,
      onErrorContainer: Color.lerp(onErrorContainer, other.onErrorContainer, t)!,
      success: Color.lerp(success, other.success, t)!,
      onSuccess: Color.lerp(onSuccess, other.onSuccess, t)!,
      successContainer: Color.lerp(successContainer, other.successContainer, t)!,
      onSuccessContainer: Color.lerp(onSuccessContainer, other.onSuccessContainer, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningContainer: Color.lerp(warningContainer, other.warningContainer, t)!,
      onWarningContainer: Color.lerp(onWarningContainer, other.onWarningContainer, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoContainer: Color.lerp(infoContainer, other.infoContainer, t)!,
      onInfoContainer: Color.lerp(onInfoContainer, other.onInfoContainer, t)!,
      rx: Color.lerp(rx, other.rx, t)!,
      rxContainer: Color.lerp(rxContainer, other.rxContainer, t)!,
      discount: Color.lerp(discount, other.discount, t)!,
      onDiscount: Color.lerp(onDiscount, other.onDiscount, t)!,
      rating: Color.lerp(rating, other.rating, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      statusPendingBg: Color.lerp(statusPendingBg, other.statusPendingBg, t)!,
      statusPendingFg: Color.lerp(statusPendingFg, other.statusPendingFg, t)!,
      statusProcessingBg: Color.lerp(statusProcessingBg, other.statusProcessingBg, t)!,
      statusProcessingFg: Color.lerp(statusProcessingFg, other.statusProcessingFg, t)!,
      statusShippedBg: Color.lerp(statusShippedBg, other.statusShippedBg, t)!,
      statusShippedFg: Color.lerp(statusShippedFg, other.statusShippedFg, t)!,
      statusInTransitBg: Color.lerp(statusInTransitBg, other.statusInTransitBg, t)!,
      statusInTransitFg: Color.lerp(statusInTransitFg, other.statusInTransitFg, t)!,
      statusOutForDeliveryBg: Color.lerp(statusOutForDeliveryBg, other.statusOutForDeliveryBg, t)!,
      statusOutForDeliveryFg: Color.lerp(statusOutForDeliveryFg, other.statusOutForDeliveryFg, t)!,
      statusDeliveredBg: Color.lerp(statusDeliveredBg, other.statusDeliveredBg, t)!,
      statusDeliveredFg: Color.lerp(statusDeliveredFg, other.statusDeliveredFg, t)!,
      statusCancelledBg: Color.lerp(statusCancelledBg, other.statusCancelledBg, t)!,
      statusCancelledFg: Color.lerp(statusCancelledFg, other.statusCancelledFg, t)!,
      statusReturnedBg: Color.lerp(statusReturnedBg, other.statusReturnedBg, t)!,
      statusReturnedFg: Color.lerp(statusReturnedFg, other.statusReturnedFg, t)!,
      statusReturnApprovedBg: Color.lerp(statusReturnApprovedBg, other.statusReturnApprovedBg, t)!,
      statusReturnApprovedFg: Color.lerp(statusReturnApprovedFg, other.statusReturnApprovedFg, t)!,
      statusReturnRejectedBg: Color.lerp(statusReturnRejectedBg, other.statusReturnRejectedBg, t)!,
      statusReturnRejectedFg: Color.lerp(statusReturnRejectedFg, other.statusReturnRejectedFg, t)!,
      statusRxApprovedBg: Color.lerp(statusRxApprovedBg, other.statusRxApprovedBg, t)!,
      statusRxApprovedFg: Color.lerp(statusRxApprovedFg, other.statusRxApprovedFg, t)!,
      statusRxRejectedBg: Color.lerp(statusRxRejectedBg, other.statusRxRejectedBg, t)!,
      statusRxRejectedFg: Color.lerp(statusRxRejectedFg, other.statusRxRejectedFg, t)!,
    );
  }
}
