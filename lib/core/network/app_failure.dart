import 'package:equatable/equatable.dart';

/// Typed error returned by repositories inside a [Result].
sealed class AppFailure extends Equatable {
  const AppFailure();

  @override
  List<Object?> get props => [];
}

/// No connection, DNS failure or timeout: the request never got a response.
final class NetworkFailure extends AppFailure {
  const NetworkFailure();
}

/// The server answered with an error, or with `status != "success"`.
final class ServerFailure extends AppFailure {
  const ServerFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

/// HTTP 401: the session is no longer valid.
final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure();
}

/// Anything else, e.g. an unparsable response.
final class UnknownFailure extends AppFailure {
  const UnknownFailure();
}
