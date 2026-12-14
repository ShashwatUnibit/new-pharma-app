import 'package:get/get.dart';
import 'package:drHeals/data/models/homeReview.model.dart';

class CustomerVideoReviewState {
  List<ReviewData> reviews = [];
  bool isLoading;

  CustomerVideoReviewState({this.reviews = const [], this.isLoading = false});
  CustomerVideoReviewState copyWith({List<ReviewData>? reviews, bool? isLoading}) {
    return CustomerVideoReviewState(reviews: reviews ?? this.reviews, isLoading: isLoading ?? this.isLoading);
  }
}

class CustomerVideoReviewController extends GetxController {
  final _state = CustomerVideoReviewState().obs;
  CustomerVideoReviewState get state => _state.value;
  set state(CustomerVideoReviewState value) => _state.value = value;

  void init(List<ReviewData> initialReviews) {
    state = CustomerVideoReviewState(reviews: initialReviews);
  }

  // Future: Add fetch more logic if needed
}
