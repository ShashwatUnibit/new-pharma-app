import 'dart:async';
import 'package:get/get.dart';

class SocketService extends GetxService {
  final StreamController<Map<String, dynamic>> streamController = StreamController<Map<String, dynamic>>.broadcast();
  final StreamController<Map<String, dynamic>> socketStreamController = StreamController<Map<String, dynamic>>.broadcast();
  bool isSocketConnected = false;

  Stream<Map<String, dynamic>> get stream => streamController.stream;
  Stream<Map<String, dynamic>> get socketStream => socketStreamController.stream;

  // Internal method to add events to the stream
  void addEvent(Map<String, dynamic> event) {
    streamController.add(event);
  }

  @override
  void onClose() {
    streamController.close();
    socketStreamController.close();
    super.onClose();
  }
}
