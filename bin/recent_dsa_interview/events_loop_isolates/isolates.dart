import 'dart:isolate';

/*
What are isolates in Flutter?
Isolates in Flutter are used to run heavy tasks in the background without blocking the main UI thread, 
keeping the app smooth and responsive, and we can use them through compute() for simple tasks or Isolate.spawn() for
advanced background processing.

compute()

Simple to use
Best for one-time heavy work
Takes a single input and returns a single result
Commonly used for JSON parsing, image processing, or PDF generation

Isolate.spawn()

Manually creates a new isolate
Used for long-running tasks
Supports continuous communication using SendPort and ReceivePort
Useful for downloads, streaming, or background workers


How did I use isolates in my project?
In my project, I use the compute() function in the Service Book module. When generating PDFs from images—a CPU-intensive task—I call compute(), which runs the PDF generation in a background isolate. This keeps the main UI isolate free, so the app stays smooth and responsive.
Summary:
Isolates let you run code in parallel without blocking the UI.
You can use Isolate.spawn for custom needs, or compute() for simple background tasks.
In my app, I use compute() for PDF generation, following Flutter best practices for performance.
This shows you understand both the theory and practical use of isolates in Flutter



*/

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