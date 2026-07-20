/*
 * INTERVIEW: throw vs rethrow
 *
 * Q: What does throw do inside catch?
 * A: throw e — throws the caught object BUT resets the stack trace to this location.
 *
 * Q: What does rethrow do?
 * A: rethrow — re-throws the SAME exception preserving the ORIGINAL stack trace.
 *
 * Q: When to use rethrow?
 * A: When you log/wrap context in catch but want upstream handlers to see the original trace.
 *
 * Q: throw vs rethrow interview one-liner?
 * A: "rethrow keeps the original stack trace; throw starts a new one."
 */

void main() {
  print('=== throw (loses original trace top) ===');
  try {
    _lowLevelWithThrow();
  } catch (e, st) {
    print('Caught: $e');
    print('Top of stack: ${st.toString().split('\n').take(3).join('\n')}');
  }

  print('\n=== rethrow (preserves original trace) ===');
  try {
    _lowLevelWithRethrow();
  } catch (e, st) {
    print('Caught: $e');
    print('Top of stack: ${st.toString().split('\n').take(3).join('\n')}');
  }
}

void _lowLevelWithThrow() {
  try {
    throw FormatException('Original error at low level');
  } catch (e) {
    print('Middle layer logging: $e');
    throw e; // NEW stack trace starts here (middle layer)
  }
}

void _lowLevelWithRethrow() {
  try {
    throw FormatException('Original error at low level');
  } catch (e) {
    print('Middle layer logging: $e');
    rethrow; // Original stack trace preserved
  }
}
