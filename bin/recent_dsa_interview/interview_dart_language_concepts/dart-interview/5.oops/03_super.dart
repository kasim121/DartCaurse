/*
 * INTERVIEW: super Keyword
 *
 * Q: What does super do in Dart?
 * A: Refers to the parent class. Used to call super constructors,
 *    access overridden fields, or invoke parent methods.
 *
 * Q: What is super constructor call?
 * A: First line in subclass constructor: super(args) or super.named(args).
 *    Shorthand: Child(super.field) passes param directly to parent.
 *
 * Q: super.method() vs this.method()?
 * A: super.method() calls the PARENT implementation (skip override).
 *    this.method() calls the current class method (may be overridden).
 *
 * Q: What is super in initializer list?
 * A: super(args) can appear in : super(...) before the body, often
 *    combined with field initialization.
 */

void main() {
  final dog = Dog('Buddy', 3);
  print(dog.describe()); // Buddy barks loudly
  print('Age from parent getter: ${dog.age}');

  final emp = Employee('Alice', department: 'Engineering');
  print(emp.greet()); // Hello, I'm Alice from Engineering
}

class Animal {
  Animal(this.name, this.age);

  final String name;
  final int age;

  String sound() => 'some sound';

  String describe() => '$name makes ${sound()}';
}

class Dog extends Animal {
  // super.field shorthand — passes name & age to Animal constructor
  Dog(super.name, super.age);

  @override
  String sound() => 'woof';

  @override
  String describe() {
    // super.method() — call parent version, then extend
    return '${super.describe()} loudly';
  }
}

class Person {
  Person(this.name);
  final String name;

  String greet() => "Hello, I'm $name";
}

class Employee extends Person {
  // super.name in parameter list + initializer for own field
  Employee(super.name, {required this.department});

  final String department;

  @override
  String greet() {
    // super.greet() reuses parent logic
    return "${super.greet()} from $department";
  }
}
