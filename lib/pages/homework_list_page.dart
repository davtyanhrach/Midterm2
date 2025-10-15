import 'package:flutter/material.dart';
import '../app.dart';
import '../bloc/homework_bloc.dart';
import '../widgets/homework_tile.dart';
import '../router/app_router.dart';
import '../app.dart';

class HomeworkListPage extends StatelessWidget {
  const HomeworkListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = HomeworkProvider.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Homework List')),
      body: StreamBuilder<HomeworkState>(
        stream: bloc.stateStream,
        builder: (context, snap) {
          final items = snap.data?.items ?? const [];
          if (items.isEmpty) {
            return const Center(child: Text('No homework yet. Tap + to add one.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) => HomeworkTile(
              hw: items[i],
              onToggle: () => bloc.eventSink.add(ToggleCompleteEvent(i)),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Declarative navigation via Router state
          // Access the nearest AppRouter through context by finding the
          // RouterDelegate and casting. For simplicity we expose helpers:
          final router = RouterProvider.of(context);
          router.goAdd();
        },
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}