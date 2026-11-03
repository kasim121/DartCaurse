/*
What is Cascade (..) in Dart?
Cascade allows us to perform multiple operations on the same object, 
such as setting properties or calling methods, without repeating the object's name.

What is Spread (...) in Dart?
Spread allows us to insert all the elements of one collection 
into another collection using the ... operator.
*/
class Employee {
  String name = '';
  int age = 0;

  void display() {
    print('Name: $name');
    print('Age: $age');
  }

  void greet() {
    print('Hello, $name!');
  }
}

void main() {
  //CASCADE
  Employee()
    // Setting properties
    ..name = 'Kasim'
    ..age = 30
    // Calling methods
    ..display()
    ..greet();

  //SPREAD
  var list = [1, 2, 3, 4];
  var list2 = [9, 12];

  var list3 = [...list, ...list2];

  print(list3); // Output: [1, 2, 3, 4, 9, 12]
  print(list3.length); // Output: 6

  // Without spread before 'list':
  // var list3 = [list, ...list2];
  // Output: [[1, 2, 3, 4], 9, 12]
  // Length: 3
}
