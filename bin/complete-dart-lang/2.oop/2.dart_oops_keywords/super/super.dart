/*
class Animal {
  String name;

  // Parent class constructor
  Animal(this.name);

  void speak() {
    print("Animal is speaking");
  }
}

class Dog extends Animal {
  // Child class constructor
  Dog(String name) : super(name);  // Calls the parent class constructor

  @override
  void speak() {
    print("$name says Woof!");
  }
}

void main() {
  var dog = Dog("Buddy");
  dog.speak();  // Output: Buddy says Woof!
}

*/

class Animal {
  String name;

  // Parent class constructor
  Animal(this.name);

  void speak() {
    print("Animal is speaking");
  }
}

class Dog extends Animal {
  // Child class constructor
  Dog(String name) : super(name); // Calls the parent class constructor

  @override
  void speak() {
    print("$name says Woof!");
  }
}

void main() {
  var dog = Dog("Buddy");
  dog.speak(); // Output: Buddy says Woof!
}
