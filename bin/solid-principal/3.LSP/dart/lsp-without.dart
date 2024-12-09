/*
The Liskov Substitution Principle (LSP) is the third principle in the SOLID principles. It states:

"Objects of a superclass should be replaceable with objects of its subclasses without altering the correctness of the program."

Key Idea:
If a class B is a subclass of class A, then instances of B should behave like instances of A when used in place of A. 
The derived class must not violate the expectations set by the base class.

Real-World Scenario
Let's take an example of a shape-drawing application where we need to calculate the area of different shapes.

Without LSP (Violating LSP)
In this example, a Rectangle class has a method to calculate the area. 
A Square class inherits from Rectangle but overrides the methods to maintain square-specific logic. 
This leads to incorrect behavior when used polymorphically.

*/
class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double getArea() => width * height;

  void setWidth(double width) {
    this.width = width;
  }

  void setHeight(double height) {
    this.height = height;
  }
}

class Square extends Rectangle {
  Square(double side) : super(side, side);

  @override
  void setWidth(double width) {
    this.width = width;
    this.height = width; // Keep the sides equal for a square
  }

  @override
  void setHeight(double height) {
    this.height = height;
    this.width = height; // Keep the sides equal for a square
  }
}

void main() {
  Rectangle rectangle = Rectangle(4, 5);
  print("Rectangle Area: ${rectangle.getArea()}"); // Output: 20

  Rectangle square = Square(4);
  square.setWidth(5); // Should set width to 5, but also sets height to 5
  print("Square Area: ${square.getArea()}"); // Output: 25 (expected behavior)
}
/*

Why this violates LSP:
The Square class changes the behavior of the Rectangle class by modifying both dimensions whenever one is set.
Using a Square object in place of a Rectangle leads to incorrect and unexpected behavior.
The substitution of Square for Rectangle breaks the expectations set by the base class.

*/
