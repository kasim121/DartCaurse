// File: missing_number.dart
//
// PROBLEM:
// Find the missing number in an array from 1 to N.
//
// Example:
// Input:  [1, 2, 4, 5]  (N=5)
// Output: 3

void main() {
  List<int> nums = [1, 2, 4, 5];

  int n = 5; // total numbers expected (1 to n)

  print("Brute Force Missing: ${missingBruteForce(nums, n)}");
  print("Optimized Missing:  ${missingOptimized(nums, n)}");
}

// --------------------------------------------------------------
// BRUTE FORCE
// Check each number from 1..N if missing
// Time Complexity: O(n²)
// --------------------------------------------------------------
int? missingBruteForce(List<int> nums, int n) {
  // Outer loop starts: i will go from 1 to 5
  for (int i = 1; i <= n; i++) {
    bool found = false;

    for (int j = 0; j < nums.length; j++) {
      if (nums[j] == i) {
        found = true;

        break;
      }
    }

    if (found == false) {
      return i;
    }
  }

  return null;
}

// --------------------------------------------------------------
// OPTIMIZED
// Use formula sum(1..N) - sum(array)
// Time Complexity: O(n)
// --------------------------------------------------------------
int missingOptimized(List<int> nums, int n) {
  int totalSum = n * (n + 1) ~/ 2;

  int arrSum = 0;
  for (int num in nums) {
    arrSum += num;
  }

  return totalSum - arrSum;
}
