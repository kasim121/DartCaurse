/*
DO-WHILE vs WHILE (INTERVIEW)

What it is:
- while: checks condition FIRST, body may never run.
- do-while: runs body FIRST, then checks condition (runs at least once).

Why it matters:
Use do-while when you need guaranteed first execution — menus, retries,
input validation loops ("ask until valid").

Common Q&A:
- while (cond) { } → 0 iterations if cond is false initially.
- do { } while (cond); → always 1+ iterations.
- Dart do-while requires trailing semicolon: do { } while (x);
- Prefer while when zero iterations is valid; do-while when it is not.
*/

void main() {
  print('=== while loop (may run 0 times) ===');
  var i = 10;
  while (i < 5) {
    print('while body: i = $i');
    i++;
  }
  print('while finished without entering body\n');

  print('=== do-while loop (runs at least once) ===');
  var j = 10;
  do {
    print('do-while body: j = $j');
    j++;
  } while (j < 5);
  print('do-while finished after one iteration\n');

  // --- Practical: menu / retry pattern ---
  print('=== Practical: execute then validate ===');
  var attempts = 0;
  do {
    attempts++;
    print('Attempt $attempts: processing...');
  } while (attempts < 3);
}
