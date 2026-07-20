/*
 * INTERVIEW: Anonymous Functions (Lambdas / Closures)
 *
 * Q: What is an anonymous function?
 * A: A function without a name, assigned to a variable or passed inline.
 *    (int x) => x * x  or  (x) { return x * x; }
 *
 * Q: What is a closure?
 * A: A function that captures variables from its enclosing scope.
 *    The captured variable lives as long as the closure is reachable.
 *
 * Q: Lambdas in Dart vs Java/C#?
 * A: Same idea. Dart uses (params) => expr or (params) { statements }.
 *
 * Q: Interview use cases?
 * A: list.map((e) => ...), timers, event handlers, sorting comparators.
 */

void main() {
  // Assign lambda to variable
  final square = (int x) => x * x;
  print(square(6)); // 36

  // Block body lambda
  final sum = (List<int> nums) {
    var total = 0;
    for (final n in nums) {
      total += n;
    }
    return total;
  };
  print(sum([1, 2, 3, 4])); // 10

  // Closure — captures outer variable
  var multiplier = 3;
  int scale(int x) => x * multiplier; // closure over multiplier

  print(scale(5)); // 15
  multiplier = 10;
  print(scale(5)); // 50 — closure sees updated value (live binding)

  // Factory closure — each call gets fresh counter
  final counter = makeCounter();
  print(counter()); // 1
  print(counter()); // 2
  print(counter()); // 3

  // Inline with collections
  final words = ['dart', 'flutter', 'null safety'];
  print(words.map((w) => w.toUpperCase()).toList());
}

int Function() makeCounter() {
  var count = 0;
  return () => ++count; // closure captures count
}
