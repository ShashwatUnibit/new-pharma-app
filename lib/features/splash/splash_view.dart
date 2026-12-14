import 'package:flutter/material.dart';
import '../../core/utils/asset.util.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   Logger().i("Splash Screen Called ${DateTime.now()}");
    //   Get.find<AppController>().getAppConfig();
    // });
    return Scaffold(body: Center(child: Image.asset(AssetUtil.logo(), width: 150)));
  }
}
