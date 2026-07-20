/*
 * INTERVIEW: Higher-Order Functions
 *
 * Q: What is a higher-order function?
 * A: A function that takes one or more functions as arguments AND/OR returns a function.
 *
 * Q: Built-in examples in Dart?
 * A: Iterable.map, where, fold, reduce, sort — all accept function arguments.
 *
 * Q: Why are they useful?
 * A: Reusable abstractions — filter, transform, compose behavior without duplication.
 *
 * Q: map vs forEach?
 * A: map returns a new Iterable (lazy). forEach returns void (side effects only).
 */

// Takes a function as argument
List<T> filterItems<T>(List<T> items, bool Function(T) predicate) {
  return items.where(predicate).toList();
}

// Returns a function
int Function(int) multiplier(int factor) {
  return (int value) => value * factor;
}

// Both: takes and returns functions
int Function(int) compose(int Function(int) f, int Function(int) g) {
  return (int x) => f(g(x));
}

void main() {
  final numbers = [1, 2, 3, 4, 5, 6];

  // map — transform each element
  final squares = numbers.map((n) => n * n).toList();
  print('squares: $squares'); // [1, 4, 9, 16, 25, 36]

  // where — filter by predicate
  final evens = numbers.where((n) => n.isEven).toList();
  print('evens: $evens'); // [2, 4, 6]

  // Custom higher-order filter
  final big = filterItems(numbers, (n) => n > 3);
  print('> 3: $big'); // [4, 5, 6]

  // fold — reduce to single value
  final sum = numbers.fold(0, (acc, n) => acc + n);
  print('sum: $sum'); // 21

  // Returns a function — partial application style
  final times3 = multiplier(3);
  print(times3(7)); // 21

  // Compose: add 1 then double
  final add1 = (int x) => x + 1;
  final doubleIt = (int x) => x * 2;
  final add1ThenDouble = compose(doubleIt, add1);
  print(add1ThenDouble(5)); // (5+1)*2 = 12
}
