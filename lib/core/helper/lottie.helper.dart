import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieHelper {

  static Widget showLottie({
    required String animationAsset,
    double width = 300,
    double height = 300,
    BoxFit fit = BoxFit.fill,
    // Alignment alignment = Alignment.center,
  }) {
    return Lottie.asset(
      alignment: Alignment.center,
      animationAsset,
      width: width,
      height: height,
      fit: fit,
    );
  }

  static Widget showUrlLottie({
    required String lottieUrl,
    double width = 300,
    double height = 300,
    BoxFit fit = BoxFit.fill,
  }) {
    return Lottie.network(
      alignment: Alignment.center,
      lottieUrl,
      width: width,
      height: height,
      fit: fit,
    );
  }
}
