import 'package:ali_flutter_template/core/network/failures/failures.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const mapper = DioFailureMapper();

  group('DioFailureMapper', () {
    test('maps timeout exceptions', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.connectionTimeout,
        ),
      );

      expect(failure.type, AppFailureType.timeout);
    });

    test('maps connection exceptions', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.connectionError,
        ),
      );

      expect(failure.type, AppFailureType.network);
    });

    test('maps cancelled exceptions', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.cancel,
        ),
      );

      expect(failure.type, AppFailureType.cancelled);
    });

    test('maps 401 invalid credentials', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 401,
            data: <String, dynamic>{'message': 'Invalid credentials'},
          ),
        ),
      );

      expect(failure.type, AppFailureType.invalidCredentials);
    });

    test('maps 401 unverified email', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 401,
            data: <String, dynamic>{'message': 'Please verify email first'},
          ),
        ),
      );

      expect(failure.type, AppFailureType.emailNotVerified);
    });

    test('maps 403 locked account', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 403,
            data: <String, dynamic>{'message': 'Account locked'},
          ),
        ),
      );

      expect(failure.type, AppFailureType.accountLocked);
    });

    test('maps 429 too many requests', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 429,
            data: <String, dynamic>{'message': 'Too many requests'},
          ),
        ),
      );

      expect(failure.type, AppFailureType.tooManyRequests);
    });

    test('maps 500 server errors', () {
      final failure = mapper.map(
        DioException(
          requestOptions: RequestOptions(path: '/login'),
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: RequestOptions(path: '/login'),
            statusCode: 500,
            data: <String, dynamic>{'message': 'Internal server error'},
          ),
        ),
      );

      expect(failure.type, AppFailureType.server);
    });
  });
}
