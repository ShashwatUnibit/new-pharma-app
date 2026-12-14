import 'dart:async';
import 'package:flutter/services.dart';
import 'package:drHeals/core/utils/logger.util.dart';

class ProximitySensorService {
  static const MethodChannel _channel = MethodChannel('com.astrobuzz.astrologer.app/proximity');

  static ProximitySensorService? _instance;
  static ProximitySensorService get instance {
    _instance ??= ProximitySensorService._();
    return _instance!;
  }

  ProximitySensorService._() {
    _channel.setMethodCallHandler(_handleMethodCall);
  }

  final StreamController<bool> _proximityController = StreamController<bool>.broadcast();
  Stream<bool> get proximityStream => _proximityController.stream;

  bool _isEnabled = false;

  Future<void> _handleMethodCall(MethodCall call) async {
    switch (call.method) {
      case 'onProximityChanged':
        final bool isNear = call.arguments as bool;
        _proximityController.add(isNear);
        break;
      default:
        LoggerUtil.instance.w('Unknown method: ${call.method}');
    }
  }

  /// Enable proximity sensor monitoring
  Future<bool> enableProximitySensor() async {
    try {
      final bool result = await _channel.invokeMethod('enableProximitySensor');
      _isEnabled = result;
      LoggerUtil.instance.i('Proximity sensor enabled: $result');
      return result;
    } catch (e) {
      LoggerUtil.instance.e('Failed to enable proximity sensor: $e');
      return false;
    }
  }

  /// Disable proximity sensor monitoring
  Future<bool> disableProximitySensor() async {
    try {
      final bool result = await _channel.invokeMethod('disableProximitySensor');
      _isEnabled = false;
      LoggerUtil.instance.i('Proximity sensor disabled: $result');
      return result;
    } catch (e) {
      LoggerUtil.instance.e('Failed to disable proximity sensor: $e');
      return false;
    }
  }

  /// Check if proximity sensor is currently enabled
  bool get isEnabled => _isEnabled;

  void dispose() {
    _proximityController.close();
  }
}
