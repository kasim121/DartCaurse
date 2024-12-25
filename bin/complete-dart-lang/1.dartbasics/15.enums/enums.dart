/*
In Dart, an Enum (short for "enumeration") is a special class that defines a fixed set of constant values. 
Enums are useful when you need a variable to have a limited set of possible values, making the code more readable and type-safe.
*/
enum Days { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

void main() {
  // Assign an enum value to a variable
  Days today = Days.monday;

  // Use the enum value
  if (today == Days.monday) {
    print("It's the start of the week!");
  }
}
