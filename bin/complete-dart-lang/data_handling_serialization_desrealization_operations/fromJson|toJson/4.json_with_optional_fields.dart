/*
4. JSON with Optional Fields
JSON Structure:

json
Copy code
{
  "id": 1,
  "name": "John Doe",
  "age": 30,
  "email": "john.doe@example.com"
}
Model Class with fromJson and toJson (Handling Optional Fields):

*/
import 'dart:convert';

class User {
  final int id;
  final String name;
  final int age;
  final String? email; // Optional field

  User({required this.id, required this.name, required this.age, this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      email: json['email'], // It might be null
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'email': email, // It will be null if not provided
    };
  }
}

void main() {
  // Example JSON string
  String jsonString =
      '{"id": 1, "name": "John Doe", "age": 30, "email": "john.doe@example.com"}';

  // Parsing the JSON string to a Dart object
  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromJson(userMap);

  // Printing the user data
  print('User: ${user.name}, Email: ${user.email ?? 'No email'}');

  // Converting the Dart object back to JSON
  String jsonStringBack = jsonEncode(user.toJson());
  print('JSON: $jsonStringBack');
}
