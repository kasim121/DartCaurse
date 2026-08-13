import 'dart:convert';

class User {
  final String name;
  final int age;

  User({required this.name, required this.age});

  // Factory constructor to create a User object from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'],
      age: json['age'],
    );
  }
}

void main() {
  // Sample JSON response (usually from an API)
  String jsonResponse = '''
  [
    {"name": "Alice", "age": 25},
    {"name": "Bob", "age": 30},
    {"name": "Charlie", "age": 35}
  ]
  ''';

  // Convert JSON to List<User>
  List<User> users = (jsonDecode(jsonResponse) as List)
      .map((data) => User.fromJson(data))
      .toList();

  // Print the original list of users
  print('Original List of Users:');
  for (var user in users) {
    print('${user.name}: ${user.age}');
  }

  // Filter the users where age <= 30
  List<User> filteredUsers = users.where((user) => user.age <= 30).toList();

  // Print the filtered list of users
  print('\nFiltered List of Users:');
  for (var user in filteredUsers) {
    print('${user.name}: ${user.age}');
  }
}
