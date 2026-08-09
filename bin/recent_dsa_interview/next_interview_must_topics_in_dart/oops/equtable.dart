/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Equality in Dart by default is reference equality for objects.
Two User objects with same data can still be not equal if they are different instances.

But in Flutter state and testing, I usually care about value equality.
If name and age are same, objects should be equal.

I can override == and hashCode manually.
Equatable package makes this shorter and safer.
It is very common in research/bloc/state classes.

Without correct equality, UI may not rebuild properly, or set/map behavior becomes wrong.
So I explain problem of default ==, value equality need, and Equatable benefit with real Flutter state example."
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
