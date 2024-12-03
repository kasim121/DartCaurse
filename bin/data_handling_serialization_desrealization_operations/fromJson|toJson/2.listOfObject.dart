/*
2. JSON Array (List of Objects)
JSON Structure:

json
Copy code
[
  {
    "id": 1,
    "name": "John Doe",
    "age": 30
  },
  {
    "id": 2,
    "name": "Jane Smith",
    "age": 25
  }
]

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
}

void main() {
  // Example JSON string
  String jsonString = '''
  [
    {"id": 1, "name": "John Doe", "age": 30},
    {"id": 2, "name": "Jane Smith", "age": 25}
  ]''';

  // Parsing the JSON string to a list of User objects
  List<dynamic> userList = jsonDecode(jsonString);
  List<User> users =
      userList.map((userJson) => User.fromJson(userJson)).toList();

  // Printing the user data
  for (var user in users) {
    print('User: ${user.name}, Age: ${user.age}');
  }

  // Converting the Dart object list back to JSON
  String jsonStringBack =
      jsonEncode(users.map((user) => user.toJson()).toList());
  print('JSON: $jsonStringBack');
}
