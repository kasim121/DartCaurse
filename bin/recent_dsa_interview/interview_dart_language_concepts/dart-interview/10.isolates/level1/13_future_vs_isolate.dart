// ============================================================
// File: 13_future_vs_isolate.dart
// ============================================================
//
// Topic:
// Future vs Isolate
//
// ============================================================

import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

Future

Represents a value that will be available
at some point in the future.

It is mainly used for asynchronous
I/O operations.


--------------------------------------------


Isolate

An independent execution environment
used to perform CPU-intensive tasks
without blocking the Main Isolate.

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

Future

↓

Waits for external work.



Isolate

↓

Performs heavy CPU work.

*/

/// ============================================================
/// Why Future?
/// ============================================================

/*

Use Future when waiting for

✔ API Response

✔ Database

✔ File Reading

✔ Delay

✔ Secure Storage

These are

I/O Bound Tasks

*/

Future<String> fetchUser() async {

  await Future.delayed(
    const Duration(seconds: 2),
  );

  return "Mohd Kasim";

}

/// ============================================================
/// Future Example
/// ============================================================

Future<void> futureExample() async {

  print("Fetching User...");

  final user = await fetchUser();

  print(user);

}

/*

Output

Fetching User...

(wait 2 sec)

Mohd Kasim

*/

/// ============================================================
/// Why Isolate?
/// ============================================================

/*

Use Isolate when

CPU performs huge calculations.

Examples

✔ JSON Parsing

✔ Image Compression

✔ Encryption

✔ Sorting

✔ PDF Generation

*/

Future<void> isolateExample() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for(int i=1;i<=1000000;i++){

      sum+=i;

    }

    return sum;

  });

  print(result);

}

/*

Output

500000500000

*/

/// ============================================================
/// Internal Working
/// ============================================================

/*

Future

↓

Same Isolate

↓

Same Event Loop

↓

Same Memory



------------------------------------------



Isolate

↓

New Isolate

↓

Own Memory

↓

Own Event Loop

*/

/// ============================================================
/// Event Loop
/// ============================================================

/*

Future

uses

Main Event Loop


Isolate

creates

NEW Event Loop

*/

/// ============================================================
/// UI Behaviour
/// ============================================================

/*

Future

Heavy Calculation

↓

UI Freeze ❌


--------------------------------------


Isolate

Heavy Calculation

↓

UI Responsive ✅

*/

/// ============================================================
/// Real Flutter Examples
/// ============================================================

/*

Future

↓

REST API

Firebase

SQLite

SharedPreferences

Secure Storage



--------------------------------------


Isolate

↓

Image Compression

Large JSON

OCR

Encryption

PDF

Excel

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== Future ==========");

  await futureExample();

  print("");

  print("========== Isolate ==========");

  await isolateExample();

}

/// ============================================================
/// Comparison Table
/// ============================================================

/*

Feature               Future           Isolate

Purpose               Async            Heavy CPU

Memory                Shared           Separate

Event Loop            Same             New

UI Freeze             Possible         No

API                   ✅               ❌

Database              ✅               ❌

Image Compression     ❌               ✅

JSON Parsing          Small            Large

Encryption            ❌               ✅

Communication         No              SendPort

*/

/// ============================================================
/// Advantages
/// ============================================================

/*

Future

✔ Simple

✔ Less Memory

✔ Best for I/O



Isolate

✔ Better Performance

✔ No UI Freeze

✔ Heavy Processing

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 Difference between Future and Isolate?

Answer

Future is used for asynchronous
I/O operations.

Isolate is used for CPU-intensive
operations.


-----------------------------------------


Q2 Can Future replace Isolate?

No.

Future cannot prevent heavy CPU work
from blocking the Main Isolate.


-----------------------------------------


Q3 Can Isolate replace Future?

No.

API calls and database operations
should still use Future.


-----------------------------------------


Q4 Which is better?

Neither.

Use the right tool.

Future

↓

I/O

Isolate

↓

CPU

*/

/// ============================================================
/// Memory Trick
/// ============================================================

/*

Future

↓

WAIT


Isolate

↓

WORK


Future

↓

Waiting

Isolate

↓

Calculating

*/