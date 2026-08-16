// ===============================================================
// 🔹 FILE — 01_two_sum_unsorted_indices.dart
//     unsorted Two Sum  →  returns original 0-based INDICES
//     Pattern: HASHMAP  (not two pointer)
// ===============================================================
//
// Understand NUMBERS vs INDICES vs BOOL with one example:
//
//   arr (0-based) :  [  2,  7, 11, 15 ]
//   positions     :     0   1   2   3
//   target        :  9
//
//   NUMBERS  (values)            =  2 and 7     ← two-pointer file 03
//   INDICES  1-based (sorted)    =  1 and 2     ← two-pointer file 01
//   BOOL     (exists?)           =  true        ← two-pointer file 02
//   INDICES  0-based (original)  =  0 and 1     ← THIS FILE  (LeetCode 1)
//
//   This file output : [0, 1]
//
// Related two-pointer files (NOT this pattern):
//   01_two_sum_sorted_indices.dart     already sorted, 1-based indices
//   02_two_sum_unsorted_bool.dart      unsorted, true/false
//   03_two_sum_unsorted_numbers.dart   unsorted, the two numbers
//
// ===============================================================
// LeetCode 1 — Two Sum
// ===============================================================
//
// Statement:
//   You are given an array of integers nums and an integer target.
//   Return indices of the two numbers such that they add up to target.
//
//   You may assume that each input would have exactly one solution,
//   and you may not use the same element twice.
//
//   You can return the answer in any order.
//
//   Input  : nums = [2, 7, 11, 15] , target = 9
//   Output : [0, 1]
//   Explanation: nums[0] + nums[1] == 9
//
//   Input  : nums = [3, 2, 4] , target = 6
//   Output : [1, 2]
//   Explanation: nums[1] + nums[2] == 6  (2 + 4)
//
//   Input  : nums = [3, 3] , target = 6
//   Output : [0, 1]
//   Explanation: two different 3s at index 0 and 1
//
// ===============================================================
// HOW TO READ CONSTRAINTS  (beginner)
// Full guide (GFG / LC / any site):
//   1.basic/5.dsa_constraints.dart
// ===============================================================
//
// LeetCode writes 104 / 109. That means 10^4 / 10^9.
//
//   10^2 = 100
//   10^3 = 1,000         (1 thousand)
//   10^4 = 10,000
//   10^5 = 1,00,000      (1 lakh)
//   10^9 = 1,00,00,00,000 (100 crore / 1 billion)
//
// There are TWO different numbers in constraints:
//
//   1) LENGTH  →  nums.length  →  call this n
//      "How many boxes are in the array?"
//
//   2) VALUE   →  nums[i] and target
//      "What number can be written inside one box?"
//
// Example:
//   nums = [1000000000, -3, 5]
//   n        = 3            ← length (small)
//   nums[0]  = 1000000000   ← value  (10^9, big)
//
// Space and time follow n (how many elements),
// NOT the size of nums[i].
//
// ---------------------------------------------------------------
// Line by line for THIS problem
// ---------------------------------------------------------------
//
//   2 <= nums.length <= 10^4
//     smallest array has 2 numbers (so a pair is possible)
//     largest array has 10,000 numbers
//     n max = 10,000
//
//   -10^9 <= nums[i] <= 10^9
//     one number can be negative, zero, or up to ±1 billion
//     example allowed:  -1000000000 , 0 , 1000000000
//     this is NOT "array has 10^9 elements"
//
//   -10^9 <= target <= 10^9
//     the sum we look for can also be ±1 billion
//
//   Only one valid answer exists
//     no need to handle "no pair" or "many pairs"
//     you will always find exactly one pair
//
// ---------------------------------------------------------------
// How to THINK after reading constraints
// ---------------------------------------------------------------
//
//   Step 1: find n
//     n <= 10^4
//
//   Step 2: time budget (about 10^8 operations per second)
//     O(n)    = 10^4 steps           →  very safe   (HashMap)
//     O(n log n) ≈ 10^4 * 14         →  safe
//     O(n^2)  = 10^4 * 10^4 = 10^8   →  may pass, but slower
//     O(n^3)  = 10^12                →  TLE, too slow
//
//   Step 3: space budget
//     extra array / map of size n = 10,000  →  tiny, fine
//     extra of size 10^9                    →  impossible
//     HashMap keys are the VALUES, but COUNT of keys <= n
//     so space is O(10^4), even if values are 10^9
//
//   Step 4: pick the approach
//     need original indices + unsorted  →  HashMap O(n)
//     brute nested loop O(n^2) also fits 10^4, but HashMap is the goal
//
//   Step 5: edge cases the constraints force you to handle
//     n = 2          →  smallest, the two elements are the answer
//     nums[i] = 10^9 →  large / negative values, HashMap still works
//     two same values [3, 3] if 3+3 = target
//
// ===============================================================
//
// ===============================================================
// WHY NOT TWO POINTER
// ===============================================================
//
// Array is NOT sorted, and we need ORIGINAL 0-based indices.
//
//   nums = [3, 2, 4] , target = 6
//   correct original indices : [1, 2]   because 2 + 4
//
//   If we two-pointer on unsorted ends:
//     left=3, right=4  →  7 > 6  →  fails / wrong
//
//   If we SORT first:
//     [2, 3, 4]  →  pair 2 + 4
//     indices in the SORTED array are not the original ones
//
//   So: do NOT sort. Use HashMap: value → original index.
//
// ===============================================================
// NOTES
// ===============================================================
//
//   Map stores :  number  →  its index
//   For nums[i], look up complement = target - nums[i]
//   If complement is already in the map → return those two indices
//   Else store nums[i] → i and continue
//
//   Check complement BEFORE inserting nums[i]
//   so we never pair an element with itself.
//
//   Answer order does not matter: [0, 1] and [1, 0] both OK
//   LeetCode always has exactly one solution
//
// ===============================================================
// EDGE CASES
// ===============================================================
//
// 1. Pair at the start
//    [2, 7, 11, 15] , target = 9  →  [0, 1]
//
// 2. Pair not at the ends / unsorted
//    [3, 2, 4] , target = 6  →  [1, 2]
//    3 + 3 is NOT allowed (only one 3)
//
// 3. Same number twice (two different indices)
//    [3, 3] , target = 6  →  [0, 1]
//    HashMap keeps the first 3, second 3 finds it
//
// 4. Zeros
//    [0, 4, 3, 0] , target = 0  →  [0, 3]
//
// 5. Negatives
//    [-1, -2, -3, -4, -5] , target = -8  →  [2, 4]
//    because -3 + -5 = -8
//
// 6. Cannot use the same index twice
//    [3, 2, 4] , target = 6
//    store after the lookup, so 3 is not matched with itself
//
// 7. Answer may be in any order
//    [0, 1] is fine, [1, 0] is also fine
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [7, 11, 2, 15],
      9,
    ],
    [
      [2, 7, 11, 15],
      9,
    ],
    [
      [3, 2, 4],
      6,
    ],
    [
      [3, 3],
      6,
    ],
    [
      [0, 4, 3, 0],
      0,
    ],
    [
      [-1, -2, -3, -4, -5],
      -8,
    ],
  ];

  for (var test in tests) {
    List<int> nums = List<int>.from(test[0] as List);
    int target = test[1] as int;
    print("Input  : $nums , target = $target");
    print("Brute (0-based indices) : ${bruteForceIndices0Based(nums, target)}");
    print("HashMap                 : ${twoSum(nums, target)}\n");
  }
}

// ===============================================================
// BRUTE FORCE — return 0-based INDICES
// Works on sorted OR unsorted.
// Time O(n²)   Space O(1)
// Interview: mention this first, then HashMap O(n).
//
// TRACE  [7, 11, 2, 15]  target = 9
//   i=0 (7) + j=2 (2) = 9  →  [0, 2]
//   These are ORIGINAL positions. Sorting would lose them.
// ===============================================================

List<int> bruteForceIndices0Based(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [i, j];
      }
    }
  }
  return [];
}

List<int> twoSum(List<int> nums, int target) {
  Map<int, int> seen = {};

  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];

    if (seen.containsKey(complement)) {
      return [seen[complement]!, i];
    }

    seen[nums[i]] = i;
  }

  return [];
}

// ===============================================================
// TIME COMPLEXITY
// ===============================================================
//
//   Let n = nums.length
//
//   for loop runs at most n times          →  O(n)
//   target - nums[i]                       →  O(1)
//   seen.containsKey(complement)           →  O(1) average
//   seen[nums[i]] = i                      →  O(1) average
//
//   n * O(1)  =  O(n)
//
//   Time : O(n)
//
// ===============================================================
// SPACE COMPLEXITY
// ===============================================================
//
//   seen map stores at most n-1 entries
//   (in worst case the pair is the last two numbers)
//
//   complement, i                          →  O(1)
//   returned list of 2 indices             →  O(1)
//
//   Extra space is the HashMap             →  O(n)
//
//   Space : O(n)
//
// ===============================================================
// SPACE ALLOWED  vs  DON'T USE EXTRA SPACE
// ===============================================================
//
// These are TWO different questions. Do not mix them.
//
//   1) Does the MEMORY LIMIT allow O(n)?
//      Look at n in constraints.
//      n = 10^4 map  →  fits     →  extra space is ALLOWED by memory
//      n = 10^9 map  →  no fit   →  extra space is NOT allowed by memory
//
//   2) Does the PROBLEM STATEMENT forbid extra space?
//      Look for words like:
//        "only constant extra space"
//        "O(1) extra space"
//        "do not use extra space"
//      If you see that → HashMap is NOT allowed, even if n is small.
//
// PICTURE
//
//   LeetCode 1  (THIS FILE)
//     statement : does NOT say "constant extra space"
//     n         : 10^4  →  map fits in memory
//     need      : original indices, unsorted
//     result    : extra space ALLOWED  →  use HashMap
//
//   LeetCode 167  (two-pointer file 01)
//     statement : "Your solution must use only constant extra space"
//     n         : even if small, HashMap is still FORBIDDEN
//     array     : already sorted
//     result    : DON'T use extra space  →  two pointer, O(1)
//
//   GFG pair exists / return numbers  (files 02, 03)
//     statement : does not need original indices
//     you MAY use HashMap, but two pointer after sort uses less space
//
// READ IT LIKE THIS
//
//   First  : does the question BAN extra space?     (words in statement)
//   Second : does n FIT in memory if I use a map?   (constraints)
//
//   Ban extra space?     YES  →  two pointer / in-place, no HashMap
//   Ban extra space?     NO
//     n small + need indices  →  HashMap OK  (this file)
//     n huge                  →  map will not fit, cannot HashMap
//
// "Space allowed"  ≠  "please use extra space"
// "Space allowed"  =  question did not ban it, AND n is small enough.
//
// ===============================================================
// STORY + CASES  (why HashMap here)
// ===============================================================
//
// STORY
//   The question says: return ORIGINAL indices.
//   The array is NOT sorted.
//
//   If we sort, 2 and 7 still add to 9, but their places change.
//     before : [3, 2, 4]     2 is at index 1, 4 is at index 2
//     after  : [2, 3, 4]     those old indices are gone
//   So sort + two pointer cannot solve THIS question.
//
//   Nested loops can return indices, but time is O(n^2) (slow).
//   HashMap can return indices, time is O(n) (fast), space is O(n).
//
//   Constraints allow that extra space:
//     n <= 10^4  →  map of 10,000 keys is allowed (~0.5 MB)
//
//   So we CHOOSE HashMap:
//     better time, worse space, but space is allowed,
//     AND we can return original indices.
//
// CASES
//
//   CASE A — THIS FILE  (LeetCode 1)
//     need original indices, unsorted, n <= 10^4
//     → HashMap
//     time  O(n)     better
//     space O(n)     worse, but allowed
//
//   CASE B — do not need indices
//     true/false  →  two-pointer file 02
//     the numbers →  two-pointer file 03
//     → sort + two pointer
//     time  O(n log n)
//     space O(1)     better space than HashMap
//
//   CASE C — already sorted + 1-based indices
//     → two-pointer file 01  (GFG / LeetCode 167)
//     time  O(n)
//     space O(1)     no HashMap needed
//
//   CASE D — n is VERY large (10^6 / 10^9)
//     HashMap still needs O(n) keys
//     10^9 keys ≈ 16 GB+  →  does not fit
//     → HashMap has WORST space for large input
//     do not use HashMap just for speed if memory cannot hold n keys
//
//   Short:
//     need indices + space allowed  →  HashMap (this file)
//     no indices needed             →  two pointer (better space)
//     n huge                        →  HashMap space is the problem
//
// ===============================================================
// THIS PROBLEM: n <= 10^4   (not 10^5, not 10^9)
// ===============================================================
//
//   Max length n = 10^4 = 10,000
//
//   TIME  : 10,000 steps              →  easily fine
//   SPACE : HashMap up to 10,000 keys →  about 0.2 MB to 0.5 MB
//
//   -10^9 <= nums[i] <= 10^9  does NOT mean 10^9 elements.
//   It only means one value can be a billion, e.g. nums = [1000000000, -1000000000]
//   HashMap still has at most n keys, so space stays O(10^4), not O(10^9).
//
// ===============================================================
// IF n = 10^5  (1 lakh)  — hypothetical, NOT this problem
// ===============================================================
//
//   10^5 = 1,00,000 = 1 lakh
//   (this is n = 10^5, not 10^5 lakh)
//
//   TIME
//     loop runs 1 lakh times
//     each step is O(1)
//     total work ≈ 1,00,000 steps  →  O(10^5)  →  still O(n)
//     this is fine in interviews (under 1 second)
//
//   SPACE  (what the HashMap actually holds)
//     worst case: pair is found at the end
//     so we store almost every number before matching
//
//     entries in seen  ≈  n  =  1,00,000
//     each entry stores 2 ints:  (number → index)
//
//     Rough memory (64-bit ints, 8 bytes each):
//       payload     : 1,00,000 * (8 + 8)     = 16,00,000 bytes  ≈ 1.6 MB
//       map overhead: hash table extra ~ 2x  ≈ 3 MB to 4 MB
//
//     So for 1 lakh elements, extra space is about a few MB,
//     not 10^5 * 10^5, and not one cell per pair of numbers.
//
//     O(n) here means:  1 extra slot per element  (linear)
//     NOT O(n^2):       that would be ~10^10 cells  (too big)
//
// ===============================================================
// IF n = 10^9  (100 crore)  — hypothetical, NOT this problem
// ===============================================================
//
//   10^9 = 1,00,00,00,000
//
//   TIME
//     loop runs 10^9 times
//     total work ≈ 1 billion steps  →  O(10^9)
//     usually TOO SLOW for interviews / online judges
//     (safe limit is about 10^8 steps per second)
//
//   SPACE
//     HashMap still stores about n entries
//     entries in seen  ≈  10^9
//     each entry: number → index  (2 ints)
//
//     Rough memory (64-bit ints, 8 bytes each):
//       payload     : 10^9 * (8 + 8)  = 16 × 10^9 bytes  ≈ 16 GB
//       map overhead: ~ 2x            ≈ 30 GB to 32 GB
//
//     Input array itself:
//       10^9 * 8 bytes                ≈ 8 GB
//
//     Typical memory limit is 256 MB.
//     16 GB / 32 GB does NOT fit.
//
//     So for n = 10^9:
//       Time  : O(10^9)  →  too slow
//       Space : O(10^9)  →  too much memory  (~16 GB+)
//
//     This HashMap Two Sum is OK for n = 10^5,
//     not OK for n = 10^9.
//
// ===============================================================
