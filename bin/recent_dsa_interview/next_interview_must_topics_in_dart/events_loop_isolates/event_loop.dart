/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Dart has one main event loop.
First it runs sync code on the call stack.
Then it runs microtasks.
Then it runs event queue tasks like Future and Timer.

So order is: sync → microtask → event."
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
