import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:drHeals/features/categories/view/category.view.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

class _FakeApp extends AppController {
  @override
  // ignore: must_call_super
  void onInit() {}
}

void main() {
  late _FakeApp app;

  setUp(() => app = Get.put<AppController>(_FakeApp()) as _FakeApp);
  tearDown(Get.reset);

  Future<void> pumpPage(WidgetTester tester, List<BaseCategoryItem> items, {Size? size, double textScale = 1}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size ?? const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: AllCategoriesView(categoryItems: items),
      ),
    );
  }

  testWidgets('shows a count only when the server sent one, and the live cart count', (tester) async {
    app.state = app.state.copyWith(cartCount: 3);
    await pumpPage(tester, [
      CategoryGroups(id: '1', name: 'Pain Relief', productCount: 142),
      Categories(id: '2', name: 'Diabetes', productCount: 1),
      Categories(id: '3', name: 'Skin Care', productCount: 0),
      Categories(id: '4', name: 'Vitamins'),
    ]);
    expect(find.text('142 Products'), findsOneWidget);
    expect(find.text('1 Product'), findsOneWidget);
    expect(find.textContaining(RegExp(r'\d+ Products?$')), findsNWidgets(2));
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('no categories: the help card still shows', (tester) async {
    await pumpPage(tester, []);
    expect(find.text('SHOP BY CATEGORY'), findsNothing);
    expect(find.text('Contact Support'), findsOneWidget);
  });

  testWidgets('fits narrow and wide screens with large text', (tester) async {
    final items = [
      for (final name in ['Cardiovascular Care', 'Baby', 'Ayurveda & Herbal Supplements', 'Devices'])
        Categories(id: name, name: name, productCount: 12345),
    ];
    for (final size in const [Size(320, 1400), Size(430, 1400)]) {
      await pumpPage(tester, items, size: size, textScale: 1.3);
      expect(tester.takeException(), isNull);
    }
  });
}
