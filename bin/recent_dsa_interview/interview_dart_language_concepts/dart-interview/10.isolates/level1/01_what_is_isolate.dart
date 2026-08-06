// ============================================================
// File: 01_what_is_isolate.dart
// ============================================================
//
// Topic: What is an Isolate?
//
// ============================================================

/*

==============================
Definition
==============================

An Isolate is an independent execution environment
that has its own memory, event loop and call stack.

Unlike threads,
Isolates DO NOT share memory.

They communicate only by sending messages
using SendPort and ReceivePort.

*/


/*

==============================
Simple Definition
==============================

An Isolate is like a separate worker
that runs code independently
without blocking the main application.

*/


/*

==============================
Why does Dart use Isolates?
==============================

Dart avoids shared-memory threads.

Instead,

every isolate

✔ has its own memory

✔ has its own event loop

✔ has its own stack

This removes

❌ Race Conditions

❌ Deadlocks

❌ Shared Memory Issues

*/


/*

==============================
Real World Analogy
==============================

Suppose you own a company.

CEO
 │
 │
 ▼
Worker 1

Worker 2

Worker 3

Every worker has

✔ own desk

✔ own files

✔ own work

Workers cannot directly access
another worker's desk.

They communicate only by messages.

Exactly same happens in Isolates.

*/


/*

==============================
Architecture
==============================

Main Isolate

      │

      ▼

+--------------------+
| UI                 |
| Event Loop         |
| Memory             |
+--------------------+

       │

Spawn

       ▼

+--------------------+
| Worker Isolate     |
| Own Memory         |
| Own Event Loop     |
+--------------------+

Communication

SendPort
ReceivePort

*/


/*

==============================
Without Isolate
==============================

Main Thread

↓

Heavy Calculation

↓

UI Freeze ❌

*/


import 'dart:isolate';

void withoutIsolate() {

  print("Heavy Task Started");

  // Simulating Heavy Work
  for (int i = 0; i < 1000000000; i++) {}

  print("Heavy Task Finished");
}

/*

Output

Heavy Task Started

(UI Freezes)

Heavy Task Finished

*/


/*

==============================
With Isolate
==============================

Main Isolate

↓

UI

↓

Responsive ✅

Worker Isolate

↓

Heavy Calculation

*/




void heavyTask() {

  print("Heavy Task Running in Isolate");

}

Future<void> withIsolate() async {

  await Isolate.run(() {

    heavyTask();

  });

}

/*

Output

Heavy Task Running in Isolate

(UI remains responsive)

*/


/*

==============================
Main Function
==============================

*/

Future<void> main() async {

  print("=========== Without Isolate ===========");

  // withoutIsolate();

  print("");

  print("=========== With Isolate ===========");

  await withIsolate();

}

/*

==============================
Advantages
==============================

✔ Prevents UI Freeze

✔ Better Performance

✔ Safe Memory

✔ No Shared Memory

✔ No Race Condition

✔ No Deadlock

✔ Parallel Execution


*/


/*

==============================
Disadvantages
==============================

❌ More Memory

❌ Message Passing Required

❌ Expensive to Create Frequently


*/


/*

==============================
Flutter Use Cases
==============================

✔ Large JSON Parsing

✔ Image Compression

✔ Encryption

✔ Decryption

✔ PDF Generation

✔ Excel Generation

✔ OCR

✔ Video Processing

✔ Audio Processing

✔ AI Models

*/


/*

==============================
Interview Questions
==============================

Q1 What is an Isolate?

Ans

An Isolate is an independent execution
environment that has its own memory,
event loop and stack.
It communicates with other isolates
using SendPort and ReceivePort.


--------------------------------------


Q2 Why doesn't Dart use Threads?

Ans

Threads share memory.

Shared memory introduces

Race Conditions

Deadlocks

Synchronization Problems

Dart avoids these issues by using
isolates instead.


--------------------------------------


Q3 Do Isolates share memory?

Ans

No.

Every Isolate has
its own memory.

Communication happens only
through messages.


--------------------------------------


Q4 Can one isolate directly access
another isolate's variables?

Ans

No.

They can only communicate
using SendPort and ReceivePort.


*/


/*

==============================
Quick Revision
==============================

Isolate

↓

Independent Worker

Own Memory

Own Event Loop

Own Stack

No Shared Memory

Uses

SendPort

ReceivePort

Best For

CPU Intensive Tasks

*/