import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//this Provider allows us to read constant data/value
final hello = Provider<String>((ref) {
  return 'Hello, Riverpod!';
});

final age = Provider<int>((ref) {
  return 24;
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final greeting = ref.watch(hello);
    final old = ref.watch(age);
    return Scaffold(
      appBar: AppBar(title: const Text('Riverpod State Management')),
      body: Column(
        children: [
          Center(child: Text(greeting)),
          Center(child: Text(old.toString())),
        ],
      ),
    );
  }
}
