import 'package:dio/dio.dart';

import 'app_failure.dart';
import 'failure_mapper.dart';

class DioFailureMapper implements FailureMapper {
  const DioFailureMapper();

  @override
  AppFailure map(Object error) {
    if (error is AppFailure) {
      return error;
    }
    if (error is DioException) {
      return _mapDio(error);
    }
    return AppFailure.unknown(error.toString());
  }

  AppFailure _mapDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return AppFailure.timeout();
      case DioExceptionType.cancel:
        return AppFailure.cancelled();
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return AppFailure.network();
      case DioExceptionType.badResponse:
        return _mapStatusCode(error.response?.statusCode, error.response?.data);
      case DioExceptionType.unknown:
        return AppFailure.unknown(error.message ?? 'Unknown Dio error');
    }
  }

  AppFailure _mapStatusCode(int? statusCode, dynamic data) {
    final String message = _extractMessage(data);
    switch (statusCode) {
      case 400:
        return AppFailure.validation(message.isEmpty ? 'Bad request' : message);
      case 401:
        if (_containsAny(message, ['invalid credentials', 'wrong password'])) {
          return AppFailure.invalidCredentials(
            message.isEmpty ? 'Invalid credentials' : message,
          );
        }
        if (_containsAny(message, ['email not verified', 'verify email'])) {
          return AppFailure.emailNotVerified(
            message.isEmpty ? 'Email not verified' : message,
          );
        }
        return AppFailure.unauthorized(message.isEmpty ? 'Unauthorized' : message);
      case 403:
        if (_containsAny(message, ['locked', 'account locked'])) {
          return AppFailure.accountLocked(
            message.isEmpty ? 'Account locked' : message,
          );
        }
        return AppFailure.forbidden(message.isEmpty ? 'Forbidden' : message);
      case 404:
        return AppFailure.notFound(message.isEmpty ? 'Not found' : message);
      case 422:
        return AppFailure.validation(message.isEmpty ? 'Validation failed' : message);
      case 429:
        return AppFailure.tooManyRequests(
          message.isEmpty ? 'Too many requests' : message,
        );
      default:
        if ((statusCode ?? 0) >= 500) {
          return AppFailure.server(
            message.isEmpty ? 'Server error' : message,
            statusCode,
          );
        }
        return AppFailure.unknown(message.isEmpty ? 'Unknown response error' : message);
    }
  }

  String _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];
      if (message is String) {
        return message;
      }
      final error = data['error'];
      if (error is String) {
        return error;
      }
    }
    if (data is String) {
      return data;
    }
    return '';
  }

  bool _containsAny(String value, List<String> needles) {
    final lower = value.toLowerCase();
    for (final needle in needles) {
      if (lower.contains(needle)) {
        return true;
      }
    }
    return false;
  }
}
