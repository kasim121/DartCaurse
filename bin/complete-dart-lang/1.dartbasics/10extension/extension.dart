/*
2. Detailed answer
“In Dart, extensions allow us to add custom methods, getters, and operators to existing types 
without modifying their original source code or creating a subclass.

We define an extension using the extension keyword and specify the type it extends using the on keyword.

For example, we can create an extension on the String class to capitalize the first letter of an employee's name. 
This allows us to reuse the logic throughout the application without repeating the code.

Extensions improve code reusability and readability.”
*/

extension StringExt on String {

  // This method will be available on every String object
  String cap() {

    // this refers to the string on which the method is called
    // Example: "kasim"

    // this[0] -> first character -> "k"
    // toUpperCase() -> converts "k" to "K"

    // substring(1) -> returns the string starting from index 1
    // "kasim" -> "asim"

    // Final result -> "K" + "asim"
    return this[0].toUpperCase() + substring(1);
  }
}

void main() {

  // "kasim" is a String object
  // cap() method is called on it using the extension
  print("kasim".cap());

  /*
  Execution Trace

  "kasim".cap()

  this = "kasim"

  Step 1:
  this[0] -> "k"

  Step 2:
  "k".toUpperCase() -> "K"

  Step 3:
  substring(1) -> "asim"

  Step 4:
  "K" + "asim" -> "Kasim"
  */

}

/* OUTPUT
Kasim
*/
