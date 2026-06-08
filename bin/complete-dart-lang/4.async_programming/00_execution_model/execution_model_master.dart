/*
============================================================
📌 FILE: execution_model_master.dart
📂 PURPOSE: FOUNDATION OF DART ASYNC MODEL
============================================================

🧠 GOAL
-------
This single file gives a COMPLETE and CLEAR picture of how
Dart executes code.

It explains, step by step:
1️⃣ Single-thread execution model
2️⃣ Call stack mechanics
3️⃣ Blocking vs yielding
4️⃣ Why async/await ≠ parallelism
5️⃣ Why the event loop exists
6️⃣ How microtasks & events are scheduled
7️⃣ Why isolates are NOT threads
8️⃣ When to use Future vs Isolate

If you understand THIS file, you understand Dart async.

============================================================
IMPORTANT RULE (READ FIRST)
============================================================

👉 Dart executes ONLY ONE thing at a time per isolate.
👉 Everything else is SCHEDULED, not parallel.

============================================================
*/

import 'dart:async';
import 'dart:isolate';

Future<void> main() async {
  print('\n==============================');
  print('DART EXECUTION MODEL — MASTER');
  print('==============================\n');

  // ========================================================
  // 1️⃣ SINGLE THREAD MODEL
  // ========================================================
  /*
    FACT:
    Each isolate in Dart has EXACTLY ONE execution thread.

    This ONE thread runs:
    • main()
    • all functions
    • timers
    • futures
    • UI (Flutter)
  */

  print('1️⃣ SINGLE THREAD DEMO');

  Timer.periodic(const Duration(seconds: 1), (_) {
    print('TICK → event loop alive');
  });

  await Future.delayed(const Duration(seconds: 2));

  /*
    If this thread is busy:
    ❌ Timers stop
    ❌ Futures don’t complete
    ❌ UI freezes
  */

  // ========================================================
  // 2️⃣ CALL STACK & EXECUTION
  // ========================================================
  /*
    Dart executes code via the CALL STACK.

    RULES:
    • Function call → PUSH onto stack
    • Function return → POP from stack
    • Async code runs ONLY when stack is EMPTY
  */

  print('\n2️⃣ CALL STACK DEMO');
  firstFunction();

  // ========================================================
  // 3️⃣ BLOCKING vs YIELDING
  // ========================================================
  /*
    BLOCKING:
    • Busy CPU loop
    • Stack never clears
    • Event loop starved

    YIELDING:
    • await
    • Function pauses
    • Stack clears
    • Event loop runs
  */

  print('\n3️⃣ BLOCKING vs YIELDING');

  // ❌ BLOCKING (uncomment to observe freeze)
  /*
  final start = DateTime.now();
  while (DateTime.now().difference(start).inSeconds < 3) {
    // CPU busy → everything frozen
  }
  */

  // ✅ YIELDING
  await Future.delayed(const Duration(seconds: 2));

  // ========================================================
  // 4️⃣ async ≠ PARALLELISM
  // ========================================================
  /*
    async/await:
    • Does NOT create threads
    • Does NOT run in parallel
    • Only provides STRUCTURED CONCURRENCY

    This is CONCURRENCY, not PARALLELISM.
  */

  print('\n4️⃣ async ≠ parallelism');

  Future(() async {
    print('Async Task A start');
    await Future.delayed(const Duration(seconds: 1));
    print('Async Task A end');
  });

  Future(() async {
    print('Async Task B start');
    await Future.delayed(const Duration(seconds: 1));
    print('Async Task B end');
  });

  await Future.delayed(const Duration(seconds: 3));

  // ========================================================
  // 5️⃣ EVENT LOOP IN RUNTIME
  // ========================================================
  /*
    WHY EVENT LOOP EXISTS:
    • Single thread must stay responsive
    • Async work must wait safely

    EVENT LOOP ALGORITHM:
    1) Run sync code
    2) Drain ALL microtasks
    3) Run ONE event
    4) Repeat
  */

  print('\n5️⃣ EVENT LOOP DEMO');

  Future.microtask(() => print('MICROTASK executed'));
  Timer(Duration.zero, () => print('EVENT executed'));

  print('Sync code finished');

  await Future.delayed(const Duration(seconds: 1));

  // ========================================================
  // 6️⃣ MICROTASK vs EVENT (PRIORITY)
  // ========================================================
  /*
    MICROTASK:
    • Higher priority
    • then(), await continuation
    • Runs before events

    EVENT:
    • Normal priority
    • Timer, Future(), I/O
  */

  print('\n6️⃣ MICROTASK vs EVENT PRIORITY');

  Timer(Duration.zero, () {
    print('EVENT start');

    Future.microtask(() {
      print('MICROTASK inside EVENT');
    });

    print('EVENT end');
  });

  await Future.delayed(const Duration(seconds: 1));

  // ========================================================
  // 7️⃣ ISOLATE vs THREAD
  // ========================================================
  /*
    ISOLATE:
    • Own memory
    • Own call stack
    • Own event loop
    • NO shared memory

    Isolates provide TRUE PARALLELISM.
  */

  print('\n7️⃣ ISOLATE DEMO (TRUE PARALLELISM)');

  final port = ReceivePort();

  await Isolate.spawn((SendPort p) {
    final start = DateTime.now();
    while (DateTime.now().difference(start).inSeconds < 3) {
      // CPU-heavy work in parallel
    }
    p.send('Isolate finished work');
  }, port.sendPort);

  print(await port.first);

  print('\n==============================');
  print('END OF EXECUTION MODEL');
  print('==============================');
}

/*
------------------------------------------------------------
CALL STACK HELPER FUNCTIONS
------------------------------------------------------------
*/

void firstFunction() {
  print('firstFunction start');
  secondFunction();
  print('firstFunction end');
}

void secondFunction() {
  print('secondFunction start');
  print('secondFunction end');
}

/*
============================================================
FINAL MENTAL MODEL (LOCK THIS)
============================================================

• One isolate = one thread
• Code runs via call stack
• Blocking freezes everything
• await yields, not parallelizes
• Event loop schedules async work
• Microtasks > Events
• Futures ≠ threads
• Isolates = true parallelism

------------------------------------------------------------
ONE-LINE INTERVIEW ANSWER
------------------------------------------------------------

Dart uses a single-threaded execution model per isolate,
where synchronous code runs on a call stack and asynchronous
work is scheduled by an event loop, while true parallelism
is achieved only through isolates.

============================================================
*/
