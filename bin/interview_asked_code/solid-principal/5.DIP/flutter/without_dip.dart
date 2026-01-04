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
