// ===============================================================
// 🔹 LINKED LIST TWO POINTER — BASIC
// ===============================================================
//
// 🧠 Concept:
//   Two node references move through a list.
//   Main type: slow + fast (fast moves 2x).
//
// ===============================================================
//
//                    LINKED LIST TWO POINTER
//                              │
//          ┌─────────┬─────────┼─────────┬─────────┐
//          │         │         │         │         │
//       REVERSE   SLOW+FAST    GAP    TWO LISTS
//      (prev+cur) (1x / 2x) (n ahead) (merge)
//
// ===============================================================
// 1️⃣ REVERSE  →  prev + current
//     easy : Reverse Linked List
//
// 2️⃣ SLOW + FAST  →  slow = 1 step, fast = 2 steps
//     easy   : Find Middle
//     easy   : Detect Cycle
//     medium : Palindrome Linked List
//
// 3️⃣ GAP  →  fast n steps ahead, then both move
//     medium : Remove Nth Node From End
//
// 4️⃣ TWO LISTS  →  one pointer on each list
//     easy : Merge Two Sorted Lists
//
// 5️⃣ REMOVE  →  skip duplicate nodes
//     easy : Remove Duplicates from Sorted List
//
// ===============================================================
