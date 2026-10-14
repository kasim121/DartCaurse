
void main() {
  int n = 7;

  // 1. Brute-force approach
  print("Brute Force: ${isPrimeBruteForce(n)}");

  // 2. Optimized approach
  print("Optimized: ${isPrimeOptimized(n)}");
}

// Brute-force: O(n) time, O(1) space
bool isPrimeBruteForce(int n) {
  if (n < 2) return false;

  for (int i = 2; i < n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

// Optimized: O(sqrt(n)) time, O(1) space
bool isPrimeOptimized(int n) {
  if (n < 2) return false;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}
