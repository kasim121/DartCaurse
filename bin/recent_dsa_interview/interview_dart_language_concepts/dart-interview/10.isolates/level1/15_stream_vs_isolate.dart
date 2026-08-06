// ============================================================
// File: 15_stream_vs_isolate.dart
// ============================================================
//
// Topic:
// Stream vs Isolate
//
// ============================================================

import 'dart:async';
import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

Stream

A Stream delivers data or events
continuously over time.

Examples

✔ WebSocket
✔ Firebase
✔ Location Updates
✔ Camera Frames
✔ Audio Stream
✔ Download Progress



--------------------------------------------


Isolate

An Isolate performs CPU-intensive work
without blocking the Main Isolate.

Examples

✔ Image Compression
✔ JSON Parsing
✔ Encryption
✔ OCR
✔ PDF Generation

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

Stream

↓

Delivers Data


Isolate

↓

Processes Heavy Data

*/

/// ============================================================
/// Stream Example
/// ============================================================

Stream<int> counterStream() async* {

  for (int i = 1; i <= 5; i++) {

    await Future.delayed(
      const Duration(seconds: 1),
    );

    yield i;

  }

}

Future<void> streamExample() async {

  await for (final value in counterStream()) {

    print(value);

  }

}

/*

Output

1
2
3
4
5

*/

/// ============================================================
/// Stream + Isolate Example
/// ============================================================

Stream<List<int>> imageStream() async* {

  while (true) {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    // Simulating an image frame
    yield List.filled(1000000, 255);

  }

}

Future<void> processImageStream() async {

  imageStream().listen((image) async {

    final compressed = await Isolate.run(() {

      // Heavy CPU Processing
      return image.length;

    });

    print("Compressed Size : $compressed");

  });

}

/*

Here,

The Stream itself is NOT heavy.

The heavy task is

Image Compression.

Therefore,

only the processing
runs inside an Isolate.

*/

/// ============================================================
/// Isolate Example
/// ============================================================

Future<void> isolateExample() async {

  final result = await Isolate.run(() {

    int sum = 0;

    for (int i = 1; i <= 1000000; i++) {

      sum += i;

    }

    return sum;

  });

  print(result);

}

/// ============================================================
/// Internal Working
/// ============================================================

/*

Stream

↓

Produces Events

↓

Main Isolate


Heavy Processing?

↓

YES

↓

Use Isolate



---------------------------------------



Isolate

↓

New Memory

↓

New Event Loop

↓

Heavy Calculation

*/

/// ============================================================
/// Flutter Examples
/// ============================================================

/*

Use Stream

✔ Firebase

✔ WebSocket

✔ Bluetooth

✔ GPS

✔ Camera Frames

✔ Audio Stream

✔ Download Progress



-------------------------------------


Use Isolate

✔ Image Compression

✔ Face Detection

✔ OCR

✔ Encryption

✔ Large JSON Parsing

✔ PDF Generation

*/

/// ============================================================
/// Real Combination
/// ============================================================

/*

API (Future)

↓

Large JSON

↓

Isolate.run()

↓

UI



-------------------------------------



Camera Stream

↓

Image Frame

↓

Isolate.run()

↓

Image Compression

↓

UI



-------------------------------------



WebSocket Stream

↓

Incoming Data

↓

Heavy Analysis

↓

Isolate.run()

↓

UI

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== Stream ==========");

  await streamExample();

  print("");

  print("========== Isolate ==========");

  await isolateExample();

  print("");

  print("========== Stream + Isolate ==========");

  processImageStream();

}

/// ============================================================
/// Comparison
/// ============================================================

/*

Feature                Stream            Isolate

Purpose                Deliver Events    Heavy Processing

New Memory             ❌                ✅

New Event Loop         ❌                ✅

Continuous Data        ✅                ❌

Heavy CPU              ❌                ✅

Firebase               ✅                ❌

WebSocket              ✅                ❌

JSON Parsing           ❌                ✅

OCR                    ❌                ✅

Image Compression      ❌                ✅

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 Difference between Stream and Isolate?

Answer

A Stream continuously delivers data.

An Isolate performs CPU-intensive work.

------------------------------------------------

Q2 When should we use Stream with Isolate?

Answer

When each event from a Stream
requires heavy CPU processing.

Example

Camera Stream

↓

Image Compression

↓

Isolate

------------------------------------------------

Q3 Can Stream replace Isolate?

No.

Stream delivers events.

It doesn't move heavy work
off the Main Isolate.

------------------------------------------------

Q4 Can Isolate replace Stream?

No.

An Isolate performs computation.

It doesn't provide continuous
event delivery.

------------------------------------------------

Q5 Real Flutter Example?

Camera Stream

↓

Receive Image

↓

Compress Image

↓

Isolate.run()

↓

Display UI

*/

/// ============================================================
/// Memory Trick
/// ============================================================

/*

Future

↓

GET DATA


Stream

↓

GET CONTINUOUS DATA


Isolate

↓

PROCESS HEAVY DATA


Remember

Future

↓

One Response


Stream

↓

Many Responses


Isolate

↓

Heavy Processing

*/