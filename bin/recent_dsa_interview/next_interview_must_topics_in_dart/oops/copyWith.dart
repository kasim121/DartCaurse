/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"copyWith creates a new object from an old one.
I change only the fields I pass, other fields stay same.
Original object does not change.
It is useful for immutable models in Flutter state."
==========================================================
*/

// copyWith is a method that creates a new object by copying the
// existing object's properties and updating the specified properties,
// while leaving the original object unchanged.

class User {
  final String name;
  final int age;

  User(this.name, this.age);

  // copyWith
  User copyWith({
    String? name,
    int? age,
  }) {
    return User(
      name ?? this.name,
      age ?? this.age,
    );
  }
}

void main() {
  // ==================================================
  // WITHOUT copyWith
  // ==================================================

  final user1 = User("Rahul", 25);

  // We want a new User with age = 26.
  // We have to manually copy the existing properties.
  final user2 = User(
    user1.name,
    26,
  );

  print("WITHOUT copyWith:");
  print("user1 -> ${user1.name}, ${user1.age}");
  print("user2 -> ${user2.name}, ${user2.age}");

  // ==================================================
  // WITH copyWith
  // ==================================================

  final user3 = User("Rahul", 25);

  // Create a new User and change only the age.
  final user4 = user3.copyWith(age: 26);

  print("\nWITH copyWith:");
  print("user3 -> ${user3.name}, ${user3.age}");
  print("user4 -> ${user4.name}, ${user4.age}");
}