/*
JSON Structure:

json
Copy code
{
  "user": {
    "id": 1,
    "name": "John Doe",
    "age": 30
  },
  "status": "active"
}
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

class UserResponse {
  final User user;
  final String status;

  UserResponse({required this.user, required this.status});

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      user: User.fromJson(json['user']),
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'status': status,
    };
  }
}

void main() {
  // Example JSON string
  String jsonString = '''
  {
    "user": {"id": 1, "name": "John Doe", "age": 30},
    "status": "active"
  }''';

  // Parsing the JSON string to a Dart object
  Map<String, dynamic> jsonMap = jsonDecode(jsonString);
  UserResponse response = UserResponse.fromJson(jsonMap);

  // Printing the user and status data
  print('User: ${response.user.name}, Status: ${response.status}');

  // Converting the Dart object back to JSON
  String jsonStringBack = jsonEncode(response.toJson());
  print('JSON: $jsonStringBack');
}
