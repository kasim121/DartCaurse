/*
CONST IN DART

Definition:
`const` means the variable value is fixed and known
at compile time (before the program runs).
*/

/*
WITHOUT CONST (Problem)
Value can change accidentally.
*/

void withoutConst() {
  double pi = 3.14;

  print(pi);

  pi = 3.15;

  print(pi);
}

/*
WITH CONST (Solution)
The value is fixed and cannot change.
*/

void withConst() {
  const pi = 3.14;

  print(pi);

  // pi = 3.15; ❌ Error: const variable cannot change
}

void constAssignmentRule() {
  // const String name; ❌ Error: const variables must be initialized

  const String name = "Kasim";

  print(name);
}

void main() {
  withoutConst();
  withConst();
  constAssignmentRule();
}
