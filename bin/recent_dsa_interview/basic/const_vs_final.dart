/*
==========================================================
WHAT IS FINAL
final means a variable can be assigned only once.
Its value can be decided at runtime, but after assigning it ,
we cannot change it.

WHAT IS CONST
`const` means a variable can be assigned only once. 
Its value must be known at compile time, 
and after assigning it, we cannot change it.


Flutter:
const widget means Flutter can reuse that widget
instead of rebuilding it every time.




final vs const
final and const both prevent a variable from being reassigned, but they differ in when the value must be known.
A final variable can receive its value at runtime, whereas a const variable must have a value known at compile time.
In Flutter, const is commonly used for fixed widgets, such as text, icons, and spacing, 
allowing Dart to reuse equivalent constant instances and 
helping Flutter avoid unnecessary element updates during rebuilds which can help in app performance.


### WHAT IS FINAL IN DART?

In Dart, `final` is used to declare a variable that can be assigned a value only once. 
Its value can be determined at runtime, but once assigned, it cannot be reassigned. 
It is commonly used when a variable's value should remain fixed after initialization.


final DateTime currentDate = DateTime.now();
final String name = 'Kasim';
```

Here, the value is assigned at runtime, but the variable cannot be reassigned after initialization.

In Flutter, `final` is used to declare variables whose values should be assigned only once. 
It is commonly used for widget properties, state-related values, and object references that should not be reassigned.



class UserProfile extends StatelessWidget {
  final String name;

  const UserProfile({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(name);
  }
}

Here, `name` is a `final` variable, so its value cannot be reassigned after initialization. 
The widget receives the name through its constructor and uses it to display the text.
=============================================================================================================================================
### WHAT IS CONST IN DART?

In Dart, `const` is used to declare compile-time constants whose values must be known at compile time.
Once created, a constant value cannot be changed.
It is commonly used with variables, literals, and collections when their values are fixed.

const int age = 25;
const String name = 'Kasim';
const List<int> numbers = [1, 2, 3];

Here, the values are known at compile time, and the constant list cannot be modified.


In Flutter, `const` is used for widgets whose properties, such as text, font size, and color, are fixed at compile time.
Dart reuses the same instance for equivalent constant widgets, reducing unnecessary object creation. 
During rebuilds, Flutter can recognize unchanged widget instances and skip unnecessary updates, which can improve performance.

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    final widget1 = const Text('Hello');
    final widget2 = const Text('Hello');

    final widget3 = Text('Hello');
    final widget4 = Text('Hello');

    print('Const: ${identical(widget1, widget2)}');
    print('Without const: ${identical(widget3, widget4)}');

    return Scaffold(
      body: Column(
        children: [
          const Text('Hello'),
          Text('Count: $count'),
          ElevatedButton(
            onPressed: () {
              setState(() {
                count++;
              });
            },
            child: const Text('Tap'),
          ),
        ],
      ),
    );
  }
}
*/

void main() {
  /* WITHOUT FINAL — can change */
  var name = 'Kasim';
  name = 'Ali';
  print(name);

  /* WITH FINAL — cannot change */
  final city = 'Pune';
  /* city = 'Mumbai'; */
  print(city);

  /* WITHOUT CONST — can change */
  var pi = 3.14;
  pi = 3.15;
  print(pi);

  /* WITH CONST — compile time only */
  const app = 'eHRMS';
  /* const now = DateTime.now(); */
  print(app);

  final capturedAt = DateTime.now();
  print(capturedAt);
}
