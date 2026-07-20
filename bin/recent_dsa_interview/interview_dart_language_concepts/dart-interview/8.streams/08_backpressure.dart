import 'dart:async';

/*
 * INTERVIEW: Backpressure Basics
 *
 * Q: What is backpressure?
 * A: When a producer emits events faster than the consumer can process them.
 *    Without flow control, memory grows or events pile up unbounded.
 *
 * Q: How does Dart handle backpressure?
 * A: Single-subscription streams pause the producer when the listener's
 *    buffer is full. The listener calls subscription.pause() / resume().
 *
 * Q: Do broadcast streams support backpressure?
 * A: No — events are pushed to all listeners regardless. Use buffering,
 *    throttling, or a single-subscription pipeline for flow control.
 *
 * Q: Interview tip?
 * A: Mention pause/resume on StreamSubscription and that async* yield
 *    naturally respects listener readiness.
 */

void main() async {
  final controller = StreamController<int>();

  final sub = controller.stream.listen((value) async {
    print('  processing $value (slow)...');
    await Future.delayed(Duration(milliseconds: 100));
    print('  done $value');
  });

  // Emit faster than consumer can handle
  for (var i = 1; i <= 5; i++) {
    controller.add(i);
  }

  // Without pause/resume, all 5 are queued immediately.
  // Demonstrate manual backpressure: pause while "busy"
  print('pausing subscription after first event');
  sub.pause();

  await Future.delayed(Duration(milliseconds: 250));
  print('resuming subscription');
  sub.resume();

  await Future.delayed(Duration(milliseconds: 600));
  await sub.cancel();
  await controller.close();
}
