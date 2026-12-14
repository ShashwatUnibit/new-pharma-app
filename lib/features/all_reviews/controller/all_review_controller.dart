import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/enum.const.dart';
import 'package:drHeals/core/utils/logger.util.dart';
import 'package:drHeals/data/models/review.model.dart';

class AllReviewState {
  List<ReviewData> reviews = [];
  bool isLoading;

  AllReviewState({this.reviews = const [], this.isLoading = false});
  AllReviewState copyWith({List<ReviewData>? reviews, bool? isLoading}) {
    return AllReviewState(reviews: reviews ?? this.reviews, isLoading: isLoading ?? this.isLoading);
  }
}

class AllReviewController extends GetxController {
  final _state = AllReviewState().obs;
  AllReviewState get state => _state.value;
  set state(AllReviewState value) => _state.value = value;

  int currentPage = 1;
  int futurePage = 1;
  String productId = '';

  void init(String prodId, ) {
    productId = prodId;

    currentPage = 1;
    futurePage = 1;
    state = AllReviewState();
    fetchReviews();
  }

  Future<void> fetchReviews() async {
    String apiUrl = '';
    // if (reviewType == ReviewType.product) {
      apiUrl = "${UrlApi.productReview}/$productId?page=$currentPage&limit=10";
    // }

    try {
      state = state.copyWith(isLoading: true);
      var resp = await ApiCall.get(apiUrl);

      ReviewModel reviewModel = ReviewModel.fromJson(resp);
      if (reviewModel.status == ApiStatus.success.name && (reviewModel.data?.reviews?.isNotEmpty ?? false)) {
        state = state.copyWith(reviews: [...state.reviews, ...(reviewModel.data?.reviews ?? [])]);
        currentPage = futurePage;
        futurePage++;
      }
    } catch (e) {
      LoggerUtil.instance.e("Error fetching all Product reviews: $e");
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void onScrollEnd() {
    if (futurePage > currentPage) {
      currentPage = futurePage;
      fetchReviews();
    }
  }
}
