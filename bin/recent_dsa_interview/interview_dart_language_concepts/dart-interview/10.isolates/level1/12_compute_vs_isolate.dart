// ============================================================
// File: 12_compute_vs_isolate.dart
// ============================================================
//
// Topic:
// compute() vs Isolate.run() vs Isolate.spawn()
//
// ============================================================

import 'dart:isolate';
// import 'package:flutter/foundation.dart'; // Uncomment in Flutter project

/*

============================================================
Definition
============================================================

compute()

A Flutter helper method that runs a single
CPU-intensive task in a background isolate
and returns the result.

Internally, compute() uses isolates.

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

compute()

↓

Flutter Helper

↓

Runs one heavy task in background

*/

/// ============================================================
/// Why compute()?
/// ============================================================

/*

Flutter introduced compute()

because writing

ReceivePort

SendPort

Isolate.spawn()

every time becomes repetitive.

compute() hides all that complexity.

*/

/// ============================================================
/// Example
/// ============================================================

int calculateSum(int n) {

  int sum = 0;

  for (int i = 1; i <= n; i++) {
    sum += i;
  }

  return sum;

}

/*

Flutter Example

final result = await compute(
    calculateSum,
    100,
);

print(result);

Output

5050

*/

/// ============================================================
/// Same Example Using Isolate.run()
/// ============================================================

Future<void> runExample() async {

  final result = await Isolate.run(() {

    return calculateSum(100);

  });

  print(result);

}

/// ============================================================
/// Same Example Using Isolate.spawn()
/// ============================================================

class WorkerData {

  final int number;

  final SendPort sendPort;

  WorkerData(
    this.number,
    this.sendPort,
  );

}

void worker(WorkerData data) {

  final result = calculateSum(data.number);

  data.sendPort.send(result);

}

Future<void> spawnExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(

    worker,

    WorkerData(
      100,
      receivePort.sendPort,
    ),

  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/// ============================================================
/// compute() Working
/// ============================================================

/*

Main Isolate

↓

compute()

↓

Background Isolate Created

↓

Task Executed

↓

Result Returned

↓

Background Isolate Destroyed

*/

/// ============================================================
/// compute() vs Isolate.run()
/// ============================================================

/*

compute()

↓

Flutter Only

Uses Isolate Internally

Requires Top-Level or Static Function


------------------------------------


Isolate.run()

↓

Pure Dart

No Flutter Dependency

Accepts Closure

*/

/// ============================================================
/// compute() vs spawn()
/// ============================================================

/*

compute()

✔ One Task

✔ Simple

✔ Automatic Cleanup

✔ Returns Result



spawn()

✔ Long Running

✔ Multiple Messages

✔ Manual Communication

✔ Worker Pattern

*/

/// ============================================================
/// When to use compute()
/// ============================================================

/*

✔ Large JSON Parsing

✔ Image Compression

✔ Encryption

✔ PDF Generation

✔ Excel Generation

✔ Sorting Huge Lists

*/

/// ============================================================
/// When NOT to use compute()
/// ============================================================

/*

❌ API Calls

❌ Database Queries

❌ Shared Preferences

❌ File Reading

These are already asynchronous.

*/

/// ============================================================
/// Real Flutter Examples
/// ============================================================

/*

compute()

↓

JSON Parsing

↓

Image Compression

↓

Thumbnail Generation

↓

OCR

↓

Encryption

*/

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
/// Comparison Table
/// ============================================================

/*

Feature             compute()    run()      spawn()

Flutter Only        ✅           ❌         ❌

Pure Dart           ❌           ✅         ✅

One Task            ✅           ✅         ❌

Multiple Messages   ❌           ❌         ✅

Automatic Cleanup   ✅           ✅         ❌

ReceivePort         ❌           ❌         ✅

SendPort            ❌           ❌         ✅

Easy                ⭐⭐⭐⭐⭐       ⭐⭐⭐⭐      ⭐⭐

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 What is compute()?

Ans

compute() is a Flutter helper function
that runs a CPU-intensive task in a
background isolate and returns the result.

------------------------------------------------

Q2 Is compute() available in Dart?

No.

It belongs to Flutter
(package:flutter/foundation.dart).

------------------------------------------------

Q3 Difference between compute()
and Isolate.run()?

compute()

↓

Flutter

run()

↓

Pure Dart

------------------------------------------------

Q4 Difference between compute()
and Isolate.spawn()?

compute()

↓

One-Time Task


spawn()

↓

Long Running Worker

------------------------------------------------

Q5 Which should we use
for JSON Parsing?

compute()

or

Isolate.run()

Both are suitable.

In Flutter projects,

compute() is often preferred
for simple one-off background tasks.

*/

/// ============================================================
/// Quick Revision
/// ============================================================

/*

compute()

↓

Flutter

↓

One Task

↓

Easy

↓

Automatic Cleanup


run()

↓

Pure Dart

↓

One Task


spawn()

↓

Long Running

↓

Continuous Communication

↓

ReceivePort

↓

SendPort

*/