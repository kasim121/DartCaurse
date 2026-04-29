// ============================================================
// File: pair_sum_patterns.dart
// ============================================================

// PROBLEM:
// Given an array and a target,
// return true if any two numbers sum to target.

// ============================================================
// 🎯 CORE IDEA:
// Check pairs → optimize using hashing or sorting
// ============================================================


// ============================================================
// 🧪 MAIN FUNCTION
// ============================================================

void main() {
  List<int> nums1 = [2, 7, 11, 15];
  List<int> nums2 = [3, 5, 1, 9];

  print("=== Brute ===");
  print(pairSumBruteForce(nums1, 9));   // true

  print("\n=== Better (Two Pointer after sorting) ===");
  print(pairSumTwoPointer(nums1, 9));   // true

  print("\n=== Optimal (Hashing) ===");
  print(pairSumOptimal(nums1, 9));      // true
}


// ============================================================
// 🔴 1. BRUTE FORCE
// Time: O(n²), Space: O(1)
// ============================================================

bool pairSumBruteForce(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return true;
      }
    }
  }
  return false;
}


// ============================================================
// 🟡 2. BETTER (Two Pointer after sorting)
// Time: O(n log n), Space: O(n)
// ============================================================

bool pairSumTwoPointer(List<int> nums, int target) {
  List<int> arr = List.from(nums);
  arr.sort();

  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int sum = arr[left] + arr[right];

    if (sum == target) {
      return true;
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return false;
}


// ============================================================
// 🟢 3. OPTIMAL (Hashing / Set)
// Time: O(n), Space: O(n)
// ============================================================

bool pairSumOptimal(List<int> nums, int target) {
  Set<int> seen = {};

  for (int num in nums) {
    int needed = target - num;

    if (seen.contains(needed)) {
      return true;
    }

    seen.add(num);
  }

  return false;
}
