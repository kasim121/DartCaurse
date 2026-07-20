/*
 * INTERVIEW: throw — Error vs Exception
 *
 * Q: What does throw do?
 * A: It raises a throwable object, unwinding the call stack until a matching catch is found.
 *
 * Q: Error vs Exception — what's the difference?
 * A: Exception — expected failures you can recover from (FormatException, IOException).
 *    Error — serious bugs / VM failures you usually should NOT catch (OutOfMemoryError, StackOverflowError).
 *
 * Q: Can you throw anything?
 * A: Any non-null object. Convention: throw Exception or custom subclasses. Avoid throwing Strings.
 *
 * Q: throw vs assert?
 * A: assert is stripped in production (release mode). throw always runs and propagates at runtime.
 */

void main() {
  // Throw a built-in Exception
  try {
    throw FormatException('Invalid date format');
  } on FormatException catch (e) {
    print('Caught Exception: $e');
  }

  // Throw a custom object (valid but not recommended style)
  try {
    throw StateError('Bad state — treat as Error-like bug');
  } catch (e) {
    print('Caught: $e (${e.runtimeType})');
  }

  // Demonstrate Error — catch only if you truly must; usually let it crash
  try {
    _causeStackOverflow(0);
  } on StackOverflowError catch (e) {
    print('Caught Error: $e');
  }

  print('Program continues after handled throws');
}

void _causeStackOverflow(int depth) {
  _causeStackOverflow(depth + 1); // StackOverflowError when stack is exhausted
}
