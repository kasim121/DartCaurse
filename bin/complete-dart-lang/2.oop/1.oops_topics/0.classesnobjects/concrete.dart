//====================================================
// CONCRETE CLASS
//====================================================

/*
What?
A fully implemented class.

Why?
Provides actual implementation of an abstract class.

How?
Extend or implement an abstract class and implement all methods.

Use Case:
Repository implementations.
*/

abstract class UserRepository {
  Future<List<String>> getUsers();
}

class UserRepositoryImpl extends UserRepository {
  @override
  Future<List<String>> getUsers() async {
    return ['Kasim', 'Ali'];
  }
}