import 'dart:async';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/product.model.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../data/models/category.model.dart';
import '../../../data/models/searchHint.model.dart';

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
    this.selectedCategory = "All",
    this.selectedSort = "Relevance",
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

  final RxList<Categories> categories = <Categories>[Categories(name: 'All')].obs;
  final List<String> sortOptions = ["Relevance", "Price: Low to High", "Price: High to Low", "Newest First"];

  @override
  void onInit() {
    super.onInit();
    getRecentSearchText();
    getCategoryFilters();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    resetState();
    state.searchController.dispose();
    super.dispose();
  }

  void resetState() {
    state.searchController.clear();
    state = state.copyWith(
      searchResults: [],
      recentSearches: [],
      lastQuery: "",
      searchError: "",
      isLoading: false,
      isPaginating: false,
      page: 1,
      selectedCategory: "All",
      selectedSort: "Relevance",
      hasMore: true,
    );
  }

  void onSearchChanged(String query) {
    if (query.trim().isEmpty) {
      state = state.copyWith(searchResults: [], isLoading: false, lastQuery: "");
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 1200), () {
      performSearch(query);
    });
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
      state = state.copyWith(recentSearches: List<String>.from(searchHintModel.data ?? []));
    }
  }

  Future<void> performSearch(String text) async {
    String query = text.trim();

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
      if (state.selectedSort != "Relevance") {
        final sortVal = _getSortValue(state.selectedSort);
        if (sortVal != null) {
          url += "&sortBy=$sortVal";
        }
      }

      var resp = await ApiCall.get(url);
      Logger().e(url);
      Logger().e(resp);

      ProductModel productModel = ProductModel.fromJson(resp);

      if (productModel.status == "success") {
        final products = productModel.data?.products ?? [];
        final pagination = productModel.data?.pagination;

        state = state.copyWith(searchResults: products, isLoading: false, hasMore: (pagination?.page ?? 1) < (pagination?.pages ?? 1));
      } else {
        state = state.copyWith(searchResults: [], searchError: productModel.message ?? "Search failed", isLoading: false);
      }
      FocusManager.instance.primaryFocus?.unfocus();
    } catch (e) {
      LoggerUtil.instance.e("Search Error: $e");
      state = state.copyWith(searchResults: [], searchError: "Something went wrong", isLoading: false, hasMore: false);
    }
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
    state.searchController.text = query;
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
      case "Newest First":
        return "newest_arrivals";
      default:
        return null;
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isPaginating || !state.hasMore || state.lastQuery.isEmpty) return;

    final nextPage = state.page + 1;
    state = state.copyWith(isPaginating: true, page: nextPage);

    try {
      String url = "${UrlApi.products}?search=${state.lastQuery}&page=$nextPage&limit=10";
      if (state.selectedCategory != "All") {
        final categoryObj = categories.firstWhere((element) => element.name == state.selectedCategory, orElse: () => Categories());
        if (categoryObj.id != null && categoryObj.id!.isNotEmpty) {
          url += "&categoryId=${categoryObj.id}";
        }
      }
      if (state.selectedSort != "Relevance") {
        final sortVal = _getSortValue(state.selectedSort);
        if (sortVal != null) {
          url += "&sortBy=$sortVal";
        }
      }
      var resp = await ApiCall.get(url);

      Logger().i(url);
      Logger().i(resp);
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
      state = state.copyWith(isPaginating: false, hasMore: false);
    }
  }

  void launchWhatsApp() async {
    final Uri url = Uri.parse("https://wa.me/911234567890?text=I'm looking for a product: ${state.searchController.text}");
    if (!await launchUrl(url)) {
      LoggerUtil.instance.e('Could not launch WhatsApp');
    }
  }

  void onResultItemTap(ProductData product) {
    appRouter.pushNamed(AppRoutes.productDetails, extra: {'productId': product.id});
  }
}
