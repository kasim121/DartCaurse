/*
 * INTERVIEW: Optional Positional Parameters [a, b]
 *
 * Q: How do optional positional parameters work?
 * A: Wrapped in square brackets [ ]. Caller may omit them (from the right).
 *    Example: sum(1) or sum(1, 2, 3).
 *
 * Q: Can optional positional params have defaults?
 * A: Yes. int b = 0 — if omitted, b is 0.
 *
 * Q: Order rules?
 * A: Required positional params come FIRST, then optional [ ].
 *    Caller passes positional args left-to-right; trailing optionals can be skipped.
 *
 * Q: Interview tip?
 * A: Prefer named params for many optionals — clearer at call site.
 *    Use [ ] when args are naturally ordered (e.g., coordinates, padding).
 */

void main() {
  print(buildUrl('api.example.com'));              // https://api.example.com
  print(buildUrl('api.example.com', 'v2'));        // https://api.example.com/v2
  print(buildUrl('api.example.com', 'v2', true));  // https://api.example.com/v2?secure=true

  print(sum(5));       // 5  (b defaults to 0)
  print(sum(5, 3));    // 8
  print(sum(5, 3, 2)); // 10

  greet('Alice');           // Hello, Alice!
  greet('Bob', 'Goodbye'); // Goodbye, Bob!
}

String buildUrl(String host, [String version = '', bool secure = false]) {
  final scheme = secure ? 'https' : 'http';
  final path = version.isEmpty ? '' : '/$version';
  return '$scheme://$host$path';
}

int sum(int a, [int b = 0, int c = 0]) => a + b + c;

void greet(String name, [String prefix = 'Hello']) {
  print('$prefix, $name!');
}
