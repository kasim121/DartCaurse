/*
2. Multilevel Inheritance
A class inherits from another class, which in turn inherits from another class, forming a chain.

Use Case:
When inheritance involves multiple levels of abstraction, like a hierarchy of widgets or data models.
*/

class Grandparent {
  void greet() {
    print("Hello from Grandparent");
  }
}

class Parent extends Grandparent {
  void introduce() {
    print("Hello from Parent");
  }
}

class Child extends Parent {
  void sayHi() {
    print("Hello from Child");
  }
}

void main() {
  Child child = Child();
  child.greet(); // Access Grandparent method
  child.introduce(); // Access Parent method
  child.sayHi(); // Access Child method
}
