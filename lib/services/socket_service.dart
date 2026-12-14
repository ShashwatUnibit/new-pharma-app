import 'dart:async';
import 'package:get/get.dart';

import '../core/di/injector.dart';
import '../core/network/socket_client.dart';

/// Legacy GetX adapter over [SocketClient]. Deleted in the cleanup phase.
class SocketService extends GetxService {
  SocketClient get _client => sl<SocketClient>();

  StreamSink<Map<String, dynamic>> get streamController => _client.eventSink;
  StreamSink<Map<String, dynamic>> get socketStreamController => _client.socketEventSink;

  bool get isSocketConnected => _client.isConnected;
  set isSocketConnected(bool value) => _client.isConnected = value;

  Stream<Map<String, dynamic>> get stream => _client.events;
  Stream<Map<String, dynamic>> get socketStream => _client.socketEvents;

  void addEvent(Map<String, dynamic> event) => _client.add(event);
}
