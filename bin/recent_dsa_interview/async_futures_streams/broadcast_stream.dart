import 'dart:async';

// ======================================================
// BROADCAST STREAM IN DART
// ======================================================

// DEFINITION:
// A broadcast stream allows multiple listeners to listen
// to the same stream and receive emitted events.
//
// USE CASES:
// 1. Notifications
// 2. Login/logout events
// 3. Real-time updates
// 4. Communication between multiple listeners
//
// StreamController.broadcast() creates a broadcast stream.

void main() {
  // Create a broadcast StreamController.
  final controller = StreamController<String>.broadcast();

  // Access the stream.
  final stream = controller.stream;

  // Listener 1
  stream.listen((event) {
    print('Listener 1 received: $event');
  });

  // Listener 2
  stream.listen((event) {
    print('Listener 2 received: $event');
  });

  // Listener 3
  stream.listen((event) {
    print('Listener 3 received: $event');
  });

  // Add events to the broadcast stream.
  controller.add('User logged in');
  controller.add('Profile updated');
  controller.add('User logged out');

  // Close the controller after adding events.
  controller.close();
}

// EXPECTED OUTPUT:
//
// Listener 1 received: User logged in
// Listener 2 received: User logged in
// Listener 3 received: User logged in
// Listener 1 received: Profile updated
// Listener 2 received: Profile updated
// Listener 3 received: Profile updated
// Listener 1 received: User logged out
// Listener 2 received: User logged out
// Listener 3 received: User logged out
