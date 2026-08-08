/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Overriding means the child class replaces a parent method.
We use @override.
When I call the method on child, child code runs.
I can still call parent code with super."
==========================================================
*/

class Animal {
  void sound() {
    print('Animal sound');
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print('Bark');
  }
}

void main() {
  Animal a = Dog();
  // input: Dog as Animal
  a.sound(); // output: Bark
}
