/*
 * INTERVIEW: Overloading vs Overriding in Dart
 *
 * Q: Does Dart support method overloading?
 * A: No. You cannot define two methods with the same name differing only
 *    by parameter types/count. Dart resolves by name + arity at compile time.
 *
 * Q: Workarounds for overloading?
 * A: Optional/named parameters, default values, different method names,
 *    or factory constructors with different signatures.
 *
 * Q: What is overriding?
 * A: Subclass provides its own implementation of a parent method.
 *    Mark with @override. Parent method can be abstract or concrete.
 *
 * Q: @override annotation purpose?
 * A: Documents intent and lets analyzer catch typos — if parent has no
 *    matching method, you get a compile-time warning/error.
 */

void main() {
  final calc = Calculator();

  // Dart uses optional/named params instead of overloading
  print('add(2, 3): ${calc.add(2, 3)}');
  print('add three: ${calc.addThree(1, 2, 3)}');

  final printer = ColorPrinter();
  printer.printMessage('Hello'); // overridden behavior
  printer.printMessage('World', prefix: '>>> '); // named param workaround
}

class Calculator {
  // No overloading — single method with optional params instead
  int add(int a, int b, [int c = 0]) => a + b + c;

  // Alternative: separate descriptive names
  int addThree(int a, int b, int c) => a + b + c;
}

class BasePrinter {
  void printMessage(String msg) {
    print('[Base] $msg');
  }
}

class ColorPrinter extends BasePrinter {
  @override
  void printMessage(String msg, {String prefix = '[Color] '}) {
    // Override — replaces parent behavior for this subclass
    print('$prefix$msg');
  }

  // Cannot do: void printMessage(int code) — COMPILE ERROR (same name conflict)
}

// Interview example: "overloading" via named constructors
class Point {
  Point(this.x, this.y);
  Point.origin() : x = 0, y = 0;
  Point.fromList(List<double> coords) : x = coords[0], y = coords[1];

  final double x;
  final double y;

  @override
  String toString() => '($x, $y)';
}
