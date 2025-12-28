// ============================================================
// 📘 FILE: dart_future_complete_guide.dart
// ============================================================
//
// SIMPLE & EASY DEFINITIONS (READ FIRST)
//
// 👉 Future:
// A Future represents a value that will be available later
// (or an error if something fails).
//
// It is commonly used for:
// - API calls
// - File read/write operations
// - Database queries
// - Timers and delays
// - Any long-running async task
//
// 👉 async / await:
// async marks a function that returns a Future.
// await pauses execution until the Future completes
// without blocking the main thread.
//
// 👉 Future.delayed:
// Used to wait for a fixed amount of time.
// It does NOT depend on logic or conditions.
//
// 👉 Completer:
// Used to manually complete a Future when YOU decide,
// usually after a callback or event.
//
// 👉 Microtask:
// A high-priority async task that runs before normal
// Future and Timer events.
//
// 👉 Event loop:
// Dart mechanism that decides the order of execution:
// 1. Synchronous code
// 2. Microtasks
// 3. Event queue (Future, Timer)
//
// ============================================================
//
// This file covers ALL senior-level Future concepts in Dart.
//
// Topics covered:
// 1. What is Future
// 2. Creating Futures
// 3. Consuming Futures (await / then)
// 4. Error handling
// 5. Future.delayed
// 6. Sequential vs Parallel execution
// 7. Future.wait / any / forEach
// 8. Completer
// 9. Timer + Completer
// 10. Future.microtask
// 11. Event loop order
// 12. Common mistakes
//
// ============================================================

import 'dart:async';

void main() async {
  print("========== FUTURE COMPLETE GUIDE ==========\n");

  await futureBasicExample();
  await futureDelayedExample();
  await errorHandlingExample();
  await sequentialVsParallelExample();
  await futureWaitExample();
  await futureAnyExample();
  await futureForEachExample();
  await completerExample();
  await timerWithCompleterExample();
  eventLoopExample();

  print("\n========== END ==========");
}

// ============================================================
// 1️⃣ BASIC FUTURE
// ============================================================
// Definition:
// A Future represents a value that will be available later.

Future<void> futureBasicExample() async {
  print("\n--- Basic Future Example ---");

  Future<int> getNumber() async {
    return 10;
  }

  int value = await getNumber();
  print("Value from Future: $value");
}

// ============================================================
// 2️⃣ FUTURE.DELAYED
// ============================================================
// Definition:
// Future.delayed waits for a fixed time before continuing.

Future<void> futureDelayedExample() async {
  print("\n--- Future.delayed Example ---");

  print("Waiting 2 seconds...");
  await Future.delayed(const Duration(seconds: 2));
  print("Done waiting");
}

// ============================================================
// 3️⃣ ERROR HANDLING
// ============================================================
// Definition:
// Errors in Futures are handled using try/catch.

Future<void> errorHandlingExample() async {
  print("\n--- Error Handling Example ---");

  Future<void> throwError() async {
    throw Exception("Something went wrong");
  }

  try {
    await throwError();
  } catch (e) {
    print("Caught error: $e");
  }
}

// ============================================================
// 4️⃣ SEQUENTIAL vs PARALLEL
// ============================================================
// Definition:
// Sequential runs one Future after another.
// Parallel runs multiple Futures together.

Future<void> sequentialVsParallelExample() async {
  print("\n--- Sequential vs Parallel ---");

  Future<void> task(String name, int seconds) async {
    await Future.delayed(Duration(seconds: seconds));
    print("Completed $name");
  }

  print("Sequential execution:");
  await task("Task A", 1);
  await task("Task B", 1);

  print("Parallel execution:");
  await Future.wait([
    task("Task C", 1),
    task("Task D", 1),
  ]);
}

// ============================================================
// 5️⃣ FUTURE.WAIT
// ============================================================
// Definition:
// Future.wait runs multiple Futures in parallel
// and waits until all are completed.

Future<void> futureWaitExample() async {
  print("\n--- Future.wait Example ---");

  Future<int> fetchData(int id) async {
    await Future.delayed(Duration(seconds: 1));
    return id;
  }

  List<int> results = await Future.wait([
    fetchData(1),
    fetchData(2),
    fetchData(3),
  ]);

  print("Results: $results");
}

// ============================================================
// 6️⃣ FUTURE.ANY
// ============================================================
// Definition:
// Future.any returns the result of the first
// Future that completes.

Future<void> futureAnyExample() async {
  print("\n--- Future.any Example ---");

  Future<String> slow() async {
    await Future.delayed(Duration(seconds: 3));
    return "Slow";
  }

  Future<String> fast() async {
    await Future.delayed(Duration(seconds: 1));
    return "Fast";
  }

  String result = await Future.any([slow(), fast()]);
  print("First completed: $result");
}

// ============================================================
// 7️⃣ FUTURE.FOREACH
// ============================================================
// Definition:
// Future.forEach processes async operations
// sequentially over a collection.

Future<void> futureForEachExample() async {
  print("\n--- Future.forEach Example ---");

  List<int> numbers = [1, 2, 3];

  await Future.forEach(numbers, (int n) async {
    await Future.delayed(Duration(seconds: 1));
    print("Processed $n");
  });
}

// ============================================================
// 8️⃣ COMPLETER
// ============================================================
// Definition:
// Completer lets you manually decide
// when a Future is completed.

Future<void> completerExample() {
  print("\n--- Completer Example ---");

  final completer = Completer<String>();

  Future.delayed(Duration(seconds: 1), () {
    completer.complete("Completed manually");
  });

  return completer.future.then(print);
}

// ============================================================
// 9️⃣ TIMER + COMPLETER
// ============================================================
// Definition:
// Used when working with callback-based APIs
// like Timer that are not awaitable.

Future<void> timerWithCompleterExample() {
  print("\n--- Timer + Completer Example ---");

  final completer = Completer<void>();
  int count = 1;

  Timer.periodic(Duration(seconds: 1), (timer) {
    print(count);
    count++;

    if (count == 4) {
      timer.cancel();
      completer.complete();
    }
  });

  return completer.future;
}

// ============================================================
// 🔟 MICROTASK & EVENT LOOP
// ============================================================
// Definition:
// Microtasks run before normal Future and Timer events.

void eventLoopExample() {
  print("\n--- Event Loop Order Example ---");

  print("Start");

  Future.microtask(() => print("Microtask"));
  Future(() => print("Event task"));

  print("End");
}

// ============================================================
// 🚫 COMMON MISTAKES
// ============================================================

/*
❌ Using sleep() instead of Future.delayed
❌ Forgetting await
❌ Using Future.delayed as logic
❌ Completing Completer twice
❌ Never completing Completer
❌ Using Completer inside build()
*/

// ============================================================
// 🧠 INTERVIEW ONE-LINERS
// ============================================================

/*
Future → value available later
await → waits without blocking thread
Completer → manually completes a Future
Future.wait → parallel execution
Future.delayed → fixed-time delay only
*/
