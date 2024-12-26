void main() {
  List<int> numbers = [2, 7, 1, 5, 7, 2, 3, 1];
  List<int> uniqueNumbers = displayDuplicates(numbers);
  print('Unique numbers: $uniqueNumbers'); // Output: Unique numbers: [2,
}

List<int> displayDuplicates(List<int> nums) {
  List<int> uniqueItemsList = [];
  List<int> duplicateItemList = [];
  for (int i = 0; i < nums.length; i++) {
    if (!uniqueItemsList.contains(nums[i])) {
      // uniqueItemsList = [] and checking  value if two is already there or not 2, contains method will give false
      //uniqueItemsList.contains(nums[i] = false
      // (!uniqueItemsList.contains(nums[i]) this (!false) will inverted to true
      // and then if condition execute and it will add uniqueItemsList = [2]
      uniqueItemsList.add(nums[i]);
    } else {
      duplicateItemList.add(nums[i]);
    }
  }
  return duplicateItemList;
}
