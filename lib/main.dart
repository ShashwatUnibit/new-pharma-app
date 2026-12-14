import 'package:drHeals/services/notification.service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/material.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/core/bloc/app_bloc_observer.dart';
import 'package:drHeals/core/bloc/app_bloc_scope.dart';
import 'package:drHeals/core/di/injector.dart';
import 'package:drHeals/core/helper/sharedPreferences.helper.dart';
import 'package:drHeals/core/routes/app_router.dart';
import 'package:drHeals/core/theme/app_theme.dart';
import 'package:drHeals/core/widgets/app_bar_controller.dart';
import 'package:drHeals/services/app_service.dart';
import 'package:drHeals/services/data_service.dart';
import 'package:drHeals/services/socket_service.dart';
import 'package:drHeals/core/widgets/product/product_card_controller.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await NotificationService().initialize();
  await Hive.initFlutter();
  await SharedPreferencesHelper.instance.init();
  configureDependencies();
  Bloc.observer = const AppBlocObserver();
  await ApiCall.configureDio();

  Get.put(SocketService());
  Get.put(DataController());
  Get.put(AppController());
  Get.put(AppBarController(), permanent: true);
  Get.put(ProductCardController());

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBlocScope(
      child: GetMaterialApp.router(
        title: 'Clarivance One',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        routeInformationProvider: appRouter.routeInformationProvider,
        routeInformationParser: appRouter.routeInformationParser,
        routerDelegate: appRouter.routerDelegate,
        builder: (context, child) {
          final mediaQueryData = MediaQuery.of(context);
          return MediaQuery(
            data: mediaQueryData.copyWith(textScaler: TextScaler.linear(1)),
            child: Overlay(
              initialEntries: [
                OverlayEntry(
                  builder: (context) {
                    return SafeArea(top: false, child: child ?? const SizedBox());
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
