// ============================================================
// File: 03_event_loop_vs_isolate.dart
// ============================================================
//
// Topic:
// Event Loop vs Isolate
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

Every Isolate has its own

✔ Event Loop
✔ Event Queue
✔ Microtask Queue

The Event Loop continuously checks these queues
and executes tasks one by one.

*/

/*

============================================================
Simple Definition
============================================================

Event Loop decides

"What should execute next?"

*/

/*

============================================================
Architecture
============================================================

                Main Isolate

                     │

                     ▼

            +-----------------+
            |  Event Loop     |
            +-----------------+
               │          │
               ▼          ▼
      Microtask Queue   Event Queue

               │
               ▼

           Execute Tasks

*/

/*

============================================================
Execution Order
============================================================

Highest Priority

↓

Microtask Queue

↓

Event Queue

*/

/*

============================================================
Microtask Queue
============================================================

Very High Priority

Examples

✔ scheduleMicrotask()

✔ Future.microtask()

These execute before Event Queue.

*/

/*

============================================================
Event Queue
============================================================

Normal Priority

Examples

✔ Future()

✔ Future.delayed()

✔ Timer()

✔ I/O Events

✔ UI Events

*/

void eventLoopExample() {
  print("Start");

  Future(() {
    print("Future");
  });

  Future.microtask(() {
    print("Microtask");
  });

  print("End");
}

/*

Output

Start

End

Microtask

Future

*/

/*

============================================================
Why UI Freezes
============================================================

Main Isolate

↓

Heavy Loop

↓

Event Loop cannot process events

↓

UI Freeze

*/

void uiFreezeExample() {
  print("Heavy Work Started");

  for (int i = 0; i < 1000000000; i++) {}

  print("Heavy Work Finished");
}

/*

During this loop

❌ No Button Click

❌ No Scroll

❌ No Animation

❌ No Rendering

Everything freezes.

*/

/*

============================================================
How Isolate Solves This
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

Future<void> isolateExample() async {
  await Isolate.run(() {
    for (int i = 0; i < 1000000000; i++) {}

    print("Heavy Task Finished");
  });
}

/*

Main Isolate

↓

Keeps Rendering

↓

No Freeze

*/

/*

============================================================
Future vs Event Loop
============================================================

Future

↓

Adds task

↓

Event Queue

↓

Event Loop executes it

Future DOES NOT create another thread.

Future DOES NOT create another Isolate.

*/

void futureExample() {
  print("1");

  Future(() {
    print("2");
  });

  print("3");
}

/*

Output

1

3

2

*/

/*

============================================================
Isolate
============================================================

Creates

NEW

Event Loop

NEW

Memory

NEW

Stack

*/

Future<void> isolateRunExample() async {
  await Isolate.run(() {
    print("Running in Worker Isolate");
  });
}

/*

Output

Running in Worker Isolate

*/

/*

============================================================
Main Function
============================================================

*/

Future<void> main() async {
  print("========== Event Loop Example ==========");

  eventLoopExample();

  print("");

  print("========== Future Example ==========");

  futureExample();

  print("");

  print("========== Isolate Example ==========");

  await isolateRunExample();
}

/*

============================================================
Difference
============================================================

Future

↓

Uses SAME Event Loop

SAME Memory

SAME Isolate


-------------------------------------


Isolate

↓

Creates NEW Event Loop

NEW Memory

NEW Stack


-------------------------------------


Event Loop

↓

Executes queued tasks

One by one

*/


/*

============================================================
Interview Questions
============================================================

Q1 What is Event Loop?

Ans

Event Loop continuously checks the
Microtask Queue and Event Queue
and executes tasks one by one.

-------------------------------------

Q2 Which executes first?

Microtask Queue

↓

Event Queue

-------------------------------------

Q3 Does Future create another thread?

No.

Future uses the same Event Loop.

-------------------------------------

Q4 Does Future create another Isolate?

No.

-------------------------------------

Q5 Why does UI freeze?

Heavy CPU calculations block
the Main Isolate's Event Loop.

-------------------------------------

Q6 How do Isolates solve this?

Heavy work runs in another isolate
having its own Event Loop.

*/


/*

============================================================
Quick Revision
============================================================

Main Isolate

↓

Event Loop

↓

Microtask Queue

↓

Event Queue

↓

Execute


Future

↓

Same Event Loop


Isolate

↓

New Event Loop


Microtask

↓

Higher Priority


Event Queue

↓

Lower Priority

*/