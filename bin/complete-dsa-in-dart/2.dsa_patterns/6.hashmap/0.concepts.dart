// ===============================================================
// 🔹 HASHMAP PATTERN — BASIC
// ===============================================================
//
// 🧠 Concept:
//   Store value → extra info (index / count) for O(1) lookup.
//   Use when the array is unsorted and you still need original
//   positions, or you need to check "have I seen this before?".
//
// ===============================================================
//
// Why HashMap, not two pointer?
//   Two pointer needs a SORTED array (or you sort first).
//   Sorting changes original indices.
//   If the question wants original indices → HashMap.
//
// ===============================================================
//
// ARRAY
//   easy   : 01_two_sum_unsorted_indices.dart
//            LeetCode 1 Two Sum
//            unsorted, return original 0-based INDICES  →  HashMap
//   easy   : GFG Pair with Given Sum  (true/false)
//            first choice HashSet  (see two-pointer file 02)
//
// Later hashmap problems (not added yet):
//   Contains Duplicate
//   Majority Element
//   First Repeating Element
//   Longest Consecutive Sequence
//
// ===============================================================
