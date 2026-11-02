
// ============================================================
// FILE: missing_number.dart
// PROBLEM: Missing Number
// LEETCODE: 268
// TOPIC: Array, Math, Set
// DIFFICULTY: Easy
//
// PROBLEM STATEMENT:
// Given an array nums containing n distinct numbers in the
// range [0, n], return the only number missing from the array.
//
// INPUT:  nums = [3, 0, 1]
// OUTPUT: 2
//
// EXPECTED NUMBERS: [0, 1, 2, 3]
// GIVEN NUMBERS:    [3, 0, 1]
// MISSING NUMBER:   2
// ============================================================

void main() {
  List<int> nums = [3, 0, 1];

  print('Input: $nums');

  print('Brute Force: ${missingNumberBruteForce(nums)}');
  print('Set: ${missingNumberSet(nums)}');
  print('Math Formula: ${missingNumberMath(nums)}');
}

// ============================================================
// APPROACH 1: BRUTE FORCE — LIST CONTAINS
// TIME: O(n²) | SPACE: O(1)
// ============================================================

int missingNumberBruteForce(List<int> nums) {
  for (int i = 0; i <= nums.length; i++) {
    // TRACE:
    // i = 0: nums.contains(0) = true  -> Continue
    // i = 1: nums.contains(1) = true  -> Continue
    // i = 2: nums.contains(2) = false -> Return 2
    //
    // The function returns immediately when it finds 2.

    if (!nums.contains(i)) {
      return i;
    }
  }

  return -1;
}

// ============================================================
// APPROACH 2: SET LOOKUP
// TIME: O(n) AVERAGE | SPACE: O(n)
// ============================================================

int missingNumberSet(List<int> nums) {
  // Convert the list into a Set.
  Set<int> numbers = nums.toSet();

  // numbers = {3, 0, 1}

  for (int i = 0; i <= nums.length; i++) {
    // TRACE:
    // i = 0: numbers.contains(0) = true  -> Continue
    // i = 1: numbers.contains(1) = true  -> Continue
    // i = 2: numbers.contains(2) = false -> Return 2

    if (!numbers.contains(i)) {
      return i;
    }
  }

  return -1;
}

// ============================================================
// APPROACH 3: MATH FORMULA
// TIME: O(n) | SPACE: O(1)
// ============================================================

int missingNumberMath(List<int> nums) {
  // STEP 1: Find the array length.
  int n = nums.length;

  // n = 3

  // STEP 2: Calculate the expected sum.
  int expectedSum = n * (n + 1) ~/ 2;

  // expectedSum = 3 * (3 + 1) ~/ 2
  //             = 3 * 4 ~/ 2
  //             = 6

  // Expected numbers: [0, 1, 2, 3]
  // Expected sum: 0 + 1 + 2 + 3 = 6

  // STEP 3: Calculate the actual sum using a regular loop.
  int actualSum = 0;

  for (int i = 0; i < nums.length; i++) {
    actualSum = actualSum + nums[i];

    // TRACE:
    // i = 0: actualSum = 0 + 3 = 3
    // i = 1: actualSum = 3 + 0 = 3
    // i = 2: actualSum = 3 + 1 = 4
  }

  // actualSum = 4

  // STEP 4: Calculate the missing number.
  // Missing Number = expectedSum - actualSum
  //                = 6 - 4
  //                = 2

  return expectedSum - actualSum;
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: [3, 0, 1]
// Brute Force: 2
// Set: 2
// Math Formula: 2
// ============================================================
