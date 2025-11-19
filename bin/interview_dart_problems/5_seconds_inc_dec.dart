// File: print_5_seconds_inc_dec.dart
//
// PROBLEM:
// Print numbers for 5 seconds in:
// 1) Increasing order
// 2) Decreasing order
//
// NOTE: Timer used for demonstration.

import 'dart:async';

void main() async {
  print("Increasing Order for 5 seconds:");
  await printIncreasing();

  print("\nDecreasing Order for 5 seconds:");
  await printDecreasing();
}

// --------------------------------------------------------------
// Increasing order (0 → n)
// --------------------------------------------------------------
Future<void> printIncreasing() async {
  int count = 0;

  // Prints every 1 second for 5 seconds
  Timer.periodic(Duration(seconds: 1), (timer) {
    print(count);
    count++;

    if (count == 5) timer.cancel(); // stop after 5 prints
  });

  await Future.delayed(Duration(seconds: 6));
}

// --------------------------------------------------------------
// Decreasing order (starting from 5 → 1)
// --------------------------------------------------------------
Future<void> printDecreasing() async {
  int count = 5;

  Timer.periodic(Duration(seconds: 1), (timer) {
    print(count);
    count--;

    if (count == 0) timer.cancel();
  });

  await Future.delayed(Duration(seconds: 6));
}
