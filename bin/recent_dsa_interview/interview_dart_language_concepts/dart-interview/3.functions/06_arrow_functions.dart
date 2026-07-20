/*
 * INTERVIEW: Arrow Functions (=>)
 *
 * Q: What is the => syntax?
 * A: Shorthand for functions whose body is a SINGLE expression.
 *    int double(int x) => x * 2;  equivalent to { return x * 2; }
 *
 * Q: When can you use =>?
 * A: Only when the body is one expression (no statements, no block with multiple lines).
 *    For multiple statements, use { } with return.
 *
 * Q: => vs anonymous (x) => x * 2?
 * A: Same syntax. Top-level/methods use => for concise bodies;
 *    lambdas always use => or { }.
 *
 * Q: Return type inference?
 * A: Arrow functions still need explicit return type on top-level/methods for clarity.
 */

int doubleValue(int x) => x * 2;

bool isEven(int x) => x % 2 == 0;

String greet(String name) => 'Hello, $name';

// Expression can be a collection literal, ternary, or cascade result
List<int> evensUpTo(int n) => [for (var i = 0; i <= n; i++) if (i.isEven) i];

void main() {
  print(doubleValue(5));    // 10
  print(isEven(4));         // true
  print(greet('Dart'));     // Hello, Dart
  print(evensUpTo(6));      // [0, 2, 4, 6]

  // Arrow in higher-order context
  final triple = (int x) => x * 3;
  print(triple(7)); // 21

  // Multi-line body needs braces — NOT arrow
  int factorial(int n) {
    if (n <= 1) return 1;
    return n * factorial(n - 1);
  }
  print(factorial(5)); // 120
}
