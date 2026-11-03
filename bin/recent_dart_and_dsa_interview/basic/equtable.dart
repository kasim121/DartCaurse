/*
### 1. Equatable
`Equatable` is a Flutter package that makes it easy to compare objects based on their property values without manually overriding `==` and `hashCode`.

### 2. Value Equality
Value equality means two objects are considered equal if their specified property values are the same.

### 3. `props`
`props` is a list of properties that Equatable uses to compare two objects.

### 4. `==` Operator
The `==` operator checks whether two objects are equal.

### 5. `hashCode`
`hashCode` provides a hash value for an object and works with equality to help collections like `Set` and `Map` handle objects correctly.

### 6. Use in BLoC
Equatable helps BLoC compare states and events by their property values, making it easier to identify whether their data has changed.
*/

class User {
  final String name;
  final int age;

  User(this.name, this.age);

  @override
  bool operator ==(Object other) {
    return other is User && other.name == name && other.age == age;
  }

  @override
  int get hashCode => Object.hash(name, age);
}

void main() {
  final a = User('Kasim', 29);
  final b = User('Kasim', 29);
  // input: two users with same values
  print(a == b); // output: true
  print(identical(a, b)); // output: false
}
