/*
==============================================================
FIND ALL UNIQUE PAIRS WITH GIVEN TARGET SUM
==============================================================

Input

numbers = [1,1,1,2,2,2,3,3,3]
target = 4

Output

[
  [1,3],
  [2,2]
]

Pattern

Opposite Direction Two Pointers

Time Complexity : O(n)
Space Complexity : O(k)

==============================================================
*/

void main() {
  List<int> numbers = [1, 1, 1, 2, 2, 2, 3, 3, 3];
  int target = 4;

  List<List<int>> result = findUniquePairs(numbers, target);
  print(result);
}

List<List<int>> findUniquePairs(List<int> numbers, int target) {
  List<List<int>> result = [];

  int left = 0;
  int right = numbers.length - 1;

  while (left < right) {
    int sum = numbers[left] + numbers[right];

    if (sum == target) {
      result.add([numbers[left], numbers[right]]);

      left++;
      right--;

      while (left < right && numbers[left] == numbers[left - 1]) {
        left++;
      }

      while (left < right && numbers[right] == numbers[right + 1]) {
        right--;
      }
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return result;
}

/*
==============================================================
Dry Run

numbers = [1,1,1,2,2,2,3,3,3]
target = 4

left = 0
right = 8

1 + 3 = 4

Store

[
  [1,3]
]

Move

left++
right--

Skip duplicate 1's
Skip duplicate 3's

Now

left = 3
right = 5

2 + 2 = 4

Store

[
  [1,3],
  [2,2]
]

Move

left++
right--

Loop Ends

==============================================================
Final Output

[
  [1,3],
  [2,2]
]

==============================================================
*/