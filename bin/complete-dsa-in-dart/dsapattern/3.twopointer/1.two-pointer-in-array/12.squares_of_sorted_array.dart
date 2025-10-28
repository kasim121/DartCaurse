import 'dart:io';

// ========================
// 🔹 MERGE SORT STYLE
// ========================
List<int> sortedSquaresMerge(List<int> nums) {
  List<int> negatives = [];
  List<int> nonNegatives = [];

  // Step 1: Separate negative and non-negative parts
  for (int num in nums) {
    if (num < 0) {
      negatives.add(num * num);
    } else {
      nonNegatives.add(num * num);
    }
  }

  // Step 2: Reverse negatives (because squaring reverses order)
  negatives = negatives.reversed.toList();

  // Step 3: Merge both sorted lists
  return _mergeSortedArrays(negatives, nonNegatives);
}

// Helper merge function
List<int> _mergeSortedArrays(List<int> a, List<int> b) {
  int i = 0, j = 0;
  List<int> merged = [];

  while (i < a.length && j < b.length) {
    if (a[i] < b[j]) {
      merged.add(a[i]);
      i++;
    } else {
      merged.add(b[j]);
      j++;
    }
  }

  // Add remaining elements
  while (i < a.length) {
    merged.add(a[i++]);
  }
  while (j < b.length) {
    merged.add(b[j++]);
  }

  return merged;
}

// ========================
// 🔹 TWO POINTER STYLE (LeetCode-style solution)
// ========================
List<int> sortedSquaresTwoPointer(List<int> nums) {
  int n = nums.length;
  List<int> result = List.filled(n, 0);
  int left = 0;
  int right = n - 1;
  int pos = n - 1; // Fill from the end

  while (left <= right) {
    int leftSquare = nums[left] * nums[left];
    int rightSquare = nums[right] * nums[right];

    if (leftSquare > rightSquare) {
      result[pos] = leftSquare;
      left++;
    } else {
      result[pos] = rightSquare;
      right--;
    }
    pos--;
  }

  return result;
}

// ========================
// 🔹 MAIN FUNCTION
// ========================
void main() {
  print('Enter numbers separated by spaces (example: -4 -1 0 3 10):');
  List<int> nums =
      stdin.readLineSync()!.split(' ').map((e) => int.parse(e)).toList();

  print('\n🔸 Input: $nums');

  // Using Merge Sort Style
  List<int> mergeResult = sortedSquaresMerge(nums);
  print('\n🔹 Using Merge Sort Style:');
  print(mergeResult);

  // Using Two Pointer Style
  List<int> twoPointerResult = sortedSquaresTwoPointer(nums);
  print('\n🔹 Using Two Pointer Style (LeetCode preferred):');
  print(twoPointerResult);
}
