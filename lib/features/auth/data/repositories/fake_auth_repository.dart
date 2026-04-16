import '../../../../core/network/failures/failures.dart';
import '../../domain/repositories/auth_repository.dart';

class FakeAuthRepository implements AuthRepository {
  @override
  Future<void> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    switch (email.trim().toLowerCase()) {
      case 'invalid@example.com':
        throw AppFailure.invalidCredentials();
      case 'unverified@example.com':
        throw AppFailure.emailNotVerified();
      case 'locked@example.com':
        throw AppFailure.accountLocked();
      case 'forbidden@example.com':
        throw AppFailure.forbidden();
      case 'ratelimit@example.com':
        throw AppFailure.tooManyRequests();
      case 'timeout@example.com':
        throw AppFailure.timeout();
      case 'network@example.com':
        throw AppFailure.network();
      case 'server@example.com':
        throw AppFailure.server('Internal server error', 500);
      case 'unknown@example.com':
        throw AppFailure.unknown();
    }
  }
}
