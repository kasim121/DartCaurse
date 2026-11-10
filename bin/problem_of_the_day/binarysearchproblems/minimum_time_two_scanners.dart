// ===============================================================
// FILE: minimum_time_two_scanners.dart
//
// PLATFORM  : GeeksforGeeks
// PROBLEM   : Minimum Time with 2 Scanners
//
// TOPICS    : Binary Search, Mathematics, Greedy
// PATTERN   : Binary Search on Answer
// DIFFICULTY: Easy
//
// APPROACH  : Binary Search on Minimum Time
//
// TIME      : O(log(n * min(s1, s2)))
// SPACE     : O(1)
//
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Geek has n documents that need to be scanned using
// two scanners.
//
// Scanner 1 takes s1 units of time per document.
// Scanner 2 takes s2 units of time per document.
//
// Both scanners work simultaneously.
// Each scanner processes one document at a time.
//
// Find the minimum time required to scan all n documents.
//
// EXAMPLE 1:
//
// Input  : n = 2, s1 = 2, s2 = 4
// Output : 4
//
// EXAMPLE 2:
//
// Input  : n = 2, s1 = 1, s2 = 3
// Output : 2
//
// ===============================================================

class Solution {
  int minTime(int n, int s1, int s2) {

    // Minimum possible time.
    int left = 0;

    // Maximum possible time:
    // Assign all documents to the faster scanner.
    int right = n * (s1 < s2 ? s1 : s2);

    int ans = right;

    while (left <= right) {

      int mid = left + (right - left) ~/ 2;

      // Documents scanner 1 can scan in mid time.
      int scanner1 = mid ~/ s1;

      // Documents scanner 2 can scan in mid time.
      int scanner2 = mid ~/ s2;

      int totalDocuments = scanner1 + scanner2;

      if (totalDocuments >= n) {

        // Sufficient time found.
        // Try to find a smaller time.
        ans = mid;
        right = mid - 1;

      } else {

        // Not enough time.
        // Increase the time.
        left = mid + 1;
      }
    }

    return ans;
  }
}

// ===============================================================
// TEST CASES
// ===============================================================

void main() {
  Solution solution = Solution();

  List<List<int>> tests = [
    [2, 2, 4],
    [2, 1, 3],
    [5, 2, 3],
    [3, 5, 7],
    [1, 4, 6],
  ];

  for (var test in tests) {
    int n = test[0];
    int s1 = test[1];
    int s2 = test[2];

    print("n = $n, s1 = $s1, s2 = $s2");
    print("Minimum time = ${solution.minTime(n, s1, s2)}");
    print("");
  }
}