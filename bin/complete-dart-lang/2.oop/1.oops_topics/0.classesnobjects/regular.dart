//====================================================
// REGULAR CLASS
//====================================================

/*
What?
A normal class used to create objects.

Why?
To group related data and behavior together.

How?
Create a class and instantiate it using an object.

Use Case:
User, Product, Employee, Restaurant models.
*/

class Person {
  String name;

  Person(this.name);

  void introduce() {
    print('My name is $name');
  }
}