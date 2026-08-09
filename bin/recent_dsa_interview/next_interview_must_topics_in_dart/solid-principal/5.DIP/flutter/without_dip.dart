/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without DIP in Flutter, widget/provider creates concrete API class inside itself.
Then UI is stuck to one implementation.
Testing with mock API becomes difficult.

I explain this as architecture smell common in rushed screens."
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
