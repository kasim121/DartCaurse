// ===============================================================
// 🔹 TWO SUM — MASTER FILE (Easy → Difficult ORDER)
// ===============================================================
//
// 🧠 LEARNING PROGRESSION (SPECIFIC AS PER INPUT & OUTPUT)
// ---------------------------------------------------------------
//
// 🟨 CASE 1a → Brute Force
//    Input  : Sorted ❌ required | Unsorted ❌ required (works on BOTH)
//    Output : INDICES
//
// 🟨 CASE 1b → Brute Force
//    Input  : Sorted ❌ required | Unsorted ❌ required (works on BOTH)
//    Output : NUMBERS
//
// 🟥 CASE 2 → HashMap
//    Input  : Unsorted ✅ required
//    Output : INDICES
//
// 🟩 CASE 3 → HashSet
//    Input  : Unsorted ✅ required
//    Output : NUMBERS
//
// 🟩 CASE 3b → Sort + Two Pointer
//    Input  : Unsorted (internally SORTED)
//    Output : NUMBERS
//
// 🟩 CASE 3c → Sort + Two Pointer + Mapping
//    Input  : Unsorted (internally SORTED)
//    Output : INDICES
//
// 🟦 CASE 4 → Two Pointer
//    Input  : Sorted ✅ required
//    Output : INDICES
//
// 🟪 CASE 5 → Two Pointer
//    Input  : Sorted ✅ required
//    Output : NUMBERS
//
// ===============================================================


// 🟨 CASE 1a — BRUTE FORCE (Return Indices)
// ---------------------------------------------------------------
// Input  : Sorted OR Unsorted
// Input  : nums = [7, 11, 2, 15], target = 9
// Output : [0, 2] → indices (7 + 2)
//
// Input  : nums = [2, 7, 11, 15], target = 9
// Output : [0, 1] → indices (2 + 7)
//
// Time   : O(n²)
// Space  : O(1)
List<int> twoSumBruteForceIndices(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [i, j];
      }
    }
  }
  return [];
}


// 🟨 CASE 1b — BRUTE FORCE (Return Numbers)
// ---------------------------------------------------------------
// Input  : Sorted OR Unsorted
// Input  : nums = [7, 11, 2, 15], target = 9
// Output : [7, 2] → numbers
//
// Input  : nums = [2, 7, 11, 15], target = 9
// Output : [2, 7] → numbers
//
// Time   : O(n²)
// Space  : O(1)
List<int> twoSumBruteForceNumbers(List<int> nums, int target) {
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        return [nums[i], nums[j]];
      }
    }
  }
  return [];
}


// 🟥 CASE 2 — HASHMAP (Return Indices)
// ---------------------------------------------------------------
// Input  : Unsorted ONLY
// Input  : nums = [7, 11, 2, 15], target = 9
// Output : [0, 2] → indices
//
// Time   : O(n)
// Space  : O(n)
List<int> twoSumUnsortedReturnIndices(List<int> nums, int target) {
  Map<int, int> map = {};

  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];
    if (map.containsKey(complement)) {
      return [map[complement]!, i];
    }
    map[nums[i]] = i;
  }
  return [];
}


// 🟩 CASE 3 — HASHSET (Return Numbers)
// ---------------------------------------------------------------
// Input  : Unsorted ONLY
// Input  : nums = [7, 11, 2, 15], target = 9
// Output : [7, 2] → numbers
//
// Time   : O(n)
// Space  : O(n)
List<int> twoSumUnsortedReturnNumbersSet(List<int> nums, int target) {
  Set<int> seen = {};
  for (int num in nums) {
    int complement = target - num;
    if (seen.contains(complement)) {
      return [complement, num];
    }
    seen.add(num);
  }
  return [];
}


// 🟩 CASE 3b — SORT + TWO POINTER (Return Numbers)
// ---------------------------------------------------------------
// Input  : Unsorted
// Input  : nums = [7, 11, 2, 15], target = 9
// Sorted : [2, 7, 11, 15]
// Output : [2, 7] → numbers
//
// Time   : O(n log n)
// Space  : O(1)
List<int> twoSumUnsortedReturnNumbersTwoPointer(List<int> nums, int target) {
  nums.sort();
  int left = 0, right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];
    if (sum == target) return [nums[left], nums[right]];
    if (sum < target) {
      left++;
    } else {
      right--;
    }
  }
  return [];
}


// 🟩 CASE 3c — SORT + TWO POINTER + INDEX MAPPING
// ---------------------------------------------------------------
// Input  : Unsorted
// Input  : nums = [7, 11, 2, 15], target = 9
// Mapped : [(2,2), (7,0), (11,1), (15,3)]
// Output : [0, 2] → original indices
//
// Time   : O(n log n)
// Space  : O(n)
List<int> twoSumUnsortedReturnIndicesTwoPointer(List<int> nums, int target) {
  List<MapEntry<int, int>> indexedNums = [];

  for (int i = 0; i < nums.length; i++) {
    indexedNums.add(MapEntry(nums[i], i));
  }

  indexedNums.sort((a, b) => a.key.compareTo(b.key));

  int left = 0, right = indexedNums.length - 1;

  while (left < right) {
    int sum = indexedNums[left].key + indexedNums[right].key;
    if (sum == target) {
      return [indexedNums[left].value, indexedNums[right].value];
    }
    if (sum < target) {
      left++;
    } else {
      right--;
    }
  }
  return [];
}


// 🟦 CASE 4 — TWO POINTER (Return Indices)
// ---------------------------------------------------------------
// Input  : Sorted ONLY
// Input  : nums = [2, 7, 11, 15], target = 9
// Output : [0, 1] → indices
//
// Time   : O(n)
// Space  : O(1)
List<int> twoSumSortedReturnIndices(List<int> nums, int target) {
  int left = 0, right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];
    if (sum == target) return [left, right];
    if (sum < target) {
      left++;
    } else {
      right--;
    }
  }
  return [];
}


// 🟪 CASE 5 — TWO POINTER (Return Numbers)
// ---------------------------------------------------------------
// Input  : Sorted ONLY
// Input  : nums = [2, 7, 11, 15], target = 9
// Output : [2, 7] → numbers
//
// Time   : O(n)
// Space  : O(1)
List<int> twoSumSortedReturnNumbers(List<int> nums, int target) {
  int left = 0, right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];
    if (sum == target) return [nums[left], nums[right]];
    if (sum < target) {
      left++;
    } else {
      right--;
    }
  }
  return [];
}


// ===============================================================
// 🧪 TEST DRIVER
// ===============================================================
void main() {
  List<int> unsorted = [7, 11, 2, 15];
  List<int> sorted = [2, 7, 11, 15];
  int target = 9;

  print(twoSumBruteForceIndices(unsorted, target));
  print(twoSumBruteForceNumbers(unsorted, target));
  print(twoSumUnsortedReturnIndices(unsorted, target));
  print(twoSumUnsortedReturnNumbersSet(unsorted, target));
  print(twoSumUnsortedReturnNumbersTwoPointer([...unsorted], target));
  print(twoSumUnsortedReturnIndicesTwoPointer([...unsorted], target));
  print(twoSumSortedReturnIndices(sorted, target));
  print(twoSumSortedReturnNumbers(sorted, target));
}
