/*
 * INTERVIEW: Future lifecycle — then / catchError / whenComplete
 *
 * Q: Future states?
 * A: Uncompleted (pending) → completed with value OR completed with error.
 *
 * Q: then(onValue)?
 * A: Runs when Future succeeds. Returns new Future (chainable).
 *
 * Q: catchError(onError)?
 * A: Handles error. Must come after then or use catchError first in chain for error-only path.
 *
 * Q: whenComplete?
 * A: Runs on success OR failure (like finally). Does not receive value; use for cleanup.
 */

import 'dart:async';

Future<void> main() async {
  // Success chain
  await fetchData(success: true)
      .then((data) {
        print('then: got $data');
        return data.length;
      })
      .then((len) => print('then: length = $len'))
      .whenComplete(() => print('whenComplete: success path done'));

  print('---');

  // Error chain
  await fetchData(success: false)
      .then((data) => print('then: $data'))
      .catchError((e) => print('catchError: $e'))
      .whenComplete(() => print('whenComplete: error path done'));
}

Future<String> fetchData({required bool success}) {
  return Future.delayed(
    Duration(milliseconds: 50),
    () {
      if (!success) throw Exception('Network failure');
      return 'payload';
    },
  );
}
