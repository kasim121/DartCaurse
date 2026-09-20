import 'dart:isolate';

// ============================================================
// DART ISOLATES
// ============================================================
//
// An Isolate is an independent unit of execution.
//
// Each Isolate has:
// - Its own memory
// - Its own Event Loop
// - Its own call stack
//
// Isolates do NOT directly share memory.
//
// Communication happens through:
//
// SendPort  → sends messages
// ReceivePort → receives messages
//
// ============================================================


// ============================================================
// MAIN ISOLATE
// ============================================================
//
// The main() function runs inside the Main Isolate.
//
// In Flutter, the UI normally runs on the Main Isolate.
// ============================================================

void main() async {

  print('Main Isolate: App started');

  // ----------------------------------------------------------
  // NORMAL / SYNCHRONOUS WORK
  // ----------------------------------------------------------

  print('Main Isolate: Preparing data');


  // ----------------------------------------------------------
  // CREATE A NEW ISOLATE
  // ----------------------------------------------------------
  //
  // Isolate.spawn() creates another isolate.
  //
  // The new isolate starts executing isolateTask().
  // ----------------------------------------------------------

  final receivePort = ReceivePort();

  await Isolate.spawn(
    isolateTask,
    receivePort.sendPort,
  );


  // ----------------------------------------------------------
  // RECEIVE MESSAGE FROM NEW ISOLATE
  // ----------------------------------------------------------

  receivePort.listen((message) {

    print('Main Isolate received: $message');

    receivePort.close();
  });


  print('Main Isolate: Continuing other work');
}


// ============================================================
// NEW ISOLATE
// ============================================================
//
// This function runs in a DIFFERENT isolate.
//
// It does not share variables directly with main().
//
// The SendPort allows this isolate to send data back.
// ============================================================

void isolateTask(SendPort sendPort) {

  print('Worker Isolate: Started');


  // ----------------------------------------------------------
  // HEAVY COMPUTATION
  // ----------------------------------------------------------
  //
  // Imagine this is:
  //
  // - Large JSON parsing
  // - Image processing
  // - Encryption
  // - Complex calculation
  //
  // ----------------------------------------------------------

  int result = 0;

  for (int i = 0; i < 100000000; i++) {
    result += i;
  }


  // ----------------------------------------------------------
  // SEND RESULT BACK TO MAIN ISOLATE
  // ----------------------------------------------------------

  sendPort.send(
    'Heavy calculation completed: $result',
  );
}