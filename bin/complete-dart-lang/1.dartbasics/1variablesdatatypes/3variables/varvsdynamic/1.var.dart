void main() {
  /*
var: Type Inference

var is a way to declare a variable where Dart will automatically figure out the type from the assigned value.
Once the type is set, it cannot change.

What: var lets Dart infer the type at compile-time, keeping the type fixed.
Why: It balances code simplicity with safety, ensuring variables are used as intended.
How: By using var for values with a predictable type (like product names or quantities), you avoid bugs and keep your code clean.


Real-Life Summary
Using var is like setting rules in a shopping cart:

The product name must be text.
The quantity must be a number.
var ensures these rules are followed automatically, making the code cleaner and preventing accidental mistakes.

 */

  var productName = "Smartphone"; // Inferred as String
  //String productName = "Smartphone";
  //You don’t need to explicitly write String productName = "Smartphone"; every time.
  //productName = 123; // Error: int cannot be assigned to String

//Managing the Number of Items in the Cart
//When managing quantities, the type will always be int.
  var quantity = 5; // Inferred as int
/*
Why use var here?

Dart understands quantity is an integer without needing explicit int declaration.
It keeps your code simple:

*/

// Instead of:
//int quantity = 5;
//It prevents errors if you try to assign something like a String

//quantity = "five"; // Error: String cannot be assigned to int

//==================================================================================================================================
// dynamic: No Type Checking
//When Flexibility is Needed

  dynamic price = 499.99; // Start with a double
  price = "Four Hundred Ninety-Nine"; // Allowed, but dangerous
//This flexibility can cause unexpected runtime issues in your app. For instance, if you later perform a calculation:
  var discount = price *
      0.10; // Error only at runtime ---> Using var here would prevent such bugs.

// var: Safer and faster, ideal for most use cases where the type is predictable.
// dynamic: Flexible but risky, use it when type flexibility is essential (e.g., dynamic data from APIs).
}
