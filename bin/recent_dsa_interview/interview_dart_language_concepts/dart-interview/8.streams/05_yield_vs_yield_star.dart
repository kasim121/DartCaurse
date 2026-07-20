import 'dart:async';

/*
 * INTERVIEW: yield vs yield* — key difference
 *
 * Q: What does yield emit?
 * A: ONE value. The generator pauses after each yield until the listener
 *    requests the next event.
 *
 * Q: What does yield* do differently?
 * A: Forwards ALL events from another Stream/async* function as if they
 *    came from the current generator. No wrapping — flat delegation.
 *
 * Q: Practical difference?
 * A: yield wraps a stream as a single event (Stream inside Stream).
 *    yield* flattens — child stream events become parent stream events.
 *
 * Q: Interview one-liner?
 * A: "yield = emit one item; yield* = pipe another stream through."
 */

Stream<int> inner() async* {
  yield 1;
  yield 2;
}

// WRONG mental model: yield inner() would emit Stream<int> as one event
Stream<dynamic> withYield() async* {
  yield inner(); // emits the Stream object itself — NOT 1, 2
}

// CORRECT: yield* forwards every event from inner()
Stream<int> withYieldStar() async* {
  yield* inner(); // emits 1, then 2
}

void main() async {
  print('yield (wraps stream as single event):');
  await for (final v in withYield()) {
    print('  type=${v.runtimeType}, value=$v');
  }

  print('\nyield* (flattens child stream):');
  await for (final v in withYieldStar()) {
    print('  $v');
  }
}
