/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"this means current object instance.

When constructor parameter name and field name are same, I use this.name to assign correctly.
Without this, it is confusing which name is field and which is parameter.
Inside methods, this also means the same current object, though in Dart I can often write name directly.

I also see this in redirecting constructors or when I pass current object somewhere.

In interview I do not stop at "this is current object".
I explain the common constructor case, why it avoids naming conflict,
and that it makes object initialization clear and safe."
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
