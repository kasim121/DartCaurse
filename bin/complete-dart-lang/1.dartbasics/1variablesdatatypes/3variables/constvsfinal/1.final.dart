/*
FINAL IN DART

A final variable must be assigned exactly once before it is used. After the assignment, its value cannot change.

Definition:
`final` means a variable can be assigned only once.
After the value is set, it cannot be changed.
The value can be decided at runtime.
*/


/*
WITHOUT FINAL (Problem)
Normal variables can change many times.
*/

void withoutFinal() {
  String name = "Kasim";

  print(name);

  // value changed
  name = "Ali";

  print(name);
}

/*
WITH FINAL (Solution)
The variable cannot change after assignment.
*/

void withFinal() {
  final name = "Kasim";

  print(name);

  // name = "Ali"; ❌ Error: final variable cannot change
}
void printName() {
  final String? name;

  name = null;   // single assignment

  print(name);
}

void main() {
  withoutFinal();
  withFinal();
  printName();
}