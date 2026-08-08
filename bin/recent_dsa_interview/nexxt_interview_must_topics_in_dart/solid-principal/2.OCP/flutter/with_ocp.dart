/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"With OCP in Flutter, I use abstraction and separate classes.
To add new behavior, I add new class.
Old UI or old logic stays closed for modification."
==========================================================
*/

/*
abstract class UserFetcher {
  Future<List<String>> fetchUsers();
}

--------------------------------------------------------------------------------
import 'dart:convert';
import 'package:http/http.dart' as http;

class DefaultUserFetcher implements UserFetcher {
  @override
  Future<List<String>> fetchUsers() async {
    final response =
        await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((user) => user['name'] as String).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
--------------------------------------------------------------------------------
class AnotherUserFetcher implements UserFetcher {
  @override
  Future<List<String>> fetchUsers() async {
    final response =
        await http.get(Uri.parse('https://api.example.com/users'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((user) => user['name'] as String).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
--------------------------------------------------------------------------------
import 'package:flutter/material.dart';
import 'user_fetcher.dart';

class UserScreen extends StatefulWidget {
  final UserFetcher userFetcher;

  UserScreen({required this.userFetcher});

  @override
  _UserScreenState createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  List<String> users = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
    });

    try {
      users = await widget.userFetcher.fetchUsers();
    } catch (e) {
      // Handle error
    } finally {
      setState(() {
        isLoading = false;
      });
    }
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
}*/
