/*
cascade operator
Use cascade operator when you need to work on a single object and perform multiple operations on it.

spread operator
Use spread operator when you need to combine or expand collections like lists, sets, or maps.
*/
class Person {
  String name = '';
  int age = 0;

  void setDetails(String name, int age) {
    this.name = name;
    this.age = age;
  }

  void printDetails() {
    print('Name: $name, Age: $age');
  }
}

void main() {
  var person = Person();

  // Without cascade operator (multiple lines)
  person.name = 'Alice';
  person.age = 30;
  person.printDetails();

  // With cascade operator (chained operations)
  var person1 = Person()
    ..age = 10
    ..name = "Kasim";
}
