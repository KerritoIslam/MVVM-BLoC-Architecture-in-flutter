import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/api_client.dart';
import 'data/item_repository.dart';
import 'bloc/items_bloc.dart';
import 'bloc/items_event.dart';
import 'bloc/items_state.dart';

class Solution8App extends StatelessWidget {
  const Solution8App({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final repository = ItemRepository(apiClient);

    return BlocProvider(
      create: (_) => ItemsBloc(repository)..add(FetchItems()),
      child: MaterialApp(
        title: 'Exercise 8 - API-Connected App',
        theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
        home: const ItemsPage(),
      ),
    );
  }
}

class ItemsPage extends StatelessWidget {
  const ItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API Items')),
      body: BlocBuilder<ItemsBloc, ItemsState>(
        builder: (context, state) {
          if (state is ItemsLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ItemsError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.cloud_off, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => context.read<ItemsBloc>().add(RetryFetchItems()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is ItemsLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final item = state.items[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(item['name'] ?? 'Unknown'),
                    subtitle: Text(item['email'] ?? ''),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
