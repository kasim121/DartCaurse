import 'dart:async';

/*
 * INTERVIEW: Stream Basics — Stream, listen, Stream.fromIterable
 *
 * Q: What is a Stream?
 * A: A sequence of asynchronous events over time. Each event is either data,
 *    an error, or a done signal. Think "Future that delivers many values."
 *
 * Q: How do you consume a Stream?
 * A: Call listen(onData, onError, onDone) or use await for in an async function.
 *
 * Q: What is Stream.fromIterable?
 * A: A factory that emits each element of an Iterable, one microtask apart.
 *    Useful for demos and tests — not for real I/O.
 *
 * Q: Stream vs Future?
 * A: Future = single value (or error). Stream = zero or many values over time.
 */

void main() async {
  // Stream.fromIterable — emits 1, 2, 3 then closes
  final numbers = Stream.fromIterable([1, 2, 3]);

  // listen() returns a StreamSubscription — cancel it when done
  final sub = numbers.listen(
    (value) => print('listen → $value'),
    onError: (e) => print('error → $e'),
    onDone: () => print('listen → done'),
  );

  await sub.asFuture<void>(); // wait until stream completes

  // await for — sugar for async iteration over a stream
  print('\nawait for:');
  await for (final n in Stream.fromIterable(['a', 'b', 'c'])) {
    print('  $n');
  }
}
