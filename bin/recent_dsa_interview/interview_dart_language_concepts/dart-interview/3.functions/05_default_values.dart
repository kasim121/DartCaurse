/*
 * INTERVIEW: Default Parameter Values
 *
 * Q: Where can defaults be used?
 * A: Optional positional [x = 0] and optional named {x = 0}. Required params cannot have defaults.
 *
 * Q: When are defaults evaluated?
 * A: At call time when the arg is omitted — not once at compile time.
 *    For objects, a new default is used per call unless const.
 *
 * Q: const defaults?
 * A: Use const for compile-time constants: {this.color = Colors.blue} in Flutter.
 *    const List<int> items = [] — shared canonical instance (be careful with mutability).
 *
 * Q: null as default?
 * A: Common pattern: {String? suffix} with no default (null) vs {String suffix = ''}.
 */

void main() {
  print(power(2));       // 1024.0 — exponent defaults to 10
  print(power(2, 3));   // 8.0

  print(createLabel('Error'));                    // [Error]
  print(createLabel('Warning', prefix: '⚠'));   // [⚠ Warning]
  print(createLabel('Info', suffix: '!'));        // [Info]!

  // Default evaluated at call time
  print(timestamp()); // current ms
  print(timestamp()); // different value

  // const default — same canonical empty list (immutable usage only)
  final a = collect();
  final b = collect();
  print(identical(a, b)); // true — same const [] instance
}

double power(double base, [int exponent = 10]) {
  var result = 1.0;
  for (var i = 0; i < exponent; i++) {
    result *= base;
  }
  return result;
}

String createLabel(String text, {String prefix = '', String? suffix}) {
  final core = prefix.isEmpty ? text : '$prefix $text';
  return '[$core]${suffix ?? ''}';
}

int timestamp([int fallback = 0]) {
  return DateTime.now().millisecondsSinceEpoch;
}

List<int> collect([List<int> buffer = const []]) => buffer;
