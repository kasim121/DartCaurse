/*
 * INTERVIEW: Classic execution order (sync, microtask, Future, Timer)
 *
 * Q: Predict output order?
 * A: Sync first → all microtasks → then event queue items (Future, Timer) one at a time per loop turn.
 *
 * Q: Common interview trap?
 * A: People expect Future() before microtask — wrong. Microtasks always win after sync.
 *
 * Q: Nested microtasks?
 * A: New microtasks scheduled during drain run in SAME drain pass (before events).
 *
 * Q: Why two microtask APIs?
 * A: Future.microtask returns a Future (chainable). scheduleMicrotask is void callback.
 */

import 'dart:async';

void main() {
  print('A sync');

  Future(() => print('E Future event'));

  Future.microtask(() {
    print('C microtask');
    scheduleMicrotask(() => print('D nested microtask'));
  });

  scheduleMicrotask(() => print('B microtask'));

  Timer.run(() => print('F Timer event'));

  print('A2 sync');
}

/*
 * Expected:
 * A sync
 * A2 sync
 * B microtask
 * C microtask
 * D nested microtask
 * E Future event
 * F Timer event
 */
