import 'dart:async';

/*
 * INTERVIEW: async* and yield / yield*
 *
 * Q: What does async* do?
 * A: Marks a function as an async generator — it returns a Stream<T>.
 *
 * Q: What does yield do?
 * A: Emits a single value to the stream, then pauses until the listener
 *    is ready for the next event (respects backpressure).
 *
 * Q: What does yield* do?
 * A: Delegates to another Stream or async* generator — forwards all its events.
 *
 * Q: When prefer async* over StreamController?
 * A: When events follow a natural loop/recursion — less boilerplate, auto cleanup.
 */

Stream<int> countUp(int max) async* {
  for (var i = 1; i <= max; i++) {
    await Future.delayed(Duration(milliseconds: 10)); // simulate async work
    yield i; // emit one value
  }
}

Stream<String> wrapCounter(int max) async* {
  yield 'start';
  yield* countUp(max).map((n) => 'value: $n'); // delegate entire stream
  yield 'end';
}

void main() async {
  print('countUp:');
  await for (final n in countUp(3)) {
    print('  $n');
  }

  print('\nwrapCounter:');
  await for (final s in wrapCounter(2)) {
    print('  $s');
  }
}
