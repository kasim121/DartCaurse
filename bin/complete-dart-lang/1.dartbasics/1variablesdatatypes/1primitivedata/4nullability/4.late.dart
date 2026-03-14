/*
LATE KEYWORD IN DART (Null Safety)

Definition:
The `late` keyword tells Dart that a non-nullable variable will be initialized later
before it is used.

In null safety, non-nullable variables must normally be initialized when they are declared.
Using `late` allows us to delay the initialization.
*/

void main() {
  // Example 1: Using late to delay initialization
  late String name;

  name = "Kasim"; // value assigned later
  print(name);

  exampleWithoutLate();
  exampleRuntimeError();
}

/*
Example 2: Without late (This will cause an error)

In null safety, a non-nullable variable must be initialized immediately.
*/

void exampleWithoutLate() {
  // String city; // ❌ Compile-time error: must be initialized

  String city = "Mumbai"; // ✅ correct
  print(city);
}

/*
Example 3: If late variable is used before assigning value
it will throw a runtime error
*/

void exampleRuntimeError() {
  late String country;

  // print(country); // ❌ Runtime error: LateInitializationError

  country = "India";
  print(country);
}