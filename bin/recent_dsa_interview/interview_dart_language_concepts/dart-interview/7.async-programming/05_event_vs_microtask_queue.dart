/*
 * INTERVIEW: Event Queue vs Microtask Queue
 *
 * Q: What are the two async queues?
 * A: Microtask queue (high priority) and Event queue (timers, I/O, user input, Future()).
 *
 * Q: Which runs first?
 * A: After sync code, ALL microtasks drain before ANY event queue item runs.
 *
 * Q: What goes in microtask queue?
 * A: scheduleMicrotask(), Future.microtask(), completion of awaited Futures (internal).
 *
 * Q: What goes in event queue?
 * A: Timer, Future(() {...}), I/O callbacks, Flutter frame callbacks.
 */

import 'dart:async';

void main() {
  print('1 sync');

  // Event queue
  Future(() => print('4 Future() — event queue'));

  // Microtask queue
  Future.microtask(() => print('3 Future.microtask — microtask queue'));

  scheduleMicrotask(() => print('2 scheduleMicrotask — microtask queue'));

  // Timer — event queue
  Timer.run(() => print('5 Timer.run — event queue'));

  print('1b sync — microtasks NOT run until this sync block finishes');
}

// Order: 1 → 1b → 2 → 3 → 4 → 5 (microtasks 2,3 before events 4,5)
