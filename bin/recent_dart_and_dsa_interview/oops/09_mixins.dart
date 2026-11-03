// ============================================================
// TOPIC: MIXINS IN DART — COMPLETE STUDY GUIDE
// ============================================================
//
// DEFINITION:
// A mixin is a reusable unit of implementation that lets a class
// reuse methods and properties without making the mixin its
// superclass.
//
// WHY USE MIXINS?
// 1. Reuse behavior in different classes.
// 2. Reduce duplicated code.
// 3. Add capabilities without building a deep inheritance tree.
//
// IMPORTANT SYNTAX:
// `mixin`      -> Declares a mixin.
// `with`       -> Applies one or more mixins to a class.
// `on`         -> Restricts which superclass type a mixin can use.
// `mixin class`-> Declares a class that can also be used as a mixin
//                (Dart 3).
// `@override`  -> Marks a member that replaces an inherited member.
//
// Dart class declaration order:
// class Name extends Parent with MixinA, MixinB implements InterfaceA {}
//
// Run this file with a compatible Dart SDK:
// dart run 09_mixins.dart
//
// NOTE:
// This file includes separate examples in one file. The `main()`
// method calls each demonstration so the file can run as a whole.


// ============================================================
// CONCEPT 1: DECLARING AND USING A BASIC MIXIN
// ============================================================
//
// A mixin can provide ordinary methods. A class that applies it
// can call those methods as if they were its own instance methods.
//
// `TimestampLogger` provides the `log()` method to its users.

mixin TimestampLogger {
  void log(String message) {
    print('[${DateTime.now()}] $message');
  }
}

class LeaveRepository with TimestampLogger {
  void save() => log('Leave request saved');
}

class PayslipRepository with TimestampLogger {
  void download() => log('Payslip download started');
}

void basicMixinExample() {
  print('\\n--- 1. Basic mixin ---');
  LeaveRepository().save();
  PayslipRepository().download();
}


// ============================================================
// CONCEPT 2: MIXIN WITH A SUPERCLASS CONSTRAINT: `on`
// ============================================================
//
// The `on` clause restricts which superclass type can use a mixin.
// It also lets the mixin rely on members available on that type.
//
// `Walking on Animal` requires a class applying Walking to have
// Animal as its superclass type. Therefore Walking can call breathe().
//
// `on Animal` does NOT mean Walking extends Animal. It declares
// a constraint for applying the mixin.

class Animal {
  void breathe() => print('Breathing...');
}

mixin Walking on Animal {
  void walk() {
    breathe(); // Available because of the `on Animal` constraint.
    print('Walking...');
  }
}

class Dog extends Animal with Walking, TimestampLogger {
  void play() => log('Dog is playing');
}

class Robot {
  void start() => print('Robot started');
}

// This would fail to compile because Robot is not an Animal:
// class WalkingRobot extends Robot with Walking {}

void onConstraintExample() {
  print('\\n--- 2. Mixin constraint with on ---');
  final dog = Dog();
  dog.breathe();
  dog.walk();
  dog.play();
}


// ============================================================
// CONCEPT 3: APPLYING MULTIPLE MIXINS
// ============================================================
//
// A class can apply multiple mixins, separated by commas.
//
// Mixins are applied from left to right. If more than one mixin
// provides the same concrete member, the later mixin takes
// precedence over the earlier one, unless the class overrides it.

mixin FirstGreeting {
  void greet() => print('Hello from FirstGreeting');
}

mixin SecondGreeting {
  void greet() => print('Hello from SecondGreeting');
}

class GreetingService with FirstGreeting, SecondGreeting {}

void multipleMixinsExample() {
  print('\\n--- 3. Multiple mixins and order ---');
  GreetingService().greet(); // SecondGreeting.greet() is used.
}


// ============================================================
// CONCEPT 4: OVERRIDING A MIXIN METHOD
// ============================================================
//
// A class can override a method supplied by a mixin.
// `@override` is recommended because it documents intent and helps
// the analyzer identify accidental signature mismatches.

mixin DebugLogger {
  void logMessage(String message) => print('DEBUG: $message');
}

class ProductionLogger with DebugLogger {
  @override
  void logMessage(String message) => print('APP LOG: $message');
}

void overrideMixinExample() {
  print('\\n--- 4. Overriding a mixin method ---');
  ProductionLogger().logMessage('User signed in');
}


// ============================================================
// CONCEPT 5: MIXINS CAN HAVE FIELDS, GETTERS, AND SETTERS
// ============================================================
//
// A mixin can declare instance fields and properties as well as methods.
// These members become available to a class that applies the mixin.
// Be mindful of name collisions when combining mixins.

mixin HasCounter {
  int _count = 0;

  int get count => _count;

  set count(int value) {
    if (value < 0) {
      throw ArgumentError('count cannot be negative');
    }
    _count = value;
  }

  void increment() => _count++;
}

class DownloadManager with HasCounter {}

void mixinFieldsExample() {
  print('\\n--- 5. Fields, getters, and setters ---');
  final manager = DownloadManager();
  manager.increment();
  manager.increment();
  print(manager.count); // 2
  manager.count = 10;
  print(manager.count); // 10
}


// ============================================================
// CONCEPT 6: ABSTRACT MEMBERS IN A MIXIN
// ============================================================
//
// A mixin can declare an abstract member (a member without a body).
// The class applying the mixin must provide a concrete implementation
// unless the member is implemented by another applicable superclass
// or mixin. This example keeps the requirement explicit in the class.

mixin JsonExporter {
  String get sourceName; // Abstract getter: implementation is required.

  void export() {
    print('Exporting data from $sourceName');
  }
}

class EmployeeExporter with JsonExporter {
  @override
  String get sourceName => 'Employee records';
}

void abstractMixinMemberExample() {
  print('\\n--- 6. Abstract member in a mixin ---');
  EmployeeExporter().export();
}


// ============================================================
// CONCEPT 7: `mixin class` (DART 3)
// ============================================================
//
// `mixin class` declares a class that can be used both as a normal
// class (for example, with `extends`) and as a mixin (with `with`).
//
// This is a Dart 3 feature. It differs from a plain `mixin` declaration,
// which is designed to be applied as a mixin rather than instantiated
// or extended as a regular class.
//
// Check your project's Dart SDK before using Dart 3 syntax.

mixin class AuditTrail {
  void record(String action) => print('AUDIT: $action');
}

class AuditedRepository with AuditTrail {}

void mixinClassExample() {
  print('\\n--- 7. mixin class ---');
  AuditedRepository().record('Saved employee');
}


// ============================================================
// CONCEPT 8: GENERIC MIXINS
// ============================================================
//
// A generic mixin accepts a type parameter, allowing it to work with
// different types while preserving static type safety.
//
// `T` is a placeholder type. For example, Cache<String> stores strings,
// while Cache<int> stores integers.

mixin ValueHolder<T> {
  T? value;

  void store(T newValue) {
    value = newValue;
  }

  T? read() => value;
}

class StringCache with ValueHolder<String> {}
class IntCache with ValueHolder<int> {}

void genericMixinExample() {
  print('\\n--- 8. Generic mixin ---');
  final names = StringCache()..store('Kasim');
  final scores = IntCache()..store(95);
  print(names.read());
  print(scores.read());
}


// ============================================================
// CONCEPT 9: MIXINS WITH `extends`, `implements`, AND `with`
// ============================================================
//
// `extends`:
// Inherits implementation from one superclass.
//
// `with`:
// Adds behavior from one or more mixins.
//
// `implements`:
// Requires the class to implement the interface's instance members;
// it does not reuse that type's method implementations.
//
// Declaration order: extends -> with -> implements.

abstract interface class Cacheable {
  void clearCache();
}

mixin RetrySupport {
  void retry() => print('Retrying request...');
}

class BaseRepository {
  void connect() => print('Connected');
}

class UserRepository extends BaseRepository
    with RetrySupport
    implements Cacheable {
  @override
  void clearCache() => print('Cache cleared');
}

void extendsImplementsWithExample() {
  print('\\n--- 9. extends vs with vs implements ---');
  final repository = UserRepository();
  repository.connect();
  repository.retry();
  repository.clearCache();
}


// ============================================================
// CONCEPT 10: MIXIN VS INHERITANCE VS COMPOSITION
// ============================================================
//
// Inheritance (`extends`) models an "is-a" relationship.
// A mixin (`with`) adds reusable behavior.
// Composition models a "has-a" relationship by storing another object.
//
// Choose based on the design, not just on the desire to reuse code.

class Engine {
  void start() => print('Engine started');
}

class Car {
  final Engine engine; // Composition: a Car has an Engine.
  Car(this.engine);

  void start() {
    engine.start();
    print('Car ready');
  }
}

void designComparisonExample() {
  print('\\n--- 10. Composition example ---');
  Car(Engine()).start();
}


// ============================================================
// CONCEPT 11: COMMON MIXIN PITFALLS
// ============================================================
//
// 1. A mixin with `on SomeType` cannot be applied unless the required
//    superclass constraint is satisfied.
// 2. If mixins define the same member, application order matters.
// 3. A class can override a mixin member to define its final behavior.
// 4. A mixin is not a substitute for a clear object relationship.
// 5. Dart privacy (`_name`) is library-level, not class-level.
// 6. `mixin class` requires Dart 3 or later.
// 7. Keep mixins focused; huge mixins can make behavior difficult to trace.
//
// Small demonstration of resolving a method collision by overriding.

mixin Alpha {
  void identify() => print('Alpha');
}

mixin Beta {
  void identify() => print('Beta');
}

class FinalIdentity with Alpha, Beta {
  @override
  void identify() {
    print('FinalIdentity chooses its own implementation');
  }
}

void pitfallExample() {
  print('\\n--- 11. Resolving a mixin method collision ---');
  FinalIdentity().identify();
}


// ============================================================
// MAIN: RUN ALL EXAMPLES
// ============================================================

void main() {
  basicMixinExample();
  onConstraintExample();
  multipleMixinsExample();
  overrideMixinExample();
  mixinFieldsExample();
  abstractMixinMemberExample();
  mixinClassExample();
  genericMixinExample();
  extendsImplementsWithExample();
  designComparisonExample();
  pitfallExample();
}
