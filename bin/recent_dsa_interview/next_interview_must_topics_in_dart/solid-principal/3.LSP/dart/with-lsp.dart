/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With LSP, subclass remains behavior-safe under parent type.

If function accepts parent type, I should be able to pass child
without surprising broken results.
I design hierarchy carefully, or I avoid wrong inheritance and use better abstraction.

In interview I say: inheritance is not only reuse,
it is also a promise of behavior.
LSP protects that promise."
==========================================================
*/

/*

Why this violates LSP:
The Square class changes the behavior of the Rectangle class by modifying both dimensions whenever one is set.
Using a Square object in place of a Rectangle leads to incorrect and unexpected behavior.
The substitution of Square for Rectangle breaks the expectations set by the base class.


*/

abstract class Shape {
  double getArea();
}

class Rectangle implements Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double getArea() => width * height;
}

class Square implements Shape {
  double side;

  Square(this.side);

  @override
  double getArea() => side * side;
}

void main() {
  Shape rectangle = Rectangle(4, 5);
  print("Rectangle Area: ${rectangle.getArea()}"); // Output: 20

  Shape square = Square(4);
  print("Square Area: ${square.getArea()}"); // Output: 16
}


/*

Why this follows LSP:
Both Rectangle and Square implement the Shape interface and provide their specific implementations for getArea.
The Shape abstraction ensures that both classes can be used interchangeably without breaking the behavior.
No overridden methods in Square conflict with the expected behavior of Rectangle.
Advantages of Following LSP
Interchangeability: Subclasses can replace base classes without issues, making the code more flexible.
Predictability: The behavior of the application remains consistent regardless of the subclass used.
Reduced Bugs: Prevents unexpected behavior caused by inappropriate subclassing.
Violations of LSP:
Modifying inherited methods to behave differently in a way that breaks the base class's expectations.
Introducing preconditions or postconditions in the subclass that do not exist in the base class.
Summary
Without LSP: Subclasses like Square override methods in ways that break the expectations of the base class, leading to unpredictable behavior.
With LSP: Subclasses follow the contract of the base class or interface, ensuring consistent and expected behavior.
By following LSP, we make our systems flexible, predictable, and easier to extend or modify without breaking existing functionality.









*/
