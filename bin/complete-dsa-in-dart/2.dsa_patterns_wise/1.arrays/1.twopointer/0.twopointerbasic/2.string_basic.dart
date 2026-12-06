// ===============================================================
// 🔹 STRING TWO POINTER — BASIC
// ===============================================================
//
// 🧠 Concept:
//   Two indices move through a string to reverse, compare, or filter.
//
// ===============================================================
//
//                    STRING TWO POINTER
//                           │
//           ┌───────────────┴───────────────┐
//           │                               │
//    OPPOSITE DIRECTION               SAME DIRECTION
//    left →     ← right               both go → →
//           │                               │
//   ┌───────┼───────┐               ┌───────┼───────┐
//   │       │       │               │       │       │
// REVERSE PALINDROME EXPAND        REMOVE COMPRESS TWO STRINGS
// (swap)  (compare) (center)      (filter) (encode) (subsequence)
//
// Reverse lives ONLY in opposite direction.
//
// ===============================================================
// 1️⃣ OPPOSITE DIRECTION
//     left = 0 , right = n-1 , move toward the center
// ===============================================================
//
// REVERSE         easy   : Reverse String
//                 easy   : Reverse Each Word
//                 medium : Reverse Words (word order)
//
// PALINDROME      Valid Palindrome
//                 Valid Palindrome II (at most one skip)
//                 Same movement as reverse, but compare instead of swap
//
// EXPAND CENTER   Longest Palindromic Substring
//                 Start at middle, left-- and right++
//
// ===============================================================
// 2️⃣ SAME DIRECTION
//     both start at left, read scans, write keeps valid chars
// ===============================================================
//
// REMOVE          Remove Consecutive Duplicates
//                 Input  : "aabbcca"
//                 Output : "abca"
//
// COMPRESS        String Compression
//                 Input  : "aaabbc"
//                 Output : "a3b2c1"
//
// TWO STRINGS     Is Subsequence
//                 Input  : s = "abc" , t = "ahbgdc"
//                 Output : true
//
//                 medium : Backspace String Compare
//                 Input  : s = "ab#c" , t = "ad#c"
//                 Output : true
//
// ===============================================================
