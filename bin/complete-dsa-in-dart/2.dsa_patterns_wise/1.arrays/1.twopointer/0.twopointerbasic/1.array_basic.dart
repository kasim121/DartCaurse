// ===============================================================
// 🔹 ARRAY TWO POINTER — BASIC
// ===============================================================
//
// 🧠 Concept:
//   Two indices move through an array to solve in O(n) time.

/* 
  Two Pointers – Must-Know Keywords
Sorted / Pair Sum / Target Sum → Opposite Direction
Reverse / Palindrome → Opposite Direction
Remove / Filter / Move → Same Direction
Rearrange / Partition / Separate → Partition Pointers
Merge / Union / Intersection → Two Array Pointers
Pair / Triplet / Unique Pairs → Sorting + Two Pointers
Middle / Cycle / Loop Detection → Fast & Slow Pointers
Nth Node from End / Fixed Distance → Gap-Based Pointers
Subsequence / Compare Two Sequences → Independent Pointers
*/

//
// ===============================================================
//
//                    ARRAY TWO POINTER
//                           │
//           ┌───────────────┴───────────────┐
//           │                               │
//    OPPOSITE DIRECTION               SAME DIRECTION
//    left →     ← right               both go → →
//
// ===============================================================
// 1️⃣ OPPOSITE DIRECTION
//     left = 0 , right = n-1 , move toward the center
// ===============================================================
//
// REVERSE           easy   : Reverse Array
//                   medium : Rotate Array
//
// PAIR SUM          easy   : 01_two_sum_sorted_indices.dart
//                            already sorted, return 1-based INDICES
//                   easy   : 02_two_sum_unsorted_bool.dart
//                            NOT sorted, return BOOL (true/false)
//                   easy   : 03_two_sum_unsorted_numbers.dart
//                            NOT sorted, return the two NUMBERS
//                            first choice HashSet, two pointer 2nd
//                   easy   : 04_two_sum_unique_pairs.dart
//                            ALL unique number pairs, skip duplicates
//                   medium : 3Sum
//                   medium : 3Sum Closest
//                   medium : Triplets with Smaller Sum
//                   medium : 4Sum
//
//   LeetCode 1 Two Sum is NOT two pointer.
//   Unsorted + original 0-based indices → HashMap
//   6.hashmap/1.array/easy/01_two_sum_unsorted_indices.dart
//
// SQUARE            easy   : Squares of a Sorted Array
//
// PARTITION         easy   : Rearrange 0s and 1s
//                   medium : Sort Colors (0, 1, 2)
//
// CONTAINER         medium : Container With Most Water
//                   hard   : Trapping Rain Water
//
// UNSORTED WINDOW   medium : Shortest Unsorted Subarray
//
// ===============================================================
// 2️⃣ SAME DIRECTION
//     both start at left and go → →
//     names: slow / fast    or    read / write
//     (NOT left / right — that is opposite direction)
// ===============================================================
//
// REMOVE      easy   : Move Zeroes
//             easy   : Remove Duplicates
//             medium : Remove Duplicates II (keep 2)
//
// MERGE       easy   : Merge Two Sorted Arrays (new list)
//             medium : Merge Sorted Array (in-place)
//
// ===============================================================
