// ===============================================================
// 🔹 SLIDING WINDOW — MASTER CONCEPT
// ===============================================================
//
// 🧠 Concept:
//   Maintain a window [left, right] on a contiguous subarray / substring.
//   Expand right, shrink left, update the answer.
//
//   [1, 3, 2, 6, 4]
//       L     R
//
// ===============================================================
//
//                         SLIDING WINDOW
//                                │
//                    ┌───────────┴───────────┐
//                    │                       │
//               FIXED SIZE              VARIABLE SIZE
//               (window = k)          (grow / shrink)
//
// ===============================================================
//
// 1️⃣ FIXED  →  window length is given
//     Array  : Max Subarray Sum of size k   (easy)
//     Array  : Sliding Window Maximum       (hard)
//     String : Permutation in String        (medium)
//
// 2️⃣ VARIABLE  →  expand until invalid, shrink until valid
//     Array  : Min Size Subarray Sum        (medium)
//     Array  : Subarray Product Less Than K (medium)
//     String : Longest Substring No Repeat  (medium)
//     String : Minimum Window Substring     (hard)
//
// These are the most asked sliding window problems.
//
// ===============================================================
