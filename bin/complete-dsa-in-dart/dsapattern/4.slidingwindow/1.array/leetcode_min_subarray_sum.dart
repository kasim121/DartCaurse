// ===============================================================
// 🧩 LeetCode 209. Minimum Size Subarray Sum (Sliding Window)
// ---------------------------------------------------------------
// Given an array of positive integers nums and a positive integer target,
// return the minimal length of a subarray whose sum is greater than or equal 
// to target. If there is no such subarray, return 0 instead.
//
// Example 1:
// Input: target = 7, nums = [2,3,1,2,4,3]
// Output: 2
// Explanation: The subarray [4,3] has the minimal length.
//
// Example 2:
// Input: target = 4, nums = [1,4,4]
// Output: 1
//
// Example 3:
// Input: target = 11, nums = [1,1,1,1,1,1,1,1]
// Output: 0
// ===============================================================

import 'dart:math';

void main() {
  int target = 4;
  List<int> nums = [1, 2, 4, 4];

  var storyVersion = SolutionHiringStoryFullVisual();
  var plainVersion = SolutionTernary();

  print("Input: target = $target, nums = $nums\n");

  print("----- 👔 STORY MODE: Hiring and Firing (Full Visualization) -----");
  print("Output: ${storyVersion.minSubArrayLen(target, nums)}");

  print("\n----- ⚙️ Plain Sliding Window (Ternary Operator) -----");
  print("Output: ${plainVersion.minSubArrayLen(target, nums)}");
}

// ===============================================================
// 🧩 Version 1 — STORY MODE: Hiring and Firing (Full Visualization)
// ---------------------------------------------------------------
// 🎯 Goal: Find the smallest team (subarray) whose combined skill (sum)
// meets or exceeds the target (≥ target).
//
// 👔 Story: The Boss hires employees (expands window) until target met.
// Once target is achieved, the Boss fires from the left (shrinks window)
// to minimize team size.
// ===============================================================
class SolutionHiringStoryFullVisual {
  int minSubArrayLen(int target, List<int> nums) {
    int n = nums.length;
    int low = 0, high = 0;
    int sum = 0;
    int result = 1 << 30; // large number acts as infinity

    // ==========================================================
    // 🎬 START SIMULATION:
    // ----------------------------------------------------------
    // Variables: low, high, sum, result
    // Window expands and shrinks dynamically
    // ==========================================================
    //
    // Initial State:
    // nums = [1, 2, 4, 4]
    // target = 4
    // low = 0, high = 0, sum = 0, result = ∞
    //
    // Outer loop = hiring phase
    // Inner loop = firing phase
    // ==========================================================

    while (high < n) {
      // Boss hires new employee (add skill to total)
      sum += nums[high];

      // 🧩 Track current variables
      // -----------------------------------------
      // After hiring:
      // high = $high
      // nums[high] = ${nums[high]}
      // sum = $sum
      // low = $low
      // result = $result
      //
      // Window = nums[low..high]

      // When total skill ≥ target → start firing
      while (sum >= target) {
        int teamSize = high - low + 1;
        result = min(result, teamSize);

        // 🔍 Inside firing loop — variable trace:
        // -----------------------------------------
        // sum (before firing) = $sum
        // result (before firing) = $result
        // teamSize = $teamSize
        // low (before firing) = $low
        //
        // Action: fire nums[low] → ${nums[low]}

        sum -= nums[low];
        low++;

        // After firing:
        // sum (after firing) = $sum
        // low (after firing) = $low
      }

      // After inner while exits → team too weak now
      // Move to next candidate (expand window)
      high++;
    }

    // After all hires/fires, return smallest team size
    return result == (1 << 30) ? 0 : result;
  }
}

// ===============================================================
// 🧩 Version 2 — Plain Sliding Window (Ternary Operator)
// ---------------------------------------------------------------
// Simpler implementation — uses ternary operator for min comparison.
// ===============================================================
class SolutionTernary {
  int minSubArrayLen(int target, List<int> nums) {
    int n = nums.length;
    int low = 0, high = 0;
    int sum = 0;
    int result = 1 << 30;

    while (high < n) {
      sum += nums[high];

      while (sum >= target) {
        int len = high - low + 1;
        result = result < len ? result : len;
        sum -= nums[low];
        low++;
      }

      high++;
    }

    return result == (1 << 30) ? 0 : result;
  }
}

// ===============================================================
// 📊 COMPLEXITY ANALYSIS (Both Versions)
// ---------------------------------------------------------------
// 🔹 Time Complexity: O(n)
//    - Each element is added (hired) once and removed (fired) once.
//    - Both pointers (low, high) move at most n steps.
//
// 🔹 Space Complexity: O(1)
//    - Uses only fixed-size variables (sum, low, high, result).
// ===============================================================


// ===============================================================
// ✅ FINAL VISUAL SIMULATION — ARRAY + VARIABLES
// ---------------------------------------------------------------
// nums = [1, 2, 4, 4]
// target = 4
//
// Initial: low=0, high=0, sum=0, result=∞
//
// ---------------------------------------------------------------
// Step 1️⃣ → Hire 1
//   Window: [1]
//   sum = 1 (<4)
//   low = 0, high = 0
//   result = ∞
//   Action → Expand → hire next (high++)
//
// Step 2️⃣ → Hire 2
//   Window: [1, 2]
//   sum = 3 (<4)
//   low = 0, high = 1
//   result = ∞
//   Action → Expand → hire next (high++)
//
// Step 3️⃣ → Hire 4
//   Window: [1, 2, 4]
//   sum = 7 (≥4) ✅ Goal reached
//   Enter firing loop 🔥
//
//     Fire nums[0] = 1 → sum=6
//       low=1, high=2, teamSize=3, result=3
//     Fire nums[1] = 2 → sum=4
//       low=2, high=2, teamSize=2, result=2
//     Fire nums[2] = 4 → sum=0
//       low=3, high=2, teamSize=1 ✅ result=1 (best so far)
//
// Step 4️⃣ → Hire 4 again
//   Window: [4]
//   sum = 4 (≥4)
//   Fire nums[3]=4 → sum=0 → stop firing
//   result stays 1
//
// ---------------------------------------------------------------
// 🧠 VARIABLE EVOLUTION SUMMARY:
//
// ┌────────┬────────┬────────┬────────┬───────────┐
// │ Step   │  low   │  high  │  sum   │  result   │
// ├────────┼────────┼────────┼────────┼───────────┤
// │ Start  │   0    │   0    │   0    │   ∞        │
// │ Hire 1 │   0    │   0    │   1    │   ∞        │
// │ Hire 2 │   0    │   1    │   3    │   ∞        │
// │ Hire 4 │   0    │   2    │   7    │   3→2→1 ✅ │
// │ Hire 4 │   3    │   3    │   4    │   1 ✅     │
// └────────┴────────┴────────┴────────┴───────────┘
//
// ✅ Final Result = 1
// Smallest subarray = [4]
// ---------------------------------------------------------------
//
// 🧩 PICTURE THE WINDOW:
//
//  Index:    0    1    2    3
//  Array:   [1]  [2]  [4]  [4]
//            ↑             ↑
//         low=0         high=3
//
//  Movement Timeline:
//
//  [1]        → sum=1
//  [1,2]      → sum=3
//  [1,2,4]    → sum=7 → fire 1 → [2,4]
//                            → fire 2 → [4] ✅
//                            → fire 4 → [] stop
//  [4] again  → sum=4 ✅ result stays = 1
// ===============================================================
