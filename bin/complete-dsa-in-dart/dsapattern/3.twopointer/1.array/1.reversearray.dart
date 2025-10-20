// ===============================================================
// 🔹 Problem: Reverse an Array (In-place)
// ===============================================================
//
// 🎯 Objective:
//   Reverse the given list of integers so that the first element becomes last,
//   and the last becomes first.
//
// 🧩 DSA Patterns Used:
//   🟥 Brute Force → **Iterative Auxiliary List Pattern**
//   🟩 Optimized   → **Two Pointer Pattern**
//
// 🧠 Interview Aspects to Cover:
//   1️⃣ Brute Force & Optimized Approach
//   2️⃣ Time & Space Complexity
//   3️⃣ Edge Cases
//   4️⃣ Step-by-step Dry Run
//   5️⃣ Clear Code Explanation
//   6️⃣ Follow-up Questions
//
// Example 1:
//   Input  → [2, 7, 1, 5, 9, 3]
//   Output → [3, 9, 5, 1, 7, 2]
//
// Example 2:
//   Input  → [1]
//   Output → [1]
//
// Example 3:
//   Input  → []
//   Output → []
// ===============================================================

/// 🟥 Brute Force Approach — Iterative Auxiliary List Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Create a new empty list.
///   - Traverse the original list from end to start.
///   - Append each element into the new list.
///   - Return the reversed list.
///
/// ✅ Simple but uses extra space.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(n)
List<int> reverseArrayBruteForce(List<int> nums) {
  List<int> reversed = [];
  for (int i = nums.length - 1; i >= 0; i--) {
    reversed.add(nums[i]);
  }
  return reversed;
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// reversed = []
/// i=5 → add 3 → [3]
/// i=4 → add 9 → [3, 9]
/// i=3 → add 5 → [3, 9, 5]
/// i=2 → add 1 → [3, 9, 5, 1]
/// i=1 → add 7 → [3, 9, 5, 1, 7]
/// i=0 → add 2 → [3, 9, 5, 1, 7, 2]
/// ✅ Output: [3, 9, 5, 1, 7, 2]

//----------------------------------------------------------------

/// 🟩 Optimized Approach — Two Pointer Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Use two pointers: `start` (at beginning) and `end` (at end).
///   - Swap elements at these positions.
///   - Move `start` forward and `end` backward until they meet.
///   - This reverses the array in-place.
///
/// ✅ More memory-efficient than brute force.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
List<int> reverseArrayOptimized(List<int> nums) {
  int start = 0;
  int end = nums.length - 1;

  while (start < end) {
    int temp = nums[start];
    nums[start] = nums[end];
    nums[end] = temp;
    start++;
    end--;
  }

  return nums;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 9, 3]
/// start=0, end=5
/// Step 1 → swap(2,3) → [3,7,1,5,9,2]
/// Step 2 → swap(7,9) → [3,9,1,5,7,2]
/// Step 3 → swap(1,5) → [3,9,5,1,7,2]
/// start=3, end=2 → loop stops
/// ✅ Output: [3, 9, 5, 1, 7, 2]

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [2, 7, 1, 5, 9, 3],
    [1, 2, 3, 4],
    [5],
    [],
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${reverseArrayBruteForce([...nums])}');
    print('🟩 Optimized   → ${reverseArrayOptimized([...nums])}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Iterative Auxiliary List Pattern
------------------------------------------------------------
✔ Logic:
   - Create a new list and add elements in reverse order.
✔ Time Complexity: O(n)
✔ Space Complexity: O(n)
✔ Pros: Simple and safe.
✔ Cons: Uses extra memory.

🔹 Optimized Approach — Two Pointer Pattern
------------------------------------------------------------
✔ Logic:
   - Swap start and end elements until pointers meet.
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pros: In-place, faster.
✔ Cons: Slightly harder to visualize for beginners.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                | Input         | Output        | Explanation                     |
|----------------------|---------------|----------------|----------------------------------|
| Normal List         | [2,7,1,5,9,3] | [3,9,5,1,7,2] | Full reversal.                  |
| Even Length         | [1,2,3,4]     | [4,3,2,1]     | Works correctly.                |
| Single Element      | [5]           | [5]           | Remains same.                   |
| Empty List          | []            | []            | Nothing to reverse.             |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force approach, I create a new list and add elements
from the end to the start — O(n) time and O(n) space.

The optimized solution uses the **Two Pointer Pattern** where
we swap elements from both ends moving inward, achieving
O(n) time and O(1) space complexity.”

=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used               |
|---------------|----------------|--------|-------------|-----------------------------|
| Brute Force   | O(n)           | O(n)  | ⚠️ Moderate | Iterative Auxiliary List    |
| Optimized     | ✅ O(n)        | O(1)  | ✅ Best     | Two Pointer Pattern         |
=================================================================
*/
