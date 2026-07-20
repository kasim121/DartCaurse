/*
 * INTERVIEW: Result / Either pattern (no external package)
 *
 * Q: Why Result/Either instead of throw?
 * A: Makes failure explicit in the return type. Callers MUST handle both success and failure.
 *
 * Q: Either vs Result?
 * A: Either<L, R> — left OR right. Result<T> — success(T) OR failure(E). Same idea, different naming.
 *
 * Q: How without packages?
 * A: Sealed class (Dart 3) or abstract class with private subclasses for Success/Failure.
 *
 * Q: When preferred over exceptions?
 * A: Expected failures (validation, not-found) in functional/pure code paths.
 */

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

final class Failure<T> extends Result<T> {
  final String message;
  const Failure(this.message);
}

void main() {
  for (final input in ['10', '0', 'abc']) {
    final result = safeDivide(input, '2');
    switch (result) {
      case Success(value: final v):
        print('"$input" / 2 = $v');
      case Failure(message: final msg):
        print('"$input" / 2 failed: $msg');
    }
  }
}

Result<double> safeDivide(String a, String b) {
  final parsedA = int.tryParse(a);
  final parsedB = int.tryParse(b);

  if (parsedA == null || parsedB == null) {
    return Failure('Invalid number format');
  }
  if (parsedB == 0) {
    return Failure('Division by zero');
  }
  return Success(parsedA / parsedB);
}
