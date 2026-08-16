// ===============================================================
// 🔹 DSA CONSTRAINTS — BASIC TO REQUIRED
//     Works for LeetCode, GFG, Coding Ninjas, InterviewBit, any site
// File: 1.basic/5.dsa_constraints.dart
// ===============================================================
//
// Constraints are not extra code.
// They tell you:
//   1. how BIG the input can be
//   2. what VALUES are allowed
//   3. which solution is FAST enough / SMALL enough
//   4. which edge cases you must handle
//
// Read constraints BEFORE writing code.
//
// ===============================================================
// 1️⃣  HOW PLATFORMS WRITE THE SAME THING
// ===============================================================
//
//   LeetCode often writes :  104    105    109
//   Same meaning          :  10^4   10^5   10^9
//   GFG / others write    :  10^4   10^5   10^9   or  1e4  1e5  1e9
//
//   Always read as POWER OF 10.
//
// ===============================================================
// 2️⃣  POWERS OF 10  (memorize this)
// ===============================================================
//
//   10^1 = 10
//   10^2 = 100
//   10^3 = 1,000              1 thousand
//   10^4 = 10,000             10 thousand
//   10^5 = 1,00,000           1 lakh
//   10^6 = 10,00,000          10 lakh / 1 million
//   10^7 = 1,00,00,000        1 crore
//   10^8 = 10,00,00,000       10 crore
//   10^9 = 1,00,00,00,000     100 crore / 1 billion
//
// ===============================================================
// 3️⃣  THE FORMAT
// ===============================================================
//
//   lower <= name <= upper
//
//   Meaning: name can be anything from lower to upper, inclusive.
//
//   2 <= n <= 10^4
//     smallest n = 2
//     largest  n = 10,000
//
//   Symbols:
//     <=  less than or equal
//     >=  greater than or equal
//     <   less than
//     >   greater than
//
// ===============================================================
// 4️⃣  TWO DIFFERENT THINGS  (this is the main confusion)
// ===============================================================
//
//   LENGTH  = how MANY items          →  n  =  nums.length / arr.size
//   VALUE   = how BIG one item is     →  nums[i] / arr[i] / target
//
//   Example:
//     nums = [1000000000, -3, 5]
//
//     n       = 3                 ← length (small)
//     nums[0] = 1,000,000,000     ← value  (10^9, big)
//
//   TIME and SPACE follow n (count of items).
//   They do NOT follow how big nums[i] is.
//
//   A HashMap of n keys is O(n) even if keys are 10^9.
//
// ===============================================================
// 5️⃣  HOW TO THINK  (do this on every problem)
// ===============================================================
//
//   Step 1 — Find n
//     Look for: nums.length / arr.size / s.length / number of nodes
//     That is n. Write n max on paper.
//
//   Step 2 — Find value range
//     Look for: nums[i], target, Node.val
//     This tells: negatives? zeros? very large numbers?
//     This does NOT change n.
//
//   Step 3 — Time budget from n
//     Judges allow about 10^8 operations per second.
//
//       n max        safe time
//       n <= 10      O(n!)           permutations
//       n <= 20      O(2^n)          subsets / backtracking
//       n <= 100     O(n^3)
//       n <= 10^3    O(n^2)          nested loops OK
//       n <= 10^4    O(n^2) may pass, O(n) better
//       n <= 10^5    O(n) or O(n log n)     NO nested loops
//       n <= 10^6    O(n) only
//       n >= 10^7    must be almost O(n) / O(n log n) very tight
//
//     Quick check:
//       O(n)     = n
//       O(n^2)   = n * n
//       If n * n > 10^8  →  nested loops will TLE
//
//   Step 4 — Space budget from n
//     Extra array / HashMap of size n is O(n).
//
//       n = 10^4  →  ~10,000 slots   →  fine (~0.5 MB)
//       n = 10^5  →  ~1 lakh slots   →  fine (~a few MB)
//       n = 10^6  →  ~10 lakh slots  →  usually OK
//       n = 10^9  →  ~1 billion      →  does NOT fit (GBs)
//
//     Typical memory limit ≈ 256 MB.
//     You cannot make an array of size 10^9.
//
//   Step 5 — Guarantees and edge cases
//     "exactly one solution"  →  no empty-answer case
//     "n >= 2"                →  pair is always possible
//     "n >= 1"                →  handle single element
//     "n can be 0"            →  handle empty
//     negatives allowed       →  do not assume all positive
//
//   Step 6 — Pick approach
//     n small  + need all pairs     →  brute / nested loop OK
//     n = 10^5 + pair in sorted     →  two pointer / binary search
//     unsorted + original indices   →  HashMap
//     n = 10^5 + nested loop        →  WRONG, will TLE
//
// ===============================================================
// 6️⃣  WORKED EXAMPLE  (LeetCode 1 Two Sum)
// ===============================================================
//
//   Constraints:
//     2 <= nums.length <= 10^4
//     -10^9 <= nums[i] <= 10^9
//     -10^9 <= target <= 10^9
//     Only one valid answer exists.
//
//   Think:
//     n max = 10^4 = 10,000
//     O(n)     = 10,000           →  HashMap, safe
//     O(n^2)   = 10,000*10,000    = 10^8  →  may pass, slower
//     values ±10^9                →  HashMap keys can be billion,
//                                    but NUMBER of keys <= 10,000
//     space O(n)                  = O(10^4)  ~ 0.5 MB  →  fine
//     n >= 2 and one solution     →  no empty array, no "not found"
//
// ===============================================================
// 7️⃣  SAME READING ON GFG / ANY SITE
// ===============================================================
//
//   GFG:
//     1 ≤ arr.size ≤ 10^5
//     -10^5 ≤ arr[i] ≤ 10^5
//     -2*10^5 ≤ target ≤ 2*10^5
//
//   Think the same way:
//     n max = 10^5  →  need O(n) or O(n log n)
//     arr[i] range  →  values only, not length
//
//   ≤ and <= are the same.
//
// ===============================================================
// 8️⃣  OTHER COMMON CONSTRAINT LINES
// ===============================================================
//
//   STRING
//     1 <= s.length <= 10^5
//     s contains only lowercase English letters
//     → n = string length, only a-z (26 letters, useful for map of 26)
//
//   TWO ARRAYS
//     1 <= n, m <= 10^5
//     → both can be 1 lakh, merge must be O(n+m), not O(n*m)
//
//   MATRIX
//     1 <= n, m <= 1000
//     → n*m = 10^6 cells, O(n*m) OK, O(n*m*(n*m)) not OK
//
//   LINKED LIST
//     0 <= number of nodes <= 10^4
//     → handle empty list (0 nodes)
//
//   MOD
//     return answer modulo 10^9 + 7
//     → print  ans % 1000000007  so numbers do not overflow
//
//   SORTED
//     nums is sorted in non-decreasing order
//     → two pointer / binary search is allowed
//
// ===============================================================
// 9️⃣  QUICK CHEAT  (required)
// ===============================================================
//
//   n from LENGTH.   values from nums[i].
//   Time/space from n.   Not from 10^9 values.
//
//   n <= 10^3   nested loops OK
//   n <= 10^4   HashMap / two pointer better, n^2 borderline
//   n <= 10^5   must be O(n) or O(n log n)
//   n <= 10^6   O(n)
//   n  = 10^9   cannot store n items, need math / formula
//
// ===============================================================

void main() {
  print("Constraints guide — comments only.");
  print("n = length. nums[i] = value. Time/space follow n.");
}
