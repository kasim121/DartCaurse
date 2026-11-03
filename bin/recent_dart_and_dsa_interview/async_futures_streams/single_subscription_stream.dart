import 'dart:async';

// ======================================================
// SINGLE-SUBSCRIPTION STREAM IN DART
// ======================================================

// DEFINITION:
// A single-subscription stream allows only one listener
// to subscribe to the stream during its lifetime.
//
// USE CASES:
// 1. File processing
// 2. Downloading data
// 3. Processing a sequence of asynchronous events
// 4. Receiving data intended for one consumer
//
// StreamController() creates a single-subscription stream
// by default.

void main() {
  // Create a single-subscription StreamController.
  final controller = StreamController<String>();

  // Access the stream.
  final stream = controller.stream;

  // Register the only listener.
  stream.listen(
    (event) {
      print('Listener received: $event');
    },
    onDone: () {
      print('Stream completed');
    },
  );

  // Emit events.
  controller.add('File download started');
  controller.add('Downloading file...');
  controller.add('File download completed');

  // Close the controller after adding events.
  controller.close();
}

// EXPECTED OUTPUT:
//
// Listener received: File download started
// Listener received: Downloading file...
// Listener received: File download completed
// Stream completed
