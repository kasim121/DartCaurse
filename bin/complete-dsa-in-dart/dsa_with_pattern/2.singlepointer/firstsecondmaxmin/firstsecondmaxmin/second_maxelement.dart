// ===============================================================
// 🔹 Problem: Find the Second Maximum Element in a List
// ===============================================================
//
// 🎯 Objective:
//   Return the second largest distinct number from a list of integers.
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
//   Input  → [5, 2, 9, 1, 7]
//   Output → 7
// ===============================================================

/// 🟥 Brute Force Approach
/// ---------------------------------------------------------------
/// Logic:
///   - Sort the list in ascending order.
///   - Traverse backward to find the first element smaller than the largest.
///   - That’s the second maximum.
///
/// ✅ Simple, but slower due to sorting.
/// 🕒 Time Complexity: O(n log n)
/// 💾 Space Complexity: O(1)
int findSecondMaxBruteForce(List<int> nums) {
  if (nums.length < 2) return -1;

  nums.sort(); // Sort ascending (O(n log n))
  for (int i = nums.length - 2; i >= 0; i--) {
    if (nums[i] < nums.last) return nums[i];
  }
  return -1; // No distinct second max
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [5, 2, 9, 1, 7]
/// Step 1 → Sort ascending → [1, 2, 5, 7, 9]
/// Step 2 → nums.last = 9
/// Step 3 → Traverse backward:
///   i = 3 → nums[3] = 7, 7 < 9 → ✅ return 7
/// ✅ Output: 7
///
/// Input: [9, 9, 9]
/// Step 1 → Sort → [9, 9, 9]
/// Step 2 → nums.last = 9
/// Step 3 → Traverse backward:
///   i = 1 → 9 < 9 ❌
///   i = 0 → 9 < 9 ❌
/// ✅ Output: -1 (no distinct second max)


//----------------------------------------------------------------

/// 🟩 Optimized Approach
/// ---------------------------------------------------------------
/// Logic:
///   - Maintain two variables: `max` and `secondMax`.
///   - If current num > max → shift max to secondMax, update max.
///   - Else if num < max and num > secondMax → update secondMax.
///
/// ✅ Single pass, handles duplicates & negatives.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
int findSecondMaxOptimized(List<int> list) {
  if (list.length < 2) return -1;

  int? max;
  int? secondMax;

  for (int num in list) {
    if (max == null || num > max) {
      secondMax = max;
      max = num;
    } else if (num < max && (secondMax == null || num > secondMax)) {
      secondMax = num;
    }
  }

  return secondMax ?? -1;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [5, 2, 9, 1, 7]
/// Step-by-step:
///   Start: max = null, secondMax = null
///   num = 5 → max = 5, secondMax = null
///   num = 2 → secondMax = 2
///   num = 9 → secondMax = 5, max = 9
///   num = 1 → no change
///   num = 7 → 7 < 9 && 7 > 5 → ✅ secondMax = 7
/// ✅ Output: 7
///
/// Input: [9, 9, 9]
///   Start: max = null
///   num = 9 → max = 9
///   next nums are equal → no change
/// ✅ Output: -1

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [5, 2, 9, 1, 7],   // Normal case
    [9, 9, 9],         // All same
    [-3, -1, -2],      // Negatives
    [1],               // Single element
    [],                // Empty
    [9, 8, 9, 5, 6],   // Duplicates with distinct max
    [10, 5, 10, 10],   // Many duplicates of max
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${findSecondMaxBruteForce([...nums])}');
    print('🟩 Optimized   → ${findSecondMaxOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach
------------------------
✔ Logic:
   - Sort the list → pick the element smaller than the max.
✔ Example:
   [5, 2, 9, 1, 7] → [1, 2, 5, 7, 9] → 7
✔ Time Complexity: O(n log n)
✔ Space Complexity: O(1)
✔ Pros: Easy and simple.
✔ Cons: Slower and less efficient.

🔹 Optimized Approach
------------------------
✔ Logic:
   - Maintain two variables: max and secondMax.
✔ Example:
   [5, 2, 9, 1, 7] → max = 9, secondMax = 7
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pros: Fast, handles negatives and duplicates.
✔ Cons: Slightly more logic.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                    | Input             | Output |
|--------------------------|------------------|---------|
| Empty List              | []               | -1      |
| Single Element          | [5]              | -1      |
| All Duplicates          | [9, 9, 9]        | -1      |
| All Negative Numbers    | [-3, -1, -2]     | -2      |
| Duplicates with Max     | [9, 8, 9, 5, 6]  | 8       |
| Many Max Duplicates     | [10, 5, 10, 10]  | 5       |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force solution, I sort the list and traverse backward 
to find the first number smaller than the max — O(n log n).  

The optimized solution uses two variables (`max` and `secondMax`), 
iterates once, and updates values dynamically — O(n) time, O(1) space.  
It handles duplicates and negative numbers efficiently.”

=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? |
|---------------|----------------|--------|-------------|
| Brute Force   | O(n log n)      | O(1)  | ❌          |
| Optimized     | ✅ O(n)         | O(1)  | ✅ BEST     |
=================================================================
*/
