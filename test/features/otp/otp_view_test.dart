import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/features/otp/controller/otp_controller.dart';
import 'package:drHeals/features/otp/view/otp_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  Future<void> pumpOtp(WidgetTester tester, {String mobile = '9830012345', String process = 'signup'}) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        theme: AppTheme.lightTheme,
        home: OTPView(key: ValueKey(mobile), mobile: mobile, otpId: 'id-$mobile', contextProcess: process),
      ),
    );
    await tester.pump();
  }

  /// Stops the countdown and lets the toast run out, so no timer is left pending.
  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    Get.delete<OTPController>();
    await tester.pump(const Duration(seconds: 5));
  }

  testWidgets('counts down to Resend OTP and reports a missing or short code', (tester) async {
    await pumpOtp(tester);
    expect(find.text('OTP sent to +91 98300 12345'), findsOneWidget);
    expect(find.textContaining('Resend OTP in 0:30'), findsOneWidget);

    await tester.ensureVisible(find.text('Verify And Continue'));
    await tester.tap(find.text('Verify And Continue'));
    await tester.pump();
    expect(find.text('Please enter OTP'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, '482');
    await tester.pump();
    expect(find.text('Please enter OTP'), findsNothing);

    for (var i = 0; i < 31; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('Resend OTP'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('referral code opens on tap, and only for a new user', (tester) async {
    await pumpOtp(tester);
    await tester.ensureVisible(find.text('Enter Referral Code'));
    await tester.tap(find.text('Enter Referral Code'));
    await tester.pump();
    expect(find.text('Referral Code (Optional)'), findsOneWidget);

    await pumpOtp(tester, mobile: '9000000000', process: 'login');
    expect(find.text('Enter Referral Code'), findsNothing);
    await finish(tester);
  });

  testWidgets('a changed number replaces the old one', (tester) async {
    await pumpOtp(tester);
    await pumpOtp(tester, mobile: '9000000000');
    final controller = Get.find<OTPController>();
    expect(controller.phoneNumber, '9000000000');
    expect(controller.otpId, 'id-9000000000');
    await finish(tester);
  });
}
