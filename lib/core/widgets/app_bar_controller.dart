import 'package:get/get.dart';
import 'package:drHeals/data/state/app_state.dart';
import 'package:drHeals/services/app_service.dart';

class AppBarController extends GetxController {
  final cartCount = 0.obs;
  final walletBalance = (0.0).obs;
  final profilePicture = "".obs;

  @override
  void onInit() {
    super.onInit();

    final AppController appController = Get.find<AppController>();

    _updateFromState(appController.state);

    ever(appController.rxState, (AppState newState) {
      _updateFromState(newState);
    });
  }

  void _updateFromState(AppState state) {
    cartCount.value = state.cartCount;
    walletBalance.value = (state.userData.wallet ?? 0).toDouble();
    profilePicture.value = state.userData.profilePicture ?? "";
  }
}
