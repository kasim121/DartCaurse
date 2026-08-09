/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"With LSP in Flutter, any valid child implementation can replace parent type
and app flow still remains correct.

This keeps polymorphic widgets/services reliable.
I focus on behavior safety, not only class hierarchy syntax."
==========================================================
*/

/*

Without LSP (Liskov Substitution Principle) in Flutter
In this example, the Rectangle class is extended by the Square class, 
but the behavior of the Square class violates the expected behavior of the Rectangle class, 
which violates the Liskov Substitution Principle.

Here, we have a Shape widget that expects to work with a Rectangle widget, 
but if we use a Square widget, the behavior changes in an unexpected way.


*/

import 'package:flutter/material.dart';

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

// Shape widget that expects a Rectangle
class ShapeWidget extends StatelessWidget {
  final Rectangle shape;

  ShapeWidget({required this.shape});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('Area: ${shape.area()}'),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(title: Text('LSP Example')),
      body: ShapeWidget(shape: Square(5)), // Using Square instead of Rectangle
    ),
  ));
}
