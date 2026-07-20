/*
 * INTERVIEW: Generics — Functions and Classes
 *
 * Q: Why generics?
 * A: Write type-safe, reusable code without duplicating for each type.
 *    List<int>, Map<String, User> — compile-time type checking.
 *
 * Q: Generic functions?
 * A: T is a type parameter: T first<T>(List<T> list) => list.first;
 *
 * Q: Generic classes?
 * A: class Box<T> { T value; } — Box<int>, Box<String> are distinct types.
 *
 * Q: What does T extends Bound mean?
 * A: Constrains T — T must be a subtype of Bound.
 *    Example: T extends num allows int/double but not String.
 *
 * Q: Generic constraints interview example?
 * A: Find max in a list — T extends Comparable<T> ensures .compareTo exists.
 */

// Generic function
T firstOf<T>(List<T> items) => items.first;

// Generic function with constraint
T maxOf<T extends Comparable<T>>(List<T> items) {
  return items.reduce((a, b) => a.compareTo(b) >= 0 ? a : b);
}

// Generic class
class Box<T> {
  T value;
  Box(this.value);

  Box<R> map<R>(R Function(T) transform) => Box(transform(value));
}

// Multiple type parameters with constraint
class Pair<K, V> {
  final K key;
  final V value;
  Pair(this.key, this.value);
}

// T extends num — only numeric types
double average<T extends num>(List<T> values) {
  if (values.isEmpty) return 0;
  num total = 0;
  for (final v in values) {
    total += v;
  }
  return total / values.length;
}

void main() {
  print(firstOf([10, 20, 30]));       // 10 — inferred as int
  print(firstOf(['a', 'b']));          // a — inferred as String

  print(maxOf([3, 7, 2, 9]));          // 9
  print(maxOf(['kiwi', 'apple', 'banana'])); // kiwi

  final intBox = Box(42);
  print(intBox.value);                 // 42
  print(intBox.map((v) => v.toString()).value); // 42 (Box<String>)

  final pair = Pair('id', 1001);
  print('${pair.key}: ${pair.value}'); // id: 1001

  print(average([10, 20, 30]));        // 20.0
  print(average([1.5, 2.5, 3.0]));     // 2.0
  // average(['a', 'b']); // COMPILE ERROR — String doesn't extend num
}
