/*
 * INTERVIEW: Full try / catch / finally flow
 *
 * Q: Execution order in try/catch/finally?
 * A: try runs → on throw, matching catch runs → finally ALWAYS runs last.
 *
 * Q: Does finally run if try returns?
 * A: Yes. finally executes before the return actually completes to the caller.
 *
 * Q: Can you have try/finally without catch?
 * A: Yes. Exception propagates after finally cleanup runs.
 *
 * Q: try / on / catch / finally — valid?
 * A: Yes. Order: try { } on Type catch (e) { } catch (e) { } finally { }
 */

void main() {
  print('=== Case 1: success ===');
  print('Result: ${_safeDivide(10, 2)}');

  print('\n=== Case 2: caught error ===');
  print('Result: ${_safeDivide(10, 0)}');

  print('\n=== Case 3: try/finally, no catch ===');
  try {
    _openAndMaybeFail(fail: true);
  } catch (e) {
    print('Propagated to caller: $e');
  }

  print('\nAll cases done');
}

double _safeDivide(num a, num b) {
  try {
    if (b == 0) throw ArgumentError('Division by zero');
    return a / b;
  } on ArgumentError catch (e) {
    print('catch: $e');
    return double.nan;
  } finally {
    print('finally: cleanup after divide($a, $b)');
  }
}

void _openAndMaybeFail({required bool fail}) {
  try {
    print('try: resource opened');
    if (fail) throw StateError('Simulated failure');
    print('try: work completed');
  } finally {
    print('finally: resource closed (no catch in this function)');
  }
}
