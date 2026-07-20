/*
 * INTERVIEW: Mixins — mixin, with, on
 *
 * Q: What is a mixin in Dart?
 * A: Reusable bundle of methods/fields mixed into a class via with.
 *    Enables multiple inheritance of BEHAVIOR without inheritance chains.
 *
 * Q: mixin vs extends?
 * A: extends = is-a, single parent. with = adds capabilities from mixins.
 *    A class can extend one class and mix in many mixins.
 *
 * Q: What is the on clause?
 * A: mixin X on Y — restricts mixin to classes that extend/implement Y.
 *    Allows the mixin to call super or use members from Y safely.
 *
 * Q: Can mixins have constructors?
 * A: No. Mixins cannot declare constructors. Use on to access parent state.
 */

void main() {
  final duck = Duck();
  duck.walk();
  duck.swim();
  duck.fly();
  print('Duck legs: ${duck.legCount}');

  final manager = Manager('Alice');
  manager.work();
  manager.lead();
  manager.takeBreak();
}

// Base class
class Animal {
  int legCount = 4;
  void breathe() => print('Breathing...');
}

// Simple mixin — no on clause
mixin Walkable {
  void walk() => print('Walking on legs');
}

mixin Swimmable {
  void swim() => print('Swimming...');
}

// on clause — only usable on Animal subclasses
mixin Flyable on Animal {
  void fly() {
    print('Flying with $legCount legs tucked'); // can access Animal members
  }
}

class Duck extends Animal with Walkable, Swimmable, Flyable {}

// Multiple mixins for unrelated hierarchy
mixin Worker {
  void work() => print('Working...');
}

mixin Leader {
  void lead() => print('Leading team...');
}

mixin Breakable {
  void takeBreak() => print('On break ☕');
}

class Manager with Worker, Leader, Breakable {
  Manager(this.name);
  final String name;
}
