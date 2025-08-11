import 'package:flutter/material.dart';
import 'package:flutter_reverpod/CommonWidget/CommonButton.dart' show CommonButton;
import 'package:flutter_reverpod/CommonWidget/CommonTextField.dart' show CommonTextField;
import 'package:flutter_reverpod/Provider/Auth_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignUpScreen extends ConsumerWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final authService = ref.watch(authServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sign Up')),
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
                obscureText: true,
                InputDecoration:
                const InputDecoration(border: OutlineInputBorder()),
                labelText: 'Password'),
            const SizedBox(height: 20),
            CommonButton(
              onPressed: () async {
                try {
                  await authService.signUp(
                      emailController.text, passwordController.text);
                  Navigator.of(context).pop();
                } catch (e) {
                  // Show error to the user
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to sign up: $e')),
                  );
                }
              },
              child: const Text('Sign Up'),
            ),
          ],
        ),
      ),
    );
  }
}