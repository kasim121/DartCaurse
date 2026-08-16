// ===============================================================
// 🔹 DSA TIME COMPLEXITY — BASIC
// File: 1.basic/3.dsa_time_complexity.dart
// ===============================================================
// File: time_complexity_with_proof.dart

// ================= QUICK CHEAT SHEET =================
/*
O(1)     → Constant → arr[0]
O(log n) → Binary Search / Halving
O(n)     → Single loop
O(n log n) → Sorting (Merge/Quick avg)
O(n²)    → Nested loops
O(2^n)   → Subsets / recursion
O(n!)    → Permutations

RULES:
1 loop → O(n)
nested loop → O(n²)
halving → O(log n)
sorting → O(n log n)
recursion branching → O(2^n / n!)
*/

// ================= CORE IDEA =================
// Time Complexity = Total number of operations as function of n

// ================= 1. O(1) =================
/*
PROOF:
T(n) = 5 → constant → O(1)
*/
int constantExample(List<int> arr) {
  return arr[0];
}

// ================= 2. O(n) =================
/*
PROOF:
T(n) = c*n → O(n)
*/
void singleLoop(int n) {
  for (int i = 0; i < n; i++) {}
}

// ================= 3. O(n²) =================
/*
PROOF:
T(n) = n*n → O(n²)
*/
void nestedLoop(int n) {
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < n; j++) {}
  }
}

// ================= 4. O(n + n) = O(n) =================
/*
PROOF:
T(n) = n + n = 2n → O(n)
*/
void separateLoops(int n) {
  for (int i = 0; i < n; i++) {}
  for (int j = 0; j < n; j++) {}
}

// ================= 5. O(log n) =================
/*
PROOF:
n / (2^k) = 1 → k = log n
*/
void halvingLoop(int n) {
  while (n > 1) {
    n = n ~/ 2;
  }
}

// ================= 6. O(n log n) =================
/*
PROOF:
log n levels × n work = n log n
*/
void mergeSortConcept() {}

// ================= 7. TWO POINTER → O(n) =================
/*
PROOF:
Each pointer moves at most n times
*/
bool twoPointer(List<int> arr) {
  int l = 0, r = arr.length - 1;

  while (l < r) {
    l++;
    r--;
  }

  return true;
}

// ================= 8. SLIDING WINDOW → O(n) =================
/*
PROOF:
Each element added + removed once → 2n → O(n)
*/
int slidingWindow(List<int> arr, int k) {
  int sum = 0;

  for (int i = 0; i < k; i++) {
    sum += arr[i];
  }

  for (int i = k; i < arr.length; i++) {
    sum += arr[i] - arr[i - k];
  }

  return sum;
}

// ================= 9. BINARY SEARCH → O(log n) =================
/*
PROOF:
T(n) = T(n/2) → log n
*/
int binarySearch(List<int> arr, int target) {
  int l = 0, r = arr.length - 1;

  while (l <= r) {
    int mid = (l + r) ~/ 2;

    if (arr[mid] == target) {
      return mid;
    } else if (arr[mid] < target) l = mid + 1;
    else r = mid - 1;
  }

  return -1;
}

// ================= 10. HASHING → O(1) =================
/*
PROOF:
Direct access → constant time
Worst → O(n)
*/
bool hashExample(List<int> arr, int target) {
  Set<int> set = {};

  for (int num in arr) {
    if (set.contains(target - num)) return true;
    set.add(num);
  }

  return false;
}

// ================= 11. RECURSION =================

// Factorial → O(n)
/*
PROOF:
T(n) = T(n-1) → n calls
*/
int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

// Fibonacci (bad) → O(2^n)
/*
PROOF:
Each call splits → 2^n nodes
*/
int fibBad(int n) {
  if (n <= 1) return n;
  return fibBad(n - 1) + fibBad(n - 2);
}

// Fibonacci optimized → O(n)
/*
PROOF:
Loop runs n times
*/
int fibGood(int n) {
  if (n <= 1) return n;

  int a = 0, b = 1;

  for (int i = 2; i <= n; i++) {
    int c = a + b;
    a = b;
    b = c;
  }

  return b;
}

// ================= 12. SUBSETS → O(2^n) =================
/*
Each element → include/exclude → 2^n
*/

// ================= 13. PERMUTATIONS → O(n!) =================
/*
n × (n-1) × ... = n!
*/

// ================= 14. SPACE COMPLEXITY =================
/*
O(1) → variables
O(n) → array / recursion stack
*/

// ================= 15. INTERVIEW SHORTCUT =================
/*
Say this:

- One loop → O(n)
- Nested loop → O(n²)
- Halving → O(log n)
- Sorting → O(n log n)
- Recursion branching → O(2^n / n!)
*/

// ================= MAIN =================
void main() {
  singleLoop(5);
  nestedLoop(5);
  halvingLoop(16);

  print(binarySearch([1,2,3,4,5], 3)); // 2
  print(hashExample([2,7,11,15], 9));  // true
  print(factorial(5));                 // 120
  print(fibGood(6));                   // 8
}