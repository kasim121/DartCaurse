//====================================================
// INTERFACE CLASS
//====================================================

/*
What?
A class used as an interface contract.

Why?
Forces classes to implement required methods.

How?
Use 'interface class' keyword.

Use Case:
Services, repositories, APIs.
*/

interface class Logger {
  void log(String message) {}
}

class ConsoleLogger implements Logger {
  @override
  void log(String message) {
    print(message);
  }
}