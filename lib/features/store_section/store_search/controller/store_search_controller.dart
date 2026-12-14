import 'dart:async';
import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/data/models/searchHint.model.dart';

class StoreSearchState {
  List<String> searchResults;
  String searchError;
  StoreSearchState({this.searchResults = const [], this.searchError = ''});

  StoreSearchState copyWith({List<String>? searchResults, String? searchError}) {
    return StoreSearchState(searchResults: searchResults ?? this.searchResults, searchError: searchError ?? this.searchError);
  }
}

class StoreSearchController extends GetxController {
  final _state = StoreSearchState().obs;
  StoreSearchState get state => _state.value;
  set state(StoreSearchState value) => _state.value = value;

  Timer? _debounce;

  @override
  void onClose() {
    _debounce?.cancel();
    super.onClose();
  }

  /// Called on each text change
  void onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), () {
      performSearch(query);
    });
  }

  /// Main search function
  Future<void> performSearch(String text) async {
    String query = text.trim();

    if (query.length < 3) {
      state = state.copyWith(searchResults: [], searchError: "");
      return;
    }

    try {
      var resp = await ApiCall.get("${UrlApi.searchHint}?query=$query");
      SearchHintModel model = SearchHintModel.fromJson(resp);

      if (model.status == "success") {
        final data = model.data ?? [];
        state = state.copyWith(searchResults: data, searchError: data.isEmpty ? 'No results found for "$query"' : "");
      } else {
        state = state.copyWith(searchResults: [], searchError: model.message ?? "An error occurred");
      }
    } catch (e) {
      state = state.copyWith(searchResults: [], searchError: "Something went wrong");
    }
  }

  void search(String value) {
    appRouter.pushNamed(AppRoutes.browseProduct, extra: {'title': 'Search Results for $value', 'query': "&search=$value"});
  }
}
