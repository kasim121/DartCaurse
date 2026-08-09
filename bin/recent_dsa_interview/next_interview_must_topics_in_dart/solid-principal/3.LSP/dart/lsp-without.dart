/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Without LSP, subclass breaks expectations of parent class.

Classic example is Square extending Rectangle and changing width/height rules.
Code that trusts Rectangle behavior gets wrong area with Square.
So child cannot substitute parent safely.

LSP violation means inheritance looks correct in syntax,
but behavior contract is broken.
That is deeper than saying "child replaces parent"."
==========================================================
*/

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
// Rectangle class
class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double area() {
    return width * height;
  }

  void setWidth(double width) {
    this.width = width;
  }

  void setHeight(double height) {
    this.height = height;
  }
}

// Square class (inheriting Rectangle)
class Square extends Rectangle {
  Square(double side) : super(side, side);

  @override
  void setWidth(double side) {
    // In Square, setting width should also change the height
    width = side;
    height = side;
  }

  @override
  void setHeight(double side) {
    // In Square, setting height should also change the width
    height = side;
    width = side;
  }
}

void main() {
  Rectangle rectangle = Rectangle(4, 5);
  print('Rectangle area: ${rectangle.area()}'); // Rectangle area: 20

  // Substituting a Rectangle with a Square
  rectangle = Square(5); // A square with side length 5
  print('Square area: ${rectangle.area()}'); // Square area: 25

  // Setting width and height separately on the Square violates expected behavior
  rectangle.setWidth(10);
  print(
      'Square area after setWidth: ${rectangle.area()}'); // Square area after setWidth: 100
  print(
      'Height after setWidth: ${rectangle.height}'); // Height after setWidth: 100, which is incorrect for a square
}

/*

Why this violates LSP:
The Square class changes the behavior of the Rectangle class by modifying both dimensions whenever one is set.
Using a Square object in place of a Rectangle leads to incorrect and unexpected behavior.
The substitution of Square for Rectangle breaks the expectations set by the base class.

*/
