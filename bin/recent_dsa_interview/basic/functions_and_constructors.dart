/*
==========================================================
SPEAKING ANSWER

WHAT IS A FUNCTION
A function is a named block of code that we can call.
It can take parameters and return a value.

WHAT IS A CONSTRUCTOR
A constructor creates an object and sets its fields.
const constructor means the object can be created
at compile time if all values are const.

Interview:
"The function holds the logic.
The constructor creates the object that uses that logic."
==========================================================
*/

double rectangleArea(double width, double height) => width * height;

class Rectangle {
  final double width;
  final double height;

  const Rectangle({required this.width, required this.height});

  double get area => rectangleArea(width, height);
}

void main() {
  const rectangle = Rectangle(width: 4, height: 2.5);
  print(rectangle.area);
}
