/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Without LSP in Flutter, subclass changes expected behavior.
Parent says one thing, child does another.
Then reusable widget or logic can fail when I pass child type."
==========================================================
*/

/*

--------------------------------------------------------------------------------
abstract class Shape {
  double area();
  Widget display();
}
--------------------------------------------------------------------------------
class Rectangle implements Shape {
  double width;
  double height;

  Rectangle(this.width, this.height);

  @override
  double area() {
    return width * height;
  }

  @override
  Widget display() {
    return Text('Rectangle Area: ${area()}');
  }
}
--------------------------------------------------------------------------------
class Square implements Shape {
  double side;

  Square(this.side);

  @override
  double area() {
    return side * side;
  }

  @override
  Widget display() {
    return Text('Square Area: ${area()}');
  }
}
--------------------------------------------------------------------------------
class ShapeWidget extends StatelessWidget {
  final Shape shape;

  ShapeWidget({required this.shape});

  @override
  Widget build(BuildContext context) {
    return Center(child: shape.display()); // Correctly displays area based on shape type
  }
}
--------------------------------------------------------------------------------
void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('LSP Example')),
      body: ShapeWidget(shape: Square(5)), // Now using either Square or Rectangle
    ),
  ));
}
--------------------------------------------------------------------------------


Key Benefits of Following LSP in Flutter:
Flexibility: You can pass either a Rectangle or Square to the ShapeWidget without worrying about inconsistent behavior.
Code Maintainability: By adhering to LSP, new shapes or modifications can be added without breaking existing functionality.
Better Design: The system is more extensible. For example, adding a Circle class would be easy without affecting the existing code.
This approach adheres to the Liskov Substitution Principle, as we are ensuring that derived classes (like Square) can be substituted wherever the base class (Shape) is used without altering the expected behavior.



*/
