/*
const = Already know it and it will never change (it’s fixed even before the program starts).
final = Pick something once it’s needed (you decide at runtime, but once set, it’s fixed).

*/
import 'dart:convert';
import 'dart:ui';

void main() {
  const appThemeColor = Color(0xFF42A5F5); // Fixed theme color

  void changeTheme() {
    print("Changing theme to $appThemeColor");
  }
//Why const: The theme color is known before the app runs (at compile-time), and it will never change, so it makes sense to use const.

  // fetchUserData();
}

// void fetchUserData() {
//   const String apiResponse =
//       '{"name": "John", "age": 30}'; // API response (dynamic data)

//   // The value of apiResponse can change based on the API call and user, so it's set as final
//   const user = json.decode(
//       apiResponse); // Error: Const variables must be compile-time constants

//   print("User Name: ${user['name']}");
// }
