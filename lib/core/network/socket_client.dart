import 'dart:async';

/// In-app event bus (`{"event"/"key": ..., "value"/"data": ...}` maps) shared by
/// Cubits and the legacy GetX `SocketService`, which delegates here.
class SocketClient {
  final StreamController<Map<String, dynamic>> _events = StreamController<Map<String, dynamic>>.broadcast();
  final StreamController<Map<String, dynamic>> _socketEvents = StreamController<Map<String, dynamic>>.broadcast();

  bool isConnected = false;

  Stream<Map<String, dynamic>> get events => _events.stream;
  Stream<Map<String, dynamic>> get socketEvents => _socketEvents.stream;

  StreamSink<Map<String, dynamic>> get eventSink => _events.sink;
  StreamSink<Map<String, dynamic>> get socketEventSink => _socketEvents.sink;

  void add(Map<String, dynamic> event) {
    if (!_events.isClosed) _events.add(event);
  }

  Future<void> dispose() async {
    await _events.close();
    await _socketEvents.close();
  }
}
