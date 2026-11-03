// ============================================================
// SEALED CLASS IN DART
// WHAT, HOW, WHY, WITH AND WITHOUT
// ============================================================

// DEFINITION:
// A sealed class restricts its direct subtypes to the same
// Dart library. It is implicitly abstract and allows Dart
// to check whether switch statements/expressions handle
// every possible subtype.
//
// AVAILABLE SINCE: Dart 3
//
// WHY USE IT?
// 1. Represent a fixed set of possible states.
// 2. Improve type safety.
// 3. Support exhaustive pattern matching.
// 4. Avoid accidentally missing a known state.
// 5. Make API and BLoC state handling easier to maintain.

void main() {
  // ==========================================================
  // 1. WITHOUT SEALED CLASS
  // ==========================================================

  // An ordinary abstract class can be extended by classes
  // in other libraries.
  //
  // The compiler cannot assume that all possible subclasses
  // are declared in the current library.

  AbstractApiState abstractState = AbstractLoading();

  print(getAbstractMessage(abstractState));

  // Example output:
  // Loading...

  // ==========================================================
  // 2. WITH SEALED CLASS
  // ==========================================================

  // Dart knows the direct subtypes of SealedApiState:
  // SealedLoading, SealedSuccess and SealedError.

  SealedApiState sealedState = SealedSuccess("Kasim");

  print(getSealedMessage(sealedState));

  // Output:
  // Success: Kasim

  // ==========================================================
  // 3. DIFFERENT STATES WITH DIFFERENT DATA
  // ==========================================================

  SealedApiState loading = SealedLoading();
  SealedApiState success = SealedSuccess("Employee details");
  SealedApiState error = SealedError("Network error");

  print(getSealedMessage(loading));
  print(getSealedMessage(success));
  print(getSealedMessage(error));

  // Output:
  // Loading...
  // Success: Employee details
  // Error: Network error

  // ==========================================================
  // 4. SEALED CLASS CANNOT BE INSTANTIATED DIRECTLY
  // ==========================================================

  // SealedApiState() is invalid because a sealed class
  // is implicitly abstract.
  //
  // Instead, instantiate one of its concrete subtypes.

  // ==========================================================
  // 5. WHY EXHAUSTIVE SWITCHING MATTERS
  // ==========================================================

  // Every known subtype is handled explicitly.
  //
  // If a new direct subtype is added to SealedApiState,
  // Dart can report that this switch is no longer exhaustive.

  String message = switch (sealedState) {
    SealedLoading() => "Loading",
    SealedSuccess(data: final data) => "Success: $data",
    SealedError(message: final message) => "Error: $message",
  };

  print(message);

  // ==========================================================
  // 6. EDGE CASE: WILDCARD CASE
  // ==========================================================

  String safeMessage = switch (sealedState) {
    SealedLoading() => "Loading",
    SealedSuccess(data: final data) => "Success: $data",
    SealedError(message: final message) => "Error: $message",
    _ => "Unknown state",
  };

  print(safeMessage);

  // The wildcard (_) handles remaining values.
  // However, it can hide the need to explicitly handle
  // a newly introduced subtype.
  //
  // Prefer explicit cases when every state matters.
}

// ============================================================
// WITHOUT SEALED: ABSTRACT CLASS
// ============================================================

// An abstract class prevents direct instantiation.
// It does NOT restrict direct subtypes to the same library.

abstract class AbstractApiState {}

class AbstractLoading extends AbstractApiState {}

class AbstractSuccess extends AbstractApiState {
  final String data;

  AbstractSuccess(this.data);
}

class AbstractError extends AbstractApiState {
  final String message;

  AbstractError(this.message);
}

String getAbstractMessage(AbstractApiState state) {
  // A default case is needed because other subtypes could
  // exist outside this library.
  return switch (state) {
    AbstractLoading() => "Loading...",
    AbstractSuccess(data: final data) => "Success: $data",
    AbstractError(message: final message) => "Error: $message",
    _ => "Unknown state",
  };
}

// ============================================================
// WITH SEALED: RESTRICTED SUBTYPES
// ============================================================

sealed class SealedApiState {}

class SealedLoading extends SealedApiState {}

class SealedSuccess extends SealedApiState {
  final String data;

  SealedSuccess(this.data);
}

class SealedError extends SealedApiState {
  final String message;

  SealedError(this.message);
}

String getSealedMessage(SealedApiState state) {
  // All direct subtypes are known to the compiler.
  // No wildcard is required because every case is covered.

  return switch (state) {
    SealedLoading() => "Loading...",
    SealedSuccess(data: final data) => "Success: $data",
    SealedError(message: final message) => "Error: $message",
  };
}

// ============================================================
// IMPORTANT EDGE CASES
// ============================================================

// 1. A sealed class cannot be instantiated directly.
//
// 2. A direct subtype must be declared in the same Dart library.
//    Different files can belong to the same library using
//    library/part directives.
//
// 3. An existing direct subtype may have further subclasses
//    outside the library, depending on its own class modifier.
//
// 4. Adding a new direct subtype can make an exhaustive switch
//    non-exhaustive.
//
// 5. Using a wildcard can prevent that switch from reporting
//    an unhandled subtype.
//
// 6. An abstract class and a sealed class are not equivalent.
//    Abstract controls instantiation; sealed restricts direct
//    subtypes and enables exhaustive checking.
