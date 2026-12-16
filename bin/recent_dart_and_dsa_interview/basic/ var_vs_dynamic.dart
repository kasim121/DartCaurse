/*
==========================================================
SPEAKING ANSWER

The main difference between var and dynamic is type safety.

When we use var, Dart automatically identifies the data type based on the initial value we assign.

For example, if I assign a String to a variable using var, I can change its value to another String, but I cannot assign an integer to it.

On the other hand, when we use dynamic, we can assign values of different data types to the same variable.

However, dynamic skips certain compile-time type checks, which may lead to runtime errors.

That’s why I generally prefer var over dynamic when the data type can be inferred.
==========================================================
*/

void main() {
  var count = 3;
  count = 4;
  /* count = 'three'; */
  print('$count ${count.runtimeType}');

  dynamic value = 10;
  print(value); // 10

  value = "Hello";
  print(value); // Hello

  value = 25.5;
  print(value); // 25.5

  value = true;
  print(value); // true

  value = 10;
  print(value.toUpperCase()); // Runtime error
}
