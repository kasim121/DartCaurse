// ===============================================================
// 🔹 TWO SUM — MASTER FILE (Easy → Difficult ORDER)
// ===============================================================
//
// 🧠 LEARNING PROGRESSION
// ---------------------------------------------------------------
// 🟨 CASE 1a → Brute Force (Return Index Pair)
// 🟨 CASE 1b → Brute Force (Return Number Pair)
// 🟥 CASE 2 → HashMap (Unsorted + Return Indices)
// 🟩 CASE 3 → HashSet (Unsorted + Return Numbers)
// 🟩 CASE 3b → Sort + Two Pointer (Unsorted + Return Numbers)
// 🟩 CASE 3c → Sort + Two Pointer (Unsorted + Return Indices)
// 🟦 CASE 4 → Two Pointer (Sorted + Return Indices)
// 🟪 CASE 5 → Two Pointer (Sorted + Return Numbers)
//
// ===============================================================
// 💡 QUICK RECALL CHEATSHEET
// ---------------------------------------------------------------
// 🟨 Brute Force → Try all pairs (O(n²))
// 🟥 HashMap → Unsorted, find complement using num→index (O(n))
// 🟩 HashSet → Unsorted, find complement using Set (O(n))
// 🟩 Sort + Two Pointer → Unsorted, but numbers matter or map back indices (O(n log n))
// 🟦 Two Pointer → Sorted, move inward to find indices (O(n))
// 🟪 Two Pointer → Sorted, move inward to return numbers (O(n))
// ===============================================================


// 🟨 CASE 1a — BRUTE FORCE (Return Index Pair)
// ---------------------------------------------------------------
// Pattern: Comparison / Nested Loop
// Works for sorted or unsorted arrays.
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   Output → [0, 2]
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


// 🟨 CASE 1b — BRUTE FORCE (Return Number Pair)
// ---------------------------------------------------------------
// Pattern: Comparison / Nested Loop
// Same logic, but returns the actual numbers.
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   Output → [7, 2]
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


// 🟥 CASE 2 — UNSORTED ARRAY → RETURN INDICES
// ---------------------------------------------------------------
// Pattern: Hashing (Map) //SAPCE ISSUE
// Store num→index, check if complement exists
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   Output → [0, 2]
List<int> twoSumUnsortedReturnIndices(List<int> nums, int target) {
  // Step 1️⃣: Create an empty map (value → index)
  Map<int, int> map = {};

  // Step 2️⃣: Loop through each element
  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];  // find what number we need

    // Step 3️⃣: Check if we already have the needed number
    if (map.containsKey(complement)) {
      return [map[complement]!, i];  // return both indices// exclamation mark in dart ! => I am usre that value is not null, if null then it will give an error at runtime
    }

    // Step 4️⃣: Otherwise, remember current number
    map[nums[i]] = i;
  }

  // Step 5️⃣: If no pair found
  return [];
}


// 🟩 CASE 3 — UNSORTED ARRAY → RETURN NUMBERS
// ---------------------------------------------------------------
// Pattern: Hashing (Set)
// Return number pair (not indices)
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   Output → [7, 2]
List<int> twoSumUnsortedReturnNumbersSet(List<int> nums, int target) {
  Set<int> seen = {};
  for (int num in nums) {
    int complement = target - num;
    if (seen.contains(complement)) {
      return [complement, num]; // ✅ return numbers
    }
    seen.add(num);
  }
  return [];
}


// 🟩 CASE 3b — UNSORTED ARRAY → RETURN NUMBERS (Sort + Two Pointer)
// ---------------------------------------------------------------
// Pattern: Hybrid → Sorting + Two Pointer
// Use this only when returning numbers (not indices).
// Sorting changes element order, so original indices are lost.
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   After sorting → [2, 7, 11, 15]
//   Output → [2, 7]
List<int> twoSumUnsortedReturnNumbersTwoPointer(List<int> nums, int target) {
  nums.sort(); // Sorting is fine if returning only numbers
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


// 🟩 CASE 3c — UNSORTED ARRAY → RETURN INDICES (Sort + Two Pointer)
// ---------------------------------------------------------------
// Pattern: Hybrid → Sorting + Index Mapping + Two Pointer
// Works for unsorted arrays while preserving original indices.
//
// Example Input:
//   nums = [7, 11, 2, 15], target = 9
//   After sorting with indices → [(2,2), (7,0), (11,1), (15,3)]
//   Output → [0, 2]
List<int> twoSumUnsortedReturnIndicesTwoPointer(List<int> nums, int target) {
  List<MapEntry<int, int>> indexedNums = [];
  for (int i = 0; i < nums.length; i++) {
    indexedNums.add(MapEntry(nums[i], i));
  }

  indexedNums.sort((a, b) => a.key.compareTo(b.key)); // sort by value

  int left = 0, right = indexedNums.length - 1;
  while (left < right) {
    int sum = indexedNums[left].key + indexedNums[right].key;
    if (sum == target) {
      return [indexedNums[left].value, indexedNums[right].value]; // ✅ indices
    }
    if (sum < target) {
      left++;
    } else {
      right--;
    }
  }
  return [];
}


// 🟦 CASE 4 — SORTED ARRAY → RETURN INDICES
// ---------------------------------------------------------------
// Pattern: Two Pointer
// Move inward to find matching pair
//
// Example Input:
//   nums = [2, 7, 11, 15], target = 9
//   Output → [0, 1]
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


// 🟪 CASE 5 — SORTED ARRAY → RETURN NUMBERS
// ---------------------------------------------------------------
// Pattern: Two Pointer
// Same as above, but return the actual numbers
//
// Example Input:
//   nums = [2, 7, 11, 15], target = 9
//   Output → [2, 7]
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
// 🧪 TEST CASES
// ===============================================================
void main() {
  List<int> unsorted = [7, 11, 2, 15];
  List<int> sorted = [2, 7, 11, 15];
  int target = 9;

  print('🟨 CASE 1a — Brute Force (Return Indices)');
  print(twoSumBruteForceIndices(unsorted, target)); // [0, 2]

  print('\n🟨 CASE 1b — Brute Force (Return Numbers)');
  print(twoSumBruteForceNumbers(unsorted, target)); // [7, 2]

  print('\n🟥 CASE 2 — Unsorted → Return Indices');
  print(twoSumUnsortedReturnIndices(unsorted, target)); // [0, 2]

  print('\n🟩 CASE 3 — Unsorted → Return Numbers (Set)');
  print(twoSumUnsortedReturnNumbersSet(unsorted, target)); // [7, 2]

  print('\n🟩 CASE 3b — Unsorted → Return Numbers (Sort + Two Pointer)');
  print(twoSumUnsortedReturnNumbersTwoPointer([...unsorted], target)); // [2, 7]

  print('\n🟩 CASE 3c — Unsorted → Return Indices (Sort + Two Pointer)');
  print(twoSumUnsortedReturnIndicesTwoPointer([...unsorted], target)); // [0, 2]

  print('\n🟦 CASE 4 — Sorted → Return Indices');
  print(twoSumSortedReturnIndices(sorted, target)); // [0, 1]

  print('\n🟪 CASE 5 — Sorted → Return Numbers');
  print(twoSumSortedReturnNumbers(sorted, target)); // [2, 7]
}


/*
=================================================================
🧠 INTERVIEW SUMMARY — TWO SUM (EASY → HARD)
=================================================================

| Level | Case | Array Type | Return | Pattern | Time | Space | Example |
|--------|------|-------------|---------|----------|--------|--------|----------|
| 🟨 1a | Any | Indices | Nested Loop | O(n²) | O(1) | [7,11,2,15],9→[0,2] |
| 🟨 1b | Any | Numbers | Nested Loop | O(n²) | O(1) | [7,11,2,15],9→[7,2] |
| 🟥 2 | Unsorted | Indices | HashMap | O(n) | O(n) | [7,11,2,15],9→[0,2] |
| 🟩 3 | Unsorted | Numbers | HashSet | O(n) | O(n) | [7,11,2,15],9→[7,2] |
| 🟩 3b | Unsorted | Numbers | Sort+TwoPtr | O(n log n) | O(1) | [7,11,2,15],9→[2,7] |
| 🟩 3c | Unsorted | Indices | Sort+TwoPtr+Mapping | O(n log n) | O(n) | [7,11,2,15],9→[0,2] |
| 🟦 4 | Sorted | Indices | Two Pointer | O(n) | O(1) | [2,7,11,15],9→[0,1] |
| 🟪 5 | Sorted | Numbers | Two Pointer | O(n) | O(1) | [2,7,11,15],9→[2,7] |

=================================================================
🧩 EDGE CASES
=================================================================
| Case                    | Input                  | Output        | Approach |
|--------------------------|------------------------|----------------|------------|
| Normal Unsorted          | [7,11,2,15], 9         | [0,2]          | Hashing   |
| Sorted Array             | [2,7,11,15], 9         | [0,1]/[2,7]    | TwoPtr    |
| No Pair Found            | [1,2,3,4], 10          | []             | All       |
| Negative Numbers         | [-2,7,4,-3,1], 4       | [-3,7]         | Hashing   |
| All Same Numbers         | [5,5,5,5], 10          | [0,1]/[5,5]    | All       |
| Empty List               | [], 5                  | []             | All       |
| One Element              | [5], 5                 | []             | All       |
| Duplicates Present       | [3,3,2,4], 6           | [0,1]/[3,3]    | All       |

=================================================================
💬 INTERVIEW TIP
=================================================================
“If the array is unsorted and I need indices → use HashMap (num→index).
If it’s unsorted but only numbers matter → use HashSet or sort + two pointers.
If the array is unsorted but indices are required → use sort + index mapping.
If the array is sorted → always prefer the Two Pointer technique for O(n).”
=================================================================
*/
