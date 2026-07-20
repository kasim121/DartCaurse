/*
 * INTERVIEW: Functions and Types
 *
 * Q: How do you declare a function in Dart?
 * A: returnType name(parameters) { body } — returnType can be void or omitted (dynamic legacy).
 *
 * Q: What is the Function type?
 * A: Function is the supertype of all function types. Prefer typed aliases:
 *    int Function(int, int) or typedef/math for clarity.
 *
 * Q: Are functions first-class?
 * A: Yes. Functions are objects — assign to variables, pass as args, return from functions.
 *
 * Q: Top-level vs methods?
 * A: Top-level functions live outside classes. Methods belong to a class/object.
 */

// Top-level function with explicit return type
int add(int a, int b) {
  return a + b;
}

// void = no meaningful return value
void greet(String name) {
  print('Hello, $name');
}

// Function type as a variable — typed signature is preferred over raw Function
int Function(int, int) operation = add;

void main() {
  print(add(3, 5));        // 8
  greet('Dart');           // Hello, Dart

  // Store and invoke via function variable
  print(operation(10, 20)); // 30
  operation = (a, b) => a * b;
  print(operation(4, 5));   // 20

  // Method call — function bound to an object
  final calc = Calculator();
  print(calc.multiply(3, 4)); // 12

  // Function as object — runtimeType shows closure or class
  print(add.runtimeType); // (int, int) => int
}

class Calculator {
  int multiply(int a, int b) => a * b;
}
