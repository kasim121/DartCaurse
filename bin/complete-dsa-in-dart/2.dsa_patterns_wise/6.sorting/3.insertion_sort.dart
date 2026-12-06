// ===============================================================
// FILE: selection_sort.dart
// TOPIC: Arrays, Sorting
// ALGORITHM: Selection Sort
// DIFFICULTY: Easy
// ===============================================================
//
// PROBLEM STATEMENT:
// Sort an array in ascending order using Selection Sort.
//
// Input:  [64, 25, 12, 22, 11]
// Output: [11, 12, 22, 25, 64]
//
// ===============================================================


// ---------------------------------------------------------------
// 1. BASIC SELECTION SORT
// ---------------------------------------------------------------
//
// Logic:
// 1. Assume the current index has the minimum value.
// 2. Find the actual minimum element in the remaining array.
// 3. Swap the minimum element with the current element.
// 4. Repeat until the array is sorted.
//
// ---------------------------------------------------------------

List<int> selectionSortBasic(List<int> nums) {
  List<int> arr = List.from(nums);

  for (int i = 0; i < arr.length - 1; i++) {
    int minIndex = i;

    for (int j = i + 1; j < arr.length; j++) {
      if (arr[j] < arr[minIndex]) {
        minIndex = j;
      }
    }

    // Swap
    int temp = arr[i];
    arr[i] = arr[minIndex];
    arr[minIndex] = temp;
  }

  return arr;
}


// ---------------------------------------------------------------
// 2. OPTIMIZED SELECTION SORT
// ---------------------------------------------------------------
//
// Optimization:
// Avoid unnecessary swapping when the minimum element
// is already at the current position.
//
// ---------------------------------------------------------------

List<int> selectionSortOptimized(List<int> nums) {
  List<int> arr = List.from(nums);

  for (int i = 0; i < arr.length - 1; i++) {
    int minIndex = i;

    for (int j = i + 1; j < arr.length; j++) {
      if (arr[j] < arr[minIndex]) {
        minIndex = j;
      }
    }

    // Swap only if required
    if (minIndex != i) {
      int temp = arr[i];
      arr[i] = arr[minIndex];
      arr[minIndex] = temp;
    }
  }

  return arr;
}


// ---------------------------------------------------------------
// 3. MAIN METHOD
// ---------------------------------------------------------------

void main() {
  List<int> nums = [64, 25, 12, 22, 11];

  print("Original Array: $nums");

  List<int> basicResult = selectionSortBasic(nums);
  print("Basic Selection Sort: $basicResult");

  List<int> optimizedResult = selectionSortOptimized(nums);
  print("Optimized Selection Sort: $optimizedResult");
}
