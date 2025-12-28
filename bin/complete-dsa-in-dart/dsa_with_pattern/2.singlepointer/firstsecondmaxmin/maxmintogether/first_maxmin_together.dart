// ===============================================================
// 🔹 Problem: Find the Maximum and Minimum Elements in a List
// ===============================================================
//
// 🎯 Objective:
//   Find both the largest and smallest elements in a list of integers.
//
// 🧩 DSA Pattern Used:
//   🟩 **Single Pointer / Linear Traversal Pattern**
//
// 🧠 Interview Aspects to Cover:
//   1️⃣ Brute Force & Optimized Approach
//   2️⃣ Time & Space Complexity
//   3️⃣ Edge Cases
//   4️⃣ Step-by-step Dry Run
//   5️⃣ Clear Code Explanation
//   6️⃣ Follow-up Questions
//
// Example:
//   Input  → [2, 7, 1, 5, 9, 3]
//   Output → {max: 9, min: 1}
// ===============================================================

/// 🟥 Brute Force Approach — (Sorting Based)
/// ---------------------------------------------------------------
/// Logic:
///   - Sort the list in ascending order.
///   - The first element → minimum, last element → maximum.
///
/// ✅ Simple but slower due to sorting.
/// 🕒 Time Complexity: O(n log n)
/// 💾 Space Complexity: O(1)
Map<String, int>? findMaxMinBruteForce(List<int> nums) {
  if (nums.isEmpty) return null;
  nums.sort(); // Sort ascending (O(n log n))
  return {"max": nums.last, "min": nums.first};
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Step 1 → Sort ascending → [1, 2, 3, 5, 7, 9]
/// Step 2 → min = 1, max = 9
/// ✅ Output: {max: 9, min: 1}
///
/// Input: [-5, -2, -10]
/// Step 1 → Sort ascending → [-10, -5, -2]
/// Step 2 → min = -10, max = -2
/// ✅ Output: {max: -2, min: -10}

//----------------------------------------------------------------

/// 🟩 Optimized Approach — **Single Pointer Pattern**
/// ---------------------------------------------------------------
/// Logic:
///   - Traverse the list once.
///   - Maintain two variables: `maxVal` and `minVal`.
///   - Update both values in the same pass.
/// ✅ Most efficient (no sorting, only one traversal).
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
Map<String, int>? findMaxMinOptimized(List<int> nums) {
  if (nums.isEmpty) return null;

  int maxVal = nums[0];
  int minVal = nums[0];

  for (int num in nums) {
    if (num > maxVal) maxVal = num;
    if (num < minVal) minVal = num;
  }

  return {"max": maxVal, "min": minVal};
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Step-by-step comparison:
///   Start: max = 2, min = 2
///   num = 7 → max = 7
///   num = 1 → min = 1
///   num = 5 → no change
///   num = 9 → max = 9
///   num = 3 → no change
/// ✅ Output: {max: 9, min: 1}
///
/// Input: [-5, -2, -10]
///   Start: max = -5, min = -5
///   num = -2 → max = -2
///   num = -10 → min = -10
/// ✅ Output: {max: -2, min: -10}

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [2, 7, 1, 5, 9, 3], // Normal case
    [9, 9, 9], // All same
    [-5, -2, -10], // Negatives
    [5], // Single element
    [], // Empty
    [100, 20, 50, 90], // Random numbers
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${findMaxMinBruteForce([...nums])}');
    print('🟩 Optimized   → ${findMaxMinOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Sorting Based
---------------------------------------
✔ Logic:
   - Sort the list → first = min, last = max.
✔ Example:
   [2,7,1,5,9,3] → [1,2,3,5,7,9] → min=1, max=9
✔ Time Complexity: O(n log n)
✔ Space Complexity: O(1)
✔ Pattern: None (uses sorting)
✔ Cons: Slower, modifies the original list.

🔹 Optimized Approach — ✅ Single Pointer / Linear Traversal Pattern
--------------------------------------------------------------------
✔ Logic:
   - Traverse the list once.
   - Track both min and max simultaneously.
✔ Example:
   [2,7,1,5,9,3] → min=1, max=9
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pattern: Single Pointer / Linear Scan
✔ Pros: Fastest, clean, minimal space.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                  | Input             | Output             |
|------------------------|------------------|--------------------|
| Empty List            | []               | null               |
| Single Element        | [5]              | {max: 5, min: 5}   |
| All Same Elements     | [9, 9, 9]        | {max: 9, min: 9}   |
| All Negative Numbers  | [-5, -2, -10]    | {max: -2, min: -10}|
| Random Numbers        | [100, 20, 50, 90]| {max: 100, min: 20}|

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force approach, I sort the list and pick the first 
and last elements — O(n log n) time.

In the optimized version, I use a **Single Pointer / Linear Traversal Pattern**, 
looping once to find both min and max simultaneously in O(n) time and O(1) space.
This is the most efficient solution for such problems.”
=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used |
|---------------|----------------|--------|-------------|---------------|
| Brute Force   | O(n log n)     | O(1)  | ❌ Slow     | Sorting Based |
| Optimized     | ✅ O(n)        | O(1)  | ✅ Best     | Single Pointer Pattern |
=================================================================
*/
