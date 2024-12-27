import 'dart:convert';

class User {
  final int id;
  final String name;
  final int age;

  User({required this.id, required this.name, required this.age});

  // fromJson: Converts JSON to Dart object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      age: json['age'],
    );
  }

  // toJson: Converts Dart object to JSON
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
  String jsonString = '{"id": 1, "name": "John Doe", "age": 30}';

  // Parsing the JSON string to Dart object
  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromJson(userMap);

  // Printing the user data
  print('User: ${user.name}, Age: ${user.age}');

  // Converting the Dart object back to JSON
  String jsonStringBack = jsonEncode(user.toJson());
  print('JSON: $jsonStringBack');
}
