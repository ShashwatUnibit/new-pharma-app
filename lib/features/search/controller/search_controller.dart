import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/helper/snackbar_helper.dart';
import 'package:drHeals/core/network/api_client.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/category.model.dart';
import '../../../data/models/searchHint.model.dart';

/// The server's own order: no sort is sent for it.
const String defaultSort = "Popularity";

class SearchState {
  TextEditingController searchController;
  List<ProductData> searchResults;
  List<String> recentSearches;
  String searchError;
  bool isLoading;
  bool isPaginating;
  bool hasMore;
  int page;
  String lastQuery;

  /// Number of matches on the server, not only the loaded pages.
  int totalResults;

  /// False until the first answer, so the page doesn't flash "No recent searches".
  bool recentLoaded;

  // New UI states
  String selectedCategory;
  String selectedSort;

  SearchState({
    required this.searchController,
    this.searchResults = const [],
    this.recentSearches = const [],
    this.searchError = '',
    this.isLoading = false,
    this.isPaginating = false,
    this.hasMore = true,
    this.page = 1,
    this.lastQuery = '',
    this.totalResults = 0,
    this.recentLoaded = false,
    this.selectedCategory = "All",
    this.selectedSort = defaultSort,
  });

  SearchState copyWith({
    List<ProductData>? searchResults,
    List<String>? recentSearches,
    String? searchError,
    bool? isLoading,
    bool? isPaginating,
    bool? hasMore,
    int? page,
    String? lastQuery,
    int? totalResults,
    bool? recentLoaded,
    String? selectedCategory,
    String? selectedSort,
  }) {
    return SearchState(
      searchController: searchController,
      searchResults: searchResults ?? this.searchResults,
      recentSearches: recentSearches ?? this.recentSearches,
      searchError: searchError ?? this.searchError,
      isLoading: isLoading ?? this.isLoading,
      isPaginating: isPaginating ?? this.isPaginating,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      lastQuery: lastQuery ?? this.lastQuery,
      totalResults: totalResults ?? this.totalResults,
      recentLoaded: recentLoaded ?? this.recentLoaded,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedSort: selectedSort ?? this.selectedSort,
    );
  }
}

class SearchController extends GetxController {
  final _searchState = SearchState(searchController: TextEditingController()).obs;
  SearchState get state => _searchState.value;
  set state(SearchState value) => _searchState.value = value;

  Timer? _debounce;

  /// Changes with every edit and request, so a late answer for an older query is dropped.
  int _requestId = 0;

  /// There is no API for these yet.
  static const List<String> popularSearches = ["Paracetamol", "ORS", "Glucometer", "Sunscreen", "Cough syrup"];

  final RxList<Categories> categories = <Categories>[Categories(name: 'All')].obs;
  final List<String> sortOptions = [defaultSort, "Price: Low to High", "Price: High to Low", "Newest Arrivals"];

  @override
  void onInit() {
    super.onInit();
    getRecentSearchText();
    getCategoryFilters();
  }

  @override
  void onClose() {
    _debounce?.cancel();
    _requestId++;
    super.onClose();
  }

  void onSearchChanged(String query) {
    _debounce?.cancel();
    _requestId++;
    if (query.trim().isEmpty) {
      state = state.copyWith(searchResults: [], searchError: "", isLoading: false, isPaginating: false, lastQuery: "");
      getRecentSearchText();
      return;
    }
    // Shows "Searching…" from the first letter, not only after the wait.
    state = state.copyWith(searchResults: [], searchError: "", isLoading: true, isPaginating: false);
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      performSearch(query);
    });
  }

  void clearSearch() {
    state.searchController.clear();
    onSearchChanged("");
  }

  void getCategoryFilters() async {
    var resp = await ApiCall.get(UrlApi.getCategoriesFilter);
    LoggerUtil.instance.logError(resp);
    CategoryModel categoryFilterModel = CategoryModel.fromJson(resp);
    if (categoryFilterModel.status == "success") {
      categories.value = [Categories(name: 'All'), ...?categoryFilterModel.data?.categories];
      categories.refresh();
    }
  }

  Future<void> getRecentSearchText() async {
    var resp = await ApiCall.get(UrlApi.recentSearch);
    LoggerUtil.instance.logError(resp);
    SearchHintModel searchHintModel = SearchHintModel.fromJson(resp);
    if (searchHintModel.status == "success") {
      state = state.copyWith(recentSearches: List<String>.from(searchHintModel.data ?? []), recentLoaded: true);
    } else {
      state = state.copyWith(recentLoaded: true);
    }
  }

  Future<void> performSearch(String text) async {
    String query = text.trim();
    _debounce?.cancel();
    final requestId = ++_requestId;

    if (query.isEmpty) {
      state = state.copyWith(searchResults: [], searchError: "", isLoading: false, isPaginating: false, hasMore: true, page: 1, lastQuery: "");
      return;
    }
    state = state.copyWith(isLoading: true, isPaginating: false, searchError: "", page: 1, hasMore: true, lastQuery: query);
    try {
      // For now using the same API, we can add category filter if available
      String url = "${UrlApi.products}?search=$query&page=1&limit=10";
      if (state.selectedCategory != "All") {
        final categoryObj = categories.firstWhere((element) => element.name == state.selectedCategory, orElse: () => Categories());
        if (categoryObj.id != null && categoryObj.id!.isNotEmpty) {
          url += "&categoryId=${categoryObj.id}";
        }
      }
      if (state.selectedSort != defaultSort) {
        final sortVal = _getSortValue(state.selectedSort);
        if (sortVal != null) {
          url += "&sortBy=$sortVal";
        }
      }

      final resp = await _fetchFirstPage(url);
      if (requestId != _requestId) return;

      ProductModel productModel = ProductModel.fromJson(resp);

      if (resp['responseCode'] == 404) {
        state = state.copyWith(searchResults: [], totalResults: 0, isLoading: false, hasMore: false);
      } else if (productModel.status == "success") {
        final products = productModel.data?.products ?? [];
        final pagination = productModel.data?.pagination;

        state = state.copyWith(
          searchResults: products,
          totalResults: pagination?.total?.toInt() ?? products.length,
          isLoading: false,
          hasMore: (pagination?.page ?? 1) < (pagination?.pages ?? 1),
        );
      } else {
        state = state.copyWith(searchResults: [], searchError: productModel.message ?? "Search failed", isLoading: false);
      }
      FocusManager.instance.primaryFocus?.unfocus();
    } catch (e) {
      LoggerUtil.instance.e("Search Error: $e");
      if (requestId != _requestId) return;
      state = state.copyWith(searchResults: [], searchError: "Something went wrong", isLoading: false, hasMore: false);
    }
  }

  /// The server answers 404 when nothing matches. [ApiCall.get] hides the status, so this sends the
  /// same request through [ApiClient] on the same connection.
  Future<dynamic> _fetchFirstPage(String url) async {
    final resp = await ApiClient(dio: dio).sendRaw(ApiMethod.get, url);
    if (resp['responseCode'] == 501) ApiCall.forceLogout();
    return resp;
  }

  void removeRecent(String query) async {
    var resp = await ApiCall.put("${UrlApi.recentSearch}?recentSearch=$query", {});
    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      state = state.copyWith(recentSearches: state.recentSearches.where((element) => element != query).toList());
    }
  }

  void clearAllRecent() async {
    var resp = await ApiCall.put("${UrlApi.recentSearch}?isAll=true", {});
    ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      state = state.copyWith(recentSearches: []);
    }
  }

  void onRecentTap(String query) {
    state.searchController.value = TextEditingValue(
      text: query,
      selection: TextSelection.collapsed(offset: query.length),
    );
    performSearch(query);
  }

  void onCategorySelected(String category) {
    if (category == state.selectedCategory) {
      state = state.copyWith(selectedCategory: "All");
      performSearch(state.searchController.text);
      return;
    }
    state = state.copyWith(selectedCategory: category);
    performSearch(state.searchController.text);
  }

  void onSortChanged(String? sort) {
    if (sort == null) return;
    state = state.copyWith(selectedSort: sort);
    performSearch(state.searchController.text);
  }

  String? _getSortValue(String sortLabel) {
    switch (sortLabel) {
      case "Price: Low to High":
        return "price_low_to_high";
      case "Price: High to Low":
        return "price_high_to_low";
      case "Newest Arrivals":
        return "newest_arrivals";
      default:
        return null;
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isPaginating || !state.hasMore || state.lastQuery.isEmpty) return;

    final nextPage = state.page + 1;
    final requestId = _requestId;
    state = state.copyWith(isPaginating: true, page: nextPage);

    try {
      String url = "${UrlApi.products}?search=${state.lastQuery}&page=$nextPage&limit=10";
      if (state.selectedCategory != "All") {
        final categoryObj = categories.firstWhere((element) => element.name == state.selectedCategory, orElse: () => Categories());
        if (categoryObj.id != null && categoryObj.id!.isNotEmpty) {
          url += "&categoryId=${categoryObj.id}";
        }
      }
      if (state.selectedSort != defaultSort) {
        final sortVal = _getSortValue(state.selectedSort);
        if (sortVal != null) {
          url += "&sortBy=$sortVal";
        }
      }
      var resp = await ApiCall.get(url);
      if (requestId != _requestId) return;
      ProductModel productModel = ProductModel.fromJson(resp);

      if (productModel.status == "success") {
        final newProducts = productModel.data?.products ?? [];
        final pagination = productModel.data?.pagination;
        state = state.copyWith(searchResults: [...state.searchResults, ...newProducts], isPaginating: false, hasMore: (pagination?.page ?? 1) < (pagination?.pages ?? 1));
      } else {
        state = state.copyWith(isPaginating: false, hasMore: false);
      }
    } catch (e) {
      LoggerUtil.instance.e("Load More Error: $e");
      if (requestId != _requestId) return;
      state = state.copyWith(isPaginating: false, hasMore: false);
    }
  }

  Future<void> launchWhatsApp() async {
    final number = Get.find<AppController>().appConfig.support?.whatsapp ?? "";
    if (number.isEmpty) {
      SnackBarHelper.error("WhatsApp support is not available at the moment.");
      return;
    }
    final text = Uri.encodeComponent("I'm looking for a product: ${state.searchController.text}");
    try {
      if (await launchUrl(Uri.parse("https://wa.me/91$number?text=$text"), mode: LaunchMode.externalApplication)) return;
    } catch (e) {
      LoggerUtil.instance.e("Could not launch WhatsApp: $e");
    }
    SnackBarHelper.error("Could not open WhatsApp. Please try again.");
  }

  void onCategoryTap(Categories category) {
    appRouter.pushNamed(
      AppRoutes.browseProduct,
      extra: {"query": "&categoryId=${category.id}", "title": category.name},
    );
  }
}
