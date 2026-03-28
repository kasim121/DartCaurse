// File: rotate_array_interview.dart

// PATTERN:
// 1. Brute Force (Simulation)
// 2. Two Pointer (Reverse Technique) ⭐

// PROBLEM:
// Rotate array by K steps (to the right)
//
// Example:
// [1,2,3,4,5], k=2 → [4,5,1,2,3]

void main() {
  List<int> nums = [1, 2, 3, 4, 5];

  print("Brute Force: ${rotateBruteForce(nums, 2)}");
  print("Optimized:   ${rotateOptimized(nums, 2)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to rotate the array to the right by k steps."

// 2️⃣ Brute Force:
// "Rotate one step at a time → O(n * k)"

// 3️⃣ Optimal ⭐:
// "Use reverse technique with two pointers → O(n) time, O(1) space"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Simulation
// Time: O(n * k)
// ============================================================

List<int> rotateBruteForce(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  for (int i = 0; i < k; i++) {
    int last = list.removeLast(); // take last
    list.insert(0, last);         // insert at front
  }

  return list;
}


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Two Pointer (Reverse Technique)
// Time: O(n), Space: O(1)
// ============================================================

List<int> rotateOptimized(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  // Step 1: Reverse whole array
  reverse(list, 0, n - 1);
  // [1,2,3,4,5] → [5,4,3,2,1]

  // Step 2: Reverse first k elements
  reverse(list, 0, k - 1);
  // [5,4] → [4,5]

  // Step 3: Reverse remaining
  reverse(list, k, n - 1);
  // [3,2,1] → [1,2,3]

  return list;
}


// ============================================================
// HELPER: REVERSE (Two Pointer)
// ============================================================

void reverse(List<int> list, int left, int right) {
  while (left < right) {
    int temp = list[left];
    list[left] = list[right];
    list[right] = temp;

    left++;
    right--;
  }
}