import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drHeals/core/network/api_client.dart';
import 'package:drHeals/core/network/app_failure.dart';
import 'package:drHeals/core/network/result.dart';
import 'package:flutter_test/flutter_test.dart';

/// Answers every request with a fixed status and JSON body, or throws a connection error.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter({this.statusCode = 200, this.body = const {}, this.connectionError = false});

  final int statusCode;
  final Map<String, dynamic> body;
  final bool connectionError;

  @override
  Future<ResponseBody> fetch(RequestOptions options, Stream<Uint8List>? requestStream, Future<void>? cancelFuture) async {
    if (connectionError) {
      throw DioException.connectionError(requestOptions: options, reason: 'offline');
    }
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

ApiClient _client(_FakeAdapter adapter) => ApiClient(dio: Dio()..httpClientAdapter = adapter);

const _url = 'https://example.test/api/items?page=1';

void main() {
  group('ApiClient.send', () {
    test('maps status success to Success with parsed data', () async {
      final client = _client(_FakeAdapter(body: {'status': 'success', 'responseCode': 200, 'data': {'id': 7}}));

      final result = await client.send(ApiMethod.get, _url, parse: (data) => (data as Map)['id'] as int);

      expect(result, isA<Success<int>>().having((r) => r.value, 'value', 7));
    });

    test('maps status error with 200 to ServerFailure with the server message', () async {
      final client = _client(_FakeAdapter(body: {'status': 'error', 'responseCode': 400, 'message': 'Out of stock', 'data': null}));

      final result = await client.send(ApiMethod.get, _url, parse: (data) => data);

      expect((result as Failure).failure, const ServerFailure('Out of stock', statusCode: 400));
    });

    test('maps HTTP 500 to ServerFailure with message and status code', () async {
      final client = _client(_FakeAdapter(statusCode: 500, body: {'message': 'Server down'}));

      final result = await client.send(ApiMethod.get, _url, parse: (data) => data);

      expect((result as Failure).failure, const ServerFailure('Server down', statusCode: 500));
    });

    test('maps GET 401 to UnauthorizedFailure and calls onUnauthorized', () async {
      var loggedOut = false;
      final client = _client(_FakeAdapter(statusCode: 401, body: {'message': 'Expired'}))..onUnauthorized = () => loggedOut = true;

      final result = await client.send(ApiMethod.get, _url, parse: (data) => data);

      expect((result as Failure).failure, const UnauthorizedFailure());
      expect(loggedOut, isTrue);
    });

    test('maps a connection error to NetworkFailure', () async {
      final client = _client(_FakeAdapter(connectionError: true));

      final result = await client.send(ApiMethod.get, _url, parse: (data) => data);

      expect((result as Failure).failure, const NetworkFailure());
    });

    test('maps a parse error to UnknownFailure', () async {
      final client = _client(_FakeAdapter(body: {'status': 'success', 'data': {'id': 'x'}}));

      final result = await client.send(ApiMethod.get, _url, parse: (data) => (data as Map)['id'] as int);

      expect((result as Failure).failure, const UnknownFailure());
    });
  });

  group('ApiClient.sendRaw (legacy ApiCall shape)', () {
    test('returns the error envelope on HTTP errors', () async {
      final client = _client(_FakeAdapter(statusCode: 500, body: {'message': 'Server down'}));

      final response = await client.sendRaw(ApiMethod.get, _url);

      expect(response, {'status': 'error', 'message': 'Server down', 'responseCode': 500, 'data': null});
    });

    test('returns the response body unchanged when data is not encrypted', () async {
      final body = {'status': 'success', 'responseCode': 200, 'data': null};
      final client = _client(_FakeAdapter(body: body));

      expect(await client.sendRaw(ApiMethod.post, _url, {'a': 1}), body);
    });
  });
}
