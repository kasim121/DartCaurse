/*
========================================================
SUPER KEYWORD IN DART & FLUTTER
========================================================

DEFINITION:
The super keyword is used by a child class to access the
parent class’s constructor, variables, methods, getters,
or setters so the child can reuse existing behavior
instead of rewriting it.

MAIN USES:
1. Call parent constructor
2. Access parent variable/property
3. Call parent method
4. Access parent getter
5. Access parent setter

========================================================
DART EXAMPLE
========================================================
*/

class Animal {
  String name;

  // Parent constructor
  Animal(this.name);

  // Parent variable
  String type = 'Living Being';

  // Private field
  int _age = 0;

  // Getter
  int get age => _age;

  // Setter
  set age(int value) {
    _age = value;
  }

  // Parent method
  void sound() {
    print('Animal makes sound');
  }
}

class Dog extends Animal {

  // 1. super constructor
  Dog(String name) : super(name);

  void showDetails() {

    // 2. super variable
    print('Type: ${super.type}');

    // 3. super method
    super.sound();

    // 4. super getter
    print('Age: ${super.age}');

    // 5. super setter
    super.age = 5;

    print('Updated Age: ${super.age}');
  }
}

void dartExample() {
  Dog dog = Dog('Bruno');

  print('Name: ${dog.name}');

  dog.showDetails();
}

/*
OUTPUT:

Name: Bruno
Type: Living Being
Animal makes sound
Age: 0
Updated Age: 5

========================================================
FLUTTER EXAMPLE
========================================================

super is heavily used in Flutter constructors
to pass key and other values to parent widgets.

*/

import 'package:flutter/material.dart';

// Parent widget
class ParentWidget extends StatelessWidget {

  final String title;

  // Parent constructor
  const ParentWidget({
    super.key,
    required this.title,
  });

  // Parent method
  void showMessage() {
    print('Message from ParentWidget');
  }

  @override
  Widget build(BuildContext context) {
    return Text(title);
  }
}

// Child widget
class ChildWidget extends ParentWidget {

  // Using super constructor
  const ChildWidget({
    super.key,
    required super.title,
  });

  @override
  Widget build(BuildContext context) {

    // Calling parent method using super
    super.showMessage();

    return Scaffold(
      appBar: AppBar(
        title: Text(super.title), // super variable
      ),
      body: const Center(
        child: Text('Flutter super example'),
      ),
    );
  }
}

/*
FLUTTER super USAGE:

1. super.key
   Passes key to parent widget

2. required super.title
   Passes title directly to parent constructor

3. super.showMessage()
   Calls parent method

4. super.title
   Accesses parent variable/property
*/

void main() {

  // Dart Example
  dartExample();

  // Flutter app
  runApp(
    const MaterialApp(
      home: ChildWidget(
        title: 'Super Keyword',
      ),
    ),
  );
}
