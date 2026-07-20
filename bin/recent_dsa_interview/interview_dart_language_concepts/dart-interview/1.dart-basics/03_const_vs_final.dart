/*
CONST vs FINAL (INTERVIEW)

  // In Dart, we use var and dynamic when we want to store values.
  //
  // var is used when Dart can understand the type from the value.
  // Once the type is set, we cannot change it to another type.
  // So it keeps the code safe and helps avoid type mistakes.
  //
  // dynamic is used when the type can change.
  // We can store any type of value in it, and later change it to another type.
  // It is flexible, but we have to be careful because mistakes can happen at runtime.
  //
  // So the simple difference is —
  // var has a fixed type after assignment, and dynamic can change type anytime.

What it is:
- const: compile-time constant. Value must be known before the program runs.
- final: runtime constant. Assigned exactly once, but value can depend on runtime.

Why it matters:
const enables optimizations (objects can be canonicalized / reused).
final is for values computed at runtime (DateTime.now(), API responses).

Common Q&A:
- const int x = 5;     → known at compile time.
- final time = DateTime.now(); → known only at runtime.
- const list elements must also be const.
- const constructors create compile-time constant objects (e.g. const Point(1, 2)).
- Instance fields: only final or const (not var).
*/

void main() {
  // --- const: compile-time ---
  const pi = 3.14159;
  const greeting = 'Hello';
  const numbers = [1, 2, 3];

  print('const pi = $pi');
  print('const greeting = $greeting');
  print('const numbers = $numbers');

  // pi = 3.14;           // Compile error: const cannot be reassigned
  // const runtime = DateTime.now(); // Compile error: not compile-time constant

  // --- final: runtime, assign once ---
  final now = DateTime.now();
  final userId = fetchUserId();
  print('\nfinal now = $now');
  print('final userId = $userId');

  // now = DateTime.now(); // Compile error: final cannot be reassigned

  // --- const constructor ---
  const origin = Point(0, 0);
  const alsoOrigin = Point(0, 0);
  print('\nconst origin = $origin');
  print('Same instance? ${identical(origin, alsoOrigin)}'); // true — canonicalized

  final dynamicPoint = Point(3, 4); // non-const constructor call
  print('final dynamicPoint = $dynamicPoint');
}

int fetchUserId() => 42;

class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  @override
  String toString() => 'Point($x, $y)';
}
