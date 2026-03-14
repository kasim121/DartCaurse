/*
MULTIPLE INHERITANCE (NOT SUPPORTED IN DART)

Multiple inheritance means a class inherits from more than one parent class.

Example (Not allowed in Dart):

class A {
  void showA() {
    print("A");
  }
}

class B {
  void showB() {
    print("B");
  }
}

class C extends A, B {} // ❌ Error: Dart does not support multiple inheritance


SOLUTION → MIXINS

Dart solves this problem using mixins.
Mixins allow a class to reuse functionality from multiple sources.
*/

class A {
  void showA() {
    print("A");
  }
}

mixin B {
  void showB() {
    print("B");
  }
}

class C extends A with B {}

void main() {
  C obj = C();

  obj.showA();
  obj.showB();
}