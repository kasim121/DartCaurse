// ============================================================
// FILE: increment_decrement_after_five_seconds_using_timer.dart
// TOPIC: Increment and Decrement Using Timer
// ============================================================

// DEFINITION:
//
// Timer is a Dart class from the dart:async library.
// It executes a callback after a specified duration.
//
// Duration(seconds: 5) means the callback executes after 5 seconds.
//
// Timer is commonly used for delayed actions, countdowns,
// scheduling tasks, and time-based operations.

// Import Timer.
import 'dart:async';

void main() {
  int count = 0;

  print('Initial count: $count');

  // ----------------------------------------------------------
  // INCREMENT AFTER 5 SECONDS
  // ----------------------------------------------------------

  Timer(Duration(seconds: 5), () {
    count++;

    print('After 5 seconds - Increment: $count');

    // --------------------------------------------------------
    // DECREMENT AFTER ANOTHER 5 SECONDS
    // --------------------------------------------------------

    Timer(Duration(seconds: 5), () {
      count--;

      print('After another 5 seconds - Decrement: $count');
    });
  });

  print('Timer started...');
}

// ============================================================
// EXPECTED OUTPUT:
//
// Initial count: 0
// Timer started...
// After 5 seconds - Increment: 1
// After another 5 seconds - Decrement: 0
// ============================================================

// IMPORTANT:
//
// 1. Timer executes its callback after the specified delay.
// 2. Timer does not block the execution of the remaining code.
// 3. The first increment happens after 5 seconds.
// 4. The decrement happens 5 seconds after the increment.
// 5. Total time until the decrement is approximately 10 seconds.
