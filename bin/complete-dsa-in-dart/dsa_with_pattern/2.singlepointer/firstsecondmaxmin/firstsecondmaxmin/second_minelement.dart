int findSecondMin(List<int> list) {
  if (list.length < 2) return -1;

  int? min;
  int? secondMin;

  for (int num in list) {
    if (min == null || num < min) {
      // Found a new minimum
      secondMin = min;
      min = num;
    } else if (num > min && (secondMin == null || num < secondMin)) {
      // Between min and secondMin
      secondMin = num;
    }
  }

  return secondMin ?? -1;
}

void main() {
  print(findSecondMin([5, 2, 9, 1, 7]));  // 2
  print(findSecondMin([9, 9, 9]));        // -1 (no distinct second min)
  print(findSecondMin([-3, -1, -2]));     // -2
  print(findSecondMin([1]));              // -1 (only one element)
  print(findSecondMin([8, 6]));           // 8
  print(findSecondMin([3, 1, 1, 2]));     // 2
}
