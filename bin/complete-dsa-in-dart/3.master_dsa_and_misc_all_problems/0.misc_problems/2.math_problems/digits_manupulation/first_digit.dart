import 'dart:math';

void main() {
  int n = 21313;

  print("First Digit (Loop): ${getFirstDigitLoop(n)}");
  print("First Digit (Log): ${getFirstDigitLog(n)}");
}

// ================= LOOP METHOD =================
int getFirstDigitLoop(int n) {
  n = n.abs(); // handle negative

  while (n >= 10) {
    n ~/= 10;
  }
  return n;
}

// ================= LOG METHOD =================
int getFirstDigitLog(int n) {
  n = n.abs();

  if (n == 0) return 0; // edge case

  int digits = (log(n) / log(10)).floor();

  return n ~/ pow(10, digits);
}