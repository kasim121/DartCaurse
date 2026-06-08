//====================================================
// ABSTRACT INTERFACE CLASS
//====================================================

/*
What?
Combination of Abstract and Interface.

Why?
Defines a contract without allowing object creation.

How?
Use 'abstract interface class'.

Use Case:
Authentication services, repositories.
*/

abstract interface class AuthService {
  Future<void> login();
}