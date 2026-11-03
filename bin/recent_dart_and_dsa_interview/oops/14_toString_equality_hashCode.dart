// toString, equality, hashCode
// `toString()` gives readable output. `==` defines equality. `hashCode` is
// used by hash-based collections. Equal objects MUST have equal hash codes.
class Employee {
  final int id;
  final String name;
  const Employee(this.id, this.name);
  @override
  String toString() => 'Employee(id: $id, name: $name)';
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Employee && other.id == id && other.name == name;
  @override
  int get hashCode => Object.hash(id, name);
}
void main() {
  const a = Employee(1, 'Aisha');
  const b = Employee(1, 'Aisha');
  print(a);
  print(a == b);
  print({a, b}.length); // 1
}
