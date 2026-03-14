/*
! (Null assertion operator)
! is used to tell Dart that a nullable value is definitely not null. If it is null, the program crashes.
*/
void main() {
String? name = "Kasim";

print(name.length); // This is safe because 'name' is not null, so it will print the length of the string

String? nameWithNull = null;

print(nameWithNull!.length);//Runtime Error
}
