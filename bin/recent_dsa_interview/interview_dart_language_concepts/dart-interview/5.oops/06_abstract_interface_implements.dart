/*
 * INTERVIEW: Abstract Class vs implements — Interface in Dart
 *
 * Q: Does Dart have a separate interface keyword?
 * A: No. Every class implicitly defines an interface. Use implements
 *    to provide a public API contract without inheriting implementation.
 *
 * Q: abstract class vs implements?
 * A: extends/inherits implementation from parent. implements only
 *    adopts the TYPE contract — must re-declare every public member.
 *
 * Q: Can a class extend and implement?
 * A: Yes: class X extends A implements B, C. One extends, many implements.
 *
 * Q: abstract class vs concrete class?
 * A: abstract cannot be instantiated. May have abstract methods (no body)
 *    that subclasses must implement.
 */

void main() {
  final circle = Circle(5);
  final square = Square(4);

  for (final shape in <Shape>[circle, square]) {
    print('${shape.runtimeType}: area=${shape.area.toStringAsFixed(2)}');
  }

  // implements — class commits to full public API of the interface
  final repo = InMemoryUserRepo();
  repo.save(UserDto(1, 'Alice'));
  print('Found: ${repo.findById(1)?.name}');

  // Multiple interfaces
  final notifier = EmailNotifier();
  notifier.notify('Order shipped');
  print('Audit log: ${notifier.log}');
}

// Abstract class — partial implementation + contract
abstract class Shape {
  double get area;

  void describe() => print('Shape with area $area'); // concrete method
}

class Circle extends Shape {
  Circle(this.radius);
  final double radius;

  @override
  double get area => 3.14159 * radius * radius;
}

class Square extends Shape {
  Square(this.side);
  final double side;

  @override
  double get area => side * side;
}

// Interface pattern — plain abstract class used as contract
abstract class UserRepository {
  void save(UserDto user);
  UserDto? findById(int id);
}

class UserDto {
  UserDto(this.id, this.name);
  final int id;
  final String name;
}

// implements — must implement ALL public members (no inherited code)
class InMemoryUserRepo implements UserRepository {
  final _store = <int, UserDto>{};

  @override
  void save(UserDto user) => _store[user.id] = user;

  @override
  UserDto? findById(int id) => _store[id];
}

// Multiple interfaces
abstract class Notifier {
  void notify(String message);
}

abstract class Auditable {
  List<String> get log;
}

class EmailNotifier implements Notifier, Auditable {
  final _log = <String>[];

  @override
  List<String> get log => List.unmodifiable(_log);

  @override
  void notify(String message) {
    _log.add('EMAIL: $message');
    print('Sending email: $message');
  }
}
