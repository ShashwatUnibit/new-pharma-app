import 'package:get/get.dart';
import 'package:drHeals/data/models/homeReview.model.dart';

class CustomerTextReviewState {
  List<ReviewData> reviews = [];
  bool isLoading;

  CustomerTextReviewState({this.reviews = const [], this.isLoading = false});
  CustomerTextReviewState copyWith({List<ReviewData>? reviews, bool? isLoading}) {
    return CustomerTextReviewState(reviews: reviews ?? this.reviews, isLoading: isLoading ?? this.isLoading);
  }
}

class CustomerTextReviewController extends GetxController {
  final _state = CustomerTextReviewState().obs;
  CustomerTextReviewState get state => _state.value;
  set state(CustomerTextReviewState value) => _state.value = value;

  void init(List<ReviewData> initialReviews) {
    state = CustomerTextReviewState(reviews: initialReviews);
  }

  // Future: Add fetch more logic if needed
}
