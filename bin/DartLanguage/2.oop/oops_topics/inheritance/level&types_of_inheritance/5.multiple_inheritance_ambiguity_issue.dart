/*

Dart avoids multiple inheritance to simplify its object model and eliminate ambiguity issues, such as the diamond problem.
The diamond problem arises when a class inherits from two parent classes that have methods with the same name, 
leading to confusion about which method to call. 
Instead of supporting direct multiple inheritance, 
Dart uses mixins to achieve similar functionality without these complications.

Why Dart Does Not Support Multiple Inheritance?
Avoid Ambiguity: Multiple inheritance introduces conflicts when two parent classes have methods or 
properties with the same name. Dart's single inheritance model avoids this ambiguity.

Example of Ambiguity in Multiple Inheritance (unsupported in Dart):
*/
class A {
  void greet() {
    print("Hello from A");
  }
}

class B {
  void greet() {
    print("Hello from B");
  }
}
/*
Each class definition can have at most one extends clause.
Try choosing one superclass and define your class to implement (or mix in) the others.

// Multiple inheritance (not allowed in Dart)


class C extends A, B {
  // Which `greet` method should be called? A's or B's?
}


*/
