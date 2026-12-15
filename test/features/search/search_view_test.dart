import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/network/socket_client.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'package:drHeals/data/models/category.model.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:drHeals/data/models/user.model.dart';
import 'package:drHeals/features/search/controller/search_controller.dart';
import 'package:drHeals/features/search/view/search_view.dart';
import 'package:drHeals/features/search/widgets/search_widgets.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:flutter/material.dart' hide SearchController;
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeApp extends AppController {
  @override
  // ignore: must_call_super
  void onInit() {}
}

class _FakeData extends DataController {
  @override
  // ignore: must_call_super
  void onInit() {}
}

class _FakeWishlist extends ProductCardController {
  bool fails = false;

  @override
  Future<void> addToWishList(String productId, {String? variantId}) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    if (fails) return;
    socketService.streamController.add({
      'key': 'wishAction',
      'data': {'productId': productId, 'wishId': 'w1'},
    });
  }
}

class _FakeSearch extends SearchController {
  List<String> recent = [];
  final List<String> searches = [];

  @override
  // ignore: must_call_super
  void onInit() {
    getRecentSearchText();
  }

  @override
  Future<void> getRecentSearchText() async {
    state = state.copyWith(recentSearches: recent, recentLoaded: true);
  }

  @override
  Future<void> performSearch(String text) async {
    searches.add('$text/${state.selectedCategory}/${state.selectedSort}');
  }
}

ProductData _product(String id, String name, {bool inStock = true}) => ProductData.fromJson({
  '_id': id,
  'brandName': 'Micro Labs',
  'descriptions': {'name': name, 'packSize': '15 Tablets'},
  'pricingAndOffers': {'price': 34, 'discount': 4, 'discountPercentage': 11},
  'inventory': {'inStock': inStock},
});

void main() {
  late AppController app;
  late _FakeSearch search;
  late _FakeWishlist wishlist;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferencesHelper.instance.init();
    sl.registerLazySingleton<SocketClient>(() => SocketClient());
  });

  Future<void> pumpSearch(WidgetTester tester, {List<String> recent = const [], bool guest = false}) async {
    await tester.pumpWidget(const SizedBox());
    Get.reset();
    Get.put(SocketService());
    app = Get.put<AppController>(_FakeApp());
    app.state = app.state.copyWith(userData: UserData.fromJson({if (guest) 'loginType': 'guest'}));
    Get.put<DataController>(_FakeData());
    wishlist = _FakeWishlist();
    Get.put<ProductCardController>(wishlist);
    search = _FakeSearch()..recent = recent;
    Get.put<SearchController>(search);
    search.categories.value = [Categories(name: 'All'), Categories(id: 'p', name: 'Pain Relief')];
    await tester.pumpWidget(
      MaterialApp(navigatorKey: navigatorKey, theme: AppTheme.lightTheme, home: const SearchView()),
    );
    await tester.pump();
  }

  /// Puts the page in the state after a finished search.
  Future<void> show(WidgetTester tester, {List<ProductData> products = const [], int? total, String error = ''}) async {
    search.state.searchController.text = 'dolo';
    search.state = search.state.copyWith(
      searchResults: products,
      totalResults: total ?? products.length,
      searchError: error,
      isLoading: false,
      hasMore: false,
    );
    await tester.pump();
  }

  testWidgets('without recent searches only the empty message shows', (tester) async {
    await pumpSearch(tester);
    expect(find.text('No recent searches'), findsOneWidget);
    expect(find.text('Popular searches'), findsNothing);
  });

  testWidgets('a recent or popular search runs at once', (tester) async {
    await pumpSearch(tester, recent: ['volini spray']);
    expect(find.text('Popular Health Categories', skipOffstage: false), findsOneWidget);
    await tester.tap(find.text('volini spray'));
    await tester.pump();
    expect(search.searches, ['volini spray/All/Popularity']);
    expect(search.state.searchController.text, 'volini spray');
  });

  testWidgets('typing shows Searching at once and searches after the wait; clearing cancels', (tester) async {
    await pumpSearch(tester);
    await tester.enterText(find.byType(TextField), 'azith');
    await tester.pump();
    expect(find.byType(SearchSkeleton), findsOneWidget);
    expect(search.searches, isEmpty);
    await tester.pump(const Duration(milliseconds: 1300));
    expect(search.searches, ['azith/All/Popularity']);

    await tester.enterText(find.byType(TextField), 'azithro');
    await tester.pump();
    await tester.tap(find.byTooltip('Clear'));
    await tester.pump(const Duration(milliseconds: 1300));
    expect(search.searches, hasLength(1));
    expect(find.text('No recent searches'), findsOneWidget);
  });

  testWidgets('results show the server total, and the sort sheet searches again', (tester) async {
    await pumpSearch(tester);
    await show(tester, products: [_product('1', 'Dolo 650'), _product('2', 'Seroflo', inStock: false)], total: 24);
    expect(find.text('24 results found'), findsOneWidget);
    expect(find.text('Out of Stock'), findsOneWidget);
    await tester.tap(find.text('Popularity'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Price: Low to High'));
    await tester.pumpAndSettle();
    expect(search.searches, ['dolo/All/Price: Low to High']);
  });

  testWidgets('no results keeps an active category filter within reach', (tester) async {
    await pumpSearch(tester);
    await show(tester);
    expect(find.text('No Results Found'), findsOneWidget);
    expect(find.text('Pain Relief'), findsNothing);
    search.state = search.state.copyWith(selectedCategory: 'Pain Relief');
    await tester.pump();
    await tester.tap(find.text('All'));
    expect(search.searches, ['dolo/All/Popularity']);
  });

  testWidgets('an error offers Retry', (tester) async {
    await pumpSearch(tester);
    await show(tester, error: 'timeout');
    expect(find.text('Something went wrong'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(search.searches, ['dolo/All/Popularity']);
  });

  testWidgets('the heart fills at once and goes back when the request fails', (tester) async {
    await pumpSearch(tester);
    await show(tester, products: [_product('1', 'Dolo 650')]);
    final add = find.bySemanticsLabel('Add to wishlist');
    final remove = find.bySemanticsLabel('Remove from wishlist');
    wishlist.fails = true;
    await tester.tap(add);
    await tester.pump();
    expect(remove, findsOneWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(add, findsOneWidget);

    wishlist.fails = false;
    await tester.tap(add);
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(remove, findsOneWidget);
  });

  testWidgets('a guest gets the login dialog', (tester) async {
    await pumpSearch(tester, guest: true);
    await tester.tap(find.text('Upload prescription'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Login Required'), findsOneWidget);
  });
}
