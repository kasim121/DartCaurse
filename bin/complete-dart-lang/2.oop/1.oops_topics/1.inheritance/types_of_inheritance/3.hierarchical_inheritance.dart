//3. Hierarchical Inheritance
//Multiple child classes inherit from a single parent class.
class Animal {
  void eat() {
    print("Animal eats");
  }
}

class Dog extends Animal {}

class Cat extends Animal {}

void main() {
  Dog d = Dog();
  Cat c = Cat();

  d.eat();
  c.eat();
}