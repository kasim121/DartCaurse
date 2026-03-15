/*
=========================================================
FINAL IN DART
=========================================================

Definition:
`final` means a variable can be assigned only once.
After the value is set, it cannot be reassigned.

Important points:
• Assignment can happen at runtime
• The variable reference cannot change
• The object may still change (if it is mutable)
*/

/*
---------------------------------------------------------
WITHOUT FINAL (Problem)
Normal variables can change many times.
---------------------------------------------------------
*/

void withoutFinal() {
  String name = "Kasim";

  print(name);

  // value changed
  name = "Ali";

  print(name);
}

/*
---------------------------------------------------------
WITH FINAL (Solution)
The variable cannot change after assignment.
---------------------------------------------------------
*/

void withFinal() {
  final name = "Kasim";

  print(name);

  // name = "Ali"; ❌ Error: final variable cannot be reassigned
}

/*
---------------------------------------------------------
FINAL WITH NULLABLE TYPE
---------------------------------------------------------
*/

void nullableFinalExample() {
  final String? name;

  name = null; // single assignment allowed

  print(name);
}

/*
---------------------------------------------------------
FINAL WITH RUNTIME VALUE
---------------------------------------------------------

The value can come from runtime computations.
Example: current time
*/

void runtimeFinalExample() {
  final time = DateTime.now();

  print(time);
}

/*
---------------------------------------------------------
FINAL WITH COLLECTION (Mutation Allowed)
---------------------------------------------------------

`final` prevents reassignment of the variable,
but it does not make the object immutable.
*/

void finalListExample() {
  final list = [1, 2, 3];

  list.add(4); // ✅ allowed (object modified)

  print(list);

  // list = [5,6,7]; ❌ not allowed (reassignment)
}

/*
---------------------------------------------------------
LATE FINAL
---------------------------------------------------------

Used when the value will be assigned later,
but only once.
*/

void lateFinalExample() {
  late final String city;

  city = "Mumbai";

  print(city);

  // city = "Delhi"; ❌ cannot reassign
}

/*
---------------------------------------------------------
FINAL IN CLASSES
---------------------------------------------------------

Final fields must be initialized in constructor.
*/

class User {
  final String name;

  User(this.name);
}

void classFinalExample() {
  final user = User("Kasim");

  print(user.name);

  // user.name = "Ali"; ❌ not allowed
}

/*
---------------------------------------------------------
FINAL AS FUNCTION PARAMETER
---------------------------------------------------------

Function parameters behave like final variables.
They cannot be reassigned inside the function.
*/

void parameterExample(final String name) {
  print(name);

  // name = "Ali"; ❌ not allowed
}

/*
---------------------------------------------------------
FINAL VS CONST (SHORT NOTE)
---------------------------------------------------------

final
-----
• runtime constant
• assigned once

const
-----
• compile-time constant
• object becomes immutable
*/

/*
=========================================================
MAIN FUNCTION
=========================================================
*/

void main() {
  withoutFinal();

  withFinal();

  nullableFinalExample();

  runtimeFinalExample();

  finalListExample();

  lateFinalExample();

  classFinalExample();

  parameterExample("Kasim");
}