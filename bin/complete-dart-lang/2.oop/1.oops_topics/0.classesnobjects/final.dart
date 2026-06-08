//====================================================
// FINAL CLASS
//====================================================

/*
What?
A class that cannot be extended or implemented.

Why?
Prevents inheritance completely.

How?
Use 'final' keyword.

Use Case:
Security-sensitive internal classes.
*/

final class DatabaseService {
  void connect() {
    print('Connected');
  }
}