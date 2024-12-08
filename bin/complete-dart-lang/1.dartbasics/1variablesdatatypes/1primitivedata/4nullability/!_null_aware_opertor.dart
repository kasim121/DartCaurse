/*
! (Null assertion operator)
The ! operator is used to tell Dart that you are sure a nullable variable is not null. 
It forces the value to be non-null. If the value is actually null, it will throw a runtime error.
*/
void main() {
  String? name = 'John';

// Using the null assertion operator to tell Dart that 'name' is not null
  print(name!); // Output: John

  String? nullName = null;
  print(nullName!); // Throws a runtime error because 'nullName' is null
}
