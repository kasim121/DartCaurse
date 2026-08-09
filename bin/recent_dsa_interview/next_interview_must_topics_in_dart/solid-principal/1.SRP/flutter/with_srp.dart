/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With SRP in Flutter, I separate concerns.

UI widget shows state and user actions.
Repository or API service handles network.
Maybe a mapper handles parsing.

Then I can change API implementation with less UI rewrite.
Also widget tests and service tests become cleaner.

So SRP in Flutter is not only theory.
It is about keeping UI and business/data logic separated for long-term maintenance."
==========================================================
*/

/*import 'dart:convert';
import 'package:http/http.dart' as http;

class UserService {
  // Fetches user data from the API
  Future<List<String>> fetchUsers() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      // Parse the API response into a list of user names
      final data = jsonDecode(response.body) as List;
      return data.map((user) => user['name'] as String).toList();
    } else {
      // Throw an error if the API call fails
      throw Exception('Failed to load users');
    }
  }
}


import 'package:flutter/material.dart';
import 'user_service.dart';

class UserScreen extends StatefulWidget {
  @override
  _UserScreenState createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final UserService _userService = UserService(); // Instance of service class
  List<String> users = []; // Stores the list of user names
  bool isLoading = false; // Tracks if data is being fetched

  @override
  void initState() {
    super.initState();
    fetchUsers(); // Fetch users when the screen initializes
  }

  // Fetches user data using the service and updates the UI state
  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true; // Show loading indicator
    });

    try {
      users = await _userService.fetchUsers(); // Fetch data from the service
    } catch (e) {
      // Handle errors (e.g., show a snackbar or log the error)
    } finally {
      setState(() {
        isLoading = false; // Hide loading indicator
      });
    }
  }

  // Builds the UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")), // App bar with title
      body: isLoading
          ? Center(child: CircularProgressIndicator()) // Show loader if fetching
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(users[index]), // Display user names
              ),
            ),
    );
  }
}







Why this follows SRP
The UI class focuses only on UI rendering and state management.
The UserService handles API logic separately, making it easier to test or modify independently.
The structure is modular and promotes code reuse.
Key Benefits of the SRP Example
Separation of Concerns: Each class handles a distinct responsibility.
Reusability: The UserService can be used elsewhere without modifying the UI.
Testability: Both the service and UI can be tested independently, reducing bugs.






*/