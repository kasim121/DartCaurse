// Constructors
// A constructor initializes an object. If no constructor is declared, Dart
// supplies a default no-argument constructor. Named constructors offer
// alternative ways to create instances; const constructors enable constants.
class User {
  final String name;
  final int age;
  User(this.name, this.age); // Parameterized constructor
  User.guest() : name = 'Guest', age = 0; // Named constructor
}
class AppConfig {
  final String appName;
  const AppConfig(this.appName);
}
void main() {
  print('${User('Kasim', 30).name}, ${User.guest().name}');
  const config = AppConfig('Maha eHRMS');
  print(config.appName);
}
