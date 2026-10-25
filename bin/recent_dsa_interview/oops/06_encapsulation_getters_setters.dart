// Encapsulation, getters, setters
// Encapsulation controls access to state. A leading underscore makes a name
// library-private in Dart. Getters read values; setters can validate updates.
class Employee {
  String _name;
  double _salary;
  Employee(this._name, this._salary);
  String get name => _name;
  set name(String value) {
    if (value.trim().isEmpty) throw ArgumentError('Name cannot be empty');
    _name = value.trim();
  }
  double get salary => _salary;
  set salary(double value) {
    if (value < 0) throw ArgumentError('Salary cannot be negative');
    _salary = value;
  }
}
void main() {
  final e = Employee('Aisha', 50000);
  e.name = 'Aisha Khan';
  e.salary = 55000;
  print('${e.name}: ${e.salary}');
}
