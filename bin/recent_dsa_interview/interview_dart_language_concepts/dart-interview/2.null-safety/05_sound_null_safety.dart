/*
 * INTERVIEW: Sound Null Safety
 *
 * Q: What does "sound" null safety mean?
 * A: If code compiles without unsound overrides, non-nullable types are GUARANTEED
 *    to never hold null at runtime. The type system is trustworthy — no hidden nulls.
 *
 * Q: What is flow analysis / type promotion?
 * A: After a null check (if (x != null)), the compiler promotes x from T? to T
 *    in that branch — no cast or ! needed.
 *
 * Q: What is definite assignment?
 * A: Local variables must be assigned before read. The analyzer tracks all code paths.
 *
 * Q: What about legacy unsound null safety?
 * A: Pre–null-safety code or @dart=2.x without sound mode could lie about types.
 *    Modern Dart (2.12+) is sound by default.
 *
 * Q: Common promotion gotchas?
 * A: Promotion is lost when a nullable field is read twice (could change between reads),
 *    or when captured by closures. Use a local copy: final v = field; if (v != null) ...
 */

void main() {
  // Promotion after null check on a parameter
  print(parseLength('Hello')); // 5
  print(parseLength(null));    // 0

  // Promotion with early return pattern
  print(greetUser(fetchUser(true)));  // Hello, Alice
  print(greetUser(fetchUser(false))); // Guest

  // Promotion lost on instance fields — use local variable
  final holder = ValueHolder(null);
  holder.value = 'promoted';
  print(holder.safeLength()); // 8

  // Non-nullable return type = caller never handles null
  final ids = [1, 2, 3];
  final first = ids.first; // int, not int?
  print(first);

  // Soundness: this would NOT compile
  // int definitelyNotNull = null; // ERROR
}

int parseLength(String? text) {
  if (text == null) return 0;
  return text.length; // text promoted to String after return
}

String? fetchUser(bool found) => found ? 'Alice' : null;

String greetUser(String? name) {
  if (name == null) return 'Guest';
  return 'Hello, $name'; // name promoted to String
}

class ValueHolder {
  String? value;
  ValueHolder(this.value);

  int safeLength() {
    final local = value; // copy field to local for promotion
    if (local == null) return 0;
    return local.length; // local promoted to String
  }
}
