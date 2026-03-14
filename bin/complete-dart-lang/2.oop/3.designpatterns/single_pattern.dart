/*
Singleton Pattern

Singleton ensures that a class has only one instance
and provides a global access point to it.
*/

class Logger {

  // Private constructor prevents object creation from outside
  Logger._internal();

  // Single static instance of the class
  static final Logger instance = Logger._internal();

  /*
  Factory constructor

  If we uncomment this, we can create objects using:
  Logger()

  but it will always return the same instance.
  */
  // factory Logger() {
  //   return instance;
  // }
}

void main() {

  /*
  Accessing Singleton WITHOUT factory
  We access the instance using the static variable
  */
  var obj1 = Logger.instance;
  var obj2 = Logger.instance;

  print(identical(obj1, obj2)); // true


  /*
  Accessing Singleton WITH factory (if factory constructor is enabled)

  var obj1 = Logger();
  var obj2 = Logger();

  print(identical(obj1, obj2)); // true
  */

}