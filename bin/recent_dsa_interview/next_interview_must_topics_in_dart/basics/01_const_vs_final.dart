/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"In simple words, both final and const mean the value should not change after it is set.
But the timing is different, and that is the important point.

final is for runtime values. I can assign it when the app is running, like DateTime.now()
or a value coming from API. After I assign once, I cannot assign again.
So final protects my data from accidental change later.

const is for compile-time values. The value must be known before the app starts,
like app name, route name, or fixed colors. Dart can create it once and reuse it,
so it is also good for performance.

In Flutter, I use const widgets a lot, like const Text('Login'), because that helps
rebuild performance. For user data or API response, I use final, not const.

So if interviewer asks difference, I say:
final = set once at runtime, const = fixed at compile time.
And I also explain where I use each one in real project."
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
