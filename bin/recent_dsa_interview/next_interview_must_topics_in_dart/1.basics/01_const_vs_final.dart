/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"final" means I can set a value only once. The value can be decided at runtime, but after I assign it, I cannot change it later. We use "final" when we know that a value should be set only once, which helps prevent accidentally changing it later.

"const" means the value is fixed at compile time and cannot be changed. We use "const" when we know a value is completely fixed. In Flutter, we also use "const" widgets because Flutter can reuse the same constant object instead of creating a new object unnecessarily, which can help with performance.

The main difference is that "final" is decided at runtime and assigned only once, while "const" is fixed at compile time. So, if the value is only known when the app is running, I use "final"; if the value is already known and completely fixed, I use "const".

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
