// ===============================================================
// 🔹 Problem: Find the Minimum Element in a List
// ===============================================================
//
// 🎯 Objective:
//   Return the smallest number from a list of integers.
//
// 🧩 DSA Pattern Used:
//   🟩 **Single Pointer / Linear Traversal Pattern**
//
// 🧠 Interview Aspects to Cover:
//   1️⃣ Brute Force & Optimized Approach
//   2️⃣ Step-by-step Dry Run
//   3️⃣ Time & Space Complexity
//   4️⃣ Edge Cases
//   5️⃣ Clear Explanation
//
// Example:
//   Input  → [2, 7, 1, 5, 9, 3]
//   Output → 1
// ===============================================================

/// 🟥 Brute Force Approach — (Sorting Based)
/// ---------------------------------------------------------------
/// Logic:
///   - Sort the list in ascending order.
///   - The first element will be the smallest.
///
/// ✅ Simple but slower due to sorting.
/// 🕒 Time Complexity: O(n log n)
/// 💾 Space Complexity: O(1)
int? findMinBruteForce(List<int> nums) {
  if (nums.isEmpty) return null;

  nums.sort(); // Sort ascending (O(n log n))
  return nums.first; // First = smallest
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Step 1 → nums.sort() → [1, 2, 3, 5, 7, 9]
/// Step 2 → nums.first = 1
/// ✅ Output: 1
///
/// Input: [-5, -2, -10]
/// Step 1 → nums.sort() → [-10, -5, -2]
/// Step 2 → nums.first = -10
/// ✅ Output: -10

//----------------------------------------------------------------

/// 🟩 Optimized Approach — **Single Pointer Pattern**
/// ---------------------------------------------------------------
/// Logic:
///   - Assume the first element is the minimum.
///   - Loop through each element using a single pointer.
///   - If a smaller element is found → update minElement.
///
/// ✅ Fast and efficient (no sorting needed).
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
int? findMinOptimized(List<int> nums) {
  if (nums.isEmpty) return null;

  int minElement = nums[0];
  for (int num in nums) {
    if (num < minElement) {
      minElement = num;
    }
  }

  return minElement;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Start: min = 2
/// Compare 7 < 2 → ❌
/// Compare 1 < 2 → ✅ min = 1
/// Compare 5 < 1 → ❌
/// Compare 9 < 1 → ❌
/// Compare 3 < 1 → ❌
/// ✅ Output: 1
///
/// Input: [-5, -2, -10]
/// Start: min = -5
/// Compare -2 < -5 → ❌
/// Compare -10 < -5 → ✅ min = -10
/// ✅ Output: -10

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [2, 7, 1, 5, 9, 3],
    [],
    [5],
    [9, 9, 9],
    [-5, -2, -10],
    [0, -1, -5],
    [100, 200, 50],
    [1, 2, 3, 4, 5],
    [5, 4, 3, 2, 1],
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${findMinBruteForce([...nums])}');
    print('🟩 Optimized   → ${findMinOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Sorting
------------------------
✔ Logic:
   - Sort list → pick the first element.
✔ Example:
   [2,7,1,5,9,3] → [1,2,3,5,7,9] → 1
✔ Time Complexity: O(n log n)
✔ Space Complexity: O(1)
✔ Pattern: None (basic sorting-based)
✔ Cons: Slow due to sorting.

🔹 Optimized Approach — **Single Pointer Pattern**
------------------------
✔ Logic:
   - Traverse list once, keep updating smallest element.
✔ Example:
   [2,7,1,5,9,3] → compare → 1
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pattern: ✅ Single Pointer / Linear Traversal Pattern
✔ Pros: Fast, clean, and optimal.
✔ Cons: None significant.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                   | Input             | Output |
|-------------------------|------------------|---------|
| Empty List             | []               | null    |
| Single Element         | [5]              | 5       |
| All Duplicates         | [9, 9, 9]        | 9       |
| All Negative Numbers   | [-5, -2, -10]    | -10     |
| Mix of 0 and Negatives | [0, -1, -5]      | -5      |
| Random Positives       | [100, 200, 50]   | 50      |
| Sorted Ascending       | [1, 2, 3, 4, 5]  | 1       |
| Sorted Descending      | [5, 4, 3, 2, 1]  | 1       |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force approach, I sort the list and take the first element — 
O(n log n) time.  

In the optimized solution, I iterate once using a **single pointer**, 
updating the minimum whenever a smaller number appears — 
O(n) time and O(1) space.  

This problem follows the **Single Pointer (Linear Traversal) Pattern** 
because we traverse once while updating the result dynamically.”
=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used |
|---------------|----------------|--------|-------------|---------------|
| Brute Force   | O(n log n)      | O(1)  | ❌ Slow     | Sorting Based |
| Optimized     | ✅ O(n)         | O(1)  | ✅ Best     | Single Pointer Pattern |
=================================================================
*/
