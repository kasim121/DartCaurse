/*
 * INTERVIEW: Future.wait / Future.any / timeout
 *
 * Q: Future.wait?
 * A: Waits for ALL futures. Returns List of results. Fails fast on first error (unless eagerError: false).
 *
 * Q: Future.any?
 * A: Completes with first SUCCESSFUL result. If all fail, throws AggregateError.
 *
 * Q: timeout?
 * A: future.timeout(duration) — throws TimeoutException if not done in time.
 *
 * Q: Parallel vs sequential?
 * A: Future.wait runs futures concurrently (if already started). await in loop is sequential.
 */

import 'dart:async';

Future<void> main() async {
  // Future.wait — parallel
  final results = await Future.wait([
    _fetch('A', 100),
    _fetch('B', 50),
    _fetch('C', 30),
  ]);
  print('wait results: $results');

  // Future.any — first to succeed wins
  final winner = await Future.any([
    _fetch('slow', 200),
    _fetch('fast', 40),
  ]);
  print('any winner: $winner');

  // timeout
  try {
    await _fetch('slow', 500).timeout(Duration(milliseconds: 100));
  } on TimeoutException catch (e) {
    print('timeout caught: $e');
  }
}

Future<String> _fetch(String name, int ms) {
  return Future.delayed(Duration(milliseconds: ms), () => 'done-$name');
}
