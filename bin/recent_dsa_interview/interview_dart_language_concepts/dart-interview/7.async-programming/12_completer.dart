/*
 * INTERVIEW: Completer — usage and misuse
 *
 * Q: What is a Completer?
 * A: Manual Future controller. YOU call complete() or completeError() when result is ready.
 *
 * Q: When to use?
 * A: Bridge callback-based APIs to Futures (streams, platform channels, event listeners).
 *
 * Q: Common misuse?
 * A: 1) Completing twice (throws StateError)
 *    2) Never completing (Future hangs forever)
 *    3) Using Completer when async/await or Stream is simpler
 *
 * Q: completer.future?
 * A: The Future consumers await. Complete it exactly once.
 */

import 'dart:async';

Future<void> main() async {
  // Correct usage — wrap callback API
  final user = await fetchUserViaCallback(id: 1);
  print('User: $user');

  // Misuse demo — double complete throws
  final bad = Completer<String>();
  bad.complete('first');
  try {
    bad.complete('second'); // StateError: Future already completed
  } catch (e) {
    print('Double complete error: $e');
  }

  // Always handle errors
  final safe = Completer<int>();
  safe.completeError(Exception('Something failed'));
  try {
    await safe.future;
  } catch (e) {
    print('Completer error propagated: $e');
  }
}

Future<Map<String, dynamic>> fetchUserViaCallback({required int id}) {
  final completer = Completer<Map<String, dynamic>>();

  // Simulates legacy callback API
  _legacyLoadUser(id, onSuccess: (data) {
    if (!completer.isCompleted) completer.complete(data);
  }, onError: (e) {
    if (!completer.isCompleted) completer.completeError(e);
  });

  return completer.future;
}

void _legacyLoadUser(
  int id, {
  required void Function(Map<String, dynamic>) onSuccess,
  required void Function(Object) onError,
}) {
  Future.delayed(Duration(milliseconds: 50), () {
    if (id <= 0) {
      onError(ArgumentError('Invalid id'));
    } else {
      onSuccess({'id': id, 'name': 'User$id'});
    }
  });
}
