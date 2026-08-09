import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without OCP in Flutter, UI or helper often has long conditional chains for each type.
New type means edit same widget or same utility again.

This makes feature growth slow and fragile.
I use this without example to show the pain clearly."
==========================================================
*/

class UserScreen extends StatefulWidget {
  @override
  _UserScreenState createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  List<String> users = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchUsers(); // Fetch users when the screen initializes
  }

  // Fetches data from the API
  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
    });

    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      users = data.map((user) => user['name'] as String).toList();
    } else {
      // Handle error
    }

    setState(() {
      isLoading = false;
    });
  }

  // Adding a new feature to fetch users from a different API
  Future<void> fetchUsersFromAnotherSource() async {
    setState(() {
      isLoading = true;
    });

    final response = await http.get(Uri.parse('https://api.example.com/users'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      users = data.map((user) => user['name'] as String).toList();
    } else {
      // Handle error
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(users[index]),
              ),
            ),
    );
  }
}
