/*
 * INTERVIEW: Concurrency vs Parallelism
 *
 * Q: Concurrency?
 * A: Multiple tasks making progress by interleaving on ONE thread (async/await, event loop).
 *
 * Q: Parallelism?
 * A: Multiple tasks running LITERALLY at the same time on multiple CPU cores.
 *
 * Q: Does Dart async give parallelism?
 * A: No — single isolate = one thread for Dart code. Async is cooperative concurrency.
 *
 * Q: True parallelism in Dart?
 * A: Isolates — separate memory heaps, message-passing (compute(), Isolate.spawn()).
 *    Flutter: use compute() for heavy CPU work off the UI isolate.
 */

import 'dart:async';
import 'dart:isolate';

Future<void> main() async {
  print('=== Concurrency (async interleaving) ===');
  await _demoConcurrency();

  print('\n=== Parallelism (Isolates) ===');
  await _demoParallelism();
}

Future<void> _demoConcurrency() async {
  // Both start; event loop interleaves — NOT parallel CPU execution
  final f1 = _asyncTask('Task-A', 100);
  final f2 = _asyncTask('Task-B', 50);

  final results = await Future.wait([f1, f2]);
  print('Concurrent results: $results');
}

Future<String> _asyncTask(String name, int ms) async {
  print('$name started');
  await Future.delayed(Duration(milliseconds: ms));
  print('$name finished');
  return name;
}

Future<void> _demoParallelism() async {
  // Runs heavy work on a separate isolate — true parallel execution possible
  final receivePort = ReceivePort();

  await Isolate.spawn(_heavyCompute, receivePort.sendPort);

  final result = await receivePort.first as int;
  receivePort.close();
  print('Parallel compute result: $result');
}

void _heavyCompute(SendPort sendPort) {
  // Runs on a DIFFERENT isolate (own memory, own thread)
  var sum = 0;
  for (var i = 0; i < 1000000; i++) {
    sum += i;
  }
  sendPort.send(sum);
}
