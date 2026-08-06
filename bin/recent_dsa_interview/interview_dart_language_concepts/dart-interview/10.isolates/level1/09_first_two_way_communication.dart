// ============================================================
// File: 09_first_two_way_communication.dart
// ============================================================
//
// Topic: Two-Way Communication Between Isolates
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

Two-way communication means both isolates
can send and receive messages from each other.

Main Isolate  <------->  Worker Isolate

Unlike previous examples,
communication is not one-way.

*/


/*

============================================================
Simple Definition
============================================================

Both isolates can talk to each other.

Main sends data.

Worker processes it.

Worker sends result back.

*/


/*

============================================================
Why do we need it?
============================================================

Sometimes the worker isolate needs
multiple requests from the Main Isolate.

Examples

✔ Chat System

✔ Download Manager

✔ Background Service

✔ Worker Pool

✔ Long Running Tasks

*/


/*

============================================================
Architecture
============================================================

          Main Isolate

     ReceivePort (Inbox)

             ▲
             │
             │
         SendPort
             │
             ▼

        Worker Isolate

     ReceivePort (Inbox)

             ▲
             │
             │
         SendPort

Both isolates can now
send and receive messages.

*/


// ============================================================
// Worker
// ============================================================

void worker(ReceivePort workerReceivePort) {

  // SendPort of Main Isolate
  SendPort mainSendPort = workerReceivePort.sendPort;

  workerReceivePort.listen((message) {

    if (message is List) {

      final int number = message[0];

      final SendPort replyPort = message[1];

      int result = number * number;

      replyPort.send(result);

    }

  });

}

// ============================================================
// Example
// ============================================================

Future<void> twoWayCommunicationExample() async {

  ReceivePort workerReceivePort = ReceivePort();

  await Isolate.spawn(
    worker,
    workerReceivePort,
  );

  ReceivePort replyPort = ReceivePort();

  // Send Number + ReplyPort
  workerReceivePort.sendPort.send([
    10,
    replyPort.sendPort,
  ]);

  replyPort.listen((message) {

    print("Square : $message");

    replyPort.close();

    workerReceivePort.close();

  });

}

/*

Output

Square : 100

*/


/*

============================================================
How It Works
============================================================

Step 1

Main creates

ReceivePort

↓

Worker starts


------------------------------------


Step 2

Main sends

10

+

ReplyPort


------------------------------------


Step 3

Worker receives

10


------------------------------------


Step 4

Worker calculates

10 * 10


------------------------------------


Step 5

Worker sends

100

back


------------------------------------


Step 6

Main receives

100

*/


/*

============================================================
Real Flutter Examples
============================================================

✔ Download Manager

✔ Background Sync

✔ OCR

✔ Image Processing

✔ JSON Worker

✔ Encryption Worker

✔ Background Upload

*/


Future<void> main() async {

  await twoWayCommunicationExample();

}

/*

============================================================
Advantages
============================================================

✔ Continuous Communication

✔ Bidirectional Messaging

✔ Suitable for Long-running Workers

✔ Better than repeatedly creating isolates

*/


/*

============================================================
Disadvantages
============================================================

❌ More Boilerplate

❌ Requires ReceivePort

❌ Requires SendPort

❌ Need to close ports manually

*/


/*

============================================================
Interview Questions
============================================================

Q1 What is Two-Way Communication?

Ans

Both isolates can send and receive
messages from each other.

------------------------------------------------

Q2 Why do we need ReplyPort?

Ans

The worker isolate needs a SendPort
to send the processed result back
to the Main Isolate.

------------------------------------------------

Q3 Can both isolates communicate continuously?

Ans

Yes.

Using SendPort and ReceivePort,
they can exchange multiple messages.

------------------------------------------------

Q4 Difference between one-way
and two-way communication?

One-way

Main -----> Worker

No response.


Two-way

Main <-----> Worker

Request + Response.

------------------------------------------------

Q5 Real Flutter use cases?

✔ Download Manager

✔ Background Worker

✔ Image Compression

✔ OCR

✔ Encryption

✔ JSON Parsing

*/


/*

============================================================
Quick Revision
============================================================

Main Isolate

↓

ReceivePort

↓

SendPort

↓

Worker Isolate

↓

ReceivePort

↓

SendPort

↓

Reply

Request

↓

Response

*/