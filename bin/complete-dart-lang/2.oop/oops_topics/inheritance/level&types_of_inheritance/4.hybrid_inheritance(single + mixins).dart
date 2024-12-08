/*
Hybrid Inheritance (Single Inheritance + Mixins)
Definition: Combine single inheritance with mixins to create a hybrid structure.
*/
class Parent {
  void showMessage() {
    print("This is Parent");
  }
}

mixin Logger {
  void log(String message) {
    print("Log: $message");
  }
}

class Child extends Parent with Logger {}

void main() {
  Child child = Child();
  child.showMessage(); // Output: This is Parent
  child.log("Child logged in"); // Output: Log: Child logged in
}
