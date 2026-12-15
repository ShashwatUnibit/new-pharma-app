import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/features/onboarding/presentation/view/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  Future<void> pumpOnboarding(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const OnboardingScreen()),
        GoRoute(path: '/login', name: AppRoutes.login, builder: (_, _) => const Text('login page')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(theme: AppTheme.lightTheme, routerConfig: router));
  }

  testWidgets('Next walks the slides; the last one hides Skip and leads to Login', (tester) async {
    await pumpOnboarding(tester, const Size(320, 568));
    for (final title in ['Trusted Medicines', 'Safe & Secure', 'Fast Delivery']) {
      expect(find.text(title), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('24/7 Available'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('login page'), findsOneWidget);
  });

  testWidgets('Skip leads to Login', (tester) async {
    await pumpOnboarding(tester, const Size(390, 844));
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('login page'), findsOneWidget);
  });
}
