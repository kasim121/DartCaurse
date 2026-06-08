//====================================================
// MIXIN CLASS
//====================================================

/*
What?
Reusable functionality shared across classes.

Why?
Avoid code duplication.

How?
Use 'mixin' keyword and apply with 'with'.

Use Case:
Logging, Analytics, Validation.
*/

mixin LoggerMixin {
  void log(String message) {
    print(message);
  }
}

class UserService with LoggerMixin {}