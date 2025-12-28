/*
============================================================
📌 FILE: advanced_async_complete_master.dart
📂 FOLDER: 06_advanced_optional
============================================================

🧠 GOAL
-------
This SINGLE file covers ADVANCED async/runtime concepts in Dart:

• Zones & global error handling
• Cancellation & cleanup
• Retry & timeout patterns
• Async architecture patterns

These topics are:
✔ NOT required for beginners
✔ IMPORTANT for senior roles
✔ Common in production systems

============================================================
INTERVIEW DEFINITIONS (MEMORIZE)
============================================================

ZONE — INTERVIEW DEFINITION
---------------------------
"A Zone is an execution context that intercepts async operations
such as timers, futures, and errors."

CANCELLATION — INTERVIEW DEFINITION
-----------------------------------
"The ability to stop or ignore ongoing async work to prevent
memory leaks and invalid state updates."

RETRY PATTERN — INTERVIEW DEFINITION
------------------------------------
"A controlled mechanism to re-attempt a failed async operation,
usually with limits and delays."

ASYNC ARCHITECTURE — INTERVIEW LINE
-----------------------------------
"Structuring async code to be predictable, testable, and safe
across layers of an application."

============================================================
*/

import 'dart:async';

Future<void> main() async {
  print('==============================');
  print('ADVANCED ASYNC – COMPLETE MASTER');
  print('==============================\n');

  // ========================================================
  // 1️⃣ ZONES & ERROR HANDLING
  // ========================================================
  print('\n--- ZONES & ERROR HANDLING ---');

  runZonedGuarded(() async {
    Future(() {
      throw Exception('Async error inside zone');
    });
  }, (error, stack) {
    print('Zone caught error → $error');
  });

  await Future.delayed(Duration(milliseconds: 200));

  // ========================================================
  // 2️⃣ CANCELLATION & CLEANUP
  // ========================================================
  print('\n--- CANCELLATION & CLEANUP ---');

  final controller = StreamController<int>();
  StreamSubscription<int>? subscription;

  subscription = controller.stream.listen((value) {
    print('Received → $value');
    if (value == 2) {
      print('Cancelling subscription');
      subscription?.cancel();
    }
  });

  controller.add(1);
  controller.add(2);
  controller.add(3); // will not be received

  await controller.close();

  // ========================================================
  // 3️⃣ RETRY & TIMEOUT PATTERNS
  // ========================================================
  print('\n--- RETRY & TIMEOUT PATTERNS ---');

  try {
    final result = await retry(
      task: unreliableApiCall,
      retries: 3,
      delay: Duration(milliseconds: 300),
    );
    print('Retry result → $result');
  } catch (e) {
    print('Retry failed → $e');
  }

  try {
    await Future.delayed(Duration(seconds: 2))
        .timeout(Duration(milliseconds: 500));
  } catch (e) {
    print('Timeout triggered → $e');
  }

  // ========================================================
  // 4️⃣ ASYNC ARCHITECTURE PATTERNS
  // ========================================================
  print('\n--- ASYNC ARCHITECTURE PATTERNS ---');

  print('Recommended patterns:');
  print('• Repository pattern for async APIs');
  print('• Service layer for business logic');
  print('• Streams for state changes');
  print('• Futures for one-time actions');
  print('• Isolates for CPU-heavy work');

  print('\n==============================');
  print('END OF ADVANCED ASYNC MASTER');
  print('==============================');
}

/*
------------------------------------------------------------
RETRY HELPER FUNCTION
------------------------------------------------------------
*/

Future<T> retry<T>({
  required Future<T> Function() task,
  required int retries,
  required Duration delay,
}) async {
  int attempt = 0;

  while (true) {
    try {
      return await task();
    } catch (e) {
      attempt++;
      if (attempt > retries) rethrow;
      print('Retry attempt $attempt');
      await Future.delayed(delay);
    }
  }
}

/*
------------------------------------------------------------
UNRELIABLE API SIMULATION
------------------------------------------------------------
*/

Future<String> unreliableApiCall() async {
  await Future.delayed(Duration(milliseconds: 200));
  if (DateTime.now().millisecond % 2 == 0) {
    throw Exception('Random failure');
  }
  return 'Success';
}

/*
============================================================
COMMON MISTAKES (SENIOR INTERVIEW TRAPS)
============================================================

❌ Ignoring cancellation
❌ Letting Futures leak
❌ Global try/catch instead of zones
❌ Infinite retries
❌ Mixing UI logic with async logic

============================================================
WHEN TO USE WHAT (ADVANCED)
============================================================

Zones:
• Global error handling
• Logging & tracing
• Crash reporting

Cancellation:
• Streams
• Long-running tasks
• Widget lifecycle

Retry:
• Network calls
• Temporary failures

Timeout:
• External services
• Unreliable APIs

============================================================
FINAL GOLDEN RULES
============================================================

• Async errors are not always catchable locally
• Cleanup is as important as execution
• Retry must be bounded
• Architecture matters more than syntax

============================================================
*/
