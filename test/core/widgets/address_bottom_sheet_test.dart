import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/core/network/socket_client.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet.dart';
import 'package:drHeals/core/widgets/address/bottomSheet/address_bottom_sheet_controller.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

class _FakeController extends AddressBottomSheetController {
  _FakeController(this.result);

  final List<AddressData>? result;

  @override
  Future<void> fetchAddresses() async {
    state = result == null ? state.copyWith(isLoading: true) : state.copyWith(addresses: result);
  }
}

final _addresses = [
  AddressData(
    id: 'a',
    addressCategory: 'home',
    fullName: 'Ananya Sen',
    mobile: '9830012345',
    completeAddress: 'Flat 3B, Tara Apartments, 12 Lake Road',
    landmark: 'Near Lake Mall',
    city: 'Kolkata',
    state: 'West Bengal',
    pinCode: '700029',
    isDefault: true,
  ),
  AddressData(
    id: 'b',
    addressCategory: 'work',
    fullName: 'Ananya Sen',
    mobile: '9830012345',
    completeAddress: 'Infinity Benchmark, 9th Floor, Sector V, Salt Lake',
    city: 'Kolkata',
    pinCode: '700091',
  ),
  AddressData(
    id: 'c',
    addressCategory: 'other',
    fullName: 'Ratna Sen (Mom)',
    mobile: '9831144556',
    completeAddress: '22 Hindustan Park, Gariahat',
    city: 'Kolkata',
    pinCode: '700029',
  ),
];

void main() {
  setUpAll(() => sl.registerLazySingleton<SocketClient>(() => SocketClient()));

  Future<void> open(WidgetTester tester, List<AddressData>? result, {double width = 390, double textScale = 1}) async {
    tester.view.devicePixelRatio = 2;
    tester.view.physicalSize = Size(width * 2, 844 * 2);
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    Get.reset();
    Get.put(SocketService());
    Get.put<AddressBottomSheetController>(_FakeController(result));
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showAddressBottomSheet(context, selectedId: 'a'),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('lists the addresses with the selected one checked', (tester) async {
    await open(tester, _addresses);
    expect(find.text('Select Address'), findsOneWidget);
    expect(
      find.text('Flat 3B, Tara Apartments, 12 Lake Road, Near Lake Mall, Kolkata, West Bengal 700029'),
      findsOneWidget,
    );
    expect(find.text('+91 98300 12345'), findsNWidgets(2));
    expect(find.text('Default'), findsOneWidget);
    expect(find.text('Other'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Select Address'), findsNothing);
  });

  testWidgets('shows the empty message, and placeholders while loading', (tester) async {
    await open(tester, []);
    expect(find.text('No addresses found. Please add an address.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await open(tester, null);
    expect(find.text('No addresses found. Please add an address.'), findsNothing);
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await open(tester, _addresses, width: 320, textScale: 1.3);
    expect(tester.takeException(), isNull);
  });
}
