/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Equatable means two objects are equal when their values are equal,
not only when they are the same instance.

In Dart we override == and hashCode.
The Equatable package makes this shorter."
==========================================================
*/

class User {
  final String name;
  final int age;

  User(this.name, this.age);

  @override
  bool operator ==(Object other) {
    return other is User && other.name == name && other.age == age;
  }

  @override
  int get hashCode => Object.hash(name, age);
}

void main() {
  final a = User('Kasim', 29);
  final b = User('Kasim', 29);
  // input: two users with same values
  print(a == b); // output: true
  print(identical(a, b)); // output: false
}
