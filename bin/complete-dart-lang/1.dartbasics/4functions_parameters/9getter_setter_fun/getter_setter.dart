class Person {
  String _userName = "";
  String get getName => _userName;
  set setName(String value) => _userName = value;
}

void main() {
  var person = Person();
  person.setName = "Kasim";
  print(person.getName);
}
