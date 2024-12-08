/*
Custom toJson Logic (Handling Complex Cases)
If you have a model that contains properties which need special handling when converting to or 
from JSON (e.g., dates, null values, or custom data transformations), 
you can customize the toJson and fromJson methods with additional logic.
*/
import 'dart:convert';

class User {
  final int id;
  final String name;
  final DateTime birthdate;

  User({required this.id, required this.name, required this.birthdate});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      birthdate: DateTime.parse(json['birthdate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'birthdate': birthdate.toIso8601String(),
    };
  }
}

void main() {
  String jsonString =
      '{"id": 1, "name": "John Doe", "birthdate": "1994-05-18T00:00:00Z"}';

  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromJson(userMap);

  print('User: ${user.name}, Birthdate: ${user.birthdate}');

  String jsonStringBack = jsonEncode(user.toJson());
  print('JSON: $jsonStringBack');
}
