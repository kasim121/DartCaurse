/*
==========================================================
SPEAKING ANSWER

WHAT IS VAR
var means Dart infers the type from the first value.
After that, the type is fixed. We can change the value,
but not the type.

WHAT IS DYNAMIC
dynamic means the type can change at runtime.
Type errors may appear only when the code runs.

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

  dynamic value = 3;
  print('$value ${value.runtimeType}');
  value = 'three';
  print('$value ${value.runtimeType}');
}
