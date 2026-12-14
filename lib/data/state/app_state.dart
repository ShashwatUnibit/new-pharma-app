import 'package:drHeals/data/models/appSetting.model.dart';
import 'package:drHeals/data/models/user.model.dart';

class AppState {
  final UserData userData;
  final Config appConfig;
  final int cartCount;

  AppState({required this.userData, required this.appConfig, required this.cartCount});

  AppState copyWith({UserData? userData, Config? appConfig, int? cartCount, num? wishCount}) {
    return AppState(userData: userData ?? this.userData, appConfig: appConfig ?? this.appConfig, cartCount: cartCount ?? this.cartCount);
  }

  factory AppState.initial() => AppState(userData: UserData(), appConfig: Config(), cartCount: 0);
}
