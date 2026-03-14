/*
NULL SAFETY

Definition:
Null safety is a Dart feature that prevents variables from having null values
unless we explicitly allow it using ?. This helps avoid runtime errors caused by null.

Example 1: Non-nullable variable (cannot store null)
Null safety means variables cannot be null by default. If we want a variable to allow null, we use ?.
*/
void main() {
  String name = "Kasim";

  // name = null; // ❌ Compile-time error because name cannot be null

  print(name);
}

/*
Example 2: Nullable variable (can store null)
*/

void nullableExample() {
  String? city;

  city = null; // ✅ allowed because of ?

  print(city);
}

/*
Example 3: Safe handling of nullable value
*/

void safeAccessExample() {
  String? userName = null;

  // ?. prevents crash if value is null
  print(userName?.length);

  // ?? provides default value if null
  print(userName ?? "Guest");
}