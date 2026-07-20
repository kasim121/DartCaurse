/*
 * INTERVIEW: runZonedGuarded — uncaught async errors
 *
 * Q: What problem does runZonedGuarded solve?
 * A: Uncaught errors in async callbacks (Future, Timer) bypass try/catch. This catches them globally in the zone.
 *
 * Q: Signature?
 * A: runZonedGuarded(body, (error, stack) { ... }) — error handler runs for unhandled async/sync throws in zone.
 *
 * Q: Does it replace try/catch?
 * A: No — use try/catch for expected local errors. runZonedGuarded is a safety net for uncaught ones.
 *
 * Q: Flutter equivalent?
 * A: FlutterError.onError + PlatformDispatcher.instance.onError + runZonedGuarded together.
 */

import 'dart:async';

void main() async {
  runZonedGuarded(() async {
    print('Zone started');

    // Sync throw — caught by guarded handler
    // throw StateError('Sync uncaught');

    // Async throw — NOT caught by outer try/catch without Zone
    Future(() => throw Exception('Async uncaught error'));

    await Future.delayed(Duration(milliseconds: 100));
    print('Zone body finished');
  }, (error, stack) {
    print('runZonedGuarded caught: $error');
    print('Stack top: ${stack.toString().split('\n').first}');
  });

  await Future.delayed(Duration(milliseconds: 200));
  print('App continues after guarded error');
}
