/*
 * INTERVIEW: final keyword vs finally block (common confusion)
 *
 * Q: Does "final" in try/catch/finally refer to the final keyword?
 * A: NO. "finally" is a block keyword. "final" is a variable modifier (assign once).
 *    Interviewers often ask this to check if you confuse two unrelated language features.
 *
 * Q: What does the final keyword do?
 * A: Declares a variable that is assigned exactly once. Reference cannot be reassigned.
 *    For objects, the reference is fixed but the object's contents may still mutate.
 *
 * Q: What does the finally block do?
 * A: Runs ALWAYS after try (and catch if present), whether success or failure.
 *    Used for cleanup: closing files, releasing locks, resetting flags.
 *
 * Q: Can finally block override a return from try?
 * A: If finally also returns, its return value wins. Avoid returning from finally.
 */

void main() {
  // --- final keyword demo ---
  final name = 'Alice';
  // name = 'Bob'; // COMPILE ERROR — cannot reassign final variable

  final scores = <int>[10, 20];
  scores.add(30); // OK — list contents can change; reference is final

  print('final name: $name, scores: $scores');

  // --- finally block demo ---
  print('\n--- Success path ---');
  _readWithCleanup(success: true);

  print('\n--- Failure path ---');
  try {
    _readWithCleanup(success: false);
  } catch (e) {
    print('Caller caught: $e');
  }
}

String _readWithCleanup({required bool success}) {
  try {
    print('try: opening resource');
    if (!success) throw Exception('Read failed');
    return 'data';
  } catch (e) {
    print('catch: handling $e');
    rethrow;
  } finally {
    // Runs even after catch + rethrow
    print('finally: closing resource (always runs)');
  }
}
