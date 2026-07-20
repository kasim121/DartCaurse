/*
 * INTERVIEW: Records & Pattern Matching
 *
 * Q: What is a record in Dart?
 * A: An anonymous, immutable, fixed-structure aggregate of values.
 *    Syntax: (1, 'a') positional, (name: 'Ali', age: 30) named, or mixed.
 *
 * Q: How do you access record fields?
 * A: Positional: $1, $2, ... Named: .fieldName. Destructuring via patterns.
 *
 * Q: What is pattern matching in Dart 3?
 * A: Destructuring values with var (a, b), switch cases, if-case, for-in.
 *    Works on records, lists, objects, enums, and more.
 *
 * Q: Switch patterns vs traditional switch?
 * A: Dart 3 switch is expression-based, supports guards (when),
 *    destructuring, and must be exhaustive for sealed types.
 */

void main() {
  // --- Positional record ---
  final point = (10, 20);
  print('Point: x=${point.$1}, y=${point.$2}');

  // --- Named record ---
  final user = (name: 'Alice', age: 28);
  print('User: ${user.name}, age ${user.age}');

  // --- Mixed positional + named ---
  final mixed = ('ok', code: 200);
  print('Status: ${mixed.$1}, code: ${mixed.code}');

  // --- Destructuring with var pattern ---
  var (x, y) = point;
  print('Destructured: x=$x, y=$y');

  var (name: n, age: a) = user;
  print('Named destructure: $n, $a');

  // --- Switch on records (expression switch) ---
  String describe((int, int) p) => switch (p) {
        (0, 0) => 'origin',
        (var x, 0) => 'on x-axis at $x',
        (0, var y) => 'on y-axis at $y',
        (var x, var y) when x == y => 'diagonal at $x',
        _ => 'general point',
      };

  print(describe((0, 0)));
  print(describe((5, 0)));
  print(describe((3, 3)));
  print(describe((1, 2)));

  // --- if-case pattern matching ---
  final result = {'status': (true, 'Saved')};
  if (result case {'status': (true, var msg)}) {
    print('Success message: $msg');
  }

  // --- List patterns ---
  final coords = [1, 2, 3];
  if (coords case [var first, var second, ...]) {
    print('List pattern: first=$first, second=$second');
  }

  // --- Returning multiple values from a function ---
  final (min, max) = minMax([4, 1, 9, 2]);
  print('minMax: min=$min, max=$max');
}

(int, int) minMax(List<int> values) {
  var min = values.first;
  var max = values.first;
  for (final v in values) {
    if (v < min) min = v;
    if (v > max) max = v;
  }
  return (min, max);
}
