// File: print_5_seconds_inc_dec.dart
//
// PROBLEM:
// Print numbers for 5 seconds in:
// 1) Increasing order
// 2) Decreasing order
//
// NOTE:
// - Timer used for demonstration
// - Two versions provided:
//   A) Simple (using Future.delayed) ❌ not ideal
//   B) Optimal (using Completer) ✅ recommended
//   C) Simple Future.delayed example (for understanding)

import 'dart:async';

void main() async {
  print("Future.delayed example:");
  await futureDelayedExample();

  print("\nIncreasing Order for 5 seconds (Simple):");
  await printIncreasing();

  print("\nDecreasing Order for 5 seconds (Simple):");
  await printDecreasing();

  print("\nIncreasing Order for 5 seconds (Optimal):");
  await printIncreasingOptimal();

  print("\nDecreasing Order for 5 seconds (Optimal):");
  await printDecreasingOptimal();
}

// =============================================================
// C) SIMPLE Future.delayed EXAMPLE (BASIC USAGE)
// =============================================================

Future<void> futureDelayedExample() async {
  print("Start");

  await Future.delayed(const Duration(seconds: 2));

  print("Printed after 2 seconds");

  await Future.delayed(const Duration(seconds: 1));

  print("Printed after 3 seconds total");
}

/*
Explanation:
- Future.delayed pauses execution for a fixed duration
- It does NOT depend on any condition
- Good for simple delays
- NOT suitable when exact completion timing matters
*/

// =============================================================
// A) SIMPLE VERSION (uses Future.delayed — NOT RECOMMENDED)
// =============================================================

// --------------------------------------------------------------
// Increasing order (1 → 5)
// --------------------------------------------------------------
Future<void> printIncreasing() async {
  int count = 1;

  Timer.periodic(const Duration(seconds: 1), (timer) {
    print(count);
    count++;

    if (count == 6) timer.cancel();
  });

  // Keeps function alive using fixed delay (magic number ❌)
  await Future.delayed(const Duration(seconds: 6));
}

// --------------------------------------------------------------
// Decreasing order (5 → 1)
// --------------------------------------------------------------
Future<void> printDecreasing() async {
  int count = 5;

  Timer.periodic(const Duration(seconds: 1), (timer) {
    print(count);
    count--;

    if (count == 0) timer.cancel();
  });

  // Keeps function alive using fixed delay (magic number ❌)
  await Future.delayed(const Duration(seconds: 6));
}

// =============================== ==============================
// B) OPTIMAL VERSION (uses Completer — RECOMMENDED)
// =============================================================

// --------------------------------------------------------------
// Increasing order (1 → 5)
// --------------------------------------------------------------
Future<void> printIncreasingOptimal() {
  final completer = Completer<void>();
  int count = 1;

  Timer.periodic(const Duration(seconds: 1), (timer) {
    print(count);
    count++;

    if (count == 6) {
      timer.cancel();
      completer.complete(); // ✅ exact completion point
    }
  });

  return completer.future;
}

// --------------------------------------------------------------
// Decreasing order (5 → 1)
// --------------------------------------------------------------
Future<void> printDecreasingOptimal() {
  final completer = Completer<void>();
  int count = 5;

  Timer.periodic(const Duration(seconds: 1), (timer) {
    print(count);
    count--;

    if (count == 0) {
      timer.cancel();
      completer.complete(); // ✅ exact completion point
    }
  });

  return completer.future;
}
