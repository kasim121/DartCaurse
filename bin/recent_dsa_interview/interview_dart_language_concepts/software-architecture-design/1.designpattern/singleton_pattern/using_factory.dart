/*
Singleton Pattern is used to ensure that only one instance of a class exists and that instance is globally accessible.

when there is a need to coordinate actions across the application (e.g., logging,
database connections, configuration settings).
When the application requires a global point of access to a resource, and you want to control the resource's access.
*/

class SingletonLogger {
  static final SingletonLogger _instance = SingletonLogger._internal();

  SingletonLogger._internal(); // private constructor

  factory SingletonLogger() {
    //factory
    return _instance; // Returns the same instance
  }

  void log(String message) {
    final time = DateTime.now().toString();
    print("time [$time] Log: $message");
  }
}
