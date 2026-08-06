// ============================================================
// File: 14_async_vs_isolate.dart
// ============================================================
//
// Topic:
// async/await vs Isolate
//
// ============================================================

import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

async/await

Makes asynchronous code easier to write and read.
It DOES NOT create another isolate or thread.

It still executes on the Main Isolate.


------------------------------------------------


Isolate

Creates a completely new execution environment
with its own memory and event loop.

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

async/await

↓

Wait for I/O


Isolate

↓

Run Heavy CPU Work

*/

/// ============================================================
/// Why async/await?
/// ============================================================

/*

Use async/await for

✔ API Calls

✔ Database

✔ File Reading

✔ Shared Preferences

✔ Secure Storage

*/

Future<String> fetchUser() async {

  await Future.delayed(
    const Duration(seconds: 2),
  );

  return "Mohd Kasim";

}

Future<void> asyncExample() async {

  print("Fetching User...");

  final user = await fetchUser();

  print(user);

}

/*

Output

Fetching User...

(wait)

Mohd Kasim

*/

/// ============================================================
/// Heavy Task Using async
/// ============================================================

Future<void> heavyTaskAsync() async {

  print("Started");

  int sum = 0;

  for (int i = 1; i <= 1000000000; i++) {
    sum += i;
  }

  print(sum);

  print("Finished");

}

/*

Although the function is async,

the heavy loop still runs
on the Main Isolate.

UI freezes.

*/

/// ============================================================
/// Heavy Task Using Isolate
/// ============================================================

Future<void> isolateExample() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for (int i = 1; i <= 1000000000; i++) {
      sum += i;
    }

    return sum;

  });

  print(result);

}

/*

UI remains responsive.

*/

/// ============================================================
/// Internal Working
/// ============================================================

/*

async/await

↓

Main Isolate

↓

Same Event Loop

↓

Same Memory


--------------------------------------


Isolate

↓

New Isolate

↓

Own Event Loop

↓

Own Memory

*/

/// ============================================================
/// Flutter Examples
/// ============================================================

/*

Use async/await

↓

REST API

Firebase

SQLite

Secure Storage

File Read



------------------------------------


Use Isolate

↓

Image Compression

OCR

Encryption

Large JSON

Sorting

PDF Generation

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== async/await ==========");

  await asyncExample();

  print("");

  print("========== Isolate ==========");

  await isolateExample();

}

/// ============================================================
/// Comparison Table
/// ============================================================

/*

Feature               async/await      Isolate

Purpose               Async I/O        Heavy CPU

Creates New Isolate   ❌               ✅

Memory                Same             Separate

Event Loop            Same             New

API                   ✅               ❌

Database              ✅               ❌

JSON Parsing          Small            Large

Image Compression     ❌               ✅

UI Freeze             Possible         No

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 Difference between async/await and Isolate?

Answer

async/await is used for asynchronous I/O operations.

Isolate is used for CPU-intensive operations.


------------------------------------------------


Q2 Does async create another thread?

No.

It executes on the Main Isolate.


------------------------------------------------


Q3 Does await prevent UI freezing?

No.

It only waits for asynchronous operations.

Heavy CPU calculations still block
the Main Isolate.


------------------------------------------------


Q4 Can async replace Isolate?

No.

Heavy CPU work should use Isolates.

*/

/// ============================================================
/// Memory Trick
/// ============================================================

/*

async/await

↓

WAIT


Isolate

↓

WORK


async

↓

Waiting for API


Isolate

↓

Doing Heavy Calculation

*/