// ============================================================
// File: 04_main_isolate.dart
// ============================================================
//
// Topic: Main Isolate
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

The Main Isolate is the first isolate created
when a Dart or Flutter application starts.

It is responsible for running the application's
main() function and executing all UI-related work.

*/


/*

============================================================
Simple Definition
============================================================

Main Isolate is the application's primary worker.

It handles

✔ UI Rendering

✔ User Interaction

✔ Event Loop

✔ Future Execution

*/


/*

============================================================
Architecture
============================================================

App Starts

        │

        ▼

Main Isolate

        │

        ▼

+------------------------+
| main()                 |
| Event Loop             |
| UI Rendering           |
| Gesture Handling       |
| Animation              |
+------------------------+

        │

Heavy Task?

        │

        ▼

Spawn Worker Isolate

*/


/*

============================================================
Responsibilities
============================================================

Main Isolate handles

✔ Widgets

✔ Build()

✔ Rendering

✔ Animation

✔ Button Click

✔ Gesture Detection

✔ Future

✔ Stream

✔ Event Loop

*/


/*

============================================================
What Happens Without Worker Isolate?
============================================================

Main Isolate

↓

Button Click

↓

Heavy Loop

↓

UI Stops

*/

void heavyCalculation() {

  print("Heavy Work Started");

  int sum = 0;

  for (int i = 0; i < 500000000; i++) {
    sum += i;
  }

  print("Heavy Work Finished");

}

/*

User Experience

Tap Button

↓

Loading

↓

Freeze ❌

*/


/*

============================================================
Using Worker Isolate
============================================================

Main Isolate

↓

UI

↓

Responsive

Worker Isolate

↓

Heavy Work

*/

Future<void> workerExample() async {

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

Tap Button

↓

Loading

↓

Animation Works

↓

Scroll Works

↓

Result

*/


/*

============================================================
Flutter Example
============================================================

BAD

onPressed: () {

  heavyCalculation();

}

UI freezes.


GOOD

onPressed: () async {

  await Isolate.run(() {

      heavyCalculation();

  });

}

UI remains smooth.

*/


/*

============================================================
Main Function
============================================================

*/

Future<void> main() async {

  print("Application Started");

  print("");

  print("Current Isolate");

  print(Isolate.current.debugName);

  print("");

  print("Running Worker Isolate");

  await workerExample();

  print("");

  print("Application Finished");

}

/*

Expected Output

Application Started

Current Isolate

main

Running Worker Isolate

124999999750000000

Application Finished

*/


/*

============================================================
Main Isolate vs Worker Isolate
============================================================

Main Isolate

✔ UI

✔ Rendering

✔ Animation

✔ Event Loop

✔ User Interaction


Worker Isolate

✔ Heavy Calculation

✔ Encryption

✔ JSON Parsing

✔ Compression

✔ PDF Generation

✔ Image Processing

*/


/*

============================================================
Can Main Isolate Access Worker Memory?
============================================================

No.

Every isolate has

✔ Separate Memory

✔ Separate Stack

✔ Separate Event Loop

Communication happens only using

✔ SendPort

✔ ReceivePort

*/


/*

============================================================
Flutter Real Examples
============================================================

Use Worker Isolate For

✔ Image Compression

✔ OCR

✔ Large JSON Parsing

✔ PDF Generation

✔ Excel Generation

✔ AI Processing

✔ Encryption

Don't use Worker Isolate For

❌ API Calls

❌ Shared Preferences

❌ Database Queries

❌ File Reading

Those are I/O operations.

*/


/*

============================================================
Interview Questions
============================================================

Q1 What is the Main Isolate?

Answer

The Main Isolate is the first isolate created
when a Dart or Flutter application starts.
It executes the main() function and handles
all UI-related work.

------------------------------------------------

Q2 Why should heavy work not run
on the Main Isolate?

Answer

Because it blocks the Event Loop,
causing UI freezes and poor user experience.

------------------------------------------------

Q3 What should run on the Main Isolate?

✔ UI Rendering

✔ Gestures

✔ Animations

✔ Widget Building

------------------------------------------------

Q4 What should run on Worker Isolates?

✔ Image Compression

✔ JSON Parsing

✔ Encryption

✔ Large Calculations

✔ PDF Generation

------------------------------------------------

Q5 Can the Main Isolate share memory
with Worker Isolates?

No.

Communication happens only through
SendPort and ReceivePort.

*/


/*

============================================================
Quick Revision
============================================================

Application Starts

↓

Main Isolate

↓

main()

↓

UI

↓

Heavy Work?

↓

Spawn Worker Isolate


Main Isolate

↓

UI


Worker Isolate

↓

Heavy Calculation


No Shared Memory

Uses

✔ SendPort

✔ ReceivePort

*/