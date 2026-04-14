List<int> displayUniqueItems(List<int> nums) {
  return Set<int>.from(nums).toList(); // No need for a loop
}

void main() {
  List<int> list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 9, 8, 7, 4, 5, 6, 3, 2, 1];
  var res = displayUniqueItems(list);
  print(res);
}
