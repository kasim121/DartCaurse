/*
 * INTERVIEW: Null Assertion Operator (!)
 *
 * Q: What does the ! (bang) operator do?
 * A: Tells the compiler "I guarantee this nullable value is NOT null right now."
 *    It casts T? → T. If you're wrong, you get a runtime TypeError.
 *
 * Q: When is ! safe to use?
 * A: - After an explicit null check in the same scope (often redundant — use promotion instead)
 *    - When you just assigned a non-null value
 *    - Framework/lifecycle guarantees (e.g., late init in initState)
 *    - Parsing JSON where a key is contractually required
 *
 * Q: When is ! unsafe?
 * A: - On user input, API responses, or map lookups without validation
 *    - As a shortcut to silence the analyzer — "bang-driven development"
 *
 * Q: ! vs ?? — which is better?
 * A: Prefer ?? (provide fallback) or explicit checks. Use ! only when you have proof.
 */

void main() {
  // SAFE: we just assigned a non-null value
  String? input = 'hello';
  print(input!.length); // 5 — safe because we know input is 'hello'

  // SAFE pattern: check first, then use (promotion is usually enough without !)
  final maybeName = fetchName(true);
  if (maybeName != null) {
    print(maybeName.toUpperCase()); // promoted to String
  }

  // UNSAFE example — commented to avoid runtime crash in demo
  String? apiField = fetchName(false);
  // print(apiField!.length); // RUNTIME CRASH if apiField is null

  // Better alternatives
  print(apiField?.length ?? 0); // null-aware + fallback → 0

  // late + ! pattern: variable promised to be set before first read
  final cache = LazyCache();
  cache.store('data');
  print(cache.value!.toUpperCase()); // safe after store()
}

String? fetchName(bool found) => found ? 'Dart' : null;

class LazyCache {
  String? _data;

  void store(String value) => _data = value;

  String? get value => _data; // caller uses ! only after store()
}
