import 'dart:async';

/*
 * INTERVIEW: Subscription Memory Leaks
 *
 * Q: Why do stream subscriptions cause memory leaks?
 * A: A live subscription holds references to the listener closure, the stream,
 *    and often the widget/controller that created it. GC cannot collect them.
 *
 * Q: When must you cancel?
 * A: Always cancel in dispose() (Flutter), finally blocks, or when the
 *    listener is no longer needed — especially for broadcast/long-lived streams.
 *
 * Q: What if you forget cancel?
 * A: Events keep firing, callbacks run on disposed objects, memory stays allocated.
 *
 * Q: Best practices?
 * A: Store StreamSubscription, cancel in cleanup, prefer await for (auto-cancels
 *    when scope exits), or use StreamBuilder which manages lifecycle in Flutter.
 */

class DataService {
  final _controller = StreamController<int>.broadcast();

  Stream<int> get updates => _controller.stream;

  void emit(int value) => _controller.add(value);

  void dispose() => _controller.close();
}

void main() async {
  final service = DataService();

  // BAD pattern — subscription never cancelled (leak in real apps)
  // service.updates.listen((v) => print('leaked listener: $v'));

  // GOOD — keep reference and cancel when done
  final sub = service.updates.listen((v) => print('active listener: $v'));

  service.emit(1);
  service.emit(2);
  await Future<void>.delayed(Duration.zero); // let broadcast events deliver

  await sub.cancel(); // releases listener + breaks reference chain
  print('subscription cancelled');

  // await for auto-cancels when the loop exits — no manual cancel needed
  final single = Stream.fromIterable([10, 20]);
  await for (final v in single) {
    print('await for: $v');
  }
  // subscription implicitly cancelled here

  service.dispose();
}
