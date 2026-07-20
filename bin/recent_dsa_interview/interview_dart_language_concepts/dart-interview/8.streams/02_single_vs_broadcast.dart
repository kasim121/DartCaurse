import 'dart:async';

/*
 * INTERVIEW: Single-Subscription vs Broadcast Streams
 *
 * Q: What is a single-subscription stream?
 * A: Allows only ONE listener. A second listen() throws StateError.
 *    Most file/network streams are single-subscription.
 *
 * Q: What is a broadcast stream?
 * A: Allows multiple listeners. Events are delivered to all active listeners.
 *    Late listeners miss events emitted before they subscribed.
 *
 * Q: When to use broadcast?
 * A: UI event buses, shared state notifications, or when multiple widgets
 *    need the same stream (e.g. StreamController.broadcast()).
 *
 * Q: Can you convert between them?
 * A: stream.asBroadcastStream() wraps a single-subscription stream, but
 *    replay is NOT automatic — late listeners still miss past events.
 */

void main() async {
  // --- Single-subscription ---
  final single = Stream.fromIterable([10, 20, 30]);

  single.listen((v) => print('single listener 1: $v'));
  // single.listen((v) => print('second')); // StateError — only one listener

  await Future.delayed(Duration.zero); // let events drain

  // --- Broadcast ---
  final controller = StreamController<int>.broadcast();
  controller.stream.listen((v) => print('broadcast A: $v'));
  controller.stream.listen((v) => print('broadcast B: $v'));

  controller.add(1);
  controller.add(2);

  // Late listener — misses 1 and 2
  controller.stream.listen((v) => print('broadcast C (late): $v'));
  controller.add(3);

  await controller.close();
}
