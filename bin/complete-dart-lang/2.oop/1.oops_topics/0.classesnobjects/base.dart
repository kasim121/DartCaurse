//====================================================
// BASE CLASS
//====================================================

/*
What?
A class that can only be extended.

Why?
To protect implementation and control inheritance.

How?
Use the 'base' keyword.

Use Case:
Framework or library development.
*/

base class Vehicle {
  void start() {
    print('Vehicle Started');
  }
}

base class Car extends Vehicle {}