import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/counter_state.dart';

void main(List<String> args) {
  runApp(const Solution5App());
}
class Solution5App extends StatelessWidget {
  const Solution5App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: MaterialApp(
        title: 'Exercise 5 - BLoC Counter',
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home:  CounterPage(),
      ),
    );
  }
}


class CounterPage extends StatelessWidget {
  int test = 0;
   CounterPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    final counterBloc = context.read<CounterBloc>();
    
    return Scaffold(
      appBar: AppBar(
        title: BlocConsumer<CounterBloc, CounterState>(
          listener: (context, state) {
            if(state is CounterLoading){
              print('Counter is loading...');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Counter is loading...')),
              );
            }
          },
          builder: (context, state) {
            return Text('BLoC Counter , ${state.count}');
          }
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Count:', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                if (state is CounterLoading) {
                  return const CircularProgressIndicator();
                }
                return Text(
                  '${state.count}',
                  style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
                );
              },
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => counterBloc.add(Decrement()),
                  child: const Text('-'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => counterBloc.add(ResetCounter()),
                  child: const Text('Reset'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () => counterBloc.add(Increment(step: 2)),
                  child: const Text('+'),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
