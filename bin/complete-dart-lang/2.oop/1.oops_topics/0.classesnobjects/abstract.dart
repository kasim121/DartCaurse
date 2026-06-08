//====================================================
// ABSTRACT CLASS
//====================================================

/*
What?
A class that cannot be instantiated directly.

Why?
To define a contract and common behavior for subclasses.

How?
Use the 'abstract' keyword.

Use Case:
Repository contracts in Clean Architecture.
*/

abstract class UserRepository {
  Future<List<String>> getUsers();
}