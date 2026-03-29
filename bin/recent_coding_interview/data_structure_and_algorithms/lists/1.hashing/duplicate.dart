// File: contains_duplicate.dart

// PATTERN: Hashing (Seen Elements)
// ORDER:
// 1. Brute Force
// 2. Sorting (Better)
// 3. Hashing (Optimal)

void main() {
  List<int> nums1 = [1, 2, 3, 4];
  List<int> nums2 = [1, 2, 3, 1];

  print("1. Brute Force:");
  print(checkDuplicateBruteForce(nums1)); // true
  print(checkDuplicateBruteForce(nums2)); // false

  print("\n2. Sorting:");
  print(checkDuplicateSorting(nums1)); // true
  print(checkDuplicateSorting(nums2)); // false

  print("\n3. Hashing (Optimal):");
  print(checkDuplicateOptimized(nums1)); // true
  print(checkDuplicateOptimized(nums2)); // false
}

// ----------------------------------------------------------------------
// 1️⃣ BRUTE FORCE (Baseline)
// Pattern: Nested Loop / Pair Comparison
// Time: O(n²), Space: O(1)
// ----------------------------------------------------------------------
bool checkDuplicateBruteForce(List<int> nums) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] == nums[j]) {
        return false;
      }
    }
  }
  return true;
}

// ----------------------------------------------------------------------
// 2️⃣ SORTING (Better)
// Pattern: Sorting + Adjacent Check
// Time: O(n log n), Space: O(1)
// ----------------------------------------------------------------------
bool checkDuplicateSorting(List<int> nums) {
  List<int> arr = List.from(nums); // avoid modifying original
  arr.sort();

  for (int i = 1; i < arr.length; i++) {
    if (arr[i] == arr[i - 1]) {
      return false;
    }
  }

  return true;
}

// ----------------------------------------------------------------------
// 3️⃣ HASHING (Optimal) ⭐
// Pattern: Hashing (Set / Seen Elements)
// Time: O(n), Space: O(n)
// ----------------------------------------------------------------------
bool checkDuplicateOptimized(List<int> nums) {
  Set<int> seen = {};

  for (int num in nums) {
    if (seen.contains(num)) {
      return false;
    }
    seen.add(num);
  }

  return true;
}