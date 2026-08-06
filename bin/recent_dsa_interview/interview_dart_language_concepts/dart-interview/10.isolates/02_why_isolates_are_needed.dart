// ============================================================
// File: 02_why_isolates_are_needed.dart
// ============================================================
//
// Topic: Why are Isolates needed?
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

Isolates are used to execute CPU-intensive tasks
without blocking the Main Isolate (UI).

*/


/*

============================================================
Simple Definition
============================================================

Future is for asynchronous I/O operations.

Isolate is for CPU-intensive operations.

*/


/*

============================================================
Why do we need Isolates?
============================================================

Suppose your application is doing

✔ Image Compression

✔ JSON Parsing (100 MB)

✔ PDF Generation

✔ Encryption

✔ Sorting 10 Million Records

These operations require heavy CPU usage.

If they run on the Main Isolate,

the UI freezes.

*/


/*

============================================================
Without Isolate
============================================================

Main Isolate

↓

Heavy Calculation

↓

UI Freeze ❌

*/

void withoutIsolate() {

  print("Started Heavy Calculation");

  int sum = 0;

  for (int i = 0; i < 500000000; i++) {
    sum += i;
  }

  print(sum);

  print("Finished");
}

/*

User Experience

Button Pressed

↓

Loading...

↓

(App Freezes)

↓

Finished

❌ Bad User Experience

*/


/*

============================================================
With Isolate
============================================================

Main Isolate

↓

UI

↓

Responsive

Worker Isolate

↓

Heavy Calculation

*/

Future<void> withIsolate() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for (int i = 0; i < 500000000; i++) {
      sum += i;
    }

    return sum;

  });

  print(result);
}

/*

User Experience

Button Pressed

↓

Loading...

↓

UI remains responsive

↓

Result

✅ Good User Experience

*/


/*

============================================================
Future vs Isolate
============================================================

Future

↓

Best For

API Calls

Database

File Read

Network

Delay

These are I/O Bound Tasks.


----------------------------------


Isolate

↓

Best For

Image Processing

Encryption

Large JSON

Huge Loops

Sorting

PDF Generation

These are CPU Bound Tasks.

*/


/*

============================================================
CPU Bound
============================================================

CPU performs calculations.

Examples

✔ Fibonacci

✔ Prime Numbers

✔ Encryption

✔ Compression

✔ Sorting

✔ Matrix Multiplication

*/


/*

============================================================
IO Bound
============================================================

Waiting for external resources.

Examples

✔ API Call

✔ Database

✔ File Reading

✔ Shared Preferences

✔ Secure Storage

*/


/*

============================================================
Wrong Use of Isolate
============================================================

❌ API Calls

❌ Database Queries

❌ Shared Preferences

❌ File Reading

Reason

These are already asynchronous.

*/


/*

============================================================
Correct Use of Isolate
============================================================

✔ Image Compression

✔ OCR

✔ PDF Generation

✔ Excel Generation

✔ Huge JSON Parsing

✔ Encryption

✔ Decryption

✔ AI Model Processing

*/


/*

============================================================
Example
============================================================

Imagine

You have a restaurant.

Without Isolate

Chef

↓

Cooking

+

Billing

+

Cleaning

+

Packing

Everything stops.


With Isolate

Chef

↓

Cooking

Worker 1

↓

Billing

Worker 2

↓

Packing

Everyone works independently.

*/


Future<void> main() async {

  print("============== Without Isolate ==============");

  // withoutIsolate();

  print("");

  print("============== With Isolate ==============");

  await withIsolate();

}

/*

============================================================
Interview Questions
============================================================

Q1 Why do we need Isolates?

Answer

We use Isolates to execute CPU-intensive tasks
without blocking the Main Isolate.

------------------------------------------------

Q2 Can Future replace Isolates?

Answer

No.

Future is designed for asynchronous I/O operations.

Heavy CPU calculations should use Isolates.

------------------------------------------------

Q3 Can API calls use Isolates?

Answer

Usually No.

API calls are I/O Bound.

Use Future.

------------------------------------------------

Q4 Which is faster?

Future

or

Isolate?

Answer

Depends.

For API

Future.

For Heavy Calculations

Isolate.

------------------------------------------------

Q5 Name some Flutter use cases.

✔ JSON Parsing

✔ Image Compression

✔ Encryption

✔ PDF Generation

✔ OCR

✔ Excel Generation

*/


/*

============================================================
Quick Revision
============================================================

Future

↓

I/O Bound

API

Database

Files

Delay



Isolate

↓

CPU Bound

Image

PDF

JSON

Encryption

Sorting

*/