/*
 * INTERVIEW: Value Equality — == and hashCode
 *
 * Q: Default equality in Dart?
 * A: == compares identity (same object in memory) unless overridden.
 *    Two instances with identical fields are NOT equal by default.
 *
 * Q: What must you override together?
 * A: operator == AND hashCode. Rule: if a == b, then a.hashCode == b.hashCode.
 *    Required for Set, Map keys, and collections that deduplicate.
 *
 * Q: What is the Equatable package?
 * A: A pub package that auto-generates == and hashCode from a props list.
 *    We implement the same idea manually here — no external dependency needed.
 *
 * Q: Equatable usage (concept)?
 * A: class User extends Equatable { final String id; ... @override List<Object?> get props => [id]; }
 */

class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Point && other.x == x && other.y == y;
  }

  @override
  int get hashCode => Object.hash(x, y);

  @override
  String toString() => 'Point($x, $y)';
}

void main() {
  final a = Point(1, 2);
  final b = Point(1, 2);
  final c = a;

  // Identity vs value equality
  print('identical: ${identical(a, b)}'); // false — different objects
  print('value equal: ${a == b}');         // true — same field values
  print('hashCodes match: ${a.hashCode == b.hashCode}'); // true — required contract

  // Works in Set — deduplication by value
  final points = {a, b, c};
  print('set length: ${points.length}'); // 1 — a and b collapse to one entry

  // Equatable package (comment-only — add equatable to pubspec to use):
  // class User extends Equatable {
  //   final String id;
  //   const User(this.id);
  //   @override
  //   List<Object?> get props => [id];
  // }
}
