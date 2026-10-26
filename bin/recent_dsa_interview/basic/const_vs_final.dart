/*
==========================================================
=

### WHAT IS FINAL IN DART?

In Dart, `final` is used to declare a variable that can be assigned a value only once. 
Its value can be determined at runtime, but once assigned, it cannot be reassigned. 
It is commonly used when a variable's value should remain fixed after initialization.


final DateTime currentDate = DateTime.now();
final String name = 'Kasim';
```

Here, the value is assigned at runtime, but the variable cannot be reassigned after initialization.

### WHAT IS FINAL IN FLUTTER?

In Flutter, `final` is used to declare variables whose values should be assigned only once. 
It is commonly used for widget properties, state-related values, and object references that should not be reassigned.

**Example:**
```dart
class UserProfile extends StatelessWidget {
  final String name;

  const UserProfile({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(name);
  }
}
```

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
```

Here, the values are known at compile time, and the constant list cannot be modified.

### WHAT IS CONST IN FLUTTER?

In Flutter, `const` is used to create constant widgets whose configurations are known at compile time and cannot be changed.
Flutter can reuse the same constant widget instance when the same configuration is used, helping avoid unnecessary widget object creation.


const Text('Hello World');
```

Here, the `Text` widget has a fixed configuration that is known at compile time. Because it is declared `const`,
Flutter can reuse the same widget instance when appropriate, which can help improve performance.
==========================================================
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
