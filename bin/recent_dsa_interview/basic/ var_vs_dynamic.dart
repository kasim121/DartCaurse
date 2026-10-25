/*
==========================================================
SPEAKING ANSWER

WHAT IS VAR
`var` means Dart automatically infers the variable's data type
 from the initial value that we assign. After assigning the initial value, the type is fixed.
 We can change the variable's value, but we cannot change its type.

WHAT IS DYNAMIC
dynamic means Dart allows a variable to hold values of different data types.
Dart does not check errors strictly at compile time.
Some errors may appear only when the code runs.

DIFFERENCE
var infers a real type and keeps it.
dynamic can hold any type later.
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
