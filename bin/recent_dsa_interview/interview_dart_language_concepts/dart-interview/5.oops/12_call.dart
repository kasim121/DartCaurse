/*
 * INTERVIEW: call() Method — Callable Objects
 *
 * Q: What does call() do in Dart?
 * A: Lets an object be invoked like a function: obj(args) desugars to
 *    obj.call(args). Enables functor / callable class pattern.
 *
 * Q: Is call() special?
 * A: Yes — Dart treats call as a special instance method. The object
 *    must be typed as the class (not dynamic-only) for clean syntax.
 *
 * Q: Use cases?
 * A: Strategy objects, validators, parsers, closures with state,
 *    function-like APIs with configurable behavior.
 *
 * Q: call() vs Function typedef?
 * A: typedef defines a function signature type. call() makes a CLASS
 *    satisfy that shape when passed where Function is expected.
 */

void main() {
  // Callable class — invoke like a function
  final add = Adder(10);
  print('add(5): ${add(5)}'); // same as add.call(5)
  print('add(3): ${add.call(3)}');

  final multiplier = Multiplier(4);
  print('multiplier(7): ${multiplier(7)}');

  // Pass callable where a function is expected
  final results = [1, 2, 3].map(Multiplier(2));
  print('Mapped: ${results.toList()}');

  // Validator with call()
  final emailValidator = RegexValidator(r'^[\w.-]+@[\w.-]+\.\w+$');
  print('Valid email: ${emailValidator('a@b.com')}');
  print('Invalid email: ${emailValidator('not-email')}');

  // Stateful callable — closure alternative with named type
  final counter = Counter();
  print('Counter: ${counter()}, ${counter()}, ${counter()}');
}

class Adder {
  Adder(this.offset);
  final int offset;

  int call(int value) => offset + value;
}

class Multiplier {
  Multiplier(this.factor);
  final int factor;

  int call(int value) => value * factor;
}

class RegexValidator {
  RegexValidator(this.pattern);
  final String pattern;

  bool call(String input) => RegExp(pattern).hasMatch(input);
}

class Counter {
  int _count = 0;

  int call() => ++_count;
}
