/*
 * INTERVIEW: Synchronous vs Asynchronous
 *
 * Q: What is synchronous execution?
 * A: Code runs line by line. Each operation blocks until it finishes before the next line runs.
 *
 * Q: What is asynchronous execution?
 * A: Long operations start and return immediately (Future). Result arrives later via callback/await.
 *
 * Q: Why async in Dart/Flutter?
 * A: Keep the UI responsive (Flutter) and avoid blocking the single main isolate thread on I/O.
 *
 * Q: Is async the same as parallel?
 * A: No. Async is concurrent (interleaved). True parallelism needs Isolates.
 */

import 'dart:async';

void main() async {
  print('1. Sync start');

  // Synchronous — blocks until done
  final syncResult = _syncCompute(3);
  print('2. Sync result: $syncResult');

  // Asynchronous — returns Future immediately; work completes later
  print('3. Before async call');
  final asyncFuture = _asyncCompute(3);
  print('4. After async call (not waiting yet)');

  final asyncResult = await asyncFuture;
  print('5. Async result: $asyncResult');

  print('6. Sync end');
}

int _syncCompute(int n) {
  // Simulates CPU work — blocks caller
  return n * n;
}

Future<int> _asyncCompute(int n) {
  // Simulates delayed I/O — caller is not blocked
  return Future.delayed(Duration(milliseconds: 100), () => n * n);
}
