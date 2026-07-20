/*
 * INTERVIEW: Spread (...) vs Cascade (..)
 *
 * Q: What does the spread operator ... do?
 * A: Expands an iterable or map into another collection literal.
 *    Example: [...listA, ...listB] merges lists.
 *
 * Q: What is null-aware spread ...??
 * A: If the expression is null, spread nothing (skip). Useful for
 *    optional lists: [...required, ...?optional].
 *
 * Q: What does the cascade operator .. do?
 * A: Operates on the SAME object reference, returns the original object.
 *    Chains multiple method calls without repeating the variable name.
 *
 * Q: Spread vs Cascade — key difference?
 * A: Spread merges/expands COLLECTION contents into a new collection.
 *    Cascade calls multiple METHODS on one object, returns that object.
 *    They solve completely different problems.
 */

void main() {
  // --- SPREAD: merge collections ---
  final a = [1, 2];
  final b = [3, 4];
  final merged = [...a, ...b, 5];
  print('Spread merge: $merged'); // [1, 2, 3, 4, 5]

  // --- Null-aware spread: skip if null ---
  List<int>? optional;
  final withoutOptional = [0, ...?optional, 99];
  print('Without optional: $withoutOptional'); // [0, 99]

  optional = [7, 8];
  final withData = [0, ...optional, 99]; // optional is non-null here
  print('With optional: $withData'); // [0, 7, 8, 99]

  // --- Spread in Map literals ---
  final base = {'x': 1};
  final extra = {'y': 2};
  final combined = {...base, ...extra, 'z': 3};
  print('Map spread: $combined');

  // --- CASCADE: chain calls on same object ---
  final buffer = StringBuffer()
    ..write('Hello')
    ..write(' ')
    ..write('Dart');
  print('Cascade buffer: ${buffer.toString()}'); // Hello Dart

  // Without cascade (verbose):
  final sb = StringBuffer();
  sb.write('Hello');
  sb.write(' Dart');
  print('Without cascade: ${sb.toString()}');

  // --- Cascade on List (mutates in place, returns original list) ---
  final list = <int>[]
    ..add(1)
    ..addAll([2, 3])
    ..sort();
  print('Cascade list: $list'); // [1, 2, 3]

  // Interview trap: spread creates NEW collection; cascade mutates EXISTING object
  final original = [1, 2];
  final copy = [...original, 3]; // new list
  original..add(99); // mutates original via cascade
  print('Original after cascade: $original'); // [1, 2, 99]
  print('Spread copy unchanged: $copy'); // [1, 2, 3]
}
