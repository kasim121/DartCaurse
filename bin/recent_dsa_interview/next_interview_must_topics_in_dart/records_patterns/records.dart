/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Record groups multiple values without making a class.
I can return name and age together from a function.
Before records, I had to create a custom class.
Records reduce boilerplate."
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