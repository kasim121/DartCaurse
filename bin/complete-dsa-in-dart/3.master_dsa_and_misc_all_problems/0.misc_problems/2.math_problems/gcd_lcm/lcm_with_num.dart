void main() {
  int a = 12;
  int b = 18;

  print("Brute LCM: ${lcmBrute(a, b)}");
  print("Optimized LCM: ${lcmOptimized(a, b)}");
}

// ================= BRUTE FORCE =================
int lcmBrute(int a, int b) {
  int maxVal = a > b ? a : b;

  while (true) {
    if (maxVal % a == 0 && maxVal % b == 0) {
      return maxVal;
    }
    maxVal++;
  }
}

// ================= OPTIMIZED =================
int lcmOptimized(int a, int b) {
  return (a * b) ~/ gcd(a, b);
}

// GCD helper (Euclid)
int gcd(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}
/*
Brute LCM: 36
Optimized LCM: 36

Exited.
*/