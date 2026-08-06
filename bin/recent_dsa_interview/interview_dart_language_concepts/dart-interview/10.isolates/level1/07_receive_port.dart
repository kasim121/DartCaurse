// ============================================================
// File: 07_receive_port.dart
// ============================================================
//
// Topic: ReceivePort
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

ReceivePort is used to receive messages
from another isolate.

It acts like an inbox.

Another isolate sends messages using SendPort,
and ReceivePort receives them.

*/


/*

============================================================
Simple Definition
============================================================

ReceivePort receives messages
coming from another isolate.

Think of it as an Inbox.

*/


/*

============================================================
Why do we need ReceivePort?
============================================================

Isolates do not share memory.

Therefore,

they communicate only by sending messages.

To receive those messages,

we use ReceivePort.

*/


/*

============================================================
Architecture
============================================================

Main Isolate

ReceivePort

      ▲

      │

SendPort

Worker Isolate

*/


/*

============================================================
Creating a ReceivePort
============================================================

*/

ReceivePort receivePort = ReceivePort();

/*

Now this isolate is ready
to receive messages.

*/


/*

============================================================
Receiving Messages
============================================================

*/

void receiveMessageExample() {

  receivePort.listen((message) {

    print("Received : $message");

  });

}

/*

============================================================
Worker
============================================================

*/

void worker(SendPort sendPort) {

  sendPort.send("Hello Main Isolate");

}

/*

============================================================
Complete Example
============================================================

*/

Future<void> basicExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(

    worker,

    receivePort.sendPort,

  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/*

Output

Hello Main Isolate

*/


/*

============================================================
Receiving Multiple Messages
============================================================

*/

void worker2(SendPort sendPort) {

  sendPort.send("Message 1");

  sendPort.send("Message 2");

  sendPort.send("Message 3");

}

Future<void> multipleMessageExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(

    worker2,

    receivePort.sendPort,

  );

  receivePort.listen((message) {

    print(message);

  });

}

/*

Output

Message 1

Message 2

Message 3

*/


/*

============================================================
Close ReceivePort
============================================================

*/

Future<void> closeExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(

    worker,

    receivePort.sendPort,

  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/*

Always close ReceivePort
when communication is finished.

Otherwise,

resources remain allocated.

*/


/*

============================================================
ReceivePort Properties
============================================================

ReceivePort

↓

sendPort

Provides a SendPort
that another isolate can use.

Example

ReceivePort rp = ReceivePort();

SendPort sp = rp.sendPort;

*/


/*

============================================================
ReceivePort Methods
============================================================

listen()

Receives messages.

---------------------------------

close()

Stops listening.

---------------------------------

first

Gets first message.

---------------------------------

isBroadcast

Checks if stream is broadcast.

*/


/*

============================================================
Real Flutter Examples
============================================================

✔ Background Worker

✔ Image Compression

✔ JSON Parsing

✔ Encryption

✔ OCR

✔ Download Manager

*/


Future<void> main() async {

  print("========== Example 1 ==========");

  await basicExample();

  await Future.delayed(Duration(seconds:1));

  print("");

  print("========== Example 2 ==========");

  await multipleMessageExample();

}

/*

============================================================
Interview Questions
============================================================

Q1 What is ReceivePort?

Ans

ReceivePort receives messages
coming from another isolate.

------------------------------------------------

Q2 Why do we need ReceivePort?

Ans

Because isolates cannot share memory.

Messages are received
using ReceivePort.

------------------------------------------------

Q3 Can ReceivePort receive
multiple messages?

Ans

Yes.

It behaves like a Stream.

------------------------------------------------

Q4 Why should we close ReceivePort?

Ans

To release resources
and stop listening.

------------------------------------------------

Q5 What does ReceivePort.sendPort return?

Ans

It returns a SendPort
that another isolate
can use to send messages.

*/


/*

============================================================
Quick Revision
============================================================

ReceivePort

↓

Receive Messages

↓

listen()

↓

close()

↓

Acts Like

Inbox

*/