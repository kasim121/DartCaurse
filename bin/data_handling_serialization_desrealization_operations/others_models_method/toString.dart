/*
toString Method
The toString method can be overridden in your Dart class to provide a human-readable string representation of the object. 
This is especially useful when you want to easily inspect objects while debugging.
*/
import 'dart:convert';

class User {
  final int id;
  final String name;
  final int age;

  User({required this.id, required this.name, required this.age});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      age: json['age'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
    };
  }

  // Override toString method to return a readable format
  @override
  String toString() {
    return 'User(id: $id, name: $name, age: $age)';
  }
}

void main() {
  // Example JSON string
  String jsonString = '{"id": 1, "name": "John Doe", "age": 30}';

  // Parsing the JSON string to a Dart object
  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromJson(userMap);

  // Printing the string representation of the user
  print(user.toString()); // User(id: 1, name: John Doe, age: 30)
}
