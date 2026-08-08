/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"With DIP in Flutter, UI depends on abstract repository or service.
I inject real API in app, fake API in test.
High-level code does not care about concrete class."
==========================================================
*/

/*
With DIP
Introduce an abstraction IDatabase.
*/
// Abstraction
abstract class IDatabase {
  void fetchData();
}

// Low-level module: FirebaseDatabase
class FirebaseDatabase implements IDatabase {
  @override
  void fetchData() {
    print("Fetching data from Firebase");
  }
}

// Low-level module: LocalDatabase
class LocalDatabase implements IDatabase {
  @override
  void fetchData() {
    print("Fetching data from Local Database");
  }
}

// High-level module
class UserRepository {
  final IDatabase database;

  UserRepository(this.database);

  void getUserData() {
    database.fetchData();
  }
}

void main() {
  final firebaseDatabase = FirebaseDatabase();
  final localDatabase = LocalDatabase();

  final userRepositoryWithFirebase = UserRepository(firebaseDatabase);
  userRepositoryWithFirebase.getUserData(); // Fetching data from Firebase

  final userRepositoryWithLocal = UserRepository(localDatabase);
  userRepositoryWithLocal.getUserData(); // Fetching data from Local Database
}
/*
Benefits of Using DIP in Flutter
Loosely Coupled Code: High-level modules are not tied to low-level implementations.
Flexibility: Changing implementations (e.g., switching from Firebase to a local database) is easy.
Testability: Mocks or stubs can be used to test high-level modules without depending on concrete implementations.
Scalability: Adding new functionality becomes easier, as it only requires implementing the abstraction.
By following DIP, your Flutter application becomes more modular, maintainable, and scalable.
*/