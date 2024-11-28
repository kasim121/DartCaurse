/*
? (Nullable types): To allow variables to hold null when it’s necessary and express this explicitly in the code.
late: To allow deferred initialization of non-nullable variables without making them nullable, giving developers more flexibility in initializing variables.
*/

class User {
  String? name; // `name` can be null initially

  void setName(String? userName) {
    name = userName; // Can accept null
  }
}
