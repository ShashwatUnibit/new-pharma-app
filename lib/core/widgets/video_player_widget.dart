import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidgetController extends GetxController {
  final String url;
  late VideoPlayerController videoController;
  var isInitialized = false.obs;
  var hasError = false.obs;

  VideoPlayerWidgetController(this.url);

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      videoController = VideoPlayerController.networkUrl(Uri.parse(url));
      await videoController.initialize();
      isInitialized.value = true;
      videoController.setLooping(true);
    } catch (e) {
      debugPrint("networkUrl failed, trying fallback: $e");
      try {
        videoController = VideoPlayerController.networkUrl(Uri.parse(url));
        await videoController.initialize();
        isInitialized.value = true;
        videoController.setLooping(true);
      } catch (e2) {
        hasError.value = true;
        debugPrint("Error initializing video: $e2");
      }
    }
  }

  void togglePlayback(bool play) {
    if (isInitialized.value) {
      if (play) {
        videoController.play();
      } else {
        videoController.pause();
      }
    }
  }

  @override
  void onClose() {
    if (isInitialized.value) {
      videoController.dispose();
    }
    super.onClose();
  }
}

class VideoPlayerWidget extends StatelessWidget {
  const VideoPlayerWidget({super.key, required this.url, required this.isPlaying});

  final String url;
  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VideoPlayerWidgetController>(
      init: VideoPlayerWidgetController(url),
      tag: url,
      builder: (controller) {
        return Obx(() {
          if (controller.hasError.value) {
            return const Center(child: Icon(Icons.error_outline, color: Colors.red, size: 40));
          }
          if (!controller.isInitialized.value) {
            return const Center(child: CircularProgressIndicator());
          }

          // Trigger playback based on prop
          controller.togglePlayback(isPlaying);

          return Center(
            child: AspectRatio(aspectRatio: controller.videoController.value.aspectRatio, child: VideoPlayer(controller.videoController)),
          );
        });
      },
    );
  }
}
