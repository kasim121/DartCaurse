/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Record is a simple way to group multiple values without creating a full class.

Earlier, if function wanted to return name and age together,
I usually created a model class.
For small temporary groups, that is extra boilerplate.
Record allows (String, int) or named fields like ({String name, int age}).

I can return record from function and read values with $1, $2 or by name.
It is useful for local short data grouping.

But I also say limit: for big business models with methods and validation,
class is still better.
So records reduce boilerplate for small cases, classes remain for domain models.
That balanced answer looks mature."
==========================================================
*/

// ==========================================================
// RECORD
//
// Definition:
// A Record is a built-in Dart type that groups multiple
// related values together without creating a separate class.
//
// Why it was introduced:
// Before Records, if a function needed to return multiple
// values, we usually had to create a separate class.
// Records allow us to return multiple values directly,
// reducing boilerplate code.
// ==========================================================


// ==========================================================
// WITHOUT RECORD
//
// We create a separate class to group multiple values.
// ==========================================================

class UserInfo {
  final String name;
  final int age;

  UserInfo(this.name, this.age);
}

// Returns a UserInfo object
UserInfo getUserWithoutRecords() {
  return UserInfo("String", 9);
}


// ==========================================================
// WITH RECORD
//
// We group multiple values directly without creating
// a separate class.
// ==========================================================

// Returns a Record
(String, int) getUserForRecords() {
  return ("value", 9);
}


void main() {

  // ==========================
  // WITHOUT RECORD
  // ==========================

  final user = getUserWithoutRecords();

  print(user.name);
  print(user.age);


  // ==========================
  // WITH RECORD
  // ==========================

  final userWithRecords = getUserForRecords();

  print(userWithRecords.$1);
  print(userWithRecords.$2);
}