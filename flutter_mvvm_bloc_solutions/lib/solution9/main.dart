import 'package:flutter/material.dart';
import 'mvvm/main_mvvm.dart' as mvvm;
import 'bloc/main_bloc.dart' as bloc;

void main() {
  runApp(const ComparisonApp());
}

class ComparisonApp extends StatelessWidget {
  const ComparisonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercise 9 - MVVM vs BLoC',
      theme: ThemeData(colorSchemeSeed: Colors.purple, useMaterial3: true),
      home: const ComparisonHome(),
    );
  }
}

class ComparisonHome extends StatelessWidget {
  const ComparisonHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MVVM vs BLoC')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.compare_arrows, size: 64, color: Colors.purple),
            const SizedBox(height: 32),
            const Text(
              'Choose an implementation to view:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const mvvm.MvvmLoginApp(),
                  ));
                },
                icon: const Icon(Icons.architecture),
                label: const Text('MVVM + Provider'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: 250,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (_) => const bloc.BlocLoginApp(),
                  ));
                },
                icon: const Icon(Icons.account_tree),
                label: const Text('BLoC Pattern'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
