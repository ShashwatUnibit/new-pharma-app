import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/features/addDetails/controller/addDetails.controller.dart';
import 'package:drHeals/features/addDetails/view/addDetails.view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('reports missing details and a wrong email, and blocks taps while saving', (tester) async {
    await tester.pumpWidget(
      MaterialApp(navigatorKey: navigatorKey, theme: AppTheme.lightTheme, home: const AddDetailsView()),
    );
    final continueButton = find.text('Continue');

    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pump();
    expect(find.textContaining('Please enter a name or email.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).last, 'not-an-email');
    await tester.ensureVisible(continueButton);
    await tester.tap(continueButton);
    await tester.pump();
    expect(find.textContaining('Please enter a valid email address.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));

    Get.find<AddDetailsController>().isLoading.value = true;
    await tester.pump();
    expect(find.text('Saving…'), findsOneWidget);
    expect(tester.widget<TextButton>(find.widgetWithText(TextButton, 'Skip for now')).onPressed, isNull);

    await tester.pumpWidget(const SizedBox());
    Get.delete<AddDetailsController>();
    await tester.pump(const Duration(seconds: 5));
  });
}
