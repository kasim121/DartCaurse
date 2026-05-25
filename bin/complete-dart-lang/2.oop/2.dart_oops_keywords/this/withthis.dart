/*

The this keyword is used to refer to the current object, 
and it helps Dart identify the class variable when constructor parameter names and class variable names are the same.
If the names are different, then this is not needed.
*/

class Person {
  String? name;
  int? age;

  // Constructor with parameters having the same names as instance variables
  Person(String name, int age) {
    this.name =
        name; // 'this.name' refers to the instance variable, 'name' is the constructor parameter
    this.age =
        age; // 'this.age' refers to the instance variable, 'age' is the constructor parameter
  }

  void display() {
    print("Name: $name, Age: $age");
  }
}

void main() {
  Person person = Person('Alice', 25);
  person.display(); // Output: Name: Alice, Age: 25
}
