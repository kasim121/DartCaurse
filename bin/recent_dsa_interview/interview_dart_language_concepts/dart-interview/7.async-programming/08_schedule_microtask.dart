/*
 * INTERVIEW: scheduleMicrotask
 *
 * Q: What is scheduleMicrotask?
 * A: Low-level API to enqueue a void callback on the microtask queue immediately.
 *
 * Q: scheduleMicrotask vs Future.microtask?
 * A: scheduleMicrotask — void, no Future returned, slightly lower overhead.
 *    Future.microtask — returns Future, supports chaining/await.
 *
 * Q: Can you nest scheduleMicrotask?
 * A: Yes. Nested microtasks run before any event queue item is processed.
 *
 * Q: Overuse risk?
 * A: Starving the event queue if you keep scheduling microtasks infinitely.
 */

import 'dart:async';

void main() {
  print('1');

  scheduleMicrotask(() {
    print('3 — first microtask');
  });

  scheduleMicrotask(() {
    print('4 — second microtask (FIFO order)');
  });

  Future(() => print('6 — event queue, after all microtasks'));

  scheduleMicrotask(() {
    print('5 — nested during same drain');
    scheduleMicrotask(() => print('5b — nested microtask'));
  });

  print('2');
}
