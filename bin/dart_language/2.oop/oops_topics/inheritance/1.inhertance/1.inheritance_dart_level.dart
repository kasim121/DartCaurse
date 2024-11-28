/*
Inheritance in Dart allows one class (child class or subclass) to derive properties and
methods from another class (parent class or superclass).
Complete inheritance involves inheriting both variables (fields) and 
methods (functions) from a parent class, allowing the child class to reuse or override these features as needed.
*/

/*
Key Features of Inheritance in Dart
Access to Parent Class Members: A child class inherits all non-private fields and methods of the parent class.
Override Parent Methods: A child class can provide its own implementation of a parent method using the @override annotation.
super Keyword: Access parent class methods or constructors in the child class.
Code Reusability: Promotes DRY (Don't Repeat Yourself) principles by reusing common logic.
Private Members: Members prefixed with _ are private to their library and cannot be accessed in the child class outside of the parent class's file.
*/

// Base class (Parent)
class Shape {
  String name;

  Shape(this.name);

  // Method to calculate area
  double calculateArea() {
    return 0.0; // Default implementation
  }

  // Method to calculate perimeter
  double calculatePerimeter() {
    return 0.0; // Default implementation
  }

  void displayShapeInfo() {
    print('Shape: $name');
  }
}

// Child class (Circle)
class Circle extends Shape {
  final double radius;

  Circle(this.radius) : super('Circle');

  @override
  double calculateArea() {
    return 3.14 * radius * radius; // Formula: πr²
  }

  @override
  double calculatePerimeter() {
    return 2 * 3.14 * radius; // Formula: 2πr
  }
}

// Child class (Rectangle)
class Rectangle extends Shape {
  final double width, height;

  Rectangle(this.width, this.height) : super('Rectangle');

  @override
  double calculateArea() {
    return width * height; // Formula: width * height
  }

  @override
  double calculatePerimeter() {
    return 2 * (width + height); // Formula: 2(width + height)
  }
}

void main() {
  // Using Circle
  Circle circle = Circle(7);
  circle.displayShapeInfo();
  print('Area: ${circle.calculateArea()}');
  print('Perimeter: ${circle.calculatePerimeter()}');

  print('\n');

  // Using Rectangle
  Rectangle rectangle = Rectangle(5, 10);
  rectangle.displayShapeInfo();
  print('Area: ${rectangle.calculateArea()}');
  print('Perimeter: ${rectangle.calculatePerimeter()}');
}
