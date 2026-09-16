/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================

**Null Safety** means Dart helps us to prevent errors caused by using `null` values.
With null safety, variables are **non-nullable by default**. For example, 
if I write `String name`, it cannot contain `null`.

If `null` is possible, I use `String? name`, which means the variable can contain either a `String` or `null`.

Dart then uses **compile-time checks** to make sure I handle nullable values properly before the code runs.

For nullable values, I can use `?` for nullable types, `??` for a default value, `?.` to safely access a value, 
and `!` when I am sure the value is not null.

In real Flutter applications, API responses and optional fields can often be null, 
so null safety helps reduce null-related runtime crashes.

The main idea is that **Dart makes null handling explicit and 
checks it at compile time instead of letting null errors happen unexpectedly at runtime**.

==========================================================
*/

//==============================================================
// DART NULL SAFETY - COMPLETE GUIDE
//==============================================================
// Null Safety prevents null-related runtime crashes by making
// variables NON-NULLABLE by default.
//
// Interview Definition:
// "Null Safety is a feature in Dart that prevents null-related
// runtime errors by making variables non-nullable by default.
// If a variable can contain null, it must be explicitly marked
// using '?'. This allows the compiler to catch null-related
// errors at compile time instead of runtime."
//==============================================================

void main() {
  print("========== NULL SAFETY IN DART ==========\n");

  // Example 1
  example1();

  // Example 2
  example2();

  // Example 3
  example3();

  // Example 4
  example4();

  // Example 5
  example5();

  // Example 6
  example6();

  // Example 7
  example7();

  // Example 8
  example8();

  // Example 9
  example9();

  // Example 10
  example10();

  // Example 11
  example11();

  // Example 12
  example12();

  // Example 13
  example13();

  // Example 14
  example14();

  // Example 15
  example15();
}

//==============================================================
// Example 1 : Non-nullable Variable
//==============================================================

void example1() {
  print("Example 1 : Non-nullable Variable");

  String name = "Kasim";

  print(name);
  print(name.length);

  print("---------------------------\n");
}

//==============================================================
// Example 2 : Nullable Variable (?)
//==============================================================

void example2() {
  print("Example 2 : Nullable Variable");

  String? name;

  print(name);

  print("---------------------------\n");
}

//==============================================================
// Example 3 : Compiler Protection
//==============================================================

void example3() {
  print("Example 3 : Compiler Protection");

  String? name;

  // print(name.length);

  print(
      "Compiler Error: Property 'length' can't be accessed because name can be null.");

  print("---------------------------\n");
}

//==============================================================
// Example 4 : Null Aware Operator (?.)
//==============================================================

void example4() {
  print("Example 4 : ?. Operator");

  String? name;

  print(name?.length);

  print("---------------------------\n");
}

//==============================================================
// Example 5 : Default Value (??)
//==============================================================

void example5() {
  print("Example 5 : ?? Operator");

  String? name;

  print(name ?? "Guest");

  print("---------------------------\n");
}

//==============================================================
// Example 6 : Null Assignment (??=)
//==============================================================

void example6() {
  print("Example 6 : ??= Operator");

  String? city;

  city ??= "Mumbai";

  print(city);

  city ??= "Delhi";

  print(city);

  print("---------------------------\n");
}

//==============================================================
// Example 7 : Force Unwrap (!)
//==============================================================

void example7() {
  print("Example 7 : ! Operator");

  String? name = "Kasim";

  print(name.length);

  print("---------------------------\n");
}

//==============================================================
// Example 8 : Force Unwrap Runtime Error
//==============================================================

void example8() {
  print("Example 8 : Runtime Error");

  String? name;

  try {
    print(name!.length);
  } catch (e) {
    print(e);
  }

  print("---------------------------\n");
}

//==============================================================
// Example 9 : Required Parameter
//==============================================================

void example9() {
  print("Example 9 : Required Parameter");

  print(getName("Flutter"));

  print("---------------------------\n");
}

String getName(String name) {
  return name;
}

//==============================================================
// Example 10 : Nullable Parameter
//==============================================================

void example10() {
  print("Example 10 : Nullable Parameter");

  print(getUserName(null));
  print(getUserName("Kasim"));

  print("---------------------------\n");
}

String getUserName(String? name) {
  return name ?? "Unknown";
}

//==============================================================
// Example 11 : Nullable Return Type
//==============================================================

void example11() {
  print("Example 11 : Nullable Return");

  print(findUser(false));

  print("---------------------------\n");
}

String? findUser(bool found) {
  if (found) {
    return "Kasim";
  }

  return null;
}

//==============================================================
// Example 12 : Late Keyword
//==============================================================

void example12() {
  print("Example 12 : late Keyword");

  late String company;

  company = "Google";

  print(company);

  print("---------------------------\n");
}

//==============================================================
// Example 13 : Real Flutter/API Example
//==============================================================

void example13() {
  print("Example 13 : API Example");

  User user = User(null);

  print(user.name ?? "Unknown User");

  print("---------------------------\n");
}

class User {
  String? name;

  User(this.name);
}

//==============================================================
// Example 14 : Nullable List Elements
//==============================================================

void example14() {
  print("Example 14 : Nullable List");

  List<String?> names = [
    "Kasim",
    null,
    "Flutter",
  ];

  print(names);

  print(names[1] ?? "No Name");

  print("---------------------------\n");
}

//==============================================================
// Example 15 : Nullable Object
//==============================================================

void example15() {
  print("Example 15 : Nullable Object");

  Employee? employee;

  print(employee?.name);

  employee = Employee("John");

  print(employee.name);

  print("---------------------------\n");
}

class Employee {
  String name;

  Employee(this.name);
}

/* ==============================================================
                    IMPORTANT NULL SAFETY OPERATORS
==============================================================

1. ?   -> Nullable Type

String? name;

Meaning:
This variable CAN store null.

-------------------------------------------------------------

2. ?.  -> Null Aware Access

print(name?.length);

Meaning:
If name is null, return null.
Otherwise access length.

-------------------------------------------------------------

3. ??  -> Default Value

print(name ?? "Guest");

Meaning:
If left side is null,
return right side.

-------------------------------------------------------------

4. ??= -> Assign If Null

name ??= "Flutter";

Meaning:
Assign only if current value is null.

-------------------------------------------------------------

5. ! -> Force Unwrap

print(name!.length);

Meaning:
"I am 100% sure this is NOT null."

If null,
Runtime Error:
Null check operator used on a null value.

-------------------------------------------------------------

6. late

late String company;

Meaning:
Value will be assigned later,
but before using it.

==============================================================

INTERVIEW ANSWER

"What is Null Safety?"

Null Safety is a Dart feature that prevents null-related runtime
errors by making variables non-nullable by default. A variable
cannot hold null unless it is marked with '?'. The compiler
checks for possible null values at compile time, making
applications safer and reducing crashes. Dart provides
operators such as ?, ?., ??, ??=, ! and the late keyword
to safely handle nullable values.

==============================================================

REMEMBER

String     -> Cannot be null

String?    -> Can be null

?.         -> Safe Access

??         -> Default Value

??=        -> Assign If Null

!          -> Force Not Null

late       -> Initialize Later

==============================================================

late       -> Initialize Later

  // In Dart, we use late when a variable will get its value later,
  // but we promise it will be assigned before we use it.
  //
  // Normally, non-nullable variables need a value right away.
  // But sometimes the value is not ready at the start —
  // like data from an API or something set in initState.
  //
  // With late, we can declare the variable first and assign it later.
  // But if we use it before assigning, the app will crash.
  // So we must be careful.

*/

