/*
Abstract Methods
Definition: An abstract method is a method that is declared in an abstract class without a body (implementation).
Purpose: The purpose of an abstract method is to define a contract that must be followed by subclasses. It sets expectations for the subclasses about which methods they should implement.
Cannot be used directly: You cannot call an abstract method directly because it doesn’t have an implementation.
Enforced in subclasses: Any class that extends the abstract class must provide an implementation for that abstract method.
*/

abstract class Shape {
  double calculateArea(); // Abstract method
}

class Circle extends Shape {
  final double radius;

  Circle(this.radius);

  @override
  double calculateArea() {
    return 3.14 * radius * radius; // Circle area formula: πr²
  }
}

class Rectangle extends Shape {
  final double radius, height;

  Rectangle(this.radius, this.height);

  @override
  double calculateArea() {
    return 3.14 * radius * height; // Custom formula: πr*h
  }
}

void main() {
  Shape circle = Circle(5); // Create a Circle object with radius 5
  Shape rectangle =
      Rectangle(5, 6); // Create a Rectangle object with radius 5 and height 6

  print("Circle area: ${circle.calculateArea()}"); // Output: Circle area: 78.5
  print(
      "Rectangle area: ${rectangle.calculateArea()}"); // Output: Rectangle area: 93.5
}
