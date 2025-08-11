import 'package:flutter/material.dart';
import 'package:flutter_reverpod/CommonWidget/CommonButton.dart' show CommonButton;
import 'package:flutter_reverpod/Provider/Auth_provider.dart';
import 'package:flutter_reverpod/Provider/Counter_Provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterProvider);
    final counterNotifier = ref.read(counterProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authServiceProvider).signOut(),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            counterState.when(
              data: (value) => Text(
                'Counter: $value',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              loading: () => const CircularProgressIndicator(),
              error: (error, stack) => Text('Error: $error'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CommonButton(
                  onPressed: () => counterNotifier.increment(),
                  child: const Text('+1'),
                ),
                CommonButton(
                  onPressed: () => counterNotifier.decrement(),
                  child: const Text('-1'),
                ),
                CommonButton(
                  onPressed: () => counterNotifier.reset(),
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}