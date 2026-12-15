import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/features/login/controller/login_controller.dart';
import 'package:drHeals/features/login/view/login_view.dart';
import 'package:drHeals/features/login/widgets/mobile_number_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  group('MobileNumberFormatter', () {
    TextEditingValue format(String text, {int? caret}) => const MobileNumberFormatter().formatEditUpdate(
      TextEditingValue.empty,
      TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: caret ?? text.length),
      ),
    );

    test('groups the digits and keeps ten of them', () {
      expect(format('98300').text, '98300');
      expect(format('983001').text, '98300 1');
      expect(format('98300123456').text, '98300 12345');
    });

    test('drops a pasted country code', () {
      expect(format('+91 98300 12345').text, '98300 12345');
      expect(format('9198300123').text, '91983 00123');
    });

    test('keeps the caret next to the same digit', () {
      expect(format('983001', caret: 6).selection.extentOffset, 7);
      expect(format('983001', caret: 2).selection.extentOffset, 2);
    });
  });

  testWidgets('Send OTP needs ten digits, then reports a number that became too short', (tester) async {
    addTearDown(Get.reset);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.lightTheme, home: const LoginView()));
    final button = find.widgetWithText(FilledButton, 'Send OTP');
    expect(tester.widget<FilledButton>(button).onPressed, isNull);

    await tester.enterText(find.byType(TextField), '9830012345');
    await tester.pump();
    expect(find.text('98300 12345'), findsOneWidget);
    expect(Get.find<LoginController>().phoneNumber, '9830012345');
    expect(tester.widget<FilledButton>(button).onPressed, isNotNull);

    await tester.enterText(find.byType(TextField), '9830012');
    await tester.pump();
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();
    expect(find.text('Please enter a 10-digit phone number'), findsOneWidget);
  });
}
