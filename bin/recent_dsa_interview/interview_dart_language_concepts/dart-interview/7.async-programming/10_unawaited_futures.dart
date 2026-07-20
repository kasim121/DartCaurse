/*
 * INTERVIEW: Unawaited futures
 *
 * Q: What is an unawaited future?
 * A: A Future started but not awaited or chained — errors may become uncaught silent failures.
 *
 * Q: Why dangerous?
 * A: Exceptions in unawaited Futures bypass enclosing try/catch unless Zone/runZonedGuarded catches them.
 *
 * Q: What is unawaited() from dart:async?
 * A: Explicitly marks a Future as intentionally fire-and-forget; satisfies linter (unawaited_futures).
 *
 * Q: Best practice?
 * A: Always await, return, or chain (.then/catchError). Use unawaited() only with documented reason + error handler.
 */

import 'dart:async';

Future<void> main() async {
  print('Starting work');

  // BAD pattern (do not copy):
  // unawaited(_someFuture()); // errors bypass enclosing try/catch

  // GOOD: await ensures error propagates
  try {
    await _fireAndForgetGood();
  } catch (e) {
    print('Caught from awaited future: $e');
  }

  // OK: explicitly unawaited with error handling inside
  unawaited(_fireAndForgetHandled());

  await Future.delayed(Duration(milliseconds: 100));
  print('Main done');
}

Future<void> _fireAndForgetGood() async {
  await Future.delayed(Duration(milliseconds: 20));
  throw Exception('This was awaited');
}

Future<void> _fireAndForgetHandled() async {
  try {
    await Future.delayed(Duration(milliseconds: 30));
    throw Exception('Handled inside');
  } catch (e) {
    print('Self-handled unawaited error: $e');
  }
}
