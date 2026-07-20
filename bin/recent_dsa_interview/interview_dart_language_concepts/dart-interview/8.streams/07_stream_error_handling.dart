import 'dart:async';

/*
 * INTERVIEW: Stream Error Handling
 *
 * Q: How do errors propagate in streams?
 * A: Via addError(), thrown inside async*, or failed Future in asyncMap.
 *    Unhandled errors become unhandled async errors (may crash in debug).
 *
 * Q: handleError vs onError in listen?
 * A: handleError on the stream intercepts BEFORE your listener sees the error.
 *    onError in listen() handles errors for that specific subscription.
 *
 * Q: Can await for catch errors?
 * A: Yes — wrap in try/catch. Without it, the error propagates to the caller.
 *
 * Q: Does handleError recover the stream?
 * A: If the handler returns normally, the stream continues with the next event.
 *    Use test: (e) => e is SomeType to filter which errors to handle.
 */

Stream<int> riskyStream() async* {
  yield 1;
  throw FormatException('bad data');
  yield 3; // never reached
}

void main() async {
  // 1) onError in listen — subscription-level handler
  print('listen onError:');
  await riskyStream().listen(
    (v) => print('  data: $v'),
    onError: (e) => print('  caught in listen: $e'),
  );

  // 2) handleError on stream — transforms/filters before listen
  print('\nhandleError (recover and continue):');
  final recovered = Stream.fromIterable([1, 2, 3])
      .map((n) {
        if (n == 2) throw StateError('fail at 2');
        return n;
      })
      .handleError((e) => print('  handled: $e')); // swallow error, continue

  await for (final v in recovered) {
    print('  $v'); // 1, 3 (2 skipped due to error)
  }

  // 3) try/catch with await for
  print('\nawait for try/catch:');
  try {
    await for (final v in riskyStream()) {
      print('  $v');
    }
  } catch (e) {
    print('  caught in try/catch: $e');
  }
}
