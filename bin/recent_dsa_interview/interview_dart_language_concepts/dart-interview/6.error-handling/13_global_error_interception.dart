/*
 * INTERVIEW: Global error interception (Dart Zone demo)
 *
 * Q: How does Flutter handle global errors?
 * A: FlutterError.onError (framework errors), PlatformDispatcher.onError (platform/async),
 *    runZonedGuarded (uncaught zone errors). Often all three are wired in main().
 *
 * Q: Can we demo FlutterError without Flutter?
 * A: Partially — this file simulates the layered approach using Zone + custom error dispatcher.
 *    In Flutter: FlutterError.onError = (details) => log(details.exception);
 *
 * Q: Why multiple handlers?
 * A: Different error sources — widget build, platform channels, async gaps — need different pipelines.
 *
 * Q: Should global handlers swallow errors?
 * A: Log/report them, then decide: recover vs rethrow vs exit. Never silently ignore in production.
 */

import 'dart:async';

void main() async {
  // Simulates app-wide error pipeline (Dart-only; Flutter adds FlutterError.onError)
  _installGlobalErrorHandlers();

  runZonedGuarded(() async {
    print('App running in guarded zone');

    // Layer 1: local try/catch handles expected errors
    try {
      _parseConfig('bad-json');
    } catch (e) {
      _reportError('Local catch', e, StackTrace.current);
    }

    // Layer 2: uncaught async — Zone guarded handler catches
    Future(() => throw StateError('Uncaught async bug'));

    await Future.delayed(Duration(milliseconds: 100));
  }, (error, stack) {
    _reportError('runZonedGuarded', error, stack);
  });

  await Future.delayed(Duration(milliseconds: 200));
}

void _installGlobalErrorHandlers() {
  // In Flutter you would also set:
  // FlutterError.onError = (details) => _reportError('FlutterError', details.exception, details.stack);
  // PlatformDispatcher.instance.onError = (error, stack) { ...; return true; };

  print('Global error handlers installed (Zone-based demo)');
}

void _parseConfig(String input) {
  if (input != 'valid-json') {
    throw FormatException('Invalid config: $input');
  }
}

void _reportError(String source, Object error, StackTrace stack) {
  print('[$source] $error (${error.runtimeType})');
  print('  at ${stack.toString().split('\n').elementAt(1).trim()}');
}
