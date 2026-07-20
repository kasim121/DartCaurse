/*
 * INTERVIEW: Constructors — Default, Named, Factory, Redirecting, Initializer
 *
 * Q: What is the default constructor?
 * A: ClassName(args) — if you define no constructor, Dart provides an
 *    implicit unnamed one. Once you add any constructor, implicit is gone.
 *
 * Q: Named constructor?
 * A: ClassName.identifier(args) — multiple ways to construct one class.
 *    Example: Point.origin(), File.fromUri(uri).
 *
 * Q: Factory constructor?
 * A: factory ClassName(...) — may return cached instance, subtype, or
 *    computed object. Cannot use this. in body; use return instead.
 *
 * Q: Redirecting constructor?
 * A: ClassName.x(args) : this(otherArgs) — delegates to another
 *    constructor in the same class.
 *
 * Q: Initializer list?
 * A: : field = value, super(args) before body. Required for final fields
 *    computed from params, assert checks, and super calls.
 */

import 'dart:math' show sqrt;

void main() {
  // Default / generative constructor
  final p1 = Point(3, 4);
  print('Point: $p1, distance: ${p1.distanceFromOrigin.toStringAsFixed(2)}');

  // Named constructor
  final origin = Point.origin();
  print('Origin: $origin');

  // Redirecting constructor
  final unit = Point.unit();
  print('Unit: $unit');

  // Factory — may return cached instance
  final logger1 = Logger('app');
  final logger2 = Logger('app');
  print('Same logger instance? ${identical(logger1, logger2)}'); // true

  // Factory returning subtype
  final shape = Shape.circle(5);
  print('Circle area: ${shape.area.toStringAsFixed(2)}');

  // Initializer list with assert
  final user = User(name: 'Alice', age: 25);
  print('User: ${user.name}, age ${user.age}');
}

class Point {
  // Generative constructor with initializer list
  Point(this.x, this.y) : distanceFromOrigin = sqrt(x * x + y * y);

  // Named constructor
  Point.origin() : x = 0, y = 0, distanceFromOrigin = 0;

  // Redirecting constructor → calls Point(1, 1)
  Point.unit() : this(1, 1);

  final double x;
  final double y;
  final double distanceFromOrigin;

  @override
  String toString() => '($x, $y)';
}

class Logger {
  // Factory constructor — returns cached instance
  factory Logger(String name) {
    return _cache.putIfAbsent(name, () => Logger._internal(name));
  }

  Logger._internal(this.name);

  final String name;
  static final _cache = <String, Logger>{};
}

// Factory returning subtype (common pattern)
abstract class Shape {
  factory Shape.circle(double radius) = Circle;
  factory Shape.rectangle(double w, double h) = Rectangle;

  double get area;
}

class Circle implements Shape {
  Circle(this.radius);
  final double radius;

  @override
  double get area => 3.14159 * radius * radius;
}

class Rectangle implements Shape {
  Rectangle(this.width, this.height);
  final double width;
  final double height;

  @override
  double get area => width * height;
}

class User {
  User({required this.name, required int age})
      : assert(age >= 0, 'Age cannot be negative'),
        age = age;

  final String name;
  final int age;
}
