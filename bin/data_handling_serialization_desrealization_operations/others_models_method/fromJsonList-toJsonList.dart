/*
fromJsonList and toJsonList Methods
For handling lists of objects, 
you can implement helper methods like fromJsonList and 
toJsonList to easily handle the deserialization and serialization of lists of objects.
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

  // Method for handling lists of User objects
  static List<User> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => User.fromJson(json)).toList();
  }

  static List<Map<String, dynamic>> toJsonList(List<User> userList) {
    return userList.map((user) => user.toJson()).toList();
  }
}

void main() {
  // Example JSON string with multiple users
  String jsonString = '''
  [
    {"id": 1, "name": "John Doe", "age": 30},
    {"id": 2, "name": "Jane Smith", "age": 25}
  ]''';

  // Parsing the JSON string to a list of User objects
  List<dynamic> userListMap = jsonDecode(jsonString);
  List<User> users = User.fromJsonList(userListMap);

  // Printing user data
  for (var user in users) {
    print('User: ${user.name}, Age: ${user.age}');
  }

  // Converting the list of Dart objects back to JSON
  String jsonStringBack = jsonEncode(User.toJsonList(users));
  print('JSON: $jsonStringBack');
}
