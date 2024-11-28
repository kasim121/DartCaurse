class Person {
  String? name;
  int? age;

  // Constructor with parameters having different names from instance variables
  Person(String newName, int newAge) {
    name =
        newName; // 'name' refers to the instance variable, 'newName' is the constructor parameter
    age =
        newAge; // 'age' refers to the instance variable, 'newAge' is the constructor parameter
  }

  void display() {
    print("Name: $name, Age: $age");
  }
}

void main() {
  Person person = Person('Alice', 25);
  person.display(); // Output: Name: Alice, Age: 25
}
