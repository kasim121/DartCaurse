/*
5. Handling JSON with Arrays and Nested Objects
JSON Structure:

json
Copy code
{
  "id": 1,
  "name": "John Doe",
  "friends": [
    {"id": 2, "name": "Jane Smith", "age": 25},
    {"id": 3, "name": "Bob Johnson", "age": 28}
  ]
}
*/

import 'dart:convert';

class Friend {
  final int id;
  final String name;
  final int age;

  Friend({required this.id, required this.name, required this.age});

  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(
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

class User {
  final int id;
  final String name;
  final List<Friend> friends;

  User({required this.id, required this.name, required this.friends});

  factory User.fromJson(Map<String, dynamic> json) {
    var friendsList = (json['friends'] as List)
        .map((friendJson) => Friend.fromJson(friendJson))
        .toList();
    return User(
      id: json['id'],
      name: json['name'],
      friends: friendsList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'friends': friends.map((friend) => friend.toJson()).toList(),
    };
  }
}

void main() {
  // Example JSON string
  String jsonString = '''
  {
    "id": 1,
    "name": "John Doe",
    "friends": [
      {"id": 2, "name": "Jane Smith", "age": 25},
      {"id": 3, "name": "Bob Johnson", "age": 28}
    ]
  }''';

  // Parsing the JSON string to a Dart object
  Map<String, dynamic> userMap = jsonDecode(jsonString);
  User user = User.fromJson(userMap);

  // Printing the user data
  print('User: ${user.name}');
  for (var friend in user.friends) {
    print('Friend: ${friend.name}, Age: ${friend.age}');
  }

  // Converting the Dart object back to JSON
  String jsonStringBack = jsonEncode(user.toJson());
  print('JSON: $jsonStringBack');
}
