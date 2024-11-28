//Method Overriding (Runtime Polymorphism)
/*
Method overriding is when a subclass provides a specific implementation of a method that 
is already defined in its superclass. 
The method signature must be the same in both the subclass and the superclass.
*/
// Base class Animal
class Animal {
  // Method to be overridden
  void makeSound() {
    print("Some generic animal sound");
  }
}

// Subclass Dog
class Dog extends Animal {
  @override
  void makeSound() {
    print("Woof! Woof!");
  }
}

// Subclass Cat
class Cat extends Animal {
  @override
  void makeSound() {
    print("Meow! Meow!");
  }
}

void main() {
  Animal myDog = Dog();
  Animal myCat = Cat();

  // Calls overridden methods
  myDog.makeSound(); // Output: Woof! Woof!
  myCat.makeSound(); // Output: Meow! Meow!
}
/*
Overloading allows multiple methods with the same name but different parameters 
(simulated using optional parameters in Dart).

Overriding allows a subclass to provide its own implementation of a method already defined in its superclass.
*/