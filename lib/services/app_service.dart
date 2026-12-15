import 'dart:async';
import 'package:drHeals/services/notification.service.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/api/url.api.dart';
import 'package:drHeals/core/const/data.const.dart';
import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/routes/app_router_name.dart';
import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/data/models/response.model.dart';
import 'package:drHeals/data/models/user.model.dart';
import 'package:drHeals/data/state/app_state.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_cubit.dart';
import 'package:drHeals/features/splash/presentation/view_model/app_config_state.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:drHeals/core/utils/logger.util.dart';

import '../core/utils/key.util.dart';
import '../data/models/address.model.dart';
import 'socket_service.dart';

class AppController extends GetxController {
  final _state = AppState.initial().obs;
  AppState get state => _state.value;
  Rx<AppState> get rxState => _state;
  set state(AppState value) => _state.value = value;
  Config appConfig = Config();
  Rx<AddressData> defaultAddress = AddressData().obs;

  bool get isGuest => state.userData.loginType == "guest";

  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  StreamSubscription? _socketSubscription;
  StreamSubscription<AppConfigState>? _configSubscription;
  bool _isOffline = false;

  /// True while the device has no connection; pages show the offline banner.
  final RxBool offline = false.obs;
  bool _noInternetEmitted = false;

  @override
  void onInit() {
    super.onInit();
    checkConnectivity();
    final configCubit = sl<AppConfigCubit>();
    _configSubscription = configCubit.stream.listen(_onConfigChanged);
    configCubit.load();
    _socketSubscription = Get.find<SocketService>().stream.listen((event) {
      final eventName = event['event'];
      if (eventName == KeyUtil.refreshAddressList ||
          eventName == KeyUtil.editAddress ||
          eventName == KeyUtil.deleteAddress ||
          eventName == KeyUtil.setDefaultAddress) {
        getDefaultAddress();
      }
    });
  }

  @override
  void onClose() {
    _connectivitySub?.cancel();
    _socketSubscription?.cancel();
    _configSubscription?.cancel();
    super.onClose();
  }

  /// Mirrors [AppConfigCubit] into the GetX state and leaves the splash once the config allows it.
  void _onConfigChanged(AppConfigState configState) {
    final config = configState.config;
    if (config != null) {
      appConfig = config;
      state = state.copyWith(appConfig: config);
    }
    switch (configState.status) {
      case AppConfigStatus.ready:
        initializeApp();
      case AppConfigStatus.maintenance:
        _redirect(AppRoutes.maintenance);
      case AppConfigStatus.forceUpdate:
        _redirect(AppRoutes.forceUpdate);
      case AppConfigStatus.loading:
      case AppConfigStatus.failure:
        break;
    }
  }

  void initializeApp() {
    final isFirstTime = SharedPreferencesHelper.instance.getBool(DataConst.firstTime) ?? true;

    if (isFirstTime) {
      SharedPreferencesHelper.instance.setBool(DataConst.firstTime, false);
      _redirect(AppRoutes.onBoarding);
      return;
    }

    final userId = SharedPreferencesHelper.instance.getString(DataConst.userId);
    final password = SharedPreferencesHelper.instance.getString(DataConst.password);

    if ((userId != null && userId.isNotEmpty) && (password != null && password.isNotEmpty)) {
      autoLogin(userId: userId, password: password);
    } else {
      _redirect(AppRoutes.login);
    }
  }

  Future<void> autoLogin({required String userId, required String password}) async {
    final fcmToken = await NotificationService.instance.getFcmToken();
    final postData = {"userId": userId, "password": password, "fcmToken": fcmToken};
    final resp = await ApiCall.post(UrlApi.autoLogin, postData);
    LoggerUtil.instance.e(resp);
    final UserModel userModel = UserModel.fromJson(resp);
    if (userModel.status == "success" && userModel.data != null) {
      SharedPreferencesHelper.instance.setString(DataConst.userId, userModel.data!.id ?? "");
      SharedPreferencesHelper.instance.setString(DataConst.password, userModel.data!.password ?? "");
      state = state.copyWith(userData: userModel.data);
      // Subscribe to topic - all
      NotificationService.instance.subscribeToTopic("all");
      NotificationService.instance.subscribeToTopic("user_$userId");
      fetchCartCount();
      Get.find<DataController>().init();
      Get.find<DataController>().fetchCartItems();
      if ((userModel.data?.username?.isEmpty ?? false) && (userModel.data?.email == null)) {
        _redirect(AppRoutes.addDetails);
      } else {
        getDefaultAddress();
        Get.find<DataController>().startPrescriptionPolling();
        _redirect(AppRoutes.home);
      }
    } else {
      _redirect(AppRoutes.login);
    }
  }

  bool isGuestUser() {
    return state.userData.loginType == "guest";
  }

  Future<bool> fetchUserProfile() async {
    final resp = await ApiCall.get(UrlApi.profile);
    final UserModel userModel = UserModel.fromJson(resp);
    if (userModel.status == "success" && userModel.data != null) {
      state = state.copyWith(userData: userModel.data);
      return true;
    } else {
      return false;
    }
  }

  Future<void> getDefaultAddress() async {
    final resp = await ApiCall.get(UrlApi.defaultAddress);
    final responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      final addressData = AddressData.fromJson(responseModel.data);
      defaultAddress.value = addressData;
      // await fetchShippingFee();
    } else {
      defaultAddress.value = AddressData();
    }
  }

  Future<void> fetchCartCount() async {
    final resp = await ApiCall.get("${UrlApi.cartCount}?addedByAdmin=false");
    final ResponseModel responseModel = ResponseModel.fromJson(resp);
    if (responseModel.status == "success") {
      final cartCount = responseModel.data?['itemCount'] ?? 0;
      state = state.copyWith(cartCount: cartCount);
    }
  }

  void clearUserData() {
    state = state.copyWith(userData: UserData(), cartCount: 0);
    defaultAddress.value = AddressData();
  }

  void _redirect(String routeName, [Map<String, dynamic>? params]) {
    appRouter.goNamed(routeName, queryParameters: params ?? {});
  }

  void checkConnectivity() {
    _connectivitySub?.cancel();
    _connectivitySub = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> result) {
      LoggerUtil.instance.i("Connectivity changed: $result");
      final isOffline = result.contains(ConnectivityResult.none);

      if (isOffline && !_isOffline) {
        _isOffline = true;
        offline.value = true;
        if (!_noInternetEmitted) {
          _noInternetEmitted = true;
        }
      } else if (!isOffline && _isOffline) {
        _isOffline = false;
        offline.value = false;
        _noInternetEmitted = false;
      }
    });
  }
}
