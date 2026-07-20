import 'dart:async';

/*
 * INTERVIEW: StreamTransformer — map, where, custom transforms
 *
 * Q: What is a StreamTransformer?
 * A: Sits between source stream and listener — transforms events on the way.
 *
 * Q: Built-in helpers?
 * A: stream.map(), stream.where(), stream.expand(), stream.asyncMap().
 *    These return a new transformed stream (lazy — no work until listened).
 *
 * Q: Custom transformer use case?
 * A: Parsing, batching, debouncing, or bridging two stream types.
 *
 * Q: Does transform create a new stream?
 * A: Yes. Original stream is unchanged; transformer wraps it.
 */

// Custom transformer: doubles every int event
class DoubleTransformer extends StreamTransformerBase<int, int> {
  @override
  Stream<int> bind(Stream<int> stream) {
    return stream.map((n) => n * 2);
  }
}

void main() async {
  final source = Stream.fromIterable([1, 2, 3, 4, 5]);

  // Built-in transformers (most common in interviews)
  final evens = source.where((n) => n.isEven).map((n) => n * 10);

  print('where + map:');
  await for (final v in evens) {
    print('  $v'); // 20, 40
  }

  // Custom StreamTransformer via class
  print('\nDoubleTransformer:');
  await for (final v in Stream.fromIterable([3, 4]).transform(DoubleTransformer())) {
    print('  $v'); // 6, 8
  }

  // asyncMap — each event may involve async work
  print('\nasyncMap:');
  await for (final v in Stream.fromIterable(['a', 'b']).asyncMap(
    (s) => Future.delayed(Duration(milliseconds: 5), () => s.toUpperCase()),
  )) {
    print('  $v');
  }
}
