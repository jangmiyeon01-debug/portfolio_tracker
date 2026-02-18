import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stopwatch_provider.g.dart';


@riverpod
class StopwatchNotifier extends _$StopwatchNotifier {
  final Map<String, Timer> _timers = {};
  final Map<String, Duration> _elapsed = {};

  @override
  Map<String, Duration> build() {
    return {};
  }

  void start(String projectId) {
    // 1초마다 시간 증가
    _timers[projectId] = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        _elapsed[projectId] =
            (_elapsed[projectId] ?? Duration.zero) +
            const Duration(seconds: 1);

        state = Map.from(_elapsed); // UI 갱신
      },
    );
  }

  void stop(String projectId) {
    _timers[projectId]?.cancel();
    _timers.remove(projectId);
  }
}

