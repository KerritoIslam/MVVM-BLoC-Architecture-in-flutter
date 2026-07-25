import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/counter_viewmodel.dart';
import 'views/counter_view.dart';

class Solution3App extends StatelessWidget {
  const Solution3App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterViewModel(),
      child: MaterialApp(
        title: 'Exercise 3 - MVVM Structure',
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home: const CounterView(),
      ),
    );
  }
}
