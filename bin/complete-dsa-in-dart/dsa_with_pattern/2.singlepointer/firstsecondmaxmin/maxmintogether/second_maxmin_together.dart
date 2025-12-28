// ===============================================================
// 🔹 Problem: Find the Second Maximum and Second Minimum in a List
// ===============================================================
//
// 🎯 Objective:
//   Return both the second largest and second smallest distinct
//   elements from a list of integers.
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
//   Input  → [5, 2, 9, 1, 7]
//   Output → {secondMax: 7, secondMin: 2}
// ===============================================================

/// 🟥 Brute Force Approach — (Sorting Based)
/// ---------------------------------------------------------------
/// Logic:
///   - Sort the list in ascending order.
///   - Second minimum → second element (nums[1]).
///   - Second maximum → second last element (nums[nums.length - 2]).
///   - Handle duplicates and edge cases.
///
/// ✅ Simple to write, but inefficient due to sorting.
/// 🕒 Time Complexity: O(n log n)
/// 💾 Space Complexity: O(1)
Map<String, int> secondMaxMinBruteForce(List<int> nums) {
  if (nums.length < 2) return {};

  // Remove duplicates
  nums = nums.toSet().toList();
  if (nums.length < 2) return {};

  nums.sort(); // Sort ascending
  int secondMin = nums[1];
  int secondMax = nums[nums.length - 2];

  return {"secondMax": secondMax, "secondMin": secondMin};
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [5, 2, 9, 1, 7]
/// Step 1 → Remove duplicates → [5, 2, 9, 1, 7]
/// Step 2 → Sort ascending → [1, 2, 5, 7, 9]
/// Step 3 → secondMin = nums[1] = 2
/// Step 4 → secondMax = nums[3] = 7
/// ✅ Output: {secondMax: 7, secondMin: 2}
///
/// Input: [9, 9, 9]
/// Step 1 → Remove duplicates → [9]
/// Step 2 → Less than 2 elements → return {}
/// ✅ Output: {}


//----------------------------------------------------------------

/// 🟩 Optimized Approach — (Single Pointer Pattern)
/// ---------------------------------------------------------------
/// Logic:
///   - Use four variables: firstMax, secondMax, firstMin, secondMin.
///   - Traverse the list once:
///       - Update firstMax & secondMax when higher values found.
///       - Update firstMin & secondMin when smaller values found.
///   - Return both values in a map.
///
/// ✅ One-pass solution, no sorting.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(1)
Map<String, int> secondMaxMinOptimized(List<int> nums) {
  if (nums.length < 2) return {};

  int? firstMax;
  int? secondMax;
  int? firstMin;
  int? secondMin;

  for (int num in nums) {
    // --- For Maximum ---
    if (firstMax == null || num > firstMax) {
      secondMax = firstMax;
      firstMax = num;
    } else if (num < firstMax && (secondMax == null || num > secondMax)) {
      secondMax = num;
    }

    // --- For Minimum ---
    if (firstMin == null || num < firstMin) {
      secondMin = firstMin;
      firstMin = num;
    } else if (num > firstMin && (secondMin == null || num < secondMin)) {
      secondMin = num;
    }
  }

  // Handle duplicates case
  if (secondMax == null || secondMin == null) return {};

  return {"secondMax": secondMax, "secondMin": secondMin};
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [5, 2, 9, 1, 7]
/// Start: firstMax=null, secondMax=null, firstMin=null, secondMin=null
/// num=5 → firstMax=5, firstMin=5
/// num=2 → secondMin=5, firstMin=2
/// num=9 → secondMax=5, firstMax=9
/// num=1 → secondMin=2, firstMin=1
/// num=7 → (7<9 && 7>5) → secondMax=7
/// ✅ Output: {secondMax: 7, secondMin: 2}
///
/// Input: [9, 9, 9]
/// No distinct second values → {}
/// ✅ Output: {}


//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [5, 2, 9, 1, 7],        // Normal
    [9, 9, 9],              // All same
    [-3, -1, -2, -5, 0],    // Negatives
    [1],                    // Single element
    [],                     // Empty
    [10, 10, 5, 8, 12, 12], // Duplicates
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${secondMaxMinBruteForce([...nums])}');
    print('🟩 Optimized   → ${secondMaxMinOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — (Sorting Based)
------------------------------------------
✔ Logic:
   - Sort ascending, take 2nd and 2nd-last elements.
✔ Example:
   [1,2,5,7,9] → {secondMax: 7, secondMin: 2}
✔ Time Complexity: O(n log n)
✔ Space Complexity: O(1)
✔ Pattern: None (Sorting-based)
✔ Cons: Slower, modifies list.

🔹 Optimized Approach — ✅ Single Pointer / Linear Traversal Pattern
--------------------------------------------------------------------
✔ Logic:
   - Traverse once and track (firstMax, secondMax, firstMin, secondMin).
✔ Example:
   [5,2,9,1,7] → {secondMax: 7, secondMin: 2}
✔ Time Complexity: O(n)
✔ Space Complexity: O(1)
✔ Pattern: Single Pointer / Linear Scan
✔ Pros: Fastest, space-efficient.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                  | Input                  | Output                   |
|------------------------|------------------------|--------------------------|
| Empty List            | []                     | {}                       |
| Single Element        | [5]                    | {}                       |
| All Same Elements     | [9,9,9]                | {}                       |
| All Negatives         | [-3,-1,-2,-5,0]        | {secondMax:-1, secondMin:-3} |
| Duplicates Present    | [10,10,5,8,12,12]      | {secondMax:10, secondMin:8}  |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“In the brute-force approach, I sort and pick the second and second-last 
elements — O(n log n).

In the optimized version, I apply the **Single Pointer / Linear Traversal Pattern** 
to find both values in one pass using four variables — O(n) time, O(1) space.  
This is the most efficient and clean solution.”
=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used                |
|---------------|----------------|--------|-------------|-----------------------------|
| Brute Force   | O(n log n)     | O(1)  | ❌ Slow     | Sorting Based               |
| Optimized     | ✅ O(n)        | O(1)  | ✅ Best     | Single Pointer / Linear Scan |
=================================================================
*/
