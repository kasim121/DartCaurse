/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"super means parent class.

When child overrides parent method, by default child method runs.
If I still need parent behavior, I call super.method().
Also in constructors, child can call super(...) to initialize parent part first.

Why this matters: in Flutter, we often call super.initState(), super.dispose().
If I forget super.dispose(), resources may leak.
So super is not theory only; it is practical framework rule.

For interview depth:
super accesses parent,
override replaces parent method,
and sometimes I combine both when child wants extra behavior plus parent behavior."
==========================================================
*/

// ==========================================================
// SUPER KEYWORD - METHOD OVERRIDING
// ==========================================================
//
// Definition:
// When a child class overrides a parent method,
// Dart always executes the CHILD'S implementation.
//
// The parent method is ignored unless the child
// explicitly calls it using:
//
// super.methodName();
//
// ==========================================================



// ==========================================================
// PARENT CLASS
// ==========================================================

class Animal {
  void sound() {
    print("Animal Sound");
  }
}



// ==========================================================
// WITHOUT SUPER
// ----------------------------------------------------------
// Parent method is NOT executed.
// Only the child method runs.
// ==========================================================

class Dog extends Animal {
  @override
  void sound() {
    print("Dog Bark");
  }
}

void withoutSuper() {
  Dog dog = Dog();

  dog.sound();
}

/*
INPUT

Dog().sound();

EXPECTED OUTPUT

Dog Bark

WHY?

Dog overrides sound().

Dart finds Dog.sound() first,
so Animal.sound() is ignored.
*/



// ==========================================================
// WITH SUPER
// ----------------------------------------------------------
// Child first calls the parent method,
// then executes its own implementation.
// ==========================================================

class Cat extends Animal {
  @override
  void sound() {

    super.sound(); // Parent Method

    print("Cat Meow");
  }
}

void withSuper() {
  Cat cat = Cat();

  cat.sound();
}

/*
INPUT

Cat().sound();

EXPECTED OUTPUT

Animal Sound
Cat Meow

WHY?

1. Cat.sound() starts executing.

2. super.sound() calls Animal.sound().

3. Animal prints:
   Animal Sound

4. Control returns to Cat.sound().

5. Cat prints:
   Cat Meow
*/



// ==========================================================
// MAIN
// ==========================================================

void main() {

  print("===== WITHOUT SUPER =====");
  withoutSuper();

  print("\n===== WITH SUPER =====");
  withSuper();
}



/*
============================================================
FINAL OUTPUT
============================================================

===== WITHOUT SUPER =====
Dog Bark

===== WITH SUPER =====
Animal Sound
Cat Meow

============================================================
INTERNAL WORKING
============================================================

WITHOUT SUPER

Dog().sound()
      │
      ▼
Dog.sound()
      │
      ▼
Dog Bark

Animal.sound() is NEVER executed.


------------------------------------------------------------

WITH SUPER

Cat().sound()
      │
      ▼
Cat.sound()
      │
      ▼
super.sound()
      │
      ▼
Animal.sound()
      │
      ▼
Animal Sound
      │
      ▼
Back to Cat.sound()
      │
      ▼
Cat Meow

============================================================
INTERVIEW POINT
============================================================

Without super:
✔ Child completely replaces the parent's method.

With super:
✔ Parent's method executes first.
✔ Then the child adds its own behavior.
*/