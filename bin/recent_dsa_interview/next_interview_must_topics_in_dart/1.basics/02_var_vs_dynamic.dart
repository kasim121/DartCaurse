/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================

var:

var means Dart automatically figures out the variable’s type from the value we assign. Once the type is determined, we cannot assign a different type to that variable. We use var when the type is clear from the value and we want to keep the code simple.”


var name = "Kasim"; // String
name = "Ali";       // ✅
name = 10;          // ❌dynamic means

dynamic:

dynamic is a type that allows a variable to hold values of different types. Dart does not enforce a specific type at compile time, so the actual type is checked at runtime. We use dynamic when the type of a value is genuinely unknown or can vary, but we should avoid it when a specific type can be used because it reduces compile-time type safety.

dynamic value = "Kasim";
value = 10;       // ✅
value = true;     // ✅

"var and dynamic both look flexible, but they are not the same.

When I write var x = 10, Dart understands type as int from the first value.
After that, type is fixed. I cannot later put a String in x.
So var still keeps type safety, just with less typing.

dynamic is different. dynamic turns off static checking.
I can put int, then String, then List in same variable.
It looks easy, but mistakes come at runtime, not at compile time.
For example, if I call .length on a number by mistake, app can crash.

In real work, I prefer var or clear types like String, int.
I use dynamic mainly when data shape is unknown, like some JSON parsing cases.

So my interview point is:
var = type decided once and locked.
dynamic = type can change, but less safe.
I choose safety first, dynamic only when needed."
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
