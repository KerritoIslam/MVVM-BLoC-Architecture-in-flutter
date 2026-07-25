import 'package:flutter/material.dart';

import 'solution1/main.dart' as s1;
import 'solution2/main.dart' as s2;
import 'solution3/main.dart' as s3;
import 'solution4/main.dart' as s4;
import 'solution5/main.dart' as s5;
import 'solution6/main.dart' as s6;
import 'solution7/main.dart' as s7;
import 'solution8/main.dart' as s8;
import 'solution9/main.dart' as s9;
import 'solution10/main.dart' as s10;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter MVVM & BLoC Solutions',
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const SolutionSelector(),
    );
  }
}

class SolutionSelector extends StatelessWidget {
  const SolutionSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final solutions = <_Solution>[
      _Solution('1 - Analyze and Refactor', const s1.RefactoredScreen()),
      _Solution('2 - MVVM Counter App', const s2.Solution2App()),
      _Solution('3 - MVVM Structure (Provider)', const s3.Solution3App()),
      _Solution('4 - MVVM Login Form', const s4.Solution4App()),
      _Solution('5 - BLoC Counter', const s5.Solution5App()),
      _Solution('6 - BLoC Login Flow', const s6.Solution6App()),
      _Solution('7 - User List with Retry', const s7.Solution7App()),
      _Solution('8 - API-Connected App', const s8.Solution8App()),
      _Solution('9 - MVVM vs BLoC', const s9.ComparisonApp()),
      _Solution('10 - Professional Structure', const s10.Solution10App()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM & BLoC Solutions'),
      ),
      body: ListView.builder(
        itemCount: solutions.length,
        itemBuilder: (context, index) {
          final solution = solutions[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                solution.title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => solution.widget),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _Solution {
  final String title;
  final Widget widget;

  _Solution(this.title, this.widget);
}
