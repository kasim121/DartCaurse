/*
 * INTERVIEW: Static Members
 *
 * Q: What are static fields and methods?
 * A: Belong to the CLASS, not any instance. Access via ClassName.member.
 *    Shared across all instances — one copy in memory.
 *
 * Q: Can static methods access instance members?
 * A: No. Static methods have no this. They can only access other
 *    static members. Instance methods CAN access static members.
 *
 * Q: When to use static?
 * A: Utility functions, constants, counters, factory caches, singletons.
 *    Avoid overusing — hard to mock/test in some architectures.
 *
 * Q: static vs const?
 * A: const is compile-time constant. static final is lazy runtime constant.
 *    static var can change (class-level mutable state).
 */

void main() {
  // Access static without creating an instance
  print('App: ${AppConfig.appName} v${AppConfig.version}');

  final u1 = User('Alice');
  final u2 = User('Bob');
  u1.greet();
  u2.greet();
  print('Total users: ${User.totalUsers}'); // 2

  print('ID for Alice: ${IdGenerator.nextId()}');
  print('ID for Bob: ${IdGenerator.nextId()}');

  // Static utility method
  print('Is valid email? ${Validators.isValidEmail('a@b.com')}');
  print('Is valid email? ${Validators.isValidEmail('invalid')}');
}

class AppConfig {
  static const appName = 'MyApp';
  static const version = '1.0.0';

  // static method — no instance needed
  static String fullTitle() => '$appName v$version';
}

class User {
  User(this.name) {
    totalUsers++; // instance constructor updates static counter
  }

  final String name;

  static int totalUsers = 0; // shared across all User instances

  void greet() {
    // instance method CAN access static members
    print('Hello $name (user #$totalUsers of $totalUsers total)');
  }
}

class IdGenerator {
  static int _counter = 0;

  static int nextId() => ++_counter;
}

class Validators {
  Validators._(); // prevent instantiation — utility class pattern

  static bool isValidEmail(String email) =>
      email.contains('@') && email.contains('.');
}
