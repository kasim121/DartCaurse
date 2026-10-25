
// ============================================================
// TOPIC: MIXINS IN DART
// ============================================================
//
// DEFINITION:
// A mixin is a reusable unit of code that allows a class to use
// methods and properties without inheriting from the mixin as
// its superclass.
//
// PURPOSE:
// 1. Reuse behavior across multiple classes.
// 2. Avoid duplicating the same methods in different classes.
// 3. Add capabilities to a class without creating a deep
//    inheritance hierarchy.
//
// IMPORTANT KEYWORDS:
// `mixin` -> Declares a mixin.
// `with`  -> Applies one or more mixins to a class.
// `on`    -> Restricts which superclass types can use a mixin.


// ============================================================
// CONCEPT 1: DECLARING A MIXIN
// ============================================================
//
// `TimestampLogger` is the name of our mixin.
//
// The `mixin` keyword declares reusable behavior.
// The `log()` method can be used by classes that apply this mixin.
//
// `DateTime.now()` returns the current date and time.
//
// Example output:
// [2026-10-25 17:00:00.000] Dog is playing
//
// The exact timestamp depends on when the code runs.

mixin TimestampLogger {
  void log(String message) {
    print('[${DateTime.now()}] $message');
  }
}


// ============================================================
// CONCEPT 2: A NORMAL CLASS AND INHERITANCE
// ============================================================
//
// DEFINITION:
// Inheritance allows a child class to reuse or specialize
// behavior provided by a parent class.
//
// `Animal` is a normal class.
// It defines the `breathe()` method.
//
// Other classes can inherit this method using `extends`.

class Animal {
  void breathe() {
    print('Breathing...');
  }
}


// ============================================================
// CONCEPT 3: THE `on` KEYWORD IN A MIXIN
// ============================================================
//
// DEFINITION:
// The `on` clause specifies the superclass type that a mixin
// requires. It restricts the types on which the mixin can be used.
//
// `Walking on Animal` means that the Walking mixin can only be
// applied where the required Animal superclass type is satisfied.
//
// Because Animal defines `breathe()`, the Walking mixin can
// call that method.
//
// IMPORTANT:
// `on Animal` does not mean that Walking extends Animal.
// It declares a constraint on the type that can use this mixin.

mixin Walking on Animal {
  void walk() {
    breathe();
    print('Walking...');
  }
}


// ============================================================
// CONCEPT 4: USING `extends` AND `with` TOGETHER
// ============================================================
//
// `extends Animal`:
// Dog inherits from Animal and can use its `breathe()` method.
//
// `with Walking, TimestampLogger`:
// Dog applies both mixins and can use their behavior.
//
// The class declaration order is:
// extends -> with -> implements
//
// Dog therefore has access to:
// 1. breathe() from Animal
// 2. walk() from Walking
// 3. log() from TimestampLogger

class Dog extends Animal with Walking, TimestampLogger {
  void play() {
    log('Dog is playing');
  }
}


// ============================================================
// CONCEPT 5: CREATING AN OBJECT AND CALLING METHODS
// ============================================================
//
// `Dog()` creates an instance of Dog.
//
// `final dog` means the variable cannot be reassigned to another
// object. It does not make the Dog object deeply immutable.
//
// Each method call demonstrates behavior available to Dog.

void main() {
  final dog = Dog();

  dog.breathe();
  dog.walk();
  dog.play();
}
