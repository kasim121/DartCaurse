import 'dart:async';

/*
 * INTERVIEW: StreamController — lifecycle, add, close, sink
 *
 * Q: What is a StreamController?
 * A: A factory for creating a Stream and feeding events into it manually.
 *
 * Q: What is controller.sink?
 * A: A StreamSink — use sink.add(), sink.addError(), sink.close().
 *    Semantically cleaner than calling add/close on the controller directly.
 *
 * Q: What happens if you add after close?
 * A: add() throws StateError. Always close when done to release resources.
 *
 * Q: Single vs broadcast controller?
 * A: StreamController() → single-subscription.
 *    StreamController.broadcast() → multiple listeners allowed.
 */

void main() async {
  final controller = StreamController<String>();

  // Consumer attaches before events are produced
  final sub = controller.stream.listen(
    (data) => print('received: $data'),
    onError: (e) => print('error: $e'),
    onDone: () => print('stream closed'),
  );

  // Produce events via controller or sink (equivalent)
  controller.add('hello');
  controller.sink.add('world');

  // Errors propagate to onError / listen's onError
  controller.sink.addError('something broke');

  // close() emits done, prevents further adds
  await controller.sink.close();
  await sub.cancel();

  print('isClosed: ${controller.isClosed}'); // true
}
