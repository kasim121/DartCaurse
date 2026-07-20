/*
 * INTERVIEW: Optional Named Parameters {a, b}
 *
 * Q: How do named parameters work?
 * A: Wrapped in curly braces { }. Caller passes by name: fn(a: 1, b: 2).
 *    Order at call site does not matter.
 *
 * Q: required vs optional named?
 * A: {required int id} — must pass. {int page = 1} — optional with default.
 *
 * Q: Why use named parameters?
 * A: Self-documenting call sites, skip irrelevant args, many optional configs.
 *    Flutter widgets rely heavily on named params.
 *
 * Q: Rule for mixing with positional?
 * A: Positional (required then [optional]) first, named { } last.
 */

void main() {
  // All named — order flexible
  print(formatDate(day: 20, month: 7, year: 2026)); // 2026-07-20
  print(formatDate(year: 2026, month: 7, day: 20)); // same result

  // Optional named with defaults
  final p1 = Pagination();
  final p2 = Pagination(page: 3, size: 50);
  print('p1: page=${p1.page}, size=${p1.size}'); // page=1, size=20
  print('p2: page=${p2.page}, size=${p2.size}'); // page=3, size=50

  // Required named — compiler enforces
  connect(host: 'localhost', port: 8080);

  // COMPILE ERROR: connect(port: 8080); // missing required 'host'
}

String formatDate({required int day, required int month, required int year}) {
  final m = month.toString().padLeft(2, '0');
  final d = day.toString().padLeft(2, '0');
  return '$year-$m-$d';
}

class Pagination {
  final int page;
  final int size;
  final bool ascending;

  Pagination({this.page = 1, this.size = 20, this.ascending = true});
}

void connect({required String host, required int port, bool ssl = false}) {
  print('Connecting to ${ssl ? 'https' : 'http'}://$host:$port');
}
