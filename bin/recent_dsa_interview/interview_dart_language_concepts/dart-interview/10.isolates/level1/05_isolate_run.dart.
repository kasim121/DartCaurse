// ============================================================
// File: 05_isolate_run.dart
// ============================================================
//
// Topic: Isolate.run()
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

Isolate.run() creates a temporary worker isolate,
executes a function, returns the result,
and automatically destroys the isolate.

It is the easiest way to perform
CPU-intensive work in Dart.

*/


/*

============================================================
Simple Definition
============================================================

Run a heavy task in another isolate
and get the result back.

*/


/*

============================================================
Syntax
============================================================

final result = await Isolate.run(() {

  // Heavy Task

  return result;

});

*/


/*

============================================================
Why do we use Isolate.run()?
============================================================

Heavy CPU tasks block the Main Isolate.

Examples

✔ JSON Parsing

✔ Image Compression

✔ Encryption

✔ PDF Generation

✔ Excel Generation

✔ Large Calculations

*/


/*

============================================================
How it Works
============================================================

Main Isolate

        │

        ▼

Isolate.run()

        │

Creates Worker Isolate

        │

Executes Heavy Task

        │

Returns Result

        │

Worker Isolate Destroyed

*/


/*

============================================================
Example 1
============================================================

Simple Calculation

*/

Future<void> simpleExample() async {

  final result = await Isolate.run(() {

    return 10 + 20;

  });

  print(result);

}

/*

Output

30

*/


/*

============================================================
Example 2
============================================================

Large Sum

*/

Future<void> largeSumExample() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for (int i = 1; i <= 1000000; i++) {
      sum += i;
    }

    return sum;

  });

  print(result);

}

/*

Output

500000500000

*/


/*

============================================================
Example 3
============================================================

Prime Number Check

*/

bool isPrime(int number) {

  if (number < 2) return false;

  for (int i = 2; i * i <= number; i++) {

    if (number % i == 0) {
      return false;
    }

  }

  return true;

}

Future<void> primeExample() async {

  final result = await Isolate.run(() {

    return isPrime(999983);

  });

  print(result);

}

/*

Output

true

*/


/*

============================================================
Example 4
============================================================

Large JSON Parsing

*/

Future<void> jsonExample() async {

  final data = await Isolate.run(() {

    return {

      "id":1,

      "name":"Kasim",

      "city":"Mumbai"

    };

  });

  print(data);

}

/*

Output

{id:1,name:Kasim,city:Mumbai}

*/


/*

============================================================
Advantages
============================================================

✔ Very Easy

✔ Cleaner Code

✔ Automatically creates isolate

✔ Automatically destroys isolate

✔ Returns result directly

✔ No SendPort

✔ No ReceivePort

*/


/*

============================================================
Limitations
============================================================

❌ Cannot communicate continuously

❌ Not suitable for long-running workers

❌ Cannot receive multiple messages

For those,

Use Isolate.spawn()

*/


/*

============================================================
Isolate.run() vs Isolate.spawn()
============================================================

Isolate.run()

✔ Simple

✔ One Task

✔ Returns Result

✔ Auto Cleanup

------------------------------------

Isolate.spawn()

✔ Advanced

✔ Long Running

✔ Multiple Messages

✔ Uses SendPort

✔ Uses ReceivePort

*/


/*

============================================================
Real Flutter Examples
============================================================

✔ Large JSON Parsing

✔ Image Compression

✔ Encryption

✔ Decryption

✔ PDF Generation

✔ Excel Generation

✔ Large List Sorting

*/


Future<void> main() async {

  print("========== Example 1 ==========");

  await simpleExample();

  print("");

  print("========== Example 2 ==========");

  await largeSumExample();

  print("");

  print("========== Example 3 ==========");

  await primeExample();

  print("");

  print("========== Example 4 ==========");

  await jsonExample();

}

/*

============================================================
Interview Questions
============================================================

Q1 What is Isolate.run()?

Ans

It creates a temporary isolate,
executes a task,
returns the result,
and automatically destroys the isolate.

------------------------------------------------

Q2 Why use Isolate.run()?

Ans

To execute CPU-intensive work
without blocking the Main Isolate.

------------------------------------------------

Q3 Does Isolate.run() require
SendPort and ReceivePort?

Ans

No.

It manages communication internally.

------------------------------------------------

Q4 When should we use Isolate.run()?

Ans

For one-time heavy computations like

✔ JSON Parsing

✔ Image Compression

✔ Encryption

✔ PDF Generation

------------------------------------------------

Q5 When should we NOT use Isolate.run()?

Ans

When continuous communication
or long-running background workers
are required.

Use Isolate.spawn() instead.

*/


/*

============================================================
Quick Revision
============================================================

Isolate.run()

↓

Creates Worker Isolate

↓

Runs Heavy Task

↓

Returns Result

↓

Worker Destroyed

Best For

✔ One-Time Task

✔ CPU Intensive Task

No

❌ SendPort

❌ ReceivePort

*/