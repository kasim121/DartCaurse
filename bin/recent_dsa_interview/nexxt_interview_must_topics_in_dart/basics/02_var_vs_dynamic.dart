/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"var means the type is fixed after first value.
Example: var x = 10; now x is only int.

dynamic means the type can change anytime.
Example: dynamic x = 10; later x = 'hello'; is OK.

I use var for normal code.
I use dynamic only when type is unknown, like JSON."
==========================================================
*/

void main() {
  // --- var: type inferred once, then fixed ---
  var count = 10;
  print('var count = $count (${count.runtimeType})');
  // count = 'ten'; // ERROR — count is int

  var message = 'Hello';
  print('var message = $message (${message.runtimeType})');

  // --- dynamic: type can change ---
  dynamic value = 42;
  print('\ndynamic value = $value (${value.runtimeType})');

  value = 'Forty-two';
  print('dynamic value = $value (${value.runtimeType})');

  value = [1, 2, 3];
  print('dynamic value = $value (${value.runtimeType})');

  // --- Runtime error with dynamic ---
  dynamic data = 'hello';
  try {
    print(data.length); // OK — String has length
    data = 100;
    print(data.length); // CRASH — int has no length
  } catch (e) {
    print('\nRuntime type error: $e');
  }
}
