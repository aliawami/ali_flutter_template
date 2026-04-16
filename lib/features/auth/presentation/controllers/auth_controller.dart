import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/failures/failures.dart';
import '../../data/repositories/fake_auth_repository.dart';
import '../../domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FakeAuthRepository();
});

final authFailureMapperProvider = Provider<FailureMapper>((ref) {
  return const DioFailureMapper();
});

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);

class AuthController extends AsyncNotifier<void> {
  @override
  void build() {}

  Future<AppFailure?> login({
    required String email,
    required String password,
  }) async {
    final authRepository = ref.read(authRepositoryProvider);
    final failureMapper = ref.read(authFailureMapperProvider);
    state = const AsyncLoading<void>();
    try {
      await authRepository.login(email: email, password: password);
      state = const AsyncData(null);
      return null;
    } catch (error) {
      final failure = failureMapper.map(error);
      state = const AsyncData(null);
      return failure;
    }
  }
}
