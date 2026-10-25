import 'dart:isolate';

/*
==========================================================
SPEAKING ANSWER (standard definition + interview depth)
==========================================================

1) STANDARD DEFINITION (say this first)
----------------------------------------------------------
"Parallelism means executing multiple tasks at the same time,
usually on different CPU cores or separate workers."

2) INTERVIEW SPEAKING (explain so they clearly understand)
----------------------------------------------------------
"Let me explain in simple words.

Parallelism is different from Future async.
Future is concurrency — good for waiting tasks like API.
But if I do heavy CPU work on main isolate, like parsing very big JSON
or heavy calculation, UI can still freeze.

For that, Dart gives Isolates.
An Isolate is a separate worker with its own memory and event loop.
It does not share memory with main isolate.
We send message using SendPort and ReceivePort.
In Flutter, compute() is a simple way for one-shot background work.

So parallelism answer is:
Isolates = true parallel style work in Dart.
Use it for heavy CPU tasks, not for normal API waiting.
API waiting = Future (concurrency).
Heavy CPU = Isolate (parallelism)."

==========================================================
*/

// Heavy CPU-style work (demo)
int heavyWork(int n) {
  var sum = 0;
  for (var i = 0; i < n; i++) {
    sum += i;
  }
  return sum;
}

void main() async {
  print('=== Parallelism example (Isolate) ===');
  print('1) UI / main isolate is free');
  print('2) Start heavy work in another isolate');

  // runs in a separate isolate (parallel style)
  final result = await Isolate.run(() => heavyWork(5000000));

  print('3) Result from other isolate → $result');
  print('4) Main isolate stayed available for UI work');

  print('\nNote: This is parallelism (Isolate), not just Future async.');
}
