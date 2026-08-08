/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"final is for runtime values — set once while app runs.
const is for compile-time values — known before app starts.
final fields make a class immutable after creation."
==========================================================
*/

class MutableUser {
  String name;
  int age;

  MutableUser(this.name, this.age);
}

class ImmutableUser {
  final String name;
  final int age;

  ImmutableUser(this.name, this.age);
}

void main() {
  // final = runtime (can use DateTime.now())
  final employeeId = 'EMP123';
  final currentTime = DateTime.now();
  // input: employeeId, currentTime
  print(employeeId); // output: EMP123
  print(currentTime); // output: current date-time

  // const = compile-time
  const appName = 'eHRMS';
  const pi = 3.14159;
  // input: appName, pi
  print(appName); // output: eHRMS
  print(pi); // output: 3.14159

  // WITHOUT final fields (mutable)
  final mutable = MutableUser('Rahul', 25);
  mutable.age = 26; // allowed
  print(mutable.age); // output: 26

  // WITH final fields (immutable)
  final immutable = ImmutableUser('Rahul', 25);
  // immutable.age = 26; // ERROR — cannot reassign final
  print(immutable.age); // output: 25
}
