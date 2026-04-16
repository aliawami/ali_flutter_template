import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/network/failures/failures.dart';
import '../controllers/auth_controller.dart';

class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isObscured = useState(true);
    useListenable(emailController);
    useListenable(passwordController);
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    final canLogin =
        emailController.text.trim().isNotEmpty &&
        passwordController.text.trim().isNotEmpty &&
        !isLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 12,
          children: [
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'you@example.com',
              ),
            ),
            TextField(
              controller: passwordController,
              obscureText: isObscured.value,
              decoration: InputDecoration(
                labelText: 'Password',
                suffixIcon: IconButton(
                  onPressed: () => isObscured.value = !isObscured.value,
                  icon: Icon(
                    isObscured.value ? Icons.visibility : Icons.visibility_off,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canLogin
                    ? () async {
                        final AppFailure? failure = await ref
                            .read(authControllerProvider.notifier)
                            .login(
                              email: emailController.text.trim(),
                              password: passwordController.text.trim(),
                            );
                        if (!context.mounted) {
                          return;
                        }
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              failure == null
                                  ? 'Login success (fake)'
                                  : failure.userMessage,
                            ),
                          ),
                        );
                      }
                    : null,
                child: isLoading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
