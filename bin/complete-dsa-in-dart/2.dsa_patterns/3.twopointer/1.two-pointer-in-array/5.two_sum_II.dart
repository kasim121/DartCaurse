// ===========================================================
// 🔹 LeetCode 167: Two Sum II - Input Array Is Sorted
// ===========================================================
//
// 🧠 Problem:
// Given a 1-indexed array of integers `numbers` sorted in
// non-decreasing order, find two numbers such that they add
// up to a specific target number.
//
// Let these numbers be:
// numbers[index1] + numbers[index2] == target
//
// Conditions:
// - 1 <= index1 < index2 <= numbers.length
// - Return [index1, index2]
// - You may not use the same element twice
// - Exactly ONE solution exists
// - Must use constant extra space
//
// ===========================================================
//
// 🧪 Examples:
// -----------------------------------------------------------
// Input:  numbers = [2,7,11,15], target = 9
// Output: [1,2]
//
// Input:  numbers = [2,3,4], target = 6
// Output: [1,3]
//
// Input:  numbers = [-1,0], target = -1
// Output: [1,2]
//
// ===========================================================
//
// 📏 Constraints:
// -----------------------------------------------------------
// 2 <= numbers.length <= 3 * 10^4
// -1000 <= numbers[i] <= 1000
// numbers is sorted
// -1000 <= target <= 1000
//
// ===========================================================

class Solution {

  // =========================================================
  // 🟥 1. BRUTE FORCE
  // ---------------------------------------------------------
  // Time  : O(n²)
  // Space : O(1)
  // Check all pairs
  // =========================================================
  List<int> twoSumBruteForce(List<int> numbers, int target) {
    for (int i = 0; i < numbers.length; i++) {
      for (int j = i + 1; j < numbers.length; j++) {
        if (numbers[i] + numbers[j] == target) {
          return [i + 1, j + 1]; // convert to 1-based
        }
      }
    }
    return [];
  }

  // =========================================================
  // 🟨 2. HASHMAP (BETTER but NOT allowed here)
  // ---------------------------------------------------------
  // Time  : O(n)
  // Space : O(n) ❌ violates constraint
  // Works for unsorted arrays
  // =========================================================
  List<int> twoSumHashMap(List<int> numbers, int target) {
    Map<int, int> map = {}; // value → index

    for (int i = 0; i < numbers.length; i++) {
      int complement = target - numbers[i];

      if (map.containsKey(complement)) {
        return [map[complement]! + 1, i + 1];
      }

      map[numbers[i]] = i;
    }
    return [];
  }

  // =========================================================
  // 🟩 3. TWO POINTER (OPTIMAL)
  // ---------------------------------------------------------
  // Time  : O(n)
  // Space : O(1) ✅
  // Uses sorted property
  // =========================================================
  List<int> twoSumTwoPointer(List<int> numbers, int target) {
    int left = 0;
    int right = numbers.length - 1;

    while (left < right) {
      int sum = numbers[left] + numbers[right];

      if (sum == target) {
        return [left + 1, right + 1]; // 1-based index
      } 
      else if (sum < target) {
        left++; // need bigger sum
      } 
      else {
        right--; // need smaller sum
      }
    }
    return [];
  }
}

// ===========================================================
// 🧪 TESTING (Matches LeetCode Examples)
// ===========================================================

void main() {
  Solution sol = Solution();

  // Example 1
  print(sol.twoSumTwoPointer([2,7,11,15], 9));  // [1,2]

  // Example 2
  print(sol.twoSumTwoPointer([2,3,4], 6));      // [1,3]

  // Example 3
  print(sol.twoSumTwoPointer([-1,0], -1));      // [1,2]

  // Compare all approaches
  print("\n--- Comparison ---");
  List<int> nums = [2,7,11,15];
  int target = 9;

  print("Brute Force  : ${sol.twoSumBruteForce(nums, target)}");
  print("HashMap      : ${sol.twoSumHashMap(nums, target)}");
  print("Two Pointer  : ${sol.twoSumTwoPointer(nums, target)}");
}
