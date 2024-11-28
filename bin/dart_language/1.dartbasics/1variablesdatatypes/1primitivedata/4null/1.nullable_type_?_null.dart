/*

Summary:
??: Value can be null with default
?: The value can be null.
!: Value cant be null


Null-aware operator (?.)
Used to safely access properties or methods on an object that may be null.
If the object is null, it won't throw an exception but will instead return null

*/

void main() {
  String? name; // 'name' can hold either a String or null
  name = 'John'; // Valid assignment
  name = null; // Valid assignment

  Person? person = null;

  // Safe access, won't throw an error if 'person' is null
  print(person?.name); // Output: null
}

class Person {
  String? name;

  Person(this.name);
}
/*
In this example, person?.name is safe because if person is null, it just returns null rather than throwing a runtime error.
*/