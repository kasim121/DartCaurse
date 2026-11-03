/*
==========================================================
SPEAKING ANSWER (standard definition + interview depth)
==========================================================

1) STANDARD DEFINITION (say this first)
----------------------------------------------------------
"Concurrency means the ability to deal with multiple tasks at once
by switching between them over time. Tasks may not run at the exact
same moment on CPU, but progress is managed together."

2) INTERVIEW SPEAKING (explain so they clearly understand)
----------------------------------------------------------
"Let me explain in simple words.

In Flutter, concurrency is what we use with Future, async and await.
Example: user taps Login, API takes 3 seconds.
With Future, UI can still show loader while waiting.
So many things move forward — UI and network wait — without freezing.

But this is still mainly on one main isolate.
Dart event loop switches between sync work, microtasks, and events.
So it feels like many things are happening, but it is not true
multi-core parallel Dart execution.

So concurrency answer is:
Future / async-await / event loop = concurrency.
It solves UI freeze for waiting tasks like API calls.
It is NOT the same as parallelism."

==========================================================
*/

void main() async {
  print('=== Concurrency example (Future) ===');
  print('1) Login tapped');
  print('2) Show loader (UI work can continue)');

  final login = Future.delayed(
    const Duration(seconds: 2),
    () => 'Login Success',
  );

  print('3) While Future pending, other work can be scheduled');
  print('   (in Flutter: loader can spin)');

  final result = await login;
  print('4) Future completed → $result');
  print('5) Hide loader / go Home');

  print('\nNote: This is concurrency, not parallelism.');
}
