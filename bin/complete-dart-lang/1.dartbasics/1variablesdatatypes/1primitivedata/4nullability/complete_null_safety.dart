/*
=========================================================
DART NULL SAFETY – MAIN CONCEPTS IN ONE FILE
=========================================================

Null safety prevents variables from being null unless we
explicitly allow it.

Before null safety:
    String name = null;  // allowed → runtime crashes possible

After null safety:
    String name = "Kasim";  // cannot be null by default

If we want to allow null → we use ?
*/

void main() {
  nonNullableExample();
  nullableExample();
  nullAwareOperatorsExample();
  nullCheckOperatorExample();
  lateKeywordExample();
  requiredParameterExample();
  listNullSafetyExample();
}

/*
=========================================================
1. NON-NULLABLE VARIABLE
=========================================================

Variable cannot store null.
This is the default behavior in Dart.
*/

void nonNullableExample() {
  String name = "Kasim";

  // name = null; // ❌ Compile time error

  print("Non-nullable name: $name");
}

/*
=========================================================
2. NULLABLE VARIABLE (?)
=========================================================

Adding ? means the variable may contain null.
*/

void nullableExample() {
  String? city;

  city = null; // allowed

  print("Nullable city: $city");
}

/*
=========================================================
3. NULL-AWARE OPERATORS
=========================================================

?.   → safe access
??   → default value if null
??=  → assign value if null
*/

void nullAwareOperatorsExample() {
  String? userName = null;

  // ?. prevents crash if null
  print("Length: ${userName?.length}");

  // ?? provides default value
  print("User: ${userName ?? "Guest"}");

  // ??= assigns value if variable is null
  userName ??= "Default User";

  print("Assigned name: $userName");
}

/*
=========================================================
4. NULL CHECK OPERATOR (!)
=========================================================

! tells the compiler:
"I am sure this value is NOT null."

If it is null → runtime crash.
*/

void nullCheckOperatorExample() {
  String? email = "test@mail.com";

  print(email!.length);
}

/*
=========================================================
5. LATE KEYWORD
=========================================================

late means:
Variable will be initialized later before use.

Useful when initialization happens later.
*/

void lateKeywordExample() {
  late String country;

  country = "India";

  print("Country: $country");
}

/*
=========================================================
6. REQUIRED NAMED PARAMETERS
=========================================================

Ensures the parameter must be passed.
Used heavily in Flutter widgets.
*/

void requiredParameterExample() {
  userDetails(name: "Kasim", age: 25);
}

void userDetails({required String name, required int age}) {
  print("Name: $name");
  print("Age: $age");
}

/*
=========================================================
7. NULL SAFETY WITH COLLECTIONS
=========================================================

Different possibilities:

List<String>      → list cannot contain null
List<String?>     → elements may be null
List<String>?     → list itself may be null
*/

void listNullSafetyExample() {
  List<String> fruits = ["Apple", "Banana"];

  List<String?> nullableFruits = ["Apple", null, "Mango"];

  List<String>? fruitList;

  print(fruits);
  print(nullableFruits);
  print(fruitList);
}

/*
=========================================================
INTERVIEW SUMMARY
=========================================================

Key null safety concepts in Dart:

1. Non-nullable variables
2. Nullable types (?)
3. Null-aware operators (?. ?? ??=)
4. Null check operator (!)
5. late keyword
6. required parameters
7. Null safety in collections

Purpose:
Prevent null-related runtime crashes.
*/