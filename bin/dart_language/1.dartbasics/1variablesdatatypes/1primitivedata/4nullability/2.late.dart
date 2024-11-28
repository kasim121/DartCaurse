class Person {
  late String name; // Name will be initialized later

  void setName(String newName) {
    name = newName; // Initialize name later
  }
}

void main() {
  Person person = Person();

  // 'name' can be used only after it's initialized
  person.setName('John');
  print(person.name); // Output: John
}
