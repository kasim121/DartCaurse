// ===============================================================
// 🔹 Problem: Find the Maximum Element in a List
// ===============================================================
//
// 🎯 Objective:
//   Return the largest number from a list of integers.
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
//   Output → 9
// ===============================================================

/// 🟥 Brute Force Approach — (Sorting Based)
/// ---------------------------------------------------------------
/// Logic:
///   - Sort the list in ascending order.
///   - The last element will be the maximum.
///
/// ✅ Simple but slower due to sorting.
/// 🕒 Time Complexity: O(n log n)
/// 💾 Space Complexity: O(1)
int? findMaxBruteForce(List<int> nums) {
  if (nums.isEmpty) return null;

  nums.sort(); // Sort ascending (O(n log n))
  return nums.last; // Last = largest
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Step 1 → nums.sort() → [1, 2, 3, 5, 7, 9]
/// Step 2 → nums.last = 9
/// ✅ Output: 9
///
/// Input: [-5, -2, -10]
/// Step 1 → nums.sort() → [-10, -5, -2]
/// Step 2 → nums.last = -2
/// ✅ Output: -2

//----------------------------------------------------------------

/// 🟩 Optimized Approach — **Single Pointer Pattern**
/// ---------------------------------------------------------------
/// Logic:
///   - Assume the first element is the maximum.
///   - Traverse the list using one pointer.
///   - If current element > maxElement → update maxElement.
///
/// ✅ Fast and efficient (no sorting needed).
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
int? findMaxOptimized(List<int> nums) {
  if (nums.isEmpty) return null;

  int maxElement = nums[0];
  for (int num in nums) {
    if (num > maxElement) {
      maxElement = num;
    }
  }
  return maxElement;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// Start: max = 2
/// Compare 7 > 2 → max = 7
/// Compare 1 > 7 → ❌
/// Compare 5 > 7 → ❌
/// Compare 9 > 7 → ✅ max = 9
/// Compare 3 > 9 → ❌
/// ✅ Output: 9
///
/// Input: [-5, -2, -10]
/// Start: max = -5
/// Compare -2 > -5 → ✅ max = -2
/// Compare -10 > -2 → ❌
/// ✅ Output: -2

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
    print('🟥 Brute Force → ${findMaxBruteForce([...nums])}');
    print('🟩 Optimized   → ${findMaxOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Sorting
------------------------
✔ Logic:
   - Sort list → take last element.
✔ Example:
   [2,7,1,5,9,3] → [1,2,3,5,7,9] → 9
✔ Time Complexity: O(n log n)
✔ Space Complexity: O(1)
✔ Pattern: None (basic sorting-based)
✔ Cons: Slower due to sorting.

🔹 Optimized Approach — **Single Pointer Pattern**
------------------------
✔ Logic:
   - Use one pointer to scan through list.
   - Update `maxElement` when a larger number is found.
✔ Example:
   [2,7,1,5,9,3] → compare → 9
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pattern: ✅ Single Pointer / Linear Traversal Pattern
✔ Pros: Fastest and most efficient.
✔ Cons: None significant.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                   | Input             | Output |
|-------------------------|------------------|---------|
| Empty List             | []               | null    |
| Single Element         | [5]              | 5       |
| All Duplicates         | [9, 9, 9]        | 9       |
| All Negative Numbers   | [-5, -2, -10]    | -2      |
| Mix of 0 and Negatives | [0, -1, -5]      | 0       |
| Random Positives       | [100, 200, 50]   | 200     |
| Sorted Ascending       | [1, 2, 3, 4, 5]  | 5       |
| Sorted Descending      | [5, 4, 3, 2, 1]  | 5       |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force approach, I sort the list and take the last element — 
O(n log n) time.  

In the optimized approach, I scan once using a **single pointer**, updating 
the maximum as I go — O(n) time and O(1) space.  

This problem follows the **Single Pointer (Linear Traversal) Pattern** 
since we use one pointer to iterate and update in one pass.”
=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used |
|---------------|----------------|--------|-------------|---------------|
| Brute Force   | O(n log n)      | O(1)  | ❌ Slow     | Sorting Based |
| Optimized     | ✅ O(n)         | O(1)  | ✅ Best     | Single Pointer Pattern |
=================================================================
*/
