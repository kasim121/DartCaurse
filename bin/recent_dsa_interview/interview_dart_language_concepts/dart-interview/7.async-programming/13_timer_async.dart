/*
 * INTERVIEW: Timer and Timer.periodic
 *
 * Q: Timer vs Future.delayed?
 * A: Both schedule on event queue. Timer gives a cancelable handle; periodic repeats.
 *
 * Q: Timer.run?
 * A: Shorthand for one-shot Timer — runs callback on next event loop turn.
 *
 * Q: Timer.periodic?
 * A: Repeats every duration until cancelled. Watch for memory leaks — always cancel in dispose.
 *
 * Q: Accuracy?
 * A: Timers are NOT real-time. Delayed if event loop is busy (long sync work blocks timers).
 */

import 'dart:async';

Future<void> main() async {
  // One-shot Timer
  final oneShot = Timer(Duration(milliseconds: 100), () {
    print('One-shot Timer fired');
  });
  print('One-shot scheduled, id: ${oneShot.isActive}');

  // Timer.run — next event turn
  Timer.run(() => print('Timer.run — next event'));

  // Periodic Timer
  var tick = 0;
  final periodic = Timer.periodic(Duration(milliseconds: 80), (timer) {
    tick++;
    print('Periodic tick $tick');
    if (tick >= 3) {
      timer.cancel(); // MUST cancel to prevent leak
      print('Periodic cancelled');
    }
  });

  await Future.delayed(Duration(milliseconds: 400));
  print('Main finished, periodic active: ${periodic.isActive}');
}
