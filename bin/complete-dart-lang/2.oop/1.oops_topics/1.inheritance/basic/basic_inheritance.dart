/*
Inheritance is the procedure by which one child class object  acquires all the properties and behavior of the parent class.
Inheritance is used to reuse the code.

*/
// Parent class
class Animal {
  void eat() {
    print("This animal is eating.");
  }

  void sleep() {
    print("This animal is sleeping.");
  }
}

// Child class
class Dog extends Animal {
  void bark() {
    print("The dog is barking.");
  }
}

void main() {
  // Create an instance of Dog
  Dog myDog = Dog();

  // Access methods from the parent class
  myDog.eat();
  myDog.sleep();

  // Access method from the child class
  myDog.bark();
}
