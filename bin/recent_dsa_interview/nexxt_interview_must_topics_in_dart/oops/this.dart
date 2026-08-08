/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"this means the current object.
I use this.name when parameter name and field name are same.
In constructors, this.name is a short way to assign fields."
==========================================================
*/

class User {
  String name;
  int age;

  User(this.name, this.age);

  void show() {
    print('I am $name'); // same as this.name
  }
}

void main() {
  // input: name and age
  final u = User('Kasim', 29);
  u.show(); // output: I am Kasim
}
