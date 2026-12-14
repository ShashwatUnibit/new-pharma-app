import 'package:get/get.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/article.model.dart';

class AllArticlesController extends GetxController {
  final RxList<ArticleData> allArticles = <ArticleData>[].obs;
  final RxList<ArticleData> filteredArticles = <ArticleData>[].obs;
  final RxList<String> categories = <String>["All"].obs;

  final RxString selectedCategory = "All".obs;
  final RxString searchQuery = "".obs;
  final RxBool isLoading = false.obs;

  int currentPage = 1;
  int futurePage = 1;

  @override
  void dispose(){
    allArticles.clear();
    filteredArticles.clear();
    categories.clear();
    super.dispose();
  }

  Future<void> fetchArticles() async {
    isLoading.value = true;
    try {
      final resp = await ApiCall.get("${UrlApi.homeData}/articles?page=$currentPage&limit=10");
      LoggerUtil.instance.logError(resp);

      final articleModel = ArticleModel.fromJson(resp);
      if (articleModel.status == "success" && articleModel.data != null) {
        if (currentPage == 1) {
          allArticles.assignAll(articleModel.data!);
        } else {
          allArticles.addAll(articleModel.data!);
          allArticles.refresh();
        }

        if (articleModel.data!.isNotEmpty) {
          futurePage++;
        }

        // Extract unique categories
        final uniqueCategories = allArticles.map((e) => e.category).whereType<String>().toSet().toList();
        categories.assignAll(["All", ...uniqueCategories]);

        applyFilters();
      }
    } catch (e) {
      LoggerUtil.instance.logError("Error fetching all articles: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void onScrollEnd() {
    if (!isLoading.value && futurePage > currentPage) {
      currentPage = futurePage;
      fetchArticles();
    }
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    applyFilters();
  }

  void updateCategory(String category) {
    selectedCategory.value = category;
    applyFilters();
  }

  void applyFilters() {
    var list = allArticles.where((article) {
      final matchesSearch = article.title?.toLowerCase().contains(searchQuery.value.toLowerCase()) ?? true;
      final matchesCategory = selectedCategory.value == "All" || article.category == selectedCategory.value;
      return matchesSearch && matchesCategory;
    }).toList();

    filteredArticles.assignAll(list);
  }

  List<ArticleData> get featuredArticles {
    return filteredArticles.take(2).toList();
  }

  List<ArticleData> get otherArticles {
    // Return the rest
    if (filteredArticles.length <= 2) return [];
    return filteredArticles.skip(2).toList();
  }
}
