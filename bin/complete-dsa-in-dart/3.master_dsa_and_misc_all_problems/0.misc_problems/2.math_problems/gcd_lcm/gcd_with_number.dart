void main() {
  int a = 12;
  int b = 18;

  print("Brute GCD: ${gcdBrute(a, b)}");
  print("Optimized GCD: ${gcdOptimized(a, b)}");
}

// ================= BRUTE FORCE =================
int gcdBrute(int a, int b) {
  int minVal = a < b ? a : b;
  int gcd = 1;

  for (int i = 1; i <= minVal; i++) {
    if (a % i == 0 && b % i == 0) {
      gcd = i;
    }
  }

  return gcd;
}

// ================= OPTIMIZED (EUCLID) =================
int gcdOptimized(int a, int b) {
  while (b != 0) {
    int temp = b;
    b = a % b;
    a = temp;
  }
  return a;
}