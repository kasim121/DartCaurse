/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Without DIP in Flutter, UI or provider creates concrete API class inside.
Hard to replace with fake API for testing.
UI is tightly coupled to one implementation."
==========================================================
*/

/*

Flutter-Specific Example
Without DIP
A UserRepository depends directly on FirebaseDatabase.
*/
class FirebaseDatabase {
  void fetchData() {
    print("Fetching data from Firebase");
  }
}

class UserRepository {
  final FirebaseDatabase firebaseDatabase;

  UserRepository(this.firebaseDatabase);

  void getUserData() {
    firebaseDatabase.fetchData();
  }
}

void main() {
  final firebaseDatabase = FirebaseDatabase();
  final userRepository = UserRepository(firebaseDatabase);

  userRepository.getUserData();
}
