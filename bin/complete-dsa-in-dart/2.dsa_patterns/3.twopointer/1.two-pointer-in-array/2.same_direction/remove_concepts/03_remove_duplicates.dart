// ===============================================================
// 🔹 Remove Duplicates from Sorted Array — Easy
//     SAME DIRECTION two pointer  (not opposite)
// ===============================================================
//
// Variable names
//
//   OPPOSITE direction :  left / right     or  start / end
//                         one at 0, one at n-1, move toward center
//
//   SAME direction     :  slow / fast      ← most used in interviews
//                      or  read / write    ← same idea, clearer for in-place
//
//   slow  = keeps the last unique value  (moves only when we keep a number)
//   fast  = scans every index            (always moves +1)
//   both start at the left and go → →
//
// Do NOT use left / right here. Those are for opposite direction.
//
// ===============================================================
//
// Input  : [1, 1, 2]
// Output : k = 2 , nums = [1, 2]
//
// Input  : [0, 0, 1, 1, 1, 2, 2, 3, 4]
// Output : k = 5 , nums = [0, 1, 2, 3, 4]
// ===============================================================

void main() {
  List<int> nums = [0, 0, 1, 1, 1, 2, 2, 3, 4];

  print("Input  : $nums");

  List<int> a = [...nums];
  List<int> b = [...nums];
  int k0 = removeDuplicatesBrute(a);
  int k1 = removeDuplicates(b);

  print("brute extra array : k = $k0 , nums = ${a.sublist(0, k0)}");
  print("slow/fast         : k = $k1 , nums = ${b.sublist(0, k1)}");
}

// ===============================================================
// BRUTE FORCE — extra array
// Time O(n)   Space O(n)
// Interview: mention this first. Problem wants IN-PLACE, so extra
// array is not the final answer. Then use slow / fast, O(1) extra.
// ===============================================================
//
// Copy each new value into a new list, then copy back to nums.
//
// TRACE  [0, 0, 1, 1, 1, 2, 2, 3, 4]
//   unique = [0, 1, 2, 3, 4]
//   copy back, k = 5
//
// ===============================================================

int removeDuplicatesBrute(List<int> nums) {
  if (nums.isEmpty) {
    return 0;
  }

  List<int> unique = [nums[0]];

  for (int i = 1; i < nums.length; i++) {
    if (nums[i] != unique.last) {
      unique.add(nums[i]);
    }
  }

  for (int i = 0; i < unique.length; i++) {
    nums[i] = unique[i];
  }

  return unique.length;
}

// Interview version — slow / fast
// Example used in comments: nums = [0, 0, 1, 1, 1, 2, 2, 3, 4]
int removeDuplicates(List<int> nums) {
  if (nums.isEmpty) {
    return 0;
  }

  int slow = 0;
  // slow = 0, last unique = nums[0] = 0
  // array: [0, 0, 1, 1, 1, 2, 2, 3, 4]

  for (int fast = 1; fast < nums.length; fast++) {
    // fast=1 nums[1]=0 == nums[slow]=0  → skip
    // fast=2 nums[2]=1 != nums[slow]=0  → keep 1
    // fast=3 nums[3]=1 == nums[slow]=1  → skip
    // fast=4 nums[4]=1 == nums[slow]=1  → skip
    // fast=5 nums[5]=2 != nums[slow]=1  → keep 2
    // fast=6 nums[6]=2 == nums[slow]=2  → skip
    // fast=7 nums[7]=3 != nums[slow]=2  → keep 3
    // fast=8 nums[8]=4 != nums[slow]=3  → keep 4

    if (nums[fast] != nums[slow]) {
      slow++;
      // fast=2 slow becomes 1
      // fast=5 slow becomes 2
      // fast=7 slow becomes 3
      // fast=8 slow becomes 4

      nums[slow] = nums[fast];
      // fast=2 write 1 → [0, 1, 1, 1, 1, 2, 2, 3, 4]
      // fast=5 write 2 → [0, 1, 2, 1, 1, 2, 2, 3, 4]
      // fast=7 write 3 → [0, 1, 2, 3, 1, 2, 2, 3, 4]
      // fast=8 write 4 → [0, 1, 2, 3, 4, 2, 2, 3, 4]
    }
  }

  return slow + 1;
  // slow = 4  →  k = 5  →  unique prefix [0, 1, 2, 3, 4]
}
