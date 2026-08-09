import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without SRP in Flutter, one screen does everything:
UI rendering, API call, JSON parsing, and error handling together.

Then any small backend change forces me to edit UI class.
Widget becomes large, hard to read, hard to test.

I tell interviewer this is common beginner structure,
and I explain why it becomes painful as feature grows."
==========================================================
*/

class UserScreen extends StatefulWidget {
  @override
  _UserScreenState createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  List<String> users = []; // Stores the list of user names fetched from the API
  bool isLoading = false; // Tracks if the API call is in progress

  @override
  void initState() {
    super.initState();
    fetchUsers(); // Fetch users when the screen is initialized
  }

  // Fetches data from the API and updates the UI
  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true; // Show loading indicator
    });

    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      // Parse the response if successful
      final data = jsonDecode(response.body) as List;
      users = data.map((user) => user['name'] as String).toList();
    } else {
      // Handle error (currently doing nothing)
    }

    setState(() {
      isLoading = false; // Hide loading indicator
    });
  }

  // Builds the UI to display the list of users or a loading spinner
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")), // App bar with title
      body: isLoading
          ? Center(
              child:
                  CircularProgressIndicator()) // Show loader if fetching data
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(users[index]), // Display user names
              ),
            ),
    );
  }
}
/*
Why this violates SRP
API Logic is Mixed with UI:

The fetchUsers method combines API fetching and updating the UI state (setState).
Any changes in the API logic require modifying this file, which can introduce bugs or make testing harder.
Difficult to Reuse Logic:

The fetching logic cannot be reused elsewhere because it's tightly coupled with UI updates.
Harder to Test:

Testing UI logic and API logic requires running the entire UI, making unit testing challenging.
*/