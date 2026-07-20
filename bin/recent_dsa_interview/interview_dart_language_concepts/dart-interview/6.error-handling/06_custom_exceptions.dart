/*
 * INTERVIEW: Custom Exception classes
 *
 * Q: How do you create a custom exception?
 * A: Implement Exception (marker interface) or extend existing exception types.
 *    Add fields for context (code, message). Override toString() for readable output.
 *
 * Q: Exception vs custom class?
 * A: Custom exceptions let callers use "on NetworkException" for targeted handling.
 *
 * Q: Should custom exceptions extend Error?
 * A: No — use Exception for recoverable domain failures. Error is for unrecoverable bugs.
 *
 * Q: Factory constructor for exceptions?
 * A: Common pattern: NetworkException.timeout(), NetworkException.notFound() for clarity.
 */

void main() {
  try {
    _fetchUser(id: -1);
  } on ApiException catch (e) {
    print('ApiException [${e.code}]: ${e.message}');
  }

  try {
    _fetchUser(id: 999);
  } on ApiException catch (e) {
    print('ApiException [${e.code}]: ${e.message}');
  }

  try {
    final user = _fetchUser(id: 1);
    print('Fetched: $user');
  } on ApiException catch (e) {
    print('Unexpected: $e');
  }
}

Map<String, dynamic> _fetchUser({required int id}) {
  if (id < 0) {
    throw ApiException.invalidInput('User id must be positive');
  }
  if (id == 999) {
    throw ApiException.notFound('User $id not found');
  }
  return {'id': id, 'name': 'Alice'};
}

class ApiException implements Exception {
  final int code;
  final String message;

  ApiException(this.code, this.message);

  ApiException.invalidInput(String message) : this(400, message);
  ApiException.notFound(String message) : this(404, message);

  @override
  String toString() => 'ApiException($code): $message';
}
