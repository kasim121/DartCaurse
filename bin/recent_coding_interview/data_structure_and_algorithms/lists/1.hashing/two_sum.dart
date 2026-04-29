// ============================================================
// File: pair_sum_patterns.dart
// ============================================================

// PROBLEM:
// Given an array and a target,
// return true if any two numbers sum to target.
//
// Example:
// [2,7,11,15], target = 9 → true
// [3,5,1,9], target = 10 → false


// ============================================================
// 🎯 CORE IDEA:
// Instead of checking all pairs,
// store seen elements and check:
// if (target - current) exists
// ============================================================


// ============================================================
// 🚀 BEST APPROACH FOR THIS PROBLEM
// ============================================================
// Since:
// ❌ Array is NOT guaranteed sorted
// ❌ Only existence (true/false) is required
//
// 👉 BEST = Hashing using Set
// Time: O(n), Space: O(n)
// ============================================================


// ============================================================
// 🔴 EDGE CASES
// ============================================================
// 1. Empty array → false
// 2. Single element → false
// 3. Duplicates → [3,3], target=6 → true
// 4. Negative numbers → works fine


// ============================================================
// 📊 COMPLEXITY
// ============================================================
// Brute Force → O(n²)
// Hashing (Set) → O(n) ⭐ BEST
// Two Pointer → O(n log n) (due to sorting)


// ============================================================
// 🧪 MAIN FUNCTION
// ============================================================

void main() {
  List<int> nums1 = [2, 7, 11, 15];
  List<int> nums2 = [3, 5, 1, 9];

  print("=== BEST (Set) ===");
  print(pairSumBest(nums1, 9));   // true
  print(pairSumBest(nums2, 10));  // false

  print("\n=== Other Approaches ===");
  print("Brute: ${pairSumBruteForce(nums1, 9)}");
  print("Map:   ${pairSumUsingMap(nums1, 9)}");
  print("Two Pointer: ${pairSumTwoPointer(nums1, 9)}");
}


// ============================================================
// ⭐ BEST SOLUTION (SET)
// Pattern: Hashing / Complement
// ============================================================

bool pairSumBest(List<int> nums, int target) {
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
// 1️⃣ BRUTE FORCE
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
// 2️⃣ MAP APPROACH (NOT NEEDED HERE, BUT POSSIBLE)
// ============================================================

bool pairSumUsingMap(List<int> nums, int target) {
  Map<int, bool> map = {};

  for (int num in nums) {
    int needed = target - num;

    if (map.containsKey(needed)) {
      return true;
    }

    map[num] = true;
  }

  return false;
}


// ============================================================
// 3️⃣ TWO POINTER (ONLY IF SORTED)
// ============================================================

bool pairSumTwoPointer(List<int> nums, int target) {
  List<int> arr = List.from(nums);
  arr.sort(); // O(n log n)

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
