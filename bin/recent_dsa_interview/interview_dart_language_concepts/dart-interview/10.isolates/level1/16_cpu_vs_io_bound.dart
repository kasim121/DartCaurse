// ============================================================
// File: 16_cpu_vs_io_bound.dart
// ============================================================
//
// Topic:
// CPU Bound vs I/O Bound
//
// ============================================================

import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

CPU Bound

A task that spends most of its time
performing calculations using the CPU.



------------------------------------------



I/O Bound

A task that spends most of its time
waiting for an external resource.

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

CPU Bound

↓

CPU is Working



I/O Bound

↓

CPU is Waiting

*/

/// ============================================================
/// CPU Bound Examples
/// ============================================================

/*

✔ Image Compression

✔ Image Processing

✔ OCR

✔ Face Detection

✔ Encryption

✔ Decryption

✔ Large JSON Parsing

✔ Sorting Huge List

✔ Matrix Multiplication

✔ PDF Generation

✔ Excel Generation

*/

/// ============================================================
/// I/O Bound Examples
/// ============================================================

/*

✔ REST API

✔ Firebase

✔ SQLite

✔ File Reading

✔ File Writing

✔ SharedPreferences

✔ Secure Storage

✔ Bluetooth

✔ WebSocket

*/

/// ============================================================
/// I/O Bound Example
/// ============================================================

Future<String> fetchUser() async {

  await Future.delayed(
    const Duration(seconds: 2),
  );

  return "Mohd Kasim";

}

Future<void> ioExample() async {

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
/// CPU Bound Example
/// ============================================================

Future<void> cpuExample() async {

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

/// ============================================================
/// Wrong Example
/// ============================================================

Future<void> wrongExample() async {

  int sum = 0;

  for (int i = 1; i <= 1000000000; i++) {

    sum += i;

  }

  print(sum);

}

/*

Although the function is async,

the heavy calculation

still runs on

Main Isolate.

UI freezes.

*/

/// ============================================================
/// Which Dart Feature?
/// ============================================================

/*

CPU Bound

↓

Isolate.run()

or

compute()



--------------------------------------



I/O Bound

↓

Future

↓

async/await

*/

/// ============================================================
/// Flutter Examples
/// ============================================================

/*

API

↓

Future


--------------------------------------


Camera Stream

↓

Image Compression

↓

Isolate


--------------------------------------


Large JSON

↓

Future (Download)

↓

Isolate (Parsing)

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== I/O Bound ==========");

  await ioExample();

  print("");

  print("========== CPU Bound ==========");

  await cpuExample();

}

/// ============================================================
/// Comparison Table
/// ============================================================

/*

Feature              CPU Bound           I/O Bound

CPU Busy             ✅                  ❌

Waiting              ❌                  ✅

Uses Future          ❌                  ✅

Uses Isolate         ✅                  ❌

UI Freeze            Possible            No

Examples

Image Compression    ✅                  ❌

Large JSON Parsing   ✅                  ❌

API                  ❌                  ✅

Firebase             ❌                  ✅

SQLite               ❌                  ✅

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 What is a CPU-bound task?

Answer

A CPU-bound task spends most of its time
performing calculations using the CPU.

------------------------------------------------

Q2 What is an I/O-bound task?

Answer

An I/O-bound task spends most of its time
waiting for external resources such as
network, database or file system.

------------------------------------------------

Q3 Which should use Isolate?

Answer

CPU-bound tasks.

------------------------------------------------

Q4 Which should use Future?

Answer

I/O-bound tasks.

------------------------------------------------

Q5 Is JSON parsing always CPU-bound?

Answer

Small JSON

↓

No

Large JSON

↓

Yes

Heavy parsing should use an Isolate.

*/

/// ============================================================
/// Memory Trick
/// ============================================================

/*

CPU

↓

CALCULATE

↓

Isolate



I/O

↓

WAIT

↓

Future



CPU

↓

Working



I/O

↓

Waiting

*/