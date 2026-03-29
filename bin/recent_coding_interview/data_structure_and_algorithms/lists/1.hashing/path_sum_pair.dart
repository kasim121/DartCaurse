// File: pair_sum_interview.dart

// PATTERN:
// 1. Brute Force (Nested Loop)
// 2. Hashing (Set / Complement) ⭐
// 3. Two Pointer (if sorted) ⭐

// PROBLEM:
// Given an array and a target,
// return true if any two numbers sum to target.
//
// Example:
// [2,7,11,15], target = 9 → true
// [3,5,1,9], target = 10 → false

void main() {
  List<int> nums1 = [2, 7, 11, 15];
  List<int> nums2 = [3, 5, 1, 9];

  print("Brute Force: ${pairSumBruteForce(nums1, 9)}");
  print("Hashing:     ${pairSumHashing(nums1, 9)}");
  print("Two Pointer: ${pairSumTwoPointer(nums1, 9)}");

  print("Brute Force: ${pairSumBruteForce(nums2, 10)}");
  print("Hashing:     ${pairSumHashing(nums2, 10)}");
  print("Two Pointer: ${pairSumTwoPointer(nums2, 10)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to find if any two numbers sum to target."

// 2️⃣ Brute Force:
// "Check all pairs → O(n²)"

// 3️⃣ Better:
// "Use Set to store seen values → O(n) time"

// 4️⃣ Optimal ⭐:
// "Use Hashing (complement technique)"

// 5️⃣ Alternative:
// "If array is sorted, we can use two pointer"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Nested Loop
// Time: O(n²)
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
// 2️⃣ HASHING ⭐ (MAIN SOLUTION)
// Pattern: Hashing / Complement
// Time: O(n), Space: O(n)
// ============================================================

bool pairSumHashing(List<int> nums, int target) {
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


// ============================================================
// 3️⃣ TWO POINTER ⭐ (ONLY IF SORTED)
// Pattern: Two Pointer
// Time: O(n), Space: O(1)
// ============================================================

bool pairSumTwoPointer(List<int> nums, int target) {
  // Step 1: sort copy (do not modify original)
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