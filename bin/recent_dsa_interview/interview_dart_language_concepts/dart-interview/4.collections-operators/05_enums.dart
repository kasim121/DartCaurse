/*
 * INTERVIEW: Enums — Classic & Enhanced
 *
 * Q: What is an enum in Dart?
 * A: A type with a fixed set of constant values. Each value is a
 *    singleton instance of the enum type.
 *
 * Q: What are enhanced enums (Dart 2.17+)?
 * A: Enums can have fields, constructors, methods, and implement interfaces.
 *    Each constant can pass arguments to the enum constructor.
 *
 * Q: enum.values vs enum.name?
 * A: Color.red.name → 'red' (String). Color.values → all constants.
 *    Color.values.byName('red') → Color.red (throws if invalid).
 *
 * Q: Can you switch on enums exhaustively?
 * A: Yes. With sealed/enums, the analyzer ensures all cases are covered
 *    when switching without a default (depending on context).
 */

void main() {
  // --- Classic enum ---
  final status = Status.pending;
  print('Status: $status, name: ${status.name}');

  switch (status) {
    case Status.pending:
      print('Waiting...');
    case Status.done:
      print('Finished!');
    case Status.failed:
      print('Error occurred.');
  }

  // --- Enhanced enum with fields, constructor, methods ---
  final planet = Planet.earth;
  print('${planet.label}: mass=${planet.massKg}, '
      'surface gravity=${planet.surfaceGravity.toStringAsFixed(2)} m/s²');

  for (final p in Planet.values) {
    print('  ${p.label} → ${p.describe()}');
  }

  // --- Parse from string (common interview scenario) ---
  final fromApi = Status.values.byName('done');
  print('Parsed from API string: $fromApi');

  // --- Enhanced enum implementing behavior per constant ---
  print('Traffic: ${Traffic.red.action}');
  print('Traffic: ${Traffic.green.action}');
}

// Classic enum — simple named constants
enum Status { pending, done, failed }

// Enhanced enum — each value carries data and behavior
enum Planet {
  mercury(3.303e+23, 2.4397e6, 'Mercury'),
  venus(4.869e+24, 6.0518e6, 'Venus'),
  earth(5.976e+24, 6.37814e6, 'Earth');

  const Planet(this.massKg, this.radiusM, this.label);

  final double massKg;
  final double radiusM;
  final String label;

  static const G = 6.67300E-11;

  double get surfaceGravity => G * massKg / (radiusM * radiusM);

  String describe() =>
      '$label — mass ${massKg.toStringAsExponential(2)} kg';
}

enum Traffic {
  red('Stop'),
  yellow('Slow down'),
  green('Go');

  const Traffic(this.action);
  final String action;
}
