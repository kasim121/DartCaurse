//Note: Array || Linked  => Stack, Queue sab array se banta hai

//Two Pointer : Apply On Arrays,LinkedList,String

//Note:  Question Array OR Linked ka hi hoga
//Clue1: If Aray given as Sorted Or Sort Array to make thing easy, that think to apply Two Pointer Pattern
//Clue2: Merge | Remove Duplicate | Re-arrange | Detect Cycle | Finding Pair | Finding Triplets | Quad ruples 


//Note : Tree, Graph, Stack, DP 99% Two Pointer nahi lagega

//7,11,2,15 , target =9 
//Note : (Array is Not Sorted. And if Question demands to return number not an index pair as index does not matter here.)


//2,7,11,15 , target = 9
//Note : (Array is sorted, Question demands return index pair, then we can apply Two Pointer)

//7,11,2,15 , target = 9 (Array is not sorted) (If Array is sorted then its good but not in sorting order)
//Note : Because After Sorting Index gets change so doont change it as question demands to return number not index 

// ===============================================================
// 📘 TWO POINTER TECHNIQUE — DSA MASTER NOTES
// ===============================================================
//
// 🧠 Definition:
// The Two Pointer Technique uses two references (pointers) to iterate
// through a data structure (array, string, or linked list) from different
// directions or speeds to reduce time complexity from O(n²) → O(n).
//
// ===============================================================
// ⚙️ TYPES OF TWO POINTERS
// ===============================================================
// | Type                | Direction         | Use Case                          | Time  | Space |
// |----------------------|------------------|------------------------------------|--------|--------|
// | Opposite Ends        | left → , right ← | Sorted arrays, pair sum, palindrome| O(n)  | O(1)  |
// | Same Direction       | left , right →   | Sliding window, subarrays          | O(n)  | O(1)  |
// | Fast–Slow (LL)       | fast = 2x slow   | Cycle / middle / palindrome LL     | O(n)  | O(1)  |
// | Parallel Traversal   | i++ , j++        | Merge / intersection of arrays     | O(n+m)| O(1)  |
// | Partition / Rearrange| left ↔ right     | Segregate / Dutch flag / move zero | O(n)  | O(1)  |
//
// ===============================================================
// 🔍 CORE CLUES
// ===============================================================
// - “Sorted array” → Opposite ends pointers
// - “Pair / Triplet / Sum / Difference” → Inward movement
// - “Compare both ends” → Palindrome / reverse check
// - “Maximize / Minimize area/diff” → Container, distance problems
// - “Merge / Intersection / Union” → Parallel traversal
// - “Partition / Segregate / Rearrange” → Swap inward
// - “Cycle / Middle / End” (Linked List) → Fast–slow pointers
// - “Nth node / Half / Split” → Distance gap between pointers
// - “Duplicates / Missing elements” → Adjacent element comparison
// - “Closest / Minimum difference” → Adjust pointers based on gap
//
// ===============================================================
// 🧩 ARRAY & STRING BASED PATTERNS
// ===============================================================
//
// 🔹 1️⃣ Pair Sum (Sorted Array)
// ---------------------------------------------------------------
// int left = 0, right = nums.length - 1;
// while (left < right) {
//   int sum = nums[left] + nums[right];
//   if (sum == target) return true;
//   else if (sum < target) left++;
//   else right--;
// }
//
// 🔹 2️⃣ Palindrome Check
// ---------------------------------------------------------------
// int left = 0, right = s.length - 1;
// while (left < right) {
//   if (s[left++] != s[right--]) return false;
// }
// return true;
//
// 🔹 3️⃣ Container With Most Water
// ---------------------------------------------------------------
// int left = 0, right = n - 1, maxArea = 0;
// while (left < right) {
//   maxArea = max(maxArea, (right - left) * min(h[left], h[right]));
//   if (h[left] < h[right]) left++;
//   else right--;
// }
//
// 🔹 4️⃣ Partition Array (Segregate / Rearrange)
// ---------------------------------------------------------------
// int left = 0, right = arr.length - 1;
// while (left < right) {
//   if (arr[left] % 2 == 0) left++;
//   else if (arr[right] % 2 != 0) right--;
//   else swap(arr[left++], arr[right--]);
// }
//
// 🔹 5️⃣ Merge Two Sorted Arrays
// ---------------------------------------------------------------
// int i = 0, j = 0;
// while (i < a.length && j < b.length) {
//   if (a[i] <= b[j]) print(a[i++]);
//   else print(b[j++]);
// }
//
// ===============================================================
// 🧩 LINKED LIST BASED PATTERNS
// ===============================================================
//
// 🔹 1️⃣ Detect Cycle (Floyd’s Algorithm)
// ---------------------------------------------------------------
// ListNode? slow = head, fast = head;
// while (fast != null && fast.next != null) {
//   slow = slow.next;
//   fast = fast.next!.next;
//   if (slow == fast) return true;
// }
// return false;
//
// 🔹 2️⃣ Find Cycle Start
// ---------------------------------------------------------------
// ListNode? slow = head, fast = head;
// while (fast != null && fast.next != null) {
//   slow = slow.next;
//   fast = fast.next!.next;
//   if (slow == fast) break;
// }
// if (fast == null || fast.next == null) return null;
// slow = head;
// while (slow != fast) {
//   slow = slow.next;
//   fast = fast.next;
// }
// return slow;
//
// 🔹 3️⃣ Find Middle Node
// ---------------------------------------------------------------
// ListNode? slow = head, fast = head;
// while (fast != null && fast.next != null) {
//   slow = slow.next;
//   fast = fast.next!.next;
// }
// return slow;
//
// 🔹 4️⃣ Remove Nth Node from End
// ---------------------------------------------------------------
// ListNode? fast = head, slow = head;
// for (int i = 0; i < n; i++) fast = fast!.next;
// while (fast!.next != null) {
//   fast = fast.next;
//   slow = slow!.next;
// }
// slow!.next = slow.next!.next;
//
// 🔹 5️⃣ Merge Two Sorted Linked Lists
// ---------------------------------------------------------------
// ListNode? l1 = head1, l2 = head2, dummy = ListNode(0);
// ListNode? curr = dummy;
// while (l1 != null && l2 != null) {
//   if (l1.val < l2.val) { curr!.next = l1; l1 = l1.next; }
//   else { curr!.next = l2; l2 = l2.next; }
//   curr = curr.next;
// }
// curr!.next = (l1 != null) ? l1 : l2;
// return dummy.next;
//
// ===============================================================
// 📊 COMPLEXITY TABLE
// ===============================================================
// | Category          | Examples                  | Time    | Space |
// |--------------------|---------------------------|---------|--------|
// | Opposite Ends      | Pair Sum, Palindrome      | O(n)    | O(1)  |
// | Parallel Traversal | Merge Arrays / LL         | O(n+m)  | O(1)  |
// | Partition          | Move Zeroes, Dutch Flag   | O(n)    | O(1)  |
// | Fast–Slow (LL)     | Cycle, Middle, Palindrome | O(n)    | O(1)  |
// | Kth / Nth Node     | Remove Nth from End       | O(n)    | O(1)  |
//
// ===============================================================
// 🧠 PROBLEM CATEGORIES & CLASSICS
// ===============================================================
// - Pair Search → Two Sum (Sorted), Pair with Diff K
// - Triplets → 3Sum / 4Sum
// - Reverse / Palindrome → Check Palindrome, Reverse Array
// - Merge → Merge Sorted Arrays / Linked Lists
// - Partition → Dutch Flag, Move Zeroes, QuickSort Partition
// - Area / Distance → Container With Most Water
// - Cycle → Detect / Start of Cycle (LL)
// - Middle / Nth Node → Find Middle / Remove Nth from End
// - Palindrome (LL) → Check Palindrome Linked List
//
// ===============================================================
// ⚡ TWO POINTER CLUE RECOGNITION TABLE
// ===============================================================
// | Clue / Keyword           | Hint (Apply Two Pointer) |
// |---------------------------|--------------------------|
// | “Sorted Array”            | Opposite ends movement   |
// | “Pair / Triplet / Sum”    | Two-pointer inward logic |
// | “Compare both ends”       | Palindrome / mirror check|
// | “Merge / Intersection”    | Parallel traversal       |
// | “Partition / Segregate”   | Swap inward movement     |
// | “Cycle / Middle / End”    | Fast–slow technique      |
// | “Nth from end”            | Distance gap pointers    |
// | “Closest / Difference”    | Move based on comparison |
//
// ===============================================================
// ✅ FINAL TAKEAWAY
// ===============================================================
// → If the question involves:
//   • Sorted arrays
//   • Pairs / Triplets / Sums
//   • Compare both ends
//   • Merge or intersection
//   • Partition or segregation
//   • Linked list cycle or middle
//   • Distance or Nth element
//
// 💡 Immediately think: TWO POINTER TECHNIQUE
// Efficient: O(n) Time | O(1) Space
// Works in Arrays, Strings, and Linked Lists.
//
// ===============================================================
// END OF NOTES
// ===============================================================
