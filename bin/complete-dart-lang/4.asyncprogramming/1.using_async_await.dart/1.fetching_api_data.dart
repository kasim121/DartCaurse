import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> fetchUserData() async {
  try {
    final response = await http
        .get(Uri.parse('https://jsonplaceholder.typicode.com/users/1'));

    if (response.statusCode == 200) {
      var data = jsonDecode(response
          .body); // The jsonDecode(response.body) function converts the JSON string into a Dart Map<String, dynamic>.

      User user = User.fromJson(data);
      print(user.name);
    } else {
      print('Failed to load data');
    }
  } catch (e) {
    print('Error: $e');
  }
}

void main() async {
  await fetchUserData();
}

class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
  });

  // Factory constructor to create a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
    );
  }
}
