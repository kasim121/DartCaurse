// ===============================================================
// 🔹 DSA EDGE CASES — BASIC
// File: 1.basic/2.dsa_edge_cases.dart
// ===============================================================
// File: edge_cases_ultimate.dart

// ================= CORE RULE =================
// Handle edge cases at TOP before logic

void main() {
  print(listExample([1, 2, 3]));
  print(stringExample("abc"));
  print(numberExample(5));
  print(twoSum([2, 7], 9));
  print(binarySearch([1, 2, 3], 2));
  print(slidingWindow([1, 2, 3, 4], 2));

  // 🔥 NEW (Math)
  print(factorial(5));     // 120
  print(fibonacci(6));     // 8
  print(power(2, 3));     // 8
}

// ================= EXISTING CODE (UNCHANGED) =================
int listExample(List<int>? arr) {
  if (arr == null) return 0;
  if (arr.isEmpty) return 0;
  if (arr.length == 1) return arr[0];
  if (arr.length < 2) return 0;

  int sum = 0;
  for (int i = 0; i < arr.length; i++) {
    sum += arr[i];
  }
  return sum;
}

String stringExample(String? s) {
  if (s == null) return "";
  if (s.isEmpty) return "";
  if (s.length == 1) return s;
  return s.toUpperCase();
}

int numberExample(int? n) {
  if (n == null) return 0;
  if (n == 0) return 0;
  if (n < 0) return -1;
  return n * 2;
}

bool twoSum(List<int>? arr, int target) {
  if (arr == null || arr.length < 2) return false;

  Set<int> seen = {};
  for (int num in arr) {
    int need = target - num;
    if (seen.contains(need)) return true;
    seen.add(num);
  }
  return false;
}

int binarySearch(List<int>? arr, int target) {
  if (arr == null || arr.isEmpty) return -1;

  int left = 0, right = arr.length - 1;

  while (left <= right) {
    int mid = left + (right - left) ~/ 2;
    if (arr[mid] == target) {
      return mid;
    } else if (arr[mid] < target) left = mid + 1;
    else right = mid - 1;
  }
  return -1;
}

int slidingWindow(List<int>? arr, int k) {
  if (arr == null || arr.isEmpty) return 0;
  if (k <= 0 || k > arr.length) return 0;

  int sum = 0;
  for (int i = 0; i < k; i++) {
    sum += arr[i];
  }

  int maxSum = sum;

  for (int i = k; i < arr.length; i++) {
    sum += arr[i] - arr[i - k];
    if (sum > maxSum) maxSum = sum;
  }
  return maxSum;
}

// ================= NEW: FACTORIAL =================
// PROBLEM: n! = n * (n-1) * ...
// EDGE CASES:
// 1. n < 0 → invalid
// 2. n == 0 → return 1 (important)
// 3. large n → overflow risk

int factorial(int n) {
  if (n < 0) return -1;   // invalid
  if (n == 0 || n == 1) return 1;

  int result = 1;
  for (int i = 2; i <= n; i++) {
    result *= i;
  }
  return result;
}

// ================= NEW: FIBONACCI =================
// PROBLEM: f(n) = f(n-1) + f(n-2)
// EDGE CASES:
// 1. n < 0 → invalid
// 2. n == 0 → 0
// 3. n == 1 → 1

int fibonacci(int n) {
  if (n < 0) return -1;
  if (n == 0) return 0;
  if (n == 1) return 1;

  int a = 0, b = 1;

  for (int i = 2; i <= n; i++) {
    int c = a + b;
    a = b;
    b = c;
  }
  return b;
}

// ================= NEW: POWER =================
// PROBLEM: a^b
// EDGE CASES:
// 1. b == 0 → return 1
// 2. a == 0 → return 0
// 3. negative exponent → not handled here

int power(int a, int b) {
  if (b == 0) return 1;
  if (a == 0) return 0;

  int result = 1;
  for (int i = 0; i < b; i++) {
    result *= a;
  }
  return result;
}

// ================= FINAL MASTER EDGE LIST =================
/*
1. Null input
2. Empty input
3. Single element
4. Minimum size
5. Duplicates
6. All same values
7. Negative / zero
8. Index boundary
9. Invalid input (k <= 0, k > n)
10. Sorted vs unsorted
11. Mutation (sort)
12. No solution
13. Multiple solutions
14. Large input
15. Overflow

// NEW (Math)
16. Base case (n==0, n==1)
17. Invalid input (n<0)
18. Recursion stop condition
19. Large n → overflow/performance
20. Zero rules (0!, a^0)
*/ 