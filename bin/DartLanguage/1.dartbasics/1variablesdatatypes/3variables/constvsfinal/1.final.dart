/*
final: Choosing Once You See It
Think of final like this:

Imagine you are shopping for shoes.

You don’t know which shoes you will buy before you enter the store.
When you see a pair of shoes you like, you decide to buy them. Once you buy them, you can’t exchange them for a different pair.
But until you decide to buy them, you don’t know which pair it will be.
So, final is like saying, "I’ll decide what to pick when I see it, and once I pick it, I’m sticking with it."

Example in Dart:
dart
Copy code
final shoe = "Nike";  // Once you choose the Nike shoes, they can't change.
print(shoe);  // Outputs: Nike

// shoe = "Adidas";  // Error: You can’t change it once chosen.
Key Point: You choose it when the program runs (runtime), but once you’ve chosen, it can’t be changed.
*/
import 'dart:convert';

void main() {
  final shoe = "Nike"; // Once you choose the Nike shoes, they can't change.
  print(shoe); // Outputs: Nike

// shoe = "Adidas";  // Error: You can’t change it once chosen.
  // For JSON decoding

  fetchUserData();
}

void fetchUserData() {
  final String apiResponse =
      '{"name": "John", "age": 30}'; // API response (dynamic data)

  // The value of apiResponse can change based on the API call and user, so it's set as final
  final user = json.decode(apiResponse);

  print("User Name: ${user['name']}");

  /*
  
  Why we can’t use const here:

The API response (apiResponse) is dynamic and received at runtime. We don’t know what the response will be at compile-time,
so const cannot be used.
The data needs to be immutable once set (so we use final), but it’s determined at runtime, making final appropriate here.
  */

//  API responses: The data you get from an API is dynamic and known only at runtime, so const cannot be used.

// Authentication tokens: Each user gets a unique token at runtime, so final is needed, not const.
}
