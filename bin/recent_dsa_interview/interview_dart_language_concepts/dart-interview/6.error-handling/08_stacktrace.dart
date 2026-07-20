/*
 * INTERVIEW: StackTrace in catch
 *
 * Q: How do you get a StackTrace in catch?
 * A: catch (error, stackTrace) — second parameter is automatically provided.
 *
 * Q: What is StackTrace.current?
 * A: Captures the current call stack synchronously. Useful when creating custom errors.
 *
 * Q: Why log stack traces?
 * A: They show WHERE the error originated — critical for debugging async and nested calls.
 *
 * Q: StackTrace in async code?
 * A: Async errors may have shorter/different traces. Use Zone or FlutterError for full context.
 */

void main() {
  try {
    _serviceCall();
  } catch (e, st) {
    print('Error: $e');
    print('--- StackTrace ---');
    print(st);
    print('--- Parsed frames (first 4) ---');
    for (final line in st.toString().split('\n').take(4)) {
      print(line.trim());
    }
  }

  // StackTrace.current at throw site
  try {
    throwWithTrace();
  } catch (e, st) {
    print('\nCustom throw with StackTrace.current:');
    print(st.toString().split('\n').take(3).join('\n'));
  }
}

void _serviceCall() => _repositoryCall();

void _repositoryCall() {
  throw StateError('Database connection lost');
}

Never throwWithTrace() {
  final trace = StackTrace.current;
  throw Exception('Failed with trace:\n$trace');
}
