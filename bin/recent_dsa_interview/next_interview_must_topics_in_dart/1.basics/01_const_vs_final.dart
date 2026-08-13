/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
Basically, the main difference between "final" and "const" is when the value is decided.

With "final", I can get the value when the app is running, but once I give it a value, I cannot change it later. The value can come from an API, user input, a calculation, or something like "DateTime.now()".

We use "final" when we know that a value should be set only once. It helps prevent accidentally changing that value later.

With "const", the value has to be known before the app runs. So I use it for values that are completely fixed.

In Flutter, we commonly use "const" widgets, like "const Text('Login')". Since this widget doesn't change, Flutter can reuse it instead of creating it again, which can help with performance.

So, in simple words, "final" means I set the value once, and "const" means the value is fixed from the beginning.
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
