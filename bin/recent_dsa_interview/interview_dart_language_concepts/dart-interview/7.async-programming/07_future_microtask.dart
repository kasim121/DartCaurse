/*
 * INTERVIEW: Future.microtask
 *
 * Q: What is Future.microtask?
 * A: Schedules work on the microtask queue and returns a Future that completes with the result.
 *
 * Q: When to use it?
 * A: Run code ASAP after current sync code, before events. Useful for deferring work to next microtask turn.
 *
 * Q: Future.microtask vs Future(() => ...)?
 * A: microtask — higher priority, runs before event queue.
 *    Future() — event queue, runs later.
 *
 * Q: Flutter use case?
 * A: Schedule a rebuild/state update after current frame sync work without waiting for timer/I/O.
 */

import 'dart:async';

void main() async {
  print('Start sync');

  Future(() => print('Event queue callback'));

  final future = Future.microtask(() {
    print('Microtask running');
    return 42;
  });

  print('Before await microtask Future');

  final value = await future;
  print('Microtask result: $value');

  // Chain on microtask Future
  Future.microtask(() => 'hello')
      .then((s) => s.toUpperCase())
      .then(print);
}
