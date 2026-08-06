// ============================================================
// File: 11_isolate_run_vs_spawn.dart
// ============================================================
//
// Topic:
// Isolate.run() vs Isolate.spawn()
//
// ============================================================

import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

Isolate.run()

Creates a temporary isolate,
executes one task,
returns the result,
and automatically destroys the isolate.


------------------------------------------------


Isolate.spawn()

Creates a new isolate,
starts from an entry function,
supports continuous communication,
and remains alive until manually terminated.

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

run()

↓

One-Time Task


spawn()

↓

Long-Running Worker

*/

/// ============================================================
/// Example 1 : Isolate.run()
/// ============================================================

Future<void> runExample() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for (int i = 1; i <= 100; i++) {
      sum += i;
    }

    return sum;

  });

  print("Result : $result");

}

/*

Output

Result : 5050

*/

/// ============================================================
/// Example 2 : Isolate.spawn()
/// ============================================================

void worker(SendPort sendPort) {

  int sum = 0;

  for (int i = 1; i <= 100; i++) {
    sum += i;
  }

  sendPort.send(sum);

}

Future<void> spawnExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    worker,
    receivePort.sendPort,
  );

  receivePort.listen((message) {

    print("Result : $message");

    receivePort.close();

  });

}

/*

Output

Result : 5050

*/

/// ============================================================
/// Internal Working
/// ============================================================

/*

Isolate.run()

Main

↓

Create Isolate

↓

Run Task

↓

Return Result

↓

Destroy Isolate



---------------------------------------



Isolate.spawn()

Main

↓

Create Isolate

↓

Worker Starts

↓

ReceivePort

↓

SendPort

↓

Continuous Messages

↓

Kill / Exit

*/

/// ============================================================
/// When to use Isolate.run()
/// ============================================================

/*

✔ JSON Parsing

✔ Image Compression

✔ Encryption

✔ PDF Generation

✔ Large Calculation

✔ One-Time Background Task

*/

/// ============================================================
/// When to use Isolate.spawn()
/// ============================================================

/*

✔ Chat Worker

✔ Background Sync

✔ Download Manager

✔ Upload Manager

✔ Worker Pool

✔ Continuous Communication

*/

/// ============================================================
/// Advantages of run()
/// ============================================================

/*

✔ Very Simple

✔ Less Code

✔ Automatic Cleanup

✔ Direct Result

✔ Easy to Read

*/

/// ============================================================
/// Advantages of spawn()
/// ============================================================

/*

✔ Long Running

✔ Continuous Communication

✔ Multiple Messages

✔ Full Control

✔ Worker Pool

*/

/// ============================================================
/// Disadvantages
/// ============================================================

/*

run()

❌ One-Time Task Only

❌ No Continuous Communication



spawn()

❌ Boilerplate Code

❌ Need ReceivePort

❌ Need SendPort

❌ Manual Cleanup

*/

/// ============================================================
/// Real Flutter Examples
/// ============================================================

/*

Isolate.run()

↓

Large JSON

↓

Image Compression

↓

Encryption

↓

PDF



--------------------------------------



Isolate.spawn()

↓

Background Download

↓

Background Upload

↓

Background Worker

↓

Continuous Processing

*/

/// ============================================================
/// Comparison Table
/// ============================================================

/*

Feature               run()          spawn()

One Task              ✅              ❌

Multiple Messages     ❌              ✅

ReceivePort           ❌              ✅

SendPort              ❌              ✅

Automatic Cleanup     ✅              ❌

Manual Cleanup        ❌              ✅

Simple                ✅              ❌

Long Running          ❌              ✅

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== Isolate.run() ==========");

  await runExample();

  await Future.delayed(
    const Duration(seconds: 1),
  );

  print("");

  print("========== Isolate.spawn() ==========");

  await spawnExample();

}

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 Difference between
Isolate.run() and Isolate.spawn()?

Ans

run()

✔ Simple

✔ One-Time Task

✔ Returns Result

✔ Automatic Cleanup


spawn()

✔ Long Running

✔ Multiple Messages

✔ ReceivePort

✔ SendPort

✔ Manual Cleanup

------------------------------------------------

Q2 Which one should we use
for JSON Parsing?

Answer

Isolate.run()

------------------------------------------------

Q3 Which one should we use
for Download Manager?

Answer

Isolate.spawn()

------------------------------------------------

Q4 Which one creates less code?

Answer

Isolate.run()

------------------------------------------------

Q5 Which one is suitable
for continuous communication?

Answer

Isolate.spawn()

*/

/// ============================================================
/// Quick Revision
/// ============================================================

/*

Isolate.run()

↓

Simple

↓

One Task

↓

Automatic Cleanup



Isolate.spawn()

↓

Worker

↓

ReceivePort

↓

SendPort

↓

Continuous Communication

*/