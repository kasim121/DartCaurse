/*
============================================================
📌 FILE: isolate_complete_master.dart
📂 FOLDER: 04_isolate
============================================================

🧠 GOAL
-------
This SINGLE file explains EVERYTHING about Dart Isolates:

• What an isolate is
• Why isolates exist
• Isolate lifecycle
• Isolate vs Future
• Message passing
• CPU-heavy task handling
• When to use isolate (and when not)
• ❗ Important clarification about "types of isolates"

============================================================
INTERVIEW DEFINITIONS (MEMORIZE)
============================================================

ISOLATE — INTERVIEW DEFINITION
------------------------------
"An isolate is an independent Dart runtime with its own memory,
event loop, and execution thread."

KEY POINT:
• Each isolate runs on its OWN thread
• There is NO shared memory between isolates

PARALLELISM — INTERVIEW LINE
----------------------------
"True parallelism in Dart is achieved only using isolates,
not using async/await or Futures."

============================================================
WHY ISOLATES EXIST
============================================================

Facts:
• Dart has ONE thread per isolate
• Futures & async/await provide concurrency, NOT parallelism
• CPU-heavy work blocks the isolate

Without isolates:
❌ UI freezes
❌ Event loop blocked
❌ App becomes unresponsive

With isolates:
✅ CPU work runs in parallel
✅ Main isolate stays responsive

============================================================
IMPORTANT CLARIFICATION: ISOLATE TYPES
============================================================

❌ Isolates do NOT have types like Streams.

✔ There is ONLY ONE isolate model in Dart.

An isolate always means:
• Independent memory
• Independent event loop
• Independent execution thread

------------------------------------------------------------
WHY PEOPLE TALK ABOUT "TYPES" OF ISOLATES
------------------------------------------------------------

These are NOT real types.
They are USAGE PATTERNS only.

------------------------------------------------------------
COMMON ISOLATE USAGE PATTERNS (NOT TYPES)
------------------------------------------------------------

1️⃣ MAIN ISOLATE
----------------
• Application entry point
• Flutter UI always runs here
• Handles rendering and user input

2️⃣ WORKER ISOLATE
------------------
• Created using Isolate.spawn()
• Used for CPU-heavy work
• Runs on a separate thread

3️⃣ COMPUTE ISOLATE (Flutter helper)
-----------------------------------
• Created using compute()
• Just a convenience wrapper
• NOT a special isolate type

IMPORTANT:
compute() still creates a NORMAL isolate.

------------------------------------------------------------
INTERVIEW TRAP (VERY COMMON)
------------------------------------------------------------

❌ "There are multiple types of isolates"
❌ "Compute isolate is different internally"

✔ CORRECT ANSWER:
"There is only one isolate model in Dart.
Different names describe how isolates are used,
not different isolate implementations."

============================================================
*/

import 'dart:async';
import 'dart:isolate';

Future<void> main() async {
  print('==============================');
  print('ISOLATE – COMPLETE MASTER');
  print('==============================\n');

  // ========================================================
  // 1️⃣ ISOLATE BASICS
  // ========================================================
  print('\n--- ISOLATE BASICS ---');
  print('Main isolate started');
  print('Main isolate thread running');

  // ========================================================
  // 2️⃣ ISOLATE vs FUTURE
  // ========================================================
  print('\n--- ISOLATE vs FUTURE ---');

  print('Running CPU task using Future (BAD)');
  await runCpuTaskWithFuture();

  print('\nRunning CPU task using Isolate (GOOD)');
  await runCpuTaskWithIsolate();

  // ========================================================
  // 3️⃣ MESSAGE PASSING
  // ========================================================
  print('\n--- MESSAGE PASSING ---');
  await isolateMessagePassing();

  // ========================================================
  // 4️⃣ HEAVY CPU TASK EXAMPLE
  // ========================================================
  print('\n--- HEAVY CPU TASK ---');
  await heavyCpuTaskInIsolate();

  // ========================================================
  // 5️⃣ WHEN TO USE ISOLATE
  // ========================================================
  print('\n--- WHEN TO USE ISOLATE ---');

  print('Use Isolate for:');
  print('• Large JSON parsing');
  print('• Image / video processing');
  print('• Encryption / hashing');
  print('• CPU-heavy data transformation');

  print('\nDo NOT use Isolate for:');
  print('• Network calls');
  print('• Timers');
  print('• Simple async delays');

  print('\n==============================');
  print('END OF ISOLATE MASTER');
  print('==============================');
}

/*
------------------------------------------------------------
CPU TASK USING FUTURE (BLOCKS ISOLATE)
------------------------------------------------------------
*/

Future<void> runCpuTaskWithFuture() async {
  final start = DateTime.now();

  await Future(() {
    while (DateTime.now().difference(start).inSeconds < 2) {
      // ❌ CPU busy
      // ❌ Same isolate
      // ❌ Same thread
    }
  });

  print('CPU task via Future completed (but isolate was blocked)');
}

/*
------------------------------------------------------------
CPU TASK USING ISOLATE (PARALLEL)
------------------------------------------------------------
*/

Future<void> runCpuTaskWithIsolate() async {
  final receivePort = ReceivePort();

  await Isolate.spawn(cpuTaskEntryPoint, receivePort.sendPort);
  await receivePort.first;

  print('CPU task via Isolate completed (main isolate free)');
}

/*
------------------------------------------------------------
MESSAGE PASSING BETWEEN ISOLATES
------------------------------------------------------------
*/

Future<void> isolateMessagePassing() async {
  final receivePort = ReceivePort();

  await Isolate.spawn(messageIsolate, receivePort.sendPort);
  final message = await receivePort.first;

  print('Message received from isolate → $message');
}

/*
------------------------------------------------------------
HEAVY CPU TASK EXAMPLE
------------------------------------------------------------
*/

Future<void> heavyCpuTaskInIsolate() async {
  final receivePort = ReceivePort();

  await Isolate.spawn(heavyTaskIsolate, receivePort.sendPort);
  await receivePort.first;

  print('Heavy CPU task finished in isolate');
}

/*
------------------------------------------------------------
ISOLATE ENTRY POINTS
------------------------------------------------------------
*/

void cpuTaskEntryPoint(SendPort sendPort) {
  final start = DateTime.now();
  while (DateTime.now().difference(start).inSeconds < 2) {}
  sendPort.send('done');
}

void messageIsolate(SendPort sendPort) {
  sendPort.send('Hello from isolate');
}

void heavyTaskIsolate(SendPort sendPort) {
  final start = DateTime.now();
  while (DateTime.now().difference(start).inSeconds < 3) {}
  sendPort.send('heavy task done');
}

/*
------------------------------------------------------------
ISOLATE LIFECYCLE (INTERVIEW)
------------------------------------------------------------

1️⃣ Isolate created
2️⃣ New thread + memory allocated
3️⃣ Code runs independently
4️⃣ Communication via messages
5️⃣ Isolate exits after completion

------------------------------------------------------------
FINAL COMPARISON
------------------------------------------------------------

Future:
• Same isolate
• Same thread
• Concurrency only

Isolate:
• New isolate
• New thread
• True parallelism

------------------------------------------------------------
FINAL GOLDEN RULE
------------------------------------------------------------

Future → concurrency  
Isolate → parallelism  

============================================================
*/
