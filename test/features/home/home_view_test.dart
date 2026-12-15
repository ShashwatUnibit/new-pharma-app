import 'package:drHeals/core/const/data.const.dart';
import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/network/socket_client.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/data/models/address.model.dart';
import 'package:drHeals/data/models/homePageLayout.model.dart';
import 'package:drHeals/data/models/strip.model.dart';
import 'package:drHeals/data/models/user.model.dart';
import 'package:drHeals/features/home/view/home_view.dart';
import 'package:drHeals/features/home/widgets/home_skeleton.dart';
import 'package:drHeals/features/home/widgets/strip_component.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeApp extends AppController {
  @override
  // ignore: must_call_super
  void onInit() {}
}

class _FakeData extends DataController {
  int fetches = 0;
  bool fails = false;

  @override
  // ignore: must_call_super
  void onInit() {}

  @override
  Future<bool> fetchHomePageLayouts() async {
    fetches++;
    layoutFailed.value = fails;
    return !fails;
  }
}

void main() {
  late AppController app;
  late _FakeData data;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferencesHelper.instance.init();
    sl.registerLazySingleton<SocketClient>(() => SocketClient());
  });

  Future<void> pumpHome(WidgetTester tester, {bool guest = false, bool fails = false, bool tipShown = true}) async {
    // Drops the previous page, which holds on to the old controllers.
    await tester.pumpWidget(const SizedBox());
    Get.reset();
    Get.put(SocketService());
    app = Get.put<AppController>(_FakeApp());
    data = _FakeData()..fails = fails;
    Get.put<DataController>(data);
    await SharedPreferencesHelper.instance.setBool(DataConst.homeAddressTipShown, tipShown);
    app.state = app.state.copyWith(
      userData: UserData.fromJson({'username': 'Ananya Sen', 'wallet': 1250, if (guest) 'loginType': 'guest'}),
    );
    app.defaultAddress.value = AddressData.fromJson({'_id': 'a', 'city': 'Kolkata'});
    await tester.pumpWidget(
      MaterialApp(navigatorKey: navigatorKey, theme: AppTheme.lightTheme, home: const HomeView()),
    );
    await tester.pump();
  }

  /// Lets one-shot timers run out after the page is gone.
  Future<void> finish(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('first load shows the skeleton, a failure shows the card, Retry loads again', (tester) async {
    await pumpHome(tester);
    expect(find.byType(HomeSkeleton), findsOneWidget);
    expect(data.fetches, greaterThan(0));

    await pumpHome(tester, fails: true);
    await tester.pump();
    expect(find.text('Couldn’t load your home page'), findsOneWidget);
    data.fails = false;
    await tester.ensureVisible(find.text('Retry'));
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(find.text('Couldn’t load your home page'), findsNothing);
    await finish(tester);
  });

  testWidgets('guest gets a plain greeting, no wallet, and the login dialog on a gated tile', (tester) async {
    await pumpHome(tester, guest: true);
    expect(find.textContaining('there', findRichText: true), findsOneWidget);
    expect(find.text('₹1,250'), findsNothing);
    await tester.tap(find.text('Track Order'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Login Required'), findsOneWidget);
    await finish(tester);
  });

  testWidgets('offline banner follows the connection', (tester) async {
    await pumpHome(tester);
    expect(find.text('₹1,250'), findsOneWidget);
    app.offline.value = true;
    await tester.pump();
    expect(find.text('You’re offline. Showing saved info.'), findsOneWidget);
    app.offline.value = false;
    await tester.pump();
    expect(find.text('You’re offline. Showing saved info.'), findsNothing);
    await finish(tester);
  });

  testWidgets('address tip shows once and goes away by itself', (tester) async {
    await pumpHome(tester, tipShown: false);
    expect(find.text('Your order will be delivered here'), findsOneWidget);
    expect(SharedPreferencesHelper.instance.getBool(DataConst.homeAddressTipShown), isTrue);
    await tester.pump(const Duration(seconds: 7));
    expect(find.text('Your order will be delivered here'), findsNothing);
    await finish(tester);
  });

  testWidgets('an offer title is split, and a title without an amount stays whole', (tester) async {
    await pumpHome(tester);
    final block = HomePageLayoutData(id: '1', type: 'text');
    block.setCardFuture = Future.value(
      StripComponent(
        stripData: [
          StripData(title: 'Get up to 30% OFF', description: 'on health essentials', redirect: 'none'),
          StripData(title: 'Free delivery', redirect: 'none'),
        ],
      ),
    );
    data.state = DataState(homePageLayouts: [block], isLayoutInitialized: true);
    await tester.pump();
    await tester.pump();
    expect(find.text('GET UP TO'), findsOneWidget);
    expect(find.text('30% OFF'), findsOneWidget);
    expect(find.text('ON HEALTH ESSENTIALS'), findsOneWidget);
    expect(find.text('Free delivery'), findsOneWidget);
    await finish(tester);
  });
}
