// ============================================================
// PROBLEM: CONTAINS DUPLICATE
// Platform: LeetCode
// Problem Number: 217
// Difficulty: Easy
// Topics: Array, Hash Set
// ============================================================
//
// 1. PROBLEM STATEMENT
// Given an integer array nums, return true if any element appears
// at least twice. Return false if every element is distinct.
//
// 2. EXAMPLES
// Example 1:
// Input:  [1, 2, 3, 1]
// Output: true
// Explanation: The number 1 appears twice.
//
// Example 2:
// Input:  [1, 2, 3, 4]
// Output: false
// Explanation: Every element is unique.
//
// Example 3:
// Input:  [1, 1, 1, 3, 3, 4, 3, 2, 4, 2]
// Output: true
// Explanation: Some elements appear more than once.
//
// ============================================================
// 3. APPROACH: HASH SET
// ============================================================
//
// 1. Create an empty Set.
// 2. Loop through each number in the array.
// 3. If the Set already contains the number, return true.
// 4. Otherwise, add the number to the Set.
// 5. If the loop finishes, return false.
//
// WHY USE A SET?
// A Set stores unique values and provides efficient average-case
// membership checks.
//
// seen.contains(num) -> checks whether the number exists.
// seen.add(num)      -> adds the number to the Set.
//
// ============================================================

bool containsDuplicate(List<int> nums) {
  final Set<int> seen = {};

  for (final int num in nums) {
    // A number already in the Set means a duplicate was found.
    if (seen.contains(num)) {
      return true;
    }

    // Store the number so we can detect it if it appears again.
    seen.add(num);
  }

  // No duplicate was found.
  return false;
}

void main() {
  print(containsDuplicate([1, 2, 3, 1])); // true
  print(containsDuplicate([1, 2, 3, 4])); // false
  print(containsDuplicate([1, 1, 1, 3, 3, 4, 3, 2, 4, 2])); // true
  print(containsDuplicate([])); // false
}

// ============================================================
// 4. DRY RUN
// Input: [1, 2, 3, 1]
//
// Step 1:
//   Current number = 1
//   Set before checking = {}
//   1 is not present, so add it.
//   Set = {1}
//
// Step 2:
//   Current number = 2
//   Set before checking = {1}
//   2 is not present, so add it.
//   Set = {1, 2}
//
// Step 3:
//   Current number = 3
//   Set before checking = {1, 2}
//   3 is not present, so add it.
//   Set = {1, 2, 3}
//
// Step 4:
//   Current number = 1
//   Set before checking = {1, 2, 3}
//   1 is already present, so return true.
//
// Output: true
//
// ============================================================
// 5. TIME AND SPACE COMPLEXITY
// ============================================================
//
// Time: O(n) average - each element is checked at most once.
// Space: O(n) worst case - the Set may store every element.
//
// n = number of elements in the array.
//
// ============================================================
// 6. IMPORTANT INTERVIEW NOTES
// ============================================================
//
// Q: Why use a Set instead of a List?
// A: Set membership checks are efficient on average.
//
// Q: Why return true immediately?
// A: Once a duplicate is found, checking further is unnecessary.
//
// Q: What happens with an empty array?
// A: Returns false because no duplicate exists.
//
// Q: Can a Map solve this problem?
// A: Yes, but a Set is simpler because frequencies are not needed.
//
// Q: What is the optimal approach?
// A: Hash Set - O(n) average time and O(n) extra space.
// ============================================================
