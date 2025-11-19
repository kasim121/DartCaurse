// File: path_sum_pair.dart
//
// PROBLEM:
// Given an array of numbers and a target sum,
// return true if any two numbers add up to that target.
// Otherwise return false.
//
// Example:
// nums = [2, 7, 11, 15], target = 9 → true
// nums = [3, 5, 1, 9], target = 10 → false

void main() {
  List<int> nums1 = [2, 7, 11, 15];
  List<int> nums2 = [3, 5, 1, 9];

  print(pairSumBruteForce(nums1, 9));  // true
  print(pairSumBruteForce(nums2, 10)); // false

  print(pairSumOptimized(nums1, 9));   // true
  print(pairSumOptimized(nums2, 10));  // false
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH
// Compare every pair using nested loops.
// Time Complexity:  O(n²)
// Space Complexity: O(1)
// ----------------------------------------------------------------------
bool pairSumBruteForce(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return true; // Pair found
      }
    }
  }
  return false; // No pairs found
}

// ----------------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (Using Set)
// Check if (target - current value) has already appeared.
// Time Complexity:  O(n)
// Space Complexity: O(n)
// ----------------------------------------------------------------------
bool pairSumOptimized(List<int> nums, int target) {
  Set<int> seen = {};

  for (int num in nums) {
    int needed = target - num;

    if (seen.contains(needed)) {
      return true; // Found pair
    }

    seen.add(num);
  }

  return false; // No pair adds up to target
}
