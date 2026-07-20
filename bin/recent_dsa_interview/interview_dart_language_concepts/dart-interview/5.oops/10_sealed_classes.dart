/*
 * INTERVIEW: Sealed Classes & Exhaustive Switch
 *
 * Q: What is a sealed class in Dart 3?
 * A: Restricts which classes can extend/implement it — only classes in
 *    the SAME library (file) can be subtypes. Enables exhaustive switches.
 *
 * Q: sealed vs abstract?
 * A: abstract can be extended anywhere. sealed limits subtypes to the
 *    library, so the compiler knows ALL possible subtypes.
 *
 * Q: What is exhaustive switch?
 * A: When switching on a sealed type, every subtype must be handled.
 *    No default needed — analyzer verifies completeness.
 *
 * Q: sealed class vs enum?
 * A: enum = fixed singleton values. sealed = class hierarchy with data,
 *    different fields per subtype (like algebraic data types).
 */

void main() {
  final results = <ApiResult>[
    ApiSuccess('User loaded', {'id': 1, 'name': 'Alice'}),
    ApiLoading(),
    ApiError('Network timeout', code: 408),
  ];

  for (final result in results) {
    print(handleResult(result));
  }

  // Pattern matching on sealed subtypes
  final result = ApiSuccess('OK', {'count': 42});
  if (result case ApiSuccess(message: final msg, data: {'count': var c})) {
    print('Parsed: $msg, count=$c');
  }
}

// sealed — subtypes MUST be in this same file/library
sealed class ApiResult {}

class ApiSuccess extends ApiResult {
  ApiSuccess(this.message, this.data);
  final String message;
  final Map<String, Object?> data;
}

class ApiError extends ApiResult {
  ApiError(this.message, {this.code});
  final String message;
  final int? code;
}

class ApiLoading extends ApiResult {}

// Exhaustive switch — compiler ensures all subtypes covered
String handleResult(ApiResult result) => switch (result) {
      ApiSuccess(message: final msg) => '✅ $msg',
      ApiError(message: final msg, code: final c) =>
        '❌ $msg${c != null ? ' (code $c)' : ''}',
      ApiLoading() => '⏳ Loading...',
    };
