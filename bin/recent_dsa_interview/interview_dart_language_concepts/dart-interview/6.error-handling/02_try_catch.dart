/*
 * INTERVIEW: try / catch basics
 *
 * Q: What is try/catch for?
 * A: try — wrap code that may throw. catch — handle the throwable and prevent a crash.
 *
 * Q: What is the catch clause signature?
 * A: catch (error) or catch (error, stackTrace). Use stackTrace for logging/debugging.
 *
 * Q: What happens if no catch matches?
 * A: The exception propagates up the call stack. If unhandled, the isolate terminates (or Zone handler catches it).
 *
 * Q: Can catch block itself throw?
 * A: Yes — the new exception replaces the original unless you use rethrow.
 */

void main() {
  print('Before try');

  try {
    final value = int.parse('not-a-number'); // throws FormatException
    print('Parsed: $value'); // never reached
  } catch (e, st) {
    // Catches ANY thrown object
    print('Error: $e');
    print('Type: ${e.runtimeType}');
    print('Stack (first line): ${st.toString().split('\n').first}');
  }

  print('After try — program did not crash');

  // Nested try/catch
  try {
    _riskyOperation();
  } catch (e) {
    print('Outer caught: $e');
  }
}

void _riskyOperation() {
  try {
    throw ArgumentError('negative value');
  } catch (e) {
    print('Inner caught: $e');
    throw Exception('Wrapped failure'); // re-throws as new exception
  }
}
