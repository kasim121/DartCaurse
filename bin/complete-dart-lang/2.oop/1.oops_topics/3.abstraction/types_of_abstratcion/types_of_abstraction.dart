/*
TYPES OF ABSTRACTION IN DART

Dart provides abstraction in two ways:

1. Abstract Class
2. Interface

--------------------------------------------------
1. ABSTRACT CLASS
--------------------------------------------------

- Declared using the 'abstract' keyword.
- Cannot be instantiated.
- Can contain both:
  a) Abstract methods
  b) Concrete methods
- Used when classes share common behavior.

Example:
*/

abstract class Animal {
  void sound(); // Abstract method

  void sleep() {
    print('Sleeping...');
  }
}

class Dog extends Animal {
  @override
  void sound() {
    print('Bark');
  }
}

/*
--------------------------------------------------
2. INTERFACE
--------------------------------------------------

- Dart has no separate 'interface' keyword.
- Every class automatically acts as an interface.
- Implemented using the 'implements' keyword.
- A class must provide implementation for all methods.

Example:
*/

class Vehicle {
  void start() {
    print('Vehicle started');
  }
}

class Car implements Vehicle {
  @override
  void start() {
    print('Car started');
  }
}

/*
INTERVIEW ANSWER:

There are two types of abstraction in Dart:

1. Abstract Class
   - Uses the 'abstract' keyword.
   - Can have both abstract and concrete methods.

2. Interface
   - Every class in Dart is an interface.
   - Implemented using the 'implements' keyword.
   - Requires implementation of all members.

Abstract classes are used when you want to share common behavior,
while interfaces are used when you only want to define a contract.
*/