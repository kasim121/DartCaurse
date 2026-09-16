/*
==========================================================
SPEAKING ANSWER (in-depth for interview)

var means Dart automatically determines the type from the value we assign. 
Once Dart determines the type, we can change the value, but we cannot change its type. 
We use var when we know the type but don't want to explicitly write it, 
because Dart's type inference can determine it automatically.

`dynamic` means the variable can hold a value of any type. Its type can change at runtime.

We use `dynamic` when the type is not known or can genuinely change at runtime. 
However, `dynamic` provides less compile-time type safety.

The main difference is that `var` has a fixed type determined at compile time, while `dynamic` can have different types at runtime.

So, if the type is known, I use `var`; if the type can change at runtime, I use `dynamic`.

==========================================================

var:

var means Dart automatically figures out the variable’s type from the value we assign. 
Once the type is determined, we cannot assign a different type to that variable.
We use var when the type is clear from the value and we want to keep the code simple.”


var name = "Kasim"; // String
name = "Ali";       // ✅
name = 10;          // ❌dynamic means

dynamic:

dynamic is a type that allows a variable to hold values of different types. 
Dart does not enforce a specific type at compile time, so the actual type is checked at runtime. 
We use dynamic when the type of a value is genuinely unknown or can vary, 
but we should avoid it when a specific type can be used because it reduces compile-time type safety.

dynamic value = "Kasim";
value = 10;       // ✅
value = true;     // ✅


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
