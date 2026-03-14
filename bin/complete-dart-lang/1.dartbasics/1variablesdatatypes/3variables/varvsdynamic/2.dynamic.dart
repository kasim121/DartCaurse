/*
DYNAMIC IN DART

Definition:
`dynamic` allows a variable to change its type at runtime.

The variable can store any type of value.
*/


/*
WITHOUT DYNAMIC
Variable type cannot change.
*/

void withoutDynamic() {
  String value = "Kasim";

  print(value);

  // value = 10; ❌ Error: type cannot change
}


/*
WITH DYNAMIC
The variable type can change.
*/

void withDynamic() {
  dynamic value = "Kasim";

  print(value);

  value = 10; // allowed

  print(value);

  value = true; // allowed

  print(value);
}


void main() {
  withoutDynamic();
  withDynamic();
}