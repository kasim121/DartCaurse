/*
 * INTERVIEW: Dart Event Loop
 *
 * Q: What is the Dart event loop?
 * A: A loop that processes work from queues: runs sync code, drains microtasks, then events.
 *
 * Q: Single-threaded model?
 * A: Each isolate has ONE thread executing Dart code. Async = scheduling, not OS threads.
 *
 * Q: Event loop cycle (simplified)?
 * A: 1) Execute synchronous code until stack empty
 *    2) Drain ALL microtasks
 *    3) Take ONE event (timer, I/O completion, etc.)
 *    4) Repeat
 *
 * Q: Why care in interviews?
 * A: Explains print order bugs, UI jank, and why microtasks run before Future.delayed callbacks.
 */

import 'dart:async';

void main() {
  print('A: sync — event loop idle, run this first');

  scheduleMicrotask(() => print('C: microtask — runs before next event'));

  Future(() => print('D: event queue — runs after microtasks drain'));

  Timer.run(() => print('E: timer event — also event queue'));

  print('B: sync — still same turn, before microtasks');
}

// Expected order: A → B → C → D → E (D/E order may vary slightly by platform timing)
