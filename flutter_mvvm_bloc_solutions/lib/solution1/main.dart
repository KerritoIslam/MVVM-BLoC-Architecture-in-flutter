import 'package:flutter/material.dart';

// --- Business Logic (no Flutter imports) ---
class Calculator {
  int _value = 0;

  int get value => _value;

  void increment() => _value++;
  void decrement() => _value--;
  void reset() => _value = 0;
}

// --- Data Source ---
class DataSource {
  String fetchData() => 'Sample data from data source';
  void saveData(String data) {}
}

// --- Main ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exercise 1 - Analyze and Refactor',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const RefactoredScreen(),
    );
  }
}

class RefactoredScreen extends StatefulWidget {
  const RefactoredScreen({super.key});

  @override
  State<RefactoredScreen> createState() => _RefactoredScreenState();
}

class _RefactoredScreenState extends State<RefactoredScreen> {
  final calculator = Calculator();
  final dataSource = DataSource();
  String displayText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analyze and Refactor')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Value: ${calculator.value}',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              displayText.isEmpty ? 'No data loaded' : displayText,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => calculator.decrement()),
                  child: const Text('-'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => setState(() => calculator.reset()),
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => setState(() => calculator.increment()),
                  child: const Text('+'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() => displayText = dataSource.fetchData());
              },
              child: const Text('Load Data'),
            ),
          ],
        ),
      ),
    );
  }
}
