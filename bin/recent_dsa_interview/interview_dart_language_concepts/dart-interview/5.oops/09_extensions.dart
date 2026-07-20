/*
 * INTERVIEW: Extension Methods
 *
 * Q: What are extension methods?
 * A: Add new methods to existing types without modifying their source
 *    or creating subclasses. Syntax: extension Name on Type { ... }
 *
 * Q: Can extensions add fields/state?
 * A: No instance fields with storage. Only methods, getters, operators.
 *    Static fields inside extension are allowed.
 *
 * Q: Extension vs mixin vs inheritance?
 * A: Extension is syntactic sugar — no runtime polymorphism. Mixins/inheritance
 *    change the type hierarchy. Extensions are ideal for utilities.
 *
 * Q: Naming conflicts?
 * A: If multiple extensions define the same member, import with hide/show
 *    or use ExtensionName(obj).method() explicit call syntax.
 */

void main() {
  // Extension on String
  print('"hello".capitalize(): ${'hello'.capitalize()}');
  print('"  dart  ".trimmed(): ${'  dart  '.trimmed()}');

  // Extension on int
  print('5.isEvenExt: ${5.isEvenExt}');
  print('7.squared: ${7.squared}');

  // Extension on List
  final nums = [1, 2, 3, 4, 5];
  print('secondOrNull: ${nums.secondOrNull}');
  print('<int>[].secondOrNull: ${<int>[].secondOrNull}');

  // Chaining extension methods
  print('Chain: ${'  flutter  '.trimmed().capitalize()}');
}

extension StringUtils on String {
  String capitalize() =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String trimmed() => trim();
}

extension IntUtils on int {
  bool get isEvenExt => this % 2 == 0;
  int get squared => this * this;
}

extension ListUtils<T> on List<T> {
  T? get secondOrNull => length >= 2 ? this[1] : null;
}
