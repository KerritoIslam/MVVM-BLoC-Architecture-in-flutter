import 'package:flutter/material.dart';
import '../viewmodels/counter_viewmodel.dart';

class CounterView extends StatelessWidget {
  final CounterViewModel viewModel;

  const CounterView({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('MVVM Counter')),
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Count:', style: TextStyle(fontSize: 20)),
                const SizedBox(height: 16),
                Text(
                  '${viewModel.count}',
                  style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: viewModel.decrement,
                      child: const Text('-'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: viewModel.reset,
                      child: const Text('Reset'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: viewModel.increment,
                      child: const Text('+'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
