import 'dart:async';

/*
==========================================================
SPEAKING ANSWER — Stream
==========================================================

A) SPEAKING PARAGRAPH (say this to convince interviewer)
----------------------------------------------------------
A **Stream** represents a sequence of values that can come **over time**.

We use `Stream` when we need to receive multiple values, such as live location updates, chat messages,
Firebase data, or continuous sensor data.

Unlike a `Future`, which completes only once, a `Stream` can provide **multiple values over time**.

To work with a Stream, we can use `async*` to create a Stream and `yield` to send values. 
We can use `await for` to receive the values one by one.

The main idea is that **a Stream keeps providing values until it is completed or cancelled**.

So, **Future → one result later, Stream → multiple results over time.**



"A Stream is a sequence of asynchronous events over time.
Unlike Future, which gives one result, Stream can give many values
one after another.

We use Stream for continuous events like internet on/off,
push notifications, chat messages, or download progress.
For example, internet can go online, then offline, then online again.
This is not one-time result, so Future is not enough here — I use Stream.

Future is like login API — one response, then done.
Stream is like a live pipe — events keep coming over time.

To work with Stream, I listen using .listen() or StreamBuilder.
.listen() gives me StreamSubscription.
Each time a new event comes, my callback runs.
And when screen is closed, I must cancel the subscription,
otherwise memory leak can happen.

There are two types of Stream.
Single-subscription allows only one listener —
good for one screen flow like download progress.
Broadcast allows many listeners —
good for app-wide events like internet status or FCM,
so Home and Leave screens can both listen together.

In UI, StreamBuilder is fine for simple cases.
In my project, for internet and Firebase events, I mostly use
broadcast stream with .listen(), then update UI with notifyListeners."

Code idea — Future vs Stream:
  // Future = one time
  Future<String> login() async {
    return 'Login Success';
  }

  // Stream = many times
  Stream<String> internetStatus() async* {
    yield 'online';
    yield 'offline';
    yield 'online';
  }

Code idea — listen + cancel:
  final sub = stream.listen((event) {
    print(event);
  });
  sub.cancel(); // in dispose() — avoid memory leak

Code idea — single vs broadcast:
  // single: one listener
  Stream.fromIterable([1, 2, 3]).listen(print);

  // broadcast: many listeners
  final c = StreamController<String>.broadcast();
  c.stream.listen((e) => print('Home: $e'));
  c.stream.listen((e) => print('Leave: $e'));
  c.add('offline');


B) IF THEY ASK MORE (only then say this)
----------------------------------------------------------
"Let me go a bit deeper.

I can also handle stream errors with onError, and onDone when stream finishes.
I can use await for to read values one by one in async function.
And for creating streams, async* with yield is useful when I want to
produce many async values from a function.

Main thing I keep clear in interview:
Future = one result.
Stream = many events.
Cancel subscription always."

==========================================================
*/

void main() async {
  // --------------------------------------------------------
  // 1) Future vs Stream (same story as speaking answer)
  // --------------------------------------------------------
  print('========== 1) Future vs Stream ==========');
  final login = await Future.value('Login Success'); // one time
  print('Future → $login (done, no more values)\n');

  print('Stream → many values:');
  await for (final status in Stream.fromIterable(['online', 'offline', 'online'])) {
    print('  event → $status');
  }
  print('');

  // --------------------------------------------------------
  // 2) Single-subscription Stream
  // --------------------------------------------------------
  print('========== 2) Single-subscription ==========');
  final single = Stream<int>.fromIterable([10, 20, 30]);
  // only one listener
  await for (final n in single) {
    print('single listener → $n');
  }
  print('Good for: one screen download progress\n');

  // --------------------------------------------------------
  // 3) Broadcast Stream (many listeners)
  // --------------------------------------------------------
  print('========== 3) Broadcast Stream ==========');
  final controller = StreamController<String>.broadcast();

  final homeSub = controller.stream.listen((e) => print('Home screen → $e'));
  final leaveSub = controller.stream.listen((e) => print('Leave screen → $e'));

  controller.add('online');
  controller.add('offline');

  await Future.delayed(const Duration(milliseconds: 50));

  // --------------------------------------------------------
  // 4) Cancel subscription (avoid memory leak)
  // --------------------------------------------------------
  print('\n========== 4) Cancel subscription ==========');
  await homeSub.cancel();
  await leaveSub.cancel();
  await controller.close();
  print('subscriptions cancelled + controller closed');
  print('Important: cancel in dispose() to avoid memory leak\n');

  // --------------------------------------------------------
  // 5) listen with onError / onDone
  // --------------------------------------------------------
  print('========== 5) listen + onError + onDone ==========');
  final errorStream = Stream<int>.fromIterable([1, 2]);
  final sub = errorStream.listen(
    (value) => print('data → $value'),
    onError: (e) => print('error → $e'),
    onDone: () => print('done → stream finished'),
  );
  await Future.delayed(const Duration(milliseconds: 50));
  await sub.cancel();

  print('\n===== Stream scenarios done =====');
}
