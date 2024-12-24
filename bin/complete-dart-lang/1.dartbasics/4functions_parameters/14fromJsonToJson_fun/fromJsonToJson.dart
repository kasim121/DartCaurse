import 'dart:convert';

// Define a class for the data
class User {
  String name;
  int age;

  // Constructor
  User({required this.name, required this.age});

  // fromJson: Converts a JSON map into a User object
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'], // Extract 'name' from JSON
      age: json['age'], // Extract 'age' from JSON
    );
  }

  // toJson: Converts a User object into a JSON map
  Map<String, dynamic> toJson() {
    return {
      'name': name, // Convert the 'name' property to JSON
      'age': age, // Convert the 'age' property to JSON
    };
  }
}

void main() {
  // Example JSON response (simulating API response)
  String jsonResponse = '{"name": "John", "age": 30}';

  // Convert JSON response to Dart object using fromJson
  Map<String, dynamic> userMap = json.decode(jsonResponse);
  User user = User.fromJson(userMap);

  // Print the Dart object properties
  print('User Name: ${user.name}');
  print('User Age: ${user.age}');

  // Convert Dart object back to JSON using toJson
  Map<String, dynamic> userToJson = user.toJson();
  String jsonString = json.encode(userToJson);

  // Print the JSON string
  print('User as JSON: $jsonString');
}
