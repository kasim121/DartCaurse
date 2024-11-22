abstract class Shape {
  // Concrete method — performs a common calculation for rectangles
  double calculatePerimeter(double length, double width) {
    return 2 * (length + width); // Calculation for rectangle's perimeter
  }

  // Concrete method for area of a rectangle
  double calculateRectangleArea(double length, double width) {
    return length * width; // Area of rectangle (length * width)
  }

  // Concrete method for area of a circle
  double calculateCircleArea(double radius) {
    return 3.14 * radius * radius; // Area of circle (π * r^2)
  }
}

class Rectangle extends Shape {
  final double length, width;

  Rectangle(this.length, this.width);
}

class Circle extends Shape {
  final double radius;

  Circle(this.radius);
}

void main() {
  // Rectangle object
  Rectangle rectangle = Rectangle(5, 10);
  print(
      "Rectangle Area: ${rectangle.calculateRectangleArea(rectangle.length, rectangle.width)}"); // 50
  print(
      "Rectangle Perimeter: ${rectangle.calculatePerimeter(rectangle.length, rectangle.width)}"); // 30

  // Circle object
  Circle circle = Circle(7);
  print("Circle Area: ${circle.calculateCircleArea(circle.radius)}"); // 153.86
}
//Correct! If you have concrete methods (methods with a body) in an abstract class, 
//you cannot call or use those methods via an interface because Dart doesn't support mixing concrete methods directly into interfaces.
/*
Key Points:
Interface in Dart is essentially any class (abstract or not), but when you treat a class as an interface, 
you're essentially treating it as a contract that doesn't include implementation details. 
In other words, you only define abstract methods in an interface (or a class that's being treated as an interface), 
and any implementing class must provide its own implementation of those methods.

Concrete methods in an abstract class can be inherited, but the interface itself cannot contain concrete implementations. 
You cannot use concrete methods when you're using an interface directly unless you use a class that provides those methods and extends it.
*/