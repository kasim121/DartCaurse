// Classes and Objects
// A class is a blueprint for data and behavior. An object is an instance.
class Employee {
  final String name;
  final String role;
  Employee({required this.name, required this.role});
  void introduce() => print('I am $name, a $role.');
}
void main() {
  final first = Employee(name: 'Aisha', role: 'Flutter Developer');
  final second = Employee(name: 'Rahul', role: 'Backend Developer');
  first.introduce();
  second.introduce();
}
