void main() {
  List<int> nums = [0, 0, 1, 1, 0];
  var res = segregationFun(nums);
  print(res);
}

List<int> segregationFun(List<int> nums) {
  int left = 0;
  int right = nums.length - 1;
  while (left < right) {
    if (nums[left] == 0) {
      left++;
    } else if (nums[right] == 1) {
      right--;
    } else {
      int temp = nums[left];
      nums[left] = nums[right];
      nums[right] = temp;
      left++;
      right--;
    }
  }
  return nums;
}
