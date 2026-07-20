/*
 * INTERVIEW: Null Coalescing Operator (??)
 *
 * Q: What does ?? do?
 * A: Returns the left operand if it is NOT null; otherwise returns the right operand.
 *    Example: name ?? 'Guest' → use name if present, else 'Guest'.
 *
 * Q: ?? vs ||
 * A: ?? only triggers on null. || triggers on ANY falsy value (in JS).
 *    Dart has no truthy/falsy — only ?? checks specifically for null.
 *
 * Q: Can ?? be chained?
 * A: Yes. a ?? b ?? c — evaluates left-to-right, returns first non-null value.
 *
 * Q: ?? with nullable types in expressions?
 * A: Result type is the common non-null supertype. Often eliminates need for !.
 */

void main() {
  // Basic: fallback when null
  final display = fetchUsername() ?? 'Guest';
  print(display); // Guest

  // Left side wins when non-null
  print(fetchUsername(found: true) ?? 'Guest'); // Alice

  // Chain multiple fallbacks
  final label = fetchFirst() ?? fetchSecond() ?? fetchThird() ?? 'Anonymous';
  print(label); // Dev

  // ?? in expressions — avoids null crash
  print((fetchCount() ?? 0) + 10); // 10

  // ?? with method return
  print(getConfig('theme') ?? 'light'); // dark
  print(getConfig('missing') ?? 'light'); // light

  // ?? pairs well with ?. for defensive coding
  print(fetchSettings()?['lang'] ?? 'en'); // en
}

String? fetchUsername({bool found = false}) => found ? 'Alice' : null;
String? fetchFirst() => null;
String? fetchSecond() => null;
String? fetchThird() => 'Dev';
int? fetchCount() => null;
Map<String, String>? fetchSettings() => null;

String? getConfig(String key) {
  const configs = {'theme': 'dark'};
  return configs[key];
}
