// ============================================================
// File: 08_send_port.dart
// ============================================================
//
// Topic: SendPort
//
// ============================================================

import 'dart:isolate';

/*

============================================================
Definition
============================================================

SendPort is used to send messages
from one isolate to another.

Think of it as an Outbox.

ReceivePort receives messages.

SendPort sends messages.

*/


/*

============================================================
Simple Definition
============================================================

SendPort sends messages
to another isolate.

*/


/*

============================================================
Why do we need SendPort?
============================================================

Every Isolate has its own memory.

They cannot directly access each other's variables.

Instead,

they communicate using

✔ SendPort

✔ ReceivePort

*/


/*

============================================================
Architecture
============================================================

Main Isolate

ReceivePort

      ▲
      │
      │
SendPort
      │
      ▼

Worker Isolate

*/


/*

============================================================
How to get a SendPort?
============================================================

ReceivePort receivePort = ReceivePort();

SendPort sendPort = receivePort.sendPort;

The SendPort belongs to the ReceivePort
and is used to send messages to it.

*/


/*

============================================================
Worker Example
============================================================
*/

void worker(SendPort sendPort) {

  sendPort.send("Hello Main Isolate");

}

/*

============================================================
Basic Example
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
Sending Integer
============================================================
*/

void sendInteger(SendPort sendPort) {

  sendPort.send(100);

}

Future<void> integerExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    sendInteger,
    receivePort.sendPort,
  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/*

Output

100

*/


/*

============================================================
Sending List
============================================================
*/

void sendList(SendPort sendPort) {

  sendPort.send([
    "Flutter",
    "Dart",
    "Isolate",
  ]);

}

Future<void> listExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    sendList,
    receivePort.sendPort,
  );

  receivePort.listen((message) {

    print(message);

    receivePort.close();

  });

}

/*

Output

[Flutter, Dart, Isolate]

*/


/*

============================================================
Sending Map
============================================================
*/

void sendMap(SendPort sendPort) {

  sendPort.send({

    "id":1,

    "name":"Kasim",

    "city":"Mumbai"

  });

}

Future<void> mapExample() async {

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    sendMap,
    receivePort.sendPort,
  );

  receivePort.listen((message){

    print(message);

    receivePort.close();

  });

}

/*

Output

{id:1,name:Kasim,city:Mumbai}

*/


/*

============================================================
Sending Custom Object
============================================================
*/

class Employee {

  final int id;

  final String name;

  Employee(this.id,this.name);

  @override
  String toString() {

    return "Employee(id:$id,name:$name)";

  }

}

void sendEmployee(SendPort sendPort){

  sendPort.send(
    Employee(1,"Kasim"),
  );

}

Future<void> objectExample() async{

  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(
    sendEmployee,
    receivePort.sendPort,
  );

  receivePort.listen((message){

    print(message);

    receivePort.close();

  });

}

/*

Output

Employee(id:1,name:Kasim)

*/


/*

============================================================
What can SendPort send?
============================================================

✔ int

✔ double

✔ bool

✔ String

✔ List

✔ Map

✔ SendPort

✔ TransferableTypedData

✔ Serializable Objects

*/


/*

============================================================
What cannot be sent?
============================================================

❌ BuildContext

❌ Widget

❌ AnimationController

❌ TextEditingController

❌ Open Socket

❌ Database Connection

*/


/*

============================================================
Real Flutter Examples
============================================================

✔ JSON Parsing

✔ Image Compression

✔ OCR

✔ Encryption

✔ Background Worker

✔ Report Generation

*/


Future<void> main() async{

  print("========== Basic ==========");

  await basicExample();

  await Future.delayed(Duration(seconds:1));

  print("");

  print("========== Integer ==========");

  await integerExample();

  await Future.delayed(Duration(seconds:1));

  print("");

  print("========== List ==========");

  await listExample();

  await Future.delayed(Duration(seconds:1));

  print("");

  print("========== Map ==========");

  await mapExample();

  await Future.delayed(Duration(seconds:1));

  print("");

  print("========== Object ==========");

  await objectExample();

}

/*

============================================================
Interview Questions
============================================================

Q1 What is SendPort?

Ans

SendPort is used to send messages
from one isolate to another.

------------------------------------------------

Q2 Why do we need SendPort?

Ans

Because isolates do not share memory.

Communication happens
through messages.

------------------------------------------------

Q3 Can SendPort send multiple messages?

Ans

Yes.

sendPort.send(...)

can be called multiple times.

------------------------------------------------

Q4 Can SendPort send any object?

Ans

No.

Only sendable values can be transferred.
Objects tied to the UI or native resources
cannot be sent.

------------------------------------------------

Q5 Difference between SendPort and ReceivePort?

ReceivePort

↓

Receives Messages


SendPort

↓

Sends Messages

*/


/*

============================================================
Quick Revision
============================================================

ReceivePort

↓

Inbox

↓

Receives Messages


SendPort

↓

Outbox

↓

Sends Messages


Communication

SendPort

↓

ReceivePort

*/