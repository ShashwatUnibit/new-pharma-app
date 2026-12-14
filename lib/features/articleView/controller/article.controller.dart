import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

import '../../../data/models/singleArticle.model.dart';

class ArticleController extends GetxController {
  final Rx<SingleArticleData> article = SingleArticleData().obs;
  final RxBool isLoading = false.obs;
  final RxInt likes = 0.obs;
  final RxBool isLiked = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    article.close();
    isLoading.close();
    likes.close();
    isLiked.close();
    super.onClose();
  }

  Future<void> fetchArticleDetails(String id) async {
    isLoading.value = true;
    try {
      final resp = await ApiCall.get("${UrlApi.homeData}/article/$id");
      SingleArticleModel singleArticleModel = SingleArticleModel.fromJson(resp);
      if (singleArticleModel.status == "success") {
        article.value = singleArticleModel.data!;
        article.refresh();
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching article: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void toggleLike() {
    isLiked.value = !isLiked.value;
    if (isLiked.value) {
      likes.value++;
    } else {
      likes.value--;
    }
  }
}
