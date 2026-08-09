/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Dart event loop is how async code is scheduled and executed.

First, sync code runs on call stack.
Then Dart checks microtask queue.
Then it checks event queue for Futures, Timer, IO callbacks.

That is why print order can surprise people.
Sync prints first, then microtasks, then normal Future events.

This concept is important because Flutter UI also depends on this loop.
If I misunderstand order, I cannot explain async bugs.

For interview I give one small example:
print sync, scheduleMicrotask, Future, then sync again.
Output proves microtask comes before Future event.

So I am not only saying "event loop runs async code".
I explain queues and execution order with confidence."
==========================================================
*/

import 'dart:async';

void main() {
  print('1 sync');
  scheduleMicrotask(() => print('2 microtask'));
  Future(() => print('3 event'));
  print('4 sync again');
  // output order: 1, 4, 2, 3
}
