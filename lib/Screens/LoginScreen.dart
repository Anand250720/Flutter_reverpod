import 'package:flutter/material.dart';
import 'package:flutter_reverpod/CommonWidget/CommonButton.dart' show CommonButton;
import 'package:flutter_reverpod/CommonWidget/CommonTextField.dart' show CommonTextField;
import 'package:flutter_reverpod/Provider/Auth_provider.dart';
import 'package:flutter_reverpod/Screens/SignUpPage.dart' show SignUpScreen;
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final authService = ref.watch(authServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CommonTextField(
              controller: emailController,
              InputDecoration:
              const InputDecoration(border: OutlineInputBorder()),
              labelText: 'Email',
            ),
            const SizedBox(height: 20),
            CommonTextField(
              controller: passwordController,
              InputDecoration:
              const InputDecoration(border: OutlineInputBorder()),
              labelText: 'Password',
            ),
            const SizedBox(height: 20),
            CommonButton(
              onPressed: () async {
                try {
                  await authService.signIn(
                      emailController.text, passwordController.text);
                } catch (e) {
                  // Show error to the user
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to sign in: $e')),
                  );
                }
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 10),
            CommonButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                    builder: (context) => const SignUpScreen()));
              },
              child: const Text('Don\'t have an account? Sign up'),
            ),
          ],
        ),
      ),
    );
  }
}