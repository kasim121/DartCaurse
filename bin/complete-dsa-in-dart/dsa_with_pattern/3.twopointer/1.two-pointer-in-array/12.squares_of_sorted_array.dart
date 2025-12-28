/*
====================================================
📘 QUESTION: Sorted Squares of a Sorted Array
====================================================

Given an integer array nums sorted in non-decreasing order,
return an array of the squares of each number, also sorted
in non-decreasing order.

====================================================
🧠 APPROACH COMPARISON (COMPLEXITY WISE)
====================================================

Approach        | Time Complexity | Space Complexity | Verdict
---------------------------------------------------------------
Brute Force     | O(n log n)      | O(n)             | ❌ Not optimal
Merge Style     | O(n)            | O(n)             | ✅ Good
Two Pointer     | O(n)            | O(n)             | ⭐ BEST

====================================================
*/

/////////////////////////////////////////////////////
// 🟥 APPROACH 1: BRUTE FORCE
/////////////////////////////////////////////////////
/*
PSEUDO CODE:
START
create empty result array
FOR each element in nums
    square the element
    add it to result
END FOR
sort the result array
return result
END

REMEMBER:
square everything → sort
*/

List<int> sortedSquaresBruteForce(List<int> nums) {
  List<int> result = [];
  for (int num in nums) {
    result.add(num * num);
  }
  result.sort();
  return result;
}

/////////////////////////////////////////////////////
// 🟨 APPROACH 2: MERGE SORT STYLE
/////////////////////////////////////////////////////
/*
PSEUDO CODE:
START
create empty arrays:
    squaredNegatives
    squaredPositives

FOR each element in nums
    IF element < 0
        add square to squaredNegatives
    ELSE
        add square to squaredPositives
END FOR

reverse squaredNegatives
merge squaredNegatives and squaredPositives
return merged array
END

REMEMBER:
negatives→square→reverse
positives→square
then merge
*/

List<int> reverseArray(List<int> nums) {
  int startIndex = 0;
  int endIndex = nums.length - 1;
  while (startIndex < endIndex) {
    int temp = nums[startIndex];
    nums[startIndex] = nums[endIndex];
    nums[endIndex] = temp;
    startIndex++;
    endIndex--;
  }
  return nums;
}

List<int> mergeSortedArrays(List<int> firstArray, List<int> secondArray) {
  int indexFirst = 0;
  int indexSecond = 0;
  List<int> mergedResult = [];

  while (indexFirst < firstArray.length &&
      indexSecond < secondArray.length) {
    if (firstArray[indexFirst] <= secondArray[indexSecond]) {
      mergedResult.add(firstArray[indexFirst]);
      indexFirst++;
    } else {
      mergedResult.add(secondArray[indexSecond]);
      indexSecond++;
    }
  }

  while (indexFirst < firstArray.length) {
    mergedResult.add(firstArray[indexFirst]);
    indexFirst++;
  }

  while (indexSecond < secondArray.length) {
    mergedResult.add(secondArray[indexSecond]);
    indexSecond++;
  }

  return mergedResult;
}

List<int> sortedSquaresMergeStyle(List<int> nums) {
  List<int> squaredNegatives = [];
  List<int> squaredPositives = [];

  for (int value in nums) {
    if (value < 0) {
      squaredNegatives.add(value * value);
    } else {
      squaredPositives.add(value * value);
    }
  }

  reverseArray(squaredNegatives);
  return mergeSortedArrays(squaredNegatives, squaredPositives);
}

/////////////////////////////////////////////////////
// 🟩 APPROACH 3: TWO POINTER (BEST / OPTIMAL)
/////////////////////////////////////////////////////
/*
PSEUDO CODE:
START
n = length of nums
create result array of size n
left = 0
right = n - 1
pos = n - 1

WHILE left <= right
    leftSquare = nums[left] * nums[left]
    rightSquare = nums[right] * nums[right]

    IF leftSquare > rightSquare
        result[pos] = leftSquare
        left++
    ELSE
        result[pos] = rightSquare
        right--
    END IF

    pos--
END WHILE

return result
END

REMEMBER:
compare ends → place bigger square at end → move pointer
*/

List<int> sortedSquaresTwoPointer(List<int> nums) {
  int n = nums.length;
  List<int> result = List.filled(n, 0);

  int left = 0;
  int right = n - 1;
  int pos = n - 1;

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

/////////////////////////////////////////////////////
// ▶️ MAIN FUNCTION (TEST CASES)
/////////////////////////////////////////////////////

void main() {
  List<List<int>> testCases = [
    [-4, -1, 0, 3, 10],
    [-7, -3, -1],
    [1, 2, 3, 4],
    [0, 0, 0],
    [-2, -2, 0, 2, 2],
    []
  ];

  for (var nums in testCases) {
    print('Input:            $nums');
    print('Brute Force:      ${sortedSquaresBruteForce(nums)}');
    print('Merge Style:      ${sortedSquaresMergeStyle(nums)}');
    print('Two Pointer BEST: ${sortedSquaresTwoPointer(nums)}');
    print('------------------------------------------');
  }
}
