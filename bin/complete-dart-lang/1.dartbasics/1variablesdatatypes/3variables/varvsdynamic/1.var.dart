/*
VAR IN DART

Definition:
`var` tells Dart to automatically detect the variable type
from the assigned value.

Once the type is inferred, the variable cannot change its type.
*/


/*
WITHOUT VAR
We must manually specify the type.
*/

void withoutVar() {
  String name = "Kasim";

  print(name);
}


/*
WITH VAR
Dart automatically detects the type.
*/

void withVar() {
  var name = "Kasim"; // Dart infers type as String

  print(name);

  // name = 10; ❌ Error: type cannot change
}


void main() {
  withoutVar();
  withVar();
}