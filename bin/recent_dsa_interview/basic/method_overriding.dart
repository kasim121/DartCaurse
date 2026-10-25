/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Overriding means child class gives its own version of parent method.

I mark it with @override.
Then when I call method on child object, child implementation runs.
This is runtime polymorphism.

Example: Animal.sound() prints general sound, Dog.sound() prints Bark.
If I have Animal a = Dog(); and call a.sound(), output is Bark.

Why useful: common parent API, different child behavior.
Flutter widgets and many classes use override a lot, like build(), createState().

I also clarify: overriding is not overloading.
Overriding changes parent method in child.
That clear difference shows stronger concepts."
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
