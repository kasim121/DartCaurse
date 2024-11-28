/*
Abstraction:

Purpose: 
Abstraction is about hiding the implementation details of a class and 
showing only the necessary interface (or essential features).

It allows us to define a blueprint for a class (abstract class), 
and forces the subclass to provide an implementation for certain methods.

In simple terms, abstraction is about hiding the complexity of the implementation and 
exposing only the relevant parts to the user.




Abstraction:
Abstraction simplifies the complexity of the system by showing only relevant details and hiding unnecessary ones.
It defines a clear interface while hiding the implementation details, 
allowing you to focus on what the system does rather than how it does it.
Abstraction is about defining the "what", while encapsulation is about defining the "how".
Example: Using a smartphone is an example of abstraction. 
You interact with the phone through simple touch gestures, 
but you don't need to understand the complex system inside that makes the phone work.





*/

// Abstract Logger class with an abstract method
abstract class Logger {
  // Abstract method - no implementation, it must be implemented by subclasses
  void log(String message);
}

// Concrete Logger for logging to the console
class ConsoleLogger extends Logger {
  // Implementing the abstract log method to print to the console
  @override
  void log(String message) {
    print("Console Log: $message");
  }
}

// Concrete Logger for logging to a file (simulation)
class FileLogger extends Logger {
  // Implementing the abstract log method to simulate writing to a file
  @override
  void log(String message) {
    // Simulate writing to a file (using print for simplicity)
    print("File Log: $message");
  }
}

void main() {
  // Create instances of concrete loggers
  Logger consoleLogger =
      ConsoleLogger(); // ConsoleLogger implements the log method
  Logger fileLogger = FileLogger(); // FileLogger implements the log method

  // Using abstraction to log messages
  // Even though ConsoleLogger and FileLogger have different internal implementations,
  // we only interact with the 'log' method without worrying about where the log is going.
  consoleLogger.log("This is a console log.");
  fileLogger.log("This is a file log.");
}
