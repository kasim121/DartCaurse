/*
Generics in Dart (and Flutter) are a powerful feature that allows you to write flexible,
reusable, and type-safe code by allowing types to be specified later. Generics enable you to create classes, functions, 
and methods that work with any data type without losing the benefits of type safety.
*/

class Box<T> {
  T value;
  Box(this.value);

  T getValue() => value;
}

void main() {
  var intBox = Box<int>(123); // Box that holds an int
  print(intBox.getValue()); // Output: 123

  var stringBox = Box<String>('Hello'); // Box that holds a String
  print(stringBox.getValue()); // Output: Hello
}
