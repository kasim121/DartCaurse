// ============================================================
// File: 10_isolate_lifecycle.dart
// ============================================================
//
// Topic: Isolate Lifecycle
//
// ============================================================

import 'dart:isolate';

/// ============================================================
/// Definition
/// ============================================================

/*

An Isolate goes through different stages
from creation to termination.

Lifecycle

Create
   ↓
Start
   ↓
Execute
   ↓
Communicate
   ↓
Exit
   ↓
Destroyed

*/

/// ============================================================
/// Simple Definition
/// ============================================================

/*

Every Isolate has a beginning,
does some work,
communicates if required,
then exits.

*/

/// ============================================================
/// Lifecycle Diagram
/// ============================================================

/*

Application

↓

Main Isolate

↓

Isolate.spawn()

↓

Worker Isolate Created

↓

Execute Task

↓

Send Result

↓

Exit

↓

Destroyed

*/

/// ============================================================
/// Worker
/// ============================================================

void worker(SendPort sendPort) {

  print("Worker Started");

  int result = 25 * 4;

  sendPort.send(result);

  print("Worker Finished");

}

/// ============================================================
/// Lifecycle Example
/// ============================================================

Future<void> lifecycleExample() async {

  print("Step 1 : Main Isolate Started");

  ReceivePort receivePort = ReceivePort();

  print("Step 2 : Creating Worker Isolate");

  await Isolate.spawn(
    worker,
    receivePort.sendPort,
  );

  receivePort.listen((message) {

    print("Step 3 : Result Received : $message");

    receivePort.close();

    print("Step 4 : Communication Closed");

  });

}

/*

Output

Step 1 : Main Isolate Started

Step 2 : Creating Worker Isolate

Worker Started

Worker Finished

Step 3 : Result Received : 100

Step 4 : Communication Closed

*/

/// ============================================================
/// Isolate States
/// ============================================================

/*

1. Created

Memory allocated.

---------------------------

2. Running

Worker starts executing.

---------------------------

3. Communicating

Messages exchanged.

---------------------------

4. Completed

Task completed.

---------------------------

5. Destroyed

Memory released.

*/

/// ============================================================
/// Isolate.run() Lifecycle
/// ============================================================

/*

Main

↓

Create Isolate

↓

Run Task

↓

Return Result

↓

Destroy Automatically

*/

Future<void> isolateRunExample() async {

  final result = await Isolate.run(() {

    return "Completed";

  });

  print(result);

}

/*

Output

Completed

*/

/// ============================================================
/// Isolate.spawn() Lifecycle
/// ============================================================

/*

Main

↓

Spawn

↓

Worker Starts

↓

Communicate

↓

Manual Close

↓

Kill / Exit

*/

/// ============================================================
/// Isolate.kill()
/// ============================================================

Future<void> killExample() async {

  ReceivePort receivePort = ReceivePort();

  Isolate isolate = await Isolate.spawn(
    worker,
    receivePort.sendPort,
  );

  isolate.kill(priority: Isolate.immediate);

  receivePort.close();

  print("Worker Killed");

}

/*

Output

Worker Killed

*/

/// ============================================================
/// Isolate.exit()
/// ============================================================

void exitWorker(SendPort sendPort) {

  Isolate.exit(
    sendPort,
    "Task Completed",
  );

}

Future<void> exitExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    exitWorker,
    receivePort.sendPort,
  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/*

Output

Task Completed

*/

/// ============================================================
/// Real Flutter Examples
/// ============================================================

/*

Lifecycle is followed in

✔ Image Compression

✔ OCR

✔ PDF Generation

✔ Background Worker

✔ Encryption

✔ JSON Parsing

*/

/// ============================================================
/// Main
/// ============================================================

Future<void> main() async {

  print("========== Lifecycle ==========");

  await lifecycleExample();

  await Future.delayed(
    const Duration(seconds: 1),
  );

  print("");

  print("========== Isolate.run ==========");

  await isolateRunExample();

  print("");

  print("========== Isolate.exit ==========");

  await exitExample();

  print("");

  print("========== Isolate.kill ==========");

  await killExample();

}

/// ============================================================
/// Advantages
/// ============================================================

/*

✔ Independent Execution

✔ Safe Memory

✔ Better Performance

✔ No Race Condition

✔ No Shared Memory

*/

/// ============================================================
/// Interview Questions
/// ============================================================

/*

Q1 What is the lifecycle of an Isolate?

Ans

Create

↓

Run

↓

Communicate

↓

Exit

↓

Destroyed


------------------------------------------------

Q2 Which API automatically destroys
the isolate?

Ans

Isolate.run()


------------------------------------------------

Q3 Which API keeps the isolate alive?

Ans

Isolate.spawn()


------------------------------------------------

Q4 How do we manually terminate
an isolate?

Ans

isolate.kill()


------------------------------------------------

Q5 Which API exits from inside
the worker?

Ans

Isolate.exit()


*/

/// ============================================================
/// Quick Revision
/// ============================================================

/*

Application

↓

Main Isolate

↓

Spawn

↓

Worker Created

↓

Execute

↓

Communicate

↓

Exit

↓

Destroyed

run()

↓

Auto Cleanup

spawn()

↓

Manual Lifecycle

kill()

↓

Force Stop

exit()

↓

Graceful Stop

*/