/*
factory constructor
A factory constructor in Dart is a special type of constructor that allows you to control how objects of a class are created. 
Instead of always creating a new instance, it can return an existing instance, 
a cached object, or even an instance of a subclass.

Singleton Pattern
A Singleton ensures there is only one instance of a class throughout the app lifecycle. 
This is useful for services like network clients, databases, or logging.
*/

class DatabaseService {
  static final DatabaseService _instance = DatabaseService._internal();

  // Private constructor
  DatabaseService._internal();

  // Factory constructor
  factory DatabaseService() {
    return _instance;
  }

  void query(String sql) {
    print("Executing query: $sql");
  }
}

void main() {
  var db1 = DatabaseService();
  var db2 = DatabaseService();

  print(db1 == db2); // true, both are the same instance

  db1.query("SELECT * FROM users");
}
