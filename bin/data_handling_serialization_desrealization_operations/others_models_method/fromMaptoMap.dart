/*
 fromMap and toMap Methods
Sometimes, the fromJson and toJson methods are named generically or implemented as fromMap and toMap to handle 
conversions between Dart objects and JSON (which are represented as Maps in Dart).

The names fromMap and toMap are simply alternative naming conventions, but the logic is the same.
*/
import 'dart:convert';

class User {
  final int id;
  final String name;
  final int age;

  User({required this.id, required this.name, required this.age});

  // From Map method
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      age: map['age'],
    );
  }

  // To Map method
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'age': age,
    };
  }
}

void main() {
  // Example JSON string
  String jsonString = '{"id": 1, "name": "John Doe", "age": 30}';

  // Converting JSON to Map and then to User
  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromMap(userMap);

  // Printing the user data
  print('User: ${user.name}, Age: ${user.age}');

  // Converting the Dart object back to Map and then to JSON
  String jsonStringBack = jsonEncode(user.toMap());
  print('JSON: $jsonStringBack');
}
