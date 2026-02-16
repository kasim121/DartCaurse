// File: remove_all_zeros_left_and_right.dart
//
// PROBLEM:
// Move all zeros to LEFT or RIGHT of the list.
//
// Example:
// Input:  [0,1,0,3,12]
// Output LEFT:  [0,0,1,3,12]
// Output RIGHT: [1,3,12,0,0]

void main() {
  List<int> nums = [0, 1, 0, 3, 12];

  //print("Move Zeros Left : ${moveZerosLeft(nums)}");
  print("Move Zeros Right: ${moveZerosRight(nums)}");
}

// --------------------------------------------------------------
// Move all zeros to RIGHT
// Time Complexity: O(n)
// --------------------------------------------------------------
List<int> moveZerosRight(List<int> nums) {
  List<int> nonZero = [];
  int zeroCount = 0;

  // Behind-the-scenes:
  // [0,1,0,3,12]
  // nonZero = [1,3,12], zeroCount = 2
  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      nonZero.add(n);
    }
  }

  // Add zeros at end
  for (int i = 0; i < zeroCount; i++) {
    nonZero.add(0);
  }

  return nonZero;
}

// --------------------------------------------------------------
// Move all zeros to LEFT
// Time Complexity: O(n)
// --------------------------------------------------------------
// List<int> moveZerosLeft(List<int> nums) {
//   List<int> nonZero = [];
//   int zeroCount = 0;

//   for (int n in nums) {
//     if (n == 0) {
//       zeroCount++;
//     } else {
//       nonZero.add(n);
//     }
//   }

//   // Create result: zeros first + non-zero
//   List<int> result = [];

//   // Add zeros to front
//   for (int i = 0; i < zeroCount; i++) {
//     result.add(0);
//   }

//   // Add non-zero values
//   result.addAll(nonZero);

//   return result;
// }
