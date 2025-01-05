void main() {
  List<int> nums1 = [12, 35, 1, 10, 34, 1];

  var res = secondLargest(nums1);
  print(res);
}

int secondLargest(List<int> nums) {
  if (nums.length < 2) {
    return -1;
  }

  int? firstLargest;
  int? secondLargest;

  for (int num in nums) {
    if (firstLargest == null || num > firstLargest) {
      secondLargest = firstLargest;
      firstLargest = num;
    } else if (secondLargest == null ||
        (num > secondLargest && num != firstLargest)) {
      secondLargest = num;
    }
  }

  return secondLargest ?? -1;
}
