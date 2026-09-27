// ============================================================
// CASCADE OPERATOR (..)
// ============================================================
//
// WHAT:
// The cascade operator (..) allows us to perform multiple
// operations on the same object without repeating its name.
//
// WHY:
// It makes the code shorter, cleaner, and easier to read
// when we need to set multiple properties or call methods
// on the same object.
//
// HOW:
// Create the object and use .. to perform multiple operations
// on that same object.
//
// ============================================================

class User {
  String name = "";
  int age = 0;

  void printUser() {
    print("Name: $name, Age: $age");
  }
}

// ============================================================
// SPREAD OPERATOR (...)
// ============================================================
//
// WHAT:
// The spread operator (...) is used to insert all elements
// of one collection into another collection.
//
// WHY:
// It makes it easy to combine or copy elements from
// multiple collections.
//
// HOW:
// Put ... before a collection inside another collection.
//
// Example:
// final numbers = [...list1, ...list2];
//
// ============================================================

void main() {
  // ---------------- CASCADE EXAMPLE ----------------

  User()
    ..name = "Kasim"
    ..age = 30
    ..printUser();

  // ---------------- SPREAD EXAMPLE ----------------

  final list1 = [1, 2, 3];
  final list2 = [4, 5, 6];

  final numbers = [...list1, ...list2];

  print(numbers);
}
