// File: check_duplicate.dart
//
// PROBLEM:
// Given a list, return false if any duplicate exists.
// Return true only if all items are unique.
//
// Example:
// Input:  [1, 2, 3, 4]  → true
// Input:  [1, 2, 3, 1]  → false

void main() {
  List<int> nums1 = [1, 2, 3, 4];
  List<int> nums2 = [1, 2, 3, 1];

  print(checkDuplicateBruteForce(nums1)); // true
  print(checkDuplicateBruteForce(nums2)); // false

  print(checkDuplicateOptimized(nums1));  // true
  print(checkDuplicateOptimized(nums2));  // false
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE APPROACH
// Compare every pair using nested loops.
// Time Complexity:  O(n²)
// Space Complexity: O(1)
// ----------------------------------------------------------------------
bool checkDuplicateBruteForce(List<int> nums) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] == nums[j]) {
        return false; // Duplicate found
      }
    }
  }
  return true; // No duplicates
}

// ----------------------------------------------------------------------
// 2️⃣ OPTIMIZED APPROACH (Using Set)
// If an item already exists in set → duplicate
// Time Complexity:  O(n)
// Space Complexity: O(n)
// ----------------------------------------------------------------------
bool checkDuplicateOptimized(List<int> nums) {
  Set<int> unique = {};

  for (int num in nums) {
    if (unique.contains(num)) {
      return false; // duplicate found
    }
    unique.add(num);
  }

  return true; // all items unique
}
