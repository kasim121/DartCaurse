//late:
/*

Purpose: Used to declare non-nullable variables that will be initialized later.
Initialization: You are guaranteeing that the variable will be initialized before it is used, but you can defer the initialization to a later point.
Type: The variable cannot hold null. You’re saying “I’ll set this variable later, but it will definitely have a value before I use it.”
Usage: Only used with non-nullable types (i.e., types that do not accept null values).
Runtime Check: If you attempt to access a late variable before it is initialized, you’ll get a runtime error: LateInitializationError.
*/
class User {
  late String name; // 'late' means the value will be set later

  void setName(String userName) {
    name = userName; // Assigning the value later
  }

  void printName() {
    print("User's name is $name");
  }
}

void main() {
  User user = User();
  user.setName("John"); // Initialize 'name' later
  user.printName(); // Prints: User's name is John
}
