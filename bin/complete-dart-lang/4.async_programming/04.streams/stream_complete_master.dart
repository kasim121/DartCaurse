/*
============================================================
📌 FILE: stream_complete_master.dart
📂 FOLDER: 03_stream
============================================================

🧠 GOAL
-------
This SINGLE file explains EVERYTHING about Dart Streams:

• What a Stream is
• Why Streams exist
• Single-subscription vs Broadcast
• StreamController
• async* generators
• Stream transformers
• Backpressure & buffering
• Real-world use cases
• Common mistakes

============================================================
INTERVIEW DEFINITIONS (MEMORIZE)
============================================================

STREAM — INTERVIEW DEFINITION
-----------------------------
"A Stream represents a sequence of asynchronous events
delivered over time."

KEY DIFFERENCE:
• Future → ONE async value
• Stream → MANY async values

SINGLE-SUBSCRIPTION STREAM — INTERVIEW LINE
--------------------------------------------
"A stream that allows only one listener and delivers events
in a strict sequence."

BROADCAST STREAM — INTERVIEW LINE
---------------------------------
"A stream that allows multiple listeners to receive the same
events simultaneously."

============================================================
WHY STREAM EXISTS
============================================================

Future is NOT enough when:
• Data comes over time
• Multiple values are emitted
• Continuous updates are needed

Examples:
• User input
• Socket data
• Location updates
• Notification counts
• Live database updates

============================================================
*/

import 'dart:async';

Future<void> main() async {
  print('==============================');
  print('STREAM – COMPLETE MASTER');
  print('==============================\n');

  // ========================================================
  // 1️⃣ STREAM BASICS
  // ========================================================
  print('\n--- STREAM BASICS ---');

  Stream<int> numberStream = Stream.fromIterable([1, 2, 3]);

  await for (var value in numberStream) {
    print('Stream value → $value');
  }

  // ========================================================
  // 2️⃣ SINGLE-SUBSCRIPTION STREAM
  // ========================================================
  print('\n--- SINGLE-SUBSCRIPTION STREAM ---');

  final singleStream = Stream.fromIterable([10, 20, 30]);

  singleStream.listen((data) {
    print('Single listener → $data');
  });

  /*
    ❌ This would throw error:
    singleStream.listen((_) {});
  */

  // ========================================================
  // 3️⃣ BROADCAST STREAM
  // ========================================================
  print('\n--- BROADCAST STREAM ---');

  final broadcastStream =
      Stream.periodic(Duration(milliseconds: 300), (i) => i)
          .take(3)
          .asBroadcastStream();

  broadcastStream.listen((data) {
    print('Listener A → $data');
  });

  broadcastStream.listen((data) {
    print('Listener B → $data');
  });

  await Future.delayed(Duration(seconds: 1));

  // ========================================================
  // 4️⃣ STREAM CONTROLLER
  // ========================================================
  print('\n--- STREAM CONTROLLER ---');

  final controller = StreamController<String>();

  controller.stream.listen((event) {
    print('Controller listener → $event');
  });

  controller.add('Event 1');
  controller.add('Event 2');
  controller.close();

  // ========================================================
  // 5️⃣ ASYNC GENERATOR (async*)
  // ========================================================
  print('\n--- ASYNC GENERATOR ---');

  await for (var value in generateNumbers()) {
    print('async* → $value');
  }

  // ========================================================
  // 6️⃣ STREAM TRANSFORMERS
  // ========================================================
  print('\n--- STREAM TRANSFORMERS ---');

  Stream<int> transformed =
      Stream.fromIterable([1, 2, 3, 4, 5])
          .where((v) => v.isEven)
          .map((v) => v * 10);

  await for (var value in transformed) {
    print('Transformed → $value');
  }

  // ========================================================
  // 7️⃣ BACKPRESSURE & BUFFERING
  // ========================================================
  print('\n--- BACKPRESSURE (CONCEPT) ---');

  print(
      'If producer is faster than consumer, events are buffered.');
  print(
      'Use pause(), resume(), or proper stream design.');

  // ========================================================
  // 8️⃣ REAL-WORLD STREAM USE CASE
  // ========================================================
  print('\n--- REAL-WORLD USE CASE ---');

  Stream<int> notificationCountStream =
      Stream.periodic(Duration(milliseconds: 300), (i) => i + 1).take(3);

  await for (var count in notificationCountStream) {
    print('Notification count → $count');
  }

  // ========================================================
  // 9️⃣ COMMON STREAM MISTAKES
  // ========================================================
  print('\n--- COMMON STREAM MISTAKES ---');

  print('❌ Using Future instead of Stream');
  print('❌ Forgetting to close StreamController');
  print('❌ Using broadcast unnecessarily');
  print('❌ Ignoring backpressure');

  print('\n==============================');
  print('END OF STREAM MASTER');
  print('==============================');
}

/*
------------------------------------------------------------
ASYNC GENERATOR FUNCTION
------------------------------------------------------------
*/

Stream<int> generateNumbers() async* {
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(Duration(milliseconds: 200));
    yield i;
  }
}

/*
------------------------------------------------------------
INTERVIEW ONE-LINERS (FINAL)
------------------------------------------------------------

• Stream delivers multiple async events
• Single-subscription → one listener
• Broadcast → multiple listeners
• async* + yield create streams
• Streams respect event loop rules
• Close StreamController to avoid leaks

------------------------------------------------------------
WHEN TO USE WHAT
------------------------------------------------------------

Future → one async result  
Stream → many async results  
Isolate → CPU-heavy parallel work  

------------------------------------------------------------
FINAL GOLDEN RULE
------------------------------------------------------------

Future completes once  
Stream emits many times  
Event loop schedules all  

============================================================
*/
