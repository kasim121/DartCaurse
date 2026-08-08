import 'dart:async';

/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Stream is for continuous async events.
Future gives one value. Stream gives many values over time.
Single-subscription has one listener.
Broadcast allows many listeners."
==========================================================
*/

/*
==========================================================
STREAM — Interview notes
==========================================================

1) What is Stream?
A Stream is continuous asynchronous data/events over time.

Future = one-time result
Stream = live event pipe

2) Why use Stream?
- Internet connected / disconnected
- Push notifications
- Live location / chat / sensors

3) How Stream works
Stream source → .listen() or StreamBuilder → handle events
→ cancel with StreamSubscription

4) Stream types
A) Single-subscription — only ONE listener
   Best for: one screen flow (download progress)

B) Broadcast — MANY listeners
   Best for: app-wide events (internet, FCM)

5) StreamSubscription
final sub = stream.listen((event) { ... });
sub.cancel(); // avoid memory leaks

6) Speaking answer
"Stream is for continuous async events. Future gives one
value; Stream gives many over time. Single-subscription =
one listener. Broadcast = many listeners."

Memory tip:
Single-subscription = one listener, one flow
Broadcast = many listeners, app-wide live events
==========================================================
*/

void main() async {
  print('=== Single-subscription Stream ===');
  // input: numbers 1,2,3
  final single = Stream<int>.fromIterable([1, 2, 3]);
  await for (final n in single) {
    print(n); // output: 1 then 2 then 3
  }

  print('\n=== Broadcast Stream ===');
  final controller = StreamController<String>.broadcast();

  // input: two listeners on same broadcast stream
  final sub1 = controller.stream.listen((e) => print('L1: $e'));
  final sub2 = controller.stream.listen((e) => print('L2: $e'));

  controller.add('online'); // output: L1: online / L2: online
  controller.add('offline'); // output: L1: offline / L2: offline

  await Future.delayed(const Duration(milliseconds: 50));
  await sub1.cancel();
  await sub2.cancel();
  await controller.close();
  // TRACE: cancel subscriptions to avoid memory leaks
}
