//Polymorphism = Same method, different behavior.
// Polymorphism means one method can behave differently for different objects.
// It allows a parent class method to be used in child classes, but each child class can give it its own behavior.

//why
//Polymorphism is important because it adds flexibility.
class Animal {
  void sound() {
    print("Animal makes a sound");
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print("Dog barks");
  }
}

class Cat extends Animal {
  @override
  void sound() {
    print("Cat meows");
  }
}

void main() {
  // Dog and Cat are both Animals, but they have different sounds
  Animal animal1 = Dog();
  animal1.sound(); // Output: Dog barks

  Animal animal2 = Cat();
  animal2.sound(); // Output: Cat meows
}
