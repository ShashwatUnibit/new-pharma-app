import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drHeals/core/api/call.api.dart';
import 'package:drHeals/features/search/controller/search_controller.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers by search term; a term in [held] waits for its completer.
class _FakeServer implements HttpClientAdapter {
  final Map<String, (int, Map<String, dynamic>)> answers = {};
  final Map<String, Completer<void>> held = {};

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    final term = options.uri.queryParameters['search'];
    await held[term]?.future;
    final (status, body) = answers[term] ?? (500, {'status': 'error', 'message': 'down'});
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

(int, Map<String, dynamic>) _found(String name, int total) => (
  200,
  {
    'status': 'success',
    'data': {
      'products': [
        {
          '_id': name,
          // The server sends some batch numbers as a number.
          'descriptions': {'name': name, 'batch': 1234, 'hsn': 3004},
        },
      ],
      'pagination': {'total': total, 'page': 1, 'limit': 10, 'pages': 3},
    },
  },
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _FakeServer server;
  late SearchController controller;

  setUp(() {
    server = _FakeServer();
    dio.httpClientAdapter = server;
    controller = SearchController();
  });

  test('success keeps the server total', () async {
    server.answers['dolo'] = _found('Dolo 650', 24);
    await controller.performSearch('dolo');
    expect(controller.state.searchResults.single.id, 'Dolo 650');
    expect(controller.state.totalResults, 24);
    expect(controller.state.hasMore, isTrue);
  });

  test('404 means no results, any other failure is an error', () async {
    server.answers['zyrtec'] = (404, {'status': 'error', 'message': 'No products found'});
    await controller.performSearch('zyrtec');
    expect(controller.state.searchError, isEmpty);
    expect(controller.state.searchResults, isEmpty);
    expect(controller.state.isLoading, isFalse);

    await controller.performSearch('crocin');
    expect(controller.state.searchError, isNotEmpty);
    expect(controller.state.isLoading, isFalse);
  });

  test('a late answer for an older query is dropped', () async {
    server.answers['dol'] = _found('Old', 1);
    server.answers['dolo'] = _found('New', 1);
    server.held['dol'] = Completer<void>();
    final old = controller.performSearch('dol');
    await controller.performSearch('dolo');
    server.held['dol']!.complete();
    await old;
    expect(controller.state.searchResults.single.id, 'New');
  });
}
