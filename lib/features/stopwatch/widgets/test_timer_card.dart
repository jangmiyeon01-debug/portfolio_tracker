import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/stopwatch_provider.dart';
import '../utils/format_duration.dart';

class TestTimerCard extends ConsumerWidget {
  const TestTimerCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timers = ref.watch(stopwatchNotifierProvider);
    final elapsed = timers['test'] ?? Duration.zero;

    return Column(
      children: [
        Text(
          formatDuration(elapsed),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        ElevatedButton(
          onPressed: () {
            ref.read(stopwatchNotifierProvider.notifier).start('test');
          },
          child: const Text("Start"),
        ),
        ElevatedButton(
          onPressed: () {
            ref.read(stopwatchNotifierProvider.notifier).stop('test');
          },
          child: const Text("Stop"),
        ),
      ],
    );
  }
}
