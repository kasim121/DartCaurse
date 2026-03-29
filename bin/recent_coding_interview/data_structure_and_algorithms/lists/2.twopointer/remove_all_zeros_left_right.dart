// File: move_zeros_interview.dart

// PATTERN:
// 1. Brute Force (Extra Space)
// 2. Two Pointer ⭐ (Optimal In-place)

// PROBLEM:
// Move all zeros to LEFT or RIGHT of the list.
//
// Example:
// Input:  [0,1,0,3,12]
// Output LEFT:  [0,0,1,3,12]
// Output RIGHT: [1,3,12,0,0]

void main() {
  List<int> nums = [0, 1, 0, 3, 12];

  print("Brute Right : ${moveZerosRightBrute(nums)}");
  print("TwoPtr Right: ${moveZerosRightOptimal(nums)}");

  print("Brute Left  : ${moveZerosLeftBrute(nums)}");
  print("TwoPtr Left : ${moveZerosLeftOptimal(nums)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to move all zeros either to left or right while maintaining order."

// 2️⃣ Brute Force:
// "Separate non-zero elements and count zeros → O(n) time, O(n) space"

// 3️⃣ Optimal ⭐:
// "Use Two Pointer to do it in-place → O(n) time, O(1) space"


// ============================================================
// 1️⃣ BRUTE FORCE (RIGHT)
// Pattern: Extra Space / Filtering
// Time: O(n), Space: O(n)
// ============================================================

List<int> moveZerosRightBrute(List<int> nums) {
  List<int> nonZero = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      nonZero.add(n);
    }
  }

  // add zeros at end
  for (int i = 0; i < zeroCount; i++) {
    nonZero.add(0);
  }

  return nonZero;
}


// ============================================================
// 2️⃣ OPTIMAL (RIGHT) ⭐
// Pattern: Two Pointer (In-place)
// Time: O(n), Space: O(1)
// ============================================================

List<int> moveZerosRightOptimal(List<int> nums) {
  List<int> arr = List.from(nums); // avoid modifying original

  int insertPos = 0;

  // Step 1: move all non-zero forward
  for (int i = 0; i < arr.length; i++) {
    if (arr[i] != 0) {
      arr[insertPos] = arr[i];
      insertPos++;
    }
  }

  // Step 2: fill remaining with zeros
  for (int i = insertPos; i < arr.length; i++) {
    arr[i] = 0;
  }

  return arr;
}


// ============================================================
// 3️⃣ BRUTE FORCE (LEFT)
// Pattern: Extra Space
// ============================================================

List<int> moveZerosLeftBrute(List<int> nums) {
  List<int> nonZero = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      nonZero.add(n);
    }
  }

  List<int> result = [];

  // zeros first
  for (int i = 0; i < zeroCount; i++) {
    result.add(0);
  }

  result.addAll(nonZero);

  return result;
}


// ============================================================
// 4️⃣ OPTIMAL (LEFT) ⭐
// Pattern: Two Pointer (reverse logic)
// ============================================================

List<int> moveZerosLeftOptimal(List<int> nums) {
  List<int> arr = List.from(nums);

  int insertPos = arr.length - 1;

  // move non-zero to end (reverse)
  for (int i = arr.length - 1; i >= 0; i--) {
    if (arr[i] != 0) {
      arr[insertPos] = arr[i];
      insertPos--;
    }
  }

  // fill remaining with zeros
  for (int i = insertPos; i >= 0; i--) {
    arr[i] = 0;
  }

  return arr;
}