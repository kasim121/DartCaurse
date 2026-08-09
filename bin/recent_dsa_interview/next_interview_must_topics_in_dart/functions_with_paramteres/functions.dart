/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"In Dart, function is not only a normal named method.
I can write many styles, and each style has a reason.

Named function is clear for reuse.
Arrow function is short for one expression.
Anonymous function is useful in forEach, map, listeners.
Closure can remember outside variables, useful for counters or callbacks.
Async function returns Future.
Generator functions can yield many values.

Also Dart treats functions as values.
I can pass function as parameter, that is callback and higher-order function.
This is very common in Flutter buttons, streams, and list mapping.

So in interview I do not only list names.
I explain when I choose each style and why function as value is powerful in Flutter."
==========================================================
*/

/*
==========================================================
FUNCTIONS — types & parameters (interview cheat sheet)
==========================================================
Named, anonymous, arrow, nested, closure, top-level,
instance/static methods, getter/setter, operator,
constructors, sync/async, generators, parameters,
typedef, higher-order, callback, tear-off, callable class.
==========================================================
*/

typedef MathOp = int Function(int a, int b);

// 1. Named function
int add(int a, int b) {
  return a + b;
}

// 3. Arrow function
int addArrow(int a, int b) => a + b;

// 4. Nested function demo
void outer() {
  void inner() {
    print('inside');
  }

  inner(); // output: inside
}

// 5. Closure
Function makeCounter() {
  int count = 0;
  return () {
    count++;
    return count;
  };
}

// 6. Top-level function
void sayHi() {
  print('Hi');
}

// 7. Instance method
class Person {
  String name;

  Person(this.name);

  void greet() {
    print('Hello $name');
  }
}

// 8. Static method
class MathUtil {
  static int square(int n) => n * n;
}

// 9–10. Getter / Setter
class FullNamePerson {
  String first;
  String last;
  String _name = '';

  FullNamePerson(this.first, this.last);

  String get fullName => '$first $last';

  set name(String value) {
    _name = value.trim();
  }

  String get name => _name;
}

// 11. Operator method
class Point {
  final int x, y;

  Point(this.x, this.y);

  Point operator +(Point other) => Point(x + other.x, y + other.y);
}

// 12–13. Constructor / named constructor
class User {
  String name;

  User(this.name);

  User.guest() : name = 'Guest';
}

// 14. Factory constructor
class Logger {
  static final Logger _instance = Logger._internal();

  Logger._internal();

  factory Logger() => _instance;
}

// 15. Constant constructor
class AppColor {
  final int value;

  const AppColor(this.value);
}

// 16. Sync
int sum(int a, int b) => a + b;

// 17. Async
Future<String> fetchName() async {
  await Future.delayed(const Duration(milliseconds: 50));
  return 'Srinivas';
}

// 18. Generator sync*
Iterable<int> countTo(int n) sync* {
  for (var i = 1; i <= n; i++) {
    yield i;
  }
}

// 19. Async generator async*
Stream<int> countStream(int n) async* {
  for (var i = 1; i <= n; i++) {
    await Future.delayed(const Duration(milliseconds: 20));
    yield i;
  }
}

// 20–24. Parameters
void greetRequired(String name, int age) {
  print('$name is $age');
}

void greetOptional(String name, [String? city]) {
  print('$name from ${city ?? 'Unknown'}');
}

void greetNamed({String? name, int? age}) {
  print('$name, $age');
}

void greetRequiredNamed({required String name, required int age}) {
  print('$name, $age');
}

void greetDefault([String name = 'Guest']) {
  print('Hello $name');
}

void login({String role = 'user'}) {
  print(role);
}

// 27. Higher-order
int apply(int a, int b, int Function(int, int) f) {
  return f(a, b);
}

// 28. Callback
void download(void Function(String) onDone) {
  onDone('file.zip');
}

// 29. Tear-off helper
void printNumber(int n) => print(n);

// 30. Callable class
class Adder {
  int call(int a, int b) => a + b;
}

void main() async {
  // 1–3
  print(add(2, 3)); // output: 5
  print(addArrow(2, 3)); // output: 5
  [1, 2, 3].forEach((n) => print(n)); // output: 1 2 3 (anonymous)

  // 4–6
  outer();
  final c = makeCounter();
  print(c()); // output: 1
  print(c()); // output: 2
  sayHi(); // output: Hi

  // 7–8
  Person('Kasim').greet(); // output: Hello Kasim
  print(MathUtil.square(4)); // output: 16

  // 9–10
  final p = FullNamePerson('Ram', 'Kumar');
  print(p.fullName); // output: Ram Kumar
  p.name = '  Ram  ';
  print(p.name); // output: Ram

  // 11–15
  final point = Point(1, 2) + Point(3, 4);
  print('${point.x},${point.y}'); // output: 4,6
  print(User('A').name); // output: A
  print(User.guest().name); // output: Guest
  print(identical(Logger(), Logger())); // output: true
  const red = AppColor(0xFFFF0000);
  print(red.value); // output: 16711680

  // 16–19
  print(sum(1, 2)); // output: 3
  print(await fetchName()); // output: Srinivas
  print(countTo(3).toList()); // output: [1, 2, 3]
  await for (final n in countStream(2)) {
    print(n); // output: 1 then 2
  }

  // 20–24
  greetRequired('Ram', 20); // output: Ram is 20
  greetOptional('Ram'); // output: Ram from Unknown
  greetNamed(name: 'Ram', age: 20); // output: Ram, 20
  greetRequiredNamed(name: 'Ram', age: 20); // output: Ram, 20
  greetDefault(); // output: Hello Guest
  login(); // output: user

  // 25–26 typedef / function type
  int Function(int, int) op = (a, b) => a + b;
  print(op(2, 3)); // output: 5
  MathOp multiply = (a, b) => a * b;
  print(multiply(3, 4)); // output: 12

  // 27–30
  print(apply(2, 3, (x, y) => x + y)); // output: 5
  download((file) => print('Downloaded $file')); // output: Downloaded file.zip
  [1, 2, 3].forEach(printNumber); // tear-off
  final adder = Adder();
  print(adder(2, 3)); // output: 5
}
