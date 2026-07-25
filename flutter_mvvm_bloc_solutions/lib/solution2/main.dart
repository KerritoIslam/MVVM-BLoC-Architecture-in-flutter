import 'package:flutter/material.dart';
import 'viewmodels/counter_viewmodel.dart';
import 'views/counter_view.dart';

class Solution2App extends StatelessWidget {
  const Solution2App({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = CounterViewModel();

    return MaterialApp(
      title: 'Exercise 2 - MVVM Counter',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: CounterView(viewModel: viewModel),
    );
  }
}
