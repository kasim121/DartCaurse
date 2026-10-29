
// ============================================================
// FILE: missing_number.dart
// PROBLEM: Missing Number
// PLATFORM: LeetCode
// PROBLEM NUMBER: 268
// TOPIC: Array, Math, Bit Manipulation
// DIFFICULTY: Easy
// ============================================================

// PROBLEM STATEMENT:
//
// Given an array nums containing n distinct numbers in the
// range [0, n], return the only number in the range that
// is missing from the array.
//
// INPUT:
// nums = [3, 0, 1]
//
// OUTPUT:
// 2
//
// EXPLANATION:
//
// The numbers should be: [0, 1, 2, 3]
// The given numbers are: [3, 0, 1]
// The missing number is 2.
//
// ============================================================
// APPROACH 1: BRUTE FORCE
// TIME COMPLEXITY: O(n²) in the worst case
// SPACE COMPLEXITY: O(1)
// ============================================================

int missingNumberBruteForce(List<int> nums) {
  for (int i = 0; i <= nums.length; i++) {
    if (!nums.contains(i)) {
      return i;
    }
  }

  return -1;
}

// ============================================================
// APPROACH 2: MATH FORMULA
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
// ============================================================
//
// Formula:
//
// Expected Sum = n * (n + 1) ~/ 2
//
// Missing Number = Expected Sum - Actual Sum
//
// ~/ performs integer division in Dart.

int missingNumberMath(List<int> nums) {
  int n = nums.length;
  int expectedSum = n * (n + 1) ~/ 2;
  int actualSum = nums.fold(0, (sum, number) => sum + number);

  return expectedSum - actualSum;
}

// ============================================================
// APPROACH 3: HASHSET
// TIME COMPLEXITY: O(n) on average
// SPACE COMPLEXITY: O(n)
// ============================================================

int missingNumberSet(List<int> nums) {
  Set<int> numbers = nums.toSet();

  for (int i = 0; i <= nums.length; i++) {
    if (!numbers.contains(i)) {
      return i;
    }
  }

  return -1;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  // Example 1
  List<int> nums1 = [3, 0, 1];

  print('Input: $nums1');
  print('Output: ${missingNumberMath(nums1)}');
  // Output: 2

  // Example 2
  List<int> nums2 = [0, 1];

  print('\nInput: $nums2');
  print('Output: ${missingNumberMath(nums2)}');
  // Output: 2

  // Example 3
  List<int> nums3 = [9, 6, 4, 2, 3, 5, 7, 0, 1];

  print('\nInput: $nums3');
  print('Output: ${missingNumberMath(nums3)}');
  // Output: 8

  // Compare all three approaches.
  print('\nBrute Force: ${missingNumberBruteForce(nums1)}');
  print('Math: ${missingNumberMath(nums1)}');
  print('Set: ${missingNumberSet(nums1)}');
}

// ============================================================
// EXPECTED OUTPUT:
//
// Input: [3, 0, 1]
// Output: 2
//
// Input: [0, 1]
// Output: 2
//
// Input: [9, 6, 4, 2, 3, 5, 7, 0, 1]
// Output: 8
//
// Brute Force: 2
// Math: 2
// Set: 2
//
// ============================================================
// INTERVIEW NOTES
// ============================================================
//
// 1. Brute force checks every possible number.
// 2. Math uses the expected sum minus the actual sum.
// 3. Set provides efficient membership checks.
// 4. The math approach is efficient in both time and space.
//
// RECOMMENDATION:
//
// Prefer the math approach when solving this problem.
// Be aware that integer overflow can matter in languages
// with fixed-width integer types and very large inputs.
// ============================================================
