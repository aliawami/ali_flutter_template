import 'package:ali_flutter_template/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  test('auth controller completes login successfully', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final failure = await container.read(authControllerProvider.notifier).login(
      email: 'user@example.com',
      password: 'password123',
    );

    expect(failure, isNull);
    expect(container.read(authControllerProvider).isLoading, isFalse);
  });

  test('auth controller returns typed failure for invalid credentials', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final failure = await container.read(authControllerProvider.notifier).login(
      email: 'invalid@example.com',
      password: 'password123',
    );

    expect(failure?.type.name, 'invalidCredentials');
    expect(failure?.userMessage, 'Email or password is incorrect.');
  });

  test('auth controller returns typed failure for locked account', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final failure = await container.read(authControllerProvider.notifier).login(
      email: 'locked@example.com',
      password: 'password123',
    );

    expect(failure?.type.name, 'accountLocked');
    expect(failure?.userMessage, 'Your account is locked. Contact support.');
  });
}
