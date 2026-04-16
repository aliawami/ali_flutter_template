enum AppFailureType {
  network,
  timeout,
  unauthorized,
  forbidden,
  notFound,
  validation,
  tooManyRequests,
  server,
  cancelled,
  invalidCredentials,
  accountLocked,
  emailNotVerified,
  unknown,
}

class AppFailure implements Exception {
  const AppFailure({
    required this.type,
    required this.message,
    this.statusCode,
  });

  final AppFailureType type;
  final String message;
  final int? statusCode;

  String get userMessage {
    switch (type) {
      case AppFailureType.network:
        return 'No internet connection. Please try again.';
      case AppFailureType.timeout:
        return 'Request timed out. Please try again.';
      case AppFailureType.unauthorized:
        return 'Your session has expired. Please sign in again.';
      case AppFailureType.forbidden:
        return 'You do not have permission to perform this action.';
      case AppFailureType.notFound:
        return 'Requested resource was not found.';
      case AppFailureType.validation:
        return message.isEmpty ? 'Please check your input.' : message;
      case AppFailureType.tooManyRequests:
        return 'Too many attempts. Please try again later.';
      case AppFailureType.server:
        return 'Server error. Please try again later.';
      case AppFailureType.cancelled:
        return 'Request was cancelled.';
      case AppFailureType.invalidCredentials:
        return 'Email or password is incorrect.';
      case AppFailureType.accountLocked:
        return 'Your account is locked. Contact support.';
      case AppFailureType.emailNotVerified:
        return 'Please verify your email before signing in.';
      case AppFailureType.unknown:
        return 'Something went wrong. Please try again.';
    }
  }

  @override
  String toString() => 'AppFailure(type: $type, message: $message)';

  factory AppFailure.network([String message = 'Network error']) =>
      AppFailure(type: AppFailureType.network, message: message);

  factory AppFailure.timeout([String message = 'Timeout']) =>
      AppFailure(type: AppFailureType.timeout, message: message);

  factory AppFailure.unauthorized([String message = 'Unauthorized']) =>
      AppFailure(type: AppFailureType.unauthorized, message: message, statusCode: 401);

  factory AppFailure.forbidden([String message = 'Forbidden']) =>
      AppFailure(type: AppFailureType.forbidden, message: message, statusCode: 403);

  factory AppFailure.notFound([String message = 'Not found']) =>
      AppFailure(type: AppFailureType.notFound, message: message, statusCode: 404);

  factory AppFailure.validation([String message = 'Validation failed']) =>
      AppFailure(type: AppFailureType.validation, message: message, statusCode: 422);

  factory AppFailure.tooManyRequests([String message = 'Too many requests']) =>
      AppFailure(
        type: AppFailureType.tooManyRequests,
        message: message,
        statusCode: 429,
      );

  factory AppFailure.server([String message = 'Server error', int? statusCode]) =>
      AppFailure(
        type: AppFailureType.server,
        message: message,
        statusCode: statusCode,
      );

  factory AppFailure.cancelled([String message = 'Cancelled']) =>
      AppFailure(type: AppFailureType.cancelled, message: message);

  factory AppFailure.invalidCredentials([
    String message = 'Invalid credentials',
  ]) =>
      AppFailure(type: AppFailureType.invalidCredentials, message: message);

  factory AppFailure.accountLocked([String message = 'Account locked']) =>
      AppFailure(type: AppFailureType.accountLocked, message: message);

  factory AppFailure.emailNotVerified([
    String message = 'Email not verified',
  ]) =>
      AppFailure(type: AppFailureType.emailNotVerified, message: message);

  factory AppFailure.unknown([String message = 'Unknown error']) =>
      AppFailure(type: AppFailureType.unknown, message: message);
}
