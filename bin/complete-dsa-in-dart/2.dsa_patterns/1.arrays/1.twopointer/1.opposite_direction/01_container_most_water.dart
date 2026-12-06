
// // ===============================================================
// // FILE: container_with_most_water.dart
// // PLATFORM: LeetCode 11
// // TOPIC: Arrays, Two Pointers
// // DIFFICULTY: Medium
// //
// // APPROACH:
// // 1. Brute Force (Nested Loops)
// // 2. Two Pointers (Optimal)
// //
// // Input  : [1, 8, 6, 2, 5, 4, 8, 3, 7]
// // Output : 49
// //
// // Input  : [1, 1]
// // Output : 1
// // ===============================================================

// void main() {
//   List<int> height = [1, 8, 6, 2, 5, 4, 8, 3, 7];

//   // Approach 1: Brute Force
//   var bruteForceResult = maxAreaBruteForce(height);

//   // Approach 2: Two Pointers
//   var twoPointerResult = maxArea(height);

//   print("Input              : $height");
//   print("Brute Force Output : $bruteForceResult");
//   print("Two Pointer Output: $twoPointerResult");
// }

// // ===============================================================
// // APPROACH 1: BRUTE FORCE
// // TIME COMPLEXITY: O(n²)
// // SPACE COMPLEXITY: O(1)
// //
// // Check every possible pair of bars.
// // ===============================================================

// int maxAreaBruteForce(List<int> height) {

//   int maxWater = 0;

//   int n = height.length;

//   for (int i = 0; i < n - 1; i++) {

//     for (int j = i + 1; j < n; j++) {

//       int width = j - i;

//       // Using Math function

//       int minHeight = min(height[i], height[j]);

//       // Manual approach

//       // int minHeight =

//       //     height[i] < height[j] ? height[i] : height[j];

//       int area = width * minHeight;

//       // Using Math function

//       maxWater = max(maxWater, area);

//       // Manual approach

//       // if (area > maxWater) {

//       //   maxWater = area;

//       // }

//     }

//   }

//   return maxWater;

// }

// // ===============================================================
// // APPROACH 2: TWO POINTERS (OPTIMAL)
// // TIME COMPLEXITY: O(n)
// // SPACE COMPLEXITY: O(1)
// //
// // Start from both ends.
// // Move the pointer with the smaller height inward.
// // ===============================================================



// int maxAreaTwoPointers(List<int> height) {
//   int maxWater = 0;

//   int left = 0;
//   int right = height.length - 1;

//   while (left < right) {
//     int width = right - left;

//     // Using Math function
//     int minHeight = min(height[left], height[right]);

//     // Manual approach
//     // int minHeight = height[left] < height[right]
//     //     ? height[left]
//     //     : height[right];

//     int area = width * minHeight;

//     // Using Math function
//     maxWater = max(maxWater, area);

//     // Manual approach
//     // if (area > maxWater) {
//     //   maxWater = area;
//     // }

//     // Move the pointer with smaller height
//     if (height[left] < height[right]) {
//       left++;
//     } else {
//       right--;
//     }
//   }

//   return maxWater;
// }

// // ===============================================================
// // EXPECTED OUTPUT:
// //
// // Input              : [1, 8, 6, 2, 5, 4, 8, 3, 7]
// // Brute Force Output : 49
// // Two Pointer Output: 49
// //
// // Both approaches produce the same result.
// // ===============================================================
